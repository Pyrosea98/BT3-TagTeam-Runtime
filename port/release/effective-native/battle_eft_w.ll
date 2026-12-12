; ModuleID = '/src/src/battle/eft_w.c'
source_filename = "/src/src/battle/eft_w.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.EftWIVec = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftWVert = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.EftWTexEntry = type { i64, i64 }
%struct.EftWLinkNode = type { [4 x %struct.Vec4], %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, [3 x float], [3 x float], float, float, float, float, i32, i32, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftPart10Grp = type { i32, i32, i32, i32, i32 }

@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftLink = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gEftLinkClass = external global [24 x i8], align 16
@gEftPart10Mgr = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_DrawQuad(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) local_unnamed_addr #0 !dbg !114 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !171
    #dbg_assign(i1 poison, !146, !DIExpression(), !171, ptr %9, !DIExpression(), !172)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !173
    #dbg_assign(i1 poison, !148, !DIExpression(), !173, ptr %10, !DIExpression(), !172)
  %11 = alloca [4 x %struct.EftWIVec], align 16, !DIAssignID !174
    #dbg_assign(i1 poison, !149, !DIExpression(), !174, ptr %11, !DIExpression(), !172)
  %12 = alloca %struct.EftWIVec, align 16, !DIAssignID !175
    #dbg_assign(i1 poison, !158, !DIExpression(), !175, ptr %12, !DIExpression(), !172)
    #dbg_value(ptr %0, !138, !DIExpression(), !172)
    #dbg_value(ptr %1, !139, !DIExpression(DW_OP_deref), !172)
    #dbg_value(ptr %2, !140, !DIExpression(DW_OP_deref), !172)
    #dbg_value(ptr %3, !141, !DIExpression(DW_OP_deref), !172)
    #dbg_value(i32 %4, !142, !DIExpression(), !172)
    #dbg_value(i32 %5, !143, !DIExpression(), !172)
    #dbg_value(i32 %6, !144, !DIExpression(), !172)
    #dbg_value(ptr %7, !145, !DIExpression(), !172)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !176
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !177
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #9, !dbg !178
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #9, !dbg !179
    #dbg_value(i32 1, !167, !DIExpression(), !172)
  %13 = load float, ptr %1, align 16, !dbg !180
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !181
  %15 = load float, ptr %14, align 4, !dbg !181
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef %13, float noundef %15, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !182
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !183
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !184
  %18 = load float, ptr %17, align 8, !dbg !184
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !185
  %20 = load float, ptr %19, align 4, !dbg !185
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %18, float noundef %20, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !186
  %21 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !187
  %22 = load float, ptr %2, align 16, !dbg !188
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !189
  %24 = load float, ptr %23, align 4, !dbg !189
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %22, float noundef %24, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !190
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !191
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !192
  %27 = load float, ptr %26, align 8, !dbg !192
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !193
  %29 = load float, ptr %28, align 4, !dbg !193
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %27, float noundef %29, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !194
  %30 = call i32 @Vu0Cur_ProjectPointsStq(ptr noundef nonnull %11, ptr noundef nonnull %10, ptr noundef %0, ptr noundef nonnull %9, i32 noundef 4) #10, !dbg !195
  %31 = icmp eq i32 %30, 0, !dbg !197
  br i1 %31, label %231, label %32, !dbg !198

32:                                               ; preds = %8
  %33 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !199
    #dbg_value(ptr addrspace(271) %33, !159, !DIExpression(), !172)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 144, !dbg !200
  store ptr addrspace(271) %34, ptr @gOtCur, align 4, !dbg !201
  %35 = icmp eq ptr addrspace(271) %33, null, !dbg !202
  br i1 %35, label %231, label %36, !dbg !204

36:                                               ; preds = %32
  %37 = icmp sgt i32 %4, 1, !dbg !205
    #dbg_value(i1 %37, !168, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !172)
  %38 = select i1 %37, i64 604, i64 92, !dbg !206
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !207
  store i64 %38, ptr addrspace(271) %39, align 8, !dbg !208
  store i32 536870920, ptr addrspace(271) %33, align 8, !dbg !209
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !210
  store i32 268435456, ptr addrspace(271) %40, align 8, !dbg !211
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !212
  store i32 1342177288, ptr addrspace(271) %41, align 4, !dbg !213
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !214
  store i64 -2017612633061949439, ptr addrspace(271) %42, align 8, !dbg !215
  %43 = select i1 %37, i64 18599481537995120, i64 18599481537995104, !dbg !216
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !217
  store i64 %43, ptr addrspace(271) %44, align 8, !dbg !218
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !219
  store ptr addrspace(271) null, ptr addrspace(271) %45, align 4, !dbg !220
  %46 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !221
  %47 = load i32, ptr %46, align 8, !dbg !221
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !222
  %49 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !223
  %50 = load i32, ptr %49, align 8, !dbg !223
  %51 = add nsw i32 %50, %47, !dbg !224
  %52 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !225
  %53 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !226
  %54 = load i32, ptr %53, align 8, !dbg !226
  %55 = add nsw i32 %51, %54, !dbg !227
  %56 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !228
  %57 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !229
  %58 = load i32, ptr %57, align 8, !dbg !229
  %59 = add nsw i32 %55, %58, !dbg !230
  %60 = ashr i32 %59, 10, !dbg !231
    #dbg_value(i32 %60, !169, !DIExpression(), !172)
  %61 = icmp eq i32 %6, 0, !dbg !232
  br i1 %61, label %63, label %62, !dbg !234

62:                                               ; preds = %36
  store i32 16777215, ptr %46, align 8, !dbg !235, !DIAssignID !237
    #dbg_assign(i32 16777215, !149, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !237, ptr %46, !DIExpression(), !172)
  store i32 16777215, ptr %49, align 8, !dbg !238, !DIAssignID !239
    #dbg_assign(i32 16777215, !149, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !239, ptr %49, !DIExpression(), !172)
  store i32 16777215, ptr %53, align 8, !dbg !240, !DIAssignID !241
    #dbg_assign(i32 16777215, !149, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !241, ptr %53, !DIExpression(), !172)
  store i32 16777215, ptr %57, align 8, !dbg !242, !DIAssignID !243
    #dbg_assign(i32 16777215, !149, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !243, ptr %57, !DIExpression(), !172)
  br label %63, !dbg !244

63:                                               ; preds = %62, %36
  call void @Vec4_ToInt(ptr noundef nonnull %12, ptr noundef %3) #10, !dbg !245
  %64 = load i32, ptr %12, align 16, !dbg !246
  %65 = trunc i32 %64 to i8, !dbg !247
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !248
  store i8 %65, ptr addrspace(271) %66, align 8, !dbg !249
  %67 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !250
  %68 = load i32, ptr %67, align 4, !dbg !251
  %69 = trunc i32 %68 to i8, !dbg !252
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 49, !dbg !253
  store i8 %69, ptr addrspace(271) %70, align 1, !dbg !254
  %71 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !255
  %72 = load i32, ptr %71, align 8, !dbg !256
  %73 = trunc i32 %72 to i8, !dbg !257
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 50, !dbg !258
  store i8 %73, ptr addrspace(271) %74, align 2, !dbg !259
  %75 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !260
  %76 = load i32, ptr %75, align 4, !dbg !261
  %77 = trunc i32 %76 to i8, !dbg !262
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 51, !dbg !263
  store i8 %77, ptr addrspace(271) %78, align 1, !dbg !264
  %79 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !265
  %80 = load float, ptr %79, align 8, !dbg !266
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 52, !dbg !267
  store float %80, ptr addrspace(271) %81, align 4, !dbg !268
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 72, !dbg !269
  store i8 %65, ptr addrspace(271) %82, align 8, !dbg !270
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 73, !dbg !271
  store i8 %69, ptr addrspace(271) %83, align 1, !dbg !272
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 74, !dbg !273
  store i8 %73, ptr addrspace(271) %84, align 2, !dbg !274
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 75, !dbg !275
  store i8 %77, ptr addrspace(271) %85, align 1, !dbg !276
  %86 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !277
  %87 = getelementptr inbounds nuw i8, ptr %10, i64 24, !dbg !278
  %88 = load float, ptr %87, align 8, !dbg !279
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 76, !dbg !280
  store float %88, ptr addrspace(271) %89, align 4, !dbg !281
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 96, !dbg !282
  store i8 %65, ptr addrspace(271) %90, align 8, !dbg !283
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 97, !dbg !284
  store i8 %69, ptr addrspace(271) %91, align 1, !dbg !285
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 98, !dbg !286
  store i8 %73, ptr addrspace(271) %92, align 2, !dbg !287
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 99, !dbg !288
  store i8 %77, ptr addrspace(271) %93, align 1, !dbg !289
  %94 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !290
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 40, !dbg !291
  %96 = load float, ptr %95, align 8, !dbg !292
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 100, !dbg !293
  store float %96, ptr addrspace(271) %97, align 4, !dbg !294
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 120, !dbg !295
  store i8 %65, ptr addrspace(271) %98, align 8, !dbg !296
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 121, !dbg !297
  store i8 %69, ptr addrspace(271) %99, align 1, !dbg !298
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 122, !dbg !299
  store i8 %73, ptr addrspace(271) %100, align 2, !dbg !300
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 123, !dbg !301
  store i8 %77, ptr addrspace(271) %101, align 1, !dbg !302
  %102 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !303
  %103 = getelementptr inbounds nuw i8, ptr %10, i64 56, !dbg !304
  %104 = load float, ptr %103, align 8, !dbg !305
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 124, !dbg !306
  store float %104, ptr addrspace(271) %105, align 4, !dbg !307
  %106 = load float, ptr %10, align 16, !dbg !308
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !309
  store float %106, ptr addrspace(271) %107, align 8, !dbg !310
  %108 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !311
  %109 = load float, ptr %108, align 4, !dbg !312
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 60, !dbg !313
  store float %109, ptr addrspace(271) %110, align 4, !dbg !314
  %111 = load float, ptr %86, align 16, !dbg !315
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 80, !dbg !316
  store float %111, ptr addrspace(271) %112, align 8, !dbg !317
  %113 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !318
  %114 = load float, ptr %113, align 4, !dbg !319
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 84, !dbg !320
  store float %114, ptr addrspace(271) %115, align 4, !dbg !321
  %116 = load float, ptr %94, align 16, !dbg !322
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 104, !dbg !323
  store float %116, ptr addrspace(271) %117, align 8, !dbg !324
  %118 = getelementptr inbounds nuw i8, ptr %10, i64 36, !dbg !325
  %119 = load float, ptr %118, align 4, !dbg !326
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 108, !dbg !327
  store float %119, ptr addrspace(271) %120, align 4, !dbg !328
  %121 = load float, ptr %102, align 16, !dbg !329
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !330
  store float %121, ptr addrspace(271) %122, align 8, !dbg !331
  %123 = getelementptr inbounds nuw i8, ptr %10, i64 52, !dbg !332
  %124 = load float, ptr %123, align 4, !dbg !333
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 132, !dbg !334
  store float %124, ptr addrspace(271) %125, align 4, !dbg !335
  %126 = load i32, ptr %11, align 16, !dbg !336
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !337
  %128 = load i64, ptr addrspace(271) %127, align 8, !dbg !338
  %129 = and i32 %126, 65535, !dbg !338
  %130 = zext nneg i32 %129 to i64, !dbg !338
  %131 = and i64 %128, -65536, !dbg !338
  %132 = or disjoint i64 %131, %130, !dbg !339
  store i64 %132, ptr addrspace(271) %127, align 8, !dbg !340
  %133 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !341
  %134 = load i32, ptr %133, align 4, !dbg !341
  %135 = shl i32 %134, 16, !dbg !342
  %136 = zext i32 %135 to i64, !dbg !342
  %137 = and i64 %132, -4294901761, !dbg !342
  %138 = or disjoint i64 %137, %136, !dbg !343
  store i64 %138, ptr addrspace(271) %127, align 8, !dbg !344
  %139 = load i32, ptr %46, align 8, !dbg !345
  %140 = and i32 %139, 16777215, !dbg !346
  %141 = zext nneg i32 %140 to i64, !dbg !346
  %142 = shl nuw nsw i64 %141, 32, !dbg !346
  %143 = and i64 %138, 4294967295, !dbg !346
  %144 = or disjoint i64 %142, %143, !dbg !347
  %145 = or disjoint i64 %144, -72057594037927936, !dbg !348
  store i64 %145, ptr addrspace(271) %127, align 8, !dbg !349
  %146 = load i32, ptr %48, align 16, !dbg !350
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 88, !dbg !351
  %148 = load i64, ptr addrspace(271) %147, align 8, !dbg !352
  %149 = and i32 %146, 65535, !dbg !352
  %150 = zext nneg i32 %149 to i64, !dbg !352
  %151 = and i64 %148, -65536, !dbg !352
  %152 = or disjoint i64 %151, %150, !dbg !353
  store i64 %152, ptr addrspace(271) %147, align 8, !dbg !354
  %153 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !355
  %154 = load i32, ptr %153, align 4, !dbg !355
  %155 = shl i32 %154, 16, !dbg !356
  %156 = zext i32 %155 to i64, !dbg !356
  %157 = and i64 %152, -4294901761, !dbg !356
  %158 = or disjoint i64 %157, %156, !dbg !357
  store i64 %158, ptr addrspace(271) %147, align 8, !dbg !358
  %159 = load i32, ptr %49, align 8, !dbg !359
  %160 = and i32 %159, 16777215, !dbg !360
  %161 = zext nneg i32 %160 to i64, !dbg !360
  %162 = shl nuw nsw i64 %161, 32, !dbg !360
  %163 = and i64 %158, 4294967295, !dbg !360
  %164 = or disjoint i64 %162, %163, !dbg !361
  %165 = or disjoint i64 %164, -72057594037927936, !dbg !362
  store i64 %165, ptr addrspace(271) %147, align 8, !dbg !363
  %166 = load i32, ptr %52, align 16, !dbg !364
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 112, !dbg !365
  %168 = load i64, ptr addrspace(271) %167, align 8, !dbg !366
  %169 = and i32 %166, 65535, !dbg !366
  %170 = zext nneg i32 %169 to i64, !dbg !366
  %171 = and i64 %168, -65536, !dbg !366
  %172 = or disjoint i64 %171, %170, !dbg !367
  store i64 %172, ptr addrspace(271) %167, align 8, !dbg !368
  %173 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !369
  %174 = load i32, ptr %173, align 4, !dbg !369
  %175 = shl i32 %174, 16, !dbg !370
  %176 = zext i32 %175 to i64, !dbg !370
  %177 = and i64 %172, -4294901761, !dbg !370
  %178 = or disjoint i64 %177, %176, !dbg !371
  store i64 %178, ptr addrspace(271) %167, align 8, !dbg !372
  %179 = load i32, ptr %53, align 8, !dbg !373
  %180 = and i32 %179, 16777215, !dbg !374
  %181 = zext nneg i32 %180 to i64, !dbg !374
  %182 = shl nuw nsw i64 %181, 32, !dbg !374
  %183 = and i64 %178, 4294967295, !dbg !374
  %184 = or disjoint i64 %182, %183, !dbg !375
  %185 = or disjoint i64 %184, -72057594037927936, !dbg !376
  store i64 %185, ptr addrspace(271) %167, align 8, !dbg !377
  %186 = load i32, ptr %56, align 16, !dbg !378
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 136, !dbg !379
  %188 = load i64, ptr addrspace(271) %187, align 8, !dbg !380
  %189 = and i32 %186, 65535, !dbg !380
  %190 = zext nneg i32 %189 to i64, !dbg !380
  %191 = and i64 %188, -65536, !dbg !380
  %192 = or disjoint i64 %191, %190, !dbg !381
  store i64 %192, ptr addrspace(271) %187, align 8, !dbg !382
  %193 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !383
  %194 = load i32, ptr %193, align 4, !dbg !383
  %195 = shl i32 %194, 16, !dbg !384
  %196 = zext i32 %195 to i64, !dbg !384
  %197 = and i64 %192, -4294901761, !dbg !384
  %198 = or disjoint i64 %197, %196, !dbg !385
  store i64 %198, ptr addrspace(271) %187, align 8, !dbg !386
  %199 = load i32, ptr %57, align 8, !dbg !387
  %200 = and i32 %199, 16777215, !dbg !388
  %201 = zext nneg i32 %200 to i64, !dbg !388
  %202 = shl nuw nsw i64 %201, 32, !dbg !388
  %203 = and i64 %198, 4294967295, !dbg !388
  %204 = or disjoint i64 %202, %203, !dbg !389
  %205 = or disjoint i64 %204, -72057594037927936, !dbg !390
  store i64 %205, ptr addrspace(271) %187, align 8, !dbg !391
  %206 = ptrtoint ptr %7 to i64, !dbg !392
  %207 = trunc i64 %206 to i32, !dbg !392
  %208 = shl i32 %5, 4, !dbg !393
  %209 = add i32 %208, %207, !dbg !394
  %210 = inttoptr i32 %209 to ptr addrspace(271), !dbg !395
  %211 = load i64, ptr addrspace(271) %210, align 8, !dbg !396
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !397
  store i64 %211, ptr addrspace(271) %212, align 8, !dbg !398
    #dbg_value(i32 %4, !170, !DIExpression(), !172)
  %213 = add nsw i32 %4, -2
  %214 = select i1 %37, i32 %213, i32 %4, !dbg !399
    #dbg_value(i32 %214, !170, !DIExpression(), !172)
  %215 = icmp slt i32 %60, 0, !dbg !401
  br i1 %215, label %216, label %218, !dbg !403

216:                                              ; preds = %63
  %217 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !404
    #dbg_value(ptr addrspace(271) %227, !160, !DIExpression(), !172)
  br label %225, !dbg !406

218:                                              ; preds = %63
  %219 = icmp samesign ugt i32 %60, 4095, !dbg !407
  %220 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !409
    #dbg_value(ptr addrspace(271) %227, !160, !DIExpression(), !172)
    #dbg_value(ptr addrspace(271) %227, !160, !DIExpression(), !172)
  br i1 %219, label %221, label %223, !dbg !410

221:                                              ; preds = %218
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 65520, !dbg !411
  br label %225, !dbg !413

223:                                              ; preds = %218
  %224 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %220, i32 %60, !dbg !414
  br label %225

225:                                              ; preds = %221, %223, %216
  %226 = phi ptr addrspace(271) [ %222, %221 ], [ %224, %223 ], [ %217, %216 ]
  %227 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %226, i32 %214, !dbg !416
    #dbg_value(ptr addrspace(271) %227, !160, !DIExpression(), !172)
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !417
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !417
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 4, !dbg !418
  store ptr addrspace(271) %33, ptr addrspace(271) %230, align 4, !dbg !419
  store ptr addrspace(271) %33, ptr addrspace(271) %228, align 4, !dbg !420
  br label %231, !dbg !421

231:                                              ; preds = %32, %8, %225
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #9, !dbg !421
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #9, !dbg !421
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !421
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !421
  ret void, !dbg !422
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local i32 @Vu0Cur_ProjectPointsStq(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !430 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_DrawQuadClipped(ptr noundef %0, ptr dead_on_return noundef readonly captures(none) %1, ptr dead_on_return noundef readonly captures(none) %2, ptr dead_on_return noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef %7) local_unnamed_addr #0 !dbg !433 {
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !455
    #dbg_assign(i1 poison, !443, !DIExpression(), !455, ptr %9, !DIExpression(), !456)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !457
    #dbg_assign(i1 poison, !444, !DIExpression(), !457, ptr %10, !DIExpression(), !456)
  %11 = alloca [9 x %struct.EftWVert], align 16, !DIAssignID !458
    #dbg_assign(i1 poison, !445, !DIExpression(), !458, ptr %11, !DIExpression(), !456)
    #dbg_value(ptr %0, !435, !DIExpression(), !456)
    #dbg_value(ptr %1, !436, !DIExpression(DW_OP_deref), !456)
    #dbg_value(ptr %2, !437, !DIExpression(DW_OP_deref), !456)
    #dbg_value(ptr %3, !438, !DIExpression(DW_OP_deref), !456)
    #dbg_value(i32 %4, !439, !DIExpression(), !456)
    #dbg_value(i32 %5, !440, !DIExpression(), !456)
    #dbg_value(i32 %6, !441, !DIExpression(), !456)
    #dbg_value(ptr %7, !442, !DIExpression(), !456)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #9, !dbg !459
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #9, !dbg !460
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #9, !dbg !461
  %12 = load float, ptr %1, align 16, !dbg !462
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !463
  %14 = load float, ptr %13, align 4, !dbg !463
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %12, float noundef %14, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !464
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !465
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !466
  %17 = load float, ptr %16, align 8, !dbg !466
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !467
  %19 = load float, ptr %18, align 4, !dbg !467
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %17, float noundef %19, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !468
  %20 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !469
  %21 = load float, ptr %2, align 16, !dbg !470
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !471
  %23 = load float, ptr %22, align 4, !dbg !471
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %21, float noundef %23, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !472
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !473
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !474
  %26 = load float, ptr %25, align 8, !dbg !474
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !475
  %28 = load float, ptr %27, align 4, !dbg !475
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %26, float noundef %28, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !476
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %0) #10, !dbg !477
  %29 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !478
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !479
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %30) #10, !dbg !480
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !481
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !482
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %32) #10, !dbg !483
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 48, !dbg !484
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !485
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef nonnull %34) #10, !dbg !486
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef %3) #10, !dbg !487
  %35 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !488
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #10, !dbg !489
  %36 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !490
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #10, !dbg !491
  %37 = ptrtoint ptr %7 to i64, !dbg !492
  %38 = trunc i64 %37 to i32, !dbg !492
  %39 = shl i32 %5, 4, !dbg !493
  %40 = add i32 %39, %38, !dbg !494
  %41 = inttoptr i32 %40 to ptr addrspace(271), !dbg !495
  %42 = load i64, ptr addrspace(271) %41, align 8, !dbg !496
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %42, float noundef 2.000000e+00) #10, !dbg !497
  call void @ClipVtx_Set(ptr noundef nonnull %11, ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef %3) #10, !dbg !498
  call void @ClipVtx_Set(ptr noundef nonnull %35, ptr noundef nonnull %31, ptr noundef nonnull %20, ptr noundef %3) #10, !dbg !499
  call void @ClipVtx_Set(ptr noundef nonnull %36, ptr noundef nonnull %33, ptr noundef nonnull %24, ptr noundef %3) #10, !dbg !500
  %43 = load i64, ptr addrspace(271) %41, align 8, !dbg !501
  call void @EftGfx_DrawPolyScaledZ(ptr noundef nonnull %11, i32 noundef %4, i32 noundef 1, i32 noundef 0, i32 noundef %6, i32 noundef 0, i64 noundef %43, float noundef 2.000000e+00) #10, !dbg !502
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #9, !dbg !503
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #9, !dbg !503
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #9, !dbg !503
  ret void, !dbg !504
}

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local void @EftGfx_DrawPolyScaledZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_SetKey(ptr noundef initializes((256, 264), (272, 280), (288, 296), (304, 308), (312, 316), (320, 324), (328, 332), (336, 340), (344, 348), (352, 356), (360, 364), (368, 372), (376, 380), (384, 388), (392, 396), (400, 404), (408, 412), (416, 420), (424, 428), (432, 436), (440, 444), (448, 452), (456, 468), (480, 492), (504, 508), (512, 516), (520, 524), (528, 532), (536, 544), (552, 556)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !515 {
    #dbg_value(ptr %0, !755, !DIExpression(), !759)
    #dbg_value(i32 %1, !756, !DIExpression(), !759)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !760
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !761
    #dbg_value(ptr addrspace(271) %4, !757, !DIExpression(), !759)
  %5 = getelementptr inbounds float, ptr addrspace(271) %4, i32 %1, !dbg !762
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !763
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !764
  store float %6, ptr %7, align 8, !dbg !765
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !766
  %9 = getelementptr inbounds float, ptr addrspace(271) %8, i32 %1, !dbg !767
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !768
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !769
  store float %10, ptr %11, align 8, !dbg !770
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !771
  %13 = getelementptr inbounds float, ptr addrspace(271) %12, i32 %1, !dbg !772
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !773
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !774
  store float %14, ptr %15, align 8, !dbg !775
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !776
  %17 = getelementptr inbounds float, ptr addrspace(271) %16, i32 %1, !dbg !777
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !778
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !779
  store float %18, ptr %19, align 8, !dbg !780
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !781
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !782
    #dbg_value(ptr addrspace(271) %21, !758, !DIExpression(), !759)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !783
  %23 = getelementptr inbounds float, ptr addrspace(271) %22, i32 %1, !dbg !784
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !785
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !786
  store float %24, ptr %25, align 8, !dbg !787
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !788
  %27 = getelementptr inbounds float, ptr addrspace(271) %26, i32 %1, !dbg !789
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !790
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !791
  store float %28, ptr %29, align 8, !dbg !792
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !793
  %31 = getelementptr inbounds float, ptr addrspace(271) %30, i32 %1, !dbg !794
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !795
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !796
  store float %32, ptr %33, align 8, !dbg !797
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !798
  %35 = getelementptr inbounds float, ptr addrspace(271) %34, i32 %1, !dbg !799
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !800
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !801
  store float %36, ptr %37, align 8, !dbg !802
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !803
  %39 = getelementptr inbounds float, ptr addrspace(271) %38, i32 %1, !dbg !804
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !805
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 392, !dbg !806
  store float %40, ptr %41, align 8, !dbg !807
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !808
  %43 = getelementptr inbounds float, ptr addrspace(271) %42, i32 %1, !dbg !809
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !810
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 400, !dbg !811
  store float %44, ptr %45, align 8, !dbg !812
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !813
  %47 = getelementptr inbounds float, ptr addrspace(271) %46, i32 %1, !dbg !814
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !815
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 408, !dbg !816
  store float %48, ptr %49, align 8, !dbg !817
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !818
  %51 = getelementptr inbounds float, ptr addrspace(271) %50, i32 %1, !dbg !819
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !820
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 416, !dbg !821
  store float %52, ptr %53, align 8, !dbg !822
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !823
  %55 = getelementptr inbounds float, ptr addrspace(271) %54, i32 %1, !dbg !824
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !825
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 424, !dbg !826
  store float %56, ptr %57, align 8, !dbg !827
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 156, !dbg !828
  %59 = getelementptr inbounds float, ptr addrspace(271) %58, i32 %1, !dbg !829
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !830
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 432, !dbg !831
  store float %60, ptr %61, align 8, !dbg !832
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !833
  %63 = getelementptr inbounds float, ptr addrspace(271) %62, i32 %1, !dbg !834
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !835
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 440, !dbg !836
  store float %64, ptr %65, align 8, !dbg !837
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !838
  %67 = getelementptr inbounds float, ptr addrspace(271) %66, i32 %1, !dbg !839
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !840
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !841
  store float %68, ptr %69, align 8, !dbg !842
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 192, !dbg !843
  %71 = getelementptr inbounds [3 x float], ptr addrspace(271) %70, i32 %1, !dbg !844
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !845
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 456, !dbg !846
  store float %72, ptr %73, align 8, !dbg !847
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !848
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !849
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 460, !dbg !850
  store float %75, ptr %76, align 4, !dbg !851
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !852
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !853
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !854
  store float %78, ptr %79, align 8, !dbg !855
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 228, !dbg !856
  %81 = getelementptr inbounds [3 x float], ptr addrspace(271) %80, i32 %1, !dbg !857
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !858
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !859
  store float %82, ptr %83, align 8, !dbg !860
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !861
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !862
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 484, !dbg !863
  store float %85, ptr %86, align 4, !dbg !864
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !865
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !866
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 488, !dbg !867
  store float %88, ptr %89, align 8, !dbg !868
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 264, !dbg !869
  %91 = getelementptr inbounds float, ptr addrspace(271) %90, i32 %1, !dbg !870
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !871
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 504, !dbg !872
  store float %92, ptr %93, align 8, !dbg !873
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 276, !dbg !874
  %95 = getelementptr inbounds float, ptr addrspace(271) %94, i32 %1, !dbg !875
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !876
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !877
  store float %96, ptr %97, align 8, !dbg !878
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 288, !dbg !879
  %99 = getelementptr inbounds float, ptr addrspace(271) %98, i32 %1, !dbg !880
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !881
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !882
  store float %100, ptr %101, align 8, !dbg !883
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 300, !dbg !884
  %103 = getelementptr inbounds float, ptr addrspace(271) %102, i32 %1, !dbg !885
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !886
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !887
  store float %104, ptr %105, align 8, !dbg !888
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !889
  %107 = getelementptr inbounds [2 x float], ptr addrspace(271) %106, i32 %1, !dbg !890
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !891
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !892
  store float %108, ptr %109, align 8, !dbg !893
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !894
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !895
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 540, !dbg !896
  store float %111, ptr %112, align 4, !dbg !897
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !898
  %114 = getelementptr inbounds float, ptr addrspace(271) %113, i32 %1, !dbg !899
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !900
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 552, !dbg !901
  store float %115, ptr %116, align 8, !dbg !902
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 192, !dbg !903
  %118 = getelementptr inbounds [2 x float], ptr addrspace(271) %117, i32 %1, !dbg !904
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !905
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !906
  store float %119, ptr %120, align 8, !dbg !907
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 4, !dbg !908
  %122 = load float, ptr addrspace(271) %121, align 4, !dbg !909
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !910
  store float %122, ptr %123, align 4, !dbg !911
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 216, !dbg !912
  %125 = getelementptr inbounds [2 x float], ptr addrspace(271) %124, i32 %1, !dbg !913
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !914
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !915
  store float %126, ptr %127, align 8, !dbg !916
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !917
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !918
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !919
  store float %129, ptr %130, align 4, !dbg !920
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 240, !dbg !921
  %132 = getelementptr inbounds [2 x float], ptr addrspace(271) %131, i32 %1, !dbg !922
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !923
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !924
  store float %133, ptr %134, align 8, !dbg !925
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !926
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !927
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !928
  store float %136, ptr %137, align 4, !dbg !929
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 264, !dbg !930
  %139 = getelementptr inbounds float, ptr addrspace(271) %138, i32 %1, !dbg !931
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !932
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !933
  store float %140, ptr %141, align 8, !dbg !934
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 276, !dbg !935
  %143 = getelementptr inbounds float, ptr addrspace(271) %142, i32 %1, !dbg !936
  %144 = load float, ptr addrspace(271) %143, align 4, !dbg !937
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !938
  store float %144, ptr %145, align 8, !dbg !939
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 288, !dbg !940
  %147 = getelementptr inbounds float, ptr addrspace(271) %146, i32 %1, !dbg !941
  %148 = load float, ptr addrspace(271) %147, align 4, !dbg !942
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !943
  store float %148, ptr %149, align 8, !dbg !944
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !945
  %151 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %21, i32 %1, !dbg !946
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !947
  tail call void @Vec4_Copy(ptr noundef nonnull %150, ptr noundef %152) #10, !dbg !948
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !949
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 96, !dbg !950
  %155 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %154, i32 %1, !dbg !951
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !952
  tail call void @Vec4_Copy(ptr noundef nonnull %153, ptr noundef %156) #10, !dbg !953
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !954
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !955
  %159 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %158, i32 %1, !dbg !956
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !957
  tail call void @Vec4_Copy(ptr noundef nonnull %157, ptr noundef %160) #10, !dbg !958
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !959
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 144, !dbg !960
  %163 = getelementptr inbounds %struct.Vec4, ptr addrspace(271) %162, i32 %1, !dbg !961
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !962
  tail call void @Vec4_Copy(ptr noundef nonnull %161, ptr noundef %164) #10, !dbg !963
  ret void, !dbg !964
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftLink_SelectTex(ptr noundef writeonly captures(none) initializes((8, 40), (916, 917)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 !dbg !965 {
    #dbg_value(ptr %0, !969, !DIExpression(), !973)
    #dbg_value(ptr %1, !970, !DIExpression(), !973)
    #dbg_value(i32 %2, !971, !DIExpression(), !973)
    #dbg_value(i32 %3, !972, !DIExpression(), !973)
  %5 = icmp eq i32 %2, %3, !dbg !974
  %6 = select i1 %5, i32 0, i32 %3, !dbg !976
  %7 = add nsw i32 %2, %6, !dbg !976
  %8 = trunc i32 %7 to i8, !dbg !977
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !977
  store i8 %8, ptr %9, align 4, !dbg !977
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !978
  %11 = sext i32 %2 to i64, !dbg !979
  %12 = getelementptr inbounds %struct.EftWTexEntry, ptr %1, i64 %11, !dbg !979
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %10, ptr noundef nonnull align 8 dereferenceable(16) %12, i64 16, i1 false), !dbg !980
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !981
  %14 = sext i32 %3 to i64, !dbg !982
  %15 = getelementptr inbounds %struct.EftWTexEntry, ptr %1, i64 %14, !dbg !982
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %13, ptr noundef nonnull align 8 dereferenceable(16) %15, i64 16, i1 false), !dbg !983
  ret void, !dbg !984
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_BuildTex(ptr noundef %0) local_unnamed_addr #0 !dbg !985 {
    #dbg_value(ptr %0, !989, !DIExpression(), !997)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !998
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !999
    #dbg_value(ptr addrspace(271) %3, !990, !DIExpression(), !997)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1000
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1000
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1001
  br i1 %6, label %34, label %7, !dbg !1002

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 260, !dbg !1003
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1003
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 916, !dbg !1004
  %11 = load i8, ptr %10, align 4, !dbg !1004
  %12 = zext nneg i8 %11 to i32, !dbg !1005
  %13 = shl nuw i32 1, %12, !dbg !1006
  %14 = and i32 %13, %9, !dbg !1007
  %15 = icmp eq i32 %14, 0, !dbg !1008
  br i1 %15, label %16, label %34, !dbg !1009

16:                                               ; preds = %7
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1010
  %18 = tail call i64 @EftVram_AddImage(ptr noundef nonnull %17, i32 noundef 1, i32 noundef 0) #10, !dbg !1011
    #dbg_value(i64 %18, !992, !DIExpression(), !1012)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1013
  %20 = tail call i64 @EftVram_AddClut(ptr noundef nonnull %19) #10, !dbg !1014
  %21 = shl i64 %20, 37, !dbg !1015
  %22 = or i64 %21, %18, !dbg !1016
    #dbg_value(i64 %22, !992, !DIExpression(), !1012)
  %23 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1017
  %24 = load i8, ptr %10, align 4, !dbg !1018
  %25 = zext i8 %24 to i32, !dbg !1019
  %26 = getelementptr inbounds nuw %struct.EftWTexEntry, ptr addrspace(271) %23, i32 %25, !dbg !1019
  store i64 %22, ptr addrspace(271) %26, align 8, !dbg !1020
  %27 = load i8, ptr %10, align 4, !dbg !1021
  %28 = zext nneg i8 %27 to i32, !dbg !1022
  %29 = shl nuw i32 1, %28, !dbg !1023
  %30 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1024
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 260, !dbg !1025
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1026
  %33 = or i32 %32, %29, !dbg !1027
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !1028
  br label %34, !dbg !1029

34:                                               ; preds = %7, %16, %1
  ret void, !dbg !1030
}

; Function Attrs: noimplicitfloat
declare !dbg !1031 dso_local i64 @EftVram_AddImage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1034 dso_local i64 @EftVram_AddClut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftLink_NewNode(ptr noundef %0, ptr dead_on_return noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1037 {
    #dbg_value(ptr %0, !1042, !DIExpression(), !1047)
    #dbg_value(ptr %1, !1043, !DIExpression(DW_OP_deref), !1047)
    #dbg_value(float %2, !1044, !DIExpression(), !1047)
  %4 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !1048
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 67216, !dbg !1050
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1050
  %7 = icmp sgt i32 %6, 199, !dbg !1051
  br i1 %7, label %8, label %12, !dbg !1052

8:                                                ; preds = %3
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1053
  %9 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !1055
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 67216
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1056
  br label %12, !dbg !1057

12:                                               ; preds = %8, %3
  %13 = phi i32 [ %11, %8 ], [ %6, %3 ], !dbg !1056
  %14 = phi ptr addrspace(271) [ %9, %8 ], [ %4, %3 ], !dbg !1055
  %15 = trunc i32 %13 to i8, !dbg !1058
    #dbg_value(i8 %15, !1046, !DIExpression(), !1047)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16
  br label %17, !dbg !1059

17:                                               ; preds = %55, %12
  %18 = phi i8 [ %15, %12 ], [ %23, %55 ], !dbg !1047
    #dbg_value(i8 %18, !1046, !DIExpression(), !1047)
  %19 = zext i8 %18 to i32, !dbg !1060
  %20 = getelementptr inbounds nuw %struct.EftWLinkNode, ptr addrspace(271) %16, i32 %19, !dbg !1060
    #dbg_value(ptr addrspace(271) %20, !1045, !DIExpression(), !1047)
  %21 = add i8 %18, 1, !dbg !1062
    #dbg_value(i8 %21, !1046, !DIExpression(), !1047)
  %22 = icmp ugt i8 %21, -57, !dbg !1063
  %23 = select i1 %22, i8 0, i8 %21, !dbg !1065
    #dbg_value(i8 %23, !1046, !DIExpression(), !1047)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320, !dbg !1066
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1066
  %26 = icmp eq i32 %25, 0, !dbg !1068
  br i1 %26, label %27, label %55, !dbg !1069

27:                                               ; preds = %17
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 320
  %29 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1070
  tail call void @EftLink_InitNode(ptr noundef %29, ptr noundef %0) #11, !dbg !1072
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !1073
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1074
  tail call void @Vec4_Copy(ptr noundef %31, ptr noundef %1) #10, !dbg !1075
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 392, !dbg !1076
  %33 = load float, ptr %32, align 8, !dbg !1076
  %34 = fmul float %33, 0x401921FB40000000, !dbg !1077
  %35 = fmul float %2, %34, !dbg !1078
  %36 = tail call float @EftMath_WrapAngle(float noundef %35) #10, !dbg !1079
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 216, !dbg !1080
  store float %36, ptr addrspace(271) %37, align 4, !dbg !1081
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 324, !dbg !1082
  store ptr addrspace(271) null, ptr addrspace(271) %38, align 4, !dbg !1083
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 328, !dbg !1084
  store ptr addrspace(271) null, ptr addrspace(271) %39, align 4, !dbg !1085
  %40 = load i32, ptr addrspace(271) %28, align 4, !dbg !1086
  %41 = or i32 %40, 1, !dbg !1087
  store i32 %41, ptr addrspace(271) %28, align 4, !dbg !1088
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !1089
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 928, !dbg !1090
    #dbg_value(ptr %42, !1091, !DIExpression(), !1099)
    #dbg_value(ptr %43, !1097, !DIExpression(), !1099)
    #dbg_value(ptr %29, !1098, !DIExpression(), !1099)
  %44 = load ptr addrspace(271), ptr %42, align 4, !dbg !1101
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !1103
  br i1 %45, label %46, label %47, !dbg !1104

46:                                               ; preds = %27
  store ptr addrspace(271) %20, ptr %42, align 4, !dbg !1105
  br label %51, !dbg !1107

47:                                               ; preds = %27
  %48 = load ptr addrspace(271), ptr %43, align 4, !dbg !1108
  %49 = getelementptr inbounds nuw i8, ptr %29, i64 328, !dbg !1110
  store ptr addrspace(271) %48, ptr %49, align 4, !dbg !1111
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 324, !dbg !1112
  store ptr addrspace(271) %20, ptr addrspace(271) %50, align 4, !dbg !1113
  br label %51

51:                                               ; preds = %46, %47
  store ptr addrspace(271) %20, ptr %43, align 4, !dbg !1114
  %52 = zext i8 %23 to i32, !dbg !1115
  %53 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !1116
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 67216, !dbg !1117
  store i32 %52, ptr addrspace(271) %54, align 4, !dbg !1118
  br label %58, !dbg !1119

55:                                               ; preds = %17
  %56 = zext i8 %23 to i32, !dbg !1120
  %57 = icmp eq i32 %13, %56, !dbg !1121
  br i1 %57, label %58, label %17, !dbg !1122, !llvm.loop !1123

58:                                               ; preds = %55, %51
  %59 = phi ptr [ %29, %51 ], [ null, %55 ], !dbg !1047
  ret ptr %59, !dbg !1125
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_InitNode(ptr noundef %0, ptr noundef readonly %1) local_unnamed_addr #0 !dbg !1126 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1138
    #dbg_assign(i1 poison, !1134, !DIExpression(), !1138, ptr %3, !DIExpression(), !1139)
    #dbg_value(ptr %0, !1130, !DIExpression(), !1139)
    #dbg_value(ptr %1, !1131, !DIExpression(), !1139)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1140
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !1141
    #dbg_value(ptr addrspace(271) %5, !1132, !DIExpression(), !1139)
    #dbg_value(i32 1, !1133, !DIExpression(), !1139)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1142
    #dbg_value(float 0.000000e+00, !1137, !DIExpression(), !1139)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1143
  tail call void @Vec4_Set(ptr noundef nonnull %6, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !1144
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1145
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 400, !dbg !1146
  %9 = load float, ptr %8, align 8, !dbg !1146
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 408, !dbg !1147
  %11 = load float, ptr %10, align 8, !dbg !1147
  tail call void @Vec4_Set(ptr noundef nonnull %7, float noundef %9, float noundef %11, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1148
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !1149
  %13 = load float, ptr %12, align 8, !dbg !1149
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !1150
  %15 = load float, ptr %14, align 8, !dbg !1150
  %16 = fadd float %13, %15, !dbg !1151
  %17 = tail call float @Rand_FloatRange(float noundef %13, float noundef %16) #10, !dbg !1152
    #dbg_value(float %17, !1136, !DIExpression(), !1139)
  %18 = fmul float %17, 0x401921FB40000000, !dbg !1153
  %19 = tail call float @EftMath_WrapAngle(float noundef %18) #10, !dbg !1154
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1155
  store float %19, ptr %20, align 4, !dbg !1156
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 344, !dbg !1157
  %22 = load float, ptr %21, align 8, !dbg !1157
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 352, !dbg !1158
  %24 = load float, ptr %23, align 8, !dbg !1158
  %25 = fadd float %22, %24, !dbg !1159
  %26 = tail call float @Rand_FloatRange(float noundef %22, float noundef %25) #10, !dbg !1160
    #dbg_value(float %26, !1136, !DIExpression(), !1139)
  %27 = fmul float %26, 0x401921FB40000000, !dbg !1161
  %28 = tail call float @EftMath_WrapAngle(float noundef %27) #10, !dbg !1162
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1163
  store float %28, ptr %29, align 4, !dbg !1164
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1165
  store float 0.000000e+00, ptr %30, align 4, !dbg !1166
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 376, !dbg !1167
  %32 = load float, ptr %31, align 8, !dbg !1167
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 384, !dbg !1168
  %34 = load float, ptr %33, align 8, !dbg !1168
  %35 = fadd float %32, %34, !dbg !1169
  %36 = tail call float @Rand_FloatRange(float noundef %32, float noundef %35) #10, !dbg !1170
  %37 = fmul float %36, 0x400921FB40000000, !dbg !1171
  %38 = tail call float @EftMath_WrapAngle(float noundef %37) #10, !dbg !1172
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1173
  store float %38, ptr %39, align 4, !dbg !1174
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 416, !dbg !1175
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1175
  %42 = and i32 %41, 256, !dbg !1177
  %43 = icmp eq i32 %42, 0, !dbg !1178
  br i1 %43, label %70, label %44, !dbg !1179

44:                                               ; preds = %2
  %45 = load float, ptr %31, align 8, !dbg !1180
  %46 = fcmp olt float %45, 0.000000e+00, !dbg !1183
  br i1 %46, label %47, label %52, !dbg !1184

47:                                               ; preds = %44
  %48 = load float, ptr %33, align 8, !dbg !1185
  %49 = fadd float %45, %48, !dbg !1186
  %50 = fcmp ogt float %49, 0.000000e+00, !dbg !1187
  br i1 %50, label %51, label %52, !dbg !1188

51:                                               ; preds = %47
    #dbg_value(i32 0, !1133, !DIExpression(), !1139)
  br label %52, !dbg !1189

52:                                               ; preds = %51, %47, %44
  %53 = phi i32 [ 0, %51 ], [ 1, %47 ], [ 1, %44 ], !dbg !1139
    #dbg_value(i32 %53, !1133, !DIExpression(), !1139)
  %54 = fcmp ogt float %45, 0.000000e+00, !dbg !1191
  br i1 %54, label %55, label %60, !dbg !1193

55:                                               ; preds = %52
  %56 = load float, ptr %33, align 8, !dbg !1194
  %57 = fadd float %45, %56, !dbg !1195
  %58 = fcmp olt float %57, 0.000000e+00, !dbg !1196
  br i1 %58, label %59, label %60, !dbg !1197

59:                                               ; preds = %55
    #dbg_value(i32 0, !1133, !DIExpression(), !1139)
  br label %60, !dbg !1198

60:                                               ; preds = %59, %55, %52
  %61 = phi i32 [ 0, %59 ], [ %53, %55 ], [ %53, %52 ], !dbg !1200
    #dbg_value(i32 %61, !1133, !DIExpression(), !1139)
  %62 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 1024) #10, !dbg !1201
  %63 = and i32 %62, 1, !dbg !1203
  %64 = icmp eq i32 %63, 0, !dbg !1204
  %65 = icmp ne i32 %61, 0
  %66 = and i1 %65, %64, !dbg !1205
  br i1 %66, label %67, label %70, !dbg !1205

67:                                               ; preds = %60
  %68 = load float, ptr %39, align 4, !dbg !1206
  %69 = fneg float %68, !dbg !1208
  store float %69, ptr %39, align 4, !dbg !1209
  br label %70, !dbg !1210

70:                                               ; preds = %60, %67, %2
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 360, !dbg !1211
  %72 = load float, ptr %71, align 8, !dbg !1211
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 368, !dbg !1212
  %74 = load float, ptr %73, align 8, !dbg !1212
  %75 = fadd float %72, %74, !dbg !1213
  %76 = tail call float @Rand_FloatRange(float noundef %72, float noundef %75) #10, !dbg !1214
  %77 = fmul float %76, 0x401921FB40000000, !dbg !1215
  %78 = tail call float @EftMath_WrapAngle(float noundef %77) #10, !dbg !1216
    #dbg_value(float %78, !1136, !DIExpression(), !1139)
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 448, !dbg !1217
  %80 = load float, ptr %79, align 8, !dbg !1217
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 432, !dbg !1218
  %82 = load float, ptr %81, align 8, !dbg !1218
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 440, !dbg !1219
  %84 = load float, ptr %83, align 8, !dbg !1219
  %85 = fadd float %82, %84, !dbg !1220
  %86 = tail call float @Rand_FloatRange(float noundef %82, float noundef %85) #10, !dbg !1221
  %87 = fadd float %80, %86, !dbg !1222
    #dbg_value(float %87, !1137, !DIExpression(), !1139)
  %88 = tail call float @Port_cosf(float noundef %78) #10, !dbg !1223
  %89 = fmul float %88, %87, !dbg !1224
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1225
  store float %89, ptr %90, align 4, !dbg !1226
  %91 = tail call float @Port_sinf(float noundef %78) #10, !dbg !1227
  %92 = fmul float %87, %91, !dbg !1228
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1229
  store float %92, ptr %93, align 4, !dbg !1230
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !1231
  store float 0.000000e+00, ptr %94, align 4, !dbg !1232
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !1233
  store float 1.000000e+00, ptr %95, align 4, !dbg !1234
  %96 = load i32, ptr addrspace(271) %40, align 4, !dbg !1235
  %97 = and i32 %96, 8, !dbg !1237
  %98 = icmp eq i32 %97, 0, !dbg !1238
  br i1 %98, label %108, label %99, !dbg !1239

99:                                               ; preds = %70
  %100 = load float, ptr %39, align 4, !dbg !1240
  %101 = fcmp olt float %100, 0.000000e+00, !dbg !1241
  br i1 %101, label %102, label %108, !dbg !1242

102:                                              ; preds = %99
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1243
  tail call void @Vec4_Set(ptr noundef nonnull %103, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 1.562500e-02) #10, !dbg !1245
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1246
  tail call void @Vec4_Set(ptr noundef nonnull %104, float noundef 9.843750e-01, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 9.843750e-01) #10, !dbg !1247
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1248
  %106 = load i32, ptr %105, align 4, !dbg !1249
  %107 = or i32 %106, 128, !dbg !1250
  store i32 %107, ptr %105, align 4, !dbg !1251
  br label %111, !dbg !1252

108:                                              ; preds = %99, %70
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1253
  tail call void @Vec4_Set(ptr noundef nonnull %109, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 1.562500e-02, float noundef 9.843750e-01) #10, !dbg !1255
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1256
  tail call void @Vec4_Set(ptr noundef nonnull %110, float noundef 9.843750e-01, float noundef 1.562500e-02, float noundef 9.843750e-01, float noundef 9.843750e-01) #10, !dbg !1257
  br label %111

111:                                              ; preds = %108, %102
  %112 = load i32, ptr addrspace(271) %40, align 4, !dbg !1258
  %113 = and i32 %112, 128, !dbg !1260
  %114 = icmp eq i32 %113, 0, !dbg !1261
  br i1 %114, label %123, label %115, !dbg !1262

115:                                              ; preds = %111
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 596, !dbg !1263
  %117 = load float, ptr %116, align 4, !dbg !1263
  %118 = fadd float %117, -1.000000e+00, !dbg !1265
  %119 = fptosi float %118 to i32, !dbg !1266
  %120 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef %119) #10, !dbg !1267
  %121 = sitofp i32 %120 to float, !dbg !1268
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !1269
  store float %121, ptr %122, align 4, !dbg !1270
  br label %123, !dbg !1271

123:                                              ; preds = %115, %111
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 504, !dbg !1272
  %125 = load float, ptr %124, align 8, !dbg !1272
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 512, !dbg !1273
  %127 = load float, ptr %126, align 8, !dbg !1273
  %128 = fadd float %125, %127, !dbg !1274
  %129 = tail call float @Rand_FloatRange(float noundef %125, float noundef %128) #10, !dbg !1275
  %130 = fmul float %129, 3.000000e+01, !dbg !1276
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !1277
  store float %130, ptr %131, align 4, !dbg !1278
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !1279
  store float 0.000000e+00, ptr %132, align 4, !dbg !1280
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 520, !dbg !1281
  %134 = load float, ptr %133, align 8, !dbg !1281
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 528, !dbg !1282
  %136 = load float, ptr %135, align 8, !dbg !1282
  %137 = fadd float %134, %136, !dbg !1283
  %138 = tail call float @Rand_FloatRange(float noundef %134, float noundef %137) #10, !dbg !1284
  %139 = fmul float %138, 3.000000e+01, !dbg !1285
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !1286
  store float %139, ptr %140, align 4, !dbg !1287
  %141 = load float, ptr %131, align 4, !dbg !1288
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 356, !dbg !1289
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !1289
  %144 = fmul float %141, %143, !dbg !1290
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !1291
  store float %144, ptr %145, align 4, !dbg !1292
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 360, !dbg !1293
  %147 = load float, ptr addrspace(271) %146, align 4, !dbg !1293
  %148 = fsub float 1.000000e+00, %147, !dbg !1294
  %149 = fmul float %141, %148, !dbg !1295
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1296
  store float %149, ptr %150, align 4, !dbg !1297
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1298
  store i32 0, ptr %151, align 4, !dbg !1299
  %152 = load i32, ptr addrspace(271) %40, align 4, !dbg !1300
  %153 = and i32 %152, 32, !dbg !1302
  %154 = icmp eq i32 %153, 0, !dbg !1303
  br i1 %154, label %165, label %155, !dbg !1304

155:                                              ; preds = %123
  %156 = and i32 %152, 64, !dbg !1305
  %157 = icmp eq i32 %156, 0, !dbg !1307
  br i1 %157, label %167, label %158, !dbg !1308

158:                                              ; preds = %155
  %159 = tail call i32 @Port_Rand() #10, !dbg !1309
  %160 = and i32 %159, 1, !dbg !1312
  %161 = icmp eq i32 %160, 0, !dbg !1313
  br i1 %161, label %162, label %167, !dbg !1314

162:                                              ; preds = %158
  %163 = load i32, ptr %151, align 4, !dbg !1315
  %164 = or i32 %163, 2048, !dbg !1317
  br label %165, !dbg !1318

165:                                              ; preds = %123, %162
  %166 = phi i32 [ %164, %162 ], [ 2048, %123 ]
  store i32 %166, ptr %151, align 4, !dbg !1319
  br label %167, !dbg !1320

167:                                              ; preds = %165, %155, %158
  %168 = load float, ptr %131, align 4, !dbg !1320
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !1321
  %170 = load float, ptr %169, align 8, !dbg !1321
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 312, !dbg !1322
  %172 = load float, ptr %171, align 8, !dbg !1322
  %173 = fsub float %170, %172, !dbg !1323
  %174 = fmul float %168, %173, !dbg !1324
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !1325
  store float %174, ptr %175, align 4, !dbg !1326
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !1327
  store float 0.000000e+00, ptr %176, align 4, !dbg !1328
  %177 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !1329
  %178 = load float, ptr %177, align 8, !dbg !1330
  %179 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1331
  %180 = load float, ptr %179, align 8, !dbg !1332
  %181 = fadd float %178, %180, !dbg !1333
  %182 = tail call float @Rand_FloatRange(float noundef %178, float noundef %181) #10, !dbg !1334
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1335
  store float %182, ptr %183, align 4, !dbg !1336
  %184 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !1337
  %185 = load float, ptr %184, align 4, !dbg !1337
  %186 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !1338
  %187 = load float, ptr %186, align 4, !dbg !1338
  %188 = fadd float %185, %187, !dbg !1339
  %189 = tail call float @Rand_FloatRange(float noundef %185, float noundef %188) #10, !dbg !1340
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !1341
  store float %189, ptr %190, align 4, !dbg !1342
  %191 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !1343
  %192 = load float, ptr %191, align 8, !dbg !1343
  %193 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !1344
  %194 = load float, ptr %193, align 8, !dbg !1344
  %195 = fadd float %192, %194, !dbg !1345
  %196 = tail call float @Rand_FloatRange(float noundef %192, float noundef %195) #10, !dbg !1346
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1347
  store float %196, ptr %197, align 4, !dbg !1348
  %198 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !1349
  %199 = load float, ptr %198, align 4, !dbg !1349
  %200 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !1350
  %201 = load float, ptr %200, align 4, !dbg !1350
  %202 = fadd float %199, %201, !dbg !1351
  %203 = tail call float @Rand_FloatRange(float noundef %199, float noundef %202) #10, !dbg !1352
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !1353
  store float %203, ptr %204, align 4, !dbg !1354
  %205 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !1355
  %206 = load float, ptr %205, align 8, !dbg !1356
  %207 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !1357
  %208 = load float, ptr %207, align 8, !dbg !1358
  %209 = fadd float %206, %208, !dbg !1359
  %210 = tail call float @Rand_FloatRange(float noundef %206, float noundef %209) #10, !dbg !1360
  store float %210, ptr %3, align 4, !dbg !1361, !DIAssignID !1362
    #dbg_assign(float %210, !1134, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1362, ptr %3, !DIExpression(), !1139)
  %211 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !1363
  %212 = load float, ptr %211, align 4, !dbg !1363
  %213 = getelementptr inbounds nuw i8, ptr %1, i64 228, !dbg !1364
  %214 = load float, ptr %213, align 4, !dbg !1364
  %215 = fadd float %212, %214, !dbg !1365
  %216 = tail call float @Rand_FloatRange(float noundef %212, float noundef %215) #10, !dbg !1366
  %217 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1367
  store float %216, ptr %217, align 4, !dbg !1368, !DIAssignID !1369
    #dbg_assign(float %216, !1134, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1369, ptr %217, !DIExpression(), !1139)
  %218 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !1370
  %219 = load float, ptr %218, align 8, !dbg !1370
  %220 = getelementptr inbounds nuw i8, ptr %1, i64 232, !dbg !1371
  %221 = load float, ptr %220, align 8, !dbg !1371
  %222 = fadd float %219, %221, !dbg !1372
  %223 = tail call float @Rand_FloatRange(float noundef %219, float noundef %222) #10, !dbg !1373
  %224 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1374
  store float %223, ptr %224, align 4, !dbg !1375, !DIAssignID !1376
    #dbg_assign(float %223, !1134, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1376, ptr %224, !DIExpression(), !1139)
  %225 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !1377
  %226 = load float, ptr %225, align 4, !dbg !1377
  %227 = getelementptr inbounds nuw i8, ptr %1, i64 236, !dbg !1378
  %228 = load float, ptr %227, align 4, !dbg !1378
  %229 = fadd float %226, %228, !dbg !1379
  %230 = tail call float @Rand_FloatRange(float noundef %226, float noundef %229) #10, !dbg !1380
  %231 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1381
  store float %230, ptr %231, align 4, !dbg !1382, !DIAssignID !1383
    #dbg_assign(float %230, !1134, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1383, ptr %231, !DIExpression(), !1139)
  tail call void @Vec4_Clamp(ptr noundef nonnull %183, ptr noundef nonnull %183, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !1384
  call void @Vec4_Clamp(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !1385
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1386
  call void @Vec3_Sub(ptr noundef nonnull %232, ptr noundef nonnull %3, ptr noundef nonnull %183) #10, !dbg !1387
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1388
  call void @Vec4_Copy(ptr noundef nonnull %233, ptr noundef nonnull %183) #10, !dbg !1389
  %234 = getelementptr inbounds nuw i8, ptr %1, i64 456, !dbg !1390
  %235 = load float, ptr %234, align 8, !dbg !1391
  %236 = getelementptr inbounds nuw i8, ptr %1, i64 480, !dbg !1392
  %237 = load float, ptr %236, align 8, !dbg !1393
  %238 = fadd float %235, %237, !dbg !1394
  %239 = call float @Rand_FloatRange(float noundef %235, float noundef %238) #10, !dbg !1395
    #dbg_value(float %239, !1135, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1139)
  %240 = getelementptr inbounds nuw i8, ptr %1, i64 460, !dbg !1396
  %241 = load float, ptr %240, align 4, !dbg !1396
  %242 = getelementptr inbounds nuw i8, ptr %1, i64 484, !dbg !1397
  %243 = load float, ptr %242, align 4, !dbg !1397
  %244 = fadd float %241, %243, !dbg !1398
  %245 = call float @Rand_FloatRange(float noundef %241, float noundef %244) #10, !dbg !1399
    #dbg_value(float %245, !1135, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1139)
  %246 = getelementptr inbounds nuw i8, ptr %1, i64 464, !dbg !1400
  %247 = load float, ptr %246, align 8, !dbg !1400
  %248 = getelementptr inbounds nuw i8, ptr %1, i64 488, !dbg !1401
  %249 = load float, ptr %248, align 8, !dbg !1401
  %250 = fadd float %247, %249, !dbg !1402
  %251 = call float @Rand_FloatRange(float noundef %247, float noundef %250) #10, !dbg !1403
    #dbg_value(float %251, !1135, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1139)
  %252 = fsub float %245, %239, !dbg !1404
  %253 = load float, ptr %131, align 4, !dbg !1405
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 364, !dbg !1406
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !1406
  %256 = fmul float %253, %255, !dbg !1407
  %257 = fdiv float %252, %256, !dbg !1408
  %258 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !1409
  store float %257, ptr %258, align 4, !dbg !1410
  %259 = fsub float %251, %245, !dbg !1411
  %260 = load float, ptr addrspace(271) %254, align 4, !dbg !1412
  %261 = fsub float 1.000000e+00, %260, !dbg !1413
  %262 = fmul float %253, %261, !dbg !1414
  %263 = fdiv float %259, %262, !dbg !1415
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !1416
  store float %263, ptr %264, align 4, !dbg !1417
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1418
  store float %239, ptr %265, align 4, !dbg !1419
  %266 = load i32, ptr addrspace(271) %40, align 4, !dbg !1420
  %267 = and i32 %266, 2048, !dbg !1422
  %268 = icmp eq i32 %267, 0, !dbg !1423
  br i1 %268, label %283, label %269, !dbg !1424

269:                                              ; preds = %167
  %270 = getelementptr inbounds nuw i8, ptr %1, i64 552, !dbg !1425
  %271 = load float, ptr %270, align 8, !dbg !1425
  %272 = fmul float %271, 3.000000e+01, !dbg !1427
  %273 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !1428
  store float %272, ptr %273, align 4, !dbg !1429
  %274 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1430
  store float 0.000000e+00, ptr %274, align 4, !dbg !1431
  %275 = getelementptr inbounds nuw i8, ptr %1, i64 536, !dbg !1432
  %276 = getelementptr inbounds nuw i8, ptr %1, i64 540, !dbg !1433
  %277 = load float, ptr %276, align 4, !dbg !1433
  %278 = load float, ptr %275, align 8, !dbg !1434
  %279 = fsub float %277, %278, !dbg !1435
  %280 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1436
  store float %279, ptr %280, align 4, !dbg !1437
  %281 = load float, ptr %275, align 8, !dbg !1438
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !1439
  store float %281, ptr %282, align 4, !dbg !1440
  br label %283, !dbg !1441

283:                                              ; preds = %167, %269
  %284 = phi float [ %281, %269 ], [ 1.000000e+00, %167 ], !dbg !1442
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !1442
  store float %284, ptr %285, align 4, !dbg !1442
  %286 = load i32, ptr addrspace(271) %40, align 4, !dbg !1443
  %287 = and i32 %286, 4096, !dbg !1445
  %288 = icmp eq i32 %287, 0, !dbg !1446
  br i1 %288, label %319, label %289, !dbg !1447

289:                                              ; preds = %283
  %290 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !1448
  %291 = load float, ptr %290, align 8, !dbg !1448
  %292 = fmul float %291, 3.000000e+01, !dbg !1450
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1451
  store float %292, ptr %293, align 4, !dbg !1452
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1453
  store float 0.000000e+00, ptr %294, align 4, !dbg !1454
  %295 = getelementptr inbounds nuw i8, ptr %1, i64 256, !dbg !1455
  %296 = getelementptr inbounds nuw i8, ptr %1, i64 260, !dbg !1456
  %297 = load float, ptr %296, align 4, !dbg !1456
  %298 = load float, ptr %295, align 8, !dbg !1457
  %299 = fsub float %297, %298, !dbg !1458
  %300 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1459
  store float %299, ptr %300, align 4, !dbg !1460
  %301 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !1461
  %302 = getelementptr inbounds nuw i8, ptr %1, i64 276, !dbg !1462
  %303 = load float, ptr %302, align 4, !dbg !1462
  %304 = load float, ptr %301, align 8, !dbg !1463
  %305 = fsub float %303, %304, !dbg !1464
  %306 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !1465
  store float %305, ptr %306, align 4, !dbg !1466
  %307 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !1467
  %308 = getelementptr inbounds nuw i8, ptr %1, i64 292, !dbg !1468
  %309 = load float, ptr %308, align 4, !dbg !1468
  %310 = load float, ptr %307, align 8, !dbg !1469
  %311 = fsub float %309, %310, !dbg !1470
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1471
  store float %311, ptr %312, align 4, !dbg !1472
  %313 = load float, ptr %295, align 8, !dbg !1473
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !1474
  store float %313, ptr %314, align 4, !dbg !1475
  %315 = load float, ptr %301, align 8, !dbg !1476
  %316 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !1477
  store float %315, ptr %316, align 4, !dbg !1478
  %317 = load float, ptr %307, align 8, !dbg !1479
  %318 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !1480
  store float %317, ptr %318, align 4, !dbg !1481
  br label %319, !dbg !1482

319:                                              ; preds = %289, %283
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1483
  ret void, !dbg !1484
}

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_LinkNode(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef %2) local_unnamed_addr #5 !dbg !1092 {
    #dbg_value(ptr %0, !1091, !DIExpression(), !1488)
    #dbg_value(ptr %1, !1097, !DIExpression(), !1488)
    #dbg_value(ptr %2, !1098, !DIExpression(), !1488)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1489
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1490
  br i1 %5, label %6, label %8, !dbg !1491

6:                                                ; preds = %3
  %7 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1492
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !1493
  br label %13, !dbg !1494

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr %1, align 4, !dbg !1495
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 328, !dbg !1496
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !1497
  %11 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1498
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 324, !dbg !1499
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !1500
  br label %13

13:                                               ; preds = %8, %6
  %14 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1501
  store ptr addrspace(271) %14, ptr %1, align 4, !dbg !1501
  ret void, !dbg !1502
}

; Function Attrs: noimplicitfloat
declare !dbg !1503 dso_local float @Rand_FloatRange(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1509 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1512 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1513 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1516 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_StepNodes(ptr noundef captures(none) %0, float noundef %1) local_unnamed_addr #0 !dbg !1522 {
    #dbg_value(ptr %0, !1526, !DIExpression(), !1546)
    #dbg_value(float %1, !1527, !DIExpression(), !1546)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !1547
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1548
    #dbg_value(float poison, !1529, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1546)
    #dbg_value(float poison, !1529, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1546)
    #dbg_value(float poison, !1529, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1546)
    #dbg_value(ptr addrspace(271) poison, !1530, !DIExpression(), !1546)
    #dbg_value(float 0.000000e+00, !1531, !DIExpression(), !1546)
    #dbg_value(ptr addrspace(271) %4, !1528, !DIExpression(), !1546)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1549
  br i1 %5, label %361, label %6, !dbg !1550

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1551
  %8 = load ptr addrspace(271), ptr %7, align 8, !dbg !1552
    #dbg_value(ptr addrspace(271) %8, !1530, !DIExpression(), !1546)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 416
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 364
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 356
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 360
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 312
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 320
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 920
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 596
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 616
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 592
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 414
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 928
  br label %21, !dbg !1550

21:                                               ; preds = %6, %357
  %22 = phi ptr addrspace(271) [ %4, %6 ], [ %359, %357 ]
    #dbg_value(ptr addrspace(271) %22, !1528, !DIExpression(), !1546)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 316, !dbg !1553
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1553
  %25 = fcmp ogt float %24, 0.000000e+00, !dbg !1555
  br i1 %25, label %26, label %28, !dbg !1556

26:                                               ; preds = %21
  %27 = fadd float %24, -1.000000e+00, !dbg !1557
  store float %27, ptr addrspace(271) %23, align 4, !dbg !1559
  br label %357, !dbg !1560

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 244, !dbg !1561
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1561
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 248, !dbg !1562
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1562
  %33 = fdiv float %30, %32, !dbg !1563
  %34 = fcmp olt float %33, 0.000000e+00, !dbg !1564
  br i1 %34, label %38, label %35, !dbg !1565

35:                                               ; preds = %28
  %36 = fcmp ogt float %33, 1.000000e+00, !dbg !1566
  br i1 %36, label %38, label %37, !dbg !1567

37:                                               ; preds = %35
  br label %38, !dbg !1568

38:                                               ; preds = %37, %35, %28
  %39 = phi float [ 0.000000e+00, %28 ], [ %33, %37 ], [ 1.000000e+00, %35 ], !dbg !1569
    #dbg_value(float %39, !1531, !DIExpression(), !1546)
    #dbg_value(float 0.000000e+00, !1534, !DIExpression(), !1546)
  %40 = load i32, ptr addrspace(271) %9, align 4, !dbg !1570
  %41 = and i32 %40, 2048, !dbg !1572
  %42 = icmp eq i32 %41, 0, !dbg !1573
  br i1 %42, label %79, label %43, !dbg !1574

43:                                               ; preds = %38
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 256, !dbg !1575
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !1575
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 260, !dbg !1577
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1577
  %48 = fdiv float %45, %47, !dbg !1578
  %49 = fcmp olt float %48, 0.000000e+00, !dbg !1579
  br i1 %49, label %53, label %50, !dbg !1580

50:                                               ; preds = %43
  %51 = fcmp ogt float %48, 1.000000e+00, !dbg !1581
  br i1 %51, label %53, label %52, !dbg !1582

52:                                               ; preds = %50
  br label %53, !dbg !1583

53:                                               ; preds = %52, %50, %43
  %54 = phi float [ 0.000000e+00, %43 ], [ %48, %52 ], [ 1.000000e+00, %50 ], !dbg !1584
    #dbg_value(float %54, !1534, !DIExpression(), !1546)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 264, !dbg !1585
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !1585
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 268, !dbg !1586
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !1586
  %59 = fmul float %54, %58, !dbg !1587
  %60 = fadd float %56, %59, !dbg !1588
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 252, !dbg !1589
  store float %60, ptr addrspace(271) %61, align 4, !dbg !1590
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320, !dbg !1591
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1591
  %64 = and i32 %63, 65536, !dbg !1593
  %65 = icmp eq i32 %64, 0, !dbg !1594
  %66 = select i1 %65, float 1.000000e+00, float -1.000000e+00, !dbg !1595
  %67 = fadd float %45, %66, !dbg !1595
  store float %67, ptr addrspace(271) %44, align 4, !dbg !1596
  %68 = fcmp olt float %67, 0.000000e+00, !dbg !1597
  br i1 %68, label %69, label %71, !dbg !1599

69:                                               ; preds = %53
  %70 = xor i32 %63, 65536, !dbg !1600
  store i32 %70, ptr addrspace(271) %62, align 4, !dbg !1602
  br label %77, !dbg !1603

71:                                               ; preds = %53
  %72 = fcmp ugt float %47, %67, !dbg !1604
  br i1 %72, label %79, label %73, !dbg !1605

73:                                               ; preds = %71
  %74 = xor i32 %63, 65536, !dbg !1606
  store i32 %74, ptr addrspace(271) %62, align 4, !dbg !1607
  %75 = fcmp olt float %47, %67, !dbg !1608
  %76 = select i1 %75, float %47, float %67, !dbg !1609
  br label %77, !dbg !1609

77:                                               ; preds = %69, %73
  %78 = phi float [ 0.000000e+00, %69 ], [ %76, %73 ], !dbg !1610
  store float %78, ptr addrspace(271) %44, align 4, !dbg !1611
  br label %79, !dbg !1612

79:                                               ; preds = %71, %77, %38
    #dbg_value(float 0.000000e+00, !1533, !DIExpression(), !1546)
  %80 = load i32, ptr addrspace(271) %9, align 4, !dbg !1613
  %81 = and i32 %80, 4096, !dbg !1615
  %82 = icmp eq i32 %81, 0, !dbg !1616
  br i1 %82, label %130, label %83, !dbg !1617

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 276, !dbg !1618
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !1618
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 272, !dbg !1620
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !1620
  %88 = fdiv float %85, %87, !dbg !1621
  %89 = fcmp olt float %88, 0.000000e+00, !dbg !1622
  br i1 %89, label %93, label %90, !dbg !1623

90:                                               ; preds = %83
  %91 = fcmp ogt float %88, 1.000000e+00, !dbg !1624
  br i1 %91, label %93, label %92, !dbg !1625

92:                                               ; preds = %90
  br label %93, !dbg !1626

93:                                               ; preds = %92, %90, %83
  %94 = phi float [ 0.000000e+00, %83 ], [ %88, %92 ], [ 1.000000e+00, %90 ], !dbg !1627
    #dbg_value(float %94, !1533, !DIExpression(), !1546)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 292, !dbg !1628
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1629
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 280, !dbg !1630
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !1631
  %99 = fmul float %94, %98, !dbg !1632
  %100 = fadd float %96, %99, !dbg !1633
    #dbg_value(float %100, !1529, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1546)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 296, !dbg !1634
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !1634
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 284, !dbg !1635
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !1635
  %105 = fmul float %94, %104, !dbg !1636
  %106 = fadd float %102, %105, !dbg !1637
    #dbg_value(float %106, !1529, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1546)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 300, !dbg !1638
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !1638
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 288, !dbg !1639
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1639
  %111 = fmul float %94, %110, !dbg !1640
  %112 = fadd float %108, %111, !dbg !1641
    #dbg_value(float %112, !1529, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1546)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320, !dbg !1642
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !1642
  %115 = and i32 %114, 131072, !dbg !1644
  %116 = icmp eq i32 %115, 0, !dbg !1645
  %117 = select i1 %116, float 1.000000e+00, float -1.000000e+00, !dbg !1646
  %118 = fadd float %85, %117, !dbg !1646
  store float %118, ptr addrspace(271) %84, align 4, !dbg !1647
  %119 = fcmp olt float %118, 0.000000e+00, !dbg !1648
  br i1 %119, label %120, label %122, !dbg !1650

120:                                              ; preds = %93
  %121 = xor i32 %114, 131072, !dbg !1651
  store i32 %121, ptr addrspace(271) %113, align 4, !dbg !1653
  br label %128, !dbg !1654

122:                                              ; preds = %93
  %123 = fcmp ugt float %87, %118, !dbg !1655
  br i1 %123, label %130, label %124, !dbg !1656

124:                                              ; preds = %122
  %125 = xor i32 %114, 131072, !dbg !1657
  store i32 %125, ptr addrspace(271) %113, align 4, !dbg !1658
  %126 = fcmp olt float %87, %118, !dbg !1659
  %127 = select i1 %126, float %87, float %118, !dbg !1660
  br label %128, !dbg !1660

128:                                              ; preds = %120, %124
  %129 = phi float [ 0.000000e+00, %120 ], [ %127, %124 ], !dbg !1661
  store float %129, ptr addrspace(271) %84, align 4, !dbg !1662
  br label %130, !dbg !1663

130:                                              ; preds = %79, %122, %128
  %131 = phi float [ %100, %128 ], [ %100, %122 ], [ 1.000000e+00, %79 ], !dbg !1664
  %132 = phi float [ %106, %128 ], [ %106, %122 ], [ 1.000000e+00, %79 ], !dbg !1664
  %133 = phi float [ %112, %128 ], [ %112, %122 ], [ 1.000000e+00, %79 ], !dbg !1664
    #dbg_value(float %133, !1529, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1546)
    #dbg_value(float %132, !1529, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1546)
    #dbg_value(float %131, !1529, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1546)
  %134 = load float, ptr addrspace(271) %10, align 4, !dbg !1665
  %135 = fcmp olt float %39, %134, !dbg !1667
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 224, !dbg !1668
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !1668
  %138 = select i1 %135, i32 228, i32 232
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %138, !dbg !1668
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1668
  %141 = fadd float %140, %137, !dbg !1668
  store float %141, ptr addrspace(271) %136, align 4, !dbg !1668
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 220, !dbg !1669
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !1669
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 212, !dbg !1670
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !1671
  %146 = fadd float %143, %145, !dbg !1672
  store float %146, ptr addrspace(271) %144, align 4, !dbg !1673
  %147 = tail call float @EftMath_WrapAngle(float noundef %146) #10, !dbg !1674
  store float %147, ptr addrspace(271) %144, align 4, !dbg !1675
  %148 = load float, ptr addrspace(271) %11, align 4, !dbg !1676
  %149 = fcmp olt float %39, %148, !dbg !1678
  br i1 %149, label %150, label %155, !dbg !1679

150:                                              ; preds = %130
  %151 = load float, ptr addrspace(271) %29, align 4, !dbg !1680
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 236, !dbg !1682
  %153 = load float, ptr addrspace(271) %152, align 4, !dbg !1682
  %154 = fdiv float %151, %153, !dbg !1683
    #dbg_value(float %154, !1532, !DIExpression(), !1546)
  br label %155, !dbg !1684

155:                                              ; preds = %130, %150
  %156 = phi float [ %154, %150 ], [ 1.000000e+00, %130 ], !dbg !1685
    #dbg_value(float %156, !1532, !DIExpression(), !1546)
  %157 = load float, ptr addrspace(271) %12, align 4, !dbg !1686
  %158 = fcmp ugt float %157, %39, !dbg !1688
  br i1 %158, label %168, label %159, !dbg !1689

159:                                              ; preds = %155
  %160 = load float, ptr addrspace(271) %29, align 4, !dbg !1690
  %161 = load float, ptr addrspace(271) %31, align 4, !dbg !1692
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 240, !dbg !1693
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !1693
  %164 = fsub float %161, %163, !dbg !1694
  %165 = fsub float %160, %164, !dbg !1695
  %166 = fdiv float %165, %163, !dbg !1696
  %167 = fsub float 1.000000e+00, %166, !dbg !1697
    #dbg_value(float %167, !1532, !DIExpression(), !1546)
  br label %168, !dbg !1698

168:                                              ; preds = %159, %155
  %169 = phi float [ %167, %159 ], [ %156, %155 ], !dbg !1699
    #dbg_value(float %169, !1532, !DIExpression(), !1546)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 320, !dbg !1700
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1700
  %172 = and i32 %171, 2048, !dbg !1701
  %173 = icmp eq i32 %172, 0, !dbg !1702
  br i1 %173, label %217, label %174, !dbg !1703

174:                                              ; preds = %168
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 304, !dbg !1704
  %176 = load float, ptr addrspace(271) %175, align 4, !dbg !1704
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 308, !dbg !1705
  %178 = load float, ptr addrspace(271) %177, align 4, !dbg !1705
  %179 = fdiv float %176, %178, !dbg !1706
  %180 = fcmp olt float %179, 0.000000e+00, !dbg !1707
  br i1 %180, label %184, label %181, !dbg !1708

181:                                              ; preds = %174
  %182 = fcmp ogt float %179, 1.000000e+00, !dbg !1709
  br i1 %182, label %184, label %183, !dbg !1710

183:                                              ; preds = %181
  br label %184, !dbg !1711

184:                                              ; preds = %183, %181, %174
  %185 = phi float [ 0.000000e+00, %174 ], [ %179, %183 ], [ 1.000000e+00, %181 ], !dbg !1712
    #dbg_value(float %185, !1535, !DIExpression(), !1713)
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 144, !dbg !1714
  %187 = load float, ptr addrspace(271) %186, align 4, !dbg !1715
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 160, !dbg !1716
  %189 = load float, ptr addrspace(271) %188, align 4, !dbg !1717
  %190 = fmul float %185, %189, !dbg !1718
  %191 = fadd float %187, %190, !dbg !1719
  %192 = fmul float %131, %191, !dbg !1720
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !1721
  store float %192, ptr addrspace(271) %193, align 4, !dbg !1722
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 148, !dbg !1723
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !1723
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 164, !dbg !1724
  %197 = load float, ptr addrspace(271) %196, align 4, !dbg !1724
  %198 = fmul float %185, %197, !dbg !1725
  %199 = fadd float %195, %198, !dbg !1726
  %200 = fmul float %132, %199, !dbg !1727
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 132, !dbg !1728
  store float %200, ptr addrspace(271) %201, align 4, !dbg !1729
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 152, !dbg !1730
  %203 = load float, ptr addrspace(271) %202, align 4, !dbg !1730
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 168, !dbg !1731
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !1731
  %206 = fmul float %185, %205, !dbg !1732
  %207 = fadd float %203, %206, !dbg !1733
  %208 = fmul float %133, %207, !dbg !1734
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136, !dbg !1735
  store float %208, ptr addrspace(271) %209, align 4, !dbg !1736
  %210 = load float, ptr %13, align 8, !dbg !1737
  %211 = fcmp ugt float %210, %39, !dbg !1739
  br i1 %211, label %230, label %212, !dbg !1740

212:                                              ; preds = %184
  %213 = load float, ptr %14, align 8, !dbg !1741
  %214 = fcmp olt float %39, %213, !dbg !1742
  br i1 %214, label %215, label %230, !dbg !1743

215:                                              ; preds = %212
  %216 = fadd float %176, 1.000000e+00, !dbg !1744
  store float %216, ptr addrspace(271) %175, align 4, !dbg !1746
  br label %230, !dbg !1747

217:                                              ; preds = %168
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 144, !dbg !1748
  %219 = load float, ptr addrspace(271) %218, align 4, !dbg !1750
  %220 = fmul float %131, %219, !dbg !1751
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !1752
  store float %220, ptr addrspace(271) %221, align 4, !dbg !1753
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 148, !dbg !1754
  %223 = load float, ptr addrspace(271) %222, align 4, !dbg !1754
  %224 = fmul float %132, %223, !dbg !1755
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 132, !dbg !1756
  store float %224, ptr addrspace(271) %225, align 4, !dbg !1757
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 152, !dbg !1758
  %227 = load float, ptr addrspace(271) %226, align 4, !dbg !1758
  %228 = fmul float %133, %227, !dbg !1759
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 136, !dbg !1760
  store float %228, ptr addrspace(271) %229, align 4, !dbg !1761
  br label %230

230:                                              ; preds = %184, %212, %215, %217
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 156, !dbg !1762
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !1762
  %233 = fmul float %169, %232, !dbg !1763
  %234 = fmul float %1, %233, !dbg !1764
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !1765
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 140, !dbg !1766
  store float %234, ptr addrspace(271) %236, align 4, !dbg !1767
  %237 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !1768
  tail call void @Vec4_Clamp(ptr noundef %237, ptr noundef %237, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !1769
  %238 = load i32, ptr %15, align 8, !dbg !1770
  %239 = and i32 %238, 256, !dbg !1771
  %240 = icmp eq i32 %239, 0, !dbg !1772
  br i1 %240, label %296, label %241, !dbg !1773

241:                                              ; preds = %230
    #dbg_value(i8 0, !1540, !DIExpression(), !1774)
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 312, !dbg !1775
  %243 = load float, ptr addrspace(271) %242, align 4, !dbg !1775
  %244 = fcmp olt float %243, 0.000000e+00, !dbg !1777
  br i1 %244, label %253, label %245, !dbg !1778

245:                                              ; preds = %241
  %246 = load float, ptr %16, align 4, !dbg !1779
  %247 = fadd float %246, -1.000000e+00, !dbg !1782
  %248 = fcmp olt float %247, %243, !dbg !1783
  br i1 %248, label %249, label %251, !dbg !1784

249:                                              ; preds = %245
  %250 = fptoui float %247 to i8, !dbg !1785
    #dbg_value(i8 %250, !1540, !DIExpression(), !1774)
  br label %253, !dbg !1787

251:                                              ; preds = %245
  %252 = fptoui float %243 to i8, !dbg !1788
    #dbg_value(i8 %252, !1540, !DIExpression(), !1774)
  br label %253

253:                                              ; preds = %249, %251, %241
  %254 = phi i8 [ 0, %241 ], [ %250, %249 ], [ %252, %251 ], !dbg !1774
    #dbg_value(i8 %254, !1540, !DIExpression(), !1774)
  %255 = load i32, ptr addrspace(271) %170, align 4, !dbg !1790
  %256 = and i32 %255, 128, !dbg !1792
  %257 = icmp eq i32 %256, 0, !dbg !1793
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 176, !dbg !1794
  %259 = addrspacecast ptr addrspace(271) %258 to ptr, !dbg !1794
  %260 = zext i8 %254 to i64, !dbg !1794
  %261 = getelementptr inbounds nuw [4 x float], ptr %17, i64 %260, !dbg !1794
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 192, !dbg !1794
  %263 = addrspacecast ptr addrspace(271) %262 to ptr, !dbg !1794
  %264 = getelementptr inbounds nuw i8, ptr %261, i64 12, !dbg !1794
  br i1 %257, label %274, label %265, !dbg !1795

265:                                              ; preds = %253
  %266 = getelementptr inbounds nuw i8, ptr %261, i64 8, !dbg !1796
  %267 = load float, ptr %266, align 8, !dbg !1796
  %268 = getelementptr inbounds nuw i8, ptr %261, i64 4, !dbg !1798
  %269 = load float, ptr %268, align 4, !dbg !1798
  %270 = load float, ptr %261, align 8, !dbg !1799
  tail call void @Vec4_Set(ptr noundef %259, float noundef %267, float noundef %269, float noundef %270, float noundef %269) #10, !dbg !1800
  %271 = load float, ptr %266, align 8, !dbg !1801
  %272 = load float, ptr %264, align 4, !dbg !1802
  %273 = load float, ptr %261, align 8, !dbg !1803
  tail call void @Vec4_Set(ptr noundef %263, float noundef %271, float noundef %272, float noundef %273, float noundef %272) #10, !dbg !1804
  br label %283, !dbg !1805

274:                                              ; preds = %253
  %275 = load float, ptr %261, align 8, !dbg !1806
  %276 = getelementptr inbounds nuw i8, ptr %261, i64 4, !dbg !1808
  %277 = load float, ptr %276, align 4, !dbg !1808
  %278 = getelementptr inbounds nuw i8, ptr %261, i64 8, !dbg !1809
  %279 = load float, ptr %278, align 8, !dbg !1809
  tail call void @Vec4_Set(ptr noundef %259, float noundef %275, float noundef %277, float noundef %279, float noundef %277) #10, !dbg !1810
  %280 = load float, ptr %261, align 8, !dbg !1811
  %281 = load float, ptr %264, align 4, !dbg !1812
  %282 = load float, ptr %278, align 8, !dbg !1813
  tail call void @Vec4_Set(ptr noundef %263, float noundef %280, float noundef %281, float noundef %282, float noundef %281) #10, !dbg !1814
  br label %283

283:                                              ; preds = %274, %265
  %284 = load float, ptr %18, align 8, !dbg !1815
  %285 = fptosi float %284 to i32, !dbg !1817
  %286 = load i8, ptr addrspace(271) %19, align 2, !dbg !1818
  %287 = zext i8 %286 to i32, !dbg !1819
  %288 = srem i32 %285, %287, !dbg !1820
  %289 = icmp eq i32 %288, 0, !dbg !1821
  br i1 %289, label %290, label %296, !dbg !1822

290:                                              ; preds = %283
  %291 = load float, ptr addrspace(271) %242, align 4, !dbg !1823
  %292 = fadd float %291, 1.000000e+00, !dbg !1825
  store float %292, ptr addrspace(271) %242, align 4, !dbg !1826
  %293 = load float, ptr %16, align 4, !dbg !1827
  %294 = fcmp ugt float %293, %292, !dbg !1829
  br i1 %294, label %296, label %295, !dbg !1830

295:                                              ; preds = %290
  store float 0.000000e+00, ptr addrspace(271) %242, align 4, !dbg !1831
  br label %296, !dbg !1833

296:                                              ; preds = %283, %295, %290, %230
  %297 = load float, ptr addrspace(271) %236, align 4, !dbg !1834
  %298 = fcmp ogt float %297, 0.000000e+00, !dbg !1836
  br i1 %298, label %299, label %312, !dbg !1837

299:                                              ; preds = %296
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 224, !dbg !1838
  %301 = load float, ptr addrspace(271) %300, align 4, !dbg !1838
  %302 = fcmp ogt float %301, 0.000000e+00, !dbg !1839
  br i1 %302, label %303, label %312, !dbg !1840

303:                                              ; preds = %299
  %304 = load i32, ptr addrspace(271) %9, align 4, !dbg !1841
  %305 = and i32 %304, 16, !dbg !1844
  %306 = icmp eq i32 %305, 0, !dbg !1845
  br i1 %306, label %307, label %309, !dbg !1846

307:                                              ; preds = %303
  tail call void @Vu0Cur_Push() #10, !dbg !1847
  tail call void @Vu0Cur_LoadIdentity() #10, !dbg !1849
  %308 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1850
  tail call void @EftLink_BuildCorners(ptr noundef %308, ptr noundef nonnull %0) #11, !dbg !1851
  tail call void @Vu0Cur_Pop() #10, !dbg !1852
  br label %309, !dbg !1853

309:                                              ; preds = %307, %303
  %310 = load i32, ptr addrspace(271) %170, align 4, !dbg !1854
  %311 = or i32 %310, 64, !dbg !1855
  br label %315, !dbg !1856

312:                                              ; preds = %299, %296
  %313 = load i32, ptr addrspace(271) %170, align 4, !dbg !1857
  %314 = and i32 %313, -65, !dbg !1859
  br label %315

315:                                              ; preds = %312, %309
  %316 = phi i32 [ %314, %312 ], [ %311, %309 ], !dbg !1860
  store i32 %316, ptr addrspace(271) %170, align 4, !dbg !1860
  %317 = load float, ptr addrspace(271) %29, align 4, !dbg !1861
  %318 = fadd float %317, 1.000000e+00, !dbg !1862
  store float %318, ptr addrspace(271) %29, align 4, !dbg !1863
  %319 = load float, ptr addrspace(271) %31, align 4, !dbg !1864
  %320 = fcmp ugt float %319, %318, !dbg !1865
  br i1 %320, label %354, label %321, !dbg !1866

321:                                              ; preds = %315
    #dbg_value(i32 %316, !1543, !DIExpression(), !1867)
  %322 = and i32 %316, -2, !dbg !1868
  store i32 %322, ptr addrspace(271) %170, align 4, !dbg !1869
  %323 = load i32, ptr %15, align 8, !dbg !1870
  %324 = and i32 %323, 4, !dbg !1872
  %325 = icmp ne i32 %324, 0, !dbg !1873
  %326 = and i32 %316, 1024
  %327 = icmp eq i32 %326, 0
  %328 = select i1 %325, i1 true, i1 %327, !dbg !1874
  br i1 %328, label %329, label %354, !dbg !1874

329:                                              ; preds = %321
  store i32 0, ptr addrspace(271) %170, align 4, !dbg !1875
    #dbg_value(ptr %3, !1877, !DIExpression(), !1886)
    #dbg_value(ptr %20, !1880, !DIExpression(), !1886)
    #dbg_value(ptr poison, !1881, !DIExpression(), !1886)
  %330 = load ptr addrspace(271), ptr %3, align 4, !dbg !1888
  %331 = icmp eq ptr addrspace(271) %330, null, !dbg !1890
  br i1 %331, label %354, label %332, !dbg !1891

332:                                              ; preds = %329
  %333 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1892
    #dbg_value(ptr %333, !1881, !DIExpression(), !1886)
  %334 = getelementptr inbounds nuw i8, ptr %333, i64 328, !dbg !1893
  %335 = load ptr addrspace(271), ptr %334, align 4, !dbg !1893
  %336 = icmp eq ptr addrspace(271) %335, null, !dbg !1894
  %337 = getelementptr inbounds nuw i8, ptr %333, i64 324, !dbg !1895
  %338 = load ptr addrspace(271), ptr %337, align 4, !dbg !1895
  br i1 %336, label %339, label %345, !dbg !1896

339:                                              ; preds = %332
  %340 = addrspacecast ptr addrspace(271) %338 to ptr, !dbg !1897
    #dbg_value(ptr %340, !1881, !DIExpression(), !1886)
  %341 = icmp eq ptr %340, null, !dbg !1899
  br i1 %341, label %342, label %343, !dbg !1901

342:                                              ; preds = %339
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !1902
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !1904
  br label %354, !dbg !1905

343:                                              ; preds = %339
  store ptr addrspace(271) %338, ptr %3, align 4, !dbg !1906
  %344 = getelementptr inbounds nuw i8, ptr %340, i64 328, !dbg !1908
  store ptr addrspace(271) null, ptr %344, align 4, !dbg !1909
  br label %354

345:                                              ; preds = %332
  %346 = icmp eq ptr addrspace(271) %338, null, !dbg !1910
  br i1 %346, label %347, label %349, !dbg !1911

347:                                              ; preds = %345
    #dbg_value(ptr addrspace(271) %335, !1882, !DIExpression(), !1912)
  store ptr addrspace(271) %335, ptr %20, align 4, !dbg !1913
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 324, !dbg !1914
  store ptr addrspace(271) null, ptr addrspace(271) %348, align 4, !dbg !1915
  br label %354, !dbg !1916

349:                                              ; preds = %345
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 328, !dbg !1917
  store ptr addrspace(271) %335, ptr addrspace(271) %350, align 4, !dbg !1919
  %351 = load ptr addrspace(271), ptr %337, align 4, !dbg !1920
  %352 = load ptr addrspace(271), ptr %334, align 4, !dbg !1921
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 324, !dbg !1922
  store ptr addrspace(271) %351, ptr addrspace(271) %353, align 4, !dbg !1923
  br label %354

354:                                              ; preds = %349, %347, %343, %342, %329, %321, %315
  %355 = load i32, ptr addrspace(271) %170, align 4, !dbg !1924
  %356 = and i32 %355, -1025, !dbg !1925
  store i32 %356, ptr addrspace(271) %170, align 4, !dbg !1926
  br label %357, !dbg !1927

357:                                              ; preds = %354, %26
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 324, !dbg !1928
  %359 = load ptr addrspace(271), ptr addrspace(271) %358, align 4, !dbg !1929
    #dbg_value(ptr addrspace(271) %359, !1528, !DIExpression(), !1546)
  %360 = icmp eq ptr addrspace(271) %359, null, !dbg !1930
  br i1 %360, label %361, label %21, !dbg !1931, !llvm.loop !1932

361:                                              ; preds = %357, %2
  ret void, !dbg !1935
}

; Function Attrs: noimplicitfloat
declare !dbg !1936 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1939 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_BuildCorners(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1940 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1946
    #dbg_assign(i1 poison, !1945, !DIExpression(), !1946, ptr %3, !DIExpression(), !1947)
    #dbg_value(ptr %0, !1942, !DIExpression(), !1947)
    #dbg_value(ptr %1, !1943, !DIExpression(), !1947)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1948
  %5 = load ptr addrspace(271), ptr %4, align 8, !dbg !1949
    #dbg_value(ptr addrspace(271) %5, !1944, !DIExpression(), !1947)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1950
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1951
  %7 = load float, ptr %6, align 4, !dbg !1951
  %8 = fmul float %7, -5.000000e-01, !dbg !1952
  tail call void @Vec4_Set(ptr noundef %0, float noundef %8, float noundef %8, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1953
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1954
  %10 = load float, ptr %6, align 4, !dbg !1955
  %11 = fmul float %10, -5.000000e-01, !dbg !1956
  %12 = fmul float %10, 5.000000e-01, !dbg !1957
  tail call void @Vec4_Set(ptr noundef nonnull %9, float noundef %11, float noundef %12, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1958
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1959
  %14 = load float, ptr %6, align 4, !dbg !1960
  %15 = fmul float %14, 5.000000e-01, !dbg !1961
  %16 = fmul float %14, -5.000000e-01, !dbg !1962
  tail call void @Vec4_Set(ptr noundef nonnull %13, float noundef %15, float noundef %16, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1963
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1964
  %18 = load float, ptr %6, align 4, !dbg !1965
  %19 = fmul float %18, 5.000000e-01, !dbg !1966
  tail call void @Vec4_Set(ptr noundef nonnull %17, float noundef %19, float noundef %19, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !1967
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1968
  tail call void @Vu0Cur_Translate(ptr noundef nonnull %20) #10, !dbg !1969
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1970
  %22 = load float, ptr %21, align 8, !dbg !1970
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 880, !dbg !1971
  %24 = load float, ptr %23, align 8, !dbg !1971
  %25 = fmul float %22, %24, !dbg !1972
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !1973
  %27 = load float, ptr %26, align 4, !dbg !1973
  %28 = fmul float %25, %27, !dbg !1974
  tail call void @Vu0Cur_ScaleDiagUniform(float noundef %28) #10, !dbg !1975
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !1976
  %30 = load float, ptr %29, align 4, !dbg !1976
  tail call void @Vu0Cur_RotateZ(float noundef %30) #10, !dbg !1977
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1978
  %32 = load float, ptr %31, align 4, !dbg !1978
  tail call void @Vu0Cur_RotateX(float noundef %32) #10, !dbg !1979
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1980
  %34 = load float, ptr %33, align 4, !dbg !1980
  tail call void @Vu0Cur_RotateZ(float noundef %34) #10, !dbg !1981
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 416, !dbg !1982
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1982
  %37 = and i32 %36, 8192, !dbg !1984
  %38 = icmp eq i32 %37, 0, !dbg !1985
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1986
  br i1 %38, label %40, label %42, !dbg !1987

40:                                               ; preds = %2
  %41 = load float, ptr %23, align 8, !dbg !1988
  call void @Vec3_Scale(ptr noundef nonnull %3, ptr noundef nonnull %39, float noundef %41) #10, !dbg !1990
  call void @Vu0Cur_Translate(ptr noundef nonnull %3) #10, !dbg !1991
  br label %43, !dbg !1992

42:                                               ; preds = %2
  tail call void @Vu0Cur_Translate(ptr noundef nonnull %39) #10, !dbg !1993
  br label %43

43:                                               ; preds = %42, %40
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 904, !dbg !1995
  %45 = load float, ptr %44, align 8, !dbg !1995
  call void @Vu0Cur_RotateX(float noundef %45) #10, !dbg !1996
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 908, !dbg !1997
  %47 = load float, ptr %46, align 4, !dbg !1997
  call void @Vu0Cur_RotateY(float noundef %47) #10, !dbg !1998
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1999
  call void @Vu0Cur_Translate(ptr noundef nonnull %48) #10, !dbg !2000
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %0, ptr noundef nonnull %0) #10, !dbg !2001
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %9, ptr noundef nonnull %9) #10, !dbg !2002
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %13, ptr noundef nonnull %13) #10, !dbg !2003
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %17) #10, !dbg !2004
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !2005
  ret void, !dbg !2006
}

; Function Attrs: noimplicitfloat
declare !dbg !2007 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_UnlinkNode(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #5 !dbg !1878 {
    #dbg_value(ptr %0, !1877, !DIExpression(), !2008)
    #dbg_value(ptr %1, !1880, !DIExpression(), !2008)
    #dbg_value(ptr %2, !1881, !DIExpression(), !2008)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !2009
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2010
  br i1 %5, label %27, label %6, !dbg !2011

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 328, !dbg !2012
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2012
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2013
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 324, !dbg !2014
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2014
  br i1 %9, label %12, label %18, !dbg !2015

12:                                               ; preds = %6
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2016
    #dbg_value(ptr %13, !1881, !DIExpression(), !2008)
  %14 = icmp eq ptr %13, null, !dbg !2017
  br i1 %14, label %15, label %16, !dbg !2018

15:                                               ; preds = %12
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !2019
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !2020
  br label %27, !dbg !2021

16:                                               ; preds = %12
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !2022
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 328, !dbg !2023
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !2024
  br label %27

18:                                               ; preds = %6
  %19 = icmp eq ptr addrspace(271) %11, null, !dbg !2025
  br i1 %19, label %20, label %22, !dbg !2026

20:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) %8, !1882, !DIExpression(), !2027)
  store ptr addrspace(271) %8, ptr %1, align 4, !dbg !2028
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 324, !dbg !2029
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !2030
  br label %27, !dbg !2031

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 328, !dbg !2032
  store ptr addrspace(271) %8, ptr addrspace(271) %23, align 4, !dbg !2033
  %24 = load ptr addrspace(271), ptr %10, align 4, !dbg !2034
  %25 = load ptr addrspace(271), ptr %7, align 4, !dbg !2035
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 324, !dbg !2036
  store ptr addrspace(271) %24, ptr addrspace(271) %26, align 4, !dbg !2037
  br label %27

27:                                               ; preds = %20, %22, %15, %16, %3
  ret void, !dbg !2038
}

; Function Attrs: noimplicitfloat
declare !dbg !2039 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2042 dso_local void @Vu0Cur_ScaleDiagUniform(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2045 dso_local void @Vu0Cur_RotateZ(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2046 dso_local void @Vu0Cur_RotateX(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2047 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2050 dso_local void @Vu0Cur_RotateY(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2051 dso_local void @Vu0Cur_MulVec4(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_DrawBillboardClipped(ptr noundef %0, float noundef %1, float noundef %2, ptr noundef %3, ptr noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, i32 noundef %10, i32 noundef %11, i64 noundef %12, float noundef %13) local_unnamed_addr #0 !dbg !2052 {
  %15 = alloca [9 x %struct.EftWVert], align 16, !DIAssignID !2084
    #dbg_assign(i1 poison, !2070, !DIExpression(), !2084, ptr %15, !DIExpression(), !2085)
  %16 = alloca %struct.Mtx44, align 4, !DIAssignID !2086
    #dbg_assign(i1 poison, !2071, !DIExpression(), !2086, ptr %16, !DIExpression(), !2085)
  %17 = alloca %struct.Mtx44, align 4, !DIAssignID !2087
    #dbg_assign(i1 poison, !2078, !DIExpression(), !2087, ptr %17, !DIExpression(), !2085)
  %18 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2088
    #dbg_assign(i1 poison, !2079, !DIExpression(), !2088, ptr %18, !DIExpression(), !2085)
  %19 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2089
    #dbg_assign(i1 poison, !2080, !DIExpression(), !2089, ptr %19, !DIExpression(), !2085)
  %20 = alloca %struct.EftWIVec, align 16, !DIAssignID !2090
    #dbg_assign(i1 poison, !2081, !DIExpression(), !2090, ptr %20, !DIExpression(), !2085)
    #dbg_value(ptr %0, !2056, !DIExpression(), !2085)
    #dbg_value(float %1, !2057, !DIExpression(), !2085)
    #dbg_value(float %2, !2058, !DIExpression(), !2085)
    #dbg_value(ptr %3, !2059, !DIExpression(), !2085)
    #dbg_value(ptr %4, !2060, !DIExpression(), !2085)
    #dbg_value(float %5, !2061, !DIExpression(), !2085)
    #dbg_value(float %6, !2062, !DIExpression(), !2085)
    #dbg_value(float %7, !2063, !DIExpression(), !2085)
    #dbg_value(float %8, !2064, !DIExpression(), !2085)
    #dbg_value(float %9, !2065, !DIExpression(), !2085)
    #dbg_value(i32 %10, !2066, !DIExpression(), !2085)
    #dbg_value(i32 %11, !2067, !DIExpression(), !2085)
    #dbg_value(i64 %12, !2068, !DIExpression(), !2085)
    #dbg_value(float %13, !2069, !DIExpression(), !2085)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #9, !dbg !2091
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #9, !dbg !2092
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #9, !dbg !2093
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #9, !dbg !2094
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #9, !dbg !2095
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #9, !dbg !2096
  %21 = fneg float %1, !dbg !2097
  %22 = fneg float %2, !dbg !2098
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %21, float noundef %22, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2099
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !2100
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %1, float noundef %22, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2101
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !2102
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %21, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2103
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !2104
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %1, float noundef %2, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2105
  %26 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2106
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 67232, !dbg !2107
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2108
  call void @Mtx_Translate(ptr noundef nonnull %16, ptr noundef %28, ptr noundef %4) #10, !dbg !2109
  call void @Mtx_RotateZ(ptr noundef nonnull %16, ptr noundef nonnull %16, float noundef %9) #10, !dbg !2110
  %29 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2111
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 64, !dbg !2112
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2113
  call void @Mtx_InverseRT(ptr noundef nonnull %17, ptr noundef %31) #10, !dbg !2114
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !2115
  store float 0.000000e+00, ptr %32, align 4, !dbg !2116, !DIAssignID !2117
    #dbg_assign(float 0.000000e+00, !2078, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2117, ptr %32, !DIExpression(), !2085)
  %33 = getelementptr inbounds nuw i8, ptr %17, i64 52, !dbg !2118
  store float 0.000000e+00, ptr %33, align 4, !dbg !2119, !DIAssignID !2120
    #dbg_assign(float 0.000000e+00, !2078, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2120, ptr %33, !DIExpression(), !2085)
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 56, !dbg !2121
  store float 0.000000e+00, ptr %34, align 4, !dbg !2122, !DIAssignID !2123
    #dbg_assign(float 0.000000e+00, !2078, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2123, ptr %34, !DIExpression(), !2085)
  call void @Mtx_Mul(ptr noundef nonnull %16, ptr noundef nonnull %17, ptr noundef nonnull %16) #10, !dbg !2124
    #dbg_value(i32 0, !2082, !DIExpression(), !2085)
    #dbg_value(i64 0, !2082, !DIExpression(), !2085)
  call void @Mtx_MulVec4(ptr noundef nonnull %18, ptr noundef nonnull %16, ptr noundef nonnull %18) #10, !dbg !2125
  call void @Vec3_Add(ptr noundef nonnull %18, ptr noundef nonnull %18, ptr noundef %0) #10, !dbg !2128
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !2129
  store float 1.000000e+00, ptr %35, align 4, !dbg !2130
    #dbg_value(i64 1, !2082, !DIExpression(), !2085)
  call void @Mtx_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %16, ptr noundef nonnull %23) #10, !dbg !2125
  call void @Vec3_Add(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef %0) #10, !dbg !2128
  %36 = getelementptr inbounds nuw i8, ptr %18, i64 28, !dbg !2129
  store float 1.000000e+00, ptr %36, align 4, !dbg !2131
    #dbg_value(i64 2, !2082, !DIExpression(), !2085)
  call void @Mtx_MulVec4(ptr noundef nonnull %24, ptr noundef nonnull %16, ptr noundef nonnull %24) #10, !dbg !2125
  call void @Vec3_Add(ptr noundef nonnull %24, ptr noundef nonnull %24, ptr noundef %0) #10, !dbg !2128
  %37 = getelementptr inbounds nuw i8, ptr %18, i64 44, !dbg !2129
  store float 1.000000e+00, ptr %37, align 4, !dbg !2132
    #dbg_value(i64 3, !2082, !DIExpression(), !2085)
  call void @Mtx_MulVec4(ptr noundef nonnull %25, ptr noundef nonnull %16, ptr noundef nonnull %25) #10, !dbg !2125
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef %0) #10, !dbg !2128
  %38 = getelementptr inbounds nuw i8, ptr %18, i64 60, !dbg !2129
  store float 1.000000e+00, ptr %38, align 4, !dbg !2133
    #dbg_value(i64 4, !2082, !DIExpression(), !2085)
  %39 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %20, ptr noundef %0) #10, !dbg !2134
  %40 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !2135
  %41 = load i32, ptr %40, align 8, !dbg !2135
    #dbg_value(i32 %41, !2083, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_stack_value), !2085)
  %42 = icmp sgt i32 %41, -1, !dbg !2136
  br i1 %42, label %43, label %53, !dbg !2138

43:                                               ; preds = %14
  %44 = lshr i32 %41, 8, !dbg !2139
    #dbg_value(i32 %44, !2083, !DIExpression(), !2085)
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %5, float noundef %6, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !2140
  %45 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !2142
  call void @Vec4_Set(ptr noundef nonnull %45, float noundef %7, float noundef %6, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !2143
  %46 = getelementptr inbounds nuw i8, ptr %19, i64 32, !dbg !2144
  call void @Vec4_Set(ptr noundef nonnull %46, float noundef %5, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !2145
  %47 = getelementptr inbounds nuw i8, ptr %19, i64 48, !dbg !2146
  call void @Vec4_Set(ptr noundef nonnull %47, float noundef %7, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #10, !dbg !2147
    #dbg_value(i32 0, !2082, !DIExpression(), !2085)
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 48
  %49 = getelementptr inbounds nuw i8, ptr %15, i64 96
  %50 = uitofp nneg i32 %44 to float
  %51 = fmul float %13, %50
  %52 = fptosi float %51 to i32
    #dbg_value(i64 0, !2082, !DIExpression(), !2085)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %18, ptr noundef nonnull %19, ptr noundef %3) #10, !dbg !2148
  call void @ClipVtx_Set(ptr noundef nonnull %48, ptr noundef nonnull %23, ptr noundef nonnull %45, ptr noundef %3) #10, !dbg !2151
  call void @ClipVtx_Set(ptr noundef nonnull %49, ptr noundef nonnull %24, ptr noundef nonnull %46, ptr noundef %3) #10, !dbg !2152
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %15, i32 noundef %10, i32 noundef 0, i32 noundef 0, i32 noundef %11, i32 noundef 0, i64 noundef %12, i32 noundef %52) #10, !dbg !2153
    #dbg_value(i64 1, !2082, !DIExpression(), !2085)
  call void @ClipVtx_Set(ptr noundef nonnull %15, ptr noundef nonnull %23, ptr noundef nonnull %45, ptr noundef %3) #10, !dbg !2148
  call void @ClipVtx_Set(ptr noundef nonnull %48, ptr noundef nonnull %24, ptr noundef nonnull %46, ptr noundef %3) #10, !dbg !2151
  call void @ClipVtx_Set(ptr noundef nonnull %49, ptr noundef nonnull %25, ptr noundef nonnull %47, ptr noundef %3) #10, !dbg !2152
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %15, i32 noundef %10, i32 noundef 0, i32 noundef 0, i32 noundef %11, i32 noundef 0, i64 noundef %12, i32 noundef %52) #10, !dbg !2153
    #dbg_value(i64 2, !2082, !DIExpression(), !2085)
  br label %53, !dbg !2154

53:                                               ; preds = %43, %14
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #9, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #9, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #9, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #9, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #9, !dbg !2154
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #9, !dbg !2154
  ret void, !dbg !2155
}

; Function Attrs: noimplicitfloat
declare !dbg !2156 dso_local void @Mtx_Translate(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2160 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2163 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2166 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2169 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2172 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2173 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2176 dso_local void @EftGfx_DrawPolyFixedZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_DrawBillboard(ptr noundef initializes((12, 16)) %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, i32 noundef %4, i32 noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, i32 noundef %11, i32 noundef %12, i64 noundef %13) local_unnamed_addr #0 !dbg !2179 {
  %15 = alloca %struct.Mtx44, align 4, !DIAssignID !2235
    #dbg_assign(i1 poison, !2197, !DIExpression(), !2235, ptr %15, !DIExpression(), !2236)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !2237
    #dbg_assign(i1 poison, !2198, !DIExpression(), !2237, ptr %16, !DIExpression(), !2236)
  %17 = alloca %struct.Vec4, align 4, !DIAssignID !2238
    #dbg_assign(i1 poison, !2199, !DIExpression(), !2238, ptr %17, !DIExpression(), !2236)
  %18 = alloca %struct.Vec4, align 4, !DIAssignID !2239
    #dbg_assign(i1 poison, !2200, !DIExpression(), !2239, ptr %18, !DIExpression(), !2236)
  %19 = alloca %struct.Vec4, align 4, !DIAssignID !2240
    #dbg_assign(i1 poison, !2201, !DIExpression(), !2240, ptr %19, !DIExpression(), !2236)
  %20 = alloca %struct.Vec4, align 4, !DIAssignID !2241
    #dbg_assign(i1 poison, !2202, !DIExpression(), !2241, ptr %20, !DIExpression(), !2236)
  %21 = alloca %struct.EftWIVec, align 16, !DIAssignID !2242
    #dbg_assign(i1 poison, !2203, !DIExpression(), !2242, ptr %21, !DIExpression(), !2236)
  %22 = alloca %struct.EftWIVec, align 16, !DIAssignID !2243
    #dbg_assign(i1 poison, !2204, !DIExpression(), !2243, ptr %22, !DIExpression(), !2236)
  %23 = alloca %struct.EftWIVec, align 16, !DIAssignID !2244
    #dbg_assign(i1 poison, !2205, !DIExpression(), !2244, ptr %23, !DIExpression(), !2236)
  %24 = alloca %struct.EftWIVec, align 16, !DIAssignID !2245
    #dbg_assign(i1 poison, !2206, !DIExpression(), !2245, ptr %24, !DIExpression(), !2236)
  %25 = alloca %struct.EftWIVec, align 16, !DIAssignID !2246
    #dbg_assign(i1 poison, !2207, !DIExpression(), !2246, ptr %25, !DIExpression(), !2236)
    #dbg_value(ptr %0, !2183, !DIExpression(), !2236)
    #dbg_value(float %1, !2184, !DIExpression(), !2236)
    #dbg_value(float %2, !2185, !DIExpression(), !2236)
    #dbg_value(ptr %3, !2186, !DIExpression(), !2236)
    #dbg_value(i32 %4, !2187, !DIExpression(), !2236)
    #dbg_value(i32 %5, !2188, !DIExpression(), !2236)
    #dbg_value(float %6, !2189, !DIExpression(), !2236)
    #dbg_value(float %7, !2190, !DIExpression(), !2236)
    #dbg_value(float %8, !2191, !DIExpression(), !2236)
    #dbg_value(float %9, !2192, !DIExpression(), !2236)
    #dbg_value(float %10, !2193, !DIExpression(), !2236)
    #dbg_value(i32 %11, !2194, !DIExpression(), !2236)
    #dbg_value(i32 %12, !2195, !DIExpression(), !2236)
    #dbg_value(i64 %13, !2196, !DIExpression(), !2236)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #9, !dbg !2247
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #9, !dbg !2248
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #9, !dbg !2249
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #9, !dbg !2250
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #9, !dbg !2251
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #9, !dbg !2252
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #9, !dbg !2253
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #9, !dbg !2254
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #9, !dbg !2255
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #9, !dbg !2256
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #9, !dbg !2257
  %26 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2258
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 564, !dbg !2259
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !2260
    #dbg_value(float %28, !2208, !DIExpression(), !2236)
    #dbg_value(i32 1, !2223, !DIExpression(), !2236)
    #dbg_value(float 1.000000e+00, !2229, !DIExpression(), !2261)
    #dbg_value(float 1.000000e+00, !2231, !DIExpression(), !2261)
  %29 = tail call float @Port_WideFactor() #10, !dbg !2262
  %30 = fmul float %29, 0x3FF2AAAAA0000000, !dbg !2263
    #dbg_value(float %30, !2232, !DIExpression(), !2261)
    #dbg_value(float 1.000000e+00, !2233, !DIExpression(), !2261)
    #dbg_value(ptr %16, !2234, !DIExpression(), !2261)
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef 1.000000e+00, float noundef %30, float noundef 1.000000e+00, float noundef 1.000000e+00) #10, !dbg !2264
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2265
  store float 1.000000e+00, ptr %31, align 4, !dbg !2266
  %32 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %21, ptr noundef %0) #10, !dbg !2267
  %33 = fptosi float %1 to i32, !dbg !2268
    #dbg_value(i32 %33, !2209, !DIExpression(), !2236)
  %34 = fptosi float %2 to i32, !dbg !2269
    #dbg_value(i32 %34, !2210, !DIExpression(), !2236)
  %35 = fmul float %28, 4.096000e+03, !dbg !2270
    #dbg_value(float %35, !2208, !DIExpression(), !2236)
  %36 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !2271
  %37 = load i32, ptr %36, align 8, !dbg !2271
  %38 = ashr i32 %37, 8, !dbg !2272
    #dbg_value(i32 %38, !2213, !DIExpression(), !2236)
  %39 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !2273
  %40 = load i32, ptr %39, align 4, !dbg !2273
  %41 = sitofp i32 %40 to float, !dbg !2274
  %42 = fdiv float %35, %41, !dbg !2275
    #dbg_value(float %42, !2208, !DIExpression(), !2236)
  %43 = fptosi float %42 to i32, !dbg !2276
    #dbg_value(i32 %43, !2211, !DIExpression(), !2236)
  %44 = mul nsw i32 %43, %33, !dbg !2277
  %45 = ashr i32 %44, 12, !dbg !2278
    #dbg_value(i32 %45, !2209, !DIExpression(), !2236)
  %46 = mul nsw i32 %43, %34, !dbg !2279
  %47 = ashr i32 %46, 12, !dbg !2280
    #dbg_value(i32 %47, !2210, !DIExpression(), !2236)
    #dbg_value(i32 poison, !2187, !DIExpression(), !2236)
    #dbg_value(i32 poison, !2212, !DIExpression(), !2236)
  call void asm sideeffect "", "~{dirflag},~{fpsr},~{flags}"() #9, !dbg !2281, !srcloc !2282
  %48 = icmp slt i32 %45, 2, !dbg !2283
  %49 = icmp slt i32 %47, 2
  %50 = select i1 %48, i1 true, i1 %49, !dbg !2285
  br i1 %50, label %215, label %51, !dbg !2285

51:                                               ; preds = %14
  %52 = mul i32 %5, %43, !dbg !2286
  %53 = ashr i32 %52, 12, !dbg !2288
  %54 = sub i32 0, %52, !dbg !2288
  %55 = ashr i32 %54, 12, !dbg !2288
  %56 = sub nsw i32 0, %55, !dbg !2288
  %57 = icmp slt i32 %5, 0, !dbg !2288
  %58 = select i1 %57, i32 %56, i32 %53, !dbg !2288
    #dbg_value(i32 %58, !2212, !DIExpression(), !2236)
  %59 = mul i32 %4, %43, !dbg !2289
  %60 = ashr i32 %59, 12, !dbg !2291
  %61 = sub i32 0, %59, !dbg !2291
  %62 = ashr i32 %61, 12, !dbg !2291
  %63 = sub nsw i32 0, %62, !dbg !2291
  %64 = icmp slt i32 %4, 0, !dbg !2291
  %65 = select i1 %64, i32 %63, i32 %60, !dbg !2291
    #dbg_value(i32 %65, !2187, !DIExpression(), !2236)
  %66 = sub nsw i32 %65, %45, !dbg !2292
  %67 = sitofp i32 %66 to float, !dbg !2293
  %68 = sub nsw i32 %58, %47, !dbg !2294
  %69 = sitofp i32 %68 to float, !dbg !2295
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %67, float noundef %69, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2296
  %70 = add nsw i32 %58, %47, !dbg !2297
  %71 = sitofp i32 %70 to float, !dbg !2298
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %67, float noundef %71, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2299
  %72 = add nsw i32 %65, %45, !dbg !2300
  %73 = sitofp i32 %72 to float, !dbg !2301
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %73, float noundef %69, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2302
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %73, float noundef %71, float noundef 0.000000e+00, float noundef 1.000000e+00) #10, !dbg !2303
  %74 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2304
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 67232, !dbg !2305
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !2306
  call void @Mtx_RotateZ(ptr noundef nonnull %15, ptr noundef %76, float noundef %10) #10, !dbg !2307
  call void @Mtx_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %15, ptr noundef nonnull %17) #10, !dbg !2308
  call void @Mtx_MulVec4(ptr noundef nonnull %18, ptr noundef nonnull %15, ptr noundef nonnull %18) #10, !dbg !2309
  call void @Mtx_MulVec4(ptr noundef nonnull %19, ptr noundef nonnull %15, ptr noundef nonnull %19) #10, !dbg !2310
  call void @Mtx_MulVec4(ptr noundef nonnull %20, ptr noundef nonnull %15, ptr noundef nonnull %20) #10, !dbg !2311
  call void @Vec4_Mul(ptr noundef nonnull %17, ptr noundef nonnull %17, ptr noundef nonnull %16) #10, !dbg !2312
  call void @Vec4_Mul(ptr noundef nonnull %18, ptr noundef nonnull %18, ptr noundef nonnull %16) #10, !dbg !2313
  call void @Vec4_Mul(ptr noundef nonnull %19, ptr noundef nonnull %19, ptr noundef nonnull %16) #10, !dbg !2314
  call void @Vec4_Mul(ptr noundef nonnull %20, ptr noundef nonnull %20, ptr noundef nonnull %16) #10, !dbg !2315
  call void @Vec4_ToInt(ptr noundef nonnull %22, ptr noundef nonnull %17) #10, !dbg !2316
  call void @Vec4_ToInt(ptr noundef nonnull %23, ptr noundef nonnull %18) #10, !dbg !2317
  call void @Vec4_ToInt(ptr noundef nonnull %24, ptr noundef nonnull %19) #10, !dbg !2318
  call void @Vec4_ToInt(ptr noundef nonnull %25, ptr noundef nonnull %20) #10, !dbg !2319
  %77 = load i32, ptr %21, align 16, !dbg !2320
  %78 = load i32, ptr %22, align 16, !dbg !2322
  %79 = add nsw i32 %78, %77, !dbg !2323
  %80 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !2324
  %81 = load i32, ptr %80, align 4, !dbg !2324
  %82 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !2325
  %83 = load i32, ptr %82, align 4, !dbg !2325
  %84 = add nsw i32 %83, %81, !dbg !2326
  %85 = load i32, ptr %36, align 8, !dbg !2327
    #dbg_value(i32 %79, !2328, !DIExpression(), !2335)
    #dbg_value(i32 %84, !2333, !DIExpression(), !2335)
    #dbg_value(i32 %85, !2334, !DIExpression(), !2335)
  %86 = icmp slt i32 %85, 1, !dbg !2337
  %87 = add i32 %79, -65520, !dbg !2339
  %88 = icmp ult i32 %87, -65519, !dbg !2339
  %89 = add i32 %84, -65520, !dbg !2339
  %90 = icmp ult i32 %89, -65519, !dbg !2339
  %91 = or i1 %88, %90, !dbg !2339
  %92 = or i1 %86, %91, !dbg !2339
  br i1 %92, label %215, label %93, !dbg !2340

93:                                               ; preds = %51
  %94 = load i32, ptr %23, align 16, !dbg !2341
  %95 = add nsw i32 %94, %77, !dbg !2343
  %96 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !2344
  %97 = load i32, ptr %96, align 4, !dbg !2344
  %98 = add nsw i32 %97, %81, !dbg !2345
    #dbg_value(i32 %95, !2328, !DIExpression(), !2346)
    #dbg_value(i32 %98, !2333, !DIExpression(), !2346)
    #dbg_value(i32 %85, !2334, !DIExpression(), !2346)
  %99 = add i32 %95, -65520, !dbg !2348
  %100 = icmp ult i32 %99, -65519, !dbg !2348
  %101 = add i32 %98, -65520, !dbg !2348
  %102 = icmp ult i32 %101, -65519, !dbg !2348
  %103 = or i1 %100, %102, !dbg !2348
  br i1 %103, label %215, label %104, !dbg !2349

104:                                              ; preds = %93
  %105 = load i32, ptr %24, align 16, !dbg !2350
  %106 = add nsw i32 %105, %77, !dbg !2352
  %107 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !2353
  %108 = load i32, ptr %107, align 4, !dbg !2353
  %109 = add nsw i32 %108, %81, !dbg !2354
    #dbg_value(i32 %106, !2328, !DIExpression(), !2355)
    #dbg_value(i32 %109, !2333, !DIExpression(), !2355)
    #dbg_value(i32 %85, !2334, !DIExpression(), !2355)
  %110 = add i32 %106, -65520, !dbg !2357
  %111 = icmp ult i32 %110, -65519, !dbg !2357
  %112 = add i32 %109, -65520, !dbg !2357
  %113 = icmp ult i32 %112, -65519, !dbg !2357
  %114 = or i1 %111, %113, !dbg !2357
  br i1 %114, label %215, label %115, !dbg !2358

115:                                              ; preds = %104
  %116 = load i32, ptr %25, align 16, !dbg !2359
  %117 = add nsw i32 %116, %77, !dbg !2361
  %118 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !2362
  %119 = load i32, ptr %118, align 4, !dbg !2362
  %120 = add nsw i32 %119, %81, !dbg !2363
    #dbg_value(i32 %117, !2328, !DIExpression(), !2364)
    #dbg_value(i32 %120, !2333, !DIExpression(), !2364)
    #dbg_value(i32 %85, !2334, !DIExpression(), !2364)
  %121 = add i32 %117, -65520, !dbg !2366
  %122 = icmp ult i32 %121, -65519, !dbg !2366
  %123 = add i32 %120, -65520, !dbg !2366
  %124 = icmp ult i32 %123, -65519, !dbg !2366
  %125 = or i1 %122, %124, !dbg !2366
  br i1 %125, label %215, label %126, !dbg !2367

126:                                              ; preds = %115
  %127 = icmp eq i32 %12, 0, !dbg !2368
  br i1 %127, label %129, label %128, !dbg !2370

128:                                              ; preds = %126
  store i32 16777215, ptr %36, align 8, !dbg !2371, !DIAssignID !2373
    #dbg_assign(i32 16777215, !2203, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2373, ptr %36, !DIExpression(), !2236)
  br label %129, !dbg !2374

129:                                              ; preds = %128, %126
  %130 = phi i32 [ 16777215, %128 ], [ %85, %126 ], !dbg !2375
    #dbg_value(i32 %130, !2214, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_constu, 8, DW_OP_shl, DW_OP_stack_value), !2236)
  %131 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2376
    #dbg_value(ptr addrspace(271) %131, !2227, !DIExpression(), !2236)
    #dbg_value(!DIArgList(i32 %77, i32 %78), !2215, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %81, i32 %83), !2216, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %77, i32 %94), !2217, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %81, i32 %97), !2218, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %77, i32 %105), !2219, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %81, i32 %108), !2220, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(!DIArgList(i32 %77, i32 %116), !2221, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 128, !dbg !2377
  store ptr addrspace(271) %132, ptr @gOtCur, align 4, !dbg !2378
    #dbg_value(!DIArgList(i32 poison, i32 poison), !2222, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
  %133 = icmp eq ptr addrspace(271) %131, null, !dbg !2379
  br i1 %133, label %215, label %134, !dbg !2381

134:                                              ; preds = %129
    #dbg_value(!DIArgList(i32 %81, i32 %119), !2222, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2236)
    #dbg_value(i32 %120, !2222, !DIExpression(), !2236)
    #dbg_value(i32 %117, !2221, !DIExpression(), !2236)
    #dbg_value(i32 %109, !2220, !DIExpression(), !2236)
    #dbg_value(i32 %106, !2219, !DIExpression(), !2236)
    #dbg_value(i32 %98, !2218, !DIExpression(), !2236)
    #dbg_value(i32 %95, !2217, !DIExpression(), !2236)
    #dbg_value(i32 %84, !2216, !DIExpression(), !2236)
    #dbg_value(i32 %79, !2215, !DIExpression(), !2236)
    #dbg_value(i32 %130, !2214, !DIExpression(DW_OP_constu, 16776960, DW_OP_and, DW_OP_stack_value), !2236)
  %135 = icmp sgt i32 %11, 1, !dbg !2382
    #dbg_value(i1 %135, !2224, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2236)
  %136 = select i1 %135, i64 596, i64 84, !dbg !2383
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 32, !dbg !2384
  store i64 %136, ptr addrspace(271) %137, align 8, !dbg !2385
  store i32 536870919, ptr addrspace(271) %131, align 8, !dbg !2386
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 8, !dbg !2387
  store i32 268435456, ptr addrspace(271) %138, align 8, !dbg !2388
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 12, !dbg !2389
  store i32 1342177287, ptr addrspace(271) %139, align 4, !dbg !2390
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !2391
  store i64 -4323455642275643391, ptr addrspace(271) %140, align 8, !dbg !2392
  %141 = select i1 %135, i64 268436062347632, i64 268436062347616, !dbg !2393
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 24, !dbg !2394
  store i64 %141, ptr addrspace(271) %142, align 8, !dbg !2395
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 4, !dbg !2396
  store ptr addrspace(271) null, ptr addrspace(271) %143, align 4, !dbg !2397
  %144 = load float, ptr %3, align 4, !dbg !2398
  %145 = fptoui float %144 to i8, !dbg !2399
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !2400
  store i8 %145, ptr addrspace(271) %146, align 8, !dbg !2401
  %147 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2402
  %148 = load float, ptr %147, align 4, !dbg !2403
  %149 = fptoui float %148 to i8, !dbg !2404
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 49, !dbg !2405
  store i8 %149, ptr addrspace(271) %150, align 1, !dbg !2406
  %151 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2407
  %152 = load float, ptr %151, align 4, !dbg !2408
  %153 = fptoui float %152 to i8, !dbg !2409
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 50, !dbg !2410
  store i8 %153, ptr addrspace(271) %154, align 2, !dbg !2411
  %155 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2412
  %156 = load float, ptr %155, align 4, !dbg !2413
  %157 = fptoui float %156 to i32, !dbg !2414
    #dbg_value(i32 %157, !2226, !DIExpression(), !2236)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 64, !dbg !2415
  %159 = shl nuw i32 %84, 16, !dbg !2416
  %160 = or disjoint i32 %159, %79, !dbg !2416
  %161 = zext i32 %160 to i64, !dbg !2416
    #dbg_value(i32 %11, !2225, !DIExpression(), !2236)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 80, !dbg !2417
  %163 = shl nuw i32 %98, 16, !dbg !2418
  %164 = or disjoint i32 %163, %95, !dbg !2418
  %165 = zext i32 %164 to i64, !dbg !2418
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 96, !dbg !2419
  %167 = shl nuw i32 %109, 16, !dbg !2420
  %168 = or disjoint i32 %167, %106, !dbg !2420
  %169 = zext i32 %168 to i64, !dbg !2420
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 112, !dbg !2421
  %171 = shl nuw i32 %120, 16, !dbg !2422
  %172 = or disjoint i32 %171, %117, !dbg !2422
  %173 = zext i32 %172 to i64, !dbg !2422
  %174 = and i32 %130, 16776960, !dbg !2423
  %175 = zext nneg i32 %174 to i64, !dbg !2423
  %176 = shl nuw nsw i64 %175, 32, !dbg !2423
  %177 = or disjoint i64 %176, %161, !dbg !2424
  %178 = or disjoint i64 %176, %165, !dbg !2425
  %179 = or disjoint i64 %176, %169, !dbg !2426
  %180 = or disjoint i64 %176, %173, !dbg !2427
  %181 = add nsw i32 %11, -2
  %182 = select i1 %135, i32 %181, i32 %11, !dbg !2428
    #dbg_value(i32 %182, !2225, !DIExpression(), !2236)
  %183 = trunc i32 %157 to i8, !dbg !2430
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 51, !dbg !2431
  store i8 %183, ptr addrspace(271) %184, align 1, !dbg !2432
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 52, !dbg !2433
  store float 1.000000e+00, ptr addrspace(271) %185, align 4, !dbg !2434
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 56, !dbg !2435
  store float %6, ptr addrspace(271) %186, align 8, !dbg !2436
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 60, !dbg !2437
  store float %7, ptr addrspace(271) %187, align 4, !dbg !2438
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 72, !dbg !2439
  store float %6, ptr addrspace(271) %188, align 8, !dbg !2440
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 76, !dbg !2441
  store float %9, ptr addrspace(271) %189, align 4, !dbg !2442
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 88, !dbg !2443
  store float %8, ptr addrspace(271) %190, align 8, !dbg !2444
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 92, !dbg !2445
  store float %7, ptr addrspace(271) %191, align 4, !dbg !2446
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 104, !dbg !2447
  store float %8, ptr addrspace(271) %192, align 8, !dbg !2448
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 108, !dbg !2449
  store float %9, ptr addrspace(271) %193, align 4, !dbg !2450
  %194 = or disjoint i64 %177, -72057594037927936, !dbg !2451
  store i64 %194, ptr addrspace(271) %158, align 8, !dbg !2452
  %195 = or disjoint i64 %178, -72057594037927936, !dbg !2453
  store i64 %195, ptr addrspace(271) %162, align 8, !dbg !2454
  %196 = or disjoint i64 %179, -72057594037927936, !dbg !2455
  store i64 %196, ptr addrspace(271) %166, align 8, !dbg !2456
  %197 = or disjoint i64 %180, -72057594037927936, !dbg !2457
  store i64 %197, ptr addrspace(271) %170, align 8, !dbg !2458
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 40, !dbg !2459
  store i64 %13, ptr addrspace(271) %198, align 8, !dbg !2460
  %199 = icmp slt i32 %38, 0, !dbg !2461
  br i1 %199, label %200, label %202, !dbg !2463

200:                                              ; preds = %134
  %201 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2464
    #dbg_value(ptr addrspace(271) %211, !2228, !DIExpression(), !2236)
  br label %209, !dbg !2466

202:                                              ; preds = %134
  %203 = icmp samesign ugt i32 %38, 4095, !dbg !2467
  %204 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2469
    #dbg_value(ptr addrspace(271) %211, !2228, !DIExpression(), !2236)
    #dbg_value(ptr addrspace(271) %211, !2228, !DIExpression(), !2236)
  br i1 %203, label %205, label %207, !dbg !2470

205:                                              ; preds = %202
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 65520, !dbg !2471
  br label %209, !dbg !2473

207:                                              ; preds = %202
  %208 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %204, i32 %38, !dbg !2474
  br label %209

209:                                              ; preds = %205, %207, %200
  %210 = phi ptr addrspace(271) [ %206, %205 ], [ %208, %207 ], [ %201, %200 ]
  %211 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %210, i32 %182, !dbg !2476
    #dbg_value(ptr addrspace(271) %211, !2228, !DIExpression(), !2236)
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 4, !dbg !2477
  %213 = load ptr addrspace(271), ptr addrspace(271) %212, align 4, !dbg !2477
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !2478
  store ptr addrspace(271) %131, ptr addrspace(271) %214, align 4, !dbg !2479
  store ptr addrspace(271) %131, ptr addrspace(271) %212, align 4, !dbg !2480
  br label %215, !dbg !2481

215:                                              ; preds = %129, %115, %104, %93, %51, %14, %209
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #9, !dbg !2481
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #9, !dbg !2481
  ret void, !dbg !2482
}

; Function Attrs: noimplicitfloat
declare !dbg !2483 dso_local float @Port_WideFactor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2486 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftLink_IsCornerOffScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !2329 {
    #dbg_value(i32 %0, !2328, !DIExpression(), !2487)
    #dbg_value(i32 %1, !2333, !DIExpression(), !2487)
    #dbg_value(i32 %2, !2334, !DIExpression(), !2487)
  %4 = icmp slt i32 %2, 1, !dbg !2488
  %5 = add i32 %0, -65520, !dbg !2489
  %6 = icmp ult i32 %5, -65519, !dbg !2489
  %7 = or i1 %6, %4, !dbg !2489
  %8 = add i32 %1, -65520, !dbg !2489
  %9 = icmp ult i32 %8, -65519, !dbg !2489
  %10 = or i1 %9, %7, !dbg !2489
  %11 = zext i1 %10 to i32, !dbg !2489
  ret i32 %11, !dbg !2490
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftLink_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !2491 {
    #dbg_value(ptr %0, !2513, !DIExpression(), !2514)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2515
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2517
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2518
  br i1 %5, label %10, label %6, !dbg !2518

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2519
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2520
  %9 = tail call ptr @BtlTaskList_AddTail(ptr noundef %8, ptr noundef nonnull @gEftLinkClass, ptr noundef nonnull %0) #10, !dbg !2521
  br label %10, !dbg !2522

10:                                               ; preds = %1, %6
  %11 = phi ptr [ %9, %6 ], [ null, %1 ], !dbg !2514
  ret ptr %11, !dbg !2523
}

; Function Attrs: noimplicitfloat
declare !dbg !2524 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_Stop(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2528 {
    #dbg_value(ptr %0, !2532, !DIExpression(), !2536)
    #dbg_value(i32 1, !2535, !DIExpression(), !2536)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2537
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2539
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2540
  br i1 %5, label %41, label %6, !dbg !2540

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2541
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2541
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2543
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2544
  br i1 %10, label %11, label %41, !dbg !2545

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2546
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2547
    #dbg_value(ptr addrspace(271) %13, !2533, !DIExpression(), !2536)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2548
  br i1 %14, label %41, label %15, !dbg !2550

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 920, !dbg !2551
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !2551
  %18 = and i32 %17, 4097, !dbg !2553
  %19 = icmp eq i32 %18, 1, !dbg !2553
  br i1 %19, label %20, label %41, !dbg !2553

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 604, !dbg !2554
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2554
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !2556
  br i1 %23, label %24, label %29, !dbg !2557

24:                                               ; preds = %20
  %25 = or i32 %17, 8, !dbg !2558
    #dbg_value(i32 poison, !2535, !DIExpression(), !2536)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 612, !dbg !2560
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !2560
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !2562
  br i1 %28, label %33, label %38, !dbg !2563

29:                                               ; preds = %20
    #dbg_value(i32 poison, !2535, !DIExpression(), !2536)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 612, !dbg !2560
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !2560
  %32 = fcmp ogt float %31, 0.000000e+00, !dbg !2564
  br i1 %32, label %33, label %36, !dbg !2565

33:                                               ; preds = %29, %24
  %34 = phi i32 [ %17, %29 ], [ %25, %24 ]
  %35 = or i32 %34, 32, !dbg !2566
    #dbg_value(i32 0, !2535, !DIExpression(), !2536)
  br label %38, !dbg !2568

36:                                               ; preds = %29
  %37 = or i32 %17, 4, !dbg !2570
  br label %38, !dbg !2572

38:                                               ; preds = %24, %33, %36
  %39 = phi i32 [ %35, %33 ], [ %37, %36 ], [ %25, %24 ], !dbg !2573
  %40 = or i32 %39, 4096, !dbg !2574
  store i32 %40, ptr addrspace(271) %16, align 8, !dbg !2575
  br label %41, !dbg !2576

41:                                               ; preds = %15, %11, %6, %1, %38
  ret void, !dbg !2577
}

; Function Attrs: noimplicitfloat
declare dso_local void @EftLink_Update(ptr noundef) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_Kill(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2578 {
    #dbg_value(ptr %0, !2580, !DIExpression(), !2582)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2583
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2585
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2586
  br i1 %5, label %22, label %6, !dbg !2586

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2587
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2587
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2589
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2590
  br i1 %10, label %11, label %22, !dbg !2591

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2592
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2593
    #dbg_value(ptr addrspace(271) %13, !2581, !DIExpression(), !2582)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2594
  br i1 %14, label %22, label %15, !dbg !2596

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 920, !dbg !2597
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !2597
  %18 = and i32 %17, 1, !dbg !2599
  %19 = icmp eq i32 %18, 0, !dbg !2600
  br i1 %19, label %22, label %20, !dbg !2601

20:                                               ; preds = %15
  %21 = or i32 %17, 20, !dbg !2602
  store i32 %21, ptr addrspace(271) %16, align 8, !dbg !2604
  br label %22, !dbg !2605

22:                                               ; preds = %15, %20, %11, %6, %1
  ret void, !dbg !2606
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetFade(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2607 {
    #dbg_value(ptr %0, !2611, !DIExpression(), !2614)
    #dbg_value(i32 %1, !2612, !DIExpression(), !2614)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2615
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2617
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2618
  br i1 %6, label %25, label %7, !dbg !2618

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2619
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2619
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2621
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2622
  br i1 %11, label %12, label %25, !dbg !2623

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2624
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2625
    #dbg_value(ptr addrspace(271) %14, !2613, !DIExpression(), !2614)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2626
  br i1 %15, label %25, label %16, !dbg !2628

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2629
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2629
  %19 = and i32 %18, 1, !dbg !2631
  %20 = icmp eq i32 %19, 0, !dbg !2632
  br i1 %20, label %25, label %21, !dbg !2633

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !2634
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 608, !dbg !2636
  store float %22, ptr addrspace(271) %23, align 8, !dbg !2637
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 612, !dbg !2638
  store float %22, ptr addrspace(271) %24, align 4, !dbg !2639
  br label %25, !dbg !2640

25:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2641
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_SetEnds(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2) local_unnamed_addr #0 !dbg !2642 {
    #dbg_value(ptr %0, !2646, !DIExpression(), !2650)
    #dbg_value(ptr %1, !2647, !DIExpression(DW_OP_deref), !2650)
    #dbg_value(ptr %2, !2648, !DIExpression(DW_OP_deref), !2650)
  %4 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2651
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2653
  %6 = icmp eq ptr %0, null
  %7 = or i1 %6, %5, !dbg !2654
  br i1 %7, label %27, label %8, !dbg !2654

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2655
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2655
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2657
  %12 = icmp eq ptr addrspace(271) %11, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2658
  br i1 %12, label %13, label %27, !dbg !2659

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2660
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !2661
    #dbg_value(ptr addrspace(271) %15, !2649, !DIExpression(), !2650)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2662
  br i1 %16, label %27, label %17, !dbg !2664

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 920, !dbg !2665
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !2665
  %20 = and i32 %19, 1, !dbg !2667
  %21 = icmp eq i32 %20, 0, !dbg !2668
  br i1 %21, label %27, label %22, !dbg !2669

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !2670
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2672
  tail call void @Vec4_Copy(ptr noundef %24, ptr noundef %1) #10, !dbg !2673
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !2674
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2675
  tail call void @Vec4_Copy(ptr noundef %26, ptr noundef %2) #10, !dbg !2676
  br label %27, !dbg !2677

27:                                               ; preds = %17, %22, %13, %8, %3
  ret void, !dbg !2678
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_SetPos(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !2679 {
    #dbg_value(ptr %0, !2683, !DIExpression(), !2686)
    #dbg_value(ptr %1, !2684, !DIExpression(DW_OP_deref), !2686)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2687
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2689
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2690
  br i1 %6, label %24, label %7, !dbg !2690

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2691
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2691
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2693
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2694
  br i1 %11, label %12, label %24, !dbg !2695

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2696
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2697
    #dbg_value(ptr addrspace(271) %14, !2685, !DIExpression(), !2686)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2698
  br i1 %15, label %24, label %16, !dbg !2700

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2701
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2701
  %19 = and i32 %18, 1, !dbg !2703
  %20 = icmp eq i32 %19, 0, !dbg !2704
  br i1 %20, label %24, label %21, !dbg !2705

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !2706
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2708
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #10, !dbg !2709
  br label %24, !dbg !2710

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2711
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftLink_SetPos2(ptr noundef readonly captures(address_is_null) %0, ptr dead_on_return noundef %1) local_unnamed_addr #0 !dbg !2712 {
    #dbg_value(ptr %0, !2714, !DIExpression(), !2717)
    #dbg_value(ptr %1, !2715, !DIExpression(DW_OP_deref), !2717)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2718
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2720
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2721
  br i1 %6, label %24, label %7, !dbg !2721

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2722
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2722
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2724
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2725
  br i1 %11, label %12, label %24, !dbg !2726

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2727
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2728
    #dbg_value(ptr addrspace(271) %14, !2716, !DIExpression(), !2717)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2729
  br i1 %15, label %24, label %16, !dbg !2731

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2732
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2732
  %19 = and i32 %18, 1, !dbg !2734
  %20 = icmp eq i32 %19, 0, !dbg !2735
  br i1 %20, label %24, label %21, !dbg !2736

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !2737
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !2739
  tail call void @Vec4_Copy(ptr noundef %23, ptr noundef %1) #10, !dbg !2740
  br label %24, !dbg !2741

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2742
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLink_Warp(ptr noundef readnone captures(none) %0, ptr dead_on_return noundef readonly captures(none) %1) local_unnamed_addr #6 !dbg !2743 {
    #dbg_value(ptr %0, !2745, !DIExpression(), !2748)
    #dbg_value(ptr %1, !2746, !DIExpression(DW_OP_deref), !2748)
    #dbg_value(float poison, !2747, !DIExpression(), !2748)
  ret void, !dbg !2749
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftLink_SetDir(ptr noundef readnone captures(none) %0, ptr dead_on_return noundef readonly captures(none) %1) local_unnamed_addr #6 !dbg !2750 {
    #dbg_value(ptr %0, !2752, !DIExpression(), !2755)
    #dbg_value(ptr %1, !2753, !DIExpression(DW_OP_deref), !2755)
    #dbg_value(float poison, !2754, !DIExpression(), !2755)
  ret void, !dbg !2756
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetSize(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2757 {
    #dbg_value(ptr %0, !2761, !DIExpression(), !2764)
    #dbg_value(float %1, !2762, !DIExpression(), !2764)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2765
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2767
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2768
  br i1 %6, label %23, label %7, !dbg !2768

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2769
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2769
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2771
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2772
  br i1 %11, label %12, label %23, !dbg !2773

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2774
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2775
    #dbg_value(ptr addrspace(271) %14, !2763, !DIExpression(), !2764)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2776
  br i1 %15, label %23, label %16, !dbg !2778

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2779
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2779
  %19 = and i32 %18, 1, !dbg !2781
  %20 = icmp eq i32 %19, 0, !dbg !2782
  br i1 %20, label %23, label %21, !dbg !2783

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !2784
  store float %1, ptr addrspace(271) %22, align 8, !dbg !2786
  br label %23, !dbg !2787

23:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2788
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetRate(ptr noundef readonly captures(address_is_null) %0, float noundef %1) local_unnamed_addr #7 !dbg !2789 {
    #dbg_value(ptr %0, !2791, !DIExpression(), !2794)
    #dbg_value(float %1, !2792, !DIExpression(), !2794)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2795
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2797
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2798
  br i1 %6, label %23, label %7, !dbg !2798

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2799
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2799
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2801
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2802
  br i1 %11, label %12, label %23, !dbg !2803

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2804
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2805
    #dbg_value(ptr addrspace(271) %14, !2793, !DIExpression(), !2794)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2806
  br i1 %15, label %23, label %16, !dbg !2808

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2809
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2809
  %19 = and i32 %18, 1, !dbg !2811
  %20 = icmp eq i32 %19, 0, !dbg !2812
  br i1 %20, label %23, label %21, !dbg !2813

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 100, !dbg !2814
  store float %1, ptr addrspace(271) %22, align 4, !dbg !2816
  br label %23, !dbg !2817

23:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2818
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetTex(ptr noundef readonly captures(address_is_null) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #7 !dbg !2819 {
    #dbg_value(ptr %0, !2824, !DIExpression(), !2829)
    #dbg_value(ptr %1, !2825, !DIExpression(), !2829)
    #dbg_value(i32 %2, !2826, !DIExpression(), !2829)
    #dbg_value(i32 %3, !2827, !DIExpression(), !2829)
  %5 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2830
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2832
  %7 = icmp eq ptr %0, null
  %8 = or i1 %7, %6, !dbg !2833
  br i1 %8, label %38, label %9, !dbg !2833

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2834
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2834
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2836
  %13 = icmp eq ptr addrspace(271) %12, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2837
  br i1 %13, label %14, label %38, !dbg !2838

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2839
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !2841
    #dbg_value(ptr addrspace(271) %16, !2828, !DIExpression(), !2829)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2842
  br i1 %17, label %38, label %18, !dbg !2844

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 920, !dbg !2845
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !2845
  %21 = and i32 %20, 1, !dbg !2846
  %22 = icmp eq i32 %21, 0, !dbg !2847
  br i1 %22, label %38, label %23, !dbg !2848

23:                                               ; preds = %18
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2849
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !2851
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 8, !dbg !2852
  %26 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2853
    #dbg_value(ptr %26, !969, !DIExpression(), !2854)
    #dbg_value(ptr %1, !970, !DIExpression(), !2854)
    #dbg_value(i32 %2, !971, !DIExpression(), !2854)
    #dbg_value(i32 %3, !972, !DIExpression(), !2854)
  %27 = icmp eq i32 %2, %3, !dbg !2856
  %28 = select i1 %27, i32 0, i32 %3, !dbg !2857
  %29 = add nsw i32 %28, %2, !dbg !2857
  %30 = trunc i32 %29 to i8, !dbg !2858
  %31 = getelementptr inbounds nuw i8, ptr %26, i64 916, !dbg !2858
  store i8 %30, ptr %31, align 4, !dbg !2858
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !2859
  %33 = sext i32 %2 to i64, !dbg !2860
  %34 = getelementptr inbounds %struct.EftWTexEntry, ptr %1, i64 %33, !dbg !2860
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %32, ptr noundef nonnull readonly align 8 dereferenceable(16) %34, i64 16, i1 false), !dbg !2861
  %35 = getelementptr inbounds nuw i8, ptr %26, i64 24, !dbg !2862
  %36 = sext i32 %3 to i64, !dbg !2863
  %37 = getelementptr inbounds %struct.EftWTexEntry, ptr %1, i64 %36, !dbg !2863
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %35, ptr noundef nonnull readonly align 8 dereferenceable(16) %37, i64 16, i1 false), !dbg !2864
  br label %38, !dbg !2865

38:                                               ; preds = %9, %23, %18, %14, %4
  ret void, !dbg !2866
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2867 {
    #dbg_value(ptr %0, !2869, !DIExpression(), !2872)
    #dbg_value(i32 %1, !2870, !DIExpression(), !2872)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2873
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2875
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2876
  br i1 %6, label %25, label %7, !dbg !2876

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2877
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2877
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2879
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2880
  br i1 %11, label %12, label %25, !dbg !2881

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2882
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2883
    #dbg_value(ptr addrspace(271) %14, !2871, !DIExpression(), !2872)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2884
  br i1 %15, label %25, label %16, !dbg !2886

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2887
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2887
  %19 = and i32 %18, 1, !dbg !2889
  %20 = icmp eq i32 %19, 0, !dbg !2890
  br i1 %20, label %25, label %21, !dbg !2891

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !2892
  %23 = fdiv float %22, 3.000000e+01, !dbg !2894
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 600, !dbg !2895
  store float %23, ptr addrspace(271) %24, align 8, !dbg !2896
  br label %25, !dbg !2897

25:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2898
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftLink_SetStopDelay(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2899 {
    #dbg_value(ptr %0, !2901, !DIExpression(), !2904)
    #dbg_value(i32 %1, !2902, !DIExpression(), !2904)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2905
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2907
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2908
  br i1 %6, label %24, label %7, !dbg !2908

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2909
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2909
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2911
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2912
  br i1 %11, label %12, label %24, !dbg !2913

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2914
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2915
    #dbg_value(ptr addrspace(271) %14, !2903, !DIExpression(), !2904)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2916
  br i1 %15, label %24, label %16, !dbg !2918

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2919
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2919
  %19 = and i32 %18, 1, !dbg !2921
  %20 = icmp eq i32 %19, 0, !dbg !2922
  br i1 %20, label %24, label %21, !dbg !2923

21:                                               ; preds = %16
  %22 = sitofp i32 %1 to float, !dbg !2924
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 604, !dbg !2926
  store float %22, ptr addrspace(271) %23, align 4, !dbg !2927
  br label %24, !dbg !2928

24:                                               ; preds = %16, %21, %12, %7, %2
  ret void, !dbg !2929
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftLink_SetFlag200(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #7 !dbg !2930 {
    #dbg_value(ptr %0, !2934, !DIExpression(), !2936)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2937
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2939
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !2940
  br i1 %5, label %22, label %6, !dbg !2940

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2941
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2941
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2943
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2944
  br i1 %10, label %11, label %22, !dbg !2945

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2946
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2947
    #dbg_value(ptr addrspace(271) %13, !2935, !DIExpression(), !2936)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2948
  br i1 %14, label %22, label %15, !dbg !2950

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 920, !dbg !2951
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !2951
  %18 = and i32 %17, 1, !dbg !2953
  %19 = icmp eq i32 %18, 0, !dbg !2954
  br i1 %19, label %22, label %20, !dbg !2955

20:                                               ; preds = %15
  %21 = or i32 %17, 512, !dbg !2956
  store i32 %21, ptr addrspace(271) %16, align 8, !dbg !2958
  br label %22, !dbg !2959

22:                                               ; preds = %15, %20, %11, %6, %1
  %23 = phi i32 [ 0, %11 ], [ 0, %1 ], [ 1, %15 ], [ 0, %6 ], [ 1, %20 ], !dbg !2936
  ret i32 %23, !dbg !2960
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftLink_SetType(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2961 {
    #dbg_value(ptr %0, !2965, !DIExpression(), !2968)
    #dbg_value(i32 %1, !2966, !DIExpression(), !2968)
  %3 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2969
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2971
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !2972
  br i1 %6, label %23, label %7, !dbg !2972

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2973
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2973
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2975
  %11 = icmp eq ptr addrspace(271) %10, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !2976
  br i1 %11, label %12, label %23, !dbg !2977

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2978
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !2979
    #dbg_value(ptr addrspace(271) %14, !2967, !DIExpression(), !2968)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2980
  br i1 %15, label %23, label %16, !dbg !2982

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 920, !dbg !2983
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2983
  %19 = and i32 %18, 1, !dbg !2985
  %20 = icmp eq i32 %19, 0, !dbg !2986
  br i1 %20, label %23, label %21, !dbg !2987

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 912, !dbg !2988
  store i32 %1, ptr addrspace(271) %22, align 8, !dbg !2990
  br label %23, !dbg !2991

23:                                               ; preds = %16, %21, %12, %7, %2
  %24 = phi i32 [ 0, %12 ], [ 0, %2 ], [ 1, %16 ], [ 0, %7 ], [ 1, %21 ], !dbg !2968
  ret i32 %24, !dbg !2992
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftLink_IsAlive(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !2993 {
    #dbg_value(ptr %0, !2995, !DIExpression(), !2997)
  %2 = load ptr addrspace(271), ptr @gEftLink, align 4, !dbg !2998
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3000
  %4 = icmp eq ptr %0, null
  %5 = or i1 %4, %3, !dbg !3001
  br i1 %5, label %19, label %6, !dbg !3001

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3002
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3002
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3004
  %10 = icmp eq ptr addrspace(271) %9, addrspacecast (ptr @EftLink_Update to ptr addrspace(271)), !dbg !3005
  br i1 %10, label %11, label %19, !dbg !3006

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3007
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !3008
    #dbg_value(ptr addrspace(271) %13, !2996, !DIExpression(), !2997)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3009
  br i1 %14, label %19, label %15, !dbg !3011

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 920, !dbg !3012
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !3012
  %18 = and i32 %17, 1, !dbg !3014
  br label %19, !dbg !2997

19:                                               ; preds = %15, %11, %6, %1
  %20 = phi i32 [ 0, %11 ], [ 0, %1 ], [ %18, %15 ], [ 0, %6 ], !dbg !2997
  ret i32 %20, !dbg !3015
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10Mgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !3016 {
    #dbg_value(ptr %0, !3018, !DIExpression(), !3022)
    #dbg_value(i64 53488, !3019, !DIExpression(), !3023)
  %2 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !3024
    #dbg_value(i32 %2, !3021, !DIExpression(), !3023)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 53488) #10, !dbg !3025
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3026
  store ptr addrspace(271) %4, ptr @gEftPart10Mgr, align 4, !dbg !3027
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 53488) #10, !dbg !3028
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 12, i32 noundef 976) #10, !dbg !3029
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3030
  %8 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3031
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 4, !dbg !3032
  %9 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3033
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 53424, !dbg !3034
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3035
  tail call void @Mtx_StoreIdentity(ptr noundef %11) #10, !dbg !3036
  ret void, !dbg !3037
}

; Function Attrs: noimplicitfloat
declare !dbg !3038 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3039 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3042 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3045 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3048 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPart10Mgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !3051 {
    #dbg_value(ptr %0, !3053, !DIExpression(), !3054)
  ret void, !dbg !3055
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPart10Mgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !3056 {
    #dbg_value(ptr %0, !3058, !DIExpression(), !3059)
  ret void, !dbg !3060
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10Mgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !3061 {
    #dbg_value(ptr %0, !3063, !DIExpression(), !3135)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3136
    #dbg_value(ptr addrspace(271) %2, !3064, !DIExpression(), !3137)
  %3 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !3138
    #dbg_value(i32 %3, !3134, !DIExpression(), !3137)
  %4 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !3139
  tail call void @BtlPool_Free(i32 noundef %3, ptr noundef %4) #10, !dbg !3140
  store ptr addrspace(271) null, ptr @gEftPart10Mgr, align 4, !dbg !3141
  ret void, !dbg !3142
}

; Function Attrs: noimplicitfloat
declare !dbg !3143 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Init(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !3146 {
  %3 = alloca [2 x float], align 4, !DIAssignID !3264
    #dbg_assign(i1 poison, !3260, !DIExpression(), !3264, ptr %3, !DIExpression(), !3265)
    #dbg_value(ptr %0, !3197, !DIExpression(), !3265)
    #dbg_value(ptr %1, !3198, !DIExpression(), !3265)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3266
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3267
    #dbg_value(ptr addrspace(271) %5, !3199, !DIExpression(), !3265)
  %6 = load ptr addrspace(271), ptr %1, align 8, !dbg !3268
    #dbg_value(ptr addrspace(271) %6, !3259, !DIExpression(), !3265)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !3269
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3270
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 976) #10, !dbg !3271
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3272
  %p32fix.1 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(80) %p32fix.1, ptr noundef nonnull align 8 dereferenceable(80) %1, i64 80, i1 false), !dbg !3273
  %10 = load ptr addrspace(271), ptr %1, align 8, !dbg !3274
  store ptr addrspace(271) %10, ptr addrspace(271) %9, align 8, !dbg !3275
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3276
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !3277
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !3278
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !3279
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3280
  %15 = load ptr addrspace(271), ptr %14, align 8, !dbg !3281
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !3282
  store ptr addrspace(271) %15, ptr addrspace(271) %16, align 8, !dbg !3283
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 964, !dbg !3284
  store ptr addrspace(271) null, ptr addrspace(271) %17, align 4, !dbg !3285
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 968, !dbg !3286
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 8, !dbg !3287
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 500, !dbg !3288
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3288
  %21 = and i32 %20, 64, !dbg !3290
  %22 = icmp eq i32 %21, 0, !dbg !3291
  br i1 %22, label %24, label %23, !dbg !3292

23:                                               ; preds = %2
  tail call void @EftPart10_InitSpin(ptr noundef %7) #10, !dbg !3293
  br label %31, !dbg !3295

24:                                               ; preds = %2
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 600, !dbg !3296
  store float 0.000000e+00, ptr addrspace(271) %25, align 8, !dbg !3298
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 616, !dbg !3299
  store float 1.000000e+00, ptr addrspace(271) %26, align 8, !dbg !3300
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 604, !dbg !3301
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !3302
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 460, !dbg !3303
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !3304
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 620, !dbg !3305
  store float %29, ptr addrspace(271) %30, align 4, !dbg !3306
  br label %31

31:                                               ; preds = %24, %23
  %32 = load i32, ptr addrspace(271) %19, align 4, !dbg !3307
  %33 = and i32 %32, 512, !dbg !3309
  %34 = icmp eq i32 %33, 0, !dbg !3310
  br i1 %34, label %39, label %35, !dbg !3311

35:                                               ; preds = %31
  tail call void @EftPart10_StartKeys(ptr noundef %7) #10, !dbg !3312
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 960, !dbg !3314
  %37 = load i32, ptr addrspace(271) %36, align 8, !dbg !3315
  %38 = or i32 %37, 262144, !dbg !3316
  store i32 %38, ptr addrspace(271) %36, align 8, !dbg !3317
  br label %40, !dbg !3318

39:                                               ; preds = %31
  tail call void @EftPart10_SetKey(ptr noundef %7, i32 noundef 2) #10, !dbg !3319
  br label %40

40:                                               ; preds = %39, %35
  %41 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 8) #10, !dbg !3321
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 504, !dbg !3322
  %43 = load i8, ptr addrspace(271) %42, align 4, !dbg !3322
  %44 = icmp ugt i8 %43, 1, !dbg !3324
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 505
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !3325
  %47 = icmp ugt i8 %46, 1
  %48 = select i1 %44, i1 true, i1 %47, !dbg !3326
  br i1 %48, label %49, label %106, !dbg !3326

49:                                               ; preds = %40
  %50 = zext i8 %43 to i32, !dbg !3327
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 505, !dbg !3329
  %52 = zext i8 %46 to i32, !dbg !3330
  %53 = mul nuw nsw i32 %52, %50, !dbg !3331
  %54 = uitofp nneg i32 %53 to float, !dbg !3332
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 924, !dbg !3333
  store float %54, ptr addrspace(271) %55, align 4, !dbg !3334
  %56 = load i8, ptr addrspace(271) %42, align 4, !dbg !3335
  %57 = uitofp i8 %56 to float, !dbg !3336
  %58 = fdiv float 1.000000e+00, %57, !dbg !3337
  store float %58, ptr %3, align 4, !dbg !3338, !DIAssignID !3339
    #dbg_assign(float %58, !3260, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3339, ptr %3, !DIExpression(), !3265)
  %59 = load i8, ptr addrspace(271) %51, align 1, !dbg !3340
  %60 = uitofp i8 %59 to float, !dbg !3341
  %61 = fdiv float 1.000000e+00, %60, !dbg !3342
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3343
  store float %61, ptr %62, align 4, !dbg !3344, !DIAssignID !3345
    #dbg_assign(float %61, !3260, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3345, ptr %62, !DIExpression(), !3265)
    #dbg_value(i32 0, !3263, !DIExpression(), !3265)
    #dbg_value(i32 0, !3262, !DIExpression(), !3265)
  %63 = icmp eq i8 %59, 0, !dbg !3346
  br i1 %63, label %102, label %64, !dbg !3348

64:                                               ; preds = %49
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 668
  br label %66, !dbg !3348

66:                                               ; preds = %64, %95
  %67 = phi i8 [ %59, %64 ], [ %96, %95 ]
  %68 = phi i8 [ %56, %64 ], [ %97, %95 ], !dbg !3349
  %69 = phi i32 [ 0, %64 ], [ %98, %95 ]
  %70 = phi i32 [ 0, %64 ], [ %99, %95 ]
    #dbg_value(i32 %70, !3262, !DIExpression(), !3265)
    #dbg_value(i32 %69, !3263, !DIExpression(), !3265)
    #dbg_value(i32 0, !3261, !DIExpression(), !3265)
  %71 = icmp eq i8 %68, 0, !dbg !3352
  br i1 %71, label %95, label %72, !dbg !3353

72:                                               ; preds = %66
  %73 = uitofp nneg i32 %70 to float
  %74 = fmul float %61, %73
  %75 = fmul float %61, %73
  %76 = fadd float %61, %75
  br label %77, !dbg !3353

77:                                               ; preds = %72, %77
  %78 = phi i32 [ %69, %72 ], [ %88, %77 ]
  %79 = phi i32 [ 0, %72 ], [ %89, %77 ]
    #dbg_value(i32 %78, !3263, !DIExpression(), !3265)
    #dbg_value(i32 %79, !3261, !DIExpression(), !3265)
  %80 = uitofp nneg i32 %79 to float, !dbg !3354
  %81 = fmul float %58, %80, !dbg !3356
  %82 = getelementptr inbounds [4 x float], ptr addrspace(271) %65, i32 %78, !dbg !3357
  store float %81, ptr addrspace(271) %82, align 4, !dbg !3358
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 4, !dbg !3359
  store float %74, ptr addrspace(271) %83, align 4, !dbg !3360
  %84 = fmul float %58, %80, !dbg !3361
  %85 = fadd float %58, %84, !dbg !3362
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 8, !dbg !3363
  store float %85, ptr addrspace(271) %86, align 4, !dbg !3364
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 12, !dbg !3365
  store float %76, ptr addrspace(271) %87, align 4, !dbg !3366
  %88 = add nsw i32 %78, 1, !dbg !3367
    #dbg_value(i32 %88, !3263, !DIExpression(), !3265)
  %89 = add nuw nsw i32 %79, 1, !dbg !3368
    #dbg_value(i32 %89, !3261, !DIExpression(), !3265)
  %90 = load i8, ptr addrspace(271) %42, align 4, !dbg !3349
  %91 = zext i8 %90 to i32, !dbg !3369
  %92 = icmp samesign ult i32 %89, %91, !dbg !3370
  br i1 %92, label %77, label %93, !dbg !3371, !llvm.loop !3372

93:                                               ; preds = %77
  %94 = load i8, ptr addrspace(271) %51, align 1, !dbg !3375
  br label %95, !dbg !3376

95:                                               ; preds = %93, %66
  %96 = phi i8 [ %67, %66 ], [ %94, %93 ], !dbg !3375
  %97 = phi i8 [ 0, %66 ], [ %90, %93 ]
  %98 = phi i32 [ %69, %66 ], [ %88, %93 ], !dbg !3377
  %99 = add nuw nsw i32 %70, 1, !dbg !3376
    #dbg_value(i32 %98, !3263, !DIExpression(), !3265)
    #dbg_value(i32 %99, !3262, !DIExpression(), !3265)
  %100 = zext i8 %96 to i32, !dbg !3378
  %101 = icmp samesign ult i32 %99, %100, !dbg !3379
  br i1 %101, label %66, label %102, !dbg !3380, !llvm.loop !3381

102:                                              ; preds = %95, %49
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 960, !dbg !3384
  %104 = load i32, ptr addrspace(271) %103, align 8, !dbg !3385
  %105 = or i32 %104, 256, !dbg !3386
  store i32 %105, ptr addrspace(271) %103, align 8, !dbg !3387
  br label %106, !dbg !3388

106:                                              ; preds = %40, %102
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 520, !dbg !3389
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !3389
  %109 = fmul float %108, 0x400921FB40000000, !dbg !3390
  %110 = call float @EftMath_WrapAngle(float noundef %109) #10, !dbg !3391
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 664, !dbg !3392
  store float %110, ptr addrspace(271) %111, align 8, !dbg !3393
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 516, !dbg !3394
  %113 = load float, ptr addrspace(271) %112, align 4, !dbg !3394
  %114 = fmul float %113, 0x400921FB40000000, !dbg !3395
  %115 = call float @EftMath_WrapAngle(float noundef %114) #10, !dbg !3396
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 660, !dbg !3397
  store float %115, ptr addrspace(271) %116, align 4, !dbg !3398
  %117 = load ptr addrspace(271), ptr addrspace(271) %16, align 8, !dbg !3399
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !3400
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !3401
  %120 = load i32, ptr addrspace(271) %119, align 8, !dbg !3401
  call void @EftPart10_SelectTex(ptr noundef %7, ptr noundef %118, i32 noundef %120, i32 noundef %120) #10, !dbg !3402
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 960, !dbg !3403
  %122 = load i32, ptr addrspace(271) %121, align 8, !dbg !3404
  %123 = or i32 %122, 65, !dbg !3405
  store i32 %123, ptr addrspace(271) %121, align 8, !dbg !3406
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !3407
  ret void, !dbg !3408
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !3409 dso_local void @EftPart10_InitSpin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3413 dso_local void @EftPart10_StartKeys(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3414 dso_local void @EftPart10_SetKey(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3417 dso_local void @EftPart10_SelectTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !3420 {
    #dbg_value(ptr %0, !3422, !DIExpression(), !3428)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3429
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3430
    #dbg_value(ptr addrspace(271) %3, !3423, !DIExpression(), !3428)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3431
    #dbg_value(ptr addrspace(271) %4, !3424, !DIExpression(), !3428)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !3432
    #dbg_value(ptr addrspace(271) %5, !3426, !DIExpression(), !3428)
    #dbg_value(float 1.000000e+00, !3427, !DIExpression(), !3428)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !3433
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !3433
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 957, !dbg !3435
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !3435
  %10 = zext i8 %9 to i32, !dbg !3436
  %11 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %7, i32 noundef %10) #10, !dbg !3437
  %12 = icmp eq i32 %11, 0, !dbg !3438
  br i1 %12, label %13, label %124, !dbg !3439

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 932, !dbg !3440
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !3440
  %16 = fcmp ogt float %15, 0.000000e+00, !dbg !3443
  br i1 %16, label %17, label %19, !dbg !3444

17:                                               ; preds = %13
  %18 = fadd float %15, -1.000000e+00, !dbg !3445
  store float %18, ptr addrspace(271) %14, align 4, !dbg !3447
  br label %124, !dbg !3448

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !3449
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !3449
  %22 = and i32 %21, 24, !dbg !3452
  %23 = icmp eq i32 %22, 16, !dbg !3452
  br i1 %23, label %24, label %36, !dbg !3452

24:                                               ; preds = %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 940, !dbg !3453
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !3453
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944, !dbg !3455
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !3455
  %29 = fdiv float %26, %28, !dbg !3456
    #dbg_value(float %29, !3427, !DIExpression(), !3428)
  %30 = fcmp olt float %26, 0.000000e+00, !dbg !3457
  br i1 %30, label %33, label %31, !dbg !3459

31:                                               ; preds = %24
  %32 = fadd float %26, -1.000000e+00, !dbg !3460
  store float %32, ptr addrspace(271) %25, align 4, !dbg !3462
  br label %36, !dbg !3463

33:                                               ; preds = %24
  %34 = and i32 %21, -12, !dbg !3464
  %35 = or disjoint i32 %34, 2, !dbg !3466
  store i32 %35, ptr addrspace(271) %20, align 8, !dbg !3467
  br label %36

36:                                               ; preds = %31, %33, %19
  %37 = phi i32 [ %21, %19 ], [ %35, %33 ], [ %21, %31 ], !dbg !3468
  %38 = phi float [ 1.000000e+00, %19 ], [ %29, %33 ], [ %29, %31 ], !dbg !3428
    #dbg_value(float %38, !3427, !DIExpression(), !3428)
  %39 = and i32 %37, 262144, !dbg !3470
  %40 = icmp eq i32 %39, 0, !dbg !3471
  br i1 %40, label %43, label %41, !dbg !3472

41:                                               ; preds = %36
  %42 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3473
  tail call void @EftPart10_UpdateKeys(ptr noundef %42) #10, !dbg !3475
  br label %43, !dbg !3476

43:                                               ; preds = %41, %36
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 500, !dbg !3477
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !3477
  %46 = and i32 %45, 64, !dbg !3479
  %47 = icmp eq i32 %46, 0, !dbg !3480
  br i1 %47, label %50, label %48, !dbg !3481

48:                                               ; preds = %43
  %49 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3482
  tail call void @EftPart10_UpdateSpin(ptr noundef %49) #10, !dbg !3484
  br label %50, !dbg !3485

50:                                               ; preds = %48, %43
  %51 = load i32, ptr addrspace(271) %20, align 8, !dbg !3486
  %52 = and i32 %51, 4, !dbg !3488
  %53 = icmp eq i32 %52, 0, !dbg !3489
  br i1 %53, label %54, label %56, !dbg !3490

54:                                               ; preds = %50
  %55 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3491
  tail call void @EftPart10_EmitRings(ptr noundef %55) #11, !dbg !3493
  br label %56, !dbg !3494

56:                                               ; preds = %50, %54
  %57 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3495
  tail call void @EftPart10_Step(float noundef %38, ptr noundef %57) #11, !dbg !3496
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 928, !dbg !3497
  %59 = load float, ptr addrspace(271) %58, align 8, !dbg !3498
  %60 = fadd float %59, 1.000000e+00, !dbg !3499
  store float %60, ptr addrspace(271) %58, align 8, !dbg !3500
  %61 = load i32, ptr addrspace(271) %20, align 8, !dbg !3501
  %62 = and i32 %61, 262144, !dbg !3503
  %63 = icmp eq i32 %62, 0, !dbg !3504
  br i1 %63, label %73, label %64, !dbg !3505

64:                                               ; preds = %56
  tail call void @EftPart10_StartKeys(ptr noundef %57) #10, !dbg !3506
  %65 = load float, ptr addrspace(271) %58, align 8, !dbg !3508
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384, !dbg !3510
  %67 = load float, ptr addrspace(271) %66, align 8, !dbg !3510
  %68 = fcmp ult float %65, %67, !dbg !3511
  br i1 %68, label %73, label %69, !dbg !3512

69:                                               ; preds = %64
  tail call void @EftPart10_SetKey(ptr noundef %57, i32 noundef 2) #10, !dbg !3513
  %70 = load i32, ptr addrspace(271) %20, align 8, !dbg !3515
  %71 = and i32 %70, -262145, !dbg !3516
  store i32 %71, ptr addrspace(271) %20, align 8, !dbg !3517
  %72 = load float, ptr addrspace(271) %58, align 8, !dbg !3518
  br label %73, !dbg !3520

73:                                               ; preds = %64, %69, %56
  %74 = phi float [ %65, %64 ], [ %72, %69 ], [ %60, %56 ], !dbg !3518
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 100, !dbg !3521
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !3521
  %77 = fmul float %76, 3.000000e+01, !dbg !3522
  %78 = fcmp ole float %77, %74, !dbg !3523
  %79 = fcmp ogt float %76, 0.000000e+00
  %80 = and i1 %79, %78, !dbg !3524
  br i1 %80, label %83, label %81, !dbg !3524

81:                                               ; preds = %73
  %82 = load i32, ptr addrspace(271) %20, align 8, !dbg !3525
  br label %92, !dbg !3524

83:                                               ; preds = %73
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 944, !dbg !3527
  %85 = load float, ptr addrspace(271) %84, align 8, !dbg !3527
  %86 = fcmp ogt float %85, 0.000000e+00, !dbg !3530
  %87 = load i32, ptr addrspace(271) %20, align 8, !dbg !3531
  br i1 %86, label %88, label %90, !dbg !3532

88:                                               ; preds = %83
  %89 = or i32 %87, 524304, !dbg !3533
  store i32 %89, ptr addrspace(271) %20, align 8, !dbg !3535
  br label %92, !dbg !3536

90:                                               ; preds = %83
  %91 = or i32 %87, 4, !dbg !3537
  store i32 %91, ptr addrspace(271) %20, align 8, !dbg !3539
  br label %92

92:                                               ; preds = %81, %88, %90
  %93 = phi i32 [ %82, %81 ], [ %89, %88 ], [ %91, %90 ], !dbg !3525
  %94 = and i32 %93, 8, !dbg !3540
  %95 = icmp eq i32 %94, 0, !dbg !3541
  br i1 %95, label %108, label %96, !dbg !3542

96:                                               ; preds = %92
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 936, !dbg !3543
  %98 = load float, ptr addrspace(271) %97, align 8, !dbg !3543
  %99 = fcmp ogt float %98, 0.000000e+00, !dbg !3546
  br i1 %99, label %100, label %102, !dbg !3547

100:                                              ; preds = %96
  %101 = fadd float %98, -1.000000e+00, !dbg !3548
  store float %101, ptr addrspace(271) %97, align 8, !dbg !3550
  br label %108, !dbg !3551

102:                                              ; preds = %96
  %103 = and i32 %93, -9, !dbg !3552
  store i32 %103, ptr addrspace(271) %20, align 8, !dbg !3554
  %104 = and i32 %93, 16, !dbg !3555
  %105 = icmp eq i32 %104, 0, !dbg !3557
  br i1 %105, label %106, label %108, !dbg !3558

106:                                              ; preds = %102
  %107 = or i32 %103, 4, !dbg !3559
  store i32 %107, ptr addrspace(271) %20, align 8, !dbg !3561
  br label %108, !dbg !3562

108:                                              ; preds = %100, %106, %102, %92
  %109 = phi i32 [ %93, %100 ], [ %107, %106 ], [ %103, %102 ], [ %93, %92 ]
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !3563
  %111 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !3563
  %112 = icmp ne ptr addrspace(271) %111, null, !dbg !3565
  %113 = and i32 %109, 4
  %114 = icmp eq i32 %113, 0
  %115 = or i1 %112, %114, !dbg !3566
  br i1 %115, label %118, label %116, !dbg !3566

116:                                              ; preds = %108
  %117 = or i32 %109, 2, !dbg !3567
  store i32 %117, ptr addrspace(271) %20, align 8, !dbg !3571
  br label %118, !dbg !3572

118:                                              ; preds = %116, %108
  %119 = phi i32 [ %109, %108 ], [ %117, %116 ], !dbg !3573
  %120 = and i32 %119, 34, !dbg !3575
  %121 = icmp eq i32 %120, 0, !dbg !3575
  br i1 %121, label %124, label %122, !dbg !3575

122:                                              ; preds = %118
  %123 = and i32 %119, -2, !dbg !3576
  store i32 %123, ptr addrspace(271) %20, align 8, !dbg !3578
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #10, !dbg !3579
  br label %124, !dbg !3580

124:                                              ; preds = %118, %17, %122, %1
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !3581
  %126 = load i32, ptr addrspace(271) %125, align 8, !dbg !3581
  %127 = and i32 %126, 34, !dbg !3583
  %128 = icmp eq i32 %127, 0, !dbg !3583
  br i1 %128, label %129, label %134, !dbg !3583

129:                                              ; preds = %124
  %130 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3584
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !3588
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 8, !dbg !3588
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !3589
  tail call void @EftPart10_BuildTex(ptr noundef %130, ptr noundef %133) #10, !dbg !3590
  br label %134, !dbg !3591

134:                                              ; preds = %129, %124
  ret void, !dbg !3592
}

; Function Attrs: noimplicitfloat
declare !dbg !3593 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3594 dso_local void @EftPart10_UpdateKeys(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3595 dso_local void @EftPart10_UpdateSpin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_EmitRings(ptr noundef initializes((656, 660)) %0) local_unnamed_addr #0 !dbg !3596 {
    #dbg_value(ptr %0, !3598, !DIExpression(), !3607)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3608
  %3 = load ptr addrspace(271), ptr %2, align 8, !dbg !3609
    #dbg_value(ptr addrspace(271) %3, !3599, !DIExpression(), !3607)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 964, !dbg !3610
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3611
    #dbg_value(ptr addrspace(271) %5, !3600, !DIExpression(), !3607)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !3612
  %7 = load float, ptr %6, align 4, !dbg !3612
  %8 = fdiv float 1.000000e+00, %7, !dbg !3613
  %9 = fmul float %8, 0x401921FB40000000, !dbg !3614
    #dbg_value(float %9, !3602, !DIExpression(), !3607)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 508, !dbg !3615
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !3615
  %12 = fmul float %7, %11, !dbg !3616
  %13 = fptosi float %12 to i32, !dbg !3617
    #dbg_value(i32 %13, !3601, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3607)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 512, !dbg !3618
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !3618
  %16 = fmul float %7, %15, !dbg !3619
  %17 = fptosi float %16 to i32, !dbg !3620
    #dbg_value(i32 %17, !3601, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3607)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 656, !dbg !3621
  store float 0.000000e+00, ptr %18, align 8, !dbg !3622
    #dbg_value(i32 0, !3603, !DIExpression(), !3607)
  %19 = fptosi float %7 to i32, !dbg !3623
  %20 = icmp slt i32 %19, 0, !dbg !3625
  br i1 %20, label %126, label %21, !dbg !3626

21:                                               ; preds = %1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 968
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 384
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 240
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 248
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 256
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 264
  %28 = icmp eq ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), null
  br label %29, !dbg !3626

29:                                               ; preds = %21, %120
  %30 = phi float [ %7, %21 ], [ %122, %120 ]
  %31 = phi ptr addrspace(271) [ %5, %21 ], [ %123, %120 ]
  %32 = phi i32 [ 0, %21 ], [ %124, %120 ]
    #dbg_value(ptr addrspace(271) %31, !3600, !DIExpression(), !3607)
    #dbg_value(i32 %32, !3603, !DIExpression(), !3607)
  %33 = icmp sge i32 %32, %13, !dbg !3627
  %34 = icmp sle i32 %32, %17
  %35 = select i1 %33, i1 %34, i1 false, !dbg !3630
  %36 = fptosi float %30 to i32, !dbg !3630
    #dbg_value(ptr addrspace(271) %31, !3600, !DIExpression(), !3607)
    #dbg_value(i32 0, !3604, !DIExpression(), !3607)
  %37 = icmp sgt i32 %36, 0
  %38 = select i1 %35, i1 %37, i1 false, !dbg !3631
  br i1 %38, label %39, label %120, !dbg !3631

39:                                               ; preds = %29
  %40 = uitofp nneg i32 %32 to float
  %41 = fmul float %9, %40
  br label %42, !dbg !3632

42:                                               ; preds = %39, %114
  %43 = phi ptr addrspace(271) [ %31, %39 ], [ %115, %114 ]
  %44 = phi i32 [ 0, %39 ], [ %116, %114 ]
    #dbg_value(ptr addrspace(271) %43, !3600, !DIExpression(), !3607)
    #dbg_value(i32 %44, !3604, !DIExpression(), !3607)
  %45 = icmp eq ptr addrspace(271) %43, null, !dbg !3634
  br i1 %45, label %46, label %82, !dbg !3638

46:                                               ; preds = %42
    #dbg_value(ptr %0, !3639, !DIExpression(), !3647)
  %47 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3650
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 53408, !dbg !3652
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !3652
  %50 = icmp sgt i32 %49, 149, !dbg !3653
  br i1 %50, label %51, label %55, !dbg !3654

51:                                               ; preds = %46
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !3655
  %52 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3657
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 53408
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !3658
  br label %55, !dbg !3659

55:                                               ; preds = %51, %46
  %56 = phi i32 [ %54, %51 ], [ %49, %46 ], !dbg !3658
  %57 = phi ptr addrspace(271) [ %52, %51 ], [ %47, %46 ], !dbg !3657
  %58 = trunc i32 %56 to i8, !dbg !3660
    #dbg_value(i8 %58, !3646, !DIExpression(), !3647)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4
  br label %60, !dbg !3661

60:                                               ; preds = %78, %55
  %61 = phi i8 [ %58, %55 ], [ %66, %78 ], !dbg !3647
    #dbg_value(i8 %61, !3646, !DIExpression(), !3647)
  %62 = zext i8 %61 to i32, !dbg !3662
  %63 = getelementptr inbounds nuw %struct.EftPart10Grp, ptr addrspace(271) %59, i32 %62, !dbg !3662
    #dbg_value(ptr addrspace(271) %63, !3645, !DIExpression(), !3647)
  %64 = add i8 %61, 1, !dbg !3664
    #dbg_value(i8 %64, !3646, !DIExpression(), !3647)
  %65 = icmp ugt i8 %64, -107, !dbg !3665
  %66 = select i1 %65, i8 0, i8 %64, !dbg !3667
    #dbg_value(i8 %66, !3646, !DIExpression(), !3647)
  %67 = load i32, ptr addrspace(271) %63, align 4, !dbg !3668
  %68 = icmp eq i32 %67, 0, !dbg !3670
  br i1 %68, label %69, label %78, !dbg !3671

69:                                               ; preds = %60
  store i32 1, ptr addrspace(271) %63, align 4, !dbg !3672
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4, !dbg !3674
  store ptr addrspace(271) null, ptr addrspace(271) %70, align 4, !dbg !3675
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !3676
  store ptr addrspace(271) null, ptr addrspace(271) %71, align 4, !dbg !3677
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 12, !dbg !3678
  store ptr addrspace(271) null, ptr addrspace(271) %72, align 4, !dbg !3679
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !3680
  store ptr addrspace(271) null, ptr addrspace(271) %73, align 4, !dbg !3681
  %74 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !3682
  tail call void @EftPart10_LinkGroup(ptr noundef nonnull %4, ptr noundef nonnull %22, ptr noundef %74) #10, !dbg !3683
  %75 = zext i8 %66 to i32, !dbg !3684
  %76 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !3685
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 53408, !dbg !3686
  store i32 %75, ptr addrspace(271) %77, align 4, !dbg !3687
    #dbg_value(ptr addrspace(271) %63, !3600, !DIExpression(), !3607)
  br label %82, !dbg !3688

78:                                               ; preds = %60
  %79 = zext i8 %66 to i32, !dbg !3690
  %80 = icmp eq i32 %56, %79, !dbg !3691
  br i1 %80, label %81, label %60, !dbg !3692, !llvm.loop !3693

81:                                               ; preds = %78
    #dbg_value(ptr addrspace(271) addrspacecast (ptr null to ptr addrspace(271)), !3600, !DIExpression(), !3607)
  br i1 %28, label %114, label %82, !dbg !3695

82:                                               ; preds = %69, %81, %42
  %83 = phi ptr addrspace(271) [ addrspacecast (ptr null to ptr addrspace(271)), %81 ], [ %43, %42 ], [ %63, %69 ], !dbg !3607
    #dbg_value(ptr addrspace(271) %83, !3600, !DIExpression(), !3607)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !3696
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !3696
  %86 = icmp eq ptr addrspace(271) %85, null, !dbg !3698
  br i1 %86, label %87, label %109, !dbg !3699

87:                                               ; preds = %82
  %88 = load float, ptr addrspace(271) %23, align 4, !dbg !3700
  %89 = fmul float %88, 0x400921FB40000000, !dbg !3702
  %90 = load float, ptr %18, align 8, !dbg !3703
  %91 = fadd float %90, %89, !dbg !3704
  store float %91, ptr %18, align 8, !dbg !3705
  %92 = load float, ptr %24, align 8, !dbg !3706
  %93 = load float, ptr %25, align 8, !dbg !3707
  %94 = fadd float %92, %93, !dbg !3708
  %95 = tail call float @Rand_FloatRange(float noundef %92, float noundef %94) #10, !dbg !3709
  %96 = fmul float %95, 0x400921FB40000000, !dbg !3710
  %97 = fadd float %41, %96, !dbg !3711
  %98 = tail call float @EftMath_WrapAngle(float noundef %97) #10, !dbg !3712
    #dbg_value(float %98, !3605, !DIExpression(), !3607)
  %99 = uitofp nneg i32 %44 to float, !dbg !3713
  %100 = fmul float %9, %99, !dbg !3714
  %101 = load float, ptr %26, align 8, !dbg !3715
  %102 = load float, ptr %27, align 8, !dbg !3716
  %103 = fadd float %101, %102, !dbg !3717
  %104 = tail call float @Rand_FloatRange(float noundef %101, float noundef %103) #10, !dbg !3718
  %105 = fmul float %104, 0x400921FB40000000, !dbg !3719
  %106 = fadd float %100, %105, !dbg !3720
  %107 = tail call float @EftMath_WrapAngle(float noundef %106) #10, !dbg !3721
    #dbg_value(float %107, !3606, !DIExpression(), !3607)
  %108 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !3722
  tail call void @EftPart10_Emit(ptr noundef %0, ptr noundef %108, float noundef %98, float noundef %107) #10, !dbg !3723
  br label %109, !dbg !3724

109:                                              ; preds = %87, %82
  %110 = load i32, ptr addrspace(271) %83, align 4, !dbg !3725
  %111 = or i32 %110, 2048, !dbg !3726
  store i32 %111, ptr addrspace(271) %83, align 4, !dbg !3727
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 12, !dbg !3728
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !3729
    #dbg_value(ptr addrspace(271) %113, !3600, !DIExpression(), !3607)
  br label %114, !dbg !3730

114:                                              ; preds = %81, %109
  %115 = phi ptr addrspace(271) [ null, %81 ], [ %113, %109 ], !dbg !3731
    #dbg_value(ptr addrspace(271) %115, !3600, !DIExpression(), !3607)
  %116 = add nuw nsw i32 %44, 1, !dbg !3732
    #dbg_value(i32 %116, !3604, !DIExpression(), !3607)
  %117 = load float, ptr %6, align 4, !dbg !3733
  %118 = fptosi float %117 to i32, !dbg !3734
  %119 = icmp slt i32 %116, %118, !dbg !3735
  br i1 %119, label %42, label %120, !dbg !3736, !llvm.loop !3737

120:                                              ; preds = %114, %29
  %121 = phi i32 [ %36, %29 ], [ %118, %114 ], !dbg !3623
  %122 = phi float [ %30, %29 ], [ %117, %114 ], !dbg !3740
  %123 = phi ptr addrspace(271) [ %31, %29 ], [ %115, %114 ], !dbg !3741
    #dbg_value(ptr addrspace(271) %123, !3600, !DIExpression(), !3607)
  %124 = add nuw nsw i32 %32, 1, !dbg !3742
    #dbg_value(i32 %124, !3603, !DIExpression(), !3607)
  %125 = icmp slt i32 %32, %121, !dbg !3743
  br i1 %125, label %29, label %126, !dbg !3744, !llvm.loop !3745

126:                                              ; preds = %120, %1
  ret void, !dbg !3748
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Step(float noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3749 {
    #dbg_value(float %0, !3753, !DIExpression(), !3766)
    #dbg_value(ptr %1, !3754, !DIExpression(), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3767
  %4 = load ptr addrspace(271), ptr %3, align 8, !dbg !3768
    #dbg_value(ptr addrspace(271) %4, !3756, !DIExpression(), !3766)
    #dbg_value(float 0.000000e+00, !3757, !DIExpression(), !3766)
    #dbg_value(float 0.000000e+00, !3758, !DIExpression(), !3766)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 500, !dbg !3769
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !3769
  %7 = and i32 %6, 1, !dbg !3771
  %8 = icmp eq i32 %7, 0, !dbg !3772
  br i1 %8, label %21, label %9, !dbg !3773

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !3774
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !3776
  %12 = load float, ptr %11, align 4, !dbg !3776
  %13 = fneg float %12, !dbg !3777
  %14 = tail call float @Mathf_Asin(float noundef %13) #10, !dbg !3778
  %15 = tail call float @EftMath_WrapAngle(float noundef %14) #10, !dbg !3779
    #dbg_value(float %15, !3758, !DIExpression(), !3766)
  %16 = load float, ptr %10, align 8, !dbg !3780
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !3781
  %18 = load float, ptr %17, align 8, !dbg !3781
  %19 = tail call float @Port_atan2f(float noundef %16, float noundef %18) #10, !dbg !3782
  %20 = tail call float @EftMath_WrapAngle(float noundef %19) #10, !dbg !3783
    #dbg_value(float %20, !3757, !DIExpression(), !3766)
  br label %21, !dbg !3784

21:                                               ; preds = %9, %2
  %22 = phi float [ %20, %9 ], [ 0.000000e+00, %2 ], !dbg !3766
  %23 = phi float [ %15, %9 ], [ 0.000000e+00, %2 ], !dbg !3766
    #dbg_value(float %23, !3758, !DIExpression(), !3766)
    #dbg_value(float %22, !3757, !DIExpression(), !3766)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 964, !dbg !3785
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !3786
    #dbg_value(ptr addrspace(271) %25, !3759, !DIExpression(), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float 1.000000e+00, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !3787
  br i1 %26, label %464, label %27, !dbg !3789

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 96
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 616
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 660
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 664
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 608
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 612
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 496
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 584
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 592
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 488
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 492
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 960
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 668
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 506
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 924
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 968
  br label %44, !dbg !3789

44:                                               ; preds = %27, %455
  %45 = phi float [ 1.000000e+00, %27 ], [ %456, %455 ]
  %46 = phi ptr addrspace(271) [ %25, %27 ], [ %462, %455 ]
  %47 = phi float [ 1.000000e+00, %27 ], [ %457, %455 ]
  %48 = phi float [ 1.000000e+00, %27 ], [ %458, %455 ]
    #dbg_value(float %45, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(ptr addrspace(271) %46, !3759, !DIExpression(), !3766)
    #dbg_value(float %47, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %48, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !3790
    #dbg_value(ptr addrspace(271) poison, !3760, !DIExpression(), !3766)
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !3792
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !3793
  br i1 %51, label %52, label %54, !dbg !3795

52:                                               ; preds = %44
  %53 = load i32, ptr addrspace(271) %46, align 4, !dbg !3796
  br label %446, !dbg !3797

54:                                               ; preds = %44
  %55 = addrspacecast ptr addrspace(271) %49 to ptr
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8
  %57 = addrspacecast ptr addrspace(271) %56 to ptr
  br label %58, !dbg !3795

58:                                               ; preds = %54, %435
  %59 = phi ptr addrspace(271) [ %50, %54 ], [ %440, %435 ]
  %60 = phi float [ %45, %54 ], [ %438, %435 ]
  %61 = phi float [ %47, %54 ], [ %437, %435 ]
  %62 = phi float [ %48, %54 ], [ %436, %435 ]
    #dbg_value(float %60, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(float %61, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %62, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 308, !dbg !3799
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !3799
  %65 = fcmp ogt float %64, 0.000000e+00, !dbg !3802
  br i1 %65, label %66, label %68, !dbg !3803

66:                                               ; preds = %58
  %67 = fadd float %64, -1.000000e+00, !dbg !3804
  store float %67, ptr addrspace(271) %63, align 4, !dbg !3806
  br label %435, !dbg !3807

68:                                               ; preds = %58
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 316, !dbg !3808
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !3808
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 312, !dbg !3809
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3809
  %73 = fdiv float %70, %72, !dbg !3810
    #dbg_value(float %73, !3761, !DIExpression(), !3766)
    #dbg_value(float 0.000000e+00, !3763, !DIExpression(), !3766)
  %74 = load i32, ptr addrspace(271) %5, align 4, !dbg !3811
  %75 = and i32 %74, 256, !dbg !3813
  %76 = icmp eq i32 %75, 0, !dbg !3814
  br i1 %76, label %142, label %77, !dbg !3815

77:                                               ; preds = %68
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 288, !dbg !3816
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !3816
  %80 = fcmp ogt float %79, 0.000000e+00, !dbg !3819
  br i1 %80, label %81, label %89, !dbg !3820

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 284, !dbg !3821
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !3821
  %84 = fdiv float %83, %79, !dbg !3823
  %85 = fcmp olt float %84, 0.000000e+00, !dbg !3824
  br i1 %85, label %89, label %86, !dbg !3825

86:                                               ; preds = %81
  %87 = fcmp ogt float %84, 1.000000e+00, !dbg !3826
  br i1 %87, label %89, label %88, !dbg !3827

88:                                               ; preds = %86
  br label %89, !dbg !3828

89:                                               ; preds = %77, %81, %86, %88
  %90 = phi float [ 1.000000e+00, %86 ], [ 0.000000e+00, %81 ], [ %84, %88 ], [ 1.000000e+00, %77 ], !dbg !3829
    #dbg_value(float %90, !3763, !DIExpression(), !3766)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 320, !dbg !3830
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !3830
  %93 = and i32 %92, 8192, !dbg !3832
  %94 = icmp eq i32 %93, 0, !dbg !3833
  br i1 %94, label %102, label %95, !dbg !3834

95:                                               ; preds = %89
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 272, !dbg !3835
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !3837
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 260, !dbg !3838
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !3839
  %100 = fmul float %90, %99, !dbg !3840
  %101 = fadd float %97, %100, !dbg !3841
    #dbg_value(float %101, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  br label %102, !dbg !3842

102:                                              ; preds = %95, %89
  %103 = phi float [ %101, %95 ], [ %62, %89 ], !dbg !3766
    #dbg_value(float %103, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %104 = and i32 %92, 16384, !dbg !3843
  %105 = icmp eq i32 %104, 0, !dbg !3845
  br i1 %105, label %113, label %106, !dbg !3846

106:                                              ; preds = %102
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 276, !dbg !3847
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !3847
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 264, !dbg !3849
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !3849
  %111 = fmul float %90, %110, !dbg !3850
  %112 = fadd float %108, %111, !dbg !3851
    #dbg_value(float %112, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
  br label %113, !dbg !3852

113:                                              ; preds = %106, %102
  %114 = phi float [ %112, %106 ], [ %61, %102 ], !dbg !3766
    #dbg_value(float %114, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
  %115 = and i32 %92, 32768, !dbg !3853
  %116 = icmp eq i32 %115, 0, !dbg !3855
  br i1 %116, label %124, label %117, !dbg !3856

117:                                              ; preds = %113
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 280, !dbg !3857
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !3857
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 268, !dbg !3859
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !3859
  %122 = fmul float %90, %121, !dbg !3860
  %123 = fadd float %119, %122, !dbg !3861
    #dbg_value(float %123, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
  br label %124, !dbg !3862

124:                                              ; preds = %117, %113
  %125 = phi float [ %123, %117 ], [ %60, %113 ], !dbg !3766
    #dbg_value(float %125, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
  %126 = and i32 %92, 65536, !dbg !3863
  %127 = icmp eq i32 %126, 0, !dbg !3865
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 284, !dbg !3866
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !3866
  %130 = select i1 %127, float 1.000000e+00, float -1.000000e+00
  %131 = fadd float %129, %130, !dbg !3866
  store float %131, ptr addrspace(271) %128, align 4, !dbg !3866
  %132 = fcmp ult float %131, %79, !dbg !3867
  %133 = fcmp ugt float %131, 0.000000e+00
  %134 = and i1 %133, %132, !dbg !3869
  br i1 %134, label %142, label %135, !dbg !3869

135:                                              ; preds = %124
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 284, !dbg !3870
  %137 = xor i32 %92, 65536, !dbg !3871
  store i32 %137, ptr addrspace(271) %91, align 4, !dbg !3873
  %138 = fcmp olt float %131, 0.000000e+00, !dbg !3874
  %139 = fcmp olt float %79, %131, !dbg !3875
  %140 = select i1 %139, float %79, float %131, !dbg !3875
  %141 = select i1 %138, float 0.000000e+00, float %140, !dbg !3875
  store float %141, ptr addrspace(271) %136, align 4, !dbg !3876
  br label %142, !dbg !3877

142:                                              ; preds = %68, %124, %135
  %143 = phi float [ %103, %135 ], [ %103, %124 ], [ 1.000000e+00, %68 ], !dbg !3878
  %144 = phi float [ %114, %135 ], [ %114, %124 ], [ 1.000000e+00, %68 ], !dbg !3878
  %145 = phi float [ %125, %135 ], [ %125, %124 ], [ 1.000000e+00, %68 ], !dbg !3878
    #dbg_value(float %145, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(float %144, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %143, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
    #dbg_value(float 0.000000e+00, !3764, !DIExpression(), !3766)
  %146 = load i32, ptr addrspace(271) %5, align 4, !dbg !3879
  %147 = and i32 %146, 128, !dbg !3881
  %148 = icmp eq i32 %147, 0, !dbg !3882
  br i1 %148, label %193, label %149, !dbg !3883

149:                                              ; preds = %142
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 256, !dbg !3884
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !3884
  %152 = fcmp ogt float %151, 0.000000e+00, !dbg !3887
  br i1 %152, label %153, label %161, !dbg !3888

153:                                              ; preds = %149
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 252, !dbg !3889
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !3889
  %156 = fdiv float %155, %151, !dbg !3891
  %157 = fcmp olt float %156, 0.000000e+00, !dbg !3892
  br i1 %157, label %161, label %158, !dbg !3893

158:                                              ; preds = %153
  %159 = fcmp ogt float %156, 1.000000e+00, !dbg !3894
  br i1 %159, label %161, label %160, !dbg !3895

160:                                              ; preds = %158
  br label %161, !dbg !3896

161:                                              ; preds = %149, %153, %158, %160
  %162 = phi float [ 1.000000e+00, %158 ], [ 0.000000e+00, %153 ], [ %156, %160 ], [ 1.000000e+00, %149 ], !dbg !3897
    #dbg_value(float %162, !3764, !DIExpression(), !3766)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 248, !dbg !3898
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !3898
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 300, !dbg !3899
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !3899
  %167 = fmul float %162, %166, !dbg !3900
  %168 = fadd float %164, %167, !dbg !3901
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 244, !dbg !3902
  store float %168, ptr addrspace(271) %169, align 4, !dbg !3903
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 320, !dbg !3904
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !3904
  %172 = and i32 %171, 4096, !dbg !3906
  %173 = icmp eq i32 %172, 0, !dbg !3907
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 252, !dbg !3908
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !3908
  %176 = select i1 %173, float 1.000000e+00, float -1.000000e+00
  %177 = fadd float %175, %176, !dbg !3908
  store float %177, ptr addrspace(271) %174, align 4, !dbg !3908
  %178 = fcmp ugt float %151, %177, !dbg !3909
  %179 = fcmp ugt float %177, 0.000000e+00
  %180 = and i1 %178, %179, !dbg !3911
  br i1 %180, label %193, label %181, !dbg !3911

181:                                              ; preds = %161
  %182 = xor i32 %171, 4096, !dbg !3912
  store i32 %182, ptr addrspace(271) %170, align 4, !dbg !3914
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 284, !dbg !3915
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !3915
  %185 = fcmp olt float %184, 0.000000e+00, !dbg !3916
  br i1 %185, label %191, label %186, !dbg !3917

186:                                              ; preds = %181
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 288, !dbg !3918
  %188 = load float, ptr addrspace(271) %187, align 4, !dbg !3918
  %189 = fcmp olt float %188, %184, !dbg !3919
  %190 = select i1 %189, float %188, float %184, !dbg !3920
  br label %191, !dbg !3920

191:                                              ; preds = %186, %181
  %192 = phi float [ 0.000000e+00, %181 ], [ %190, %186 ], !dbg !3921
  store float %192, ptr addrspace(271) %183, align 4, !dbg !3922
  br label %193, !dbg !3923

193:                                              ; preds = %161, %191, %142
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !3924
  %195 = load float, ptr addrspace(271) %194, align 4, !dbg !3924
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 192, !dbg !3925
  %197 = load float, ptr addrspace(271) %196, align 4, !dbg !3926
  %198 = fadd float %195, %197, !dbg !3927
  store float %198, ptr addrspace(271) %196, align 4, !dbg !3928
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 212, !dbg !3929
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !3930
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 200, !dbg !3931
  %202 = load float, ptr addrspace(271) %201, align 4, !dbg !3932
  %203 = fadd float %200, %202, !dbg !3933
  store float %203, ptr addrspace(271) %201, align 4, !dbg !3934
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 216, !dbg !3935
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !3935
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 204, !dbg !3936
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !3937
  %208 = fadd float %205, %207, !dbg !3938
  store float %208, ptr addrspace(271) %206, align 4, !dbg !3939
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 220, !dbg !3940
  %210 = load float, ptr addrspace(271) %209, align 4, !dbg !3940
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 208, !dbg !3941
  %212 = load float, ptr addrspace(271) %211, align 4, !dbg !3942
  %213 = fadd float %210, %212, !dbg !3943
  store float %213, ptr addrspace(271) %211, align 4, !dbg !3944
  %214 = tail call float @EftMath_WrapAngle(float noundef %203) #10, !dbg !3945
  store float %214, ptr addrspace(271) %201, align 4, !dbg !3946
  %215 = load float, ptr addrspace(271) %206, align 4, !dbg !3947
  %216 = tail call float @EftMath_WrapAngle(float noundef %215) #10, !dbg !3948
  store float %216, ptr addrspace(271) %206, align 4, !dbg !3949
  %217 = load float, ptr addrspace(271) %211, align 4, !dbg !3950
  %218 = tail call float @EftMath_WrapAngle(float noundef %217) #10, !dbg !3951
  store float %218, ptr addrspace(271) %211, align 4, !dbg !3952
  %219 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !3953
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !3954
  %221 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !3955
  %222 = load float, ptr addrspace(271) %196, align 4, !dbg !3956
  %223 = load float, ptr %28, align 8, !dbg !3957
  %224 = fmul float %222, %223, !dbg !3958
  %225 = load float, ptr %29, align 8, !dbg !3959
  %226 = fmul float %224, %225, !dbg !3960
  tail call void @Vec3_Scale(ptr noundef %219, ptr noundef %221, float noundef %226) #10, !dbg !3961
  tail call void @Vu0Cur_Push() #10, !dbg !3962
  tail call void @Vu0Cur_LoadIdentity() #10, !dbg !3963
  %227 = load float, ptr %30, align 4, !dbg !3964
  tail call void @Vu0Cur_RotateX(float noundef %227) #10, !dbg !3965
  %228 = load float, ptr %31, align 8, !dbg !3966
  tail call void @Vu0Cur_RotateY(float noundef %228) #10, !dbg !3967
  %229 = load float, ptr addrspace(271) %201, align 4, !dbg !3968
  %230 = load float, ptr %32, align 8, !dbg !3969
  %231 = fadd float %229, %230, !dbg !3970
  %232 = fadd float %23, %231, !dbg !3971
  %233 = tail call float @EftMath_WrapAngle(float noundef %232) #10, !dbg !3972
  tail call void @Vu0Cur_RotateX(float noundef %233) #10, !dbg !3973
  %234 = load float, ptr addrspace(271) %206, align 4, !dbg !3974
  %235 = load float, ptr %33, align 4, !dbg !3975
  %236 = fadd float %234, %235, !dbg !3976
  %237 = fadd float %22, %236, !dbg !3977
  %238 = tail call float @EftMath_WrapAngle(float noundef %237) #10, !dbg !3978
  tail call void @Vu0Cur_RotateY(float noundef %238) #10, !dbg !3979
  tail call void @Vu0Cur_MulVec4(ptr noundef %219, ptr noundef %219) #10, !dbg !3980
  tail call void @Vu0Cur_Pop() #10, !dbg !3981
  %239 = load float, ptr addrspace(271) %34, align 4, !dbg !3982
  %240 = fcmp olt float %73, %239, !dbg !3984
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 224, !dbg !3985
  %242 = load float, ptr addrspace(271) %241, align 4, !dbg !3985
  %243 = select i1 %240, i32 228, i32 232
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 %243, !dbg !3985
  %245 = load float, ptr addrspace(271) %244, align 4, !dbg !3985
  %246 = fadd float %245, %242, !dbg !3985
  store float %246, ptr addrspace(271) %241, align 4, !dbg !3985
    #dbg_value(float 0.000000e+00, !3762, !DIExpression(), !3766)
    #dbg_value(float 0.000000e+00, !3765, !DIExpression(), !3766)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 320, !dbg !3986
  %248 = load i32, ptr addrspace(271) %247, align 4, !dbg !3986
  %249 = and i32 %248, 128, !dbg !3988
  %250 = icmp eq i32 %249, 0, !dbg !3989
  br i1 %250, label %294, label %251, !dbg !3990

251:                                              ; preds = %193
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 292, !dbg !3991
  %253 = load float, ptr addrspace(271) %252, align 4, !dbg !3991
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 296, !dbg !3993
  %255 = load float, ptr addrspace(271) %254, align 4, !dbg !3993
  %256 = fdiv float %253, %255, !dbg !3994
  %257 = fcmp olt float %256, 0.000000e+00, !dbg !3995
  br i1 %257, label %261, label %258, !dbg !3996

258:                                              ; preds = %251
  %259 = fcmp ogt float %256, 1.000000e+00, !dbg !3997
  br i1 %259, label %261, label %260, !dbg !3998

260:                                              ; preds = %258
  br label %261, !dbg !3999

261:                                              ; preds = %260, %258, %251
  %262 = phi float [ 0.000000e+00, %251 ], [ %256, %260 ], [ 1.000000e+00, %258 ], !dbg !4000
    #dbg_value(float %262, !3765, !DIExpression(), !3766)
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 48, !dbg !4001
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !4002
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 64, !dbg !4003
  %266 = load float, ptr addrspace(271) %265, align 4, !dbg !4004
  %267 = fmul float %262, %266, !dbg !4005
  %268 = fadd float %264, %267, !dbg !4006
  %269 = fmul float %143, %268, !dbg !4007
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 80, !dbg !4008
  store float %269, ptr addrspace(271) %270, align 4, !dbg !4009
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 52, !dbg !4010
  %272 = load float, ptr addrspace(271) %271, align 4, !dbg !4010
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 68, !dbg !4011
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !4011
  %275 = fmul float %262, %274, !dbg !4012
  %276 = fadd float %272, %275, !dbg !4013
  %277 = fmul float %144, %276, !dbg !4014
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 84, !dbg !4015
  store float %277, ptr addrspace(271) %278, align 4, !dbg !4016
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 56, !dbg !4017
  %280 = load float, ptr addrspace(271) %279, align 4, !dbg !4017
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 72, !dbg !4018
  %282 = load float, ptr addrspace(271) %281, align 4, !dbg !4018
  %283 = fmul float %262, %282, !dbg !4019
  %284 = fadd float %280, %283, !dbg !4020
  %285 = fmul float %145, %284, !dbg !4021
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 88, !dbg !4022
  store float %285, ptr addrspace(271) %286, align 4, !dbg !4023
  %287 = load float, ptr %35, align 8, !dbg !4024
  %288 = fcmp ugt float %287, %73, !dbg !4026
  br i1 %288, label %307, label %289, !dbg !4027

289:                                              ; preds = %261
  %290 = load float, ptr %36, align 8, !dbg !4028
  %291 = fcmp olt float %73, %290, !dbg !4029
  br i1 %291, label %292, label %307, !dbg !4030

292:                                              ; preds = %289
  %293 = fadd float %253, 1.000000e+00, !dbg !4031
  store float %293, ptr addrspace(271) %252, align 4, !dbg !4033
  br label %307, !dbg !4034

294:                                              ; preds = %193
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 48, !dbg !4035
  %296 = load float, ptr addrspace(271) %295, align 4, !dbg !4037
  %297 = fmul float %143, %296, !dbg !4038
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 80, !dbg !4039
  store float %297, ptr addrspace(271) %298, align 4, !dbg !4040
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 52, !dbg !4041
  %300 = load float, ptr addrspace(271) %299, align 4, !dbg !4041
  %301 = fmul float %144, %300, !dbg !4042
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 84, !dbg !4043
  store float %301, ptr addrspace(271) %302, align 4, !dbg !4044
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 56, !dbg !4045
  %304 = load float, ptr addrspace(271) %303, align 4, !dbg !4045
  %305 = fmul float %145, %304, !dbg !4046
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 88, !dbg !4047
  store float %305, ptr addrspace(271) %306, align 4, !dbg !4048
  br label %307

307:                                              ; preds = %261, %289, %292, %294
  %308 = load float, ptr addrspace(271) %37, align 4, !dbg !4049
  %309 = fcmp ugt float %73, %308, !dbg !4051
  br i1 %309, label %317, label %310, !dbg !4052

310:                                              ; preds = %307
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 236, !dbg !4053
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !4053
  %313 = fcmp ogt float %312, 0.000000e+00, !dbg !4054
  br i1 %313, label %314, label %317, !dbg !4055

314:                                              ; preds = %310
  %315 = load float, ptr addrspace(271) %69, align 4, !dbg !4056
  %316 = fdiv float %315, %312, !dbg !4058
    #dbg_value(float %316, !3762, !DIExpression(), !3766)
  br label %317, !dbg !4059

317:                                              ; preds = %307, %310, %314
  %318 = phi float [ %316, %314 ], [ 1.000000e+00, %310 ], [ 1.000000e+00, %307 ], !dbg !4060
    #dbg_value(float %318, !3762, !DIExpression(), !3766)
  %319 = load float, ptr addrspace(271) %38, align 4, !dbg !4061
  %320 = fcmp olt float %319, %73, !dbg !4063
  br i1 %320, label %321, label %332, !dbg !4064

321:                                              ; preds = %317
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 240, !dbg !4065
  %323 = load float, ptr addrspace(271) %322, align 4, !dbg !4065
  %324 = fcmp ogt float %323, 0.000000e+00, !dbg !4066
  br i1 %324, label %325, label %332, !dbg !4067

325:                                              ; preds = %321
  %326 = load float, ptr addrspace(271) %69, align 4, !dbg !4068
  %327 = load float, ptr addrspace(271) %71, align 4, !dbg !4070
  %328 = fsub float %327, %323, !dbg !4071
  %329 = fsub float %326, %328, !dbg !4072
  %330 = fdiv float %329, %323, !dbg !4073
  %331 = fsub float 1.000000e+00, %330, !dbg !4074
    #dbg_value(float %331, !3762, !DIExpression(), !3766)
  br label %332, !dbg !4075

332:                                              ; preds = %325, %321, %317
  %333 = phi float [ %331, %325 ], [ %318, %321 ], [ %318, %317 ], !dbg !4076
    #dbg_value(float %333, !3762, !DIExpression(), !3766)
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 60, !dbg !4077
  %335 = load float, ptr addrspace(271) %334, align 4, !dbg !4077
  %336 = fcmp olt float %333, 0.000000e+00, !dbg !4078
  %337 = fcmp ogt float %333, 1.000000e+00, !dbg !4079
  %338 = select i1 %337, float 1.000000e+00, float %333, !dbg !4079
  %339 = select i1 %336, float 0.000000e+00, float %338, !dbg !4079
  %340 = fmul float %335, %339, !dbg !4080
  %341 = fmul float %0, %340, !dbg !4081
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 80, !dbg !4082
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 92, !dbg !4083
  store float %341, ptr addrspace(271) %343, align 4, !dbg !4084
  %344 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !4085
  tail call void @Vec4_Clamp(ptr noundef %344, ptr noundef %344, float noundef 0.000000e+00, float noundef 2.550000e+02) #10, !dbg !4086
  %345 = load i32, ptr %39, align 8, !dbg !4087
  %346 = and i32 %345, 256, !dbg !4089
  %347 = icmp eq i32 %346, 0, !dbg !4090
  br i1 %347, label %405, label %348, !dbg !4091

348:                                              ; preds = %332
  %349 = load i32, ptr addrspace(271) %247, align 4, !dbg !4092
  %350 = and i32 %349, 512, !dbg !4095
  %351 = icmp eq i32 %350, 0, !dbg !4096
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 160, !dbg !4097
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !4097
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 304, !dbg !4097
  %355 = load float, ptr addrspace(271) %354, align 4, !dbg !4097
  %356 = fptosi float %355 to i32, !dbg !4097
  %357 = sext i32 %356 to i64, !dbg !4097
  %358 = getelementptr inbounds [4 x float], ptr %40, i64 %357, !dbg !4097
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 176, !dbg !4097
  %360 = addrspacecast ptr addrspace(271) %359 to ptr, !dbg !4097
  br i1 %351, label %376, label %361, !dbg !4098

361:                                              ; preds = %348
  %362 = getelementptr inbounds nuw i8, ptr %358, i64 8, !dbg !4099
  %363 = load float, ptr %362, align 4, !dbg !4099
  %364 = getelementptr inbounds nuw i8, ptr %358, i64 4, !dbg !4101
  %365 = load float, ptr %364, align 4, !dbg !4101
  %366 = load float, ptr %358, align 4, !dbg !4102
  tail call void @Vec4_Set(ptr noundef %353, float noundef %363, float noundef %365, float noundef %366, float noundef %365) #10, !dbg !4103
  %367 = load float, ptr addrspace(271) %354, align 4, !dbg !4104
  %368 = fptosi float %367 to i32, !dbg !4105
  %369 = sext i32 %368 to i64, !dbg !4106
  %370 = getelementptr inbounds [4 x float], ptr %40, i64 %369, !dbg !4106
  %371 = getelementptr inbounds nuw i8, ptr %370, i64 8, !dbg !4106
  %372 = load float, ptr %371, align 4, !dbg !4106
  %373 = getelementptr inbounds nuw i8, ptr %370, i64 12, !dbg !4107
  %374 = load float, ptr %373, align 4, !dbg !4107
  %375 = load float, ptr %370, align 4, !dbg !4108
  tail call void @Vec4_Set(ptr noundef %360, float noundef %372, float noundef %374, float noundef %375, float noundef %374) #10, !dbg !4109
  br label %391, !dbg !4110

376:                                              ; preds = %348
  %377 = load float, ptr %358, align 4, !dbg !4111
  %378 = getelementptr inbounds nuw i8, ptr %358, i64 4, !dbg !4113
  %379 = load float, ptr %378, align 4, !dbg !4113
  %380 = getelementptr inbounds nuw i8, ptr %358, i64 8, !dbg !4114
  %381 = load float, ptr %380, align 4, !dbg !4114
  tail call void @Vec4_Set(ptr noundef %353, float noundef %377, float noundef %379, float noundef %381, float noundef %379) #10, !dbg !4115
  %382 = load float, ptr addrspace(271) %354, align 4, !dbg !4116
  %383 = fptosi float %382 to i32, !dbg !4117
  %384 = sext i32 %383 to i64, !dbg !4118
  %385 = getelementptr inbounds [4 x float], ptr %40, i64 %384, !dbg !4118
  %386 = load float, ptr %385, align 4, !dbg !4118
  %387 = getelementptr inbounds nuw i8, ptr %385, i64 12, !dbg !4119
  %388 = load float, ptr %387, align 4, !dbg !4119
  %389 = getelementptr inbounds nuw i8, ptr %385, i64 8, !dbg !4120
  %390 = load float, ptr %389, align 4, !dbg !4120
  tail call void @Vec4_Set(ptr noundef %360, float noundef %386, float noundef %388, float noundef %390, float noundef %388) #10, !dbg !4121
  br label %391

391:                                              ; preds = %376, %361
  %392 = load float, ptr addrspace(271) %69, align 4, !dbg !4122
  %393 = fptosi float %392 to i32, !dbg !4124
  %394 = load i8, ptr addrspace(271) %41, align 2, !dbg !4125
  %395 = zext i8 %394 to i32, !dbg !4126
  %396 = srem i32 %393, %395, !dbg !4127
  %397 = icmp eq i32 %396, 0, !dbg !4128
  br i1 %397, label %398, label %405, !dbg !4129

398:                                              ; preds = %391
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 304, !dbg !4130
  %400 = load float, ptr addrspace(271) %399, align 4, !dbg !4132
  %401 = fadd float %400, 1.000000e+00, !dbg !4133
  store float %401, ptr addrspace(271) %399, align 4, !dbg !4134
  %402 = load float, ptr %42, align 4, !dbg !4135
  %403 = fcmp ugt float %402, %401, !dbg !4137
  br i1 %403, label %405, label %404, !dbg !4138

404:                                              ; preds = %398
  store float 0.000000e+00, ptr addrspace(271) %399, align 4, !dbg !4139
  br label %405, !dbg !4141

405:                                              ; preds = %391, %404, %398, %332
  %406 = load float, ptr addrspace(271) %343, align 4, !dbg !4142
  %407 = fcmp ogt float %406, 0.000000e+00, !dbg !4144
  br i1 %407, label %408, label %421, !dbg !4145

408:                                              ; preds = %405
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 224, !dbg !4146
  %410 = load float, ptr addrspace(271) %409, align 4, !dbg !4146
  %411 = fcmp ogt float %410, 0.000000e+00, !dbg !4147
  br i1 %411, label %412, label %421, !dbg !4148

412:                                              ; preds = %408
  %413 = load ptr addrspace(271), ptr %3, align 8, !dbg !4149
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 524, !dbg !4152
  %415 = load i8, ptr addrspace(271) %414, align 4, !dbg !4152
  %416 = icmp eq i8 %415, 1, !dbg !4153
  br i1 %416, label %418, label %417, !dbg !4154

417:                                              ; preds = %412
  tail call void @Vu0Cur_Push() #10, !dbg !4155
  tail call void @Vu0Cur_LoadIdentity() #10, !dbg !4157
  tail call void @EftPart10_BuildCorners(ptr noundef %219, ptr noundef nonnull %1) #10, !dbg !4158
  tail call void @Vu0Cur_Pop() #10, !dbg !4159
  br label %418, !dbg !4160

418:                                              ; preds = %417, %412
  %419 = load i32, ptr addrspace(271) %247, align 4, !dbg !4161
  %420 = or i32 %419, 64, !dbg !4162
  br label %424, !dbg !4163

421:                                              ; preds = %408, %405
  %422 = load i32, ptr addrspace(271) %247, align 4, !dbg !4164
  %423 = and i32 %422, -65, !dbg !4166
  br label %424

424:                                              ; preds = %421, %418
  %425 = phi i32 [ %423, %421 ], [ %420, %418 ], !dbg !4167
  store i32 %425, ptr addrspace(271) %247, align 4, !dbg !4167
  %426 = load float, ptr addrspace(271) %69, align 4, !dbg !4168
  %427 = fadd float %426, 1.000000e+00, !dbg !4169
  store float %427, ptr addrspace(271) %69, align 4, !dbg !4170
  %428 = load float, ptr addrspace(271) %71, align 4, !dbg !4171
  %429 = fcmp ugt float %428, %427, !dbg !4173
  br i1 %429, label %430, label %434, !dbg !4174

430:                                              ; preds = %424
  %431 = load i32, ptr %39, align 8, !dbg !4175
  %432 = and i32 %431, 32, !dbg !4176
  %433 = icmp eq i32 %432, 0, !dbg !4177
  br i1 %433, label %435, label %434, !dbg !4178

434:                                              ; preds = %430, %424
  tail call void @EftPart10_UnlinkPtcl(ptr noundef %55, ptr noundef %57, ptr noundef %219) #10, !dbg !4179
  store i32 0, ptr addrspace(271) %247, align 4, !dbg !4181
  br label %435, !dbg !4182

435:                                              ; preds = %430, %434, %66
  %436 = phi float [ %62, %66 ], [ %143, %434 ], [ %143, %430 ], !dbg !3766
  %437 = phi float [ %61, %66 ], [ %144, %434 ], [ %144, %430 ], !dbg !3766
  %438 = phi float [ %60, %66 ], [ %145, %434 ], [ %145, %430 ], !dbg !3766
    #dbg_value(float %438, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(float %437, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %436, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 324, !dbg !4183
    #dbg_value(ptr addrspace(271) poison, !3760, !DIExpression(), !3766)
  %440 = load ptr addrspace(271), ptr addrspace(271) %439, align 4, !dbg !4184
    #dbg_value(float %438, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(ptr addrspace(271) %440, !3760, !DIExpression(), !3766)
    #dbg_value(float %437, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %436, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %441 = icmp eq ptr addrspace(271) %440, null, !dbg !4185
  br i1 %441, label %442, label %58, !dbg !4186, !llvm.loop !4187

442:                                              ; preds = %435
  %443 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !4190
  %444 = icmp eq ptr addrspace(271) %443, null, !dbg !4191
  %445 = load i32, ptr addrspace(271) %46, align 4, !dbg !3796
  br i1 %444, label %446, label %455, !dbg !3797

446:                                              ; preds = %52, %442
  %447 = phi i32 [ %53, %52 ], [ %445, %442 ]
  %448 = phi float [ %45, %52 ], [ %438, %442 ]
  %449 = phi float [ %47, %52 ], [ %437, %442 ]
  %450 = phi float [ %48, %52 ], [ %436, %442 ]
  %451 = and i32 %447, 2048, !dbg !4192
  %452 = icmp eq i32 %451, 0, !dbg !4195
  br i1 %452, label %453, label %455, !dbg !4196

453:                                              ; preds = %446
  %454 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !4197
  tail call void @EftPart10_UnlinkGroup(ptr noundef nonnull %24, ptr noundef nonnull %43, ptr noundef %454) #10, !dbg !4199
  br label %455, !dbg !4200

455:                                              ; preds = %446, %453, %442
  %456 = phi float [ %448, %446 ], [ %448, %453 ], [ %438, %442 ]
  %457 = phi float [ %449, %446 ], [ %449, %453 ], [ %437, %442 ]
  %458 = phi float [ %450, %446 ], [ %450, %453 ], [ %436, %442 ]
  %459 = phi i32 [ %447, %446 ], [ 0, %453 ], [ %445, %442 ], !dbg !3796
  %460 = and i32 %459, -2049, !dbg !4201
  store i32 %460, ptr addrspace(271) %46, align 4, !dbg !4202
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12, !dbg !4203
  %462 = load ptr addrspace(271), ptr addrspace(271) %461, align 4, !dbg !4204
    #dbg_value(float %456, !3755, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3766)
    #dbg_value(ptr addrspace(271) %462, !3759, !DIExpression(), !3766)
    #dbg_value(float %457, !3755, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3766)
    #dbg_value(float %458, !3755, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3766)
  %463 = icmp eq ptr addrspace(271) %462, null, !dbg !4205
  br i1 %463, label %464, label %44, !dbg !4206, !llvm.loop !4207

464:                                              ; preds = %455, %21
  ret void, !dbg !4210
}

; Function Attrs: noimplicitfloat
declare !dbg !4211 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4212 dso_local void @EftPart10_BuildTex(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftPart10_PostUpdate(ptr noundef readnone captures(none) %0) local_unnamed_addr #6 !dbg !4215 {
    #dbg_value(ptr %0, !4217, !DIExpression(), !4218)
  ret void, !dbg !4219
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4220 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4237
    #dbg_assign(i1 poison, !4225, !DIExpression(), !4237, ptr %2, !DIExpression(), !4238)
  %3 = alloca %struct.Vec4, align 4
  %4 = alloca %struct.Vec4, align 4
  %5 = alloca %struct.Vec4, align 4
  %6 = alloca %struct.Vec4, align 4
  %7 = alloca %struct.Vec4, align 4
  %8 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !4222, !DIExpression(), !4238)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4239
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !4240
    #dbg_value(ptr addrspace(271) %10, !4223, !DIExpression(), !4238)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !4241
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !4242
    #dbg_value(ptr addrspace(271) %12, !4224, !DIExpression(), !4238)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !4243
  %13 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 16) #10, !dbg !4244
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !4245
  store float 1.000000e+00, ptr %14, align 4, !dbg !4246, !DIAssignID !4247
    #dbg_assign(float 1.000000e+00, !4225, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4247, ptr %14, !DIExpression(), !4238)
  call void @Vu0Cur_Push() #10, !dbg !4248
  %15 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4249
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 320, !dbg !4250
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4251
  call void @Vu0Cur_LoadMtx(ptr noundef %17) #10, !dbg !4252
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 964, !dbg !4253
    #dbg_value(ptr addrspace(271) poison, !4226, !DIExpression(), !4238)
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !4254
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !4255
  br i1 %20, label %150, label %21, !dbg !4256

21:                                               ; preds = %1
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 524
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 500
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 507
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 956
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 960
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 96
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 616
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64
  %31 = addrspacecast ptr addrspace(271) %30 to ptr
  br label %32, !dbg !4256

32:                                               ; preds = %21, %146
  %33 = phi ptr addrspace(271) [ %19, %21 ], [ %148, %146 ]
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !4257
    #dbg_value(ptr addrspace(271) poison, !4227, !DIExpression(), !4238)
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !4258
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !4259
  br i1 %36, label %146, label %37, !dbg !4260

37:                                               ; preds = %32, %142
  %38 = phi ptr addrspace(271) [ %144, %142 ], [ %35, %32 ]
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 320, !dbg !4261
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !4261
  %41 = and i32 %40, 64, !dbg !4262
  %42 = icmp eq i32 %41, 0, !dbg !4263
  br i1 %42, label %142, label %43, !dbg !4264

43:                                               ; preds = %37
  %44 = load i8, ptr addrspace(271) %22, align 4, !dbg !4265
  %45 = icmp eq i8 %44, 1, !dbg !4266
  br i1 %45, label %46, label %122, !dbg !4267

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 224, !dbg !4268
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !4268
  %49 = load float, ptr addrspace(271) %28, align 8, !dbg !4269
  %50 = fmul float %48, %49, !dbg !4270
  %51 = load float, ptr addrspace(271) %29, align 8, !dbg !4271
  %52 = fmul float %50, %51, !dbg !4272
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 244, !dbg !4273
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !4273
  %55 = fmul float %52, %54, !dbg !4274
  %56 = fmul float %55, 5.000000e-01, !dbg !4275
    #dbg_value(float %56, !4228, !DIExpression(), !4276)
  %57 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !4277
  call void @Vec3_Add(ptr noundef nonnull %2, ptr noundef %57, ptr noundef %31) #10, !dbg !4278
  %58 = load i32, ptr addrspace(271) %23, align 4, !dbg !4279
  %59 = and i32 %58, 8, !dbg !4281
  %60 = icmp eq i32 %59, 0, !dbg !4282
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 80, !dbg !4283
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !4283
  br i1 %60, label %89, label %63, !dbg !4284

63:                                               ; preds = %46
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !4285
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4287
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 160, !dbg !4288
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !4289
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 164, !dbg !4290
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !4290
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 184, !dbg !4291
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !4291
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 188, !dbg !4292
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !4292
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 208, !dbg !4293
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !4293
  %76 = load i8, ptr addrspace(271) %24, align 1, !dbg !4294
  %77 = zext i8 %76 to i32, !dbg !4295
  %78 = load i32, ptr addrspace(271) %26, align 8, !dbg !4296
  %79 = lshr i32 %78, 10, !dbg !4297
  %80 = and i32 %79, 1, !dbg !4298
  %81 = load ptr addrspace(271), ptr addrspace(271) %27, align 8, !dbg !4299
  %82 = ptrtoint ptr addrspace(271) %81 to i32, !dbg !4300
  %83 = load i8, ptr addrspace(271) %25, align 4, !dbg !4301
  %84 = zext i8 %83 to i32, !dbg !4302
  %85 = shl nuw nsw i32 %84, 4, !dbg !4303
  %86 = add i32 %85, %82, !dbg !4304
  %87 = inttoptr i32 %86 to ptr addrspace(271), !dbg !4305
  %88 = load i64, ptr addrspace(271) %87, align 8, !dbg !4306
  call void @EftPart10_DrawBillboardClipped(ptr noundef nonnull %2, float noundef %56, float noundef %56, ptr noundef %62, ptr noundef %65, float noundef %67, float noundef %69, float noundef %71, float noundef %73, float noundef %75, i32 noundef %77, i32 noundef %80, i64 noundef %88, float noundef 2.000000e+00) #10, !dbg !4307
  br label %142, !dbg !4308

89:                                               ; preds = %46
  %90 = fmul float %56, 1.600000e+01, !dbg !4309
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !4311
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !4312
  %93 = fptosi float %92 to i32, !dbg !4313
  %94 = shl i32 %93, 4, !dbg !4314
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 36, !dbg !4315
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !4315
  %97 = fptosi float %96 to i32, !dbg !4316
  %98 = shl i32 %97, 4, !dbg !4317
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 160, !dbg !4318
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !4319
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 164, !dbg !4320
  %102 = load float, ptr addrspace(271) %101, align 4, !dbg !4320
  %103 = load i8, ptr addrspace(271) %24, align 1, !dbg !4321
  %104 = zext i8 %103 to i32, !dbg !4322
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 184, !dbg !4323
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !4323
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 188, !dbg !4324
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !4324
  %109 = load i32, ptr addrspace(271) %26, align 8, !dbg !4325
  %110 = lshr i32 %109, 10, !dbg !4326
  %111 = and i32 %110, 1, !dbg !4327
  %112 = load ptr addrspace(271), ptr addrspace(271) %27, align 8, !dbg !4328
  %113 = ptrtoint ptr addrspace(271) %112 to i32, !dbg !4329
  %114 = load i8, ptr addrspace(271) %25, align 4, !dbg !4330
  %115 = zext i8 %114 to i32, !dbg !4331
  %116 = shl nuw nsw i32 %115, 4, !dbg !4332
  %117 = add i32 %116, %113, !dbg !4333
  %118 = inttoptr i32 %117 to ptr addrspace(271), !dbg !4334
  %119 = load i64, ptr addrspace(271) %118, align 8, !dbg !4335
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 208, !dbg !4336
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !4336
  call void @EftPart10_DrawBillboard(ptr noundef nonnull %2, ptr noundef %62, float noundef %90, i32 noundef %94, i32 noundef %98, float noundef %90, float noundef %100, float noundef %102, i32 noundef %104, float noundef %106, float noundef %108, i32 noundef %111, i64 noundef %119, float noundef %121) #10, !dbg !4337
  br label %142

122:                                              ; preds = %43
  %123 = load i32, ptr addrspace(271) %23, align 4, !dbg !4338
  %124 = and i32 %123, 8, !dbg !4340
  %125 = icmp eq i32 %124, 0, !dbg !4341
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 96, !dbg !4342
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !4342
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 160, !dbg !4342
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 176, !dbg !4342
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 80, !dbg !4342
  %131 = load i8, ptr addrspace(271) %24, align 1, !dbg !4342
  %132 = zext i8 %131 to i32, !dbg !4342
  %133 = load i8, ptr addrspace(271) %25, align 4, !dbg !4342
  %134 = zext i8 %133 to i32, !dbg !4342
  %135 = load i32, ptr addrspace(271) %26, align 8, !dbg !4342
  %136 = lshr i32 %135, 10, !dbg !4342
  %137 = and i32 %136, 1, !dbg !4342
  %138 = load ptr addrspace(271), ptr addrspace(271) %27, align 8, !dbg !4342
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !4342
  br i1 %125, label %141, label %140, !dbg !4343

140:                                              ; preds = %122
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !4344
  %p32fix.2 = addrspacecast ptr addrspace(271) %128 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !4344
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !4344
  %p32fix.3 = addrspacecast ptr addrspace(271) %129 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !4344
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !4344
  %p32fix.4 = addrspacecast ptr addrspace(271) %130 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %5, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !4344
  call void @EftPart10_DrawQuadClipped(ptr noundef %127, ptr dead_on_return noundef nonnull %3, ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5, i32 noundef %132, i32 noundef %134, i32 noundef %137, ptr noundef %139) #10, !dbg !4344
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !4344
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !4344
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !4344
  br label %142, !dbg !4346

141:                                              ; preds = %122
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !4347
  %p32fix.5 = addrspacecast ptr addrspace(271) %128 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %6, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !4347
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !4347
  %p32fix.6 = addrspacecast ptr addrspace(271) %129 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %7, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !4347
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #9, !dbg !4347
  %p32fix.7 = addrspacecast ptr addrspace(271) %130 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %8, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !4347
  call void @EftPart10_DrawQuad(ptr noundef %127, ptr dead_on_return noundef nonnull %6, ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, i32 noundef %132, i32 noundef %134, i32 noundef %137, ptr noundef %139) #10, !dbg !4347
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !4347
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !4347
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #9, !dbg !4347
  br label %142

142:                                              ; preds = %63, %89, %37, %140, %141
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 324, !dbg !4349
    #dbg_value(ptr addrspace(271) poison, !4227, !DIExpression(), !4238)
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !4350
    #dbg_value(ptr addrspace(271) %144, !4227, !DIExpression(), !4238)
  %145 = icmp eq ptr addrspace(271) %144, null, !dbg !4351
  br i1 %145, label %146, label %37, !dbg !4352, !llvm.loop !4353

146:                                              ; preds = %142, %32
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !4356
    #dbg_value(ptr addrspace(271) poison, !4226, !DIExpression(), !4238)
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !4357
    #dbg_value(ptr addrspace(271) %148, !4226, !DIExpression(), !4238)
  %149 = icmp eq ptr addrspace(271) %148, null, !dbg !4358
  br i1 %149, label %150, label %32, !dbg !4359, !llvm.loop !4360

150:                                              ; preds = %146, %1
  call void @Vu0Cur_Pop() #10, !dbg !4363
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !4364
  ret void, !dbg !4365
}

; Function Attrs: noimplicitfloat
declare !dbg !4366 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4367 dso_local void @EftPart10_DrawBillboardClipped(ptr noundef, float noundef, float noundef, ptr noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4368 dso_local void @EftPart10_DrawBillboard(ptr noundef, ptr noundef, float noundef, i32 noundef, i32 noundef, float noundef, float noundef, float noundef, i32 noundef, float noundef, float noundef, i32 noundef, i64 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4371 dso_local void @EftPart10_DrawQuadClipped(ptr noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !4374 dso_local void @EftPart10_DrawQuad(ptr noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !4375 {
    #dbg_value(ptr %0, !4377, !DIExpression(), !4378)
  tail call void @BtlTask_SetDead(ptr noundef %0) #10, !dbg !4379
  ret void, !dbg !4380
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPart10_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4381 {
    #dbg_value(ptr %0, !4383, !DIExpression(), !4387)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4388
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4389
    #dbg_value(ptr addrspace(271) %3, !4384, !DIExpression(), !4387)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 964, !dbg !4390
    #dbg_value(ptr addrspace(271) poison, !4385, !DIExpression(), !4387)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4391
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4392
  br i1 %6, label %36, label %7, !dbg !4394

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %4 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 968
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  br label %11, !dbg !4394

11:                                               ; preds = %7, %32
  %12 = phi ptr addrspace(271) [ %5, %7 ], [ %34, %32 ]
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !4395
    #dbg_value(ptr addrspace(271) poison, !4386, !DIExpression(), !4387)
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !4397
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !4398
  br i1 %15, label %30, label %16, !dbg !4400

16:                                               ; preds = %11
  %17 = addrspacecast ptr addrspace(271) %13 to ptr
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8
  %19 = addrspacecast ptr addrspace(271) %18 to ptr
  br label %20, !dbg !4400

20:                                               ; preds = %16, %20
  %21 = phi ptr addrspace(271) [ %14, %16 ], [ %25, %20 ]
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 320, !dbg !4401
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !4403
  %23 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4404
  tail call void @EftPart10_UnlinkPtcl(ptr noundef %17, ptr noundef %19, ptr noundef %23) #10, !dbg !4405
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 324, !dbg !4406
    #dbg_value(ptr addrspace(271) poison, !4386, !DIExpression(), !4387)
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !4407
    #dbg_value(ptr addrspace(271) %25, !4386, !DIExpression(), !4387)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !4408
  br i1 %26, label %27, label %20, !dbg !4409, !llvm.loop !4410

27:                                               ; preds = %20
  %28 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !4413
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !4415
  br i1 %29, label %30, label %32, !dbg !4416

30:                                               ; preds = %11, %27
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !4417
  %31 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4419
  tail call void @EftPart10_UnlinkGroup(ptr noundef %8, ptr noundef %10, ptr noundef %31) #10, !dbg !4420
  br label %32, !dbg !4421

32:                                               ; preds = %27, %30
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !4422
    #dbg_value(ptr addrspace(271) poison, !4385, !DIExpression(), !4387)
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !4423
    #dbg_value(ptr addrspace(271) %34, !4385, !DIExpression(), !4387)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !4424
  br i1 %35, label %36, label %11, !dbg !4425, !llvm.loop !4426

36:                                               ; preds = %32, %1
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 960, !dbg !4429
  store i32 0, ptr addrspace(271) %37, align 8, !dbg !4430
  ret void, !dbg !4431
}

; Function Attrs: noimplicitfloat
declare !dbg !4432 dso_local void @EftPart10_UnlinkPtcl(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4437 dso_local void @EftPart10_UnlinkGroup(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftPart10_NewGroup(ptr noundef %0) local_unnamed_addr #0 !dbg !3640 {
    #dbg_value(ptr %0, !3639, !DIExpression(), !4441)
  %2 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !4442
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 53408, !dbg !4443
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !4443
  %5 = icmp sgt i32 %4, 149, !dbg !4444
  br i1 %5, label %6, label %10, !dbg !4445

6:                                                ; preds = %1
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !4446
  %7 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !4447
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 53408
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4448
  br label %10, !dbg !4449

10:                                               ; preds = %6, %1
  %11 = phi i32 [ %9, %6 ], [ %4, %1 ], !dbg !4448
  %12 = phi ptr addrspace(271) [ %7, %6 ], [ %2, %1 ], !dbg !4447
  %13 = trunc i32 %11 to i8, !dbg !4450
    #dbg_value(i8 %13, !3646, !DIExpression(), !4441)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4
  br label %15, !dbg !4451

15:                                               ; preds = %35, %10
  %16 = phi i8 [ %13, %10 ], [ %21, %35 ], !dbg !4441
    #dbg_value(i8 %16, !3646, !DIExpression(), !4441)
  %17 = zext i8 %16 to i32, !dbg !4452
  %18 = getelementptr inbounds nuw %struct.EftPart10Grp, ptr addrspace(271) %14, i32 %17, !dbg !4452
    #dbg_value(ptr addrspace(271) %18, !3645, !DIExpression(), !4441)
  %19 = add i8 %16, 1, !dbg !4453
    #dbg_value(i8 %19, !3646, !DIExpression(), !4441)
  %20 = icmp ugt i8 %19, -107, !dbg !4454
  %21 = select i1 %20, i8 0, i8 %19, !dbg !4455
    #dbg_value(i8 %21, !3646, !DIExpression(), !4441)
  %22 = load i32, ptr addrspace(271) %18, align 4, !dbg !4456
  %23 = icmp eq i32 %22, 0, !dbg !4457
  br i1 %23, label %24, label %35, !dbg !4458

24:                                               ; preds = %15
  store i32 1, ptr addrspace(271) %18, align 4, !dbg !4459
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !4460
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !4461
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !4462
  store ptr addrspace(271) null, ptr addrspace(271) %26, align 4, !dbg !4463
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !4464
  store ptr addrspace(271) null, ptr addrspace(271) %27, align 4, !dbg !4465
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !4466
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !4467
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 964, !dbg !4468
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 968, !dbg !4469
  %31 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4470
  tail call void @EftPart10_LinkGroup(ptr noundef nonnull %29, ptr noundef nonnull %30, ptr noundef %31) #10, !dbg !4471
  %32 = zext i8 %21 to i32, !dbg !4472
  %33 = load ptr addrspace(271), ptr @gEftPart10Mgr, align 4, !dbg !4473
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 53408, !dbg !4474
  store i32 %32, ptr addrspace(271) %34, align 4, !dbg !4475
  br label %38, !dbg !4476

35:                                               ; preds = %15
  %36 = zext i8 %21 to i32, !dbg !4477
  %37 = icmp eq i32 %11, %36, !dbg !4478
  br i1 %37, label %38, label %15, !dbg !4479, !llvm.loop !4480

38:                                               ; preds = %35, %24
  %39 = phi ptr [ %31, %24 ], [ null, %35 ], !dbg !4441
  ret ptr %39, !dbg !4482
}

; Function Attrs: noimplicitfloat
declare !dbg !4483 dso_local void @EftPart10_Emit(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4486 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4487 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4490 dso_local void @EftPart10_BuildCorners(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4493 dso_local void @EftPart10_LinkGroup(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nounwind }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!106, !107, !108, !109, !110, !111, !112}
!llvm.ident = !{!113}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_w.c", directory: "/src")
!2 = !{!3, !55, !17, !56, !65, !9, !66, !81, !83, !37}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWStripPkt", file: !5, line: 69, baseType: !6)
!5 = !DIFile(filename: "src/battle/eft_w.c", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWStripPkt", file: !5, line: 55, size: 1152, elements: !7)
!7 = !{!8, !12, !14, !15, !16, !19, !20, !21, !22}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !6, file: !5, line: 56, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !6, file: !5, line: 57, baseType: !13, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !6, file: !5, line: 58, baseType: !9, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !6, file: !5, line: 59, baseType: !9, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !6, file: !5, line: 60, baseType: !17, size: 64, offset: 128)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !18)
!18 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !6, file: !5, line: 61, baseType: !17, size: 64, offset: 192)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !6, file: !5, line: 62, baseType: !17, size: 64, offset: 256)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !6, file: !5, line: 63, baseType: !17, size: 64, offset: 320)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !6, file: !5, line: 68, baseType: !23, size: 768, offset: 384)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 768, elements: !53)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !6, file: !5, line: 64, size: 192, elements: !25)
!25 = !{!26, !39, !45}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !24, file: !5, line: 65, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWRgbaq", file: !5, line: 48, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWRgbaq", file: !5, line: 45, size: 64, elements: !29)
!29 = !{!30, !33, !34, !35, !36}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !28, file: !5, line: 46, baseType: !31, size: 8)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !32)
!32 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !28, file: !5, line: 46, baseType: !31, size: 8, offset: 8)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !28, file: !5, line: 46, baseType: !31, size: 8, offset: 16)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !28, file: !5, line: 46, baseType: !31, size: 8, offset: 24)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !28, file: !5, line: 47, baseType: !37, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !38)
!38 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "st", scope: !24, file: !5, line: 66, baseType: !40, size: 64, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWSt", file: !5, line: 52, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWSt", file: !5, line: 50, size: 64, elements: !42)
!42 = !{!43, !44}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !41, file: !5, line: 51, baseType: !37, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !41, file: !5, line: 51, baseType: !37, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !24, file: !5, line: 67, baseType: !46, size: 64, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWXyzf", file: !5, line: 43, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWXyzf", file: !5, line: 38, size: 64, elements: !48)
!48 = !{!49, !50, !51, !52}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !47, file: !5, line: 39, baseType: !17, size: 16, flags: DIFlagBitField, extraData: i64 0)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !47, file: !5, line: 40, baseType: !17, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !47, file: !5, line: 41, baseType: !17, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !47, file: !5, line: 42, baseType: !17, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!53 = !{!54}
!54 = !DISubrange(count: 4)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !58, line: 13, baseType: !59)
!58 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !58, line: 8, size: 128, elements: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !59, file: !58, line: 9, baseType: !38, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !59, file: !58, line: 10, baseType: !38, size: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !59, file: !58, line: 11, baseType: !38, size: 32, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !59, file: !58, line: 12, baseType: !38, size: 32, offset: 96)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !68, line: 24, baseType: !69)
!68 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/src")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !68, line: 19, size: 128, elements: !70)
!70 = !{!71, !74, !75, !77}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !69, file: !68, line: 20, baseType: !72, size: 16)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !73)
!73 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !69, file: !68, line: 21, baseType: !72, size: 16, offset: 16)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !69, file: !68, line: 22, baseType: !76, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !69, file: !68, line: 23, baseType: !78, size: 64, offset: 64)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 2)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !82)
!82 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWQuadPkt", file: !5, line: 91, baseType: !85)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWQuadPkt", file: !5, line: 72, size: 1024, elements: !86)
!86 = !{!87, !88, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !85, file: !5, line: 73, baseType: !9, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !85, file: !5, line: 74, baseType: !89, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !85, file: !5, line: 75, baseType: !9, size: 32, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !85, file: !5, line: 76, baseType: !9, size: 32, offset: 96)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !85, file: !5, line: 77, baseType: !17, size: 64, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !85, file: !5, line: 78, baseType: !17, size: 64, offset: 192)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !85, file: !5, line: 79, baseType: !17, size: 64, offset: 256)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !85, file: !5, line: 80, baseType: !17, size: 64, offset: 320)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !85, file: !5, line: 81, baseType: !27, size: 64, offset: 384)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !85, file: !5, line: 82, baseType: !40, size: 64, offset: 448)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !85, file: !5, line: 83, baseType: !46, size: 64, offset: 512)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !85, file: !5, line: 84, baseType: !40, size: 64, offset: 576)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !85, file: !5, line: 85, baseType: !46, size: 64, offset: 640)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !85, file: !5, line: 86, baseType: !40, size: 64, offset: 704)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !85, file: !5, line: 87, baseType: !46, size: 64, offset: 768)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !85, file: !5, line: 88, baseType: !40, size: 64, offset: 832)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !85, file: !5, line: 89, baseType: !46, size: 64, offset: 896)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !85, file: !5, line: 90, baseType: !17, size: 64, offset: 960)
!106 = !{i32 7, !"Dwarf Version", i32 4}
!107 = !{i32 2, !"Debug Info Version", i32 3}
!108 = !{i32 1, !"wchar_size", i32 2}
!109 = !{i32 8, !"PIC Level", i32 2}
!110 = !{i32 7, !"uwtable", i32 2}
!111 = !{i32 1, !"MaxTLSAlign", i32 65536}
!112 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!113 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!114 = distinct !DISubprogram(name: "EftLink_DrawQuad", scope: !5, file: !5, line: 119, type: !115, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !137, keyInstructions: true)
!115 = !DISubroutineType(types: !116)
!116 = !{null, !117, !118, !118, !118, !81, !81, !81, !131}
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWVec", file: !119, line: 38, baseType: !120)
!119 = !DIFile(filename: "include/battle/eft_w.h", directory: "/src")
!120 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftWVec", file: !119, line: 33, size: 128, align: 128, elements: !121)
!121 = !{!122, !129}
!122 = !DIDerivedType(tag: DW_TAG_member, scope: !120, file: !119, line: 34, baseType: !123, size: 128)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !120, file: !119, line: 34, size: 128, elements: !124)
!124 = !{!125, !126, !127, !128}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !123, file: !119, line: 35, baseType: !37, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !123, file: !119, line: 35, baseType: !37, size: 32, offset: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !123, file: !119, line: 35, baseType: !37, size: 32, offset: 64)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !123, file: !119, line: 35, baseType: !37, size: 32, offset: 96)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !120, file: !119, line: 37, baseType: !130, size: 128)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !53)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWTexEntry", file: !119, line: 56, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWTexEntry", file: !119, line: 53, size: 128, elements: !134)
!134 = !{!135, !136}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !133, file: !119, line: 54, baseType: !17, size: 64)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !133, file: !119, line: 55, baseType: !17, size: 64, offset: 64)
!137 = !{!138, !139, !140, !141, !142, !143, !144, !145, !146, !148, !149, !158, !159, !160, !167, !168, !169, !170}
!138 = !DILocalVariable(name: "corner", arg: 1, scope: !114, file: !5, line: 119, type: !117)
!139 = !DILocalVariable(name: "uv0", arg: 2, scope: !114, file: !5, line: 119, type: !118)
!140 = !DILocalVariable(name: "uv1", arg: 3, scope: !114, file: !5, line: 119, type: !118)
!141 = !DILocalVariable(name: "color", arg: 4, scope: !114, file: !5, line: 119, type: !118)
!142 = !DILocalVariable(name: "layer", arg: 5, scope: !114, file: !5, line: 119, type: !81)
!143 = !DILocalVariable(name: "texIdx", arg: 6, scope: !114, file: !5, line: 119, type: !81)
!144 = !DILocalVariable(name: "noDepth", arg: 7, scope: !114, file: !5, line: 119, type: !81)
!145 = !DILocalVariable(name: "tex", arg: 8, scope: !114, file: !5, line: 120, type: !131)
!146 = !DILocalVariable(name: "uv", scope: !114, file: !5, line: 121, type: !147)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 512, elements: !53)
!148 = !DILocalVariable(name: "stq", scope: !114, file: !5, line: 122, type: !147)
!149 = !DILocalVariable(name: "scr", scope: !114, file: !5, line: 123, type: !150)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 512, align: 128, elements: !53)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWIVec", file: !119, line: 42, baseType: !152)
!152 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWIVec", file: !119, line: 40, size: 128, align: 128, elements: !153)
!153 = !{!154, !155, !156, !157}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !152, file: !119, line: 41, baseType: !81, size: 32)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !152, file: !119, line: 41, baseType: !81, size: 32, offset: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !152, file: !119, line: 41, baseType: !81, size: 32, offset: 64)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !152, file: !119, line: 41, baseType: !81, size: 32, offset: 96)
!158 = !DILocalVariable(name: "col", scope: !114, file: !5, line: 124, type: !151)
!159 = !DILocalVariable(name: "p", scope: !114, file: !5, line: 125, type: !3)
!160 = !DILocalVariable(name: "e", scope: !114, file: !5, line: 126, type: !161)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !68, line: 30, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !68, line: 27, size: 64, elements: !164)
!164 = !{!165, !166}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !163, file: !68, line: 28, baseType: !66, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !163, file: !68, line: 29, baseType: !66, size: 32, offset: 32)
!167 = !DILocalVariable(name: "abe", scope: !114, file: !5, line: 127, type: !81)
!168 = !DILocalVariable(name: "ctx", scope: !114, file: !5, line: 128, type: !81)
!169 = !DILocalVariable(name: "z", scope: !114, file: !5, line: 129, type: !81)
!170 = !DILocalVariable(name: "l", scope: !114, file: !5, line: 130, type: !81)
!171 = distinct !DIAssignID()
!172 = !DILocation(line: 0, scope: !114)
!173 = distinct !DIAssignID()
!174 = distinct !DIAssignID()
!175 = distinct !DIAssignID()
!176 = !DILocation(line: 121, column: 5, scope: !114)
!177 = !DILocation(line: 122, column: 5, scope: !114)
!178 = !DILocation(line: 123, column: 5, scope: !114)
!179 = !DILocation(line: 124, column: 5, scope: !114)
!180 = !DILocation(line: 132, column: 26, scope: !114)
!181 = !DILocation(line: 132, column: 33, scope: !114)
!182 = !DILocation(line: 132, column: 5, scope: !114)
!183 = !DILocation(line: 133, column: 15, scope: !114)
!184 = !DILocation(line: 133, column: 26, scope: !114)
!185 = !DILocation(line: 133, column: 33, scope: !114)
!186 = !DILocation(line: 133, column: 5, scope: !114)
!187 = !DILocation(line: 134, column: 15, scope: !114)
!188 = !DILocation(line: 134, column: 26, scope: !114)
!189 = !DILocation(line: 134, column: 33, scope: !114)
!190 = !DILocation(line: 134, column: 5, scope: !114)
!191 = !DILocation(line: 135, column: 15, scope: !114)
!192 = !DILocation(line: 135, column: 26, scope: !114)
!193 = !DILocation(line: 135, column: 33, scope: !114)
!194 = !DILocation(line: 135, column: 5, scope: !114)
!195 = !DILocation(line: 136, column: 10, scope: !196)
!196 = distinct !DILexicalBlock(scope: !114, file: !5, line: 136, column: 9)
!197 = !DILocation(line: 136, column: 10, scope: !196, atomGroup: 2, atomRank: 2)
!198 = !DILocation(line: 136, column: 9, scope: !196, atomGroup: 2, atomRank: 1)
!199 = !DILocation(line: 139, column: 41, scope: !114, atomGroup: 4, atomRank: 2)
!200 = !DILocation(line: 140, column: 40, scope: !114, atomGroup: 5, atomRank: 2)
!201 = !DILocation(line: 140, column: 12, scope: !114, atomGroup: 5, atomRank: 1)
!202 = !DILocation(line: 141, column: 11, scope: !203, atomGroup: 6, atomRank: 2)
!203 = distinct !DILexicalBlock(scope: !114, file: !5, line: 141, column: 9)
!204 = !DILocation(line: 141, column: 11, scope: !203, atomGroup: 6, atomRank: 1)
!205 = !DILocation(line: 144, column: 17, scope: !114, atomGroup: 8, atomRank: 3)
!206 = !DILocation(line: 145, column: 49, scope: !114, atomGroup: 9, atomRank: 2)
!207 = !DILocation(line: 145, column: 8, scope: !114)
!208 = !DILocation(line: 145, column: 13, scope: !114, atomGroup: 9, atomRank: 1)
!209 = !DILocation(line: 146, column: 15, scope: !114, atomGroup: 10, atomRank: 1)
!210 = !DILocation(line: 147, column: 8, scope: !114)
!211 = !DILocation(line: 147, column: 13, scope: !114, atomGroup: 11, atomRank: 1)
!212 = !DILocation(line: 148, column: 8, scope: !114)
!213 = !DILocation(line: 148, column: 13, scope: !114, atomGroup: 12, atomRank: 1)
!214 = !DILocation(line: 149, column: 8, scope: !114)
!215 = !DILocation(line: 149, column: 15, scope: !114, atomGroup: 13, atomRank: 1)
!216 = !DILocation(line: 150, column: 32, scope: !114, atomGroup: 14, atomRank: 2)
!217 = !DILocation(line: 150, column: 8, scope: !114)
!218 = !DILocation(line: 150, column: 13, scope: !114, atomGroup: 14, atomRank: 1)
!219 = !DILocation(line: 151, column: 8, scope: !114)
!220 = !DILocation(line: 151, column: 13, scope: !114, atomGroup: 15, atomRank: 1)
!221 = !DILocation(line: 152, column: 17, scope: !114)
!222 = !DILocation(line: 152, column: 21, scope: !114)
!223 = !DILocation(line: 152, column: 28, scope: !114)
!224 = !DILocation(line: 152, column: 19, scope: !114)
!225 = !DILocation(line: 152, column: 32, scope: !114)
!226 = !DILocation(line: 152, column: 39, scope: !114)
!227 = !DILocation(line: 152, column: 30, scope: !114)
!228 = !DILocation(line: 152, column: 43, scope: !114)
!229 = !DILocation(line: 152, column: 50, scope: !114)
!230 = !DILocation(line: 152, column: 41, scope: !114)
!231 = !DILocation(line: 152, column: 53, scope: !114, atomGroup: 16, atomRank: 2)
!232 = !DILocation(line: 153, column: 9, scope: !233, atomGroup: 17, atomRank: 2)
!233 = distinct !DILexicalBlock(scope: !114, file: !5, line: 153, column: 9)
!234 = !DILocation(line: 153, column: 9, scope: !233, atomGroup: 17, atomRank: 1)
!235 = !DILocation(line: 154, column: 18, scope: !236, atomGroup: 18, atomRank: 1)
!236 = distinct !DILexicalBlock(scope: !233, file: !5, line: 153, column: 18)
!237 = distinct !DIAssignID()
!238 = !DILocation(line: 155, column: 18, scope: !236, atomGroup: 19, atomRank: 1)
!239 = distinct !DIAssignID()
!240 = !DILocation(line: 156, column: 18, scope: !236, atomGroup: 20, atomRank: 1)
!241 = distinct !DIAssignID()
!242 = !DILocation(line: 157, column: 18, scope: !236, atomGroup: 21, atomRank: 1)
!243 = distinct !DIAssignID()
!244 = !DILocation(line: 158, column: 5, scope: !236)
!245 = !DILocation(line: 159, column: 5, scope: !114)
!246 = !DILocation(line: 160, column: 27, scope: !114, atomGroup: 22, atomRank: 3)
!247 = !DILocation(line: 160, column: 23, scope: !114, atomGroup: 22, atomRank: 2)
!248 = !DILocation(line: 160, column: 8, scope: !114)
!249 = !DILocation(line: 160, column: 21, scope: !114, atomGroup: 22, atomRank: 1)
!250 = !DILocation(line: 161, column: 27, scope: !114)
!251 = !DILocation(line: 161, column: 27, scope: !114, atomGroup: 23, atomRank: 3)
!252 = !DILocation(line: 161, column: 23, scope: !114, atomGroup: 23, atomRank: 2)
!253 = !DILocation(line: 161, column: 19, scope: !114)
!254 = !DILocation(line: 161, column: 21, scope: !114, atomGroup: 23, atomRank: 1)
!255 = !DILocation(line: 162, column: 27, scope: !114)
!256 = !DILocation(line: 162, column: 27, scope: !114, atomGroup: 24, atomRank: 3)
!257 = !DILocation(line: 162, column: 23, scope: !114, atomGroup: 24, atomRank: 2)
!258 = !DILocation(line: 162, column: 19, scope: !114)
!259 = !DILocation(line: 162, column: 21, scope: !114, atomGroup: 24, atomRank: 1)
!260 = !DILocation(line: 163, column: 27, scope: !114)
!261 = !DILocation(line: 163, column: 27, scope: !114, atomGroup: 25, atomRank: 3)
!262 = !DILocation(line: 163, column: 23, scope: !114, atomGroup: 25, atomRank: 2)
!263 = !DILocation(line: 163, column: 19, scope: !114)
!264 = !DILocation(line: 163, column: 21, scope: !114, atomGroup: 25, atomRank: 1)
!265 = !DILocation(line: 164, column: 30, scope: !114)
!266 = !DILocation(line: 164, column: 30, scope: !114, atomGroup: 26, atomRank: 2)
!267 = !DILocation(line: 164, column: 19, scope: !114)
!268 = !DILocation(line: 164, column: 21, scope: !114, atomGroup: 26, atomRank: 1)
!269 = !DILocation(line: 165, column: 5, scope: !114)
!270 = !DILocation(line: 165, column: 21, scope: !114, atomGroup: 27, atomRank: 1)
!271 = !DILocation(line: 166, column: 19, scope: !114)
!272 = !DILocation(line: 166, column: 21, scope: !114, atomGroup: 28, atomRank: 1)
!273 = !DILocation(line: 167, column: 19, scope: !114)
!274 = !DILocation(line: 167, column: 21, scope: !114, atomGroup: 29, atomRank: 1)
!275 = !DILocation(line: 168, column: 19, scope: !114)
!276 = !DILocation(line: 168, column: 21, scope: !114, atomGroup: 30, atomRank: 1)
!277 = !DILocation(line: 169, column: 23, scope: !114)
!278 = !DILocation(line: 169, column: 30, scope: !114)
!279 = !DILocation(line: 169, column: 30, scope: !114, atomGroup: 31, atomRank: 2)
!280 = !DILocation(line: 169, column: 19, scope: !114)
!281 = !DILocation(line: 169, column: 21, scope: !114, atomGroup: 31, atomRank: 1)
!282 = !DILocation(line: 170, column: 5, scope: !114)
!283 = !DILocation(line: 170, column: 21, scope: !114, atomGroup: 32, atomRank: 1)
!284 = !DILocation(line: 171, column: 19, scope: !114)
!285 = !DILocation(line: 171, column: 21, scope: !114, atomGroup: 33, atomRank: 1)
!286 = !DILocation(line: 172, column: 19, scope: !114)
!287 = !DILocation(line: 172, column: 21, scope: !114, atomGroup: 34, atomRank: 1)
!288 = !DILocation(line: 173, column: 19, scope: !114)
!289 = !DILocation(line: 173, column: 21, scope: !114, atomGroup: 35, atomRank: 1)
!290 = !DILocation(line: 174, column: 23, scope: !114)
!291 = !DILocation(line: 174, column: 30, scope: !114)
!292 = !DILocation(line: 174, column: 30, scope: !114, atomGroup: 36, atomRank: 2)
!293 = !DILocation(line: 174, column: 19, scope: !114)
!294 = !DILocation(line: 174, column: 21, scope: !114, atomGroup: 36, atomRank: 1)
!295 = !DILocation(line: 175, column: 5, scope: !114)
!296 = !DILocation(line: 175, column: 21, scope: !114, atomGroup: 37, atomRank: 1)
!297 = !DILocation(line: 176, column: 19, scope: !114)
!298 = !DILocation(line: 176, column: 21, scope: !114, atomGroup: 38, atomRank: 1)
!299 = !DILocation(line: 177, column: 19, scope: !114)
!300 = !DILocation(line: 177, column: 21, scope: !114, atomGroup: 39, atomRank: 1)
!301 = !DILocation(line: 178, column: 19, scope: !114)
!302 = !DILocation(line: 178, column: 21, scope: !114, atomGroup: 40, atomRank: 1)
!303 = !DILocation(line: 179, column: 23, scope: !114)
!304 = !DILocation(line: 179, column: 30, scope: !114)
!305 = !DILocation(line: 179, column: 30, scope: !114, atomGroup: 41, atomRank: 2)
!306 = !DILocation(line: 179, column: 19, scope: !114)
!307 = !DILocation(line: 179, column: 21, scope: !114, atomGroup: 41, atomRank: 1)
!308 = !DILocation(line: 180, column: 27, scope: !114, atomGroup: 42, atomRank: 2)
!309 = !DILocation(line: 180, column: 13, scope: !114)
!310 = !DILocation(line: 180, column: 18, scope: !114, atomGroup: 42, atomRank: 1)
!311 = !DILocation(line: 181, column: 27, scope: !114)
!312 = !DILocation(line: 181, column: 27, scope: !114, atomGroup: 43, atomRank: 2)
!313 = !DILocation(line: 181, column: 16, scope: !114)
!314 = !DILocation(line: 181, column: 18, scope: !114, atomGroup: 43, atomRank: 1)
!315 = !DILocation(line: 182, column: 27, scope: !114, atomGroup: 44, atomRank: 2)
!316 = !DILocation(line: 182, column: 13, scope: !114)
!317 = !DILocation(line: 182, column: 18, scope: !114, atomGroup: 44, atomRank: 1)
!318 = !DILocation(line: 183, column: 27, scope: !114)
!319 = !DILocation(line: 183, column: 27, scope: !114, atomGroup: 45, atomRank: 2)
!320 = !DILocation(line: 183, column: 16, scope: !114)
!321 = !DILocation(line: 183, column: 18, scope: !114, atomGroup: 45, atomRank: 1)
!322 = !DILocation(line: 184, column: 27, scope: !114, atomGroup: 46, atomRank: 2)
!323 = !DILocation(line: 184, column: 13, scope: !114)
!324 = !DILocation(line: 184, column: 18, scope: !114, atomGroup: 46, atomRank: 1)
!325 = !DILocation(line: 185, column: 27, scope: !114)
!326 = !DILocation(line: 185, column: 27, scope: !114, atomGroup: 47, atomRank: 2)
!327 = !DILocation(line: 185, column: 16, scope: !114)
!328 = !DILocation(line: 185, column: 18, scope: !114, atomGroup: 47, atomRank: 1)
!329 = !DILocation(line: 186, column: 27, scope: !114, atomGroup: 48, atomRank: 2)
!330 = !DILocation(line: 186, column: 13, scope: !114)
!331 = !DILocation(line: 186, column: 18, scope: !114, atomGroup: 48, atomRank: 1)
!332 = !DILocation(line: 187, column: 27, scope: !114)
!333 = !DILocation(line: 187, column: 27, scope: !114, atomGroup: 49, atomRank: 2)
!334 = !DILocation(line: 187, column: 16, scope: !114)
!335 = !DILocation(line: 187, column: 18, scope: !114, atomGroup: 49, atomRank: 1)
!336 = !DILocation(line: 188, column: 28, scope: !114)
!337 = !DILocation(line: 188, column: 13, scope: !114)
!338 = !DILocation(line: 188, column: 19, scope: !114)
!339 = !DILocation(line: 188, column: 19, scope: !114, atomGroup: 50, atomRank: 2)
!340 = !DILocation(line: 188, column: 19, scope: !114, atomGroup: 50, atomRank: 1)
!341 = !DILocation(line: 189, column: 28, scope: !114)
!342 = !DILocation(line: 189, column: 19, scope: !114)
!343 = !DILocation(line: 189, column: 19, scope: !114, atomGroup: 51, atomRank: 2)
!344 = !DILocation(line: 189, column: 19, scope: !114, atomGroup: 51, atomRank: 1)
!345 = !DILocation(line: 190, column: 28, scope: !114)
!346 = !DILocation(line: 190, column: 19, scope: !114)
!347 = !DILocation(line: 190, column: 19, scope: !114, atomGroup: 52, atomRank: 2)
!348 = !DILocation(line: 191, column: 19, scope: !114, atomGroup: 53, atomRank: 2)
!349 = !DILocation(line: 191, column: 19, scope: !114, atomGroup: 53, atomRank: 1)
!350 = !DILocation(line: 192, column: 28, scope: !114)
!351 = !DILocation(line: 192, column: 13, scope: !114)
!352 = !DILocation(line: 192, column: 19, scope: !114)
!353 = !DILocation(line: 192, column: 19, scope: !114, atomGroup: 54, atomRank: 2)
!354 = !DILocation(line: 192, column: 19, scope: !114, atomGroup: 54, atomRank: 1)
!355 = !DILocation(line: 193, column: 28, scope: !114)
!356 = !DILocation(line: 193, column: 19, scope: !114)
!357 = !DILocation(line: 193, column: 19, scope: !114, atomGroup: 55, atomRank: 2)
!358 = !DILocation(line: 193, column: 19, scope: !114, atomGroup: 55, atomRank: 1)
!359 = !DILocation(line: 194, column: 28, scope: !114)
!360 = !DILocation(line: 194, column: 19, scope: !114)
!361 = !DILocation(line: 194, column: 19, scope: !114, atomGroup: 56, atomRank: 2)
!362 = !DILocation(line: 195, column: 19, scope: !114, atomGroup: 57, atomRank: 2)
!363 = !DILocation(line: 195, column: 19, scope: !114, atomGroup: 57, atomRank: 1)
!364 = !DILocation(line: 196, column: 28, scope: !114)
!365 = !DILocation(line: 196, column: 13, scope: !114)
!366 = !DILocation(line: 196, column: 19, scope: !114)
!367 = !DILocation(line: 196, column: 19, scope: !114, atomGroup: 58, atomRank: 2)
!368 = !DILocation(line: 196, column: 19, scope: !114, atomGroup: 58, atomRank: 1)
!369 = !DILocation(line: 197, column: 28, scope: !114)
!370 = !DILocation(line: 197, column: 19, scope: !114)
!371 = !DILocation(line: 197, column: 19, scope: !114, atomGroup: 59, atomRank: 2)
!372 = !DILocation(line: 197, column: 19, scope: !114, atomGroup: 59, atomRank: 1)
!373 = !DILocation(line: 198, column: 28, scope: !114)
!374 = !DILocation(line: 198, column: 19, scope: !114)
!375 = !DILocation(line: 198, column: 19, scope: !114, atomGroup: 60, atomRank: 2)
!376 = !DILocation(line: 199, column: 19, scope: !114, atomGroup: 61, atomRank: 2)
!377 = !DILocation(line: 199, column: 19, scope: !114, atomGroup: 61, atomRank: 1)
!378 = !DILocation(line: 200, column: 28, scope: !114)
!379 = !DILocation(line: 200, column: 13, scope: !114)
!380 = !DILocation(line: 200, column: 19, scope: !114)
!381 = !DILocation(line: 200, column: 19, scope: !114, atomGroup: 62, atomRank: 2)
!382 = !DILocation(line: 200, column: 19, scope: !114, atomGroup: 62, atomRank: 1)
!383 = !DILocation(line: 201, column: 28, scope: !114)
!384 = !DILocation(line: 201, column: 19, scope: !114)
!385 = !DILocation(line: 201, column: 19, scope: !114, atomGroup: 63, atomRank: 2)
!386 = !DILocation(line: 201, column: 19, scope: !114, atomGroup: 63, atomRank: 1)
!387 = !DILocation(line: 202, column: 28, scope: !114)
!388 = !DILocation(line: 202, column: 19, scope: !114)
!389 = !DILocation(line: 202, column: 19, scope: !114, atomGroup: 64, atomRank: 2)
!390 = !DILocation(line: 203, column: 19, scope: !114, atomGroup: 65, atomRank: 2)
!391 = !DILocation(line: 203, column: 19, scope: !114, atomGroup: 65, atomRank: 1)
!392 = !DILocation(line: 204, column: 41, scope: !114)
!393 = !DILocation(line: 204, column: 64, scope: !114)
!394 = !DILocation(line: 204, column: 52, scope: !114)
!395 = !DILocation(line: 204, column: 17, scope: !114)
!396 = !DILocation(line: 204, column: 16, scope: !114, atomGroup: 66, atomRank: 2)
!397 = !DILocation(line: 204, column: 8, scope: !114)
!398 = !DILocation(line: 204, column: 13, scope: !114, atomGroup: 66, atomRank: 1)
!399 = !DILocation(line: 206, column: 11, scope: !400, atomGroup: 68, atomRank: 1)
!400 = distinct !DILexicalBlock(scope: !114, file: !5, line: 206, column: 9)
!401 = !DILocation(line: 209, column: 11, scope: !402, atomGroup: 70, atomRank: 2)
!402 = distinct !DILexicalBlock(scope: !114, file: !5, line: 209, column: 9)
!403 = !DILocation(line: 209, column: 11, scope: !402, atomGroup: 70, atomRank: 1)
!404 = !DILocation(line: 210, column: 14, scope: !405)
!405 = distinct !DILexicalBlock(scope: !402, file: !5, line: 209, column: 16)
!406 = !DILocation(line: 211, column: 5, scope: !405)
!407 = !DILocation(line: 211, column: 18, scope: !408, atomGroup: 72, atomRank: 2)
!408 = distinct !DILexicalBlock(scope: !402, file: !5, line: 211, column: 16)
!409 = !DILocation(line: 0, scope: !408)
!410 = !DILocation(line: 211, column: 18, scope: !408, atomGroup: 72, atomRank: 1)
!411 = !DILocation(line: 212, column: 14, scope: !412)
!412 = distinct !DILexicalBlock(scope: !408, file: !5, line: 211, column: 29)
!413 = !DILocation(line: 213, column: 5, scope: !412)
!414 = !DILocation(line: 214, column: 14, scope: !415)
!415 = distinct !DILexicalBlock(scope: !408, file: !5, line: 213, column: 12)
!416 = !DILocation(line: 0, scope: !402)
!417 = !DILocation(line: 216, column: 8, scope: !114)
!418 = !DILocation(line: 216, column: 14, scope: !114)
!419 = !DILocation(line: 216, column: 19, scope: !114, atomGroup: 75, atomRank: 1)
!420 = !DILocation(line: 217, column: 13, scope: !114, atomGroup: 76, atomRank: 1)
!421 = !DILocation(line: 218, column: 1, scope: !114)
!422 = !DILocation(line: 218, column: 1, scope: !114, atomGroup: 77, atomRank: 1)
!423 = !DISubprogram(name: "Vec4_Set", scope: !5, file: !5, line: 98, type: !424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubroutineType(types: !425)
!425 = !{null, !117, !37, !37, !37, !37}
!426 = !DISubprogram(name: "Vu0Cur_ProjectPointsStq", scope: !5, file: !5, line: 101, type: !427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubroutineType(types: !428)
!428 = !{!81, !429, !117, !117, !117, !81}
!429 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 64)
!430 = !DISubprogram(name: "Vec4_ToInt", scope: !5, file: !5, line: 102, type: !431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!431 = !DISubroutineType(types: !432)
!432 = !{null, !429, !117}
!433 = distinct !DISubprogram(name: "EftLink_DrawQuadClipped", scope: !5, file: !5, line: 222, type: !115, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !434, keyInstructions: true)
!434 = !{!435, !436, !437, !438, !439, !440, !441, !442, !443, !444, !445}
!435 = !DILocalVariable(name: "corner", arg: 1, scope: !433, file: !5, line: 222, type: !117)
!436 = !DILocalVariable(name: "uv0", arg: 2, scope: !433, file: !5, line: 222, type: !118)
!437 = !DILocalVariable(name: "uv1", arg: 3, scope: !433, file: !5, line: 222, type: !118)
!438 = !DILocalVariable(name: "color", arg: 4, scope: !433, file: !5, line: 222, type: !118)
!439 = !DILocalVariable(name: "layer", arg: 5, scope: !433, file: !5, line: 222, type: !81)
!440 = !DILocalVariable(name: "texIdx", arg: 6, scope: !433, file: !5, line: 222, type: !81)
!441 = !DILocalVariable(name: "noDepth", arg: 7, scope: !433, file: !5, line: 223, type: !81)
!442 = !DILocalVariable(name: "tex", arg: 8, scope: !433, file: !5, line: 223, type: !131)
!443 = !DILocalVariable(name: "c", scope: !433, file: !5, line: 224, type: !147)
!444 = !DILocalVariable(name: "uv", scope: !433, file: !5, line: 225, type: !147)
!445 = !DILocalVariable(name: "v", scope: !433, file: !5, line: 226, type: !446)
!446 = !DICompositeType(tag: DW_TAG_array_type, baseType: !447, size: 3456, elements: !453)
!447 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWVert", file: !5, line: 35, baseType: !448)
!448 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWVert", file: !5, line: 31, size: 384, elements: !449)
!449 = !{!450, !451, !452}
!450 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !448, file: !5, line: 32, baseType: !57, size: 128)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !448, file: !5, line: 33, baseType: !57, size: 128, offset: 128)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !448, file: !5, line: 34, baseType: !57, size: 128, offset: 256)
!453 = !{!454}
!454 = !DISubrange(count: 9)
!455 = distinct !DIAssignID()
!456 = !DILocation(line: 0, scope: !433)
!457 = distinct !DIAssignID()
!458 = distinct !DIAssignID()
!459 = !DILocation(line: 224, column: 5, scope: !433)
!460 = !DILocation(line: 225, column: 5, scope: !433)
!461 = !DILocation(line: 226, column: 5, scope: !433)
!462 = !DILocation(line: 228, column: 26, scope: !433)
!463 = !DILocation(line: 228, column: 33, scope: !433)
!464 = !DILocation(line: 228, column: 5, scope: !433)
!465 = !DILocation(line: 229, column: 15, scope: !433)
!466 = !DILocation(line: 229, column: 26, scope: !433)
!467 = !DILocation(line: 229, column: 33, scope: !433)
!468 = !DILocation(line: 229, column: 5, scope: !433)
!469 = !DILocation(line: 230, column: 15, scope: !433)
!470 = !DILocation(line: 230, column: 26, scope: !433)
!471 = !DILocation(line: 230, column: 33, scope: !433)
!472 = !DILocation(line: 230, column: 5, scope: !433)
!473 = !DILocation(line: 231, column: 15, scope: !433)
!474 = !DILocation(line: 231, column: 26, scope: !433)
!475 = !DILocation(line: 231, column: 33, scope: !433)
!476 = !DILocation(line: 231, column: 5, scope: !433)
!477 = !DILocation(line: 232, column: 5, scope: !433)
!478 = !DILocation(line: 233, column: 16, scope: !433)
!479 = !DILocation(line: 233, column: 23, scope: !433)
!480 = !DILocation(line: 233, column: 5, scope: !433)
!481 = !DILocation(line: 234, column: 16, scope: !433)
!482 = !DILocation(line: 234, column: 23, scope: !433)
!483 = !DILocation(line: 234, column: 5, scope: !433)
!484 = !DILocation(line: 235, column: 16, scope: !433)
!485 = !DILocation(line: 235, column: 23, scope: !433)
!486 = !DILocation(line: 235, column: 5, scope: !433)
!487 = !DILocation(line: 236, column: 5, scope: !433)
!488 = !DILocation(line: 237, column: 18, scope: !433)
!489 = !DILocation(line: 237, column: 5, scope: !433)
!490 = !DILocation(line: 238, column: 18, scope: !433)
!491 = !DILocation(line: 238, column: 5, scope: !433)
!492 = !DILocation(line: 239, column: 82, scope: !433)
!493 = !DILocation(line: 239, column: 105, scope: !433)
!494 = !DILocation(line: 239, column: 93, scope: !433)
!495 = !DILocation(line: 239, column: 58, scope: !433)
!496 = !DILocation(line: 239, column: 57, scope: !433)
!497 = !DILocation(line: 239, column: 5, scope: !433)
!498 = !DILocation(line: 240, column: 5, scope: !433)
!499 = !DILocation(line: 241, column: 5, scope: !433)
!500 = !DILocation(line: 242, column: 5, scope: !433)
!501 = !DILocation(line: 243, column: 57, scope: !433)
!502 = !DILocation(line: 243, column: 5, scope: !433)
!503 = !DILocation(line: 244, column: 1, scope: !433)
!504 = !DILocation(line: 244, column: 1, scope: !433, atomGroup: 1, atomRank: 1)
!505 = !DISubprogram(name: "Vec4_Copy", scope: !5, file: !5, line: 27, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !117, !117}
!508 = !DISubprogram(name: "ClipVtx_Set", scope: !5, file: !5, line: 103, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = !DISubroutineType(types: !510)
!510 = !{null, !511, !117, !117, !117}
!511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !447, size: 64)
!512 = !DISubprogram(name: "EftGfx_DrawPolyScaledZ", scope: !5, file: !5, line: 110, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !511, !81, !81, !81, !81, !81, !17, !37}
!515 = distinct !DISubprogram(name: "EftLink_SetKey", scope: !5, file: !5, line: 247, type: !516, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !754, keyInstructions: true)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !518, !81}
!518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !519, size: 64)
!519 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWLink", file: !119, line: 239, baseType: !520)
!520 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWLink", file: !119, line: 171, size: 7488, elements: !521)
!521 = !{!522, !526, !527, !528, !529, !617, !618, !619, !620, !621, !622, !623, !624, !625, !627, !628, !629, !630, !631, !632, !633, !634, !635, !636, !637, !638, !639, !640, !641, !642, !643, !644, !645, !646, !647, !648, !649, !650, !651, !652, !653, !654, !655, !656, !657, !658, !659, !660, !661, !662, !663, !664, !665, !666, !667, !668, !669, !670, !671, !672, !673, !674, !675, !676, !677, !678, !679, !680, !681, !682, !683, !684, !685, !689, !690, !691, !692, !693, !694, !695, !698, !699, !700, !704, !705, !706, !707, !708, !709, !753}
!522 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !520, file: !119, line: 172, baseType: !523, size: 64)
!523 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 64, elements: !524)
!524 = !{!525}
!525 = !DISubrange(count: 8)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !520, file: !119, line: 173, baseType: !132, size: 128, offset: 64)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !520, file: !119, line: 174, baseType: !132, size: 128, offset: 192)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !520, file: !119, line: 175, baseType: !523, size: 64, offset: 320)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !520, file: !119, line: 176, baseType: !530, size: 640, offset: 384)
!530 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWLinkArg", file: !119, line: 169, baseType: !531)
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWLinkArg", file: !119, line: 156, size: 640, elements: !532)
!532 = !{!533, !580, !596, !607, !608, !609, !610, !611, !612, !613, !614, !615}
!533 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !531, file: !119, line: 157, baseType: !534, size: 32)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !535, size: 32)
!535 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWLinkDef", file: !119, line: 98, baseType: !536)
!536 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWLinkDef", file: !119, line: 65, size: 3360, elements: !537)
!537 = !{!538, !542, !543, !544, !545, !546, !547, !548, !549, !550, !551, !552, !553, !554, !555, !556, !557, !560, !561, !562, !563, !564, !565, !568, !569, !570, !571, !572, !573, !577, !578, !579}
!538 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !536, file: !119, line: 66, baseType: !539, size: 96)
!539 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !540)
!540 = !{!541}
!541 = !DISubrange(count: 3)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "rotXRange", scope: !536, file: !119, line: 67, baseType: !539, size: 96, offset: 96)
!543 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !536, file: !119, line: 68, baseType: !539, size: 96, offset: 192)
!544 = !DIDerivedType(tag: DW_TAG_member, name: "rotZRange", scope: !536, file: !119, line: 69, baseType: !539, size: 96, offset: 288)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "dirAng", scope: !536, file: !119, line: 70, baseType: !539, size: 96, offset: 384)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "dirAngRange", scope: !536, file: !119, line: 71, baseType: !539, size: 96, offset: 480)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !536, file: !119, line: 72, baseType: !539, size: 96, offset: 576)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !536, file: !119, line: 73, baseType: !539, size: 96, offset: 672)
!549 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !536, file: !119, line: 74, baseType: !539, size: 96, offset: 768)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !536, file: !119, line: 75, baseType: !539, size: 96, offset: 864)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !536, file: !119, line: 76, baseType: !539, size: 96, offset: 960)
!552 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !536, file: !119, line: 77, baseType: !539, size: 96, offset: 1056)
!553 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !536, file: !119, line: 78, baseType: !539, size: 96, offset: 1152)
!554 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !536, file: !119, line: 79, baseType: !539, size: 96, offset: 1248)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "distRange", scope: !536, file: !119, line: 80, baseType: !539, size: 96, offset: 1344)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "distBase", scope: !536, file: !119, line: 81, baseType: !539, size: 96, offset: 1440)
!557 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !536, file: !119, line: 82, baseType: !558, size: 288, offset: 1536)
!558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 288, elements: !559)
!559 = !{!541, !541}
!560 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRange", scope: !536, file: !119, line: 83, baseType: !558, size: 288, offset: 1824)
!561 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !536, file: !119, line: 84, baseType: !539, size: 96, offset: 2112)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !536, file: !119, line: 85, baseType: !539, size: 96, offset: 2208)
!563 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !536, file: !119, line: 86, baseType: !539, size: 96, offset: 2304)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "waitRange", scope: !536, file: !119, line: 87, baseType: !539, size: 96, offset: 2400)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !536, file: !119, line: 88, baseType: !566, size: 192, offset: 2496)
!566 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 192, elements: !567)
!567 = !{!541, !80}
!568 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !536, file: !119, line: 89, baseType: !539, size: 96, offset: 2688)
!569 = !DIDerivedType(tag: DW_TAG_member, name: "unk15C", scope: !536, file: !119, line: 90, baseType: !523, size: 64, offset: 2784)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !536, file: !119, line: 91, baseType: !37, size: 32, offset: 2848)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !536, file: !119, line: 92, baseType: !37, size: 32, offset: 2880)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "sizeSplit", scope: !536, file: !119, line: 93, baseType: !37, size: 32, offset: 2912)
!573 = !DIDerivedType(tag: DW_TAG_member, name: "unk170", scope: !536, file: !119, line: 94, baseType: !574, size: 368, offset: 2944)
!574 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 368, elements: !575)
!575 = !{!576}
!576 = !DISubrange(count: 46)
!577 = !DIDerivedType(tag: DW_TAG_member, name: "texStep", scope: !536, file: !119, line: 95, baseType: !31, size: 8, offset: 3312)
!578 = !DIDerivedType(tag: DW_TAG_member, name: "unk19F", scope: !536, file: !119, line: 96, baseType: !31, size: 8, offset: 3320)
!579 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !536, file: !119, line: 97, baseType: !81, size: 32, offset: 3328)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !531, file: !119, line: 158, baseType: !581, size: 32, offset: 32)
!581 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !582, size: 32)
!582 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWLinkKey", file: !119, line: 112, baseType: !583)
!583 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWLinkKey", file: !119, line: 101, size: 2400, elements: !584)
!584 = !{!585, !587, !588, !589, !590, !591, !592, !593, !594, !595}
!585 = !DIDerivedType(tag: DW_TAG_member, name: "col0", scope: !583, file: !119, line: 102, baseType: !586, size: 384)
!586 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 384, elements: !540)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "col0Range", scope: !583, file: !119, line: 103, baseType: !586, size: 384, offset: 384)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "col1", scope: !583, file: !119, line: 104, baseType: !586, size: 384, offset: 768)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "col1Range", scope: !583, file: !119, line: 105, baseType: !586, size: 384, offset: 1152)
!590 = !DIDerivedType(tag: DW_TAG_member, name: "mulR", scope: !583, file: !119, line: 106, baseType: !566, size: 192, offset: 1536)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "mulG", scope: !583, file: !119, line: 107, baseType: !566, size: 192, offset: 1728)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "mulB", scope: !583, file: !119, line: 108, baseType: !566, size: 192, offset: 1920)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !583, file: !119, line: 109, baseType: !539, size: 96, offset: 2112)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "fade0", scope: !583, file: !119, line: 110, baseType: !539, size: 96, offset: 2208)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "fade1", scope: !583, file: !119, line: 111, baseType: !539, size: 96, offset: 2304)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !531, file: !119, line: 159, baseType: !597, size: 32, offset: 64)
!597 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !598, size: 32)
!598 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWTexSet", file: !119, line: 62, baseType: !599)
!599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWTexSet", file: !119, line: 58, size: 2112, elements: !600)
!600 = !{!601, !605, !606}
!601 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !599, file: !119, line: 59, baseType: !602, size: 2048)
!602 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 2048, elements: !603)
!603 = !{!604}
!604 = !DISubrange(count: 16)
!605 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !599, file: !119, line: 60, baseType: !81, size: 32, offset: 2048)
!606 = !DIDerivedType(tag: DW_TAG_member, name: "built", scope: !599, file: !119, line: 61, baseType: !9, size: 32, offset: 2080)
!607 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !531, file: !119, line: 160, baseType: !81, size: 32, offset: 96)
!608 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !531, file: !119, line: 161, baseType: !57, size: 128, offset: 128)
!609 = !DIDerivedType(tag: DW_TAG_member, name: "pos2", scope: !531, file: !119, line: 162, baseType: !57, size: 128, offset: 256)
!610 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !531, file: !119, line: 163, baseType: !37, size: 32, offset: 384)
!611 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !531, file: !119, line: 164, baseType: !37, size: 32, offset: 416)
!612 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !531, file: !119, line: 165, baseType: !81, size: 32, offset: 448)
!613 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !531, file: !119, line: 166, baseType: !81, size: 32, offset: 480)
!614 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !531, file: !119, line: 167, baseType: !81, size: 32, offset: 512)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "pad44", scope: !531, file: !119, line: 168, baseType: !616, size: 96, offset: 544)
!616 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 96, elements: !540)
!617 = !DIDerivedType(tag: DW_TAG_member, name: "col0", scope: !520, file: !119, line: 177, baseType: !57, size: 128, offset: 1024)
!618 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !520, file: !119, line: 178, baseType: !57, size: 128, offset: 1152)
!619 = !DIDerivedType(tag: DW_TAG_member, name: "col0Range", scope: !520, file: !119, line: 179, baseType: !57, size: 128, offset: 1280)
!620 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !520, file: !119, line: 180, baseType: !57, size: 128, offset: 1408)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "col1", scope: !520, file: !119, line: 181, baseType: !57, size: 128, offset: 1536)
!622 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !520, file: !119, line: 182, baseType: !57, size: 128, offset: 1664)
!623 = !DIDerivedType(tag: DW_TAG_member, name: "col1Range", scope: !520, file: !119, line: 183, baseType: !57, size: 128, offset: 1792)
!624 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0", scope: !520, file: !119, line: 184, baseType: !57, size: 128, offset: 1920)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "mulR", scope: !520, file: !119, line: 185, baseType: !626, size: 64, offset: 2048)
!626 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !79)
!627 = !DIDerivedType(tag: DW_TAG_member, name: "unk108", scope: !520, file: !119, line: 186, baseType: !626, size: 64, offset: 2112)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "mulG", scope: !520, file: !119, line: 187, baseType: !626, size: 64, offset: 2176)
!629 = !DIDerivedType(tag: DW_TAG_member, name: "unk118", scope: !520, file: !119, line: 188, baseType: !626, size: 64, offset: 2240)
!630 = !DIDerivedType(tag: DW_TAG_member, name: "mulB", scope: !520, file: !119, line: 189, baseType: !626, size: 64, offset: 2304)
!631 = !DIDerivedType(tag: DW_TAG_member, name: "unk128", scope: !520, file: !119, line: 190, baseType: !626, size: 64, offset: 2368)
!632 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !520, file: !119, line: 191, baseType: !37, size: 32, offset: 2432)
!633 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !520, file: !119, line: 191, baseType: !37, size: 32, offset: 2464)
!634 = !DIDerivedType(tag: DW_TAG_member, name: "fade0", scope: !520, file: !119, line: 192, baseType: !37, size: 32, offset: 2496)
!635 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !520, file: !119, line: 192, baseType: !37, size: 32, offset: 2528)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "fade1", scope: !520, file: !119, line: 193, baseType: !37, size: 32, offset: 2560)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !520, file: !119, line: 193, baseType: !37, size: 32, offset: 2592)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !520, file: !119, line: 194, baseType: !37, size: 32, offset: 2624)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "unk14C", scope: !520, file: !119, line: 194, baseType: !37, size: 32, offset: 2656)
!640 = !DIDerivedType(tag: DW_TAG_member, name: "rotXRange", scope: !520, file: !119, line: 195, baseType: !37, size: 32, offset: 2688)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "unk154", scope: !520, file: !119, line: 195, baseType: !37, size: 32, offset: 2720)
!642 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !520, file: !119, line: 196, baseType: !37, size: 32, offset: 2752)
!643 = !DIDerivedType(tag: DW_TAG_member, name: "unk15C", scope: !520, file: !119, line: 196, baseType: !37, size: 32, offset: 2784)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "rotZRange", scope: !520, file: !119, line: 197, baseType: !37, size: 32, offset: 2816)
!645 = !DIDerivedType(tag: DW_TAG_member, name: "unk164", scope: !520, file: !119, line: 197, baseType: !37, size: 32, offset: 2848)
!646 = !DIDerivedType(tag: DW_TAG_member, name: "dirAng", scope: !520, file: !119, line: 198, baseType: !37, size: 32, offset: 2880)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "unk16C", scope: !520, file: !119, line: 198, baseType: !37, size: 32, offset: 2912)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "dirAngRange", scope: !520, file: !119, line: 199, baseType: !37, size: 32, offset: 2944)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "unk174", scope: !520, file: !119, line: 199, baseType: !37, size: 32, offset: 2976)
!650 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !520, file: !119, line: 200, baseType: !37, size: 32, offset: 3008)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "unk17C", scope: !520, file: !119, line: 200, baseType: !37, size: 32, offset: 3040)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "spinRange", scope: !520, file: !119, line: 201, baseType: !37, size: 32, offset: 3072)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "unk184", scope: !520, file: !119, line: 201, baseType: !37, size: 32, offset: 3104)
!654 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !520, file: !119, line: 202, baseType: !37, size: 32, offset: 3136)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "unk18C", scope: !520, file: !119, line: 202, baseType: !37, size: 32, offset: 3168)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !520, file: !119, line: 203, baseType: !37, size: 32, offset: 3200)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "unk194", scope: !520, file: !119, line: 203, baseType: !37, size: 32, offset: 3232)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !520, file: !119, line: 204, baseType: !37, size: 32, offset: 3264)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "unk19C", scope: !520, file: !119, line: 204, baseType: !37, size: 32, offset: 3296)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A0", scope: !520, file: !119, line: 205, baseType: !37, size: 32, offset: 3328)
!661 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A4", scope: !520, file: !119, line: 205, baseType: !37, size: 32, offset: 3360)
!662 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A8", scope: !520, file: !119, line: 206, baseType: !37, size: 32, offset: 3392)
!663 = !DIDerivedType(tag: DW_TAG_member, name: "unk1AC", scope: !520, file: !119, line: 206, baseType: !37, size: 32, offset: 3424)
!664 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !520, file: !119, line: 207, baseType: !37, size: 32, offset: 3456)
!665 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !520, file: !119, line: 207, baseType: !37, size: 32, offset: 3488)
!666 = !DIDerivedType(tag: DW_TAG_member, name: "distRange", scope: !520, file: !119, line: 208, baseType: !37, size: 32, offset: 3520)
!667 = !DIDerivedType(tag: DW_TAG_member, name: "unk1BC", scope: !520, file: !119, line: 208, baseType: !37, size: 32, offset: 3552)
!668 = !DIDerivedType(tag: DW_TAG_member, name: "distBase", scope: !520, file: !119, line: 209, baseType: !37, size: 32, offset: 3584)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C4", scope: !520, file: !119, line: 209, baseType: !37, size: 32, offset: 3616)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !520, file: !119, line: 210, baseType: !539, size: 96, offset: 3648)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D4", scope: !520, file: !119, line: 211, baseType: !539, size: 96, offset: 3744)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRange", scope: !520, file: !119, line: 212, baseType: !539, size: 96, offset: 3840)
!673 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EC", scope: !520, file: !119, line: 213, baseType: !539, size: 96, offset: 3936)
!674 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !520, file: !119, line: 214, baseType: !37, size: 32, offset: 4032)
!675 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !520, file: !119, line: 214, baseType: !37, size: 32, offset: 4064)
!676 = !DIDerivedType(tag: DW_TAG_member, name: "lifeRange", scope: !520, file: !119, line: 215, baseType: !37, size: 32, offset: 4096)
!677 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !520, file: !119, line: 215, baseType: !37, size: 32, offset: 4128)
!678 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !520, file: !119, line: 216, baseType: !37, size: 32, offset: 4160)
!679 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !520, file: !119, line: 216, baseType: !37, size: 32, offset: 4192)
!680 = !DIDerivedType(tag: DW_TAG_member, name: "waitRange", scope: !520, file: !119, line: 217, baseType: !37, size: 32, offset: 4224)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "unk214", scope: !520, file: !119, line: 217, baseType: !37, size: 32, offset: 4256)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !520, file: !119, line: 218, baseType: !626, size: 64, offset: 4288)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "unk220", scope: !520, file: !119, line: 219, baseType: !626, size: 64, offset: 4352)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !520, file: !119, line: 220, baseType: !37, size: 32, offset: 4416)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "unk22C", scope: !520, file: !119, line: 221, baseType: !686, size: 288, offset: 4448)
!686 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 288, elements: !687)
!687 = !{!688}
!688 = !DISubrange(count: 36)
!689 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !520, file: !119, line: 222, baseType: !37, size: 32, offset: 4736)
!690 = !DIDerivedType(tag: DW_TAG_member, name: "texFrames", scope: !520, file: !119, line: 223, baseType: !37, size: 32, offset: 4768)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !520, file: !119, line: 224, baseType: !37, size: 32, offset: 4800)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !520, file: !119, line: 225, baseType: !37, size: 32, offset: 4832)
!693 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !520, file: !119, line: 226, baseType: !37, size: 32, offset: 4864)
!694 = !DIDerivedType(tag: DW_TAG_member, name: "fadeMax", scope: !520, file: !119, line: 227, baseType: !37, size: 32, offset: 4896)
!695 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !520, file: !119, line: 228, baseType: !696, size: 2048, offset: 4928)
!696 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 2048, elements: !697)
!697 = !{!604, !54}
!698 = !DIDerivedType(tag: DW_TAG_member, name: "unk368", scope: !520, file: !119, line: 229, baseType: !523, size: 64, offset: 6976)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !520, file: !119, line: 230, baseType: !37, size: 32, offset: 7040)
!700 = !DIDerivedType(tag: DW_TAG_member, name: "unk374", scope: !520, file: !119, line: 231, baseType: !701, size: 160, offset: 7072)
!701 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 160, elements: !702)
!702 = !{!703}
!703 = !DISubrange(count: 20)
!704 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !520, file: !119, line: 232, baseType: !37, size: 32, offset: 7232)
!705 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !520, file: !119, line: 233, baseType: !37, size: 32, offset: 7264)
!706 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !520, file: !119, line: 234, baseType: !81, size: 32, offset: 7296)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !520, file: !119, line: 235, baseType: !31, size: 8, offset: 7328)
!708 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !520, file: !119, line: 236, baseType: !81, size: 32, offset: 7360)
!709 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !520, file: !119, line: 237, baseType: !710, size: 32, offset: 7392)
!710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !711, size: 32)
!711 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWLinkNode", file: !119, line: 154, baseType: !712)
!712 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWLinkNode", file: !119, line: 115, size: 2688, elements: !713)
!713 = !{!714, !715, !716, !717, !718, !719, !720, !721, !722, !723, !724, !725, !726, !727, !728, !729, !730, !731, !732, !733, !734, !735, !736, !737, !738, !739, !740, !741, !742, !743, !744, !745, !746, !747, !748, !749, !751, !752}
!714 = !DIDerivedType(tag: DW_TAG_member, name: "corner", scope: !712, file: !119, line: 116, baseType: !147, size: 512)
!715 = !DIDerivedType(tag: DW_TAG_member, name: "ofs", scope: !712, file: !119, line: 117, baseType: !57, size: 128, offset: 512)
!716 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !712, file: !119, line: 118, baseType: !57, size: 128, offset: 640)
!717 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !712, file: !119, line: 119, baseType: !57, size: 128, offset: 768)
!718 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !712, file: !119, line: 120, baseType: !57, size: 128, offset: 896)
!719 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !712, file: !119, line: 121, baseType: !57, size: 128, offset: 1024)
!720 = !DIDerivedType(tag: DW_TAG_member, name: "col0", scope: !712, file: !119, line: 122, baseType: !57, size: 128, offset: 1152)
!721 = !DIDerivedType(tag: DW_TAG_member, name: "colDelta", scope: !712, file: !119, line: 123, baseType: !57, size: 128, offset: 1280)
!722 = !DIDerivedType(tag: DW_TAG_member, name: "uv0", scope: !712, file: !119, line: 124, baseType: !57, size: 128, offset: 1408)
!723 = !DIDerivedType(tag: DW_TAG_member, name: "uv1", scope: !712, file: !119, line: 125, baseType: !57, size: 128, offset: 1536)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "rotX", scope: !712, file: !119, line: 126, baseType: !37, size: 32, offset: 1664)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "rotZ", scope: !712, file: !119, line: 127, baseType: !37, size: 32, offset: 1696)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !712, file: !119, line: 128, baseType: !37, size: 32, offset: 1728)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !712, file: !119, line: 129, baseType: !37, size: 32, offset: 1760)
!728 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !712, file: !119, line: 130, baseType: !37, size: 32, offset: 1792)
!729 = !DIDerivedType(tag: DW_TAG_member, name: "sizeVel0", scope: !712, file: !119, line: 131, baseType: !37, size: 32, offset: 1824)
!730 = !DIDerivedType(tag: DW_TAG_member, name: "sizeVel1", scope: !712, file: !119, line: 132, baseType: !37, size: 32, offset: 1856)
!731 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !712, file: !119, line: 133, baseType: !37, size: 32, offset: 1888)
!732 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !712, file: !119, line: 134, baseType: !37, size: 32, offset: 1920)
!733 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !712, file: !119, line: 135, baseType: !37, size: 32, offset: 1952)
!734 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !712, file: !119, line: 136, baseType: !37, size: 32, offset: 1984)
!735 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !712, file: !119, line: 137, baseType: !37, size: 32, offset: 2016)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "pulseT", scope: !712, file: !119, line: 138, baseType: !37, size: 32, offset: 2048)
!737 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !712, file: !119, line: 139, baseType: !37, size: 32, offset: 2080)
!738 = !DIDerivedType(tag: DW_TAG_member, name: "pulse0", scope: !712, file: !119, line: 140, baseType: !37, size: 32, offset: 2112)
!739 = !DIDerivedType(tag: DW_TAG_member, name: "pulseD", scope: !712, file: !119, line: 141, baseType: !37, size: 32, offset: 2144)
!740 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !712, file: !119, line: 142, baseType: !37, size: 32, offset: 2176)
!741 = !DIDerivedType(tag: DW_TAG_member, name: "mulT", scope: !712, file: !119, line: 143, baseType: !37, size: 32, offset: 2208)
!742 = !DIDerivedType(tag: DW_TAG_member, name: "mulD", scope: !712, file: !119, line: 144, baseType: !539, size: 96, offset: 2240)
!743 = !DIDerivedType(tag: DW_TAG_member, name: "mul0", scope: !712, file: !119, line: 145, baseType: !539, size: 96, offset: 2336)
!744 = !DIDerivedType(tag: DW_TAG_member, name: "fadeT", scope: !712, file: !119, line: 146, baseType: !37, size: 32, offset: 2432)
!745 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !712, file: !119, line: 147, baseType: !37, size: 32, offset: 2464)
!746 = !DIDerivedType(tag: DW_TAG_member, name: "texFrame", scope: !712, file: !119, line: 148, baseType: !37, size: 32, offset: 2496)
!747 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !712, file: !119, line: 149, baseType: !37, size: 32, offset: 2528)
!748 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !712, file: !119, line: 150, baseType: !81, size: 32, offset: 2560)
!749 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !712, file: !119, line: 151, baseType: !750, size: 32, offset: 2592)
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !712, size: 32)
!751 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !712, file: !119, line: 152, baseType: !750, size: 32, offset: 2624)
!752 = !DIDerivedType(tag: DW_TAG_member, name: "pad14C", scope: !712, file: !119, line: 153, baseType: !81, size: 32, offset: 2656)
!753 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !520, file: !119, line: 238, baseType: !710, size: 32, offset: 7424)
!754 = !{!755, !756, !757, !758}
!755 = !DILocalVariable(name: "w", arg: 1, scope: !515, file: !5, line: 247, type: !518)
!756 = !DILocalVariable(name: "i", arg: 2, scope: !515, file: !5, line: 247, type: !81)
!757 = !DILocalVariable(name: "def", scope: !515, file: !5, line: 248, type: !534)
!758 = !DILocalVariable(name: "key", scope: !515, file: !5, line: 249, type: !581)
!759 = !DILocation(line: 0, scope: !515)
!760 = !DILocation(line: 248, column: 43, scope: !515)
!761 = !DILocation(line: 248, column: 47, scope: !515, atomGroup: 1, atomRank: 2)
!762 = !DILocation(line: 251, column: 15, scope: !515)
!763 = !DILocation(line: 251, column: 15, scope: !515, atomGroup: 2, atomRank: 2)
!764 = !DILocation(line: 251, column: 8, scope: !515)
!765 = !DILocation(line: 251, column: 13, scope: !515, atomGroup: 2, atomRank: 1)
!766 = !DILocation(line: 252, column: 25, scope: !515)
!767 = !DILocation(line: 252, column: 20, scope: !515)
!768 = !DILocation(line: 252, column: 20, scope: !515, atomGroup: 3, atomRank: 2)
!769 = !DILocation(line: 252, column: 8, scope: !515)
!770 = !DILocation(line: 252, column: 18, scope: !515, atomGroup: 3, atomRank: 1)
!771 = !DILocation(line: 253, column: 20, scope: !515)
!772 = !DILocation(line: 253, column: 15, scope: !515)
!773 = !DILocation(line: 253, column: 15, scope: !515, atomGroup: 4, atomRank: 2)
!774 = !DILocation(line: 253, column: 8, scope: !515)
!775 = !DILocation(line: 253, column: 13, scope: !515, atomGroup: 4, atomRank: 1)
!776 = !DILocation(line: 254, column: 25, scope: !515)
!777 = !DILocation(line: 254, column: 20, scope: !515)
!778 = !DILocation(line: 254, column: 20, scope: !515, atomGroup: 5, atomRank: 2)
!779 = !DILocation(line: 254, column: 8, scope: !515)
!780 = !DILocation(line: 254, column: 18, scope: !515, atomGroup: 5, atomRank: 1)
!781 = !DILocation(line: 255, column: 18, scope: !515)
!782 = !DILocation(line: 255, column: 18, scope: !515, atomGroup: 6, atomRank: 2)
!783 = !DILocation(line: 256, column: 22, scope: !515)
!784 = !DILocation(line: 256, column: 17, scope: !515)
!785 = !DILocation(line: 256, column: 17, scope: !515, atomGroup: 7, atomRank: 2)
!786 = !DILocation(line: 256, column: 8, scope: !515)
!787 = !DILocation(line: 256, column: 15, scope: !515, atomGroup: 7, atomRank: 1)
!788 = !DILocation(line: 257, column: 27, scope: !515)
!789 = !DILocation(line: 257, column: 22, scope: !515)
!790 = !DILocation(line: 257, column: 22, scope: !515, atomGroup: 8, atomRank: 2)
!791 = !DILocation(line: 257, column: 8, scope: !515)
!792 = !DILocation(line: 257, column: 20, scope: !515, atomGroup: 8, atomRank: 1)
!793 = !DILocation(line: 258, column: 20, scope: !515)
!794 = !DILocation(line: 258, column: 15, scope: !515)
!795 = !DILocation(line: 258, column: 15, scope: !515, atomGroup: 9, atomRank: 2)
!796 = !DILocation(line: 258, column: 8, scope: !515)
!797 = !DILocation(line: 258, column: 13, scope: !515, atomGroup: 9, atomRank: 1)
!798 = !DILocation(line: 259, column: 25, scope: !515)
!799 = !DILocation(line: 259, column: 20, scope: !515)
!800 = !DILocation(line: 259, column: 20, scope: !515, atomGroup: 10, atomRank: 2)
!801 = !DILocation(line: 259, column: 8, scope: !515)
!802 = !DILocation(line: 259, column: 18, scope: !515, atomGroup: 10, atomRank: 1)
!803 = !DILocation(line: 260, column: 21, scope: !515)
!804 = !DILocation(line: 260, column: 16, scope: !515)
!805 = !DILocation(line: 260, column: 16, scope: !515, atomGroup: 11, atomRank: 2)
!806 = !DILocation(line: 260, column: 8, scope: !515)
!807 = !DILocation(line: 260, column: 14, scope: !515, atomGroup: 11, atomRank: 1)
!808 = !DILocation(line: 261, column: 20, scope: !515)
!809 = !DILocation(line: 261, column: 15, scope: !515)
!810 = !DILocation(line: 261, column: 15, scope: !515, atomGroup: 12, atomRank: 2)
!811 = !DILocation(line: 261, column: 8, scope: !515)
!812 = !DILocation(line: 261, column: 13, scope: !515, atomGroup: 12, atomRank: 1)
!813 = !DILocation(line: 262, column: 20, scope: !515)
!814 = !DILocation(line: 262, column: 15, scope: !515)
!815 = !DILocation(line: 262, column: 15, scope: !515, atomGroup: 13, atomRank: 2)
!816 = !DILocation(line: 262, column: 8, scope: !515)
!817 = !DILocation(line: 262, column: 13, scope: !515, atomGroup: 13, atomRank: 1)
!818 = !DILocation(line: 263, column: 22, scope: !515)
!819 = !DILocation(line: 263, column: 17, scope: !515)
!820 = !DILocation(line: 263, column: 17, scope: !515, atomGroup: 14, atomRank: 2)
!821 = !DILocation(line: 263, column: 8, scope: !515)
!822 = !DILocation(line: 263, column: 15, scope: !515, atomGroup: 14, atomRank: 1)
!823 = !DILocation(line: 264, column: 22, scope: !515)
!824 = !DILocation(line: 264, column: 17, scope: !515)
!825 = !DILocation(line: 264, column: 17, scope: !515, atomGroup: 15, atomRank: 2)
!826 = !DILocation(line: 264, column: 8, scope: !515)
!827 = !DILocation(line: 264, column: 15, scope: !515, atomGroup: 15, atomRank: 1)
!828 = !DILocation(line: 265, column: 20, scope: !515)
!829 = !DILocation(line: 265, column: 15, scope: !515)
!830 = !DILocation(line: 265, column: 15, scope: !515, atomGroup: 16, atomRank: 2)
!831 = !DILocation(line: 265, column: 8, scope: !515)
!832 = !DILocation(line: 265, column: 13, scope: !515, atomGroup: 16, atomRank: 1)
!833 = !DILocation(line: 266, column: 25, scope: !515)
!834 = !DILocation(line: 266, column: 20, scope: !515)
!835 = !DILocation(line: 266, column: 20, scope: !515, atomGroup: 17, atomRank: 2)
!836 = !DILocation(line: 266, column: 8, scope: !515)
!837 = !DILocation(line: 266, column: 18, scope: !515, atomGroup: 17, atomRank: 1)
!838 = !DILocation(line: 267, column: 24, scope: !515)
!839 = !DILocation(line: 267, column: 19, scope: !515)
!840 = !DILocation(line: 267, column: 19, scope: !515, atomGroup: 18, atomRank: 2)
!841 = !DILocation(line: 267, column: 8, scope: !515)
!842 = !DILocation(line: 267, column: 17, scope: !515, atomGroup: 18, atomRank: 1)
!843 = !DILocation(line: 268, column: 23, scope: !515)
!844 = !DILocation(line: 268, column: 18, scope: !515)
!845 = !DILocation(line: 268, column: 18, scope: !515, atomGroup: 19, atomRank: 2)
!846 = !DILocation(line: 268, column: 8, scope: !515)
!847 = !DILocation(line: 268, column: 16, scope: !515, atomGroup: 19, atomRank: 1)
!848 = !DILocation(line: 269, column: 18, scope: !515)
!849 = !DILocation(line: 269, column: 18, scope: !515, atomGroup: 20, atomRank: 2)
!850 = !DILocation(line: 269, column: 5, scope: !515)
!851 = !DILocation(line: 269, column: 16, scope: !515, atomGroup: 20, atomRank: 1)
!852 = !DILocation(line: 270, column: 18, scope: !515)
!853 = !DILocation(line: 270, column: 18, scope: !515, atomGroup: 21, atomRank: 2)
!854 = !DILocation(line: 270, column: 5, scope: !515)
!855 = !DILocation(line: 270, column: 16, scope: !515, atomGroup: 21, atomRank: 1)
!856 = !DILocation(line: 271, column: 28, scope: !515)
!857 = !DILocation(line: 271, column: 23, scope: !515)
!858 = !DILocation(line: 271, column: 23, scope: !515, atomGroup: 22, atomRank: 2)
!859 = !DILocation(line: 271, column: 8, scope: !515)
!860 = !DILocation(line: 271, column: 21, scope: !515, atomGroup: 22, atomRank: 1)
!861 = !DILocation(line: 272, column: 23, scope: !515)
!862 = !DILocation(line: 272, column: 23, scope: !515, atomGroup: 23, atomRank: 2)
!863 = !DILocation(line: 272, column: 5, scope: !515)
!864 = !DILocation(line: 272, column: 21, scope: !515, atomGroup: 23, atomRank: 1)
!865 = !DILocation(line: 273, column: 23, scope: !515)
!866 = !DILocation(line: 273, column: 23, scope: !515, atomGroup: 24, atomRank: 2)
!867 = !DILocation(line: 273, column: 5, scope: !515)
!868 = !DILocation(line: 273, column: 21, scope: !515, atomGroup: 24, atomRank: 1)
!869 = !DILocation(line: 274, column: 20, scope: !515)
!870 = !DILocation(line: 274, column: 15, scope: !515)
!871 = !DILocation(line: 274, column: 15, scope: !515, atomGroup: 25, atomRank: 2)
!872 = !DILocation(line: 274, column: 8, scope: !515)
!873 = !DILocation(line: 274, column: 13, scope: !515, atomGroup: 25, atomRank: 1)
!874 = !DILocation(line: 275, column: 25, scope: !515)
!875 = !DILocation(line: 275, column: 20, scope: !515)
!876 = !DILocation(line: 275, column: 20, scope: !515, atomGroup: 26, atomRank: 2)
!877 = !DILocation(line: 275, column: 8, scope: !515)
!878 = !DILocation(line: 275, column: 18, scope: !515, atomGroup: 26, atomRank: 1)
!879 = !DILocation(line: 276, column: 20, scope: !515)
!880 = !DILocation(line: 276, column: 15, scope: !515)
!881 = !DILocation(line: 276, column: 15, scope: !515, atomGroup: 27, atomRank: 2)
!882 = !DILocation(line: 276, column: 8, scope: !515)
!883 = !DILocation(line: 276, column: 13, scope: !515, atomGroup: 27, atomRank: 1)
!884 = !DILocation(line: 277, column: 25, scope: !515)
!885 = !DILocation(line: 277, column: 20, scope: !515)
!886 = !DILocation(line: 277, column: 20, scope: !515, atomGroup: 28, atomRank: 2)
!887 = !DILocation(line: 277, column: 8, scope: !515)
!888 = !DILocation(line: 277, column: 18, scope: !515, atomGroup: 28, atomRank: 1)
!889 = !DILocation(line: 278, column: 24, scope: !515)
!890 = !DILocation(line: 278, column: 19, scope: !515)
!891 = !DILocation(line: 278, column: 19, scope: !515, atomGroup: 29, atomRank: 2)
!892 = !DILocation(line: 278, column: 8, scope: !515)
!893 = !DILocation(line: 278, column: 17, scope: !515, atomGroup: 29, atomRank: 1)
!894 = !DILocation(line: 279, column: 19, scope: !515)
!895 = !DILocation(line: 279, column: 19, scope: !515, atomGroup: 30, atomRank: 2)
!896 = !DILocation(line: 279, column: 5, scope: !515)
!897 = !DILocation(line: 279, column: 17, scope: !515, atomGroup: 30, atomRank: 1)
!898 = !DILocation(line: 280, column: 25, scope: !515)
!899 = !DILocation(line: 280, column: 20, scope: !515)
!900 = !DILocation(line: 280, column: 20, scope: !515, atomGroup: 31, atomRank: 2)
!901 = !DILocation(line: 280, column: 8, scope: !515)
!902 = !DILocation(line: 280, column: 18, scope: !515, atomGroup: 31, atomRank: 1)
!903 = !DILocation(line: 281, column: 23, scope: !515)
!904 = !DILocation(line: 281, column: 18, scope: !515)
!905 = !DILocation(line: 281, column: 18, scope: !515, atomGroup: 32, atomRank: 2)
!906 = !DILocation(line: 281, column: 8, scope: !515)
!907 = !DILocation(line: 281, column: 16, scope: !515, atomGroup: 32, atomRank: 1)
!908 = !DILocation(line: 282, column: 18, scope: !515)
!909 = !DILocation(line: 282, column: 18, scope: !515, atomGroup: 33, atomRank: 2)
!910 = !DILocation(line: 282, column: 5, scope: !515)
!911 = !DILocation(line: 282, column: 16, scope: !515, atomGroup: 33, atomRank: 1)
!912 = !DILocation(line: 283, column: 23, scope: !515)
!913 = !DILocation(line: 283, column: 18, scope: !515)
!914 = !DILocation(line: 283, column: 18, scope: !515, atomGroup: 34, atomRank: 2)
!915 = !DILocation(line: 283, column: 8, scope: !515)
!916 = !DILocation(line: 283, column: 16, scope: !515, atomGroup: 34, atomRank: 1)
!917 = !DILocation(line: 284, column: 18, scope: !515)
!918 = !DILocation(line: 284, column: 18, scope: !515, atomGroup: 35, atomRank: 2)
!919 = !DILocation(line: 284, column: 5, scope: !515)
!920 = !DILocation(line: 284, column: 16, scope: !515, atomGroup: 35, atomRank: 1)
!921 = !DILocation(line: 285, column: 23, scope: !515)
!922 = !DILocation(line: 285, column: 18, scope: !515)
!923 = !DILocation(line: 285, column: 18, scope: !515, atomGroup: 36, atomRank: 2)
!924 = !DILocation(line: 285, column: 8, scope: !515)
!925 = !DILocation(line: 285, column: 16, scope: !515, atomGroup: 36, atomRank: 1)
!926 = !DILocation(line: 286, column: 18, scope: !515)
!927 = !DILocation(line: 286, column: 18, scope: !515, atomGroup: 37, atomRank: 2)
!928 = !DILocation(line: 286, column: 5, scope: !515)
!929 = !DILocation(line: 286, column: 16, scope: !515, atomGroup: 37, atomRank: 1)
!930 = !DILocation(line: 287, column: 23, scope: !515)
!931 = !DILocation(line: 287, column: 18, scope: !515)
!932 = !DILocation(line: 287, column: 18, scope: !515, atomGroup: 38, atomRank: 2)
!933 = !DILocation(line: 287, column: 8, scope: !515)
!934 = !DILocation(line: 287, column: 16, scope: !515, atomGroup: 38, atomRank: 1)
!935 = !DILocation(line: 288, column: 21, scope: !515)
!936 = !DILocation(line: 288, column: 16, scope: !515)
!937 = !DILocation(line: 288, column: 16, scope: !515, atomGroup: 39, atomRank: 2)
!938 = !DILocation(line: 288, column: 8, scope: !515)
!939 = !DILocation(line: 288, column: 14, scope: !515, atomGroup: 39, atomRank: 1)
!940 = !DILocation(line: 289, column: 21, scope: !515)
!941 = !DILocation(line: 289, column: 16, scope: !515)
!942 = !DILocation(line: 289, column: 16, scope: !515, atomGroup: 40, atomRank: 2)
!943 = !DILocation(line: 289, column: 8, scope: !515)
!944 = !DILocation(line: 289, column: 14, scope: !515, atomGroup: 40, atomRank: 1)
!945 = !DILocation(line: 290, column: 19, scope: !515)
!946 = !DILocation(line: 290, column: 26, scope: !515)
!947 = !DILocation(line: 290, column: 25, scope: !515)
!948 = !DILocation(line: 290, column: 5, scope: !515)
!949 = !DILocation(line: 291, column: 19, scope: !515)
!950 = !DILocation(line: 291, column: 31, scope: !515)
!951 = !DILocation(line: 291, column: 26, scope: !515)
!952 = !DILocation(line: 291, column: 25, scope: !515)
!953 = !DILocation(line: 291, column: 5, scope: !515)
!954 = !DILocation(line: 292, column: 19, scope: !515)
!955 = !DILocation(line: 292, column: 36, scope: !515)
!956 = !DILocation(line: 292, column: 31, scope: !515)
!957 = !DILocation(line: 292, column: 30, scope: !515)
!958 = !DILocation(line: 292, column: 5, scope: !515)
!959 = !DILocation(line: 293, column: 19, scope: !515)
!960 = !DILocation(line: 293, column: 36, scope: !515)
!961 = !DILocation(line: 293, column: 31, scope: !515)
!962 = !DILocation(line: 293, column: 30, scope: !515)
!963 = !DILocation(line: 293, column: 5, scope: !515)
!964 = !DILocation(line: 294, column: 1, scope: !515, atomGroup: 41, atomRank: 1)
!965 = distinct !DISubprogram(name: "EftLink_SelectTex", scope: !5, file: !5, line: 330, type: !966, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !968, keyInstructions: true)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !518, !131, !81, !81}
!968 = !{!969, !970, !971, !972}
!969 = !DILocalVariable(name: "w", arg: 1, scope: !965, file: !5, line: 330, type: !518)
!970 = !DILocalVariable(name: "tbl", arg: 2, scope: !965, file: !5, line: 330, type: !131)
!971 = !DILocalVariable(name: "a", arg: 3, scope: !965, file: !5, line: 330, type: !81)
!972 = !DILocalVariable(name: "b", arg: 4, scope: !965, file: !5, line: 330, type: !81)
!973 = !DILocation(line: 0, scope: !965)
!974 = !DILocation(line: 331, column: 11, scope: !975, atomGroup: 1, atomRank: 2)
!975 = distinct !DILexicalBlock(scope: !965, file: !5, line: 331, column: 9)
!976 = !DILocation(line: 331, column: 11, scope: !975, atomGroup: 1, atomRank: 1)
!977 = !DILocation(line: 0, scope: !975)
!978 = !DILocation(line: 336, column: 8, scope: !965)
!979 = !DILocation(line: 336, column: 14, scope: !965)
!980 = !DILocation(line: 336, column: 14, scope: !965, atomGroup: 4, atomRank: 1)
!981 = !DILocation(line: 337, column: 8, scope: !965)
!982 = !DILocation(line: 337, column: 15, scope: !965)
!983 = !DILocation(line: 337, column: 15, scope: !965, atomGroup: 5, atomRank: 1)
!984 = !DILocation(line: 338, column: 1, scope: !965, atomGroup: 6, atomRank: 1)
!985 = distinct !DISubprogram(name: "EftLink_BuildTex", scope: !5, file: !5, line: 341, type: !986, scopeLine: 341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !988, keyInstructions: true)
!986 = !DISubroutineType(types: !987)
!987 = !{null, !518}
!988 = !{!989, !990, !992}
!989 = !DILocalVariable(name: "w", arg: 1, scope: !985, file: !5, line: 341, type: !518)
!990 = !DILocalVariable(name: "arg", scope: !985, file: !5, line: 342, type: !991)
!991 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !530, size: 32)
!992 = !DILocalVariable(name: "t", scope: !993, file: !5, line: 346, type: !17)
!993 = distinct !DILexicalBlock(scope: !994, file: !5, line: 345, column: 52)
!994 = distinct !DILexicalBlock(scope: !995, file: !5, line: 345, column: 13)
!995 = distinct !DILexicalBlock(scope: !996, file: !5, line: 344, column: 24)
!996 = distinct !DILexicalBlock(scope: !985, file: !5, line: 344, column: 9)
!997 = !DILocation(line: 0, scope: !985)
!998 = !DILocation(line: 342, column: 44, scope: !985, atomGroup: 1, atomRank: 3)
!999 = !DILocation(line: 342, column: 40, scope: !985, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 344, column: 14, scope: !996)
!1001 = !DILocation(line: 344, column: 18, scope: !996, atomGroup: 2, atomRank: 2)
!1002 = !DILocation(line: 344, column: 18, scope: !996, atomGroup: 2, atomRank: 1)
!1003 = !DILocation(line: 345, column: 25, scope: !994)
!1004 = !DILocation(line: 345, column: 42, scope: !994)
!1005 = !DILocation(line: 345, column: 39, scope: !994)
!1006 = !DILocation(line: 345, column: 36, scope: !994)
!1007 = !DILocation(line: 345, column: 31, scope: !994)
!1008 = !DILocation(line: 345, column: 31, scope: !994, atomGroup: 3, atomRank: 2)
!1009 = !DILocation(line: 345, column: 13, scope: !994, atomGroup: 3, atomRank: 1)
!1010 = !DILocation(line: 346, column: 42, scope: !993)
!1011 = !DILocation(line: 346, column: 21, scope: !993, atomGroup: 4, atomRank: 2)
!1012 = !DILocation(line: 0, scope: !993)
!1013 = !DILocation(line: 348, column: 38, scope: !993)
!1014 = !DILocation(line: 348, column: 18, scope: !993)
!1015 = !DILocation(line: 348, column: 44, scope: !993)
!1016 = !DILocation(line: 348, column: 15, scope: !993, atomGroup: 5, atomRank: 2)
!1017 = !DILocation(line: 349, column: 18, scope: !993)
!1018 = !DILocation(line: 349, column: 28, scope: !993)
!1019 = !DILocation(line: 349, column: 13, scope: !993)
!1020 = !DILocation(line: 349, column: 41, scope: !993, atomGroup: 6, atomRank: 1)
!1021 = !DILocation(line: 350, column: 40, scope: !993)
!1022 = !DILocation(line: 350, column: 37, scope: !993)
!1023 = !DILocation(line: 350, column: 34, scope: !993)
!1024 = !DILocation(line: 350, column: 18, scope: !993)
!1025 = !DILocation(line: 350, column: 23, scope: !993)
!1026 = !DILocation(line: 350, column: 29, scope: !993)
!1027 = !DILocation(line: 350, column: 29, scope: !993, atomGroup: 7, atomRank: 2)
!1028 = !DILocation(line: 350, column: 29, scope: !993, atomGroup: 7, atomRank: 1)
!1029 = !DILocation(line: 351, column: 9, scope: !993)
!1030 = !DILocation(line: 353, column: 1, scope: !985, atomGroup: 8, atomRank: 1)
!1031 = !DISubprogram(name: "EftVram_AddImage", scope: !5, file: !5, line: 307, type: !1032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{!17, !131, !81, !81}
!1034 = !DISubprogram(name: "EftVram_AddClut", scope: !5, file: !5, line: 308, type: !1035, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1035 = !DISubroutineType(types: !1036)
!1036 = !{!17, !131}
!1037 = distinct !DISubprogram(name: "EftLink_NewNode", scope: !5, file: !5, line: 358, type: !1038, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1041, keyInstructions: true)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{!1040, !518, !118, !37}
!1040 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !711, size: 64)
!1041 = !{!1042, !1043, !1044, !1045, !1046}
!1042 = !DILocalVariable(name: "w", arg: 1, scope: !1037, file: !5, line: 358, type: !518)
!1043 = !DILocalVariable(name: "pos", arg: 2, scope: !1037, file: !5, line: 358, type: !118)
!1044 = !DILocalVariable(name: "t", arg: 3, scope: !1037, file: !5, line: 358, type: !37)
!1045 = !DILocalVariable(name: "p", scope: !1037, file: !5, line: 359, type: !710)
!1046 = !DILocalVariable(name: "i", scope: !1037, file: !5, line: 360, type: !31)
!1047 = !DILocation(line: 0, scope: !1037)
!1048 = !DILocation(line: 362, column: 9, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1037, file: !5, line: 362, column: 9)
!1050 = !DILocation(line: 362, column: 19, scope: !1049)
!1051 = !DILocation(line: 362, column: 24, scope: !1049, atomGroup: 1, atomRank: 2)
!1052 = !DILocation(line: 362, column: 24, scope: !1049, atomGroup: 1, atomRank: 1)
!1053 = !DILocation(line: 363, column: 24, scope: !1054, atomGroup: 2, atomRank: 1)
!1054 = distinct !DILexicalBlock(scope: !1049, file: !5, line: 362, column: 32)
!1055 = !DILocation(line: 365, column: 9, scope: !1037)
!1056 = !DILocation(line: 365, column: 19, scope: !1037, atomGroup: 3, atomRank: 3)
!1057 = !DILocation(line: 364, column: 5, scope: !1054)
!1058 = !DILocation(line: 365, column: 9, scope: !1037, atomGroup: 3, atomRank: 2)
!1059 = !DILocation(line: 366, column: 5, scope: !1037)
!1060 = !DILocation(line: 367, column: 14, scope: !1061, atomGroup: 4, atomRank: 2)
!1061 = distinct !DILexicalBlock(scope: !1037, file: !5, line: 366, column: 8)
!1062 = !DILocation(line: 368, column: 10, scope: !1061, atomGroup: 5, atomRank: 2)
!1063 = !DILocation(line: 369, column: 15, scope: !1064, atomGroup: 6, atomRank: 2)
!1064 = distinct !DILexicalBlock(scope: !1061, file: !5, line: 369, column: 13)
!1065 = !DILocation(line: 369, column: 15, scope: !1064, atomGroup: 6, atomRank: 1)
!1066 = !DILocation(line: 372, column: 16, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1061, file: !5, line: 372, column: 13)
!1068 = !DILocation(line: 372, column: 22, scope: !1067, atomGroup: 8, atomRank: 2)
!1069 = !DILocation(line: 372, column: 22, scope: !1067, atomGroup: 8, atomRank: 1)
!1070 = !DILocation(line: 373, column: 30, scope: !1071)
!1071 = distinct !DILexicalBlock(scope: !1067, file: !5, line: 372, column: 28)
!1072 = !DILocation(line: 373, column: 13, scope: !1071)
!1073 = !DILocation(line: 374, column: 27, scope: !1071)
!1074 = !DILocation(line: 374, column: 23, scope: !1071)
!1075 = !DILocation(line: 374, column: 13, scope: !1071)
!1076 = !DILocation(line: 375, column: 45, scope: !1071)
!1077 = !DILocation(line: 375, column: 51, scope: !1071)
!1078 = !DILocation(line: 375, column: 67, scope: !1071)
!1079 = !DILocation(line: 375, column: 24, scope: !1071, atomGroup: 9, atomRank: 2)
!1080 = !DILocation(line: 375, column: 16, scope: !1071)
!1081 = !DILocation(line: 375, column: 22, scope: !1071, atomGroup: 9, atomRank: 1)
!1082 = !DILocation(line: 376, column: 16, scope: !1071)
!1083 = !DILocation(line: 376, column: 21, scope: !1071, atomGroup: 10, atomRank: 1)
!1084 = !DILocation(line: 377, column: 16, scope: !1071)
!1085 = !DILocation(line: 377, column: 21, scope: !1071, atomGroup: 11, atomRank: 1)
!1086 = !DILocation(line: 378, column: 22, scope: !1071)
!1087 = !DILocation(line: 378, column: 22, scope: !1071, atomGroup: 12, atomRank: 2)
!1088 = !DILocation(line: 378, column: 22, scope: !1071, atomGroup: 12, atomRank: 1)
!1089 = !DILocation(line: 379, column: 34, scope: !1071)
!1090 = !DILocation(line: 379, column: 44, scope: !1071)
!1091 = !DILocalVariable(name: "head", arg: 1, scope: !1092, file: !5, line: 655, type: !1095)
!1092 = distinct !DISubprogram(name: "EftLink_LinkNode", scope: !5, file: !5, line: 655, type: !1093, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1096, keyInstructions: true)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{null, !1095, !1095, !1040}
!1095 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !710, size: 64)
!1096 = !{!1091, !1097, !1098}
!1097 = !DILocalVariable(name: "tail", arg: 2, scope: !1092, file: !5, line: 655, type: !1095)
!1098 = !DILocalVariable(name: "p", arg: 3, scope: !1092, file: !5, line: 655, type: !1040)
!1099 = !DILocation(line: 0, scope: !1092, inlinedAt: !1100)
!1100 = distinct !DILocation(line: 379, column: 13, scope: !1071)
!1101 = !DILocation(line: 656, column: 9, scope: !1102, inlinedAt: !1100)
!1102 = distinct !DILexicalBlock(scope: !1092, file: !5, line: 656, column: 9)
!1103 = !DILocation(line: 656, column: 15, scope: !1102, inlinedAt: !1100, atomGroup: 1, atomRank: 2)
!1104 = !DILocation(line: 656, column: 15, scope: !1102, inlinedAt: !1100, atomGroup: 1, atomRank: 1)
!1105 = !DILocation(line: 657, column: 15, scope: !1106, inlinedAt: !1100, atomGroup: 2, atomRank: 1)
!1106 = distinct !DILexicalBlock(scope: !1102, file: !5, line: 656, column: 21)
!1107 = !DILocation(line: 659, column: 5, scope: !1106, inlinedAt: !1100)
!1108 = !DILocation(line: 660, column: 19, scope: !1109, inlinedAt: !1100, atomGroup: 4, atomRank: 2)
!1109 = distinct !DILexicalBlock(scope: !1102, file: !5, line: 659, column: 12)
!1110 = !DILocation(line: 660, column: 12, scope: !1109, inlinedAt: !1100)
!1111 = !DILocation(line: 660, column: 17, scope: !1109, inlinedAt: !1100, atomGroup: 4, atomRank: 1)
!1112 = !DILocation(line: 661, column: 18, scope: !1109, inlinedAt: !1100)
!1113 = !DILocation(line: 661, column: 23, scope: !1109, inlinedAt: !1100, atomGroup: 5, atomRank: 1)
!1114 = !DILocation(line: 0, scope: !1102, inlinedAt: !1100)
!1115 = !DILocation(line: 380, column: 30, scope: !1071, atomGroup: 13, atomRank: 2)
!1116 = !DILocation(line: 380, column: 13, scope: !1071)
!1117 = !DILocation(line: 380, column: 23, scope: !1071)
!1118 = !DILocation(line: 380, column: 28, scope: !1071, atomGroup: 13, atomRank: 1)
!1119 = !DILocation(line: 381, column: 13, scope: !1071, atomGroup: 14, atomRank: 1)
!1120 = !DILocation(line: 383, column: 14, scope: !1037)
!1121 = !DILocation(line: 383, column: 16, scope: !1037, atomGroup: 15, atomRank: 1)
!1122 = !DILocation(line: 383, column: 5, scope: !1061, atomGroup: 16, atomRank: 1)
!1123 = distinct !{!1123, !1059, !1124}
!1124 = !DILocation(line: 383, column: 33, scope: !1037)
!1125 = !DILocation(line: 385, column: 1, scope: !1037, atomGroup: 18, atomRank: 1)
!1126 = distinct !DISubprogram(name: "EftLink_InitNode", scope: !5, file: !5, line: 392, type: !1127, scopeLine: 392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1129, keyInstructions: true)
!1127 = !DISubroutineType(types: !1128)
!1128 = !{null, !1040, !518}
!1129 = !{!1130, !1131, !1132, !1133, !1134, !1135, !1136, !1137}
!1130 = !DILocalVariable(name: "p", arg: 1, scope: !1126, file: !5, line: 392, type: !1040)
!1131 = !DILocalVariable(name: "w", arg: 2, scope: !1126, file: !5, line: 392, type: !518)
!1132 = !DILocalVariable(name: "def", scope: !1126, file: !5, line: 393, type: !534)
!1133 = !DILocalVariable(name: "flip", scope: !1126, file: !5, line: 394, type: !81)
!1134 = !DILocalVariable(name: "c1", scope: !1126, file: !5, line: 395, type: !57)
!1135 = !DILocalVariable(name: "sz", scope: !1126, file: !5, line: 396, type: !539)
!1136 = !DILocalVariable(name: "a", scope: !1126, file: !5, line: 397, type: !37)
!1137 = !DILocalVariable(name: "r", scope: !1126, file: !5, line: 398, type: !37)
!1138 = distinct !DIAssignID()
!1139 = !DILocation(line: 0, scope: !1126)
!1140 = !DILocation(line: 393, column: 43, scope: !1126)
!1141 = !DILocation(line: 393, column: 47, scope: !1126, atomGroup: 1, atomRank: 2)
!1142 = !DILocation(line: 395, column: 5, scope: !1126)
!1143 = !DILocation(line: 400, column: 18, scope: !1126)
!1144 = !DILocation(line: 400, column: 5, scope: !1126)
!1145 = !DILocation(line: 401, column: 18, scope: !1126)
!1146 = !DILocation(line: 401, column: 26, scope: !1126)
!1147 = !DILocation(line: 401, column: 35, scope: !1126)
!1148 = !DILocation(line: 401, column: 5, scope: !1126)
!1149 = !DILocation(line: 402, column: 28, scope: !1126)
!1150 = !DILocation(line: 402, column: 47, scope: !1126)
!1151 = !DILocation(line: 402, column: 42, scope: !1126)
!1152 = !DILocation(line: 402, column: 9, scope: !1126, atomGroup: 4, atomRank: 2)
!1153 = !DILocation(line: 403, column: 35, scope: !1126)
!1154 = !DILocation(line: 403, column: 15, scope: !1126, atomGroup: 5, atomRank: 2)
!1155 = !DILocation(line: 403, column: 8, scope: !1126)
!1156 = !DILocation(line: 403, column: 13, scope: !1126, atomGroup: 5, atomRank: 1)
!1157 = !DILocation(line: 404, column: 28, scope: !1126)
!1158 = !DILocation(line: 404, column: 47, scope: !1126)
!1159 = !DILocation(line: 404, column: 42, scope: !1126)
!1160 = !DILocation(line: 404, column: 9, scope: !1126, atomGroup: 6, atomRank: 2)
!1161 = !DILocation(line: 405, column: 35, scope: !1126)
!1162 = !DILocation(line: 405, column: 15, scope: !1126, atomGroup: 7, atomRank: 2)
!1163 = !DILocation(line: 405, column: 8, scope: !1126)
!1164 = !DILocation(line: 405, column: 13, scope: !1126, atomGroup: 7, atomRank: 1)
!1165 = !DILocation(line: 406, column: 8, scope: !1126)
!1166 = !DILocation(line: 406, column: 14, scope: !1126, atomGroup: 8, atomRank: 1)
!1167 = !DILocation(line: 407, column: 52, scope: !1126)
!1168 = !DILocation(line: 407, column: 71, scope: !1126)
!1169 = !DILocation(line: 407, column: 66, scope: !1126)
!1170 = !DILocation(line: 407, column: 33, scope: !1126)
!1171 = !DILocation(line: 407, column: 82, scope: !1126)
!1172 = !DILocation(line: 407, column: 15, scope: !1126, atomGroup: 9, atomRank: 2)
!1173 = !DILocation(line: 407, column: 8, scope: !1126)
!1174 = !DILocation(line: 407, column: 13, scope: !1126, atomGroup: 9, atomRank: 1)
!1175 = !DILocation(line: 408, column: 14, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 408, column: 9)
!1177 = !DILocation(line: 408, column: 20, scope: !1176)
!1178 = !DILocation(line: 408, column: 20, scope: !1176, atomGroup: 10, atomRank: 2)
!1179 = !DILocation(line: 408, column: 20, scope: !1176, atomGroup: 10, atomRank: 1)
!1180 = !DILocation(line: 409, column: 16, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1182, file: !5, line: 409, column: 13)
!1182 = distinct !DILexicalBlock(scope: !1176, file: !5, line: 408, column: 29)
!1183 = !DILocation(line: 409, column: 21, scope: !1181, atomGroup: 11, atomRank: 2)
!1184 = !DILocation(line: 409, column: 30, scope: !1181, atomGroup: 11, atomRank: 1)
!1185 = !DILocation(line: 409, column: 55, scope: !1181)
!1186 = !DILocation(line: 409, column: 50, scope: !1181)
!1187 = !DILocation(line: 409, column: 40, scope: !1181, atomGroup: 12, atomRank: 2)
!1188 = !DILocation(line: 409, column: 30, scope: !1181, atomGroup: 12, atomRank: 1)
!1189 = !DILocation(line: 411, column: 9, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1181, file: !5, line: 409, column: 66)
!1191 = !DILocation(line: 412, column: 20, scope: !1192, atomGroup: 14, atomRank: 2)
!1192 = distinct !DILexicalBlock(scope: !1182, file: !5, line: 412, column: 13)
!1193 = !DILocation(line: 412, column: 30, scope: !1192, atomGroup: 14, atomRank: 1)
!1194 = !DILocation(line: 412, column: 46, scope: !1192)
!1195 = !DILocation(line: 412, column: 41, scope: !1192)
!1196 = !DILocation(line: 412, column: 56, scope: !1192, atomGroup: 15, atomRank: 2)
!1197 = !DILocation(line: 412, column: 30, scope: !1192, atomGroup: 15, atomRank: 1)
!1198 = !DILocation(line: 414, column: 9, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1192, file: !5, line: 412, column: 66)
!1200 = !DILocation(line: 0, scope: !1182)
!1201 = !DILocation(line: 415, column: 15, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !1182, file: !5, line: 415, column: 13)
!1203 = !DILocation(line: 415, column: 39, scope: !1202)
!1204 = !DILocation(line: 415, column: 39, scope: !1202, atomGroup: 17, atomRank: 2)
!1205 = !DILocation(line: 415, column: 44, scope: !1202, atomGroup: 17, atomRank: 1)
!1206 = !DILocation(line: 416, column: 27, scope: !1207)
!1207 = distinct !DILexicalBlock(scope: !1202, file: !5, line: 415, column: 53)
!1208 = !DILocation(line: 416, column: 23, scope: !1207, atomGroup: 19, atomRank: 2)
!1209 = !DILocation(line: 416, column: 21, scope: !1207, atomGroup: 19, atomRank: 1)
!1210 = !DILocation(line: 417, column: 9, scope: !1207)
!1211 = !DILocation(line: 419, column: 46, scope: !1126)
!1212 = !DILocation(line: 419, column: 69, scope: !1126)
!1213 = !DILocation(line: 419, column: 64, scope: !1126)
!1214 = !DILocation(line: 419, column: 27, scope: !1126)
!1215 = !DILocation(line: 419, column: 82, scope: !1126)
!1216 = !DILocation(line: 419, column: 9, scope: !1126, atomGroup: 20, atomRank: 2)
!1217 = !DILocation(line: 420, column: 12, scope: !1126)
!1218 = !DILocation(line: 420, column: 42, scope: !1126)
!1219 = !DILocation(line: 420, column: 61, scope: !1126)
!1220 = !DILocation(line: 420, column: 56, scope: !1126)
!1221 = !DILocation(line: 420, column: 23, scope: !1126)
!1222 = !DILocation(line: 420, column: 21, scope: !1126, atomGroup: 21, atomRank: 2)
!1223 = !DILocation(line: 421, column: 16, scope: !1126)
!1224 = !DILocation(line: 421, column: 29, scope: !1126, atomGroup: 22, atomRank: 2)
!1225 = !DILocation(line: 421, column: 8, scope: !1126)
!1226 = !DILocation(line: 421, column: 14, scope: !1126, atomGroup: 22, atomRank: 1)
!1227 = !DILocation(line: 422, column: 16, scope: !1126)
!1228 = !DILocation(line: 422, column: 29, scope: !1126, atomGroup: 23, atomRank: 2)
!1229 = !DILocation(line: 422, column: 12, scope: !1126)
!1230 = !DILocation(line: 422, column: 14, scope: !1126, atomGroup: 23, atomRank: 1)
!1231 = !DILocation(line: 423, column: 12, scope: !1126)
!1232 = !DILocation(line: 423, column: 14, scope: !1126, atomGroup: 24, atomRank: 1)
!1233 = !DILocation(line: 424, column: 12, scope: !1126)
!1234 = !DILocation(line: 424, column: 14, scope: !1126, atomGroup: 25, atomRank: 1)
!1235 = !DILocation(line: 425, column: 15, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 425, column: 9)
!1237 = !DILocation(line: 425, column: 21, scope: !1236)
!1238 = !DILocation(line: 425, column: 21, scope: !1236, atomGroup: 26, atomRank: 2)
!1239 = !DILocation(line: 425, column: 26, scope: !1236, atomGroup: 26, atomRank: 1)
!1240 = !DILocation(line: 425, column: 32, scope: !1236)
!1241 = !DILocation(line: 425, column: 37, scope: !1236, atomGroup: 27, atomRank: 2)
!1242 = !DILocation(line: 425, column: 26, scope: !1236, atomGroup: 27, atomRank: 1)
!1243 = !DILocation(line: 426, column: 22, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1236, file: !5, line: 425, column: 49)
!1245 = !DILocation(line: 426, column: 9, scope: !1244)
!1246 = !DILocation(line: 427, column: 22, scope: !1244)
!1247 = !DILocation(line: 427, column: 9, scope: !1244)
!1248 = !DILocation(line: 428, column: 12, scope: !1244)
!1249 = !DILocation(line: 428, column: 18, scope: !1244)
!1250 = !DILocation(line: 428, column: 18, scope: !1244, atomGroup: 28, atomRank: 2)
!1251 = !DILocation(line: 428, column: 18, scope: !1244, atomGroup: 28, atomRank: 1)
!1252 = !DILocation(line: 429, column: 5, scope: !1244)
!1253 = !DILocation(line: 430, column: 22, scope: !1254)
!1254 = distinct !DILexicalBlock(scope: !1236, file: !5, line: 429, column: 12)
!1255 = !DILocation(line: 430, column: 9, scope: !1254)
!1256 = !DILocation(line: 431, column: 22, scope: !1254)
!1257 = !DILocation(line: 431, column: 9, scope: !1254)
!1258 = !DILocation(line: 433, column: 14, scope: !1259)
!1259 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 433, column: 9)
!1260 = !DILocation(line: 433, column: 20, scope: !1259)
!1261 = !DILocation(line: 433, column: 20, scope: !1259, atomGroup: 29, atomRank: 2)
!1262 = !DILocation(line: 433, column: 20, scope: !1259, atomGroup: 29, atomRank: 1)
!1263 = !DILocation(line: 434, column: 43, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1259, file: !5, line: 433, column: 28)
!1265 = !DILocation(line: 434, column: 53, scope: !1264)
!1266 = !DILocation(line: 434, column: 40, scope: !1264)
!1267 = !DILocation(line: 434, column: 23, scope: !1264, atomGroup: 30, atomRank: 3)
!1268 = !DILocation(line: 434, column: 23, scope: !1264, atomGroup: 30, atomRank: 2)
!1269 = !DILocation(line: 434, column: 12, scope: !1264)
!1270 = !DILocation(line: 434, column: 21, scope: !1264, atomGroup: 30, atomRank: 1)
!1271 = !DILocation(line: 435, column: 5, scope: !1264)
!1272 = !DILocation(line: 436, column: 34, scope: !1126)
!1273 = !DILocation(line: 436, column: 53, scope: !1126)
!1274 = !DILocation(line: 436, column: 48, scope: !1126)
!1275 = !DILocation(line: 436, column: 15, scope: !1126)
!1276 = !DILocation(line: 436, column: 64, scope: !1126, atomGroup: 31, atomRank: 2)
!1277 = !DILocation(line: 436, column: 8, scope: !1126)
!1278 = !DILocation(line: 436, column: 13, scope: !1126, atomGroup: 31, atomRank: 1)
!1279 = !DILocation(line: 437, column: 8, scope: !1126)
!1280 = !DILocation(line: 437, column: 12, scope: !1126, atomGroup: 32, atomRank: 1)
!1281 = !DILocation(line: 438, column: 35, scope: !1126)
!1282 = !DILocation(line: 438, column: 54, scope: !1126)
!1283 = !DILocation(line: 438, column: 49, scope: !1126)
!1284 = !DILocation(line: 438, column: 16, scope: !1126)
!1285 = !DILocation(line: 438, column: 65, scope: !1126, atomGroup: 33, atomRank: 2)
!1286 = !DILocation(line: 438, column: 8, scope: !1126)
!1287 = !DILocation(line: 438, column: 14, scope: !1126, atomGroup: 33, atomRank: 1)
!1288 = !DILocation(line: 439, column: 20, scope: !1126)
!1289 = !DILocation(line: 439, column: 32, scope: !1126)
!1290 = !DILocation(line: 439, column: 25, scope: !1126, atomGroup: 34, atomRank: 2)
!1291 = !DILocation(line: 439, column: 8, scope: !1126)
!1292 = !DILocation(line: 439, column: 15, scope: !1126, atomGroup: 34, atomRank: 1)
!1293 = !DILocation(line: 440, column: 50, scope: !1126)
!1294 = !DILocation(line: 440, column: 43, scope: !1126)
!1295 = !DILocation(line: 440, column: 26, scope: !1126, atomGroup: 35, atomRank: 2)
!1296 = !DILocation(line: 440, column: 8, scope: !1126)
!1297 = !DILocation(line: 440, column: 16, scope: !1126, atomGroup: 35, atomRank: 1)
!1298 = !DILocation(line: 441, column: 8, scope: !1126)
!1299 = !DILocation(line: 441, column: 14, scope: !1126, atomGroup: 36, atomRank: 1)
!1300 = !DILocation(line: 442, column: 16, scope: !1301)
!1301 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 442, column: 9)
!1302 = !DILocation(line: 442, column: 22, scope: !1301)
!1303 = !DILocation(line: 442, column: 22, scope: !1301, atomGroup: 37, atomRank: 2)
!1304 = !DILocation(line: 442, column: 9, scope: !1301, atomGroup: 37, atomRank: 1)
!1305 = !DILocation(line: 444, column: 27, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1301, file: !5, line: 444, column: 16)
!1307 = !DILocation(line: 444, column: 27, scope: !1306, atomGroup: 39, atomRank: 2)
!1308 = !DILocation(line: 444, column: 27, scope: !1306, atomGroup: 39, atomRank: 1)
!1309 = !DILocation(line: 445, column: 15, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1311, file: !5, line: 445, column: 13)
!1311 = distinct !DILexicalBlock(scope: !1306, file: !5, line: 444, column: 35)
!1312 = !DILocation(line: 445, column: 27, scope: !1310)
!1313 = !DILocation(line: 445, column: 27, scope: !1310, atomGroup: 40, atomRank: 2)
!1314 = !DILocation(line: 445, column: 13, scope: !1310, atomGroup: 40, atomRank: 1)
!1315 = !DILocation(line: 446, column: 22, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1310, file: !5, line: 445, column: 33)
!1317 = !DILocation(line: 446, column: 22, scope: !1316, atomGroup: 41, atomRank: 2)
!1318 = !DILocation(line: 447, column: 9, scope: !1316)
!1319 = !DILocation(line: 0, scope: !1301)
!1320 = !DILocation(line: 449, column: 22, scope: !1126)
!1321 = !DILocation(line: 449, column: 33, scope: !1126)
!1322 = !DILocation(line: 449, column: 44, scope: !1126)
!1323 = !DILocation(line: 449, column: 39, scope: !1126)
!1324 = !DILocation(line: 449, column: 27, scope: !1126, atomGroup: 42, atomRank: 2)
!1325 = !DILocation(line: 449, column: 8, scope: !1126)
!1326 = !DILocation(line: 449, column: 17, scope: !1126, atomGroup: 42, atomRank: 1)
!1327 = !DILocation(line: 450, column: 8, scope: !1126)
!1328 = !DILocation(line: 450, column: 14, scope: !1126, atomGroup: 43, atomRank: 1)
!1329 = !DILocation(line: 451, column: 36, scope: !1126)
!1330 = !DILocation(line: 451, column: 41, scope: !1126)
!1331 = !DILocation(line: 451, column: 59, scope: !1126)
!1332 = !DILocation(line: 451, column: 69, scope: !1126)
!1333 = !DILocation(line: 451, column: 54, scope: !1126)
!1334 = !DILocation(line: 451, column: 17, scope: !1126, atomGroup: 44, atomRank: 2)
!1335 = !DILocation(line: 451, column: 8, scope: !1126)
!1336 = !DILocation(line: 451, column: 15, scope: !1126, atomGroup: 44, atomRank: 1)
!1337 = !DILocation(line: 452, column: 41, scope: !1126)
!1338 = !DILocation(line: 452, column: 69, scope: !1126)
!1339 = !DILocation(line: 452, column: 54, scope: !1126)
!1340 = !DILocation(line: 452, column: 17, scope: !1126, atomGroup: 45, atomRank: 2)
!1341 = !DILocation(line: 452, column: 13, scope: !1126)
!1342 = !DILocation(line: 452, column: 15, scope: !1126, atomGroup: 45, atomRank: 1)
!1343 = !DILocation(line: 453, column: 41, scope: !1126)
!1344 = !DILocation(line: 453, column: 69, scope: !1126)
!1345 = !DILocation(line: 453, column: 54, scope: !1126)
!1346 = !DILocation(line: 453, column: 17, scope: !1126, atomGroup: 46, atomRank: 2)
!1347 = !DILocation(line: 453, column: 13, scope: !1126)
!1348 = !DILocation(line: 453, column: 15, scope: !1126, atomGroup: 46, atomRank: 1)
!1349 = !DILocation(line: 454, column: 41, scope: !1126)
!1350 = !DILocation(line: 454, column: 69, scope: !1126)
!1351 = !DILocation(line: 454, column: 54, scope: !1126)
!1352 = !DILocation(line: 454, column: 17, scope: !1126, atomGroup: 47, atomRank: 2)
!1353 = !DILocation(line: 454, column: 13, scope: !1126)
!1354 = !DILocation(line: 454, column: 15, scope: !1126, atomGroup: 47, atomRank: 1)
!1355 = !DILocation(line: 455, column: 31, scope: !1126)
!1356 = !DILocation(line: 455, column: 36, scope: !1126)
!1357 = !DILocation(line: 455, column: 54, scope: !1126)
!1358 = !DILocation(line: 455, column: 64, scope: !1126)
!1359 = !DILocation(line: 455, column: 49, scope: !1126)
!1360 = !DILocation(line: 455, column: 12, scope: !1126, atomGroup: 48, atomRank: 2)
!1361 = !DILocation(line: 455, column: 10, scope: !1126, atomGroup: 48, atomRank: 1)
!1362 = distinct !DIAssignID()
!1363 = !DILocation(line: 456, column: 36, scope: !1126)
!1364 = !DILocation(line: 456, column: 64, scope: !1126)
!1365 = !DILocation(line: 456, column: 49, scope: !1126)
!1366 = !DILocation(line: 456, column: 12, scope: !1126, atomGroup: 49, atomRank: 2)
!1367 = !DILocation(line: 456, column: 8, scope: !1126)
!1368 = !DILocation(line: 456, column: 10, scope: !1126, atomGroup: 49, atomRank: 1)
!1369 = distinct !DIAssignID()
!1370 = !DILocation(line: 457, column: 36, scope: !1126)
!1371 = !DILocation(line: 457, column: 64, scope: !1126)
!1372 = !DILocation(line: 457, column: 49, scope: !1126)
!1373 = !DILocation(line: 457, column: 12, scope: !1126, atomGroup: 50, atomRank: 2)
!1374 = !DILocation(line: 457, column: 8, scope: !1126)
!1375 = !DILocation(line: 457, column: 10, scope: !1126, atomGroup: 50, atomRank: 1)
!1376 = distinct !DIAssignID()
!1377 = !DILocation(line: 458, column: 36, scope: !1126)
!1378 = !DILocation(line: 458, column: 64, scope: !1126)
!1379 = !DILocation(line: 458, column: 49, scope: !1126)
!1380 = !DILocation(line: 458, column: 12, scope: !1126, atomGroup: 51, atomRank: 2)
!1381 = !DILocation(line: 458, column: 8, scope: !1126)
!1382 = !DILocation(line: 458, column: 10, scope: !1126, atomGroup: 51, atomRank: 1)
!1383 = distinct !DIAssignID()
!1384 = !DILocation(line: 459, column: 5, scope: !1126)
!1385 = !DILocation(line: 460, column: 5, scope: !1126)
!1386 = !DILocation(line: 461, column: 18, scope: !1126)
!1387 = !DILocation(line: 461, column: 5, scope: !1126)
!1388 = !DILocation(line: 462, column: 19, scope: !1126)
!1389 = !DILocation(line: 462, column: 5, scope: !1126)
!1390 = !DILocation(line: 463, column: 32, scope: !1126)
!1391 = !DILocation(line: 463, column: 29, scope: !1126)
!1392 = !DILocation(line: 463, column: 57, scope: !1126)
!1393 = !DILocation(line: 463, column: 54, scope: !1126)
!1394 = !DILocation(line: 463, column: 52, scope: !1126)
!1395 = !DILocation(line: 463, column: 13, scope: !1126, atomGroup: 52, atomRank: 2)
!1396 = !DILocation(line: 464, column: 29, scope: !1126)
!1397 = !DILocation(line: 464, column: 54, scope: !1126)
!1398 = !DILocation(line: 464, column: 52, scope: !1126)
!1399 = !DILocation(line: 464, column: 13, scope: !1126, atomGroup: 53, atomRank: 2)
!1400 = !DILocation(line: 465, column: 29, scope: !1126)
!1401 = !DILocation(line: 465, column: 54, scope: !1126)
!1402 = !DILocation(line: 465, column: 52, scope: !1126)
!1403 = !DILocation(line: 465, column: 13, scope: !1126, atomGroup: 54, atomRank: 2)
!1404 = !DILocation(line: 466, column: 26, scope: !1126)
!1405 = !DILocation(line: 466, column: 41, scope: !1126)
!1406 = !DILocation(line: 466, column: 53, scope: !1126)
!1407 = !DILocation(line: 466, column: 46, scope: !1126)
!1408 = !DILocation(line: 466, column: 35, scope: !1126, atomGroup: 55, atomRank: 2)
!1409 = !DILocation(line: 466, column: 8, scope: !1126)
!1410 = !DILocation(line: 466, column: 17, scope: !1126, atomGroup: 55, atomRank: 1)
!1411 = !DILocation(line: 467, column: 26, scope: !1126)
!1412 = !DILocation(line: 467, column: 70, scope: !1126)
!1413 = !DILocation(line: 467, column: 63, scope: !1126)
!1414 = !DILocation(line: 467, column: 46, scope: !1126)
!1415 = !DILocation(line: 467, column: 35, scope: !1126, atomGroup: 56, atomRank: 2)
!1416 = !DILocation(line: 467, column: 8, scope: !1126)
!1417 = !DILocation(line: 467, column: 17, scope: !1126, atomGroup: 56, atomRank: 1)
!1418 = !DILocation(line: 468, column: 8, scope: !1126)
!1419 = !DILocation(line: 468, column: 13, scope: !1126, atomGroup: 57, atomRank: 1)
!1420 = !DILocation(line: 469, column: 14, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 469, column: 9)
!1422 = !DILocation(line: 469, column: 20, scope: !1421)
!1423 = !DILocation(line: 469, column: 20, scope: !1421, atomGroup: 58, atomRank: 2)
!1424 = !DILocation(line: 469, column: 20, scope: !1421, atomGroup: 58, atomRank: 1)
!1425 = !DILocation(line: 470, column: 27, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1421, file: !5, line: 469, column: 29)
!1427 = !DILocation(line: 470, column: 37, scope: !1426, atomGroup: 59, atomRank: 2)
!1428 = !DILocation(line: 470, column: 12, scope: !1426)
!1429 = !DILocation(line: 470, column: 22, scope: !1426, atomGroup: 59, atomRank: 1)
!1430 = !DILocation(line: 471, column: 12, scope: !1426)
!1431 = !DILocation(line: 471, column: 19, scope: !1426, atomGroup: 60, atomRank: 1)
!1432 = !DILocation(line: 472, column: 24, scope: !1426)
!1433 = !DILocation(line: 472, column: 21, scope: !1426)
!1434 = !DILocation(line: 472, column: 35, scope: !1426)
!1435 = !DILocation(line: 472, column: 33, scope: !1426, atomGroup: 61, atomRank: 2)
!1436 = !DILocation(line: 472, column: 12, scope: !1426)
!1437 = !DILocation(line: 472, column: 19, scope: !1426, atomGroup: 61, atomRank: 1)
!1438 = !DILocation(line: 473, column: 21, scope: !1426, atomGroup: 62, atomRank: 2)
!1439 = !DILocation(line: 473, column: 12, scope: !1426)
!1440 = !DILocation(line: 473, column: 19, scope: !1426, atomGroup: 62, atomRank: 1)
!1441 = !DILocation(line: 475, column: 5, scope: !1426)
!1442 = !DILocation(line: 0, scope: !1421)
!1443 = !DILocation(line: 478, column: 14, scope: !1444)
!1444 = distinct !DILexicalBlock(scope: !1126, file: !5, line: 478, column: 9)
!1445 = !DILocation(line: 478, column: 20, scope: !1444)
!1446 = !DILocation(line: 478, column: 20, scope: !1444, atomGroup: 65, atomRank: 2)
!1447 = !DILocation(line: 478, column: 20, scope: !1444, atomGroup: 65, atomRank: 1)
!1448 = !DILocation(line: 479, column: 25, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1444, file: !5, line: 478, column: 30)
!1450 = !DILocation(line: 479, column: 33, scope: !1449, atomGroup: 66, atomRank: 2)
!1451 = !DILocation(line: 479, column: 12, scope: !1449)
!1452 = !DILocation(line: 479, column: 20, scope: !1449, atomGroup: 66, atomRank: 1)
!1453 = !DILocation(line: 480, column: 12, scope: !1449)
!1454 = !DILocation(line: 480, column: 17, scope: !1449, atomGroup: 67, atomRank: 1)
!1455 = !DILocation(line: 481, column: 25, scope: !1449)
!1456 = !DILocation(line: 481, column: 22, scope: !1449)
!1457 = !DILocation(line: 481, column: 35, scope: !1449)
!1458 = !DILocation(line: 481, column: 33, scope: !1449, atomGroup: 68, atomRank: 2)
!1459 = !DILocation(line: 481, column: 12, scope: !1449)
!1460 = !DILocation(line: 481, column: 20, scope: !1449, atomGroup: 68, atomRank: 1)
!1461 = !DILocation(line: 482, column: 25, scope: !1449)
!1462 = !DILocation(line: 482, column: 22, scope: !1449)
!1463 = !DILocation(line: 482, column: 35, scope: !1449)
!1464 = !DILocation(line: 482, column: 33, scope: !1449, atomGroup: 69, atomRank: 2)
!1465 = !DILocation(line: 482, column: 9, scope: !1449)
!1466 = !DILocation(line: 482, column: 20, scope: !1449, atomGroup: 69, atomRank: 1)
!1467 = !DILocation(line: 483, column: 25, scope: !1449)
!1468 = !DILocation(line: 483, column: 22, scope: !1449)
!1469 = !DILocation(line: 483, column: 35, scope: !1449)
!1470 = !DILocation(line: 483, column: 33, scope: !1449, atomGroup: 70, atomRank: 2)
!1471 = !DILocation(line: 483, column: 9, scope: !1449)
!1472 = !DILocation(line: 483, column: 20, scope: !1449, atomGroup: 70, atomRank: 1)
!1473 = !DILocation(line: 484, column: 22, scope: !1449, atomGroup: 71, atomRank: 2)
!1474 = !DILocation(line: 484, column: 12, scope: !1449)
!1475 = !DILocation(line: 484, column: 20, scope: !1449, atomGroup: 71, atomRank: 1)
!1476 = !DILocation(line: 485, column: 22, scope: !1449, atomGroup: 72, atomRank: 2)
!1477 = !DILocation(line: 485, column: 9, scope: !1449)
!1478 = !DILocation(line: 485, column: 20, scope: !1449, atomGroup: 72, atomRank: 1)
!1479 = !DILocation(line: 486, column: 22, scope: !1449, atomGroup: 73, atomRank: 2)
!1480 = !DILocation(line: 486, column: 9, scope: !1449)
!1481 = !DILocation(line: 486, column: 20, scope: !1449, atomGroup: 73, atomRank: 1)
!1482 = !DILocation(line: 487, column: 5, scope: !1449)
!1483 = !DILocation(line: 488, column: 1, scope: !1126)
!1484 = !DILocation(line: 488, column: 1, scope: !1126, atomGroup: 74, atomRank: 1)
!1485 = !DISubprogram(name: "EftMath_WrapAngle", scope: !5, file: !5, line: 306, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{!37, !37}
!1488 = !DILocation(line: 0, scope: !1092)
!1489 = !DILocation(line: 656, column: 9, scope: !1102)
!1490 = !DILocation(line: 656, column: 15, scope: !1102, atomGroup: 1, atomRank: 2)
!1491 = !DILocation(line: 656, column: 15, scope: !1102, atomGroup: 1, atomRank: 1)
!1492 = !DILocation(line: 657, column: 17, scope: !1106, atomGroup: 2, atomRank: 2)
!1493 = !DILocation(line: 657, column: 15, scope: !1106, atomGroup: 2, atomRank: 1)
!1494 = !DILocation(line: 659, column: 5, scope: !1106)
!1495 = !DILocation(line: 660, column: 19, scope: !1109, atomGroup: 4, atomRank: 2)
!1496 = !DILocation(line: 660, column: 12, scope: !1109)
!1497 = !DILocation(line: 660, column: 17, scope: !1109, atomGroup: 4, atomRank: 1)
!1498 = !DILocation(line: 661, column: 25, scope: !1109, atomGroup: 5, atomRank: 2)
!1499 = !DILocation(line: 661, column: 18, scope: !1109)
!1500 = !DILocation(line: 661, column: 23, scope: !1109, atomGroup: 5, atomRank: 1)
!1501 = !DILocation(line: 0, scope: !1102)
!1502 = !DILocation(line: 664, column: 1, scope: !1092, atomGroup: 7, atomRank: 1)
!1503 = !DISubprogram(name: "Rand_FloatRange", scope: !5, file: !5, line: 301, type: !1504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{!37, !37, !37}
!1506 = !DISubprogram(name: "Rand_IntRange", scope: !5, file: !5, line: 302, type: !1507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!81, !81, !81}
!1509 = !DISubprogram(name: "Port_cosf", scope: !5, file: !5, line: 304, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1510 = !DISubroutineType(types: !1511)
!1511 = !{!38, !37}
!1512 = !DISubprogram(name: "Port_sinf", scope: !5, file: !5, line: 305, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1513 = !DISubprogram(name: "Port_Rand", scope: !5, file: !5, line: 303, type: !1514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1514 = !DISubroutineType(types: !1515)
!1515 = !{!81}
!1516 = !DISubprogram(name: "Vec4_Clamp", scope: !5, file: !5, line: 309, type: !1517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1517 = !DISubroutineType(types: !1518)
!1518 = !{null, !117, !117, !37, !37}
!1519 = !DISubprogram(name: "Vec3_Sub", scope: !5, file: !5, line: 299, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubroutineType(types: !1521)
!1521 = !{null, !117, !117, !117}
!1522 = distinct !DISubprogram(name: "EftLink_StepNodes", scope: !5, file: !5, line: 496, type: !1523, scopeLine: 496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1525, keyInstructions: true)
!1523 = !DISubroutineType(types: !1524)
!1524 = !{null, !518, !37}
!1525 = !{!1526, !1527, !1528, !1529, !1530, !1531, !1532, !1533, !1534, !1535, !1540, !1543}
!1526 = !DILocalVariable(name: "w", arg: 1, scope: !1522, file: !5, line: 496, type: !518)
!1527 = !DILocalVariable(name: "alpha", arg: 2, scope: !1522, file: !5, line: 496, type: !37)
!1528 = !DILocalVariable(name: "p", scope: !1522, file: !5, line: 497, type: !710)
!1529 = !DILocalVariable(name: "mul", scope: !1522, file: !5, line: 498, type: !539)
!1530 = !DILocalVariable(name: "def", scope: !1522, file: !5, line: 499, type: !534)
!1531 = !DILocalVariable(name: "t", scope: !1522, file: !5, line: 500, type: !37)
!1532 = !DILocalVariable(name: "a", scope: !1522, file: !5, line: 501, type: !37)
!1533 = !DILocalVariable(name: "u2", scope: !1522, file: !5, line: 502, type: !37)
!1534 = !DILocalVariable(name: "u", scope: !1522, file: !5, line: 503, type: !37)
!1535 = !DILocalVariable(name: "u", scope: !1536, file: !5, line: 561, type: !37)
!1536 = distinct !DILexicalBlock(scope: !1537, file: !5, line: 560, column: 31)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 560, column: 13)
!1538 = distinct !DILexicalBlock(scope: !1539, file: !5, line: 505, column: 33)
!1539 = distinct !DILexicalBlock(scope: !1522, file: !5, line: 505, column: 5)
!1540 = !DILocalVariable(name: "f", scope: !1541, file: !5, line: 576, type: !31)
!1541 = distinct !DILexicalBlock(scope: !1542, file: !5, line: 575, column: 31)
!1542 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 575, column: 13)
!1543 = !DILocalVariable(name: "old", scope: !1544, file: !5, line: 612, type: !81)
!1544 = distinct !DILexicalBlock(scope: !1545, file: !5, line: 611, column: 32)
!1545 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 611, column: 13)
!1546 = !DILocation(line: 0, scope: !1522)
!1547 = !DILocation(line: 497, column: 42, scope: !1522)
!1548 = !DILocation(line: 497, column: 42, scope: !1522, atomGroup: 1, atomRank: 2)
!1549 = !DILocation(line: 505, column: 14, scope: !1539, atomGroup: 121, atomRank: 1)
!1550 = !DILocation(line: 505, column: 5, scope: !1522, atomGroup: 122, atomRank: 1)
!1551 = !DILocation(line: 499, column: 43, scope: !1522)
!1552 = !DILocation(line: 499, column: 47, scope: !1522, atomGroup: 3, atomRank: 2)
!1553 = !DILocation(line: 506, column: 25, scope: !1554)
!1554 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 506, column: 13)
!1555 = !DILocation(line: 506, column: 20, scope: !1554, atomGroup: 7, atomRank: 2)
!1556 = !DILocation(line: 506, column: 20, scope: !1554, atomGroup: 7, atomRank: 1)
!1557 = !DILocation(line: 507, column: 22, scope: !1558, atomGroup: 8, atomRank: 2)
!1558 = distinct !DILexicalBlock(scope: !1554, file: !5, line: 506, column: 32)
!1559 = !DILocation(line: 507, column: 22, scope: !1558, atomGroup: 8, atomRank: 1)
!1560 = !DILocation(line: 508, column: 13, scope: !1558, atomGroup: 9, atomRank: 1)
!1561 = !DILocation(line: 510, column: 19, scope: !1538)
!1562 = !DILocation(line: 510, column: 28, scope: !1538)
!1563 = !DILocation(line: 510, column: 23, scope: !1538)
!1564 = !DILocation(line: 510, column: 34, scope: !1538, atomGroup: 11, atomRank: 2)
!1565 = !DILocation(line: 510, column: 14, scope: !1538, atomGroup: 11, atomRank: 1)
!1566 = !DILocation(line: 510, column: 71, scope: !1538, atomGroup: 12, atomRank: 2)
!1567 = !DILocation(line: 510, column: 56, scope: !1538, atomGroup: 12, atomRank: 1)
!1568 = !DILocation(line: 510, column: 56, scope: !1538)
!1569 = !DILocation(line: 510, column: 14, scope: !1538, atomGroup: 10, atomRank: 2)
!1570 = !DILocation(line: 512, column: 18, scope: !1571)
!1571 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 512, column: 13)
!1572 = !DILocation(line: 512, column: 24, scope: !1571)
!1573 = !DILocation(line: 512, column: 24, scope: !1571, atomGroup: 14, atomRank: 2)
!1574 = !DILocation(line: 512, column: 24, scope: !1571, atomGroup: 14, atomRank: 1)
!1575 = !DILocation(line: 513, column: 23, scope: !1576)
!1576 = distinct !DILexicalBlock(scope: !1571, file: !5, line: 512, column: 33)
!1577 = !DILocation(line: 513, column: 35, scope: !1576)
!1578 = !DILocation(line: 513, column: 30, scope: !1576)
!1579 = !DILocation(line: 513, column: 46, scope: !1576, atomGroup: 16, atomRank: 2)
!1580 = !DILocation(line: 513, column: 18, scope: !1576, atomGroup: 16, atomRank: 1)
!1581 = !DILocation(line: 513, column: 83, scope: !1576, atomGroup: 17, atomRank: 2)
!1582 = !DILocation(line: 513, column: 68, scope: !1576, atomGroup: 17, atomRank: 1)
!1583 = !DILocation(line: 513, column: 68, scope: !1576)
!1584 = !DILocation(line: 513, column: 18, scope: !1576, atomGroup: 15, atomRank: 2)
!1585 = !DILocation(line: 514, column: 27, scope: !1576)
!1586 = !DILocation(line: 514, column: 39, scope: !1576)
!1587 = !DILocation(line: 514, column: 46, scope: !1576)
!1588 = !DILocation(line: 514, column: 34, scope: !1576, atomGroup: 18, atomRank: 2)
!1589 = !DILocation(line: 514, column: 16, scope: !1576)
!1590 = !DILocation(line: 514, column: 22, scope: !1576, atomGroup: 18, atomRank: 1)
!1591 = !DILocation(line: 515, column: 22, scope: !1592)
!1592 = distinct !DILexicalBlock(scope: !1576, file: !5, line: 515, column: 17)
!1593 = !DILocation(line: 515, column: 28, scope: !1592)
!1594 = !DILocation(line: 515, column: 28, scope: !1592, atomGroup: 19, atomRank: 2)
!1595 = !DILocation(line: 515, column: 17, scope: !1592, atomGroup: 19, atomRank: 1)
!1596 = !DILocation(line: 0, scope: !1592)
!1597 = !DILocation(line: 520, column: 27, scope: !1598, atomGroup: 22, atomRank: 2)
!1598 = distinct !DILexicalBlock(scope: !1576, file: !5, line: 520, column: 17)
!1599 = !DILocation(line: 520, column: 36, scope: !1598, atomGroup: 22, atomRank: 1)
!1600 = !DILocation(line: 521, column: 26, scope: !1601, atomGroup: 119, atomRank: 2)
!1601 = distinct !DILexicalBlock(scope: !1598, file: !5, line: 520, column: 66)
!1602 = !DILocation(line: 521, column: 26, scope: !1601, atomGroup: 119, atomRank: 1)
!1603 = !DILocation(line: 522, column: 30, scope: !1601, atomGroup: 26, atomRank: 1)
!1604 = !DILocation(line: 520, column: 52, scope: !1598, atomGroup: 23, atomRank: 2)
!1605 = !DILocation(line: 520, column: 36, scope: !1598, atomGroup: 23, atomRank: 1)
!1606 = !DILocation(line: 521, column: 26, scope: !1601, atomGroup: 24, atomRank: 2)
!1607 = !DILocation(line: 521, column: 26, scope: !1601, atomGroup: 24, atomRank: 1)
!1608 = !DILocation(line: 522, column: 81, scope: !1601, atomGroup: 27, atomRank: 2)
!1609 = !DILocation(line: 522, column: 65, scope: !1601)
!1610 = !DILocation(line: 522, column: 30, scope: !1601, atomGroup: 25, atomRank: 2)
!1611 = !DILocation(line: 522, column: 27, scope: !1601, atomGroup: 25, atomRank: 1)
!1612 = !DILocation(line: 523, column: 13, scope: !1601)
!1613 = !DILocation(line: 526, column: 18, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 526, column: 13)
!1615 = !DILocation(line: 526, column: 24, scope: !1614)
!1616 = !DILocation(line: 526, column: 24, scope: !1614, atomGroup: 29, atomRank: 2)
!1617 = !DILocation(line: 526, column: 24, scope: !1614, atomGroup: 29, atomRank: 1)
!1618 = !DILocation(line: 527, column: 24, scope: !1619)
!1619 = distinct !DILexicalBlock(scope: !1614, file: !5, line: 526, column: 34)
!1620 = !DILocation(line: 527, column: 34, scope: !1619)
!1621 = !DILocation(line: 527, column: 29, scope: !1619)
!1622 = !DILocation(line: 527, column: 43, scope: !1619, atomGroup: 31, atomRank: 2)
!1623 = !DILocation(line: 527, column: 19, scope: !1619, atomGroup: 31, atomRank: 1)
!1624 = !DILocation(line: 527, column: 80, scope: !1619, atomGroup: 32, atomRank: 2)
!1625 = !DILocation(line: 527, column: 65, scope: !1619, atomGroup: 32, atomRank: 1)
!1626 = !DILocation(line: 527, column: 65, scope: !1619)
!1627 = !DILocation(line: 527, column: 19, scope: !1619, atomGroup: 30, atomRank: 2)
!1628 = !DILocation(line: 528, column: 25, scope: !1619)
!1629 = !DILocation(line: 528, column: 22, scope: !1619)
!1630 = !DILocation(line: 528, column: 38, scope: !1619)
!1631 = !DILocation(line: 528, column: 35, scope: !1619)
!1632 = !DILocation(line: 528, column: 46, scope: !1619)
!1633 = !DILocation(line: 528, column: 33, scope: !1619, atomGroup: 33, atomRank: 2)
!1634 = !DILocation(line: 529, column: 22, scope: !1619)
!1635 = !DILocation(line: 529, column: 35, scope: !1619)
!1636 = !DILocation(line: 529, column: 46, scope: !1619)
!1637 = !DILocation(line: 529, column: 33, scope: !1619, atomGroup: 34, atomRank: 2)
!1638 = !DILocation(line: 530, column: 22, scope: !1619)
!1639 = !DILocation(line: 530, column: 35, scope: !1619)
!1640 = !DILocation(line: 530, column: 46, scope: !1619)
!1641 = !DILocation(line: 530, column: 33, scope: !1619, atomGroup: 35, atomRank: 2)
!1642 = !DILocation(line: 531, column: 22, scope: !1643)
!1643 = distinct !DILexicalBlock(scope: !1619, file: !5, line: 531, column: 17)
!1644 = !DILocation(line: 531, column: 28, scope: !1643)
!1645 = !DILocation(line: 531, column: 28, scope: !1643, atomGroup: 36, atomRank: 2)
!1646 = !DILocation(line: 531, column: 17, scope: !1643, atomGroup: 36, atomRank: 1)
!1647 = !DILocation(line: 0, scope: !1643)
!1648 = !DILocation(line: 536, column: 25, scope: !1649, atomGroup: 39, atomRank: 2)
!1649 = distinct !DILexicalBlock(scope: !1619, file: !5, line: 536, column: 17)
!1650 = !DILocation(line: 536, column: 34, scope: !1649, atomGroup: 39, atomRank: 1)
!1651 = !DILocation(line: 537, column: 26, scope: !1652, atomGroup: 120, atomRank: 2)
!1652 = distinct !DILexicalBlock(scope: !1649, file: !5, line: 536, column: 60)
!1653 = !DILocation(line: 537, column: 26, scope: !1652, atomGroup: 120, atomRank: 1)
!1654 = !DILocation(line: 538, column: 28, scope: !1652, atomGroup: 43, atomRank: 1)
!1655 = !DILocation(line: 536, column: 48, scope: !1649, atomGroup: 40, atomRank: 2)
!1656 = !DILocation(line: 536, column: 34, scope: !1649, atomGroup: 40, atomRank: 1)
!1657 = !DILocation(line: 537, column: 26, scope: !1652, atomGroup: 41, atomRank: 2)
!1658 = !DILocation(line: 537, column: 26, scope: !1652, atomGroup: 41, atomRank: 1)
!1659 = !DILocation(line: 538, column: 75, scope: !1652, atomGroup: 44, atomRank: 2)
!1660 = !DILocation(line: 538, column: 61, scope: !1652)
!1661 = !DILocation(line: 538, column: 28, scope: !1652, atomGroup: 42, atomRank: 2)
!1662 = !DILocation(line: 538, column: 25, scope: !1652, atomGroup: 42, atomRank: 1)
!1663 = !DILocation(line: 539, column: 13, scope: !1652)
!1664 = !DILocation(line: 0, scope: !1614)
!1665 = !DILocation(line: 545, column: 22, scope: !1666)
!1666 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 545, column: 13)
!1667 = !DILocation(line: 545, column: 15, scope: !1666, atomGroup: 48, atomRank: 2)
!1668 = !DILocation(line: 0, scope: !1666)
!1669 = !DILocation(line: 550, column: 23, scope: !1538)
!1670 = !DILocation(line: 550, column: 12, scope: !1538)
!1671 = !DILocation(line: 550, column: 17, scope: !1538)
!1672 = !DILocation(line: 550, column: 17, scope: !1538, atomGroup: 51, atomRank: 2)
!1673 = !DILocation(line: 550, column: 17, scope: !1538, atomGroup: 51, atomRank: 1)
!1674 = !DILocation(line: 551, column: 19, scope: !1538, atomGroup: 52, atomRank: 2)
!1675 = !DILocation(line: 551, column: 17, scope: !1538, atomGroup: 52, atomRank: 1)
!1676 = !DILocation(line: 552, column: 22, scope: !1677)
!1677 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 552, column: 13)
!1678 = !DILocation(line: 552, column: 15, scope: !1677, atomGroup: 53, atomRank: 2)
!1679 = !DILocation(line: 552, column: 15, scope: !1677, atomGroup: 53, atomRank: 1)
!1680 = !DILocation(line: 553, column: 20, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !1677, file: !5, line: 552, column: 30)
!1682 = !DILocation(line: 553, column: 29, scope: !1681)
!1683 = !DILocation(line: 553, column: 24, scope: !1681, atomGroup: 54, atomRank: 2)
!1684 = !DILocation(line: 554, column: 9, scope: !1681)
!1685 = !DILocation(line: 0, scope: !1677)
!1686 = !DILocation(line: 557, column: 18, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 557, column: 13)
!1688 = !DILocation(line: 557, column: 26, scope: !1687, atomGroup: 56, atomRank: 2)
!1689 = !DILocation(line: 557, column: 26, scope: !1687, atomGroup: 56, atomRank: 1)
!1690 = !DILocation(line: 558, column: 37, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1687, file: !5, line: 557, column: 32)
!1692 = !DILocation(line: 558, column: 47, scope: !1691)
!1693 = !DILocation(line: 558, column: 57, scope: !1691)
!1694 = !DILocation(line: 558, column: 52, scope: !1691)
!1695 = !DILocation(line: 558, column: 41, scope: !1691)
!1696 = !DILocation(line: 558, column: 67, scope: !1691)
!1697 = !DILocation(line: 558, column: 31, scope: !1691, atomGroup: 57, atomRank: 2)
!1698 = !DILocation(line: 559, column: 9, scope: !1691)
!1699 = !DILocation(line: 0, scope: !1538)
!1700 = !DILocation(line: 560, column: 16, scope: !1537)
!1701 = !DILocation(line: 560, column: 22, scope: !1537)
!1702 = !DILocation(line: 560, column: 22, scope: !1537, atomGroup: 58, atomRank: 2)
!1703 = !DILocation(line: 560, column: 22, scope: !1537, atomGroup: 58, atomRank: 1)
!1704 = !DILocation(line: 561, column: 27, scope: !1536)
!1705 = !DILocation(line: 561, column: 38, scope: !1536)
!1706 = !DILocation(line: 561, column: 33, scope: !1536)
!1707 = !DILocation(line: 561, column: 48, scope: !1536, atomGroup: 60, atomRank: 2)
!1708 = !DILocation(line: 561, column: 22, scope: !1536, atomGroup: 60, atomRank: 1)
!1709 = !DILocation(line: 561, column: 85, scope: !1536, atomGroup: 61, atomRank: 2)
!1710 = !DILocation(line: 561, column: 70, scope: !1536, atomGroup: 61, atomRank: 1)
!1711 = !DILocation(line: 561, column: 70, scope: !1536)
!1712 = !DILocation(line: 561, column: 22, scope: !1536, atomGroup: 59, atomRank: 2)
!1713 = !DILocation(line: 0, scope: !1536)
!1714 = !DILocation(line: 562, column: 28, scope: !1536)
!1715 = !DILocation(line: 562, column: 33, scope: !1536)
!1716 = !DILocation(line: 562, column: 40, scope: !1536)
!1717 = !DILocation(line: 562, column: 49, scope: !1536)
!1718 = !DILocation(line: 562, column: 51, scope: !1536)
!1719 = !DILocation(line: 562, column: 35, scope: !1536)
!1720 = !DILocation(line: 562, column: 56, scope: !1536, atomGroup: 62, atomRank: 2)
!1721 = !DILocation(line: 562, column: 16, scope: !1536)
!1722 = !DILocation(line: 562, column: 22, scope: !1536, atomGroup: 62, atomRank: 1)
!1723 = !DILocation(line: 563, column: 33, scope: !1536)
!1724 = !DILocation(line: 563, column: 49, scope: !1536)
!1725 = !DILocation(line: 563, column: 51, scope: !1536)
!1726 = !DILocation(line: 563, column: 35, scope: !1536)
!1727 = !DILocation(line: 563, column: 56, scope: !1536, atomGroup: 63, atomRank: 2)
!1728 = !DILocation(line: 563, column: 20, scope: !1536)
!1729 = !DILocation(line: 563, column: 22, scope: !1536, atomGroup: 63, atomRank: 1)
!1730 = !DILocation(line: 564, column: 33, scope: !1536)
!1731 = !DILocation(line: 564, column: 49, scope: !1536)
!1732 = !DILocation(line: 564, column: 51, scope: !1536)
!1733 = !DILocation(line: 564, column: 35, scope: !1536)
!1734 = !DILocation(line: 564, column: 56, scope: !1536, atomGroup: 64, atomRank: 2)
!1735 = !DILocation(line: 564, column: 20, scope: !1536)
!1736 = !DILocation(line: 564, column: 22, scope: !1536, atomGroup: 64, atomRank: 1)
!1737 = !DILocation(line: 565, column: 20, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1536, file: !5, line: 565, column: 17)
!1739 = !DILocation(line: 565, column: 26, scope: !1738, atomGroup: 65, atomRank: 2)
!1740 = !DILocation(line: 565, column: 31, scope: !1738, atomGroup: 65, atomRank: 1)
!1741 = !DILocation(line: 565, column: 41, scope: !1738)
!1742 = !DILocation(line: 565, column: 36, scope: !1738, atomGroup: 66, atomRank: 2)
!1743 = !DILocation(line: 565, column: 31, scope: !1738, atomGroup: 66, atomRank: 1)
!1744 = !DILocation(line: 566, column: 26, scope: !1745, atomGroup: 67, atomRank: 2)
!1745 = distinct !DILexicalBlock(scope: !1738, file: !5, line: 565, column: 48)
!1746 = !DILocation(line: 566, column: 26, scope: !1745, atomGroup: 67, atomRank: 1)
!1747 = !DILocation(line: 567, column: 13, scope: !1745)
!1748 = !DILocation(line: 569, column: 27, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1537, file: !5, line: 568, column: 16)
!1750 = !DILocation(line: 569, column: 32, scope: !1749)
!1751 = !DILocation(line: 569, column: 34, scope: !1749, atomGroup: 68, atomRank: 2)
!1752 = !DILocation(line: 569, column: 16, scope: !1749)
!1753 = !DILocation(line: 569, column: 22, scope: !1749, atomGroup: 68, atomRank: 1)
!1754 = !DILocation(line: 570, column: 32, scope: !1749)
!1755 = !DILocation(line: 570, column: 34, scope: !1749, atomGroup: 69, atomRank: 2)
!1756 = !DILocation(line: 570, column: 20, scope: !1749)
!1757 = !DILocation(line: 570, column: 22, scope: !1749, atomGroup: 69, atomRank: 1)
!1758 = !DILocation(line: 571, column: 32, scope: !1749)
!1759 = !DILocation(line: 571, column: 34, scope: !1749, atomGroup: 70, atomRank: 2)
!1760 = !DILocation(line: 571, column: 20, scope: !1749)
!1761 = !DILocation(line: 571, column: 22, scope: !1749, atomGroup: 70, atomRank: 1)
!1762 = !DILocation(line: 573, column: 28, scope: !1538)
!1763 = !DILocation(line: 573, column: 30, scope: !1538)
!1764 = !DILocation(line: 573, column: 34, scope: !1538, atomGroup: 71, atomRank: 2)
!1765 = !DILocation(line: 573, column: 12, scope: !1538)
!1766 = !DILocation(line: 573, column: 16, scope: !1538)
!1767 = !DILocation(line: 573, column: 18, scope: !1538, atomGroup: 71, atomRank: 1)
!1768 = !DILocation(line: 574, column: 20, scope: !1538)
!1769 = !DILocation(line: 574, column: 9, scope: !1538)
!1770 = !DILocation(line: 575, column: 16, scope: !1542)
!1771 = !DILocation(line: 575, column: 22, scope: !1542)
!1772 = !DILocation(line: 575, column: 22, scope: !1542, atomGroup: 72, atomRank: 2)
!1773 = !DILocation(line: 575, column: 22, scope: !1542, atomGroup: 72, atomRank: 1)
!1774 = !DILocation(line: 0, scope: !1541)
!1775 = !DILocation(line: 578, column: 22, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1541, file: !5, line: 578, column: 17)
!1777 = !DILocation(line: 578, column: 31, scope: !1776, atomGroup: 74, atomRank: 2)
!1778 = !DILocation(line: 578, column: 17, scope: !1776, atomGroup: 74, atomRank: 1)
!1779 = !DILocation(line: 579, column: 24, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1781, file: !5, line: 579, column: 21)
!1781 = distinct !DILexicalBlock(scope: !1776, file: !5, line: 578, column: 42)
!1782 = !DILocation(line: 579, column: 34, scope: !1780)
!1783 = !DILocation(line: 579, column: 50, scope: !1780, atomGroup: 75, atomRank: 2)
!1784 = !DILocation(line: 579, column: 50, scope: !1780, atomGroup: 75, atomRank: 1)
!1785 = !DILocation(line: 580, column: 25, scope: !1786, atomGroup: 76, atomRank: 2)
!1786 = distinct !DILexicalBlock(scope: !1780, file: !5, line: 579, column: 65)
!1787 = !DILocation(line: 581, column: 17, scope: !1786)
!1788 = !DILocation(line: 582, column: 25, scope: !1789, atomGroup: 77, atomRank: 2)
!1789 = distinct !DILexicalBlock(scope: !1780, file: !5, line: 581, column: 24)
!1790 = !DILocation(line: 585, column: 20, scope: !1791)
!1791 = distinct !DILexicalBlock(scope: !1541, file: !5, line: 585, column: 17)
!1792 = !DILocation(line: 585, column: 26, scope: !1791)
!1793 = !DILocation(line: 585, column: 26, scope: !1791, atomGroup: 78, atomRank: 2)
!1794 = !DILocation(line: 0, scope: !1791)
!1795 = !DILocation(line: 585, column: 26, scope: !1791, atomGroup: 78, atomRank: 1)
!1796 = !DILocation(line: 586, column: 35, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !1791, file: !5, line: 585, column: 34)
!1798 = !DILocation(line: 586, column: 48, scope: !1797)
!1799 = !DILocation(line: 586, column: 61, scope: !1797)
!1800 = !DILocation(line: 586, column: 17, scope: !1797)
!1801 = !DILocation(line: 587, column: 35, scope: !1797)
!1802 = !DILocation(line: 587, column: 48, scope: !1797)
!1803 = !DILocation(line: 587, column: 61, scope: !1797)
!1804 = !DILocation(line: 587, column: 17, scope: !1797)
!1805 = !DILocation(line: 588, column: 13, scope: !1797)
!1806 = !DILocation(line: 589, column: 35, scope: !1807)
!1807 = distinct !DILexicalBlock(scope: !1791, file: !5, line: 588, column: 20)
!1808 = !DILocation(line: 589, column: 48, scope: !1807)
!1809 = !DILocation(line: 589, column: 61, scope: !1807)
!1810 = !DILocation(line: 589, column: 17, scope: !1807)
!1811 = !DILocation(line: 590, column: 35, scope: !1807)
!1812 = !DILocation(line: 590, column: 48, scope: !1807)
!1813 = !DILocation(line: 590, column: 61, scope: !1807)
!1814 = !DILocation(line: 590, column: 17, scope: !1807)
!1815 = !DILocation(line: 592, column: 25, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1541, file: !5, line: 592, column: 17)
!1817 = !DILocation(line: 592, column: 17, scope: !1816)
!1818 = !DILocation(line: 592, column: 38, scope: !1816)
!1819 = !DILocation(line: 592, column: 33, scope: !1816)
!1820 = !DILocation(line: 592, column: 31, scope: !1816)
!1821 = !DILocation(line: 592, column: 46, scope: !1816, atomGroup: 79, atomRank: 2)
!1822 = !DILocation(line: 592, column: 46, scope: !1816, atomGroup: 79, atomRank: 1)
!1823 = !DILocation(line: 593, column: 29, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1816, file: !5, line: 592, column: 52)
!1825 = !DILocation(line: 593, column: 29, scope: !1824, atomGroup: 80, atomRank: 2)
!1826 = !DILocation(line: 593, column: 29, scope: !1824, atomGroup: 80, atomRank: 1)
!1827 = !DILocation(line: 594, column: 24, scope: !1828)
!1828 = distinct !DILexicalBlock(scope: !1824, file: !5, line: 594, column: 21)
!1829 = !DILocation(line: 594, column: 34, scope: !1828, atomGroup: 81, atomRank: 2)
!1830 = !DILocation(line: 594, column: 34, scope: !1828, atomGroup: 81, atomRank: 1)
!1831 = !DILocation(line: 595, column: 33, scope: !1832, atomGroup: 82, atomRank: 1)
!1832 = distinct !DILexicalBlock(scope: !1828, file: !5, line: 594, column: 50)
!1833 = !DILocation(line: 596, column: 17, scope: !1832)
!1834 = !DILocation(line: 599, column: 29, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1538, file: !5, line: 599, column: 13)
!1836 = !DILocation(line: 599, column: 20, scope: !1835, atomGroup: 83, atomRank: 2)
!1837 = !DILocation(line: 599, column: 31, scope: !1835, atomGroup: 83, atomRank: 1)
!1838 = !DILocation(line: 599, column: 46, scope: !1835)
!1839 = !DILocation(line: 599, column: 41, scope: !1835, atomGroup: 84, atomRank: 2)
!1840 = !DILocation(line: 599, column: 31, scope: !1835, atomGroup: 84, atomRank: 1)
!1841 = !DILocation(line: 600, column: 24, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1843, file: !5, line: 600, column: 17)
!1843 = distinct !DILexicalBlock(scope: !1835, file: !5, line: 599, column: 52)
!1844 = !DILocation(line: 600, column: 30, scope: !1842)
!1845 = !DILocation(line: 600, column: 30, scope: !1842, atomGroup: 85, atomRank: 2)
!1846 = !DILocation(line: 600, column: 17, scope: !1842, atomGroup: 85, atomRank: 1)
!1847 = !DILocation(line: 601, column: 17, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1842, file: !5, line: 600, column: 39)
!1849 = !DILocation(line: 602, column: 17, scope: !1848)
!1850 = !DILocation(line: 603, column: 38, scope: !1848)
!1851 = !DILocation(line: 603, column: 17, scope: !1848)
!1852 = !DILocation(line: 604, column: 17, scope: !1848)
!1853 = !DILocation(line: 605, column: 13, scope: !1848)
!1854 = !DILocation(line: 606, column: 22, scope: !1843)
!1855 = !DILocation(line: 606, column: 22, scope: !1843, atomGroup: 86, atomRank: 2)
!1856 = !DILocation(line: 607, column: 9, scope: !1843)
!1857 = !DILocation(line: 608, column: 22, scope: !1858)
!1858 = distinct !DILexicalBlock(scope: !1835, file: !5, line: 607, column: 16)
!1859 = !DILocation(line: 608, column: 22, scope: !1858, atomGroup: 87, atomRank: 2)
!1860 = !DILocation(line: 0, scope: !1835)
!1861 = !DILocation(line: 610, column: 16, scope: !1538)
!1862 = !DILocation(line: 610, column: 16, scope: !1538, atomGroup: 88, atomRank: 2)
!1863 = !DILocation(line: 610, column: 16, scope: !1538, atomGroup: 88, atomRank: 1)
!1864 = !DILocation(line: 611, column: 16, scope: !1545)
!1865 = !DILocation(line: 611, column: 21, scope: !1545, atomGroup: 89, atomRank: 2)
!1866 = !DILocation(line: 611, column: 21, scope: !1545, atomGroup: 89, atomRank: 1)
!1867 = !DILocation(line: 0, scope: !1544)
!1868 = !DILocation(line: 614, column: 22, scope: !1544, atomGroup: 91, atomRank: 2)
!1869 = !DILocation(line: 614, column: 22, scope: !1544, atomGroup: 91, atomRank: 1)
!1870 = !DILocation(line: 615, column: 21, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1544, file: !5, line: 615, column: 17)
!1872 = !DILocation(line: 615, column: 27, scope: !1871)
!1873 = !DILocation(line: 615, column: 27, scope: !1871, atomGroup: 92, atomRank: 2)
!1874 = !DILocation(line: 615, column: 32, scope: !1871, atomGroup: 92, atomRank: 1)
!1875 = !DILocation(line: 616, column: 26, scope: !1876, atomGroup: 94, atomRank: 1)
!1876 = distinct !DILexicalBlock(scope: !1871, file: !5, line: 615, column: 51)
!1877 = !DILocalVariable(name: "head", arg: 1, scope: !1878, file: !5, line: 667, type: !1095)
!1878 = distinct !DISubprogram(name: "EftLink_UnlinkNode", scope: !5, file: !5, line: 667, type: !1093, scopeLine: 667, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1879, keyInstructions: true)
!1879 = !{!1877, !1880, !1881, !1882}
!1880 = !DILocalVariable(name: "tail", arg: 2, scope: !1878, file: !5, line: 667, type: !1095)
!1881 = !DILocalVariable(name: "p", arg: 3, scope: !1878, file: !5, line: 667, type: !1040)
!1882 = !DILocalVariable(name: "prev", scope: !1883, file: !5, line: 681, type: !710)
!1883 = distinct !DILexicalBlock(scope: !1884, file: !5, line: 680, column: 30)
!1884 = distinct !DILexicalBlock(scope: !1885, file: !5, line: 680, column: 16)
!1885 = distinct !DILexicalBlock(scope: !1878, file: !5, line: 671, column: 9)
!1886 = !DILocation(line: 0, scope: !1878, inlinedAt: !1887)
!1887 = distinct !DILocation(line: 617, column: 17, scope: !1876)
!1888 = !DILocation(line: 668, column: 9, scope: !1889, inlinedAt: !1887)
!1889 = distinct !DILexicalBlock(scope: !1878, file: !5, line: 668, column: 9)
!1890 = !DILocation(line: 668, column: 15, scope: !1889, inlinedAt: !1887, atomGroup: 1, atomRank: 2)
!1891 = !DILocation(line: 668, column: 15, scope: !1889, inlinedAt: !1887, atomGroup: 1, atomRank: 1)
!1892 = !DILocation(line: 617, column: 56, scope: !1876)
!1893 = !DILocation(line: 671, column: 12, scope: !1885, inlinedAt: !1887)
!1894 = !DILocation(line: 671, column: 17, scope: !1885, inlinedAt: !1887, atomGroup: 3, atomRank: 2)
!1895 = !DILocation(line: 0, scope: !1885, inlinedAt: !1887)
!1896 = !DILocation(line: 671, column: 17, scope: !1885, inlinedAt: !1887, atomGroup: 3, atomRank: 1)
!1897 = !DILocation(line: 672, column: 13, scope: !1898, inlinedAt: !1887, atomGroup: 4, atomRank: 2)
!1898 = distinct !DILexicalBlock(scope: !1885, file: !5, line: 671, column: 23)
!1899 = !DILocation(line: 673, column: 15, scope: !1900, inlinedAt: !1887, atomGroup: 5, atomRank: 2)
!1900 = distinct !DILexicalBlock(scope: !1898, file: !5, line: 673, column: 13)
!1901 = !DILocation(line: 673, column: 15, scope: !1900, inlinedAt: !1887, atomGroup: 5, atomRank: 1)
!1902 = !DILocation(line: 674, column: 19, scope: !1903, inlinedAt: !1887, atomGroup: 6, atomRank: 1)
!1903 = distinct !DILexicalBlock(scope: !1900, file: !5, line: 673, column: 21)
!1904 = !DILocation(line: 675, column: 19, scope: !1903, inlinedAt: !1887, atomGroup: 7, atomRank: 1)
!1905 = !DILocation(line: 676, column: 9, scope: !1903, inlinedAt: !1887)
!1906 = !DILocation(line: 677, column: 19, scope: !1907, inlinedAt: !1887, atomGroup: 8, atomRank: 1)
!1907 = distinct !DILexicalBlock(scope: !1900, file: !5, line: 676, column: 16)
!1908 = !DILocation(line: 678, column: 16, scope: !1907, inlinedAt: !1887)
!1909 = !DILocation(line: 678, column: 21, scope: !1907, inlinedAt: !1887, atomGroup: 9, atomRank: 1)
!1910 = !DILocation(line: 680, column: 24, scope: !1884, inlinedAt: !1887, atomGroup: 10, atomRank: 2)
!1911 = !DILocation(line: 680, column: 24, scope: !1884, inlinedAt: !1887, atomGroup: 10, atomRank: 1)
!1912 = !DILocation(line: 0, scope: !1883, inlinedAt: !1887)
!1913 = !DILocation(line: 683, column: 15, scope: !1883, inlinedAt: !1887, atomGroup: 12, atomRank: 1)
!1914 = !DILocation(line: 684, column: 15, scope: !1883, inlinedAt: !1887)
!1915 = !DILocation(line: 684, column: 20, scope: !1883, inlinedAt: !1887, atomGroup: 13, atomRank: 1)
!1916 = !DILocation(line: 685, column: 5, scope: !1883, inlinedAt: !1887)
!1917 = !DILocation(line: 686, column: 18, scope: !1918, inlinedAt: !1887)
!1918 = distinct !DILexicalBlock(scope: !1884, file: !5, line: 685, column: 12)
!1919 = !DILocation(line: 686, column: 23, scope: !1918, inlinedAt: !1887, atomGroup: 14, atomRank: 1)
!1920 = !DILocation(line: 687, column: 28, scope: !1918, inlinedAt: !1887, atomGroup: 15, atomRank: 2)
!1921 = !DILocation(line: 687, column: 12, scope: !1918, inlinedAt: !1887)
!1922 = !DILocation(line: 687, column: 18, scope: !1918, inlinedAt: !1887)
!1923 = !DILocation(line: 687, column: 23, scope: !1918, inlinedAt: !1887, atomGroup: 15, atomRank: 1)
!1924 = !DILocation(line: 620, column: 18, scope: !1538)
!1925 = !DILocation(line: 620, column: 18, scope: !1538, atomGroup: 95, atomRank: 2)
!1926 = !DILocation(line: 620, column: 18, scope: !1538, atomGroup: 95, atomRank: 1)
!1927 = !DILocation(line: 621, column: 5, scope: !1538, atomGroup: 97, atomRank: 1)
!1928 = !DILocation(line: 505, column: 27, scope: !1539)
!1929 = !DILocation(line: 505, column: 27, scope: !1539, atomGroup: 96, atomRank: 2)
!1930 = !DILocation(line: 505, column: 14, scope: !1539, atomGroup: 5, atomRank: 1)
!1931 = !DILocation(line: 505, column: 5, scope: !1522, atomGroup: 6, atomRank: 1)
!1932 = distinct !{!1932, !1933, !1934}
!1933 = !DILocation(line: 505, column: 5, scope: !1522)
!1934 = !DILocation(line: 621, column: 5, scope: !1522)
!1935 = !DILocation(line: 622, column: 1, scope: !1522, atomGroup: 98, atomRank: 1)
!1936 = !DISubprogram(name: "Vu0Cur_Push", scope: !5, file: !5, line: 321, type: !1937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1937 = !DISubroutineType(types: !1938)
!1938 = !{null}
!1939 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !5, file: !5, line: 322, type: !1937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1940 = distinct !DISubprogram(name: "EftLink_BuildCorners", scope: !5, file: !5, line: 626, type: !1127, scopeLine: 626, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1941, keyInstructions: true)
!1941 = !{!1942, !1943, !1944, !1945}
!1942 = !DILocalVariable(name: "p", arg: 1, scope: !1940, file: !5, line: 626, type: !1040)
!1943 = !DILocalVariable(name: "w", arg: 2, scope: !1940, file: !5, line: 626, type: !518)
!1944 = !DILocalVariable(name: "def", scope: !1940, file: !5, line: 627, type: !534)
!1945 = !DILocalVariable(name: "v", scope: !1940, file: !5, line: 628, type: !57)
!1946 = distinct !DIAssignID()
!1947 = !DILocation(line: 0, scope: !1940)
!1948 = !DILocation(line: 627, column: 43, scope: !1940)
!1949 = !DILocation(line: 627, column: 47, scope: !1940, atomGroup: 1, atomRank: 2)
!1950 = !DILocation(line: 628, column: 5, scope: !1940)
!1951 = !DILocation(line: 630, column: 32, scope: !1940)
!1952 = !DILocation(line: 630, column: 37, scope: !1940)
!1953 = !DILocation(line: 630, column: 5, scope: !1940)
!1954 = !DILocation(line: 631, column: 15, scope: !1940)
!1955 = !DILocation(line: 631, column: 32, scope: !1940)
!1956 = !DILocation(line: 631, column: 37, scope: !1940)
!1957 = !DILocation(line: 631, column: 65, scope: !1940)
!1958 = !DILocation(line: 631, column: 5, scope: !1940)
!1959 = !DILocation(line: 632, column: 15, scope: !1940)
!1960 = !DILocation(line: 632, column: 32, scope: !1940)
!1961 = !DILocation(line: 632, column: 37, scope: !1940)
!1962 = !DILocation(line: 632, column: 62, scope: !1940)
!1963 = !DILocation(line: 632, column: 5, scope: !1940)
!1964 = !DILocation(line: 633, column: 15, scope: !1940)
!1965 = !DILocation(line: 633, column: 32, scope: !1940)
!1966 = !DILocation(line: 633, column: 37, scope: !1940)
!1967 = !DILocation(line: 633, column: 5, scope: !1940)
!1968 = !DILocation(line: 634, column: 26, scope: !1940)
!1969 = !DILocation(line: 634, column: 5, scope: !1940)
!1970 = !DILocation(line: 635, column: 36, scope: !1940)
!1971 = !DILocation(line: 635, column: 46, scope: !1940)
!1972 = !DILocation(line: 635, column: 41, scope: !1940)
!1973 = !DILocation(line: 635, column: 57, scope: !1940)
!1974 = !DILocation(line: 635, column: 52, scope: !1940)
!1975 = !DILocation(line: 635, column: 5, scope: !1940)
!1976 = !DILocation(line: 636, column: 23, scope: !1940)
!1977 = !DILocation(line: 636, column: 5, scope: !1940)
!1978 = !DILocation(line: 637, column: 23, scope: !1940)
!1979 = !DILocation(line: 637, column: 5, scope: !1940)
!1980 = !DILocation(line: 638, column: 23, scope: !1940)
!1981 = !DILocation(line: 638, column: 5, scope: !1940)
!1982 = !DILocation(line: 639, column: 16, scope: !1983)
!1983 = distinct !DILexicalBlock(scope: !1940, file: !5, line: 639, column: 9)
!1984 = !DILocation(line: 639, column: 22, scope: !1983)
!1985 = !DILocation(line: 639, column: 22, scope: !1983, atomGroup: 2, atomRank: 2)
!1986 = !DILocation(line: 0, scope: !1983)
!1987 = !DILocation(line: 639, column: 9, scope: !1983, atomGroup: 2, atomRank: 1)
!1988 = !DILocation(line: 640, column: 36, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1983, file: !5, line: 639, column: 33)
!1990 = !DILocation(line: 640, column: 9, scope: !1989)
!1991 = !DILocation(line: 641, column: 9, scope: !1989)
!1992 = !DILocation(line: 642, column: 5, scope: !1989)
!1993 = !DILocation(line: 643, column: 9, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1983, file: !5, line: 642, column: 12)
!1995 = !DILocation(line: 645, column: 23, scope: !1940)
!1996 = !DILocation(line: 645, column: 5, scope: !1940)
!1997 = !DILocation(line: 646, column: 23, scope: !1940)
!1998 = !DILocation(line: 646, column: 5, scope: !1940)
!1999 = !DILocation(line: 647, column: 26, scope: !1940)
!2000 = !DILocation(line: 647, column: 5, scope: !1940)
!2001 = !DILocation(line: 648, column: 5, scope: !1940)
!2002 = !DILocation(line: 649, column: 5, scope: !1940)
!2003 = !DILocation(line: 650, column: 5, scope: !1940)
!2004 = !DILocation(line: 651, column: 5, scope: !1940)
!2005 = !DILocation(line: 652, column: 1, scope: !1940)
!2006 = !DILocation(line: 652, column: 1, scope: !1940, atomGroup: 3, atomRank: 1)
!2007 = !DISubprogram(name: "Vu0Cur_Pop", scope: !5, file: !5, line: 323, type: !1937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2008 = !DILocation(line: 0, scope: !1878)
!2009 = !DILocation(line: 668, column: 9, scope: !1889)
!2010 = !DILocation(line: 668, column: 15, scope: !1889, atomGroup: 1, atomRank: 2)
!2011 = !DILocation(line: 668, column: 15, scope: !1889, atomGroup: 1, atomRank: 1)
!2012 = !DILocation(line: 671, column: 12, scope: !1885)
!2013 = !DILocation(line: 671, column: 17, scope: !1885, atomGroup: 3, atomRank: 2)
!2014 = !DILocation(line: 0, scope: !1885)
!2015 = !DILocation(line: 671, column: 17, scope: !1885, atomGroup: 3, atomRank: 1)
!2016 = !DILocation(line: 672, column: 13, scope: !1898, atomGroup: 4, atomRank: 2)
!2017 = !DILocation(line: 673, column: 15, scope: !1900, atomGroup: 5, atomRank: 2)
!2018 = !DILocation(line: 673, column: 15, scope: !1900, atomGroup: 5, atomRank: 1)
!2019 = !DILocation(line: 674, column: 19, scope: !1903, atomGroup: 6, atomRank: 1)
!2020 = !DILocation(line: 675, column: 19, scope: !1903, atomGroup: 7, atomRank: 1)
!2021 = !DILocation(line: 676, column: 9, scope: !1903)
!2022 = !DILocation(line: 677, column: 19, scope: !1907, atomGroup: 8, atomRank: 1)
!2023 = !DILocation(line: 678, column: 16, scope: !1907)
!2024 = !DILocation(line: 678, column: 21, scope: !1907, atomGroup: 9, atomRank: 1)
!2025 = !DILocation(line: 680, column: 24, scope: !1884, atomGroup: 10, atomRank: 2)
!2026 = !DILocation(line: 680, column: 24, scope: !1884, atomGroup: 10, atomRank: 1)
!2027 = !DILocation(line: 0, scope: !1883)
!2028 = !DILocation(line: 683, column: 15, scope: !1883, atomGroup: 12, atomRank: 1)
!2029 = !DILocation(line: 684, column: 15, scope: !1883)
!2030 = !DILocation(line: 684, column: 20, scope: !1883, atomGroup: 13, atomRank: 1)
!2031 = !DILocation(line: 685, column: 5, scope: !1883)
!2032 = !DILocation(line: 686, column: 18, scope: !1918)
!2033 = !DILocation(line: 686, column: 23, scope: !1918, atomGroup: 14, atomRank: 1)
!2034 = !DILocation(line: 687, column: 28, scope: !1918, atomGroup: 15, atomRank: 2)
!2035 = !DILocation(line: 687, column: 12, scope: !1918)
!2036 = !DILocation(line: 687, column: 18, scope: !1918)
!2037 = !DILocation(line: 687, column: 23, scope: !1918, atomGroup: 15, atomRank: 1)
!2038 = !DILocation(line: 689, column: 1, scope: !1878, atomGroup: 16, atomRank: 1)
!2039 = !DISubprogram(name: "Vu0Cur_Translate", scope: !5, file: !5, line: 310, type: !2040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2040 = !DISubroutineType(types: !2041)
!2041 = !{null, !117}
!2042 = !DISubprogram(name: "Vu0Cur_ScaleDiagUniform", scope: !5, file: !5, line: 311, type: !2043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2043 = !DISubroutineType(types: !2044)
!2044 = !{null, !37}
!2045 = !DISubprogram(name: "Vu0Cur_RotateZ", scope: !5, file: !5, line: 312, type: !2043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2046 = !DISubprogram(name: "Vu0Cur_RotateX", scope: !5, file: !5, line: 313, type: !2043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2047 = !DISubprogram(name: "Vec3_Scale", scope: !5, file: !5, line: 300, type: !2048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2048 = !DISubroutineType(types: !2049)
!2049 = !{null, !117, !117, !37}
!2050 = !DISubprogram(name: "Vu0Cur_RotateY", scope: !5, file: !5, line: 314, type: !2043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2051 = !DISubprogram(name: "Vu0Cur_MulVec4", scope: !5, file: !5, line: 315, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2052 = distinct !DISubprogram(name: "EftLink_DrawBillboardClipped", scope: !5, file: !5, line: 694, type: !2053, scopeLine: 695, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2055, keyInstructions: true)
!2053 = !DISubroutineType(types: !2054)
!2054 = !{null, !117, !37, !37, !117, !117, !37, !37, !37, !37, !37, !81, !81, !17, !37}
!2055 = !{!2056, !2057, !2058, !2059, !2060, !2061, !2062, !2063, !2064, !2065, !2066, !2067, !2068, !2069, !2070, !2071, !2078, !2079, !2080, !2081, !2082, !2083}
!2056 = !DILocalVariable(name: "pos", arg: 1, scope: !2052, file: !5, line: 694, type: !117)
!2057 = !DILocalVariable(name: "w", arg: 2, scope: !2052, file: !5, line: 694, type: !37)
!2058 = !DILocalVariable(name: "h", arg: 3, scope: !2052, file: !5, line: 694, type: !37)
!2059 = !DILocalVariable(name: "color", arg: 4, scope: !2052, file: !5, line: 694, type: !117)
!2060 = !DILocalVariable(name: "scale", arg: 5, scope: !2052, file: !5, line: 694, type: !117)
!2061 = !DILocalVariable(name: "u0", arg: 6, scope: !2052, file: !5, line: 694, type: !37)
!2062 = !DILocalVariable(name: "v0", arg: 7, scope: !2052, file: !5, line: 694, type: !37)
!2063 = !DILocalVariable(name: "u1", arg: 8, scope: !2052, file: !5, line: 694, type: !37)
!2064 = !DILocalVariable(name: "v1", arg: 9, scope: !2052, file: !5, line: 695, type: !37)
!2065 = !DILocalVariable(name: "rot", arg: 10, scope: !2052, file: !5, line: 695, type: !37)
!2066 = !DILocalVariable(name: "layer", arg: 11, scope: !2052, file: !5, line: 695, type: !81)
!2067 = !DILocalVariable(name: "noDepth", arg: 12, scope: !2052, file: !5, line: 695, type: !81)
!2068 = !DILocalVariable(name: "tex0", arg: 13, scope: !2052, file: !5, line: 695, type: !17)
!2069 = !DILocalVariable(name: "zScale", arg: 14, scope: !2052, file: !5, line: 695, type: !37)
!2070 = !DILocalVariable(name: "v", scope: !2052, file: !5, line: 696, type: !446)
!2071 = !DILocalVariable(name: "m", scope: !2052, file: !5, line: 697, type: !2072)
!2072 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !58, line: 27, baseType: !2073)
!2073 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !58, line: 25, size: 512, elements: !2074)
!2074 = !{!2075}
!2075 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !2073, file: !58, line: 26, baseType: !2076, size: 512)
!2076 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 512, elements: !2077)
!2077 = !{!54, !54}
!2078 = !DILocalVariable(name: "inv", scope: !2052, file: !5, line: 698, type: !2072)
!2079 = !DILocalVariable(name: "c", scope: !2052, file: !5, line: 699, type: !147)
!2080 = !DILocalVariable(name: "uv", scope: !2052, file: !5, line: 700, type: !147)
!2081 = !DILocalVariable(name: "scr", scope: !2052, file: !5, line: 701, type: !151)
!2082 = !DILocalVariable(name: "i", scope: !2052, file: !5, line: 702, type: !81)
!2083 = !DILocalVariable(name: "z", scope: !2052, file: !5, line: 703, type: !81)
!2084 = distinct !DIAssignID()
!2085 = !DILocation(line: 0, scope: !2052)
!2086 = distinct !DIAssignID()
!2087 = distinct !DIAssignID()
!2088 = distinct !DIAssignID()
!2089 = distinct !DIAssignID()
!2090 = distinct !DIAssignID()
!2091 = !DILocation(line: 696, column: 5, scope: !2052)
!2092 = !DILocation(line: 697, column: 5, scope: !2052)
!2093 = !DILocation(line: 698, column: 5, scope: !2052)
!2094 = !DILocation(line: 699, column: 5, scope: !2052)
!2095 = !DILocation(line: 700, column: 5, scope: !2052)
!2096 = !DILocation(line: 701, column: 5, scope: !2052)
!2097 = !DILocation(line: 705, column: 21, scope: !2052)
!2098 = !DILocation(line: 705, column: 25, scope: !2052)
!2099 = !DILocation(line: 705, column: 5, scope: !2052)
!2100 = !DILocation(line: 706, column: 15, scope: !2052)
!2101 = !DILocation(line: 706, column: 5, scope: !2052)
!2102 = !DILocation(line: 707, column: 15, scope: !2052)
!2103 = !DILocation(line: 707, column: 5, scope: !2052)
!2104 = !DILocation(line: 708, column: 15, scope: !2052)
!2105 = !DILocation(line: 708, column: 5, scope: !2052)
!2106 = !DILocation(line: 709, column: 24, scope: !2052)
!2107 = !DILocation(line: 709, column: 34, scope: !2052)
!2108 = !DILocation(line: 709, column: 23, scope: !2052)
!2109 = !DILocation(line: 709, column: 5, scope: !2052)
!2110 = !DILocation(line: 710, column: 5, scope: !2052)
!2111 = !DILocation(line: 711, column: 26, scope: !2052)
!2112 = !DILocation(line: 711, column: 39, scope: !2052)
!2113 = !DILocation(line: 711, column: 25, scope: !2052)
!2114 = !DILocation(line: 711, column: 5, scope: !2052)
!2115 = !DILocation(line: 712, column: 5, scope: !2052)
!2116 = !DILocation(line: 712, column: 17, scope: !2052, atomGroup: 1, atomRank: 1)
!2117 = distinct !DIAssignID()
!2118 = !DILocation(line: 713, column: 5, scope: !2052)
!2119 = !DILocation(line: 713, column: 17, scope: !2052, atomGroup: 2, atomRank: 1)
!2120 = distinct !DIAssignID()
!2121 = !DILocation(line: 714, column: 5, scope: !2052)
!2122 = !DILocation(line: 714, column: 17, scope: !2052, atomGroup: 3, atomRank: 1)
!2123 = distinct !DIAssignID()
!2124 = !DILocation(line: 715, column: 5, scope: !2052)
!2125 = !DILocation(line: 717, column: 9, scope: !2126)
!2126 = distinct !DILexicalBlock(scope: !2127, file: !5, line: 716, column: 29)
!2127 = distinct !DILexicalBlock(scope: !2052, file: !5, line: 716, column: 5)
!2128 = !DILocation(line: 718, column: 9, scope: !2126)
!2129 = !DILocation(line: 719, column: 14, scope: !2126)
!2130 = !DILocation(line: 719, column: 16, scope: !2126, atomGroup: 7, atomRank: 1)
!2131 = !DILocation(line: 719, column: 16, scope: !2126, atomGroup: 127, atomRank: 1)
!2132 = !DILocation(line: 719, column: 16, scope: !2126, atomGroup: 131, atomRank: 1)
!2133 = !DILocation(line: 719, column: 16, scope: !2126, atomGroup: 135, atomRank: 1)
!2134 = !DILocation(line: 721, column: 5, scope: !2052)
!2135 = !DILocation(line: 722, column: 13, scope: !2052)
!2136 = !DILocation(line: 723, column: 15, scope: !2137, atomGroup: 11, atomRank: 2)
!2137 = distinct !DILexicalBlock(scope: !2052, file: !5, line: 723, column: 9)
!2138 = !DILocation(line: 723, column: 15, scope: !2137, atomGroup: 11, atomRank: 1)
!2139 = !DILocation(line: 722, column: 15, scope: !2052, atomGroup: 10, atomRank: 2)
!2140 = !DILocation(line: 724, column: 9, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2137, file: !5, line: 723, column: 21)
!2142 = !DILocation(line: 725, column: 19, scope: !2141)
!2143 = !DILocation(line: 725, column: 9, scope: !2141)
!2144 = !DILocation(line: 726, column: 19, scope: !2141)
!2145 = !DILocation(line: 726, column: 9, scope: !2141)
!2146 = !DILocation(line: 727, column: 19, scope: !2141)
!2147 = !DILocation(line: 727, column: 9, scope: !2141)
!2148 = !DILocation(line: 729, column: 13, scope: !2149)
!2149 = distinct !DILexicalBlock(scope: !2150, file: !5, line: 728, column: 33)
!2150 = distinct !DILexicalBlock(scope: !2141, file: !5, line: 728, column: 9)
!2151 = !DILocation(line: 730, column: 13, scope: !2149)
!2152 = !DILocation(line: 731, column: 13, scope: !2149)
!2153 = !DILocation(line: 732, column: 13, scope: !2149)
!2154 = !DILocation(line: 735, column: 1, scope: !2052)
!2155 = !DILocation(line: 735, column: 1, scope: !2052, atomGroup: 17, atomRank: 1)
!2156 = !DISubprogram(name: "Mtx_Translate", scope: !5, file: !5, line: 106, type: !2157, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2157 = !DISubroutineType(types: !2158)
!2158 = !{null, !2159, !2159, !117}
!2159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2072, size: 64)
!2160 = !DISubprogram(name: "Mtx_RotateZ", scope: !5, file: !5, line: 107, type: !2161, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2161 = !DISubroutineType(types: !2162)
!2162 = !{null, !2159, !2159, !37}
!2163 = !DISubprogram(name: "Mtx_InverseRT", scope: !5, file: !5, line: 108, type: !2164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2164 = !DISubroutineType(types: !2165)
!2165 = !{null, !2159, !2159}
!2166 = !DISubprogram(name: "Mtx_Mul", scope: !5, file: !5, line: 109, type: !2167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2167 = !DISubroutineType(types: !2168)
!2168 = !{null, !2159, !2159, !2159}
!2169 = !DISubprogram(name: "Mtx_MulVec4", scope: !5, file: !5, line: 100, type: !2170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2170 = !DISubroutineType(types: !2171)
!2171 = !{null, !117, !2159, !117}
!2172 = !DISubprogram(name: "Vec3_Add", scope: !5, file: !5, line: 99, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2173 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !5, file: !5, line: 104, type: !2174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2174 = !DISubroutineType(types: !2175)
!2175 = !{!81, !429, !117}
!2176 = !DISubprogram(name: "EftGfx_DrawPolyFixedZ", scope: !5, file: !5, line: 111, type: !2177, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2177 = !DISubroutineType(types: !2178)
!2178 = !{null, !511, !81, !81, !81, !81, !81, !17, !81}
!2179 = distinct !DISubprogram(name: "EftLink_DrawBillboard", scope: !5, file: !5, line: 743, type: !2180, scopeLine: 744, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2182, keyInstructions: true)
!2180 = !DISubroutineType(types: !2181)
!2181 = !{null, !117, !37, !37, !117, !81, !81, !37, !37, !37, !37, !37, !81, !81, !17}
!2182 = !{!2183, !2184, !2185, !2186, !2187, !2188, !2189, !2190, !2191, !2192, !2193, !2194, !2195, !2196, !2197, !2198, !2199, !2200, !2201, !2202, !2203, !2204, !2205, !2206, !2207, !2208, !2209, !2210, !2211, !2212, !2213, !2214, !2215, !2216, !2217, !2218, !2219, !2220, !2221, !2222, !2223, !2224, !2225, !2226, !2227, !2228, !2229, !2231, !2232, !2233, !2234}
!2183 = !DILocalVariable(name: "pos", arg: 1, scope: !2179, file: !5, line: 743, type: !117)
!2184 = !DILocalVariable(name: "w", arg: 2, scope: !2179, file: !5, line: 743, type: !37)
!2185 = !DILocalVariable(name: "h", arg: 3, scope: !2179, file: !5, line: 743, type: !37)
!2186 = !DILocalVariable(name: "color", arg: 4, scope: !2179, file: !5, line: 743, type: !117)
!2187 = !DILocalVariable(name: "offX", arg: 5, scope: !2179, file: !5, line: 743, type: !81)
!2188 = !DILocalVariable(name: "offY", arg: 6, scope: !2179, file: !5, line: 743, type: !81)
!2189 = !DILocalVariable(name: "u0", arg: 7, scope: !2179, file: !5, line: 743, type: !37)
!2190 = !DILocalVariable(name: "v0", arg: 8, scope: !2179, file: !5, line: 743, type: !37)
!2191 = !DILocalVariable(name: "u1", arg: 9, scope: !2179, file: !5, line: 743, type: !37)
!2192 = !DILocalVariable(name: "v1", arg: 10, scope: !2179, file: !5, line: 744, type: !37)
!2193 = !DILocalVariable(name: "rot", arg: 11, scope: !2179, file: !5, line: 744, type: !37)
!2194 = !DILocalVariable(name: "layer", arg: 12, scope: !2179, file: !5, line: 744, type: !81)
!2195 = !DILocalVariable(name: "noDepth", arg: 13, scope: !2179, file: !5, line: 744, type: !81)
!2196 = !DILocalVariable(name: "tex0", arg: 14, scope: !2179, file: !5, line: 744, type: !17)
!2197 = !DILocalVariable(name: "m", scope: !2179, file: !5, line: 745, type: !2072)
!2198 = !DILocalVariable(name: "aspect", scope: !2179, file: !5, line: 746, type: !57)
!2199 = !DILocalVariable(name: "a", scope: !2179, file: !5, line: 747, type: !57)
!2200 = !DILocalVariable(name: "b", scope: !2179, file: !5, line: 748, type: !57)
!2201 = !DILocalVariable(name: "c", scope: !2179, file: !5, line: 749, type: !57)
!2202 = !DILocalVariable(name: "d", scope: !2179, file: !5, line: 750, type: !57)
!2203 = !DILocalVariable(name: "scr", scope: !2179, file: !5, line: 751, type: !151)
!2204 = !DILocalVariable(name: "ia", scope: !2179, file: !5, line: 752, type: !151)
!2205 = !DILocalVariable(name: "ib", scope: !2179, file: !5, line: 753, type: !151)
!2206 = !DILocalVariable(name: "ic", scope: !2179, file: !5, line: 754, type: !151)
!2207 = !DILocalVariable(name: "id", scope: !2179, file: !5, line: 755, type: !151)
!2208 = !DILocalVariable(name: "scale", scope: !2179, file: !5, line: 756, type: !37)
!2209 = !DILocalVariable(name: "sw", scope: !2179, file: !5, line: 757, type: !81)
!2210 = !DILocalVariable(name: "sh", scope: !2179, file: !5, line: 758, type: !81)
!2211 = !DILocalVariable(name: "k", scope: !2179, file: !5, line: 759, type: !81)
!2212 = !DILocalVariable(name: "oy", scope: !2179, file: !5, line: 760, type: !81)
!2213 = !DILocalVariable(name: "z", scope: !2179, file: !5, line: 761, type: !81)
!2214 = !DILocalVariable(name: "zz", scope: !2179, file: !5, line: 762, type: !81)
!2215 = !DILocalVariable(name: "x0", scope: !2179, file: !5, line: 763, type: !81)
!2216 = !DILocalVariable(name: "y0", scope: !2179, file: !5, line: 763, type: !81)
!2217 = !DILocalVariable(name: "x1", scope: !2179, file: !5, line: 763, type: !81)
!2218 = !DILocalVariable(name: "y1", scope: !2179, file: !5, line: 763, type: !81)
!2219 = !DILocalVariable(name: "x2", scope: !2179, file: !5, line: 763, type: !81)
!2220 = !DILocalVariable(name: "y2", scope: !2179, file: !5, line: 763, type: !81)
!2221 = !DILocalVariable(name: "x3", scope: !2179, file: !5, line: 763, type: !81)
!2222 = !DILocalVariable(name: "y3", scope: !2179, file: !5, line: 763, type: !81)
!2223 = !DILocalVariable(name: "abe", scope: !2179, file: !5, line: 764, type: !81)
!2224 = !DILocalVariable(name: "ctx", scope: !2179, file: !5, line: 765, type: !81)
!2225 = !DILocalVariable(name: "l", scope: !2179, file: !5, line: 766, type: !81)
!2226 = !DILocalVariable(name: "alpha", scope: !2179, file: !5, line: 767, type: !9)
!2227 = !DILocalVariable(name: "p", scope: !2179, file: !5, line: 768, type: !83)
!2228 = !DILocalVariable(name: "e", scope: !2179, file: !5, line: 769, type: !161)
!2229 = !DILocalVariable(name: "__r2l1", scope: !2230, file: !5, line: 772, type: !38)
!2230 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 772, column: 6)
!2231 = !DILocalVariable(name: "__r2l2", scope: !2230, file: !5, line: 772, type: !38)
!2232 = !DILocalVariable(name: "__r2l3", scope: !2230, file: !5, line: 772, type: !38)
!2233 = !DILocalVariable(name: "__r2l4", scope: !2230, file: !5, line: 772, type: !38)
!2234 = !DILocalVariable(name: "__r2l5", scope: !2230, file: !5, line: 772, type: !117)
!2235 = distinct !DIAssignID()
!2236 = !DILocation(line: 0, scope: !2179)
!2237 = distinct !DIAssignID()
!2238 = distinct !DIAssignID()
!2239 = distinct !DIAssignID()
!2240 = distinct !DIAssignID()
!2241 = distinct !DIAssignID()
!2242 = distinct !DIAssignID()
!2243 = distinct !DIAssignID()
!2244 = distinct !DIAssignID()
!2245 = distinct !DIAssignID()
!2246 = distinct !DIAssignID()
!2247 = !DILocation(line: 745, column: 5, scope: !2179)
!2248 = !DILocation(line: 746, column: 5, scope: !2179)
!2249 = !DILocation(line: 747, column: 5, scope: !2179)
!2250 = !DILocation(line: 748, column: 5, scope: !2179)
!2251 = !DILocation(line: 749, column: 5, scope: !2179)
!2252 = !DILocation(line: 750, column: 5, scope: !2179)
!2253 = !DILocation(line: 751, column: 5, scope: !2179)
!2254 = !DILocation(line: 752, column: 5, scope: !2179)
!2255 = !DILocation(line: 753, column: 5, scope: !2179)
!2256 = !DILocation(line: 754, column: 5, scope: !2179)
!2257 = !DILocation(line: 755, column: 5, scope: !2179)
!2258 = !DILocation(line: 756, column: 17, scope: !2179)
!2259 = !DILocation(line: 756, column: 30, scope: !2179)
!2260 = !DILocation(line: 756, column: 30, scope: !2179, atomGroup: 1, atomRank: 2)
!2261 = !DILocation(line: 0, scope: !2230)
!2262 = !DILocation(line: 772, column: 122, scope: !2230)
!2263 = !DILocation(line: 772, column: 120, scope: !2230, atomGroup: 5, atomRank: 2)
!2264 = !DILocation(line: 772, column: 212, scope: !2230)
!2265 = !DILocation(line: 776, column: 10, scope: !2179)
!2266 = !DILocation(line: 776, column: 12, scope: !2179, atomGroup: 8, atomRank: 1)
!2267 = !DILocation(line: 777, column: 5, scope: !2179)
!2268 = !DILocation(line: 778, column: 10, scope: !2179, atomGroup: 9, atomRank: 2)
!2269 = !DILocation(line: 779, column: 10, scope: !2179, atomGroup: 10, atomRank: 2)
!2270 = !DILocation(line: 780, column: 11, scope: !2179, atomGroup: 11, atomRank: 2)
!2271 = !DILocation(line: 781, column: 13, scope: !2179)
!2272 = !DILocation(line: 781, column: 15, scope: !2179, atomGroup: 12, atomRank: 2)
!2273 = !DILocation(line: 782, column: 18, scope: !2179)
!2274 = !DILocation(line: 782, column: 14, scope: !2179)
!2275 = !DILocation(line: 782, column: 11, scope: !2179, atomGroup: 13, atomRank: 2)
!2276 = !DILocation(line: 783, column: 9, scope: !2179, atomGroup: 14, atomRank: 2)
!2277 = !DILocation(line: 784, column: 14, scope: !2179)
!2278 = !DILocation(line: 784, column: 19, scope: !2179, atomGroup: 15, atomRank: 2)
!2279 = !DILocation(line: 785, column: 14, scope: !2179)
!2280 = !DILocation(line: 785, column: 19, scope: !2179, atomGroup: 16, atomRank: 2)
!2281 = !DILocation(line: 800, column: 5, scope: !2179, atomGroup: 23, atomRank: 1)
!2282 = !{i64 40345}
!2283 = !DILocation(line: 801, column: 12, scope: !2284, atomGroup: 24, atomRank: 2)
!2284 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 801, column: 9)
!2285 = !DILocation(line: 801, column: 12, scope: !2284, atomGroup: 24, atomRank: 1)
!2286 = !DILocation(line: 0, scope: !2287)
!2287 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 791, column: 9)
!2288 = !DILocation(line: 791, column: 14, scope: !2287, atomGroup: 20, atomRank: 1)
!2289 = !DILocation(line: 0, scope: !2290)
!2290 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 786, column: 9)
!2291 = !DILocation(line: 786, column: 14, scope: !2290, atomGroup: 17, atomRank: 1)
!2292 = !DILocation(line: 807, column: 23, scope: !2179)
!2293 = !DILocation(line: 807, column: 18, scope: !2179)
!2294 = !DILocation(line: 807, column: 32, scope: !2179)
!2295 = !DILocation(line: 807, column: 29, scope: !2179)
!2296 = !DILocation(line: 807, column: 5, scope: !2179)
!2297 = !DILocation(line: 808, column: 32, scope: !2179)
!2298 = !DILocation(line: 808, column: 29, scope: !2179)
!2299 = !DILocation(line: 808, column: 5, scope: !2179)
!2300 = !DILocation(line: 809, column: 21, scope: !2179)
!2301 = !DILocation(line: 809, column: 18, scope: !2179)
!2302 = !DILocation(line: 809, column: 5, scope: !2179)
!2303 = !DILocation(line: 810, column: 5, scope: !2179)
!2304 = !DILocation(line: 811, column: 22, scope: !2179)
!2305 = !DILocation(line: 811, column: 32, scope: !2179)
!2306 = !DILocation(line: 811, column: 21, scope: !2179)
!2307 = !DILocation(line: 811, column: 5, scope: !2179)
!2308 = !DILocation(line: 812, column: 5, scope: !2179)
!2309 = !DILocation(line: 813, column: 5, scope: !2179)
!2310 = !DILocation(line: 814, column: 5, scope: !2179)
!2311 = !DILocation(line: 815, column: 5, scope: !2179)
!2312 = !DILocation(line: 816, column: 5, scope: !2179)
!2313 = !DILocation(line: 817, column: 5, scope: !2179)
!2314 = !DILocation(line: 818, column: 5, scope: !2179)
!2315 = !DILocation(line: 819, column: 5, scope: !2179)
!2316 = !DILocation(line: 820, column: 5, scope: !2179)
!2317 = !DILocation(line: 821, column: 5, scope: !2179)
!2318 = !DILocation(line: 822, column: 5, scope: !2179)
!2319 = !DILocation(line: 823, column: 5, scope: !2179)
!2320 = !DILocation(line: 824, column: 39, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 824, column: 9)
!2322 = !DILocation(line: 824, column: 46, scope: !2321)
!2323 = !DILocation(line: 824, column: 41, scope: !2321)
!2324 = !DILocation(line: 824, column: 53, scope: !2321)
!2325 = !DILocation(line: 824, column: 60, scope: !2321)
!2326 = !DILocation(line: 824, column: 55, scope: !2321)
!2327 = !DILocation(line: 824, column: 67, scope: !2321)
!2328 = !DILocalVariable(name: "x", arg: 1, scope: !2329, file: !5, line: 1271, type: !81)
!2329 = distinct !DISubprogram(name: "EftLink_IsCornerOffScreen", scope: !5, file: !5, line: 1271, type: !2330, scopeLine: 1271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2332, keyInstructions: true)
!2330 = !DISubroutineType(types: !2331)
!2331 = !{!81, !81, !81, !81}
!2332 = !{!2328, !2333, !2334}
!2333 = !DILocalVariable(name: "y", arg: 2, scope: !2329, file: !5, line: 1271, type: !81)
!2334 = !DILocalVariable(name: "z", arg: 3, scope: !2329, file: !5, line: 1271, type: !81)
!2335 = !DILocation(line: 0, scope: !2329, inlinedAt: !2336)
!2336 = distinct !DILocation(line: 824, column: 9, scope: !2321)
!2337 = !DILocation(line: 1272, column: 11, scope: !2338, inlinedAt: !2336, atomGroup: 1, atomRank: 2)
!2338 = distinct !DILexicalBlock(scope: !2329, file: !5, line: 1272, column: 9)
!2339 = !DILocation(line: 1272, column: 11, scope: !2338, inlinedAt: !2336, atomGroup: 1, atomRank: 1)
!2340 = !DILocation(line: 824, column: 9, scope: !2321, atomGroup: 28, atomRank: 1)
!2341 = !DILocation(line: 827, column: 46, scope: !2342)
!2342 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 827, column: 9)
!2343 = !DILocation(line: 827, column: 41, scope: !2342)
!2344 = !DILocation(line: 827, column: 60, scope: !2342)
!2345 = !DILocation(line: 827, column: 55, scope: !2342)
!2346 = !DILocation(line: 0, scope: !2329, inlinedAt: !2347)
!2347 = distinct !DILocation(line: 827, column: 9, scope: !2342)
!2348 = !DILocation(line: 1272, column: 11, scope: !2338, inlinedAt: !2347, atomGroup: 1, atomRank: 1)
!2349 = !DILocation(line: 827, column: 9, scope: !2342, atomGroup: 30, atomRank: 1)
!2350 = !DILocation(line: 830, column: 46, scope: !2351)
!2351 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 830, column: 9)
!2352 = !DILocation(line: 830, column: 41, scope: !2351)
!2353 = !DILocation(line: 830, column: 60, scope: !2351)
!2354 = !DILocation(line: 830, column: 55, scope: !2351)
!2355 = !DILocation(line: 0, scope: !2329, inlinedAt: !2356)
!2356 = distinct !DILocation(line: 830, column: 9, scope: !2351)
!2357 = !DILocation(line: 1272, column: 11, scope: !2338, inlinedAt: !2356, atomGroup: 1, atomRank: 1)
!2358 = !DILocation(line: 830, column: 9, scope: !2351, atomGroup: 32, atomRank: 1)
!2359 = !DILocation(line: 833, column: 46, scope: !2360)
!2360 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 833, column: 9)
!2361 = !DILocation(line: 833, column: 41, scope: !2360)
!2362 = !DILocation(line: 833, column: 60, scope: !2360)
!2363 = !DILocation(line: 833, column: 55, scope: !2360)
!2364 = !DILocation(line: 0, scope: !2329, inlinedAt: !2365)
!2365 = distinct !DILocation(line: 833, column: 9, scope: !2360)
!2366 = !DILocation(line: 1272, column: 11, scope: !2338, inlinedAt: !2365, atomGroup: 1, atomRank: 1)
!2367 = !DILocation(line: 833, column: 9, scope: !2360, atomGroup: 34, atomRank: 1)
!2368 = !DILocation(line: 836, column: 9, scope: !2369, atomGroup: 36, atomRank: 2)
!2369 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 836, column: 9)
!2370 = !DILocation(line: 836, column: 9, scope: !2369, atomGroup: 36, atomRank: 1)
!2371 = !DILocation(line: 837, column: 15, scope: !2372, atomGroup: 37, atomRank: 1)
!2372 = distinct !DILexicalBlock(scope: !2369, file: !5, line: 836, column: 18)
!2373 = distinct !DIAssignID()
!2374 = !DILocation(line: 838, column: 5, scope: !2372)
!2375 = !DILocation(line: 839, column: 15, scope: !2179)
!2376 = !DILocation(line: 840, column: 40, scope: !2179, atomGroup: 39, atomRank: 2)
!2377 = !DILocation(line: 848, column: 40, scope: !2179, atomGroup: 47, atomRank: 2)
!2378 = !DILocation(line: 848, column: 12, scope: !2179, atomGroup: 47, atomRank: 1)
!2379 = !DILocation(line: 850, column: 11, scope: !2380, atomGroup: 49, atomRank: 2)
!2380 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 850, column: 9)
!2381 = !DILocation(line: 850, column: 11, scope: !2380, atomGroup: 49, atomRank: 1)
!2382 = !DILocation(line: 853, column: 17, scope: !2179, atomGroup: 51, atomRank: 3)
!2383 = !DILocation(line: 854, column: 49, scope: !2179, atomGroup: 52, atomRank: 2)
!2384 = !DILocation(line: 854, column: 8, scope: !2179)
!2385 = !DILocation(line: 854, column: 13, scope: !2179, atomGroup: 52, atomRank: 1)
!2386 = !DILocation(line: 855, column: 15, scope: !2179, atomGroup: 53, atomRank: 1)
!2387 = !DILocation(line: 856, column: 8, scope: !2179)
!2388 = !DILocation(line: 856, column: 13, scope: !2179, atomGroup: 54, atomRank: 1)
!2389 = !DILocation(line: 857, column: 8, scope: !2179)
!2390 = !DILocation(line: 857, column: 13, scope: !2179, atomGroup: 55, atomRank: 1)
!2391 = !DILocation(line: 858, column: 8, scope: !2179)
!2392 = !DILocation(line: 858, column: 15, scope: !2179, atomGroup: 56, atomRank: 1)
!2393 = !DILocation(line: 859, column: 30, scope: !2179, atomGroup: 57, atomRank: 2)
!2394 = !DILocation(line: 859, column: 8, scope: !2179)
!2395 = !DILocation(line: 859, column: 13, scope: !2179, atomGroup: 57, atomRank: 1)
!2396 = !DILocation(line: 860, column: 8, scope: !2179)
!2397 = !DILocation(line: 860, column: 13, scope: !2179, atomGroup: 58, atomRank: 1)
!2398 = !DILocation(line: 861, column: 25, scope: !2179, atomGroup: 59, atomRank: 3)
!2399 = !DILocation(line: 861, column: 18, scope: !2179, atomGroup: 59, atomRank: 2)
!2400 = !DILocation(line: 861, column: 8, scope: !2179)
!2401 = !DILocation(line: 861, column: 16, scope: !2179, atomGroup: 59, atomRank: 1)
!2402 = !DILocation(line: 862, column: 25, scope: !2179)
!2403 = !DILocation(line: 862, column: 25, scope: !2179, atomGroup: 60, atomRank: 3)
!2404 = !DILocation(line: 862, column: 18, scope: !2179, atomGroup: 60, atomRank: 2)
!2405 = !DILocation(line: 862, column: 14, scope: !2179)
!2406 = !DILocation(line: 862, column: 16, scope: !2179, atomGroup: 60, atomRank: 1)
!2407 = !DILocation(line: 863, column: 25, scope: !2179)
!2408 = !DILocation(line: 863, column: 25, scope: !2179, atomGroup: 61, atomRank: 3)
!2409 = !DILocation(line: 863, column: 18, scope: !2179, atomGroup: 61, atomRank: 2)
!2410 = !DILocation(line: 863, column: 14, scope: !2179)
!2411 = !DILocation(line: 863, column: 16, scope: !2179, atomGroup: 61, atomRank: 1)
!2412 = !DILocation(line: 864, column: 20, scope: !2179)
!2413 = !DILocation(line: 864, column: 20, scope: !2179, atomGroup: 62, atomRank: 3)
!2414 = !DILocation(line: 864, column: 13, scope: !2179, atomGroup: 62, atomRank: 2)
!2415 = !DILocation(line: 865, column: 8, scope: !2179)
!2416 = !DILocation(line: 866, column: 15, scope: !2179)
!2417 = !DILocation(line: 868, column: 8, scope: !2179)
!2418 = !DILocation(line: 869, column: 15, scope: !2179)
!2419 = !DILocation(line: 870, column: 8, scope: !2179)
!2420 = !DILocation(line: 871, column: 15, scope: !2179)
!2421 = !DILocation(line: 872, column: 8, scope: !2179)
!2422 = !DILocation(line: 873, column: 15, scope: !2179)
!2423 = !DILocation(line: 874, column: 15, scope: !2179)
!2424 = !DILocation(line: 874, column: 15, scope: !2179, atomGroup: 72, atomRank: 2)
!2425 = !DILocation(line: 875, column: 15, scope: !2179, atomGroup: 73, atomRank: 2)
!2426 = !DILocation(line: 876, column: 15, scope: !2179, atomGroup: 74, atomRank: 2)
!2427 = !DILocation(line: 877, column: 15, scope: !2179, atomGroup: 75, atomRank: 2)
!2428 = !DILocation(line: 878, column: 11, scope: !2429, atomGroup: 76, atomRank: 1)
!2429 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 878, column: 9)
!2430 = !DILocation(line: 881, column: 18, scope: !2179, atomGroup: 78, atomRank: 2)
!2431 = !DILocation(line: 881, column: 14, scope: !2179)
!2432 = !DILocation(line: 881, column: 16, scope: !2179, atomGroup: 78, atomRank: 1)
!2433 = !DILocation(line: 882, column: 14, scope: !2179)
!2434 = !DILocation(line: 882, column: 16, scope: !2179, atomGroup: 79, atomRank: 1)
!2435 = !DILocation(line: 883, column: 8, scope: !2179)
!2436 = !DILocation(line: 883, column: 14, scope: !2179, atomGroup: 80, atomRank: 1)
!2437 = !DILocation(line: 884, column: 12, scope: !2179)
!2438 = !DILocation(line: 884, column: 14, scope: !2179, atomGroup: 81, atomRank: 1)
!2439 = !DILocation(line: 885, column: 8, scope: !2179)
!2440 = !DILocation(line: 885, column: 14, scope: !2179, atomGroup: 82, atomRank: 1)
!2441 = !DILocation(line: 886, column: 12, scope: !2179)
!2442 = !DILocation(line: 886, column: 14, scope: !2179, atomGroup: 83, atomRank: 1)
!2443 = !DILocation(line: 887, column: 8, scope: !2179)
!2444 = !DILocation(line: 887, column: 14, scope: !2179, atomGroup: 84, atomRank: 1)
!2445 = !DILocation(line: 888, column: 12, scope: !2179)
!2446 = !DILocation(line: 888, column: 14, scope: !2179, atomGroup: 85, atomRank: 1)
!2447 = !DILocation(line: 889, column: 8, scope: !2179)
!2448 = !DILocation(line: 889, column: 14, scope: !2179, atomGroup: 86, atomRank: 1)
!2449 = !DILocation(line: 890, column: 12, scope: !2179)
!2450 = !DILocation(line: 890, column: 14, scope: !2179, atomGroup: 87, atomRank: 1)
!2451 = !DILocation(line: 891, column: 15, scope: !2179, atomGroup: 88, atomRank: 2)
!2452 = !DILocation(line: 891, column: 15, scope: !2179, atomGroup: 88, atomRank: 1)
!2453 = !DILocation(line: 892, column: 15, scope: !2179, atomGroup: 89, atomRank: 2)
!2454 = !DILocation(line: 892, column: 15, scope: !2179, atomGroup: 89, atomRank: 1)
!2455 = !DILocation(line: 893, column: 15, scope: !2179, atomGroup: 90, atomRank: 2)
!2456 = !DILocation(line: 893, column: 15, scope: !2179, atomGroup: 90, atomRank: 1)
!2457 = !DILocation(line: 894, column: 15, scope: !2179, atomGroup: 91, atomRank: 2)
!2458 = !DILocation(line: 894, column: 15, scope: !2179, atomGroup: 91, atomRank: 1)
!2459 = !DILocation(line: 895, column: 8, scope: !2179)
!2460 = !DILocation(line: 895, column: 13, scope: !2179, atomGroup: 92, atomRank: 1)
!2461 = !DILocation(line: 896, column: 11, scope: !2462, atomGroup: 93, atomRank: 2)
!2462 = distinct !DILexicalBlock(scope: !2179, file: !5, line: 896, column: 9)
!2463 = !DILocation(line: 896, column: 11, scope: !2462, atomGroup: 93, atomRank: 1)
!2464 = !DILocation(line: 897, column: 14, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !2462, file: !5, line: 896, column: 16)
!2466 = !DILocation(line: 898, column: 5, scope: !2465)
!2467 = !DILocation(line: 898, column: 18, scope: !2468, atomGroup: 95, atomRank: 2)
!2468 = distinct !DILexicalBlock(scope: !2462, file: !5, line: 898, column: 16)
!2469 = !DILocation(line: 0, scope: !2468)
!2470 = !DILocation(line: 898, column: 18, scope: !2468, atomGroup: 95, atomRank: 1)
!2471 = !DILocation(line: 899, column: 14, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2468, file: !5, line: 898, column: 29)
!2473 = !DILocation(line: 900, column: 5, scope: !2472)
!2474 = !DILocation(line: 901, column: 14, scope: !2475)
!2475 = distinct !DILexicalBlock(scope: !2468, file: !5, line: 900, column: 12)
!2476 = !DILocation(line: 0, scope: !2462)
!2477 = !DILocation(line: 903, column: 8, scope: !2179)
!2478 = !DILocation(line: 903, column: 14, scope: !2179)
!2479 = !DILocation(line: 903, column: 19, scope: !2179, atomGroup: 98, atomRank: 1)
!2480 = !DILocation(line: 904, column: 13, scope: !2179, atomGroup: 99, atomRank: 1)
!2481 = !DILocation(line: 905, column: 1, scope: !2179)
!2482 = !DILocation(line: 905, column: 1, scope: !2179, atomGroup: 100, atomRank: 1)
!2483 = !DISubprogram(name: "Port_WideFactor", scope: !5, file: !5, line: 6, type: !2484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2484 = !DISubroutineType(types: !2485)
!2485 = !{!37}
!2486 = !DISubprogram(name: "Vec4_Mul", scope: !5, file: !5, line: 105, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2487 = !DILocation(line: 0, scope: !2329)
!2488 = !DILocation(line: 1272, column: 11, scope: !2338, atomGroup: 1, atomRank: 2)
!2489 = !DILocation(line: 1272, column: 11, scope: !2338, atomGroup: 1, atomRank: 1)
!2490 = !DILocation(line: 1288, column: 1, scope: !2329, atomGroup: 12, atomRank: 1)
!2491 = distinct !DISubprogram(name: "EftLink_Create", scope: !5, file: !5, line: 908, type: !2492, scopeLine: 908, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2512, keyInstructions: true)
!2492 = !DISubroutineType(types: !2493)
!2493 = !{!2494, !2511}
!2494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2495, size: 64)
!2495 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftWTask", file: !119, line: 51, baseType: !2496)
!2496 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftWTask", file: !119, line: 45, size: 480, elements: !2497)
!2497 = !{!2498, !2499, !2503, !2506, !2510}
!2498 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2496, file: !119, line: 46, baseType: !31, size: 8)
!2499 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !2496, file: !119, line: 47, baseType: !2500, size: 312, offset: 8)
!2500 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 312, elements: !2501)
!2501 = !{!2502}
!2502 = !DISubrange(count: 39)
!2503 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !2496, file: !119, line: 48, baseType: !2504, size: 32, offset: 320)
!2504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2505, size: 32)
!2505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!2506 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !2496, file: !119, line: 49, baseType: !2507, size: 96, offset: 352)
!2507 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 96, elements: !2508)
!2508 = !{!2509}
!2509 = !DISubrange(count: 12)
!2510 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !2496, file: !119, line: 50, baseType: !2505, size: 32, offset: 448)
!2511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !530, size: 64)
!2512 = !{!2513}
!2513 = !DILocalVariable(name: "arg", arg: 1, scope: !2491, file: !5, line: 908, type: !2511)
!2514 = !DILocation(line: 0, scope: !2491)
!2515 = !DILocation(line: 909, column: 9, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !2491, file: !5, line: 909, column: 9)
!2517 = !DILocation(line: 909, column: 18, scope: !2516, atomGroup: 1, atomRank: 2)
!2518 = !DILocation(line: 909, column: 18, scope: !2516, atomGroup: 1, atomRank: 1)
!2519 = !DILocation(line: 915, column: 42, scope: !2491)
!2520 = !DILocation(line: 915, column: 32, scope: !2491)
!2521 = !DILocation(line: 915, column: 12, scope: !2491, atomGroup: 5, atomRank: 2)
!2522 = !DILocation(line: 915, column: 5, scope: !2491, atomGroup: 5, atomRank: 1)
!2523 = !DILocation(line: 916, column: 1, scope: !2491, atomGroup: 6, atomRank: 1)
!2524 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !5, file: !5, line: 28, type: !2525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2525 = !DISubroutineType(types: !2526)
!2526 = !{!2494, !2527, !2527, !2527}
!2527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2528 = distinct !DISubprogram(name: "EftLink_Stop", scope: !5, file: !5, line: 920, type: !2529, scopeLine: 920, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2531, keyInstructions: true)
!2529 = !DISubroutineType(types: !2530)
!2530 = !{null, !2494}
!2531 = !{!2532, !2533, !2535}
!2532 = !DILocalVariable(name: "task", arg: 1, scope: !2528, file: !5, line: 920, type: !2494)
!2533 = !DILocalVariable(name: "w", scope: !2528, file: !5, line: 921, type: !2534)
!2534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !519, size: 32)
!2535 = !DILocalVariable(name: "now", scope: !2528, file: !5, line: 922, type: !81)
!2536 = !DILocation(line: 0, scope: !2528)
!2537 = !DILocation(line: 924, column: 9, scope: !2538)
!2538 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 924, column: 9)
!2539 = !DILocation(line: 924, column: 18, scope: !2538, atomGroup: 2, atomRank: 2)
!2540 = !DILocation(line: 924, column: 18, scope: !2538, atomGroup: 2, atomRank: 1)
!2541 = !DILocation(line: 930, column: 15, scope: !2542)
!2542 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 930, column: 9)
!2543 = !DILocation(line: 930, column: 9, scope: !2542)
!2544 = !DILocation(line: 930, column: 22, scope: !2542, atomGroup: 6, atomRank: 2)
!2545 = !DILocation(line: 930, column: 22, scope: !2542, atomGroup: 6, atomRank: 1)
!2546 = !DILocation(line: 933, column: 15, scope: !2528)
!2547 = !DILocation(line: 933, column: 15, scope: !2528, atomGroup: 8, atomRank: 2)
!2548 = !DILocation(line: 934, column: 11, scope: !2549, atomGroup: 9, atomRank: 2)
!2549 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 934, column: 9)
!2550 = !DILocation(line: 934, column: 11, scope: !2549, atomGroup: 9, atomRank: 1)
!2551 = !DILocation(line: 937, column: 12, scope: !2552)
!2552 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 937, column: 9)
!2553 = !DILocation(line: 937, column: 18, scope: !2552, atomGroup: 11, atomRank: 1)
!2554 = !DILocation(line: 943, column: 21, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 943, column: 9)
!2556 = !DILocation(line: 943, column: 16, scope: !2555, atomGroup: 15, atomRank: 2)
!2557 = !DILocation(line: 943, column: 16, scope: !2555, atomGroup: 15, atomRank: 1)
!2558 = !DILocation(line: 944, column: 18, scope: !2559, atomGroup: 16, atomRank: 2)
!2559 = distinct !DILexicalBlock(scope: !2555, file: !5, line: 943, column: 32)
!2560 = !DILocation(line: 947, column: 21, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 947, column: 9)
!2562 = !DILocation(line: 947, column: 16, scope: !2561, atomGroup: 18, atomRank: 2)
!2563 = !DILocation(line: 947, column: 16, scope: !2561, atomGroup: 18, atomRank: 1)
!2564 = !DILocation(line: 947, column: 16, scope: !2561, atomGroup: 142, atomRank: 2)
!2565 = !DILocation(line: 947, column: 16, scope: !2561, atomGroup: 142, atomRank: 1)
!2566 = !DILocation(line: 948, column: 18, scope: !2567, atomGroup: 19, atomRank: 2)
!2567 = distinct !DILexicalBlock(scope: !2561, file: !5, line: 947, column: 30)
!2568 = !DILocation(line: 951, column: 9, scope: !2569, atomGroup: 141, atomRank: 1)
!2569 = distinct !DILexicalBlock(scope: !2528, file: !5, line: 951, column: 9)
!2570 = !DILocation(line: 952, column: 18, scope: !2571, atomGroup: 22, atomRank: 2)
!2571 = distinct !DILexicalBlock(scope: !2569, file: !5, line: 951, column: 14)
!2572 = !DILocation(line: 953, column: 5, scope: !2571)
!2573 = !DILocation(line: 954, column: 14, scope: !2528)
!2574 = !DILocation(line: 954, column: 14, scope: !2528, atomGroup: 23, atomRank: 2)
!2575 = !DILocation(line: 954, column: 14, scope: !2528, atomGroup: 23, atomRank: 1)
!2576 = !DILocation(line: 955, column: 1, scope: !2528)
!2577 = !DILocation(line: 955, column: 1, scope: !2528, atomGroup: 24, atomRank: 1)
!2578 = distinct !DISubprogram(name: "EftLink_Kill", scope: !5, file: !5, line: 958, type: !2529, scopeLine: 958, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2579, keyInstructions: true)
!2579 = !{!2580, !2581}
!2580 = !DILocalVariable(name: "task", arg: 1, scope: !2578, file: !5, line: 958, type: !2494)
!2581 = !DILocalVariable(name: "w", scope: !2578, file: !5, line: 959, type: !2534)
!2582 = !DILocation(line: 0, scope: !2578)
!2583 = !DILocation(line: 961, column: 9, scope: !2584)
!2584 = distinct !DILexicalBlock(scope: !2578, file: !5, line: 961, column: 9)
!2585 = !DILocation(line: 961, column: 18, scope: !2584, atomGroup: 1, atomRank: 2)
!2586 = !DILocation(line: 961, column: 18, scope: !2584, atomGroup: 1, atomRank: 1)
!2587 = !DILocation(line: 967, column: 15, scope: !2588)
!2588 = distinct !DILexicalBlock(scope: !2578, file: !5, line: 967, column: 9)
!2589 = !DILocation(line: 967, column: 9, scope: !2588)
!2590 = !DILocation(line: 967, column: 22, scope: !2588, atomGroup: 5, atomRank: 2)
!2591 = !DILocation(line: 967, column: 22, scope: !2588, atomGroup: 5, atomRank: 1)
!2592 = !DILocation(line: 970, column: 15, scope: !2578)
!2593 = !DILocation(line: 970, column: 15, scope: !2578, atomGroup: 7, atomRank: 2)
!2594 = !DILocation(line: 971, column: 11, scope: !2595, atomGroup: 8, atomRank: 2)
!2595 = distinct !DILexicalBlock(scope: !2578, file: !5, line: 971, column: 9)
!2596 = !DILocation(line: 971, column: 11, scope: !2595, atomGroup: 8, atomRank: 1)
!2597 = !DILocation(line: 974, column: 12, scope: !2598)
!2598 = distinct !DILexicalBlock(scope: !2578, file: !5, line: 974, column: 9)
!2599 = !DILocation(line: 974, column: 18, scope: !2598)
!2600 = !DILocation(line: 974, column: 18, scope: !2598, atomGroup: 10, atomRank: 2)
!2601 = !DILocation(line: 974, column: 18, scope: !2598, atomGroup: 10, atomRank: 1)
!2602 = !DILocation(line: 975, column: 18, scope: !2603, atomGroup: 11, atomRank: 2)
!2603 = distinct !DILexicalBlock(scope: !2598, file: !5, line: 974, column: 23)
!2604 = !DILocation(line: 975, column: 18, scope: !2603, atomGroup: 11, atomRank: 1)
!2605 = !DILocation(line: 976, column: 5, scope: !2603)
!2606 = !DILocation(line: 977, column: 1, scope: !2578, atomGroup: 12, atomRank: 1)
!2607 = distinct !DISubprogram(name: "EftLink_SetFade", scope: !5, file: !5, line: 980, type: !2608, scopeLine: 980, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2610, keyInstructions: true)
!2608 = !DISubroutineType(types: !2609)
!2609 = !{null, !2494, !81}
!2610 = !{!2611, !2612, !2613}
!2611 = !DILocalVariable(name: "task", arg: 1, scope: !2607, file: !5, line: 980, type: !2494)
!2612 = !DILocalVariable(name: "frames", arg: 2, scope: !2607, file: !5, line: 980, type: !81)
!2613 = !DILocalVariable(name: "w", scope: !2607, file: !5, line: 981, type: !2534)
!2614 = !DILocation(line: 0, scope: !2607)
!2615 = !DILocation(line: 983, column: 9, scope: !2616)
!2616 = distinct !DILexicalBlock(scope: !2607, file: !5, line: 983, column: 9)
!2617 = !DILocation(line: 983, column: 18, scope: !2616, atomGroup: 1, atomRank: 2)
!2618 = !DILocation(line: 983, column: 18, scope: !2616, atomGroup: 1, atomRank: 1)
!2619 = !DILocation(line: 989, column: 15, scope: !2620)
!2620 = distinct !DILexicalBlock(scope: !2607, file: !5, line: 989, column: 9)
!2621 = !DILocation(line: 989, column: 9, scope: !2620)
!2622 = !DILocation(line: 989, column: 22, scope: !2620, atomGroup: 5, atomRank: 2)
!2623 = !DILocation(line: 989, column: 22, scope: !2620, atomGroup: 5, atomRank: 1)
!2624 = !DILocation(line: 992, column: 15, scope: !2607)
!2625 = !DILocation(line: 992, column: 15, scope: !2607, atomGroup: 7, atomRank: 2)
!2626 = !DILocation(line: 993, column: 11, scope: !2627, atomGroup: 8, atomRank: 2)
!2627 = distinct !DILexicalBlock(scope: !2607, file: !5, line: 993, column: 9)
!2628 = !DILocation(line: 993, column: 11, scope: !2627, atomGroup: 8, atomRank: 1)
!2629 = !DILocation(line: 996, column: 12, scope: !2630)
!2630 = distinct !DILexicalBlock(scope: !2607, file: !5, line: 996, column: 9)
!2631 = !DILocation(line: 996, column: 18, scope: !2630)
!2632 = !DILocation(line: 996, column: 18, scope: !2630, atomGroup: 10, atomRank: 2)
!2633 = !DILocation(line: 996, column: 18, scope: !2630, atomGroup: 10, atomRank: 1)
!2634 = !DILocation(line: 997, column: 19, scope: !2635, atomGroup: 11, atomRank: 2)
!2635 = distinct !DILexicalBlock(scope: !2630, file: !5, line: 996, column: 23)
!2636 = !DILocation(line: 997, column: 12, scope: !2635)
!2637 = !DILocation(line: 997, column: 17, scope: !2635, atomGroup: 11, atomRank: 1)
!2638 = !DILocation(line: 998, column: 12, scope: !2635)
!2639 = !DILocation(line: 998, column: 20, scope: !2635, atomGroup: 12, atomRank: 1)
!2640 = !DILocation(line: 999, column: 5, scope: !2635)
!2641 = !DILocation(line: 1000, column: 1, scope: !2607, atomGroup: 13, atomRank: 1)
!2642 = distinct !DISubprogram(name: "EftLink_SetEnds", scope: !5, file: !5, line: 1003, type: !2643, scopeLine: 1003, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2645, keyInstructions: true)
!2643 = !DISubroutineType(types: !2644)
!2644 = !{null, !2494, !118, !118}
!2645 = !{!2646, !2647, !2648, !2649}
!2646 = !DILocalVariable(name: "task", arg: 1, scope: !2642, file: !5, line: 1003, type: !2494)
!2647 = !DILocalVariable(name: "pos", arg: 2, scope: !2642, file: !5, line: 1003, type: !118)
!2648 = !DILocalVariable(name: "pos2", arg: 3, scope: !2642, file: !5, line: 1003, type: !118)
!2649 = !DILocalVariable(name: "w", scope: !2642, file: !5, line: 1004, type: !2534)
!2650 = !DILocation(line: 0, scope: !2642)
!2651 = !DILocation(line: 1006, column: 9, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2642, file: !5, line: 1006, column: 9)
!2653 = !DILocation(line: 1006, column: 18, scope: !2652, atomGroup: 1, atomRank: 2)
!2654 = !DILocation(line: 1006, column: 18, scope: !2652, atomGroup: 1, atomRank: 1)
!2655 = !DILocation(line: 1012, column: 15, scope: !2656)
!2656 = distinct !DILexicalBlock(scope: !2642, file: !5, line: 1012, column: 9)
!2657 = !DILocation(line: 1012, column: 9, scope: !2656)
!2658 = !DILocation(line: 1012, column: 22, scope: !2656, atomGroup: 5, atomRank: 2)
!2659 = !DILocation(line: 1012, column: 22, scope: !2656, atomGroup: 5, atomRank: 1)
!2660 = !DILocation(line: 1015, column: 15, scope: !2642)
!2661 = !DILocation(line: 1015, column: 15, scope: !2642, atomGroup: 7, atomRank: 2)
!2662 = !DILocation(line: 1016, column: 11, scope: !2663, atomGroup: 8, atomRank: 2)
!2663 = distinct !DILexicalBlock(scope: !2642, file: !5, line: 1016, column: 9)
!2664 = !DILocation(line: 1016, column: 11, scope: !2663, atomGroup: 8, atomRank: 1)
!2665 = !DILocation(line: 1019, column: 12, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2642, file: !5, line: 1019, column: 9)
!2667 = !DILocation(line: 1019, column: 18, scope: !2666)
!2668 = !DILocation(line: 1019, column: 18, scope: !2666, atomGroup: 10, atomRank: 2)
!2669 = !DILocation(line: 1019, column: 18, scope: !2666, atomGroup: 10, atomRank: 1)
!2670 = !DILocation(line: 1020, column: 27, scope: !2671)
!2671 = distinct !DILexicalBlock(scope: !2666, file: !5, line: 1019, column: 23)
!2672 = !DILocation(line: 1020, column: 19, scope: !2671)
!2673 = !DILocation(line: 1020, column: 9, scope: !2671)
!2674 = !DILocation(line: 1021, column: 27, scope: !2671)
!2675 = !DILocation(line: 1021, column: 19, scope: !2671)
!2676 = !DILocation(line: 1021, column: 9, scope: !2671)
!2677 = !DILocation(line: 1022, column: 5, scope: !2671)
!2678 = !DILocation(line: 1023, column: 1, scope: !2642, atomGroup: 11, atomRank: 1)
!2679 = distinct !DISubprogram(name: "EftLink_SetPos", scope: !5, file: !5, line: 1026, type: !2680, scopeLine: 1026, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2682, keyInstructions: true)
!2680 = !DISubroutineType(types: !2681)
!2681 = !{null, !2494, !118}
!2682 = !{!2683, !2684, !2685}
!2683 = !DILocalVariable(name: "task", arg: 1, scope: !2679, file: !5, line: 1026, type: !2494)
!2684 = !DILocalVariable(name: "pos", arg: 2, scope: !2679, file: !5, line: 1026, type: !118)
!2685 = !DILocalVariable(name: "w", scope: !2679, file: !5, line: 1027, type: !2534)
!2686 = !DILocation(line: 0, scope: !2679)
!2687 = !DILocation(line: 1029, column: 9, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2679, file: !5, line: 1029, column: 9)
!2689 = !DILocation(line: 1029, column: 18, scope: !2688, atomGroup: 1, atomRank: 2)
!2690 = !DILocation(line: 1029, column: 18, scope: !2688, atomGroup: 1, atomRank: 1)
!2691 = !DILocation(line: 1035, column: 15, scope: !2692)
!2692 = distinct !DILexicalBlock(scope: !2679, file: !5, line: 1035, column: 9)
!2693 = !DILocation(line: 1035, column: 9, scope: !2692)
!2694 = !DILocation(line: 1035, column: 22, scope: !2692, atomGroup: 5, atomRank: 2)
!2695 = !DILocation(line: 1035, column: 22, scope: !2692, atomGroup: 5, atomRank: 1)
!2696 = !DILocation(line: 1038, column: 15, scope: !2679)
!2697 = !DILocation(line: 1038, column: 15, scope: !2679, atomGroup: 7, atomRank: 2)
!2698 = !DILocation(line: 1039, column: 11, scope: !2699, atomGroup: 8, atomRank: 2)
!2699 = distinct !DILexicalBlock(scope: !2679, file: !5, line: 1039, column: 9)
!2700 = !DILocation(line: 1039, column: 11, scope: !2699, atomGroup: 8, atomRank: 1)
!2701 = !DILocation(line: 1042, column: 12, scope: !2702)
!2702 = distinct !DILexicalBlock(scope: !2679, file: !5, line: 1042, column: 9)
!2703 = !DILocation(line: 1042, column: 18, scope: !2702)
!2704 = !DILocation(line: 1042, column: 18, scope: !2702, atomGroup: 10, atomRank: 2)
!2705 = !DILocation(line: 1042, column: 18, scope: !2702, atomGroup: 10, atomRank: 1)
!2706 = !DILocation(line: 1043, column: 27, scope: !2707)
!2707 = distinct !DILexicalBlock(scope: !2702, file: !5, line: 1042, column: 23)
!2708 = !DILocation(line: 1043, column: 19, scope: !2707)
!2709 = !DILocation(line: 1043, column: 9, scope: !2707)
!2710 = !DILocation(line: 1044, column: 5, scope: !2707)
!2711 = !DILocation(line: 1045, column: 1, scope: !2679, atomGroup: 11, atomRank: 1)
!2712 = distinct !DISubprogram(name: "EftLink_SetPos2", scope: !5, file: !5, line: 1048, type: !2680, scopeLine: 1048, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2713, keyInstructions: true)
!2713 = !{!2714, !2715, !2716}
!2714 = !DILocalVariable(name: "task", arg: 1, scope: !2712, file: !5, line: 1048, type: !2494)
!2715 = !DILocalVariable(name: "pos", arg: 2, scope: !2712, file: !5, line: 1048, type: !118)
!2716 = !DILocalVariable(name: "w", scope: !2712, file: !5, line: 1049, type: !2534)
!2717 = !DILocation(line: 0, scope: !2712)
!2718 = !DILocation(line: 1051, column: 9, scope: !2719)
!2719 = distinct !DILexicalBlock(scope: !2712, file: !5, line: 1051, column: 9)
!2720 = !DILocation(line: 1051, column: 18, scope: !2719, atomGroup: 1, atomRank: 2)
!2721 = !DILocation(line: 1051, column: 18, scope: !2719, atomGroup: 1, atomRank: 1)
!2722 = !DILocation(line: 1057, column: 15, scope: !2723)
!2723 = distinct !DILexicalBlock(scope: !2712, file: !5, line: 1057, column: 9)
!2724 = !DILocation(line: 1057, column: 9, scope: !2723)
!2725 = !DILocation(line: 1057, column: 22, scope: !2723, atomGroup: 5, atomRank: 2)
!2726 = !DILocation(line: 1057, column: 22, scope: !2723, atomGroup: 5, atomRank: 1)
!2727 = !DILocation(line: 1060, column: 15, scope: !2712)
!2728 = !DILocation(line: 1060, column: 15, scope: !2712, atomGroup: 7, atomRank: 2)
!2729 = !DILocation(line: 1061, column: 11, scope: !2730, atomGroup: 8, atomRank: 2)
!2730 = distinct !DILexicalBlock(scope: !2712, file: !5, line: 1061, column: 9)
!2731 = !DILocation(line: 1061, column: 11, scope: !2730, atomGroup: 8, atomRank: 1)
!2732 = !DILocation(line: 1064, column: 12, scope: !2733)
!2733 = distinct !DILexicalBlock(scope: !2712, file: !5, line: 1064, column: 9)
!2734 = !DILocation(line: 1064, column: 18, scope: !2733)
!2735 = !DILocation(line: 1064, column: 18, scope: !2733, atomGroup: 10, atomRank: 2)
!2736 = !DILocation(line: 1064, column: 18, scope: !2733, atomGroup: 10, atomRank: 1)
!2737 = !DILocation(line: 1065, column: 27, scope: !2738)
!2738 = distinct !DILexicalBlock(scope: !2733, file: !5, line: 1064, column: 23)
!2739 = !DILocation(line: 1065, column: 19, scope: !2738)
!2740 = !DILocation(line: 1065, column: 9, scope: !2738)
!2741 = !DILocation(line: 1066, column: 5, scope: !2738)
!2742 = !DILocation(line: 1067, column: 1, scope: !2712, atomGroup: 11, atomRank: 1)
!2743 = distinct !DISubprogram(name: "EftLink_Warp", scope: !5, file: !5, line: 1076, type: !2680, scopeLine: 1076, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2744, keyInstructions: true)
!2744 = !{!2745, !2746, !2747}
!2745 = !DILocalVariable(name: "task", arg: 1, scope: !2743, file: !5, line: 1076, type: !2494)
!2746 = !DILocalVariable(name: "pos", arg: 2, scope: !2743, file: !5, line: 1076, type: !118)
!2747 = !DILocalVariable(name: "x", scope: !2743, file: !5, line: 1077, type: !37)
!2748 = !DILocation(line: 0, scope: !2743)
!2749 = !DILocation(line: 1082, column: 1, scope: !2743, atomGroup: 4, atomRank: 1)
!2750 = distinct !DISubprogram(name: "EftLink_SetDir", scope: !5, file: !5, line: 1086, type: !2680, scopeLine: 1086, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2751, keyInstructions: true)
!2751 = !{!2752, !2753, !2754}
!2752 = !DILocalVariable(name: "task", arg: 1, scope: !2750, file: !5, line: 1086, type: !2494)
!2753 = !DILocalVariable(name: "dir", arg: 2, scope: !2750, file: !5, line: 1086, type: !118)
!2754 = !DILocalVariable(name: "x", scope: !2750, file: !5, line: 1087, type: !37)
!2755 = !DILocation(line: 0, scope: !2750)
!2756 = !DILocation(line: 1092, column: 1, scope: !2750, atomGroup: 4, atomRank: 1)
!2757 = distinct !DISubprogram(name: "EftLink_SetSize", scope: !5, file: !5, line: 1095, type: !2758, scopeLine: 1095, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2760, keyInstructions: true)
!2758 = !DISubroutineType(types: !2759)
!2759 = !{null, !2494, !37}
!2760 = !{!2761, !2762, !2763}
!2761 = !DILocalVariable(name: "task", arg: 1, scope: !2757, file: !5, line: 1095, type: !2494)
!2762 = !DILocalVariable(name: "size", arg: 2, scope: !2757, file: !5, line: 1095, type: !37)
!2763 = !DILocalVariable(name: "w", scope: !2757, file: !5, line: 1096, type: !2534)
!2764 = !DILocation(line: 0, scope: !2757)
!2765 = !DILocation(line: 1098, column: 9, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2757, file: !5, line: 1098, column: 9)
!2767 = !DILocation(line: 1098, column: 18, scope: !2766, atomGroup: 1, atomRank: 2)
!2768 = !DILocation(line: 1098, column: 18, scope: !2766, atomGroup: 1, atomRank: 1)
!2769 = !DILocation(line: 1104, column: 15, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2757, file: !5, line: 1104, column: 9)
!2771 = !DILocation(line: 1104, column: 9, scope: !2770)
!2772 = !DILocation(line: 1104, column: 22, scope: !2770, atomGroup: 5, atomRank: 2)
!2773 = !DILocation(line: 1104, column: 22, scope: !2770, atomGroup: 5, atomRank: 1)
!2774 = !DILocation(line: 1107, column: 15, scope: !2757)
!2775 = !DILocation(line: 1107, column: 15, scope: !2757, atomGroup: 7, atomRank: 2)
!2776 = !DILocation(line: 1108, column: 11, scope: !2777, atomGroup: 8, atomRank: 2)
!2777 = distinct !DILexicalBlock(scope: !2757, file: !5, line: 1108, column: 9)
!2778 = !DILocation(line: 1108, column: 11, scope: !2777, atomGroup: 8, atomRank: 1)
!2779 = !DILocation(line: 1111, column: 12, scope: !2780)
!2780 = distinct !DILexicalBlock(scope: !2757, file: !5, line: 1111, column: 9)
!2781 = !DILocation(line: 1111, column: 18, scope: !2780)
!2782 = !DILocation(line: 1111, column: 18, scope: !2780, atomGroup: 10, atomRank: 2)
!2783 = !DILocation(line: 1111, column: 18, scope: !2780, atomGroup: 10, atomRank: 1)
!2784 = !DILocation(line: 1112, column: 16, scope: !2785)
!2785 = distinct !DILexicalBlock(scope: !2780, file: !5, line: 1111, column: 23)
!2786 = !DILocation(line: 1112, column: 21, scope: !2785, atomGroup: 11, atomRank: 1)
!2787 = !DILocation(line: 1113, column: 5, scope: !2785)
!2788 = !DILocation(line: 1114, column: 1, scope: !2757, atomGroup: 12, atomRank: 1)
!2789 = distinct !DISubprogram(name: "EftLink_SetRate", scope: !5, file: !5, line: 1117, type: !2758, scopeLine: 1117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2790, keyInstructions: true)
!2790 = !{!2791, !2792, !2793}
!2791 = !DILocalVariable(name: "task", arg: 1, scope: !2789, file: !5, line: 1117, type: !2494)
!2792 = !DILocalVariable(name: "rate", arg: 2, scope: !2789, file: !5, line: 1117, type: !37)
!2793 = !DILocalVariable(name: "w", scope: !2789, file: !5, line: 1118, type: !2534)
!2794 = !DILocation(line: 0, scope: !2789)
!2795 = !DILocation(line: 1120, column: 9, scope: !2796)
!2796 = distinct !DILexicalBlock(scope: !2789, file: !5, line: 1120, column: 9)
!2797 = !DILocation(line: 1120, column: 18, scope: !2796, atomGroup: 1, atomRank: 2)
!2798 = !DILocation(line: 1120, column: 18, scope: !2796, atomGroup: 1, atomRank: 1)
!2799 = !DILocation(line: 1126, column: 15, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2789, file: !5, line: 1126, column: 9)
!2801 = !DILocation(line: 1126, column: 9, scope: !2800)
!2802 = !DILocation(line: 1126, column: 22, scope: !2800, atomGroup: 5, atomRank: 2)
!2803 = !DILocation(line: 1126, column: 22, scope: !2800, atomGroup: 5, atomRank: 1)
!2804 = !DILocation(line: 1129, column: 15, scope: !2789)
!2805 = !DILocation(line: 1129, column: 15, scope: !2789, atomGroup: 7, atomRank: 2)
!2806 = !DILocation(line: 1130, column: 11, scope: !2807, atomGroup: 8, atomRank: 2)
!2807 = distinct !DILexicalBlock(scope: !2789, file: !5, line: 1130, column: 9)
!2808 = !DILocation(line: 1130, column: 11, scope: !2807, atomGroup: 8, atomRank: 1)
!2809 = !DILocation(line: 1133, column: 12, scope: !2810)
!2810 = distinct !DILexicalBlock(scope: !2789, file: !5, line: 1133, column: 9)
!2811 = !DILocation(line: 1133, column: 18, scope: !2810)
!2812 = !DILocation(line: 1133, column: 18, scope: !2810, atomGroup: 10, atomRank: 2)
!2813 = !DILocation(line: 1133, column: 18, scope: !2810, atomGroup: 10, atomRank: 1)
!2814 = !DILocation(line: 1134, column: 16, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2810, file: !5, line: 1133, column: 23)
!2816 = !DILocation(line: 1134, column: 21, scope: !2815, atomGroup: 11, atomRank: 1)
!2817 = !DILocation(line: 1135, column: 5, scope: !2815)
!2818 = !DILocation(line: 1136, column: 1, scope: !2789, atomGroup: 12, atomRank: 1)
!2819 = distinct !DISubprogram(name: "EftLink_SetTex", scope: !5, file: !5, line: 1139, type: !2820, scopeLine: 1139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2823, keyInstructions: true)
!2820 = !DISubroutineType(types: !2821)
!2821 = !{null, !2494, !2822, !81, !81}
!2822 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !598, size: 64)
!2823 = !{!2824, !2825, !2826, !2827, !2828}
!2824 = !DILocalVariable(name: "task", arg: 1, scope: !2819, file: !5, line: 1139, type: !2494)
!2825 = !DILocalVariable(name: "tex", arg: 2, scope: !2819, file: !5, line: 1139, type: !2822)
!2826 = !DILocalVariable(name: "a", arg: 3, scope: !2819, file: !5, line: 1139, type: !81)
!2827 = !DILocalVariable(name: "b", arg: 4, scope: !2819, file: !5, line: 1139, type: !81)
!2828 = !DILocalVariable(name: "w", scope: !2819, file: !5, line: 1140, type: !2534)
!2829 = !DILocation(line: 0, scope: !2819)
!2830 = !DILocation(line: 1142, column: 9, scope: !2831)
!2831 = distinct !DILexicalBlock(scope: !2819, file: !5, line: 1142, column: 9)
!2832 = !DILocation(line: 1142, column: 18, scope: !2831, atomGroup: 1, atomRank: 2)
!2833 = !DILocation(line: 1142, column: 18, scope: !2831, atomGroup: 1, atomRank: 1)
!2834 = !DILocation(line: 1148, column: 15, scope: !2835)
!2835 = distinct !DILexicalBlock(scope: !2819, file: !5, line: 1148, column: 9)
!2836 = !DILocation(line: 1148, column: 9, scope: !2835)
!2837 = !DILocation(line: 1148, column: 22, scope: !2835, atomGroup: 5, atomRank: 2)
!2838 = !DILocation(line: 1148, column: 22, scope: !2835, atomGroup: 5, atomRank: 1)
!2839 = !DILocation(line: 1149, column: 19, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2835, file: !5, line: 1148, column: 41)
!2841 = !DILocation(line: 1149, column: 19, scope: !2840, atomGroup: 6, atomRank: 2)
!2842 = !DILocation(line: 1150, column: 15, scope: !2843, atomGroup: 7, atomRank: 2)
!2843 = distinct !DILexicalBlock(scope: !2840, file: !5, line: 1150, column: 13)
!2844 = !DILocation(line: 1150, column: 20, scope: !2843, atomGroup: 7, atomRank: 1)
!2845 = !DILocation(line: 1150, column: 27, scope: !2843)
!2846 = !DILocation(line: 1150, column: 33, scope: !2843)
!2847 = !DILocation(line: 1150, column: 33, scope: !2843, atomGroup: 8, atomRank: 2)
!2848 = !DILocation(line: 1150, column: 20, scope: !2843, atomGroup: 8, atomRank: 1)
!2849 = !DILocation(line: 1151, column: 26, scope: !2850, atomGroup: 9, atomRank: 2)
!2850 = distinct !DILexicalBlock(scope: !2843, file: !5, line: 1150, column: 39)
!2851 = !DILocation(line: 1151, column: 20, scope: !2850)
!2852 = !DILocation(line: 1151, column: 24, scope: !2850, atomGroup: 9, atomRank: 1)
!2853 = !DILocation(line: 1152, column: 31, scope: !2850)
!2854 = !DILocation(line: 0, scope: !965, inlinedAt: !2855)
!2855 = distinct !DILocation(line: 1152, column: 13, scope: !2850)
!2856 = !DILocation(line: 331, column: 11, scope: !975, inlinedAt: !2855, atomGroup: 1, atomRank: 2)
!2857 = !DILocation(line: 331, column: 11, scope: !975, inlinedAt: !2855, atomGroup: 1, atomRank: 1)
!2858 = !DILocation(line: 0, scope: !975, inlinedAt: !2855)
!2859 = !DILocation(line: 336, column: 8, scope: !965, inlinedAt: !2855)
!2860 = !DILocation(line: 336, column: 14, scope: !965, inlinedAt: !2855)
!2861 = !DILocation(line: 336, column: 14, scope: !965, inlinedAt: !2855, atomGroup: 4, atomRank: 1)
!2862 = !DILocation(line: 337, column: 8, scope: !965, inlinedAt: !2855)
!2863 = !DILocation(line: 337, column: 15, scope: !965, inlinedAt: !2855)
!2864 = !DILocation(line: 337, column: 15, scope: !965, inlinedAt: !2855, atomGroup: 5, atomRank: 1)
!2865 = !DILocation(line: 1153, column: 9, scope: !2850)
!2866 = !DILocation(line: 1155, column: 1, scope: !2819, atomGroup: 10, atomRank: 1)
!2867 = distinct !DISubprogram(name: "EftLink_SetDelay", scope: !5, file: !5, line: 1158, type: !2608, scopeLine: 1158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2868, keyInstructions: true)
!2868 = !{!2869, !2870, !2871}
!2869 = !DILocalVariable(name: "task", arg: 1, scope: !2867, file: !5, line: 1158, type: !2494)
!2870 = !DILocalVariable(name: "v", arg: 2, scope: !2867, file: !5, line: 1158, type: !81)
!2871 = !DILocalVariable(name: "w", scope: !2867, file: !5, line: 1159, type: !2534)
!2872 = !DILocation(line: 0, scope: !2867)
!2873 = !DILocation(line: 1161, column: 9, scope: !2874)
!2874 = distinct !DILexicalBlock(scope: !2867, file: !5, line: 1161, column: 9)
!2875 = !DILocation(line: 1161, column: 18, scope: !2874, atomGroup: 1, atomRank: 2)
!2876 = !DILocation(line: 1161, column: 18, scope: !2874, atomGroup: 1, atomRank: 1)
!2877 = !DILocation(line: 1167, column: 15, scope: !2878)
!2878 = distinct !DILexicalBlock(scope: !2867, file: !5, line: 1167, column: 9)
!2879 = !DILocation(line: 1167, column: 9, scope: !2878)
!2880 = !DILocation(line: 1167, column: 22, scope: !2878, atomGroup: 5, atomRank: 2)
!2881 = !DILocation(line: 1167, column: 22, scope: !2878, atomGroup: 5, atomRank: 1)
!2882 = !DILocation(line: 1170, column: 15, scope: !2867)
!2883 = !DILocation(line: 1170, column: 15, scope: !2867, atomGroup: 7, atomRank: 2)
!2884 = !DILocation(line: 1171, column: 11, scope: !2885, atomGroup: 8, atomRank: 2)
!2885 = distinct !DILexicalBlock(scope: !2867, file: !5, line: 1171, column: 9)
!2886 = !DILocation(line: 1171, column: 11, scope: !2885, atomGroup: 8, atomRank: 1)
!2887 = !DILocation(line: 1174, column: 12, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2867, file: !5, line: 1174, column: 9)
!2889 = !DILocation(line: 1174, column: 18, scope: !2888)
!2890 = !DILocation(line: 1174, column: 18, scope: !2888, atomGroup: 10, atomRank: 2)
!2891 = !DILocation(line: 1174, column: 18, scope: !2888, atomGroup: 10, atomRank: 1)
!2892 = !DILocation(line: 1175, column: 20, scope: !2893)
!2893 = distinct !DILexicalBlock(scope: !2888, file: !5, line: 1174, column: 23)
!2894 = !DILocation(line: 1175, column: 27, scope: !2893, atomGroup: 11, atomRank: 2)
!2895 = !DILocation(line: 1175, column: 12, scope: !2893)
!2896 = !DILocation(line: 1175, column: 18, scope: !2893, atomGroup: 11, atomRank: 1)
!2897 = !DILocation(line: 1176, column: 5, scope: !2893)
!2898 = !DILocation(line: 1177, column: 1, scope: !2867, atomGroup: 12, atomRank: 1)
!2899 = distinct !DISubprogram(name: "EftLink_SetStopDelay", scope: !5, file: !5, line: 1180, type: !2608, scopeLine: 1180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2900, keyInstructions: true)
!2900 = !{!2901, !2902, !2903}
!2901 = !DILocalVariable(name: "task", arg: 1, scope: !2899, file: !5, line: 1180, type: !2494)
!2902 = !DILocalVariable(name: "v", arg: 2, scope: !2899, file: !5, line: 1180, type: !81)
!2903 = !DILocalVariable(name: "w", scope: !2899, file: !5, line: 1181, type: !2534)
!2904 = !DILocation(line: 0, scope: !2899)
!2905 = !DILocation(line: 1183, column: 9, scope: !2906)
!2906 = distinct !DILexicalBlock(scope: !2899, file: !5, line: 1183, column: 9)
!2907 = !DILocation(line: 1183, column: 18, scope: !2906, atomGroup: 1, atomRank: 2)
!2908 = !DILocation(line: 1183, column: 18, scope: !2906, atomGroup: 1, atomRank: 1)
!2909 = !DILocation(line: 1189, column: 15, scope: !2910)
!2910 = distinct !DILexicalBlock(scope: !2899, file: !5, line: 1189, column: 9)
!2911 = !DILocation(line: 1189, column: 9, scope: !2910)
!2912 = !DILocation(line: 1189, column: 22, scope: !2910, atomGroup: 5, atomRank: 2)
!2913 = !DILocation(line: 1189, column: 22, scope: !2910, atomGroup: 5, atomRank: 1)
!2914 = !DILocation(line: 1192, column: 15, scope: !2899)
!2915 = !DILocation(line: 1192, column: 15, scope: !2899, atomGroup: 7, atomRank: 2)
!2916 = !DILocation(line: 1193, column: 11, scope: !2917, atomGroup: 8, atomRank: 2)
!2917 = distinct !DILexicalBlock(scope: !2899, file: !5, line: 1193, column: 9)
!2918 = !DILocation(line: 1193, column: 11, scope: !2917, atomGroup: 8, atomRank: 1)
!2919 = !DILocation(line: 1196, column: 12, scope: !2920)
!2920 = distinct !DILexicalBlock(scope: !2899, file: !5, line: 1196, column: 9)
!2921 = !DILocation(line: 1196, column: 18, scope: !2920)
!2922 = !DILocation(line: 1196, column: 18, scope: !2920, atomGroup: 10, atomRank: 2)
!2923 = !DILocation(line: 1196, column: 18, scope: !2920, atomGroup: 10, atomRank: 1)
!2924 = !DILocation(line: 1197, column: 24, scope: !2925, atomGroup: 11, atomRank: 2)
!2925 = distinct !DILexicalBlock(scope: !2920, file: !5, line: 1196, column: 23)
!2926 = !DILocation(line: 1197, column: 12, scope: !2925)
!2927 = !DILocation(line: 1197, column: 22, scope: !2925, atomGroup: 11, atomRank: 1)
!2928 = !DILocation(line: 1198, column: 5, scope: !2925)
!2929 = !DILocation(line: 1199, column: 1, scope: !2899, atomGroup: 12, atomRank: 1)
!2930 = distinct !DISubprogram(name: "EftLink_SetFlag200", scope: !5, file: !5, line: 1202, type: !2931, scopeLine: 1202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2933, keyInstructions: true)
!2931 = !DISubroutineType(types: !2932)
!2932 = !{!81, !2494}
!2933 = !{!2934, !2935}
!2934 = !DILocalVariable(name: "task", arg: 1, scope: !2930, file: !5, line: 1202, type: !2494)
!2935 = !DILocalVariable(name: "w", scope: !2930, file: !5, line: 1203, type: !2534)
!2936 = !DILocation(line: 0, scope: !2930)
!2937 = !DILocation(line: 1205, column: 9, scope: !2938)
!2938 = distinct !DILexicalBlock(scope: !2930, file: !5, line: 1205, column: 9)
!2939 = !DILocation(line: 1205, column: 18, scope: !2938, atomGroup: 1, atomRank: 2)
!2940 = !DILocation(line: 1205, column: 18, scope: !2938, atomGroup: 1, atomRank: 1)
!2941 = !DILocation(line: 1211, column: 15, scope: !2942)
!2942 = distinct !DILexicalBlock(scope: !2930, file: !5, line: 1211, column: 9)
!2943 = !DILocation(line: 1211, column: 9, scope: !2942)
!2944 = !DILocation(line: 1211, column: 22, scope: !2942, atomGroup: 5, atomRank: 2)
!2945 = !DILocation(line: 1211, column: 22, scope: !2942, atomGroup: 5, atomRank: 1)
!2946 = !DILocation(line: 1214, column: 15, scope: !2930)
!2947 = !DILocation(line: 1214, column: 15, scope: !2930, atomGroup: 7, atomRank: 2)
!2948 = !DILocation(line: 1215, column: 11, scope: !2949, atomGroup: 8, atomRank: 2)
!2949 = distinct !DILexicalBlock(scope: !2930, file: !5, line: 1215, column: 9)
!2950 = !DILocation(line: 1215, column: 11, scope: !2949, atomGroup: 8, atomRank: 1)
!2951 = !DILocation(line: 1218, column: 12, scope: !2952)
!2952 = distinct !DILexicalBlock(scope: !2930, file: !5, line: 1218, column: 9)
!2953 = !DILocation(line: 1218, column: 18, scope: !2952)
!2954 = !DILocation(line: 1218, column: 18, scope: !2952, atomGroup: 10, atomRank: 2)
!2955 = !DILocation(line: 1218, column: 18, scope: !2952, atomGroup: 10, atomRank: 1)
!2956 = !DILocation(line: 1219, column: 18, scope: !2957, atomGroup: 11, atomRank: 2)
!2957 = distinct !DILexicalBlock(scope: !2952, file: !5, line: 1218, column: 23)
!2958 = !DILocation(line: 1219, column: 18, scope: !2957, atomGroup: 11, atomRank: 1)
!2959 = !DILocation(line: 1220, column: 5, scope: !2957)
!2960 = !DILocation(line: 1222, column: 1, scope: !2930, atomGroup: 13, atomRank: 1)
!2961 = distinct !DISubprogram(name: "EftLink_SetType", scope: !5, file: !5, line: 1225, type: !2962, scopeLine: 1225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2964, keyInstructions: true)
!2962 = !DISubroutineType(types: !2963)
!2963 = !{!81, !2494, !81}
!2964 = !{!2965, !2966, !2967}
!2965 = !DILocalVariable(name: "task", arg: 1, scope: !2961, file: !5, line: 1225, type: !2494)
!2966 = !DILocalVariable(name: "v", arg: 2, scope: !2961, file: !5, line: 1225, type: !81)
!2967 = !DILocalVariable(name: "w", scope: !2961, file: !5, line: 1226, type: !2534)
!2968 = !DILocation(line: 0, scope: !2961)
!2969 = !DILocation(line: 1228, column: 9, scope: !2970)
!2970 = distinct !DILexicalBlock(scope: !2961, file: !5, line: 1228, column: 9)
!2971 = !DILocation(line: 1228, column: 18, scope: !2970, atomGroup: 1, atomRank: 2)
!2972 = !DILocation(line: 1228, column: 18, scope: !2970, atomGroup: 1, atomRank: 1)
!2973 = !DILocation(line: 1234, column: 15, scope: !2974)
!2974 = distinct !DILexicalBlock(scope: !2961, file: !5, line: 1234, column: 9)
!2975 = !DILocation(line: 1234, column: 9, scope: !2974)
!2976 = !DILocation(line: 1234, column: 22, scope: !2974, atomGroup: 5, atomRank: 2)
!2977 = !DILocation(line: 1234, column: 22, scope: !2974, atomGroup: 5, atomRank: 1)
!2978 = !DILocation(line: 1237, column: 15, scope: !2961)
!2979 = !DILocation(line: 1237, column: 15, scope: !2961, atomGroup: 7, atomRank: 2)
!2980 = !DILocation(line: 1238, column: 11, scope: !2981, atomGroup: 8, atomRank: 2)
!2981 = distinct !DILexicalBlock(scope: !2961, file: !5, line: 1238, column: 9)
!2982 = !DILocation(line: 1238, column: 11, scope: !2981, atomGroup: 8, atomRank: 1)
!2983 = !DILocation(line: 1241, column: 12, scope: !2984)
!2984 = distinct !DILexicalBlock(scope: !2961, file: !5, line: 1241, column: 9)
!2985 = !DILocation(line: 1241, column: 18, scope: !2984)
!2986 = !DILocation(line: 1241, column: 18, scope: !2984, atomGroup: 10, atomRank: 2)
!2987 = !DILocation(line: 1241, column: 18, scope: !2984, atomGroup: 10, atomRank: 1)
!2988 = !DILocation(line: 1242, column: 12, scope: !2989)
!2989 = distinct !DILexicalBlock(scope: !2984, file: !5, line: 1241, column: 23)
!2990 = !DILocation(line: 1242, column: 17, scope: !2989, atomGroup: 11, atomRank: 1)
!2991 = !DILocation(line: 1243, column: 5, scope: !2989)
!2992 = !DILocation(line: 1245, column: 1, scope: !2961, atomGroup: 13, atomRank: 1)
!2993 = distinct !DISubprogram(name: "EftLink_IsAlive", scope: !5, file: !5, line: 1248, type: !2931, scopeLine: 1248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2994, keyInstructions: true)
!2994 = !{!2995, !2996}
!2995 = !DILocalVariable(name: "task", arg: 1, scope: !2993, file: !5, line: 1248, type: !2494)
!2996 = !DILocalVariable(name: "w", scope: !2993, file: !5, line: 1249, type: !2534)
!2997 = !DILocation(line: 0, scope: !2993)
!2998 = !DILocation(line: 1251, column: 9, scope: !2999)
!2999 = distinct !DILexicalBlock(scope: !2993, file: !5, line: 1251, column: 9)
!3000 = !DILocation(line: 1251, column: 18, scope: !2999, atomGroup: 1, atomRank: 2)
!3001 = !DILocation(line: 1251, column: 18, scope: !2999, atomGroup: 1, atomRank: 1)
!3002 = !DILocation(line: 1257, column: 15, scope: !3003)
!3003 = distinct !DILexicalBlock(scope: !2993, file: !5, line: 1257, column: 9)
!3004 = !DILocation(line: 1257, column: 9, scope: !3003)
!3005 = !DILocation(line: 1257, column: 22, scope: !3003, atomGroup: 5, atomRank: 2)
!3006 = !DILocation(line: 1257, column: 22, scope: !3003, atomGroup: 5, atomRank: 1)
!3007 = !DILocation(line: 1260, column: 15, scope: !2993)
!3008 = !DILocation(line: 1260, column: 15, scope: !2993, atomGroup: 7, atomRank: 2)
!3009 = !DILocation(line: 1261, column: 11, scope: !3010, atomGroup: 8, atomRank: 2)
!3010 = distinct !DILexicalBlock(scope: !2993, file: !5, line: 1261, column: 9)
!3011 = !DILocation(line: 1261, column: 11, scope: !3010, atomGroup: 8, atomRank: 1)
!3012 = !DILocation(line: 1264, column: 12, scope: !3013)
!3013 = distinct !DILexicalBlock(scope: !2993, file: !5, line: 1264, column: 9)
!3014 = !DILocation(line: 1264, column: 18, scope: !3013)
!3015 = !DILocation(line: 1268, column: 1, scope: !2993, atomGroup: 13, atomRank: 1)
!3016 = distinct !DISubprogram(name: "EftPart10Mgr_Init", scope: !5, file: !5, line: 1341, type: !2529, scopeLine: 1341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3017, keyInstructions: true)
!3017 = !{!3018, !3019, !3021}
!3018 = !DILocalVariable(name: "task", arg: 1, scope: !3016, file: !5, line: 1341, type: !2494)
!3019 = !DILocalVariable(name: "__r2l6", scope: !3020, file: !5, line: 1342, type: !18)
!3020 = distinct !DILexicalBlock(scope: !3016, file: !5, line: 1342, column: 22)
!3021 = !DILocalVariable(name: "__r2l7", scope: !3020, file: !5, line: 1342, type: !81)
!3022 = !DILocation(line: 0, scope: !3016)
!3023 = !DILocation(line: 0, scope: !3020)
!3024 = !DILocation(line: 1342, column: 91, scope: !3020, atomGroup: 3, atomRank: 2)
!3025 = !DILocation(line: 1342, column: 114, scope: !3020, atomGroup: 1, atomRank: 2)
!3026 = !DILocation(line: 1342, column: 21, scope: !3016, atomGroup: 1, atomRank: 2)
!3027 = !DILocation(line: 1342, column: 19, scope: !3016, atomGroup: 1, atomRank: 1)
!3028 = !DILocation(line: 1343, column: 5, scope: !3016)
!3029 = !DILocation(line: 1344, column: 27, scope: !3016, atomGroup: 4, atomRank: 3)
!3030 = !DILocation(line: 1344, column: 27, scope: !3016, atomGroup: 4, atomRank: 2)
!3031 = !DILocation(line: 1344, column: 5, scope: !3016)
!3032 = !DILocation(line: 1344, column: 25, scope: !3016, atomGroup: 4, atomRank: 1)
!3033 = !DILocation(line: 1345, column: 24, scope: !3016)
!3034 = !DILocation(line: 1345, column: 39, scope: !3016)
!3035 = !DILocation(line: 1345, column: 23, scope: !3016)
!3036 = !DILocation(line: 1345, column: 5, scope: !3016)
!3037 = !DILocation(line: 1346, column: 1, scope: !3016, atomGroup: 5, atomRank: 1)
!3038 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !5, file: !5, line: 1290, type: !1514, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3039 = !DISubprogram(name: "BtlPool_Alloc", scope: !5, file: !5, line: 1291, type: !3040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3040 = !DISubroutineType(types: !3041)
!3041 = !{!2527, !81, !81}
!3042 = !DISubprogram(name: "memset", scope: !5, file: !5, line: 24, type: !3043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3043 = !DISubroutineType(types: !3044)
!3044 = !{!2527, !2527, !81, !9}
!3045 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !5, file: !5, line: 1293, type: !3046, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3046 = !DISubroutineType(types: !3047)
!3047 = !{!2527, !2494, !81, !81}
!3048 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !5, file: !5, line: 1294, type: !3049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3049 = !DISubroutineType(types: !3050)
!3050 = !{null, !2159}
!3051 = distinct !DISubprogram(name: "EftPart10Mgr_Update", scope: !5, file: !5, line: 1349, type: !2529, scopeLine: 1349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3052, keyInstructions: true)
!3052 = !{!3053}
!3053 = !DILocalVariable(name: "task", arg: 1, scope: !3051, file: !5, line: 1349, type: !2494)
!3054 = !DILocation(line: 0, scope: !3051)
!3055 = !DILocation(line: 1350, column: 1, scope: !3051, atomGroup: 1, atomRank: 1)
!3056 = distinct !DISubprogram(name: "EftPart10Mgr_Reset", scope: !5, file: !5, line: 1353, type: !2529, scopeLine: 1353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3057, keyInstructions: true)
!3057 = !{!3058}
!3058 = !DILocalVariable(name: "task", arg: 1, scope: !3056, file: !5, line: 1353, type: !2494)
!3059 = !DILocation(line: 0, scope: !3056)
!3060 = !DILocation(line: 1354, column: 1, scope: !3056, atomGroup: 1, atomRank: 1)
!3061 = distinct !DISubprogram(name: "EftPart10Mgr_Term", scope: !5, file: !5, line: 1357, type: !2529, scopeLine: 1357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3062, keyInstructions: true)
!3062 = !{!3063, !3064, !3134}
!3063 = !DILocalVariable(name: "task", arg: 1, scope: !3061, file: !5, line: 1357, type: !2494)
!3064 = !DILocalVariable(name: "__r2l8", scope: !3065, file: !5, line: 1358, type: !3066)
!3065 = distinct !DILexicalBlock(scope: !3061, file: !5, line: 1358, column: 6)
!3066 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3067, size: 32)
!3067 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Mgr", file: !119, line: 388, baseType: !3068)
!3068 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Mgr", file: !119, line: 379, size: 427904, elements: !3069)
!3069 = !{!3070, !3071, !3126, !3127, !3129, !3130, !3131, !3133}
!3070 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !3068, file: !119, line: 380, baseType: !2505, size: 32)
!3071 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !3068, file: !119, line: 381, baseType: !3072, size: 24000, offset: 32)
!3072 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3073, size: 24000, elements: !3124)
!3073 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Grp", file: !119, line: 336, baseType: !3074)
!3074 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Grp", file: !119, line: 330, size: 160, elements: !3075)
!3075 = !{!3076, !3077, !3120, !3121, !3123}
!3076 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3074, file: !119, line: 331, baseType: !81, size: 32)
!3077 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !3074, file: !119, line: 332, baseType: !3078, size: 32, offset: 32)
!3078 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3079, size: 32)
!3079 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Ptcl", file: !119, line: 328, baseType: !3080)
!3080 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Ptcl", file: !119, line: 290, size: 2688, elements: !3081)
!3081 = !{!3082, !3083, !3084, !3085, !3086, !3087, !3088, !3089, !3090, !3091, !3092, !3093, !3094, !3095, !3096, !3097, !3098, !3099, !3100, !3101, !3102, !3103, !3104, !3105, !3106, !3107, !3108, !3109, !3110, !3111, !3112, !3113, !3114, !3115, !3116, !3118, !3119}
!3082 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3080, file: !119, line: 291, baseType: !57, size: 128)
!3083 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !3080, file: !119, line: 292, baseType: !57, size: 128, offset: 128)
!3084 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !3080, file: !119, line: 293, baseType: !57, size: 128, offset: 256)
!3085 = !DIDerivedType(tag: DW_TAG_member, name: "col0", scope: !3080, file: !119, line: 294, baseType: !57, size: 128, offset: 384)
!3086 = !DIDerivedType(tag: DW_TAG_member, name: "colDelta", scope: !3080, file: !119, line: 295, baseType: !57, size: 128, offset: 512)
!3087 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !3080, file: !119, line: 296, baseType: !57, size: 128, offset: 640)
!3088 = !DIDerivedType(tag: DW_TAG_member, name: "corner", scope: !3080, file: !119, line: 297, baseType: !147, size: 512, offset: 768)
!3089 = !DIDerivedType(tag: DW_TAG_member, name: "uv0", scope: !3080, file: !119, line: 298, baseType: !57, size: 128, offset: 1280)
!3090 = !DIDerivedType(tag: DW_TAG_member, name: "uv1", scope: !3080, file: !119, line: 299, baseType: !57, size: 128, offset: 1408)
!3091 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !3080, file: !119, line: 300, baseType: !37, size: 32, offset: 1536)
!3092 = !DIDerivedType(tag: DW_TAG_member, name: "distVel", scope: !3080, file: !119, line: 301, baseType: !37, size: 32, offset: 1568)
!3093 = !DIDerivedType(tag: DW_TAG_member, name: "ang", scope: !3080, file: !119, line: 302, baseType: !539, size: 96, offset: 1600)
!3094 = !DIDerivedType(tag: DW_TAG_member, name: "angVel", scope: !3080, file: !119, line: 303, baseType: !539, size: 96, offset: 1696)
!3095 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3080, file: !119, line: 304, baseType: !37, size: 32, offset: 1792)
!3096 = !DIDerivedType(tag: DW_TAG_member, name: "sizeVel0", scope: !3080, file: !119, line: 305, baseType: !37, size: 32, offset: 1824)
!3097 = !DIDerivedType(tag: DW_TAG_member, name: "sizeVel1", scope: !3080, file: !119, line: 306, baseType: !37, size: 32, offset: 1856)
!3098 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !3080, file: !119, line: 307, baseType: !37, size: 32, offset: 1888)
!3099 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !3080, file: !119, line: 308, baseType: !37, size: 32, offset: 1920)
!3100 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3080, file: !119, line: 309, baseType: !37, size: 32, offset: 1952)
!3101 = !DIDerivedType(tag: DW_TAG_member, name: "pulse0", scope: !3080, file: !119, line: 310, baseType: !37, size: 32, offset: 1984)
!3102 = !DIDerivedType(tag: DW_TAG_member, name: "pulseT", scope: !3080, file: !119, line: 311, baseType: !37, size: 32, offset: 2016)
!3103 = !DIDerivedType(tag: DW_TAG_member, name: "pulseTime", scope: !3080, file: !119, line: 312, baseType: !37, size: 32, offset: 2048)
!3104 = !DIDerivedType(tag: DW_TAG_member, name: "mulD", scope: !3080, file: !119, line: 313, baseType: !539, size: 96, offset: 2080)
!3105 = !DIDerivedType(tag: DW_TAG_member, name: "mul0", scope: !3080, file: !119, line: 314, baseType: !539, size: 96, offset: 2176)
!3106 = !DIDerivedType(tag: DW_TAG_member, name: "mulT", scope: !3080, file: !119, line: 315, baseType: !37, size: 32, offset: 2272)
!3107 = !DIDerivedType(tag: DW_TAG_member, name: "mulTime", scope: !3080, file: !119, line: 316, baseType: !37, size: 32, offset: 2304)
!3108 = !DIDerivedType(tag: DW_TAG_member, name: "fadeT", scope: !3080, file: !119, line: 317, baseType: !37, size: 32, offset: 2336)
!3109 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !3080, file: !119, line: 318, baseType: !37, size: 32, offset: 2368)
!3110 = !DIDerivedType(tag: DW_TAG_member, name: "pulseD", scope: !3080, file: !119, line: 319, baseType: !37, size: 32, offset: 2400)
!3111 = !DIDerivedType(tag: DW_TAG_member, name: "texFrame", scope: !3080, file: !119, line: 320, baseType: !37, size: 32, offset: 2432)
!3112 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !3080, file: !119, line: 321, baseType: !37, size: 32, offset: 2464)
!3113 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3080, file: !119, line: 322, baseType: !37, size: 32, offset: 2496)
!3114 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !3080, file: !119, line: 323, baseType: !37, size: 32, offset: 2528)
!3115 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3080, file: !119, line: 324, baseType: !81, size: 32, offset: 2560)
!3116 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3080, file: !119, line: 325, baseType: !3117, size: 32, offset: 2592)
!3117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3080, size: 32)
!3118 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3080, file: !119, line: 326, baseType: !3117, size: 32, offset: 2624)
!3119 = !DIDerivedType(tag: DW_TAG_member, name: "pad14C", scope: !3080, file: !119, line: 327, baseType: !81, size: 32, offset: 2656)
!3120 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !3074, file: !119, line: 333, baseType: !3078, size: 32, offset: 64)
!3121 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !3074, file: !119, line: 334, baseType: !3122, size: 32, offset: 96)
!3122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3074, size: 32)
!3123 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3074, file: !119, line: 335, baseType: !3122, size: 32, offset: 128)
!3124 = !{!3125}
!3125 = !DISubrange(count: 150)
!3126 = !DIDerivedType(tag: DW_TAG_member, name: "padBBC", scope: !3068, file: !119, line: 382, baseType: !81, size: 32, offset: 24032)
!3127 = !DIDerivedType(tag: DW_TAG_member, name: "ptcl", scope: !3068, file: !119, line: 383, baseType: !3128, size: 403200, offset: 24064)
!3128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3079, size: 403200, elements: !3124)
!3129 = !DIDerivedType(tag: DW_TAG_member, name: "grpNext", scope: !3068, file: !119, line: 384, baseType: !81, size: 32, offset: 427264)
!3130 = !DIDerivedType(tag: DW_TAG_member, name: "ptclNext", scope: !3068, file: !119, line: 385, baseType: !81, size: 32, offset: 427296)
!3131 = !DIDerivedType(tag: DW_TAG_member, name: "padD0A8", scope: !3068, file: !119, line: 386, baseType: !3132, size: 64, offset: 427328)
!3132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 64, elements: !79)
!3133 = !DIDerivedType(tag: DW_TAG_member, name: "camMtx", scope: !3068, file: !119, line: 387, baseType: !2072, size: 512, offset: 427392)
!3134 = !DILocalVariable(name: "__r2l9", scope: !3065, file: !5, line: 1358, type: !81)
!3135 = !DILocation(line: 0, scope: !3061)
!3136 = !DILocation(line: 1358, column: 30, scope: !3065, atomGroup: 1, atomRank: 2)
!3137 = !DILocation(line: 0, scope: !3065)
!3138 = !DILocation(line: 1358, column: 68, scope: !3065, atomGroup: 2, atomRank: 2)
!3139 = !DILocation(line: 1358, column: 112, scope: !3065)
!3140 = !DILocation(line: 1358, column: 91, scope: !3065)
!3141 = !DILocation(line: 1359, column: 19, scope: !3061, atomGroup: 3, atomRank: 1)
!3142 = !DILocation(line: 1360, column: 1, scope: !3061, atomGroup: 4, atomRank: 1)
!3143 = !DISubprogram(name: "BtlPool_Free", scope: !5, file: !5, line: 1292, type: !3144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3144 = !DISubroutineType(types: !3145)
!3145 = !{null, !81, !2527}
!3146 = distinct !DISubprogram(name: "EftPart10_Init", scope: !5, file: !5, line: 1364, type: !3147, scopeLine: 1364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3196, keyInstructions: true)
!3147 = !DISubroutineType(types: !3148)
!3148 = !{null, !2494, !3149}
!3149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3150, size: 64)
!3150 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Arg", file: !119, line: 288, baseType: !3151)
!3151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Arg", file: !119, line: 275, size: 640, align: 64, elements: !3152)
!3152 = !{!3153, !3185, !3186, !3187, !3188, !3189, !3190, !3191, !3192, !3193, !3194, !3195}
!3153 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !3151, file: !119, line: 276, baseType: !3154, size: 32)
!3154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3155, size: 32)
!3155 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10Def", file: !119, line: 273, baseType: !3156)
!3156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10Def", file: !119, line: 254, size: 4224, elements: !3157)
!3157 = !{!3158, !3162, !3163, !3167, !3168, !3172, !3173, !3174, !3175, !3176, !3177, !3178, !3179, !3180, !3181, !3182, !3183, !3184}
!3158 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3156, file: !119, line: 255, baseType: !3159, size: 3072)
!3159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 3072, elements: !3160)
!3160 = !{!3161}
!3161 = !DISubrange(count: 384)
!3162 = !DIDerivedType(tag: DW_TAG_member, name: "twistStep", scope: !3156, file: !119, line: 256, baseType: !37, size: 32, offset: 3072)
!3163 = !DIDerivedType(tag: DW_TAG_member, name: "unk184", scope: !3156, file: !119, line: 257, baseType: !3164, size: 576, offset: 3104)
!3164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 576, elements: !3165)
!3165 = !{!3166}
!3166 = !DISubrange(count: 72)
!3167 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3156, file: !119, line: 258, baseType: !37, size: 32, offset: 3680)
!3168 = !DIDerivedType(tag: DW_TAG_member, name: "unk1D0", scope: !3156, file: !119, line: 259, baseType: !3169, size: 192, offset: 3712)
!3169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 192, elements: !3170)
!3170 = !{!3171}
!3171 = !DISubrange(count: 24)
!3172 = !DIDerivedType(tag: DW_TAG_member, name: "fadeIn", scope: !3156, file: !119, line: 260, baseType: !37, size: 32, offset: 3904)
!3173 = !DIDerivedType(tag: DW_TAG_member, name: "fadeOut", scope: !3156, file: !119, line: 261, baseType: !37, size: 32, offset: 3936)
!3174 = !DIDerivedType(tag: DW_TAG_member, name: "sizeSplit", scope: !3156, file: !119, line: 262, baseType: !37, size: 32, offset: 3968)
!3175 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3156, file: !119, line: 263, baseType: !81, size: 32, offset: 4000)
!3176 = !DIDerivedType(tag: DW_TAG_member, name: "cols", scope: !3156, file: !119, line: 264, baseType: !31, size: 8, offset: 4032)
!3177 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !3156, file: !119, line: 265, baseType: !31, size: 8, offset: 4040)
!3178 = !DIDerivedType(tag: DW_TAG_member, name: "texStep", scope: !3156, file: !119, line: 266, baseType: !31, size: 8, offset: 4048)
!3179 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !3156, file: !119, line: 267, baseType: !31, size: 8, offset: 4056)
!3180 = !DIDerivedType(tag: DW_TAG_member, name: "ringFrom", scope: !3156, file: !119, line: 268, baseType: !37, size: 32, offset: 4064)
!3181 = !DIDerivedType(tag: DW_TAG_member, name: "ringTo", scope: !3156, file: !119, line: 269, baseType: !37, size: 32, offset: 4096)
!3182 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !3156, file: !119, line: 270, baseType: !37, size: 32, offset: 4128)
!3183 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !3156, file: !119, line: 271, baseType: !37, size: 32, offset: 4160)
!3184 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !3156, file: !119, line: 272, baseType: !31, size: 8, offset: 4192)
!3185 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !3151, file: !119, line: 277, baseType: !2505, size: 32, offset: 32)
!3186 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3151, file: !119, line: 278, baseType: !597, size: 32, offset: 64)
!3187 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !3151, file: !119, line: 279, baseType: !81, size: 32, offset: 96)
!3188 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3151, file: !119, line: 280, baseType: !57, size: 128, offset: 128)
!3189 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !3151, file: !119, line: 281, baseType: !57, size: 128, offset: 256)
!3190 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3151, file: !119, line: 282, baseType: !37, size: 32, offset: 384)
!3191 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !3151, file: !119, line: 283, baseType: !37, size: 32, offset: 416)
!3192 = !DIDerivedType(tag: DW_TAG_member, name: "texSel", scope: !3151, file: !119, line: 284, baseType: !81, size: 32, offset: 448)
!3193 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !3151, file: !119, line: 285, baseType: !81, size: 32, offset: 480)
!3194 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3151, file: !119, line: 286, baseType: !81, size: 32, offset: 512)
!3195 = !DIDerivedType(tag: DW_TAG_member, name: "pad44", scope: !3151, file: !119, line: 287, baseType: !616, size: 96, offset: 544)
!3196 = !{!3197, !3198, !3199, !3259, !3260, !3261, !3262, !3263}
!3197 = !DILocalVariable(name: "task", arg: 1, scope: !3146, file: !5, line: 1364, type: !2494)
!3198 = !DILocalVariable(name: "arg", arg: 2, scope: !3146, file: !5, line: 1364, type: !3149)
!3199 = !DILocalVariable(name: "w", scope: !3146, file: !5, line: 1365, type: !3200)
!3200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3201, size: 32)
!3201 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftPart10", file: !119, line: 375, baseType: !3202)
!3202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftPart10", file: !119, line: 338, size: 7808, align: 64, elements: !3203)
!3203 = !{!3204, !3208, !3209, !3213, !3214, !3215, !3216, !3217, !3218, !3219, !3220, !3221, !3222, !3223, !3227, !3228, !3229, !3230, !3231, !3232, !3233, !3234, !3235, !3236, !3237, !3241, !3242, !3243, !3244, !3245, !3246, !3247, !3248, !3249, !3250, !3251, !3252, !3253, !3254, !3255, !3257, !3258}
!3204 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !3202, file: !119, line: 339, baseType: !3205, size: 384)
!3205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 384, elements: !3206)
!3206 = !{!3207}
!3207 = !DISubrange(count: 48)
!3208 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !3202, file: !119, line: 340, baseType: !3150, size: 640, align: 64, offset: 384)
!3209 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !3202, file: !119, line: 341, baseType: !3210, size: 896, offset: 1024)
!3210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 896, elements: !3211)
!3211 = !{!3212}
!3212 = !DISubrange(count: 112)
!3213 = !DIDerivedType(tag: DW_TAG_member, name: "angA", scope: !3202, file: !119, line: 342, baseType: !37, size: 32, offset: 1920)
!3214 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4", scope: !3202, file: !119, line: 342, baseType: !37, size: 32, offset: 1952)
!3215 = !DIDerivedType(tag: DW_TAG_member, name: "angARange", scope: !3202, file: !119, line: 343, baseType: !37, size: 32, offset: 1984)
!3216 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC", scope: !3202, file: !119, line: 343, baseType: !37, size: 32, offset: 2016)
!3217 = !DIDerivedType(tag: DW_TAG_member, name: "angB", scope: !3202, file: !119, line: 344, baseType: !37, size: 32, offset: 2048)
!3218 = !DIDerivedType(tag: DW_TAG_member, name: "unk104", scope: !3202, file: !119, line: 344, baseType: !37, size: 32, offset: 2080)
!3219 = !DIDerivedType(tag: DW_TAG_member, name: "angBRange", scope: !3202, file: !119, line: 345, baseType: !37, size: 32, offset: 2112)
!3220 = !DIDerivedType(tag: DW_TAG_member, name: "unk10C", scope: !3202, file: !119, line: 345, baseType: !37, size: 32, offset: 2144)
!3221 = !DIDerivedType(tag: DW_TAG_member, name: "unk110", scope: !3202, file: !119, line: 346, baseType: !3210, size: 896, offset: 2176)
!3222 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !3202, file: !119, line: 347, baseType: !37, size: 32, offset: 3072)
!3223 = !DIDerivedType(tag: DW_TAG_member, name: "unk184", scope: !3202, file: !119, line: 348, baseType: !3224, size: 1568, offset: 3104)
!3224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 1568, elements: !3225)
!3225 = !{!3226}
!3226 = !DISubrange(count: 196)
!3227 = !DIDerivedType(tag: DW_TAG_member, name: "fade0", scope: !3202, file: !119, line: 349, baseType: !37, size: 32, offset: 4672)
!3228 = !DIDerivedType(tag: DW_TAG_member, name: "unk24C", scope: !3202, file: !119, line: 349, baseType: !37, size: 32, offset: 4704)
!3229 = !DIDerivedType(tag: DW_TAG_member, name: "fade1", scope: !3202, file: !119, line: 350, baseType: !37, size: 32, offset: 4736)
!3230 = !DIDerivedType(tag: DW_TAG_member, name: "unk254", scope: !3202, file: !119, line: 350, baseType: !37, size: 32, offset: 4768)
!3231 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !3202, file: !119, line: 351, baseType: !37, size: 32, offset: 4800)
!3232 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !3202, file: !119, line: 352, baseType: !37, size: 32, offset: 4832)
!3233 = !DIDerivedType(tag: DW_TAG_member, name: "angA0", scope: !3202, file: !119, line: 353, baseType: !37, size: 32, offset: 4864)
!3234 = !DIDerivedType(tag: DW_TAG_member, name: "angB0", scope: !3202, file: !119, line: 354, baseType: !37, size: 32, offset: 4896)
!3235 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3202, file: !119, line: 355, baseType: !37, size: 32, offset: 4928)
!3236 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3202, file: !119, line: 356, baseType: !37, size: 32, offset: 4960)
!3237 = !DIDerivedType(tag: DW_TAG_member, name: "unk270", scope: !3202, file: !119, line: 357, baseType: !3238, size: 256, offset: 4992)
!3238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 256, elements: !3239)
!3239 = !{!3240}
!3240 = !DISubrange(count: 32)
!3241 = !DIDerivedType(tag: DW_TAG_member, name: "twist", scope: !3202, file: !119, line: 358, baseType: !37, size: 32, offset: 5248)
!3242 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !3202, file: !119, line: 359, baseType: !37, size: 32, offset: 5280)
!3243 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !3202, file: !119, line: 360, baseType: !37, size: 32, offset: 5312)
!3244 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !3202, file: !119, line: 361, baseType: !696, size: 2048, offset: 5344)
!3245 = !DIDerivedType(tag: DW_TAG_member, name: "texFrames", scope: !3202, file: !119, line: 362, baseType: !37, size: 32, offset: 7392)
!3246 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !3202, file: !119, line: 363, baseType: !37, size: 32, offset: 7424)
!3247 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !3202, file: !119, line: 364, baseType: !37, size: 32, offset: 7456)
!3248 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !3202, file: !119, line: 365, baseType: !37, size: 32, offset: 7488)
!3249 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !3202, file: !119, line: 366, baseType: !37, size: 32, offset: 7520)
!3250 = !DIDerivedType(tag: DW_TAG_member, name: "fadeTime", scope: !3202, file: !119, line: 367, baseType: !37, size: 32, offset: 7552)
!3251 = !DIDerivedType(tag: DW_TAG_member, name: "unk3B4", scope: !3202, file: !119, line: 368, baseType: !523, size: 64, offset: 7584)
!3252 = !DIDerivedType(tag: DW_TAG_member, name: "texIdx", scope: !3202, file: !119, line: 369, baseType: !31, size: 8, offset: 7648)
!3253 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !3202, file: !119, line: 370, baseType: !31, size: 8, offset: 7656)
!3254 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3202, file: !119, line: 371, baseType: !81, size: 32, offset: 7680)
!3255 = !DIDerivedType(tag: DW_TAG_member, name: "grpHead", scope: !3202, file: !119, line: 372, baseType: !3256, size: 32, offset: 7712)
!3256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3073, size: 32)
!3257 = !DIDerivedType(tag: DW_TAG_member, name: "grpTail", scope: !3202, file: !119, line: 373, baseType: !3256, size: 32, offset: 7744)
!3258 = !DIDerivedType(tag: DW_TAG_member, name: "pad3CC", scope: !3202, file: !119, line: 374, baseType: !81, size: 32, offset: 7776)
!3259 = !DILocalVariable(name: "def", scope: !3146, file: !5, line: 1366, type: !3154)
!3260 = !DILocalVariable(name: "step", scope: !3146, file: !5, line: 1367, type: !626)
!3261 = !DILocalVariable(name: "i", scope: !3146, file: !5, line: 1368, type: !81)
!3262 = !DILocalVariable(name: "j", scope: !3146, file: !5, line: 1369, type: !81)
!3263 = !DILocalVariable(name: "n", scope: !3146, file: !5, line: 1370, type: !81)
!3264 = distinct !DIAssignID()
!3265 = !DILocation(line: 0, scope: !3146)
!3266 = !DILocation(line: 1365, column: 42, scope: !3146)
!3267 = !DILocation(line: 1365, column: 42, scope: !3146, atomGroup: 1, atomRank: 2)
!3268 = !DILocation(line: 1366, column: 46, scope: !3146, atomGroup: 2, atomRank: 2)
!3269 = !DILocation(line: 1367, column: 5, scope: !3146)
!3270 = !DILocation(line: 1372, column: 12, scope: !3146)
!3271 = !DILocation(line: 1372, column: 5, scope: !3146)
!3272 = !DILocation(line: 1373, column: 8, scope: !3146)
!3273 = !DILocation(line: 1373, column: 14, scope: !3146, atomGroup: 3, atomRank: 1)
!3274 = !DILocation(line: 1374, column: 23, scope: !3146, atomGroup: 4, atomRank: 2)
!3275 = !DILocation(line: 1374, column: 16, scope: !3146, atomGroup: 4, atomRank: 1)
!3276 = !DILocation(line: 1375, column: 23, scope: !3146)
!3277 = !DILocation(line: 1375, column: 23, scope: !3146, atomGroup: 5, atomRank: 2)
!3278 = !DILocation(line: 1375, column: 12, scope: !3146)
!3279 = !DILocation(line: 1375, column: 16, scope: !3146, atomGroup: 5, atomRank: 1)
!3280 = !DILocation(line: 1376, column: 23, scope: !3146)
!3281 = !DILocation(line: 1376, column: 23, scope: !3146, atomGroup: 6, atomRank: 2)
!3282 = !DILocation(line: 1376, column: 12, scope: !3146)
!3283 = !DILocation(line: 1376, column: 16, scope: !3146, atomGroup: 6, atomRank: 1)
!3284 = !DILocation(line: 1377, column: 8, scope: !3146)
!3285 = !DILocation(line: 1377, column: 16, scope: !3146, atomGroup: 7, atomRank: 1)
!3286 = !DILocation(line: 1378, column: 8, scope: !3146)
!3287 = !DILocation(line: 1378, column: 16, scope: !3146, atomGroup: 8, atomRank: 1)
!3288 = !DILocation(line: 1379, column: 14, scope: !3289)
!3289 = distinct !DILexicalBlock(scope: !3146, file: !5, line: 1379, column: 9)
!3290 = !DILocation(line: 1379, column: 20, scope: !3289)
!3291 = !DILocation(line: 1379, column: 20, scope: !3289, atomGroup: 9, atomRank: 2)
!3292 = !DILocation(line: 1379, column: 20, scope: !3289, atomGroup: 9, atomRank: 1)
!3293 = !DILocation(line: 1380, column: 9, scope: !3294)
!3294 = distinct !DILexicalBlock(scope: !3289, file: !5, line: 1379, column: 28)
!3295 = !DILocation(line: 1381, column: 5, scope: !3294)
!3296 = !DILocation(line: 1382, column: 12, scope: !3297)
!3297 = distinct !DILexicalBlock(scope: !3289, file: !5, line: 1381, column: 12)
!3298 = !DILocation(line: 1382, column: 19, scope: !3297, atomGroup: 10, atomRank: 1)
!3299 = !DILocation(line: 1383, column: 12, scope: !3297)
!3300 = !DILocation(line: 1383, column: 18, scope: !3297, atomGroup: 11, atomRank: 1)
!3301 = !DILocation(line: 1384, column: 12, scope: !3297)
!3302 = !DILocation(line: 1384, column: 22, scope: !3297, atomGroup: 12, atomRank: 1)
!3303 = !DILocation(line: 1385, column: 25, scope: !3297)
!3304 = !DILocation(line: 1385, column: 25, scope: !3297, atomGroup: 13, atomRank: 2)
!3305 = !DILocation(line: 1385, column: 12, scope: !3297)
!3306 = !DILocation(line: 1385, column: 18, scope: !3297, atomGroup: 13, atomRank: 1)
!3307 = !DILocation(line: 1387, column: 14, scope: !3308)
!3308 = distinct !DILexicalBlock(scope: !3146, file: !5, line: 1387, column: 9)
!3309 = !DILocation(line: 1387, column: 20, scope: !3308)
!3310 = !DILocation(line: 1387, column: 20, scope: !3308, atomGroup: 14, atomRank: 2)
!3311 = !DILocation(line: 1387, column: 20, scope: !3308, atomGroup: 14, atomRank: 1)
!3312 = !DILocation(line: 1388, column: 9, scope: !3313)
!3313 = distinct !DILexicalBlock(scope: !3308, file: !5, line: 1387, column: 29)
!3314 = !DILocation(line: 1389, column: 12, scope: !3313)
!3315 = !DILocation(line: 1389, column: 18, scope: !3313)
!3316 = !DILocation(line: 1389, column: 18, scope: !3313, atomGroup: 15, atomRank: 2)
!3317 = !DILocation(line: 1389, column: 18, scope: !3313, atomGroup: 15, atomRank: 1)
!3318 = !DILocation(line: 1390, column: 5, scope: !3313)
!3319 = !DILocation(line: 1391, column: 9, scope: !3320)
!3320 = distinct !DILexicalBlock(scope: !3308, file: !5, line: 1390, column: 12)
!3321 = !DILocation(line: 1393, column: 5, scope: !3146)
!3322 = !DILocation(line: 1394, column: 14, scope: !3323)
!3323 = distinct !DILexicalBlock(scope: !3146, file: !5, line: 1394, column: 9)
!3324 = !DILocation(line: 1394, column: 19, scope: !3323, atomGroup: 16, atomRank: 2)
!3325 = !DILocation(line: 0, scope: !3323)
!3326 = !DILocation(line: 1394, column: 24, scope: !3323, atomGroup: 16, atomRank: 1)
!3327 = !DILocation(line: 1395, column: 24, scope: !3328)
!3328 = distinct !DILexicalBlock(scope: !3323, file: !5, line: 1394, column: 43)
!3329 = !DILocation(line: 1395, column: 41, scope: !3328)
!3330 = !DILocation(line: 1395, column: 36, scope: !3328)
!3331 = !DILocation(line: 1395, column: 34, scope: !3328, atomGroup: 18, atomRank: 3)
!3332 = !DILocation(line: 1395, column: 24, scope: !3328, atomGroup: 18, atomRank: 2)
!3333 = !DILocation(line: 1395, column: 12, scope: !3328)
!3334 = !DILocation(line: 1395, column: 22, scope: !3328, atomGroup: 18, atomRank: 1)
!3335 = !DILocation(line: 1396, column: 40, scope: !3328)
!3336 = !DILocation(line: 1396, column: 35, scope: !3328)
!3337 = !DILocation(line: 1396, column: 33, scope: !3328, atomGroup: 19, atomRank: 2)
!3338 = !DILocation(line: 1396, column: 17, scope: !3328, atomGroup: 19, atomRank: 1)
!3339 = distinct !DIAssignID()
!3340 = !DILocation(line: 1397, column: 40, scope: !3328)
!3341 = !DILocation(line: 1397, column: 35, scope: !3328)
!3342 = !DILocation(line: 1397, column: 33, scope: !3328, atomGroup: 20, atomRank: 2)
!3343 = !DILocation(line: 1397, column: 9, scope: !3328)
!3344 = !DILocation(line: 1397, column: 17, scope: !3328, atomGroup: 20, atomRank: 1)
!3345 = distinct !DIAssignID()
!3346 = !DILocation(line: 1399, column: 23, scope: !3347, atomGroup: 145, atomRank: 1)
!3347 = distinct !DILexicalBlock(scope: !3328, file: !5, line: 1399, column: 9)
!3348 = !DILocation(line: 1399, column: 9, scope: !3328, atomGroup: 146, atomRank: 1)
!3349 = !DILocation(line: 1400, column: 34, scope: !3350)
!3350 = distinct !DILexicalBlock(scope: !3351, file: !5, line: 1400, column: 13)
!3351 = distinct !DILexicalBlock(scope: !3347, file: !5, line: 1399, column: 41)
!3352 = !DILocation(line: 1400, column: 27, scope: !3350, atomGroup: 143, atomRank: 1)
!3353 = !DILocation(line: 1400, column: 13, scope: !3351, atomGroup: 144, atomRank: 1)
!3354 = !DILocation(line: 1401, column: 41, scope: !3355)
!3355 = distinct !DILexicalBlock(scope: !3350, file: !5, line: 1400, column: 45)
!3356 = !DILocation(line: 1401, column: 39, scope: !3355, atomGroup: 28, atomRank: 2)
!3357 = !DILocation(line: 1401, column: 17, scope: !3355)
!3358 = !DILocation(line: 1401, column: 29, scope: !3355, atomGroup: 28, atomRank: 1)
!3359 = !DILocation(line: 1402, column: 17, scope: !3355)
!3360 = !DILocation(line: 1402, column: 29, scope: !3355, atomGroup: 29, atomRank: 1)
!3361 = !DILocation(line: 1403, column: 39, scope: !3355)
!3362 = !DILocation(line: 1403, column: 43, scope: !3355, atomGroup: 30, atomRank: 2)
!3363 = !DILocation(line: 1403, column: 17, scope: !3355)
!3364 = !DILocation(line: 1403, column: 29, scope: !3355, atomGroup: 30, atomRank: 1)
!3365 = !DILocation(line: 1404, column: 17, scope: !3355)
!3366 = !DILocation(line: 1404, column: 29, scope: !3355, atomGroup: 31, atomRank: 1)
!3367 = !DILocation(line: 1405, column: 18, scope: !3355, atomGroup: 32, atomRank: 2)
!3368 = !DILocation(line: 1400, column: 41, scope: !3350, atomGroup: 33, atomRank: 2)
!3369 = !DILocation(line: 1400, column: 29, scope: !3350)
!3370 = !DILocation(line: 1400, column: 27, scope: !3350, atomGroup: 26, atomRank: 1)
!3371 = !DILocation(line: 1400, column: 13, scope: !3351, atomGroup: 27, atomRank: 1)
!3372 = distinct !{!3372, !3373, !3374}
!3373 = !DILocation(line: 1400, column: 13, scope: !3351)
!3374 = !DILocation(line: 1406, column: 13, scope: !3351)
!3375 = !DILocation(line: 1399, column: 30, scope: !3347)
!3376 = !DILocation(line: 1399, column: 37, scope: !3347, atomGroup: 35, atomRank: 2)
!3377 = !DILocation(line: 0, scope: !3328)
!3378 = !DILocation(line: 1399, column: 25, scope: !3347)
!3379 = !DILocation(line: 1399, column: 23, scope: !3347, atomGroup: 23, atomRank: 1)
!3380 = !DILocation(line: 1399, column: 9, scope: !3328, atomGroup: 24, atomRank: 1)
!3381 = distinct !{!3381, !3382, !3383}
!3382 = !DILocation(line: 1399, column: 9, scope: !3328)
!3383 = !DILocation(line: 1407, column: 9, scope: !3328)
!3384 = !DILocation(line: 1408, column: 12, scope: !3328)
!3385 = !DILocation(line: 1408, column: 18, scope: !3328)
!3386 = !DILocation(line: 1408, column: 18, scope: !3328, atomGroup: 37, atomRank: 2)
!3387 = !DILocation(line: 1408, column: 18, scope: !3328, atomGroup: 37, atomRank: 1)
!3388 = !DILocation(line: 1409, column: 5, scope: !3328)
!3389 = !DILocation(line: 1410, column: 39, scope: !3146)
!3390 = !DILocation(line: 1410, column: 45, scope: !3146)
!3391 = !DILocation(line: 1410, column: 16, scope: !3146, atomGroup: 38, atomRank: 2)
!3392 = !DILocation(line: 1410, column: 8, scope: !3146)
!3393 = !DILocation(line: 1410, column: 14, scope: !3146, atomGroup: 38, atomRank: 1)
!3394 = !DILocation(line: 1411, column: 37, scope: !3146)
!3395 = !DILocation(line: 1411, column: 41, scope: !3146)
!3396 = !DILocation(line: 1411, column: 14, scope: !3146, atomGroup: 39, atomRank: 2)
!3397 = !DILocation(line: 1411, column: 8, scope: !3146)
!3398 = !DILocation(line: 1411, column: 12, scope: !3146, atomGroup: 39, atomRank: 1)
!3399 = !DILocation(line: 1412, column: 35, scope: !3146)
!3400 = !DILocation(line: 1412, column: 28, scope: !3146)
!3401 = !DILocation(line: 1412, column: 47, scope: !3146)
!3402 = !DILocation(line: 1412, column: 5, scope: !3146)
!3403 = !DILocation(line: 1413, column: 8, scope: !3146)
!3404 = !DILocation(line: 1413, column: 14, scope: !3146)
!3405 = !DILocation(line: 1413, column: 14, scope: !3146, atomGroup: 40, atomRank: 2)
!3406 = !DILocation(line: 1413, column: 14, scope: !3146, atomGroup: 40, atomRank: 1)
!3407 = !DILocation(line: 1414, column: 1, scope: !3146)
!3408 = !DILocation(line: 1414, column: 1, scope: !3146, atomGroup: 41, atomRank: 1)
!3409 = !DISubprogram(name: "EftPart10_InitSpin", scope: !5, file: !5, line: 1301, type: !3410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3410 = !DISubroutineType(types: !3411)
!3411 = !{null, !3412}
!3412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3201, size: 64)
!3413 = !DISubprogram(name: "EftPart10_StartKeys", scope: !5, file: !5, line: 1302, type: !3410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3414 = !DISubprogram(name: "EftPart10_SetKey", scope: !5, file: !5, line: 1303, type: !3415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3415 = !DISubroutineType(types: !3416)
!3416 = !{null, !3412, !81}
!3417 = !DISubprogram(name: "EftPart10_SelectTex", scope: !5, file: !5, line: 1304, type: !3418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3418 = !DISubroutineType(types: !3419)
!3419 = !{null, !3412, !2822, !81, !81}
!3420 = distinct !DISubprogram(name: "EftPart10_Update", scope: !5, file: !5, line: 1419, type: !2529, scopeLine: 1419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3421, keyInstructions: true)
!3421 = !{!3422, !3423, !3424, !3426, !3427}
!3422 = !DILocalVariable(name: "task", arg: 1, scope: !3420, file: !5, line: 1419, type: !2494)
!3423 = !DILocalVariable(name: "w", scope: !3420, file: !5, line: 1420, type: !3200)
!3424 = !DILocalVariable(name: "arg", scope: !3420, file: !5, line: 1421, type: !3425)
!3425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3150, size: 32)
!3426 = !DILocalVariable(name: "def", scope: !3420, file: !5, line: 1422, type: !3154)
!3427 = !DILocalVariable(name: "alpha", scope: !3420, file: !5, line: 1423, type: !37)
!3428 = !DILocation(line: 0, scope: !3420)
!3429 = !DILocation(line: 1420, column: 42, scope: !3420)
!3430 = !DILocation(line: 1420, column: 42, scope: !3420, atomGroup: 1, atomRank: 2)
!3431 = !DILocation(line: 1421, column: 45, scope: !3420, atomGroup: 2, atomRank: 2)
!3432 = !DILocation(line: 1422, column: 46, scope: !3420, atomGroup: 3, atomRank: 2)
!3433 = !DILocation(line: 1425, column: 40, scope: !3434)
!3434 = distinct !DILexicalBlock(scope: !3420, file: !5, line: 1425, column: 9)
!3435 = !DILocation(line: 1425, column: 50, scope: !3434)
!3436 = !DILocation(line: 1425, column: 47, scope: !3434)
!3437 = !DILocation(line: 1425, column: 10, scope: !3434)
!3438 = !DILocation(line: 1425, column: 10, scope: !3434, atomGroup: 5, atomRank: 2)
!3439 = !DILocation(line: 1425, column: 9, scope: !3434, atomGroup: 5, atomRank: 1)
!3440 = !DILocation(line: 1426, column: 25, scope: !3441)
!3441 = distinct !DILexicalBlock(scope: !3442, file: !5, line: 1426, column: 13)
!3442 = distinct !DILexicalBlock(scope: !3434, file: !5, line: 1425, column: 57)
!3443 = !DILocation(line: 1426, column: 20, scope: !3441, atomGroup: 6, atomRank: 2)
!3444 = !DILocation(line: 1426, column: 20, scope: !3441, atomGroup: 6, atomRank: 1)
!3445 = !DILocation(line: 1427, column: 22, scope: !3446, atomGroup: 7, atomRank: 2)
!3446 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1426, column: 32)
!3447 = !DILocation(line: 1427, column: 22, scope: !3446, atomGroup: 7, atomRank: 1)
!3448 = !DILocation(line: 1428, column: 9, scope: !3446)
!3449 = !DILocation(line: 1429, column: 21, scope: !3450)
!3450 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1429, column: 17)
!3451 = distinct !DILexicalBlock(scope: !3441, file: !5, line: 1428, column: 16)
!3452 = !DILocation(line: 1429, column: 35, scope: !3450, atomGroup: 8, atomRank: 1)
!3453 = !DILocation(line: 1430, column: 28, scope: !3454)
!3454 = distinct !DILexicalBlock(scope: !3450, file: !5, line: 1429, column: 55)
!3455 = !DILocation(line: 1430, column: 38, scope: !3454)
!3456 = !DILocation(line: 1430, column: 33, scope: !3454, atomGroup: 10, atomRank: 2)
!3457 = !DILocation(line: 1431, column: 31, scope: !3458, atomGroup: 11, atomRank: 2)
!3458 = distinct !DILexicalBlock(scope: !3454, file: !5, line: 1431, column: 21)
!3459 = !DILocation(line: 1431, column: 21, scope: !3458, atomGroup: 11, atomRank: 1)
!3460 = !DILocation(line: 1432, column: 29, scope: !3461, atomGroup: 12, atomRank: 2)
!3461 = distinct !DILexicalBlock(scope: !3458, file: !5, line: 1431, column: 42)
!3462 = !DILocation(line: 1432, column: 29, scope: !3461, atomGroup: 12, atomRank: 1)
!3463 = !DILocation(line: 1433, column: 17, scope: !3461)
!3464 = !DILocation(line: 1434, column: 42, scope: !3465)
!3465 = distinct !DILexicalBlock(scope: !3458, file: !5, line: 1433, column: 24)
!3466 = !DILocation(line: 1434, column: 48, scope: !3465, atomGroup: 13, atomRank: 2)
!3467 = !DILocation(line: 1434, column: 30, scope: !3465, atomGroup: 13, atomRank: 1)
!3468 = !DILocation(line: 1437, column: 20, scope: !3469)
!3469 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1437, column: 17)
!3470 = !DILocation(line: 1437, column: 26, scope: !3469)
!3471 = !DILocation(line: 1437, column: 26, scope: !3469, atomGroup: 14, atomRank: 2)
!3472 = !DILocation(line: 1437, column: 26, scope: !3469, atomGroup: 14, atomRank: 1)
!3473 = !DILocation(line: 1438, column: 38, scope: !3474)
!3474 = distinct !DILexicalBlock(scope: !3469, file: !5, line: 1437, column: 37)
!3475 = !DILocation(line: 1438, column: 17, scope: !3474)
!3476 = !DILocation(line: 1439, column: 13, scope: !3474)
!3477 = !DILocation(line: 1440, column: 22, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1440, column: 17)
!3479 = !DILocation(line: 1440, column: 28, scope: !3478)
!3480 = !DILocation(line: 1440, column: 28, scope: !3478, atomGroup: 15, atomRank: 2)
!3481 = !DILocation(line: 1440, column: 28, scope: !3478, atomGroup: 15, atomRank: 1)
!3482 = !DILocation(line: 1441, column: 38, scope: !3483)
!3483 = distinct !DILexicalBlock(scope: !3478, file: !5, line: 1440, column: 36)
!3484 = !DILocation(line: 1441, column: 17, scope: !3483)
!3485 = !DILocation(line: 1442, column: 13, scope: !3483)
!3486 = !DILocation(line: 1443, column: 22, scope: !3487)
!3487 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1443, column: 17)
!3488 = !DILocation(line: 1443, column: 28, scope: !3487)
!3489 = !DILocation(line: 1443, column: 28, scope: !3487, atomGroup: 16, atomRank: 2)
!3490 = !DILocation(line: 1443, column: 17, scope: !3487, atomGroup: 16, atomRank: 1)
!3491 = !DILocation(line: 1444, column: 37, scope: !3492)
!3492 = distinct !DILexicalBlock(scope: !3487, file: !5, line: 1443, column: 34)
!3493 = !DILocation(line: 1444, column: 17, scope: !3492)
!3494 = !DILocation(line: 1445, column: 13, scope: !3492)
!3495 = !DILocation(line: 1446, column: 35, scope: !3451)
!3496 = !DILocation(line: 1446, column: 13, scope: !3451)
!3497 = !DILocation(line: 1447, column: 16, scope: !3451)
!3498 = !DILocation(line: 1447, column: 22, scope: !3451)
!3499 = !DILocation(line: 1447, column: 22, scope: !3451, atomGroup: 17, atomRank: 2)
!3500 = !DILocation(line: 1447, column: 22, scope: !3451, atomGroup: 17, atomRank: 1)
!3501 = !DILocation(line: 1448, column: 20, scope: !3502)
!3502 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1448, column: 17)
!3503 = !DILocation(line: 1448, column: 26, scope: !3502)
!3504 = !DILocation(line: 1448, column: 26, scope: !3502, atomGroup: 18, atomRank: 2)
!3505 = !DILocation(line: 1448, column: 26, scope: !3502, atomGroup: 18, atomRank: 1)
!3506 = !DILocation(line: 1449, column: 17, scope: !3507)
!3507 = distinct !DILexicalBlock(scope: !3502, file: !5, line: 1448, column: 37)
!3508 = !DILocation(line: 1450, column: 24, scope: !3509)
!3509 = distinct !DILexicalBlock(scope: !3507, file: !5, line: 1450, column: 21)
!3510 = !DILocation(line: 1450, column: 36, scope: !3509)
!3511 = !DILocation(line: 1450, column: 30, scope: !3509, atomGroup: 19, atomRank: 2)
!3512 = !DILocation(line: 1450, column: 30, scope: !3509, atomGroup: 19, atomRank: 1)
!3513 = !DILocation(line: 1451, column: 21, scope: !3514)
!3514 = distinct !DILexicalBlock(scope: !3509, file: !5, line: 1450, column: 44)
!3515 = !DILocation(line: 1452, column: 30, scope: !3514)
!3516 = !DILocation(line: 1452, column: 30, scope: !3514, atomGroup: 20, atomRank: 2)
!3517 = !DILocation(line: 1452, column: 30, scope: !3514, atomGroup: 20, atomRank: 1)
!3518 = !DILocation(line: 1455, column: 49, scope: !3519)
!3519 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1455, column: 17)
!3520 = !DILocation(line: 1453, column: 17, scope: !3514)
!3521 = !DILocation(line: 1455, column: 22, scope: !3519)
!3522 = !DILocation(line: 1455, column: 27, scope: !3519)
!3523 = !DILocation(line: 1455, column: 43, scope: !3519, atomGroup: 21, atomRank: 2)
!3524 = !DILocation(line: 1455, column: 55, scope: !3519, atomGroup: 21, atomRank: 1)
!3525 = !DILocation(line: 1462, column: 20, scope: !3526)
!3526 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1462, column: 17)
!3527 = !DILocation(line: 1456, column: 33, scope: !3528)
!3528 = distinct !DILexicalBlock(scope: !3529, file: !5, line: 1456, column: 21)
!3529 = distinct !DILexicalBlock(scope: !3519, file: !5, line: 1455, column: 78)
!3530 = !DILocation(line: 1456, column: 28, scope: !3528, atomGroup: 23, atomRank: 2)
!3531 = !DILocation(line: 0, scope: !3528)
!3532 = !DILocation(line: 1456, column: 28, scope: !3528, atomGroup: 23, atomRank: 1)
!3533 = !DILocation(line: 1457, column: 30, scope: !3534, atomGroup: 24, atomRank: 2)
!3534 = distinct !DILexicalBlock(scope: !3528, file: !5, line: 1456, column: 43)
!3535 = !DILocation(line: 1457, column: 30, scope: !3534, atomGroup: 24, atomRank: 1)
!3536 = !DILocation(line: 1458, column: 17, scope: !3534)
!3537 = !DILocation(line: 1459, column: 30, scope: !3538, atomGroup: 25, atomRank: 2)
!3538 = distinct !DILexicalBlock(scope: !3528, file: !5, line: 1458, column: 24)
!3539 = !DILocation(line: 1459, column: 30, scope: !3538, atomGroup: 25, atomRank: 1)
!3540 = !DILocation(line: 1462, column: 26, scope: !3526)
!3541 = !DILocation(line: 1462, column: 26, scope: !3526, atomGroup: 26, atomRank: 2)
!3542 = !DILocation(line: 1462, column: 26, scope: !3526, atomGroup: 26, atomRank: 1)
!3543 = !DILocation(line: 1463, column: 33, scope: !3544)
!3544 = distinct !DILexicalBlock(scope: !3545, file: !5, line: 1463, column: 21)
!3545 = distinct !DILexicalBlock(scope: !3526, file: !5, line: 1462, column: 31)
!3546 = !DILocation(line: 1463, column: 28, scope: !3544, atomGroup: 27, atomRank: 2)
!3547 = !DILocation(line: 1463, column: 28, scope: !3544, atomGroup: 27, atomRank: 1)
!3548 = !DILocation(line: 1464, column: 30, scope: !3549, atomGroup: 28, atomRank: 2)
!3549 = distinct !DILexicalBlock(scope: !3544, file: !5, line: 1463, column: 40)
!3550 = !DILocation(line: 1464, column: 30, scope: !3549, atomGroup: 28, atomRank: 1)
!3551 = !DILocation(line: 1465, column: 17, scope: !3549)
!3552 = !DILocation(line: 1466, column: 30, scope: !3553, atomGroup: 29, atomRank: 2)
!3553 = distinct !DILexicalBlock(scope: !3544, file: !5, line: 1465, column: 24)
!3554 = !DILocation(line: 1466, column: 30, scope: !3553, atomGroup: 29, atomRank: 1)
!3555 = !DILocation(line: 1467, column: 36, scope: !3556)
!3556 = distinct !DILexicalBlock(scope: !3553, file: !5, line: 1467, column: 25)
!3557 = !DILocation(line: 1467, column: 36, scope: !3556, atomGroup: 30, atomRank: 2)
!3558 = !DILocation(line: 1467, column: 25, scope: !3556, atomGroup: 30, atomRank: 1)
!3559 = !DILocation(line: 1468, column: 34, scope: !3560, atomGroup: 31, atomRank: 2)
!3560 = distinct !DILexicalBlock(scope: !3556, file: !5, line: 1467, column: 45)
!3561 = !DILocation(line: 1468, column: 34, scope: !3560, atomGroup: 31, atomRank: 1)
!3562 = !DILocation(line: 1469, column: 21, scope: !3560)
!3563 = !DILocation(line: 1472, column: 20, scope: !3564)
!3564 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1472, column: 17)
!3565 = !DILocation(line: 1472, column: 28, scope: !3564, atomGroup: 32, atomRank: 2)
!3566 = !DILocation(line: 1472, column: 28, scope: !3564, atomGroup: 32, atomRank: 1)
!3567 = !DILocation(line: 1474, column: 30, scope: !3568, atomGroup: 34, atomRank: 2)
!3568 = distinct !DILexicalBlock(scope: !3569, file: !5, line: 1473, column: 35)
!3569 = distinct !DILexicalBlock(scope: !3570, file: !5, line: 1473, column: 21)
!3570 = distinct !DILexicalBlock(scope: !3564, file: !5, line: 1472, column: 34)
!3571 = !DILocation(line: 1474, column: 30, scope: !3568, atomGroup: 34, atomRank: 1)
!3572 = !DILocation(line: 1475, column: 17, scope: !3568)
!3573 = !DILocation(line: 1477, column: 21, scope: !3574)
!3574 = distinct !DILexicalBlock(scope: !3451, file: !5, line: 1477, column: 17)
!3575 = !DILocation(line: 1477, column: 35, scope: !3574, atomGroup: 35, atomRank: 1)
!3576 = !DILocation(line: 1478, column: 26, scope: !3577, atomGroup: 37, atomRank: 2)
!3577 = distinct !DILexicalBlock(scope: !3574, file: !5, line: 1477, column: 54)
!3578 = !DILocation(line: 1478, column: 26, scope: !3577, atomGroup: 37, atomRank: 1)
!3579 = !DILocation(line: 1479, column: 17, scope: !3577)
!3580 = !DILocation(line: 1480, column: 13, scope: !3577)
!3581 = !DILocation(line: 1483, column: 14, scope: !3582)
!3582 = distinct !DILexicalBlock(scope: !3420, file: !5, line: 1483, column: 9)
!3583 = !DILocation(line: 1483, column: 9, scope: !3582, atomGroup: 38, atomRank: 1)
!3584 = !DILocation(line: 1485, column: 32, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3586, file: !5, line: 1484, column: 30)
!3586 = distinct !DILexicalBlock(scope: !3587, file: !5, line: 1484, column: 13)
!3587 = distinct !DILexicalBlock(scope: !3582, file: !5, line: 1483, column: 29)
!3588 = !DILocation(line: 1485, column: 42, scope: !3585)
!3589 = !DILocation(line: 1485, column: 35, scope: !3585)
!3590 = !DILocation(line: 1485, column: 13, scope: !3585)
!3591 = !DILocation(line: 1486, column: 9, scope: !3585)
!3592 = !DILocation(line: 1488, column: 1, scope: !3420, atomGroup: 40, atomRank: 1)
!3593 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !5, file: !5, line: 1295, type: !1507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3594 = !DISubprogram(name: "EftPart10_UpdateKeys", scope: !5, file: !5, line: 1305, type: !3410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3595 = !DISubprogram(name: "EftPart10_UpdateSpin", scope: !5, file: !5, line: 1306, type: !3410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3596 = distinct !DISubprogram(name: "EftPart10_EmitRings", scope: !5, file: !5, line: 1564, type: !3410, scopeLine: 1564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3597, keyInstructions: true)
!3597 = !{!3598, !3599, !3600, !3601, !3602, !3603, !3604, !3605, !3606}
!3598 = !DILocalVariable(name: "w", arg: 1, scope: !3596, file: !5, line: 1564, type: !3412)
!3599 = !DILocalVariable(name: "def", scope: !3596, file: !5, line: 1565, type: !3154)
!3600 = !DILocalVariable(name: "grp", scope: !3596, file: !5, line: 1566, type: !3256)
!3601 = !DILocalVariable(name: "lim", scope: !3596, file: !5, line: 1567, type: !3132)
!3602 = !DILocalVariable(name: "step", scope: !3596, file: !5, line: 1568, type: !37)
!3603 = !DILocalVariable(name: "i", scope: !3596, file: !5, line: 1569, type: !81)
!3604 = !DILocalVariable(name: "j", scope: !3596, file: !5, line: 1570, type: !81)
!3605 = !DILocalVariable(name: "a", scope: !3596, file: !5, line: 1571, type: !37)
!3606 = !DILocalVariable(name: "b", scope: !3596, file: !5, line: 1572, type: !37)
!3607 = !DILocation(line: 0, scope: !3596)
!3608 = !DILocation(line: 1565, column: 44, scope: !3596)
!3609 = !DILocation(line: 1565, column: 48, scope: !3596, atomGroup: 1, atomRank: 2)
!3610 = !DILocation(line: 1566, column: 44, scope: !3596)
!3611 = !DILocation(line: 1566, column: 44, scope: !3596, atomGroup: 2, atomRank: 2)
!3612 = !DILocation(line: 1568, column: 35, scope: !3596)
!3613 = !DILocation(line: 1568, column: 30, scope: !3596)
!3614 = !DILocation(line: 1568, column: 41, scope: !3596, atomGroup: 3, atomRank: 2)
!3615 = !DILocation(line: 1574, column: 30, scope: !3596)
!3616 = !DILocation(line: 1574, column: 23, scope: !3596, atomGroup: 4, atomRank: 3)
!3617 = !DILocation(line: 1574, column: 14, scope: !3596, atomGroup: 4, atomRank: 2)
!3618 = !DILocation(line: 1575, column: 30, scope: !3596)
!3619 = !DILocation(line: 1575, column: 23, scope: !3596, atomGroup: 5, atomRank: 3)
!3620 = !DILocation(line: 1575, column: 14, scope: !3596, atomGroup: 5, atomRank: 2)
!3621 = !DILocation(line: 1576, column: 8, scope: !3596)
!3622 = !DILocation(line: 1576, column: 14, scope: !3596, atomGroup: 6, atomRank: 1)
!3623 = !DILocation(line: 1577, column: 21, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3596, file: !5, line: 1577, column: 5)
!3625 = !DILocation(line: 1577, column: 19, scope: !3624, atomGroup: 149, atomRank: 1)
!3626 = !DILocation(line: 1577, column: 5, scope: !3596, atomGroup: 150, atomRank: 1)
!3627 = !DILocation(line: 1578, column: 15, scope: !3628, atomGroup: 10, atomRank: 2)
!3628 = distinct !DILexicalBlock(scope: !3629, file: !5, line: 1578, column: 13)
!3629 = distinct !DILexicalBlock(scope: !3624, file: !5, line: 1577, column: 45)
!3630 = !DILocation(line: 0, scope: !3624)
!3631 = !DILocation(line: 1578, column: 25, scope: !3628, atomGroup: 10, atomRank: 1)
!3632 = !DILocation(line: 1579, column: 13, scope: !3633, atomGroup: 148, atomRank: 1)
!3633 = distinct !DILexicalBlock(scope: !3628, file: !5, line: 1578, column: 41)
!3634 = !DILocation(line: 1580, column: 25, scope: !3635, atomGroup: 15, atomRank: 2)
!3635 = distinct !DILexicalBlock(scope: !3636, file: !5, line: 1580, column: 21)
!3636 = distinct !DILexicalBlock(scope: !3637, file: !5, line: 1579, column: 49)
!3637 = distinct !DILexicalBlock(scope: !3633, file: !5, line: 1579, column: 13)
!3638 = !DILocation(line: 1580, column: 25, scope: !3635, atomGroup: 15, atomRank: 1)
!3639 = !DILocalVariable(name: "w", arg: 1, scope: !3640, file: !5, line: 1768, type: !3412)
!3640 = distinct !DISubprogram(name: "EftPart10_NewGroup", scope: !5, file: !5, line: 1768, type: !3641, scopeLine: 1768, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3644, keyInstructions: true)
!3641 = !DISubroutineType(types: !3642)
!3642 = !{!3643, !3412}
!3643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3073, size: 64)
!3644 = !{!3639, !3645, !3646}
!3645 = !DILocalVariable(name: "g", scope: !3640, file: !5, line: 1769, type: !3256)
!3646 = !DILocalVariable(name: "i", scope: !3640, file: !5, line: 1770, type: !31)
!3647 = !DILocation(line: 0, scope: !3640, inlinedAt: !3648)
!3648 = distinct !DILocation(line: 1581, column: 27, scope: !3649)
!3649 = distinct !DILexicalBlock(scope: !3635, file: !5, line: 1580, column: 31)
!3650 = !DILocation(line: 1772, column: 9, scope: !3651, inlinedAt: !3648)
!3651 = distinct !DILexicalBlock(scope: !3640, file: !5, line: 1772, column: 9)
!3652 = !DILocation(line: 1772, column: 24, scope: !3651, inlinedAt: !3648)
!3653 = !DILocation(line: 1772, column: 32, scope: !3651, inlinedAt: !3648, atomGroup: 1, atomRank: 2)
!3654 = !DILocation(line: 1772, column: 32, scope: !3651, inlinedAt: !3648, atomGroup: 1, atomRank: 1)
!3655 = !DILocation(line: 1773, column: 32, scope: !3656, inlinedAt: !3648, atomGroup: 2, atomRank: 1)
!3656 = distinct !DILexicalBlock(scope: !3651, file: !5, line: 1772, column: 40)
!3657 = !DILocation(line: 1775, column: 9, scope: !3640, inlinedAt: !3648)
!3658 = !DILocation(line: 1775, column: 24, scope: !3640, inlinedAt: !3648, atomGroup: 3, atomRank: 3)
!3659 = !DILocation(line: 1774, column: 5, scope: !3656, inlinedAt: !3648)
!3660 = !DILocation(line: 1775, column: 9, scope: !3640, inlinedAt: !3648, atomGroup: 3, atomRank: 2)
!3661 = !DILocation(line: 1776, column: 5, scope: !3640, inlinedAt: !3648)
!3662 = !DILocation(line: 1777, column: 14, scope: !3663, inlinedAt: !3648, atomGroup: 4, atomRank: 2)
!3663 = distinct !DILexicalBlock(scope: !3640, file: !5, line: 1776, column: 8)
!3664 = !DILocation(line: 1778, column: 10, scope: !3663, inlinedAt: !3648, atomGroup: 5, atomRank: 2)
!3665 = !DILocation(line: 1779, column: 15, scope: !3666, inlinedAt: !3648, atomGroup: 6, atomRank: 2)
!3666 = distinct !DILexicalBlock(scope: !3663, file: !5, line: 1779, column: 13)
!3667 = !DILocation(line: 1779, column: 15, scope: !3666, inlinedAt: !3648, atomGroup: 6, atomRank: 1)
!3668 = !DILocation(line: 1782, column: 16, scope: !3669, inlinedAt: !3648)
!3669 = distinct !DILexicalBlock(scope: !3663, file: !5, line: 1782, column: 13)
!3670 = !DILocation(line: 1782, column: 22, scope: !3669, inlinedAt: !3648, atomGroup: 8, atomRank: 2)
!3671 = !DILocation(line: 1782, column: 22, scope: !3669, inlinedAt: !3648, atomGroup: 8, atomRank: 1)
!3672 = !DILocation(line: 1783, column: 22, scope: !3673, inlinedAt: !3648, atomGroup: 9, atomRank: 1)
!3673 = distinct !DILexicalBlock(scope: !3669, file: !5, line: 1782, column: 28)
!3674 = !DILocation(line: 1784, column: 16, scope: !3673, inlinedAt: !3648)
!3675 = !DILocation(line: 1784, column: 21, scope: !3673, inlinedAt: !3648, atomGroup: 10, atomRank: 1)
!3676 = !DILocation(line: 1785, column: 16, scope: !3673, inlinedAt: !3648)
!3677 = !DILocation(line: 1785, column: 21, scope: !3673, inlinedAt: !3648, atomGroup: 11, atomRank: 1)
!3678 = !DILocation(line: 1786, column: 16, scope: !3673, inlinedAt: !3648)
!3679 = !DILocation(line: 1786, column: 21, scope: !3673, inlinedAt: !3648, atomGroup: 12, atomRank: 1)
!3680 = !DILocation(line: 1787, column: 16, scope: !3673, inlinedAt: !3648)
!3681 = !DILocation(line: 1787, column: 21, scope: !3673, inlinedAt: !3648, atomGroup: 13, atomRank: 1)
!3682 = !DILocation(line: 1788, column: 59, scope: !3673, inlinedAt: !3648)
!3683 = !DILocation(line: 1788, column: 13, scope: !3673, inlinedAt: !3648)
!3684 = !DILocation(line: 1789, column: 38, scope: !3673, inlinedAt: !3648, atomGroup: 14, atomRank: 2)
!3685 = !DILocation(line: 1789, column: 13, scope: !3673, inlinedAt: !3648)
!3686 = !DILocation(line: 1789, column: 28, scope: !3673, inlinedAt: !3648)
!3687 = !DILocation(line: 1789, column: 36, scope: !3673, inlinedAt: !3648, atomGroup: 14, atomRank: 1)
!3688 = !DILocation(line: 1582, column: 29, scope: !3689, atomGroup: 151, atomRank: 1)
!3689 = distinct !DILexicalBlock(scope: !3649, file: !5, line: 1582, column: 25)
!3690 = !DILocation(line: 1792, column: 14, scope: !3640, inlinedAt: !3648)
!3691 = !DILocation(line: 1792, column: 16, scope: !3640, inlinedAt: !3648, atomGroup: 16, atomRank: 1)
!3692 = !DILocation(line: 1792, column: 5, scope: !3663, inlinedAt: !3648, atomGroup: 17, atomRank: 1)
!3693 = distinct !{!3693, !3661, !3694}
!3694 = !DILocation(line: 1792, column: 41, scope: !3640, inlinedAt: !3648)
!3695 = !DILocation(line: 1582, column: 29, scope: !3689, atomGroup: 17, atomRank: 1)
!3696 = !DILocation(line: 1586, column: 26, scope: !3697)
!3697 = distinct !DILexicalBlock(scope: !3636, file: !5, line: 1586, column: 21)
!3698 = !DILocation(line: 1586, column: 31, scope: !3697, atomGroup: 19, atomRank: 2)
!3699 = !DILocation(line: 1586, column: 31, scope: !3697, atomGroup: 19, atomRank: 1)
!3700 = !DILocation(line: 1587, column: 38, scope: !3701)
!3701 = distinct !DILexicalBlock(scope: !3697, file: !5, line: 1586, column: 37)
!3702 = !DILocation(line: 1587, column: 48, scope: !3701)
!3703 = !DILocation(line: 1587, column: 30, scope: !3701)
!3704 = !DILocation(line: 1587, column: 30, scope: !3701, atomGroup: 20, atomRank: 2)
!3705 = !DILocation(line: 1587, column: 30, scope: !3701, atomGroup: 20, atomRank: 1)
!3706 = !DILocation(line: 1588, column: 73, scope: !3701)
!3707 = !DILocation(line: 1588, column: 92, scope: !3701)
!3708 = !DILocation(line: 1588, column: 87, scope: !3701)
!3709 = !DILocation(line: 1588, column: 54, scope: !3701)
!3710 = !DILocation(line: 1588, column: 103, scope: !3701)
!3711 = !DILocation(line: 1588, column: 52, scope: !3701)
!3712 = !DILocation(line: 1588, column: 25, scope: !3701, atomGroup: 21, atomRank: 2)
!3713 = !DILocation(line: 1589, column: 50, scope: !3701)
!3714 = !DILocation(line: 1589, column: 48, scope: !3701)
!3715 = !DILocation(line: 1589, column: 73, scope: !3701)
!3716 = !DILocation(line: 1589, column: 92, scope: !3701)
!3717 = !DILocation(line: 1589, column: 87, scope: !3701)
!3718 = !DILocation(line: 1589, column: 54, scope: !3701)
!3719 = !DILocation(line: 1589, column: 103, scope: !3701)
!3720 = !DILocation(line: 1589, column: 52, scope: !3701)
!3721 = !DILocation(line: 1589, column: 25, scope: !3701, atomGroup: 22, atomRank: 2)
!3722 = !DILocation(line: 1590, column: 39, scope: !3701)
!3723 = !DILocation(line: 1590, column: 21, scope: !3701)
!3724 = !DILocation(line: 1591, column: 17, scope: !3701)
!3725 = !DILocation(line: 1592, column: 28, scope: !3636)
!3726 = !DILocation(line: 1592, column: 28, scope: !3636, atomGroup: 23, atomRank: 2)
!3727 = !DILocation(line: 1592, column: 28, scope: !3636, atomGroup: 23, atomRank: 1)
!3728 = !DILocation(line: 1593, column: 28, scope: !3636)
!3729 = !DILocation(line: 1593, column: 28, scope: !3636, atomGroup: 24, atomRank: 2)
!3730 = !DILocation(line: 1594, column: 13, scope: !3636, atomGroup: 26, atomRank: 1)
!3731 = !DILocation(line: 0, scope: !3636)
!3732 = !DILocation(line: 1579, column: 45, scope: !3637, atomGroup: 25, atomRank: 2)
!3733 = !DILocation(line: 1579, column: 37, scope: !3637)
!3734 = !DILocation(line: 1579, column: 29, scope: !3637)
!3735 = !DILocation(line: 1579, column: 27, scope: !3637, atomGroup: 13, atomRank: 1)
!3736 = !DILocation(line: 1579, column: 13, scope: !3633, atomGroup: 14, atomRank: 1)
!3737 = distinct !{!3737, !3738, !3739}
!3738 = !DILocation(line: 1579, column: 13, scope: !3633)
!3739 = !DILocation(line: 1594, column: 13, scope: !3633)
!3740 = !DILocation(line: 1577, column: 29, scope: !3624)
!3741 = !DILocation(line: 1566, column: 35, scope: !3596, atomGroup: 2, atomRank: 1)
!3742 = !DILocation(line: 1577, column: 41, scope: !3624, atomGroup: 27, atomRank: 2)
!3743 = !DILocation(line: 1577, column: 19, scope: !3624, atomGroup: 8, atomRank: 1)
!3744 = !DILocation(line: 1577, column: 5, scope: !3596, atomGroup: 9, atomRank: 1)
!3745 = distinct !{!3745, !3746, !3747}
!3746 = !DILocation(line: 1577, column: 5, scope: !3596)
!3747 = !DILocation(line: 1596, column: 5, scope: !3596)
!3748 = !DILocation(line: 1597, column: 1, scope: !3596, atomGroup: 29, atomRank: 1)
!3749 = distinct !DISubprogram(name: "EftPart10_Step", scope: !5, file: !5, line: 1603, type: !3750, scopeLine: 1603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3752, keyInstructions: true)
!3750 = !DISubroutineType(types: !3751)
!3751 = !{null, !37, !3412}
!3752 = !{!3753, !3754, !3755, !3756, !3757, !3758, !3759, !3760, !3761, !3762, !3763, !3764, !3765}
!3753 = !DILocalVariable(name: "alpha", arg: 1, scope: !3749, file: !5, line: 1603, type: !37)
!3754 = !DILocalVariable(name: "w", arg: 2, scope: !3749, file: !5, line: 1603, type: !3412)
!3755 = !DILocalVariable(name: "mul", scope: !3749, file: !5, line: 1604, type: !539)
!3756 = !DILocalVariable(name: "def", scope: !3749, file: !5, line: 1605, type: !3154)
!3757 = !DILocalVariable(name: "yaw", scope: !3749, file: !5, line: 1606, type: !37)
!3758 = !DILocalVariable(name: "pitch", scope: !3749, file: !5, line: 1607, type: !37)
!3759 = !DILocalVariable(name: "grp", scope: !3749, file: !5, line: 1608, type: !3256)
!3760 = !DILocalVariable(name: "p", scope: !3749, file: !5, line: 1609, type: !3078)
!3761 = !DILocalVariable(name: "t", scope: !3749, file: !5, line: 1610, type: !37)
!3762 = !DILocalVariable(name: "a", scope: !3749, file: !5, line: 1611, type: !37)
!3763 = !DILocalVariable(name: "u", scope: !3749, file: !5, line: 1612, type: !37)
!3764 = !DILocalVariable(name: "u2", scope: !3749, file: !5, line: 1613, type: !37)
!3765 = !DILocalVariable(name: "v", scope: !3749, file: !5, line: 1614, type: !37)
!3766 = !DILocation(line: 0, scope: !3749)
!3767 = !DILocation(line: 1605, column: 44, scope: !3749)
!3768 = !DILocation(line: 1605, column: 48, scope: !3749, atomGroup: 2, atomRank: 2)
!3769 = !DILocation(line: 1616, column: 14, scope: !3770)
!3770 = distinct !DILexicalBlock(scope: !3749, file: !5, line: 1616, column: 9)
!3771 = !DILocation(line: 1616, column: 20, scope: !3770)
!3772 = !DILocation(line: 1616, column: 20, scope: !3770, atomGroup: 5, atomRank: 2)
!3773 = !DILocation(line: 1616, column: 20, scope: !3770, atomGroup: 5, atomRank: 1)
!3774 = !DILocation(line: 1617, column: 54, scope: !3775)
!3775 = distinct !DILexicalBlock(scope: !3770, file: !5, line: 1616, column: 25)
!3776 = !DILocation(line: 1617, column: 58, scope: !3775)
!3777 = !DILocation(line: 1617, column: 46, scope: !3775)
!3778 = !DILocation(line: 1617, column: 35, scope: !3775)
!3779 = !DILocation(line: 1617, column: 17, scope: !3775, atomGroup: 6, atomRank: 2)
!3780 = !DILocation(line: 1618, column: 56, scope: !3775)
!3781 = !DILocation(line: 1618, column: 70, scope: !3775)
!3782 = !DILocation(line: 1618, column: 33, scope: !3775)
!3783 = !DILocation(line: 1618, column: 15, scope: !3775, atomGroup: 7, atomRank: 2)
!3784 = !DILocation(line: 1619, column: 5, scope: !3775)
!3785 = !DILocation(line: 1620, column: 19, scope: !3749)
!3786 = !DILocation(line: 1620, column: 19, scope: !3749, atomGroup: 8, atomRank: 2)
!3787 = !DILocation(line: 1620, column: 32, scope: !3788, atomGroup: 155, atomRank: 1)
!3788 = distinct !DILexicalBlock(scope: !3749, file: !5, line: 1620, column: 5)
!3789 = !DILocation(line: 1620, column: 5, scope: !3749, atomGroup: 156, atomRank: 1)
!3790 = !DILocation(line: 1621, column: 23, scope: !3791)
!3791 = distinct !DILexicalBlock(scope: !3788, file: !5, line: 1620, column: 55)
!3792 = !DILocation(line: 1621, scope: !3791, atomGroup: 152, atomRank: 2)
!3793 = !DILocation(line: 1621, column: 31, scope: !3794, atomGroup: 153, atomRank: 1)
!3794 = distinct !DILexicalBlock(scope: !3791, file: !5, line: 1621, column: 9)
!3795 = !DILocation(line: 1621, column: 9, scope: !3791, atomGroup: 154, atomRank: 1)
!3796 = !DILocation(line: 1763, column: 20, scope: !3791)
!3797 = !DILocation(line: 1757, column: 23, scope: !3798, atomGroup: 112, atomRank: 1)
!3798 = distinct !DILexicalBlock(scope: !3791, file: !5, line: 1757, column: 13)
!3799 = !DILocation(line: 1622, column: 29, scope: !3800)
!3800 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1622, column: 17)
!3801 = distinct !DILexicalBlock(scope: !3794, file: !5, line: 1621, column: 50)
!3802 = !DILocation(line: 1622, column: 24, scope: !3800, atomGroup: 14, atomRank: 2)
!3803 = !DILocation(line: 1622, column: 24, scope: !3800, atomGroup: 14, atomRank: 1)
!3804 = !DILocation(line: 1623, column: 26, scope: !3805, atomGroup: 15, atomRank: 2)
!3805 = distinct !DILexicalBlock(scope: !3800, file: !5, line: 1622, column: 36)
!3806 = !DILocation(line: 1623, column: 26, scope: !3805, atomGroup: 15, atomRank: 1)
!3807 = !DILocation(line: 1624, column: 17, scope: !3805, atomGroup: 16, atomRank: 1)
!3808 = !DILocation(line: 1626, column: 20, scope: !3801)
!3809 = !DILocation(line: 1626, column: 29, scope: !3801)
!3810 = !DILocation(line: 1626, column: 24, scope: !3801, atomGroup: 17, atomRank: 2)
!3811 = !DILocation(line: 1628, column: 22, scope: !3812)
!3812 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1628, column: 17)
!3813 = !DILocation(line: 1628, column: 28, scope: !3812)
!3814 = !DILocation(line: 1628, column: 28, scope: !3812, atomGroup: 19, atomRank: 2)
!3815 = !DILocation(line: 1628, column: 28, scope: !3812, atomGroup: 19, atomRank: 1)
!3816 = !DILocation(line: 1629, column: 33, scope: !3817)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1629, column: 21)
!3818 = distinct !DILexicalBlock(scope: !3812, file: !5, line: 1628, column: 37)
!3819 = !DILocation(line: 1629, column: 28, scope: !3817, atomGroup: 20, atomRank: 2)
!3820 = !DILocation(line: 1629, column: 28, scope: !3817, atomGroup: 20, atomRank: 1)
!3821 = !DILocation(line: 1630, column: 31, scope: !3822)
!3822 = distinct !DILexicalBlock(scope: !3817, file: !5, line: 1629, column: 42)
!3823 = !DILocation(line: 1630, column: 36, scope: !3822)
!3824 = !DILocation(line: 1630, column: 50, scope: !3822, atomGroup: 22, atomRank: 2)
!3825 = !DILocation(line: 1630, column: 26, scope: !3822, atomGroup: 22, atomRank: 1)
!3826 = !DILocation(line: 1630, column: 87, scope: !3822, atomGroup: 23, atomRank: 2)
!3827 = !DILocation(line: 1630, column: 72, scope: !3822, atomGroup: 23, atomRank: 1)
!3828 = !DILocation(line: 1630, column: 72, scope: !3822)
!3829 = !DILocation(line: 0, scope: !3817)
!3830 = !DILocation(line: 1634, column: 24, scope: !3831)
!3831 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1634, column: 21)
!3832 = !DILocation(line: 1634, column: 30, scope: !3831)
!3833 = !DILocation(line: 1634, column: 30, scope: !3831, atomGroup: 25, atomRank: 2)
!3834 = !DILocation(line: 1634, column: 30, scope: !3831, atomGroup: 25, atomRank: 1)
!3835 = !DILocation(line: 1635, column: 33, scope: !3836)
!3836 = distinct !DILexicalBlock(scope: !3831, file: !5, line: 1634, column: 40)
!3837 = !DILocation(line: 1635, column: 30, scope: !3836)
!3838 = !DILocation(line: 1635, column: 46, scope: !3836)
!3839 = !DILocation(line: 1635, column: 43, scope: !3836)
!3840 = !DILocation(line: 1635, column: 54, scope: !3836)
!3841 = !DILocation(line: 1635, column: 41, scope: !3836, atomGroup: 26, atomRank: 2)
!3842 = !DILocation(line: 1636, column: 17, scope: !3836)
!3843 = !DILocation(line: 1637, column: 30, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1637, column: 21)
!3845 = !DILocation(line: 1637, column: 30, scope: !3844, atomGroup: 27, atomRank: 2)
!3846 = !DILocation(line: 1637, column: 30, scope: !3844, atomGroup: 27, atomRank: 1)
!3847 = !DILocation(line: 1638, column: 30, scope: !3848)
!3848 = distinct !DILexicalBlock(scope: !3844, file: !5, line: 1637, column: 40)
!3849 = !DILocation(line: 1638, column: 43, scope: !3848)
!3850 = !DILocation(line: 1638, column: 54, scope: !3848)
!3851 = !DILocation(line: 1638, column: 41, scope: !3848, atomGroup: 28, atomRank: 2)
!3852 = !DILocation(line: 1639, column: 17, scope: !3848)
!3853 = !DILocation(line: 1640, column: 30, scope: !3854)
!3854 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1640, column: 21)
!3855 = !DILocation(line: 1640, column: 30, scope: !3854, atomGroup: 29, atomRank: 2)
!3856 = !DILocation(line: 1640, column: 30, scope: !3854, atomGroup: 29, atomRank: 1)
!3857 = !DILocation(line: 1641, column: 30, scope: !3858)
!3858 = distinct !DILexicalBlock(scope: !3854, file: !5, line: 1640, column: 40)
!3859 = !DILocation(line: 1641, column: 43, scope: !3858)
!3860 = !DILocation(line: 1641, column: 54, scope: !3858)
!3861 = !DILocation(line: 1641, column: 41, scope: !3858, atomGroup: 30, atomRank: 2)
!3862 = !DILocation(line: 1642, column: 17, scope: !3858)
!3863 = !DILocation(line: 1643, column: 30, scope: !3864)
!3864 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1643, column: 21)
!3865 = !DILocation(line: 1643, column: 30, scope: !3864, atomGroup: 31, atomRank: 2)
!3866 = !DILocation(line: 0, scope: !3864)
!3867 = !DILocation(line: 1648, column: 29, scope: !3868, atomGroup: 34, atomRank: 2)
!3868 = distinct !DILexicalBlock(scope: !3818, file: !5, line: 1648, column: 21)
!3869 = !DILocation(line: 1648, column: 43, scope: !3868, atomGroup: 34, atomRank: 1)
!3870 = !DILocation(line: 1648, column: 24, scope: !3868)
!3871 = !DILocation(line: 1649, column: 30, scope: !3872, atomGroup: 36, atomRank: 2)
!3872 = distinct !DILexicalBlock(scope: !3868, file: !5, line: 1648, column: 65)
!3873 = !DILocation(line: 1649, column: 30, scope: !3872, atomGroup: 36, atomRank: 1)
!3874 = !DILocation(line: 1650, column: 43, scope: !3872, atomGroup: 38, atomRank: 2)
!3875 = !DILocation(line: 1650, column: 32, scope: !3872, atomGroup: 38, atomRank: 1)
!3876 = !DILocation(line: 1650, column: 29, scope: !3872, atomGroup: 37, atomRank: 1)
!3877 = !DILocation(line: 1651, column: 17, scope: !3872)
!3878 = !DILocation(line: 0, scope: !3812)
!3879 = !DILocation(line: 1658, column: 22, scope: !3880)
!3880 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1658, column: 17)
!3881 = !DILocation(line: 1658, column: 28, scope: !3880)
!3882 = !DILocation(line: 1658, column: 28, scope: !3880, atomGroup: 44, atomRank: 2)
!3883 = !DILocation(line: 1658, column: 28, scope: !3880, atomGroup: 44, atomRank: 1)
!3884 = !DILocation(line: 1659, column: 33, scope: !3885)
!3885 = distinct !DILexicalBlock(scope: !3886, file: !5, line: 1659, column: 21)
!3886 = distinct !DILexicalBlock(scope: !3880, file: !5, line: 1658, column: 36)
!3887 = !DILocation(line: 1659, column: 28, scope: !3885, atomGroup: 45, atomRank: 2)
!3888 = !DILocation(line: 1659, column: 28, scope: !3885, atomGroup: 45, atomRank: 1)
!3889 = !DILocation(line: 1660, column: 32, scope: !3890)
!3890 = distinct !DILexicalBlock(scope: !3885, file: !5, line: 1659, column: 44)
!3891 = !DILocation(line: 1660, column: 39, scope: !3890)
!3892 = !DILocation(line: 1660, column: 55, scope: !3890, atomGroup: 47, atomRank: 2)
!3893 = !DILocation(line: 1660, column: 27, scope: !3890, atomGroup: 47, atomRank: 1)
!3894 = !DILocation(line: 1660, column: 92, scope: !3890, atomGroup: 48, atomRank: 2)
!3895 = !DILocation(line: 1660, column: 77, scope: !3890, atomGroup: 48, atomRank: 1)
!3896 = !DILocation(line: 1660, column: 77, scope: !3890)
!3897 = !DILocation(line: 0, scope: !3885)
!3898 = !DILocation(line: 1664, column: 31, scope: !3886)
!3899 = !DILocation(line: 1664, column: 43, scope: !3886)
!3900 = !DILocation(line: 1664, column: 50, scope: !3886)
!3901 = !DILocation(line: 1664, column: 38, scope: !3886, atomGroup: 50, atomRank: 2)
!3902 = !DILocation(line: 1664, column: 20, scope: !3886)
!3903 = !DILocation(line: 1664, column: 26, scope: !3886, atomGroup: 50, atomRank: 1)
!3904 = !DILocation(line: 1665, column: 24, scope: !3905)
!3905 = distinct !DILexicalBlock(scope: !3886, file: !5, line: 1665, column: 21)
!3906 = !DILocation(line: 1665, column: 30, scope: !3905)
!3907 = !DILocation(line: 1665, column: 30, scope: !3905, atomGroup: 51, atomRank: 2)
!3908 = !DILocation(line: 0, scope: !3905)
!3909 = !DILocation(line: 1670, column: 34, scope: !3910, atomGroup: 54, atomRank: 2)
!3910 = distinct !DILexicalBlock(scope: !3886, file: !5, line: 1670, column: 21)
!3911 = !DILocation(line: 1670, column: 47, scope: !3910, atomGroup: 54, atomRank: 1)
!3912 = !DILocation(line: 1671, column: 30, scope: !3913, atomGroup: 56, atomRank: 2)
!3913 = distinct !DILexicalBlock(scope: !3910, file: !5, line: 1670, column: 71)
!3914 = !DILocation(line: 1671, column: 30, scope: !3913, atomGroup: 56, atomRank: 1)
!3915 = !DILocation(line: 1672, column: 37, scope: !3913)
!3916 = !DILocation(line: 1672, column: 43, scope: !3913, atomGroup: 58, atomRank: 2)
!3917 = !DILocation(line: 1672, column: 32, scope: !3913, atomGroup: 58, atomRank: 1)
!3918 = !DILocation(line: 1672, column: 70, scope: !3913)
!3919 = !DILocation(line: 1672, column: 79, scope: !3913, atomGroup: 59, atomRank: 2)
!3920 = !DILocation(line: 1672, column: 65, scope: !3913)
!3921 = !DILocation(line: 1672, column: 32, scope: !3913, atomGroup: 57, atomRank: 2)
!3922 = !DILocation(line: 1672, column: 29, scope: !3913, atomGroup: 57, atomRank: 1)
!3923 = !DILocation(line: 1673, column: 17, scope: !3913)
!3924 = !DILocation(line: 1675, column: 27, scope: !3801)
!3925 = !DILocation(line: 1675, column: 16, scope: !3801)
!3926 = !DILocation(line: 1675, column: 21, scope: !3801)
!3927 = !DILocation(line: 1675, column: 21, scope: !3801, atomGroup: 60, atomRank: 2)
!3928 = !DILocation(line: 1675, column: 21, scope: !3801, atomGroup: 60, atomRank: 1)
!3929 = !DILocation(line: 1676, column: 29, scope: !3801)
!3930 = !DILocation(line: 1676, column: 26, scope: !3801)
!3931 = !DILocation(line: 1676, column: 16, scope: !3801)
!3932 = !DILocation(line: 1676, column: 23, scope: !3801)
!3933 = !DILocation(line: 1676, column: 23, scope: !3801, atomGroup: 61, atomRank: 2)
!3934 = !DILocation(line: 1676, column: 23, scope: !3801, atomGroup: 61, atomRank: 1)
!3935 = !DILocation(line: 1677, column: 26, scope: !3801)
!3936 = !DILocation(line: 1677, column: 13, scope: !3801)
!3937 = !DILocation(line: 1677, column: 23, scope: !3801)
!3938 = !DILocation(line: 1677, column: 23, scope: !3801, atomGroup: 62, atomRank: 2)
!3939 = !DILocation(line: 1677, column: 23, scope: !3801, atomGroup: 62, atomRank: 1)
!3940 = !DILocation(line: 1678, column: 26, scope: !3801)
!3941 = !DILocation(line: 1678, column: 13, scope: !3801)
!3942 = !DILocation(line: 1678, column: 23, scope: !3801)
!3943 = !DILocation(line: 1678, column: 23, scope: !3801, atomGroup: 63, atomRank: 2)
!3944 = !DILocation(line: 1678, column: 23, scope: !3801, atomGroup: 63, atomRank: 1)
!3945 = !DILocation(line: 1679, column: 25, scope: !3801, atomGroup: 64, atomRank: 2)
!3946 = !DILocation(line: 1679, column: 23, scope: !3801, atomGroup: 64, atomRank: 1)
!3947 = !DILocation(line: 1680, column: 43, scope: !3801)
!3948 = !DILocation(line: 1680, column: 25, scope: !3801, atomGroup: 65, atomRank: 2)
!3949 = !DILocation(line: 1680, column: 23, scope: !3801, atomGroup: 65, atomRank: 1)
!3950 = !DILocation(line: 1681, column: 43, scope: !3801)
!3951 = !DILocation(line: 1681, column: 25, scope: !3801, atomGroup: 66, atomRank: 2)
!3952 = !DILocation(line: 1681, column: 23, scope: !3801, atomGroup: 66, atomRank: 1)
!3953 = !DILocation(line: 1682, column: 24, scope: !3801)
!3954 = !DILocation(line: 1682, column: 37, scope: !3801)
!3955 = !DILocation(line: 1682, column: 33, scope: !3801)
!3956 = !DILocation(line: 1682, column: 46, scope: !3801)
!3957 = !DILocation(line: 1682, column: 60, scope: !3801)
!3958 = !DILocation(line: 1682, column: 51, scope: !3801)
!3959 = !DILocation(line: 1682, column: 70, scope: !3801)
!3960 = !DILocation(line: 1682, column: 65, scope: !3801)
!3961 = !DILocation(line: 1682, column: 13, scope: !3801)
!3962 = !DILocation(line: 1683, column: 13, scope: !3801)
!3963 = !DILocation(line: 1684, column: 13, scope: !3801)
!3964 = !DILocation(line: 1685, column: 31, scope: !3801)
!3965 = !DILocation(line: 1685, column: 13, scope: !3801)
!3966 = !DILocation(line: 1686, column: 31, scope: !3801)
!3967 = !DILocation(line: 1686, column: 13, scope: !3801)
!3968 = !DILocation(line: 1687, column: 46, scope: !3801)
!3969 = !DILocation(line: 1687, column: 61, scope: !3801)
!3970 = !DILocation(line: 1687, column: 56, scope: !3801)
!3971 = !DILocation(line: 1687, column: 67, scope: !3801)
!3972 = !DILocation(line: 1687, column: 28, scope: !3801)
!3973 = !DILocation(line: 1687, column: 13, scope: !3801)
!3974 = !DILocation(line: 1688, column: 46, scope: !3801)
!3975 = !DILocation(line: 1688, column: 61, scope: !3801)
!3976 = !DILocation(line: 1688, column: 56, scope: !3801)
!3977 = !DILocation(line: 1688, column: 67, scope: !3801)
!3978 = !DILocation(line: 1688, column: 28, scope: !3801)
!3979 = !DILocation(line: 1688, column: 13, scope: !3801)
!3980 = !DILocation(line: 1689, column: 13, scope: !3801)
!3981 = !DILocation(line: 1690, column: 13, scope: !3801)
!3982 = !DILocation(line: 1691, column: 26, scope: !3983)
!3983 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1691, column: 17)
!3984 = !DILocation(line: 1691, column: 19, scope: !3983, atomGroup: 67, atomRank: 2)
!3985 = !DILocation(line: 0, scope: !3983)
!3986 = !DILocation(line: 1697, column: 20, scope: !3987)
!3987 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1697, column: 17)
!3988 = !DILocation(line: 1697, column: 26, scope: !3987)
!3989 = !DILocation(line: 1697, column: 26, scope: !3987, atomGroup: 72, atomRank: 2)
!3990 = !DILocation(line: 1697, column: 26, scope: !3987, atomGroup: 72, atomRank: 1)
!3991 = !DILocation(line: 1698, column: 27, scope: !3992)
!3992 = distinct !DILexicalBlock(scope: !3987, file: !5, line: 1697, column: 34)
!3993 = !DILocation(line: 1698, column: 38, scope: !3992)
!3994 = !DILocation(line: 1698, column: 33, scope: !3992)
!3995 = !DILocation(line: 1698, column: 48, scope: !3992, atomGroup: 74, atomRank: 2)
!3996 = !DILocation(line: 1698, column: 22, scope: !3992, atomGroup: 74, atomRank: 1)
!3997 = !DILocation(line: 1698, column: 85, scope: !3992, atomGroup: 75, atomRank: 2)
!3998 = !DILocation(line: 1698, column: 70, scope: !3992, atomGroup: 75, atomRank: 1)
!3999 = !DILocation(line: 1698, column: 70, scope: !3992)
!4000 = !DILocation(line: 1698, column: 22, scope: !3992, atomGroup: 73, atomRank: 2)
!4001 = !DILocation(line: 1700, column: 32, scope: !3992)
!4002 = !DILocation(line: 1700, column: 37, scope: !3992)
!4003 = !DILocation(line: 1700, column: 44, scope: !3992)
!4004 = !DILocation(line: 1700, column: 53, scope: !3992)
!4005 = !DILocation(line: 1700, column: 55, scope: !3992)
!4006 = !DILocation(line: 1700, column: 39, scope: !3992)
!4007 = !DILocation(line: 1700, column: 60, scope: !3992, atomGroup: 76, atomRank: 2)
!4008 = !DILocation(line: 1700, column: 20, scope: !3992)
!4009 = !DILocation(line: 1700, column: 26, scope: !3992, atomGroup: 76, atomRank: 1)
!4010 = !DILocation(line: 1701, column: 37, scope: !3992)
!4011 = !DILocation(line: 1701, column: 53, scope: !3992)
!4012 = !DILocation(line: 1701, column: 55, scope: !3992)
!4013 = !DILocation(line: 1701, column: 39, scope: !3992)
!4014 = !DILocation(line: 1701, column: 60, scope: !3992, atomGroup: 77, atomRank: 2)
!4015 = !DILocation(line: 1701, column: 24, scope: !3992)
!4016 = !DILocation(line: 1701, column: 26, scope: !3992, atomGroup: 77, atomRank: 1)
!4017 = !DILocation(line: 1702, column: 37, scope: !3992)
!4018 = !DILocation(line: 1702, column: 53, scope: !3992)
!4019 = !DILocation(line: 1702, column: 55, scope: !3992)
!4020 = !DILocation(line: 1702, column: 39, scope: !3992)
!4021 = !DILocation(line: 1702, column: 60, scope: !3992, atomGroup: 78, atomRank: 2)
!4022 = !DILocation(line: 1702, column: 24, scope: !3992)
!4023 = !DILocation(line: 1702, column: 26, scope: !3992, atomGroup: 78, atomRank: 1)
!4024 = !DILocation(line: 1703, column: 24, scope: !4025)
!4025 = distinct !DILexicalBlock(scope: !3992, file: !5, line: 1703, column: 21)
!4026 = !DILocation(line: 1703, column: 30, scope: !4025, atomGroup: 79, atomRank: 2)
!4027 = !DILocation(line: 1703, column: 35, scope: !4025, atomGroup: 79, atomRank: 1)
!4028 = !DILocation(line: 1703, column: 45, scope: !4025)
!4029 = !DILocation(line: 1703, column: 40, scope: !4025, atomGroup: 80, atomRank: 2)
!4030 = !DILocation(line: 1703, column: 35, scope: !4025, atomGroup: 80, atomRank: 1)
!4031 = !DILocation(line: 1704, column: 30, scope: !4032, atomGroup: 81, atomRank: 2)
!4032 = distinct !DILexicalBlock(scope: !4025, file: !5, line: 1703, column: 52)
!4033 = !DILocation(line: 1704, column: 30, scope: !4032, atomGroup: 81, atomRank: 1)
!4034 = !DILocation(line: 1705, column: 17, scope: !4032)
!4035 = !DILocation(line: 1707, column: 31, scope: !4036)
!4036 = distinct !DILexicalBlock(scope: !3987, file: !5, line: 1706, column: 20)
!4037 = !DILocation(line: 1707, column: 36, scope: !4036)
!4038 = !DILocation(line: 1707, column: 38, scope: !4036, atomGroup: 82, atomRank: 2)
!4039 = !DILocation(line: 1707, column: 20, scope: !4036)
!4040 = !DILocation(line: 1707, column: 26, scope: !4036, atomGroup: 82, atomRank: 1)
!4041 = !DILocation(line: 1708, column: 36, scope: !4036)
!4042 = !DILocation(line: 1708, column: 38, scope: !4036, atomGroup: 83, atomRank: 2)
!4043 = !DILocation(line: 1708, column: 24, scope: !4036)
!4044 = !DILocation(line: 1708, column: 26, scope: !4036, atomGroup: 83, atomRank: 1)
!4045 = !DILocation(line: 1709, column: 36, scope: !4036)
!4046 = !DILocation(line: 1709, column: 38, scope: !4036, atomGroup: 84, atomRank: 2)
!4047 = !DILocation(line: 1709, column: 24, scope: !4036)
!4048 = !DILocation(line: 1709, column: 26, scope: !4036, atomGroup: 84, atomRank: 1)
!4049 = !DILocation(line: 1711, column: 27, scope: !4050)
!4050 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1711, column: 17)
!4051 = !DILocation(line: 1711, column: 19, scope: !4050, atomGroup: 85, atomRank: 2)
!4052 = !DILocation(line: 1711, column: 34, scope: !4050, atomGroup: 85, atomRank: 1)
!4053 = !DILocation(line: 1711, column: 49, scope: !4050)
!4054 = !DILocation(line: 1711, column: 44, scope: !4050, atomGroup: 86, atomRank: 2)
!4055 = !DILocation(line: 1711, column: 34, scope: !4050, atomGroup: 86, atomRank: 1)
!4056 = !DILocation(line: 1712, column: 24, scope: !4057)
!4057 = distinct !DILexicalBlock(scope: !4050, file: !5, line: 1711, column: 57)
!4058 = !DILocation(line: 1712, column: 28, scope: !4057, atomGroup: 87, atomRank: 2)
!4059 = !DILocation(line: 1713, column: 13, scope: !4057)
!4060 = !DILocation(line: 0, scope: !4050)
!4061 = !DILocation(line: 1716, column: 22, scope: !4062)
!4062 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1716, column: 17)
!4063 = !DILocation(line: 1716, column: 30, scope: !4062, atomGroup: 89, atomRank: 2)
!4064 = !DILocation(line: 1716, column: 34, scope: !4062, atomGroup: 89, atomRank: 1)
!4065 = !DILocation(line: 1716, column: 49, scope: !4062)
!4066 = !DILocation(line: 1716, column: 44, scope: !4062, atomGroup: 90, atomRank: 2)
!4067 = !DILocation(line: 1716, column: 34, scope: !4062, atomGroup: 90, atomRank: 1)
!4068 = !DILocation(line: 1717, column: 41, scope: !4069)
!4069 = distinct !DILexicalBlock(scope: !4062, file: !5, line: 1716, column: 58)
!4070 = !DILocation(line: 1717, column: 51, scope: !4069)
!4071 = !DILocation(line: 1717, column: 56, scope: !4069)
!4072 = !DILocation(line: 1717, column: 45, scope: !4069)
!4073 = !DILocation(line: 1717, column: 71, scope: !4069)
!4074 = !DILocation(line: 1717, column: 35, scope: !4069, atomGroup: 91, atomRank: 2)
!4075 = !DILocation(line: 1718, column: 13, scope: !4069)
!4076 = !DILocation(line: 0, scope: !3801)
!4077 = !DILocation(line: 1719, column: 32, scope: !3801)
!4078 = !DILocation(line: 1719, column: 42, scope: !3801, atomGroup: 93, atomRank: 2)
!4079 = !DILocation(line: 1719, column: 37, scope: !3801, atomGroup: 93, atomRank: 1)
!4080 = !DILocation(line: 1719, column: 34, scope: !3801)
!4081 = !DILocation(line: 1719, column: 110, scope: !3801, atomGroup: 92, atomRank: 2)
!4082 = !DILocation(line: 1719, column: 16, scope: !3801)
!4083 = !DILocation(line: 1719, column: 20, scope: !3801)
!4084 = !DILocation(line: 1719, column: 22, scope: !3801, atomGroup: 92, atomRank: 1)
!4085 = !DILocation(line: 1720, column: 24, scope: !3801)
!4086 = !DILocation(line: 1720, column: 13, scope: !3801)
!4087 = !DILocation(line: 1721, column: 20, scope: !4088)
!4088 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1721, column: 17)
!4089 = !DILocation(line: 1721, column: 26, scope: !4088)
!4090 = !DILocation(line: 1721, column: 26, scope: !4088, atomGroup: 95, atomRank: 2)
!4091 = !DILocation(line: 1721, column: 26, scope: !4088, atomGroup: 95, atomRank: 1)
!4092 = !DILocation(line: 1722, column: 24, scope: !4093)
!4093 = distinct !DILexicalBlock(scope: !4094, file: !5, line: 1722, column: 21)
!4094 = distinct !DILexicalBlock(scope: !4088, file: !5, line: 1721, column: 35)
!4095 = !DILocation(line: 1722, column: 30, scope: !4093)
!4096 = !DILocation(line: 1722, column: 30, scope: !4093, atomGroup: 96, atomRank: 2)
!4097 = !DILocation(line: 0, scope: !4093)
!4098 = !DILocation(line: 1722, column: 30, scope: !4093, atomGroup: 96, atomRank: 1)
!4099 = !DILocation(line: 1723, column: 39, scope: !4100)
!4100 = distinct !DILexicalBlock(scope: !4093, file: !5, line: 1722, column: 39)
!4101 = !DILocation(line: 1723, column: 67, scope: !4100)
!4102 = !DILocation(line: 1724, column: 30, scope: !4100)
!4103 = !DILocation(line: 1723, column: 21, scope: !4100)
!4104 = !DILocation(line: 1725, column: 53, scope: !4100)
!4105 = !DILocation(line: 1725, column: 45, scope: !4100)
!4106 = !DILocation(line: 1725, column: 39, scope: !4100)
!4107 = !DILocation(line: 1725, column: 67, scope: !4100)
!4108 = !DILocation(line: 1726, column: 30, scope: !4100)
!4109 = !DILocation(line: 1725, column: 21, scope: !4100)
!4110 = !DILocation(line: 1727, column: 17, scope: !4100)
!4111 = !DILocation(line: 1728, column: 39, scope: !4112)
!4112 = distinct !DILexicalBlock(scope: !4093, file: !5, line: 1727, column: 24)
!4113 = !DILocation(line: 1728, column: 67, scope: !4112)
!4114 = !DILocation(line: 1729, column: 30, scope: !4112)
!4115 = !DILocation(line: 1728, column: 21, scope: !4112)
!4116 = !DILocation(line: 1730, column: 53, scope: !4112)
!4117 = !DILocation(line: 1730, column: 45, scope: !4112)
!4118 = !DILocation(line: 1730, column: 39, scope: !4112)
!4119 = !DILocation(line: 1730, column: 67, scope: !4112)
!4120 = !DILocation(line: 1731, column: 30, scope: !4112)
!4121 = !DILocation(line: 1730, column: 21, scope: !4112)
!4122 = !DILocation(line: 1733, column: 29, scope: !4123)
!4123 = distinct !DILexicalBlock(scope: !4094, file: !5, line: 1733, column: 21)
!4124 = !DILocation(line: 1733, column: 21, scope: !4123)
!4125 = !DILocation(line: 1733, column: 40, scope: !4123)
!4126 = !DILocation(line: 1733, column: 35, scope: !4123)
!4127 = !DILocation(line: 1733, column: 33, scope: !4123)
!4128 = !DILocation(line: 1733, column: 48, scope: !4123, atomGroup: 97, atomRank: 2)
!4129 = !DILocation(line: 1733, column: 48, scope: !4123, atomGroup: 97, atomRank: 1)
!4130 = !DILocation(line: 1734, column: 24, scope: !4131)
!4131 = distinct !DILexicalBlock(scope: !4123, file: !5, line: 1733, column: 54)
!4132 = !DILocation(line: 1734, column: 33, scope: !4131)
!4133 = !DILocation(line: 1734, column: 33, scope: !4131, atomGroup: 98, atomRank: 2)
!4134 = !DILocation(line: 1734, column: 33, scope: !4131, atomGroup: 98, atomRank: 1)
!4135 = !DILocation(line: 1735, column: 28, scope: !4136)
!4136 = distinct !DILexicalBlock(scope: !4131, file: !5, line: 1735, column: 25)
!4137 = !DILocation(line: 1735, column: 38, scope: !4136, atomGroup: 99, atomRank: 2)
!4138 = !DILocation(line: 1735, column: 38, scope: !4136, atomGroup: 99, atomRank: 1)
!4139 = !DILocation(line: 1736, column: 37, scope: !4140, atomGroup: 100, atomRank: 1)
!4140 = distinct !DILexicalBlock(scope: !4136, file: !5, line: 1735, column: 54)
!4141 = !DILocation(line: 1737, column: 21, scope: !4140)
!4142 = !DILocation(line: 1740, column: 33, scope: !4143)
!4143 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1740, column: 17)
!4144 = !DILocation(line: 1740, column: 24, scope: !4143, atomGroup: 101, atomRank: 2)
!4145 = !DILocation(line: 1740, column: 35, scope: !4143, atomGroup: 101, atomRank: 1)
!4146 = !DILocation(line: 1740, column: 50, scope: !4143)
!4147 = !DILocation(line: 1740, column: 45, scope: !4143, atomGroup: 102, atomRank: 2)
!4148 = !DILocation(line: 1740, column: 35, scope: !4143, atomGroup: 102, atomRank: 1)
!4149 = !DILocation(line: 1741, column: 28, scope: !4150)
!4150 = distinct !DILexicalBlock(scope: !4151, file: !5, line: 1741, column: 21)
!4151 = distinct !DILexicalBlock(scope: !4143, file: !5, line: 1740, column: 56)
!4152 = !DILocation(line: 1741, column: 33, scope: !4150)
!4153 = !DILocation(line: 1741, column: 38, scope: !4150, atomGroup: 103, atomRank: 2)
!4154 = !DILocation(line: 1741, column: 38, scope: !4150, atomGroup: 103, atomRank: 1)
!4155 = !DILocation(line: 1742, column: 21, scope: !4156)
!4156 = distinct !DILexicalBlock(scope: !4150, file: !5, line: 1741, column: 44)
!4157 = !DILocation(line: 1743, column: 21, scope: !4156)
!4158 = !DILocation(line: 1744, column: 21, scope: !4156)
!4159 = !DILocation(line: 1745, column: 21, scope: !4156)
!4160 = !DILocation(line: 1746, column: 17, scope: !4156)
!4161 = !DILocation(line: 1747, column: 26, scope: !4151)
!4162 = !DILocation(line: 1747, column: 26, scope: !4151, atomGroup: 104, atomRank: 2)
!4163 = !DILocation(line: 1748, column: 13, scope: !4151)
!4164 = !DILocation(line: 1749, column: 26, scope: !4165)
!4165 = distinct !DILexicalBlock(scope: !4143, file: !5, line: 1748, column: 20)
!4166 = !DILocation(line: 1749, column: 26, scope: !4165, atomGroup: 105, atomRank: 2)
!4167 = !DILocation(line: 0, scope: !4143)
!4168 = !DILocation(line: 1751, column: 20, scope: !3801)
!4169 = !DILocation(line: 1751, column: 20, scope: !3801, atomGroup: 106, atomRank: 2)
!4170 = !DILocation(line: 1751, column: 20, scope: !3801, atomGroup: 106, atomRank: 1)
!4171 = !DILocation(line: 1752, column: 20, scope: !4172)
!4172 = distinct !DILexicalBlock(scope: !3801, file: !5, line: 1752, column: 17)
!4173 = !DILocation(line: 1752, column: 25, scope: !4172, atomGroup: 107, atomRank: 2)
!4174 = !DILocation(line: 1752, column: 35, scope: !4172, atomGroup: 107, atomRank: 1)
!4175 = !DILocation(line: 1752, column: 42, scope: !4172)
!4176 = !DILocation(line: 1752, column: 48, scope: !4172)
!4177 = !DILocation(line: 1752, column: 48, scope: !4172, atomGroup: 108, atomRank: 2)
!4178 = !DILocation(line: 1752, column: 35, scope: !4172, atomGroup: 108, atomRank: 1)
!4179 = !DILocation(line: 1753, column: 17, scope: !4180)
!4180 = distinct !DILexicalBlock(scope: !4172, file: !5, line: 1752, column: 57)
!4181 = !DILocation(line: 1754, column: 26, scope: !4180, atomGroup: 109, atomRank: 1)
!4182 = !DILocation(line: 1755, column: 13, scope: !4180)
!4183 = !DILocation(line: 1621, column: 44, scope: !3794)
!4184 = !DILocation(line: 1621, scope: !3791, atomGroup: 11, atomRank: 2)
!4185 = !DILocation(line: 1621, column: 31, scope: !3794, atomGroup: 12, atomRank: 1)
!4186 = !DILocation(line: 1621, column: 9, scope: !3791, atomGroup: 13, atomRank: 1)
!4187 = distinct !{!4187, !4188, !4189}
!4188 = !DILocation(line: 1621, column: 9, scope: !3791)
!4189 = !DILocation(line: 1756, column: 9, scope: !3791)
!4190 = !DILocation(line: 1757, column: 18, scope: !3798)
!4191 = !DILocation(line: 1757, column: 23, scope: !3798, atomGroup: 112, atomRank: 2)
!4192 = !DILocation(line: 1758, column: 30, scope: !4193)
!4193 = distinct !DILexicalBlock(scope: !4194, file: !5, line: 1758, column: 17)
!4194 = distinct !DILexicalBlock(scope: !3798, file: !5, line: 1757, column: 29)
!4195 = !DILocation(line: 1758, column: 30, scope: !4193, atomGroup: 113, atomRank: 2)
!4196 = !DILocation(line: 1758, column: 17, scope: !4193, atomGroup: 113, atomRank: 1)
!4197 = !DILocation(line: 1759, column: 65, scope: !4198)
!4198 = distinct !DILexicalBlock(scope: !4193, file: !5, line: 1758, column: 40)
!4199 = !DILocation(line: 1759, column: 17, scope: !4198)
!4200 = !DILocation(line: 1761, column: 13, scope: !4198)
!4201 = !DILocation(line: 1763, column: 20, scope: !3791, atomGroup: 115, atomRank: 2)
!4202 = !DILocation(line: 1763, column: 20, scope: !3791, atomGroup: 115, atomRank: 1)
!4203 = !DILocation(line: 1620, column: 49, scope: !3788)
!4204 = !DILocation(line: 1620, column: 49, scope: !3788, atomGroup: 116, atomRank: 2)
!4205 = !DILocation(line: 1620, column: 32, scope: !3788, atomGroup: 9, atomRank: 1)
!4206 = !DILocation(line: 1620, column: 5, scope: !3749, atomGroup: 10, atomRank: 1)
!4207 = distinct !{!4207, !4208, !4209}
!4208 = !DILocation(line: 1620, column: 5, scope: !3749)
!4209 = !DILocation(line: 1764, column: 5, scope: !3749)
!4210 = !DILocation(line: 1765, column: 1, scope: !3749, atomGroup: 118, atomRank: 1)
!4211 = !DISubprogram(name: "BtlTask_SetDead", scope: !5, file: !5, line: 1299, type: !2529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4212 = !DISubprogram(name: "EftPart10_BuildTex", scope: !5, file: !5, line: 1307, type: !4213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4213 = !DISubroutineType(types: !4214)
!4214 = !{null, !3412, !2822}
!4215 = distinct !DISubprogram(name: "EftPart10_PostUpdate", scope: !5, file: !5, line: 1491, type: !2529, scopeLine: 1491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4216, keyInstructions: true)
!4216 = !{!4217}
!4217 = !DILocalVariable(name: "task", arg: 1, scope: !4215, file: !5, line: 1491, type: !2494)
!4218 = !DILocation(line: 0, scope: !4215)
!4219 = !DILocation(line: 1492, column: 1, scope: !4215, atomGroup: 1, atomRank: 1)
!4220 = distinct !DISubprogram(name: "EftPart10_Draw", scope: !5, file: !5, line: 1496, type: !2529, scopeLine: 1496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4221, keyInstructions: true)
!4221 = !{!4222, !4223, !4224, !4225, !4226, !4227, !4228}
!4222 = !DILocalVariable(name: "task", arg: 1, scope: !4220, file: !5, line: 1496, type: !2494)
!4223 = !DILocalVariable(name: "w", scope: !4220, file: !5, line: 1497, type: !3200)
!4224 = !DILocalVariable(name: "def", scope: !4220, file: !5, line: 1498, type: !3154)
!4225 = !DILocalVariable(name: "pos", scope: !4220, file: !5, line: 1499, type: !57)
!4226 = !DILocalVariable(name: "grp", scope: !4220, file: !5, line: 1500, type: !3256)
!4227 = !DILocalVariable(name: "p", scope: !4220, file: !5, line: 1501, type: !3078)
!4228 = !DILocalVariable(name: "half", scope: !4229, file: !5, line: 1511, type: !37)
!4229 = distinct !DILexicalBlock(scope: !4230, file: !5, line: 1510, column: 37)
!4230 = distinct !DILexicalBlock(scope: !4231, file: !5, line: 1510, column: 21)
!4231 = distinct !DILexicalBlock(scope: !4232, file: !5, line: 1509, column: 34)
!4232 = distinct !DILexicalBlock(scope: !4233, file: !5, line: 1509, column: 17)
!4233 = distinct !DILexicalBlock(scope: !4234, file: !5, line: 1508, column: 50)
!4234 = distinct !DILexicalBlock(scope: !4235, file: !5, line: 1508, column: 9)
!4235 = distinct !DILexicalBlock(scope: !4236, file: !5, line: 1507, column: 55)
!4236 = distinct !DILexicalBlock(scope: !4220, file: !5, line: 1507, column: 5)
!4237 = distinct !DIAssignID()
!4238 = !DILocation(line: 0, scope: !4220)
!4239 = !DILocation(line: 1497, column: 42, scope: !4220)
!4240 = !DILocation(line: 1497, column: 42, scope: !4220, atomGroup: 1, atomRank: 2)
!4241 = !DILocation(line: 1498, column: 44, scope: !4220)
!4242 = !DILocation(line: 1498, column: 48, scope: !4220, atomGroup: 2, atomRank: 2)
!4243 = !DILocation(line: 1499, column: 5, scope: !4220)
!4244 = !DILocation(line: 1503, column: 5, scope: !4220)
!4245 = !DILocation(line: 1504, column: 9, scope: !4220)
!4246 = !DILocation(line: 1504, column: 11, scope: !4220, atomGroup: 3, atomRank: 1)
!4247 = distinct !DIAssignID()
!4248 = !DILocation(line: 1505, column: 5, scope: !4220)
!4249 = !DILocation(line: 1506, column: 21, scope: !4220)
!4250 = !DILocation(line: 1506, column: 34, scope: !4220)
!4251 = !DILocation(line: 1506, column: 20, scope: !4220)
!4252 = !DILocation(line: 1506, column: 5, scope: !4220)
!4253 = !DILocation(line: 1507, column: 19, scope: !4220)
!4254 = !DILocation(line: 1507, scope: !4220, atomGroup: 161, atomRank: 2)
!4255 = !DILocation(line: 1507, column: 32, scope: !4236, atomGroup: 162, atomRank: 1)
!4256 = !DILocation(line: 1507, column: 5, scope: !4220, atomGroup: 163, atomRank: 1)
!4257 = !DILocation(line: 1508, column: 23, scope: !4235)
!4258 = !DILocation(line: 1508, scope: !4235, atomGroup: 158, atomRank: 2)
!4259 = !DILocation(line: 1508, column: 31, scope: !4234, atomGroup: 159, atomRank: 1)
!4260 = !DILocation(line: 1508, column: 9, scope: !4235, atomGroup: 160, atomRank: 1)
!4261 = !DILocation(line: 1509, column: 20, scope: !4232)
!4262 = !DILocation(line: 1509, column: 26, scope: !4232)
!4263 = !DILocation(line: 1509, column: 26, scope: !4232, atomGroup: 10, atomRank: 2)
!4264 = !DILocation(line: 1509, column: 26, scope: !4232, atomGroup: 10, atomRank: 1)
!4265 = !DILocation(line: 1510, column: 26, scope: !4230)
!4266 = !DILocation(line: 1510, column: 31, scope: !4230, atomGroup: 11, atomRank: 2)
!4267 = !DILocation(line: 1510, column: 31, scope: !4230, atomGroup: 11, atomRank: 1)
!4268 = !DILocation(line: 1511, column: 35, scope: !4229)
!4269 = !DILocation(line: 1511, column: 49, scope: !4229)
!4270 = !DILocation(line: 1511, column: 40, scope: !4229)
!4271 = !DILocation(line: 1511, column: 59, scope: !4229)
!4272 = !DILocation(line: 1511, column: 54, scope: !4229)
!4273 = !DILocation(line: 1511, column: 70, scope: !4229)
!4274 = !DILocation(line: 1511, column: 65, scope: !4229)
!4275 = !DILocation(line: 1511, column: 76, scope: !4229, atomGroup: 12, atomRank: 2)
!4276 = !DILocation(line: 0, scope: !4229)
!4277 = !DILocation(line: 1513, column: 36, scope: !4229)
!4278 = !DILocation(line: 1513, column: 21, scope: !4229)
!4279 = !DILocation(line: 1514, column: 30, scope: !4280)
!4280 = distinct !DILexicalBlock(scope: !4229, file: !5, line: 1514, column: 25)
!4281 = !DILocation(line: 1514, column: 36, scope: !4280)
!4282 = !DILocation(line: 1514, column: 36, scope: !4280, atomGroup: 13, atomRank: 2)
!4283 = !DILocation(line: 0, scope: !4280)
!4284 = !DILocation(line: 1514, column: 36, scope: !4280, atomGroup: 13, atomRank: 1)
!4285 = !DILocation(line: 1515, column: 87, scope: !4286)
!4286 = distinct !DILexicalBlock(scope: !4280, file: !5, line: 1514, column: 41)
!4287 = !DILocation(line: 1515, column: 83, scope: !4286)
!4288 = !DILocation(line: 1515, column: 97, scope: !4286)
!4289 = !DILocation(line: 1515, column: 101, scope: !4286)
!4290 = !DILocation(line: 1515, column: 111, scope: !4286)
!4291 = !DILocation(line: 1516, column: 63, scope: !4286)
!4292 = !DILocation(line: 1516, column: 73, scope: !4286)
!4293 = !DILocation(line: 1516, column: 76, scope: !4286)
!4294 = !DILocation(line: 1516, column: 92, scope: !4286)
!4295 = !DILocation(line: 1516, column: 87, scope: !4286)
!4296 = !DILocation(line: 1517, column: 60, scope: !4286)
!4297 = !DILocation(line: 1517, column: 66, scope: !4286)
!4298 = !DILocation(line: 1517, column: 73, scope: !4286)
!4299 = !DILocation(line: 1517, column: 117, scope: !4286)
!4300 = !DILocation(line: 1517, column: 104, scope: !4286)
!4301 = !DILocation(line: 1517, column: 129, scope: !4286)
!4302 = !DILocation(line: 1517, column: 125, scope: !4286)
!4303 = !DILocation(line: 1517, column: 137, scope: !4286)
!4304 = !DILocation(line: 1517, column: 122, scope: !4286)
!4305 = !DILocation(line: 1517, column: 80, scope: !4286)
!4306 = !DILocation(line: 1517, column: 79, scope: !4286)
!4307 = !DILocation(line: 1515, column: 25, scope: !4286)
!4308 = !DILocation(line: 1518, column: 21, scope: !4286)
!4309 = !DILocation(line: 1519, column: 69, scope: !4310)
!4310 = distinct !DILexicalBlock(scope: !4280, file: !5, line: 1518, column: 28)
!4311 = !DILocation(line: 1519, column: 94, scope: !4310)
!4312 = !DILocation(line: 1519, column: 100, scope: !4310)
!4313 = !DILocation(line: 1519, column: 86, scope: !4310)
!4314 = !DILocation(line: 1519, column: 102, scope: !4310)
!4315 = !DILocation(line: 1519, column: 122, scope: !4310)
!4316 = !DILocation(line: 1519, column: 108, scope: !4310)
!4317 = !DILocation(line: 1519, column: 124, scope: !4310)
!4318 = !DILocation(line: 1520, column: 74, scope: !4310)
!4319 = !DILocation(line: 1520, column: 78, scope: !4310)
!4320 = !DILocation(line: 1520, column: 88, scope: !4310)
!4321 = !DILocation(line: 1520, column: 96, scope: !4310)
!4322 = !DILocation(line: 1520, column: 91, scope: !4310)
!4323 = !DILocation(line: 1520, column: 110, scope: !4310)
!4324 = !DILocation(line: 1521, column: 56, scope: !4310)
!4325 = !DILocation(line: 1521, column: 63, scope: !4310)
!4326 = !DILocation(line: 1521, column: 69, scope: !4310)
!4327 = !DILocation(line: 1521, column: 76, scope: !4310)
!4328 = !DILocation(line: 1521, column: 120, scope: !4310)
!4329 = !DILocation(line: 1521, column: 107, scope: !4310)
!4330 = !DILocation(line: 1521, column: 132, scope: !4310)
!4331 = !DILocation(line: 1521, column: 128, scope: !4310)
!4332 = !DILocation(line: 1521, column: 140, scope: !4310)
!4333 = !DILocation(line: 1521, column: 125, scope: !4310)
!4334 = !DILocation(line: 1521, column: 83, scope: !4310)
!4335 = !DILocation(line: 1521, column: 82, scope: !4310)
!4336 = !DILocation(line: 1522, column: 49, scope: !4310)
!4337 = !DILocation(line: 1519, column: 25, scope: !4310)
!4338 = !DILocation(line: 1524, column: 33, scope: !4339)
!4339 = distinct !DILexicalBlock(scope: !4230, file: !5, line: 1524, column: 28)
!4340 = !DILocation(line: 1524, column: 39, scope: !4339)
!4341 = !DILocation(line: 1524, column: 39, scope: !4339, atomGroup: 14, atomRank: 2)
!4342 = !DILocation(line: 0, scope: !4339)
!4343 = !DILocation(line: 1524, column: 39, scope: !4339, atomGroup: 14, atomRank: 1)
!4344 = !DILocation(line: 1525, column: 21, scope: !4345)
!4345 = distinct !DILexicalBlock(scope: !4339, file: !5, line: 1524, column: 44)
!4346 = !DILocation(line: 1527, column: 17, scope: !4345)
!4347 = !DILocation(line: 1528, column: 21, scope: !4348)
!4348 = distinct !DILexicalBlock(scope: !4339, file: !5, line: 1527, column: 24)
!4349 = !DILocation(line: 1508, column: 44, scope: !4234)
!4350 = !DILocation(line: 1508, scope: !4235, atomGroup: 7, atomRank: 2)
!4351 = !DILocation(line: 1508, column: 31, scope: !4234, atomGroup: 8, atomRank: 1)
!4352 = !DILocation(line: 1508, column: 9, scope: !4235, atomGroup: 9, atomRank: 1)
!4353 = distinct !{!4353, !4354, !4355}
!4354 = !DILocation(line: 1508, column: 9, scope: !4235)
!4355 = !DILocation(line: 1532, column: 9, scope: !4235)
!4356 = !DILocation(line: 1507, column: 49, scope: !4236)
!4357 = !DILocation(line: 1507, scope: !4220, atomGroup: 4, atomRank: 2)
!4358 = !DILocation(line: 1507, column: 32, scope: !4236, atomGroup: 5, atomRank: 1)
!4359 = !DILocation(line: 1507, column: 5, scope: !4220, atomGroup: 6, atomRank: 1)
!4360 = distinct !{!4360, !4361, !4362}
!4361 = !DILocation(line: 1507, column: 5, scope: !4220)
!4362 = !DILocation(line: 1533, column: 5, scope: !4220)
!4363 = !DILocation(line: 1534, column: 5, scope: !4220)
!4364 = !DILocation(line: 1535, column: 1, scope: !4220)
!4365 = !DILocation(line: 1535, column: 1, scope: !4220, atomGroup: 19, atomRank: 1)
!4366 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !5, file: !5, line: 1300, type: !3049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4367 = !DISubprogram(name: "EftPart10_DrawBillboardClipped", scope: !5, file: !5, line: 1308, type: !2053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4368 = !DISubprogram(name: "EftPart10_DrawBillboard", scope: !5, file: !5, line: 1310, type: !4369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4369 = !DISubroutineType(types: !4370)
!4370 = !{null, !117, !117, !37, !81, !81, !37, !37, !37, !81, !37, !37, !81, !17, !37}
!4371 = !DISubprogram(name: "EftPart10_DrawQuadClipped", scope: !5, file: !5, line: 1314, type: !4372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4372 = !DISubroutineType(types: !4373)
!4373 = !{null, !117, !57, !57, !57, !81, !81, !81, !2822}
!4374 = !DISubprogram(name: "EftPart10_DrawQuad", scope: !5, file: !5, line: 1321, type: !4372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4375 = distinct !DISubprogram(name: "EftPart10_Reset", scope: !5, file: !5, line: 1538, type: !2529, scopeLine: 1538, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4376, keyInstructions: true)
!4376 = !{!4377}
!4377 = !DILocalVariable(name: "task", arg: 1, scope: !4375, file: !5, line: 1538, type: !2494)
!4378 = !DILocation(line: 0, scope: !4375)
!4379 = !DILocation(line: 1539, column: 5, scope: !4375)
!4380 = !DILocation(line: 1540, column: 1, scope: !4375, atomGroup: 1, atomRank: 1)
!4381 = distinct !DISubprogram(name: "EftPart10_Term", scope: !5, file: !5, line: 1543, type: !2529, scopeLine: 1543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4382, keyInstructions: true)
!4382 = !{!4383, !4384, !4385, !4386}
!4383 = !DILocalVariable(name: "task", arg: 1, scope: !4381, file: !5, line: 1543, type: !2494)
!4384 = !DILocalVariable(name: "w", scope: !4381, file: !5, line: 1544, type: !3200)
!4385 = !DILocalVariable(name: "grp", scope: !4381, file: !5, line: 1545, type: !3256)
!4386 = !DILocalVariable(name: "p", scope: !4381, file: !5, line: 1546, type: !3078)
!4387 = !DILocation(line: 0, scope: !4381)
!4388 = !DILocation(line: 1544, column: 42, scope: !4381)
!4389 = !DILocation(line: 1544, column: 42, scope: !4381, atomGroup: 1, atomRank: 2)
!4390 = !DILocation(line: 1548, column: 19, scope: !4381)
!4391 = !DILocation(line: 1548, scope: !4381, atomGroup: 167, atomRank: 2)
!4392 = !DILocation(line: 1548, column: 32, scope: !4393, atomGroup: 168, atomRank: 1)
!4393 = distinct !DILexicalBlock(scope: !4381, file: !5, line: 1548, column: 5)
!4394 = !DILocation(line: 1548, column: 5, scope: !4381, atomGroup: 169, atomRank: 1)
!4395 = !DILocation(line: 1549, column: 23, scope: !4396)
!4396 = distinct !DILexicalBlock(scope: !4393, file: !5, line: 1548, column: 55)
!4397 = !DILocation(line: 1549, scope: !4396, atomGroup: 164, atomRank: 2)
!4398 = !DILocation(line: 1549, column: 31, scope: !4399, atomGroup: 165, atomRank: 1)
!4399 = distinct !DILexicalBlock(scope: !4396, file: !5, line: 1549, column: 9)
!4400 = !DILocation(line: 1549, column: 9, scope: !4396, atomGroup: 166, atomRank: 1)
!4401 = !DILocation(line: 1550, column: 16, scope: !4402)
!4402 = distinct !DILexicalBlock(scope: !4399, file: !5, line: 1549, column: 50)
!4403 = !DILocation(line: 1550, column: 22, scope: !4402, atomGroup: 8, atomRank: 1)
!4404 = !DILocation(line: 1551, column: 58, scope: !4402)
!4405 = !DILocation(line: 1551, column: 13, scope: !4402)
!4406 = !DILocation(line: 1549, column: 44, scope: !4399)
!4407 = !DILocation(line: 1549, scope: !4396, atomGroup: 5, atomRank: 2)
!4408 = !DILocation(line: 1549, column: 31, scope: !4399, atomGroup: 6, atomRank: 1)
!4409 = !DILocation(line: 1549, column: 9, scope: !4396, atomGroup: 7, atomRank: 1)
!4410 = distinct !{!4410, !4411, !4412}
!4411 = !DILocation(line: 1549, column: 9, scope: !4396)
!4412 = !DILocation(line: 1552, column: 9, scope: !4396)
!4413 = !DILocation(line: 1553, column: 18, scope: !4414)
!4414 = distinct !DILexicalBlock(scope: !4396, file: !5, line: 1553, column: 13)
!4415 = !DILocation(line: 1553, column: 23, scope: !4414, atomGroup: 11, atomRank: 2)
!4416 = !DILocation(line: 1553, column: 23, scope: !4414, atomGroup: 11, atomRank: 1)
!4417 = !DILocation(line: 1554, column: 24, scope: !4418, atomGroup: 12, atomRank: 1)
!4418 = distinct !DILexicalBlock(scope: !4414, file: !5, line: 1553, column: 29)
!4419 = !DILocation(line: 1555, column: 61, scope: !4418)
!4420 = !DILocation(line: 1555, column: 13, scope: !4418)
!4421 = !DILocation(line: 1556, column: 9, scope: !4418)
!4422 = !DILocation(line: 1548, column: 49, scope: !4393)
!4423 = !DILocation(line: 1548, scope: !4381, atomGroup: 2, atomRank: 2)
!4424 = !DILocation(line: 1548, column: 32, scope: !4393, atomGroup: 3, atomRank: 1)
!4425 = !DILocation(line: 1548, column: 5, scope: !4381, atomGroup: 4, atomRank: 1)
!4426 = distinct !{!4426, !4427, !4428}
!4427 = !DILocation(line: 1548, column: 5, scope: !4381)
!4428 = !DILocation(line: 1557, column: 5, scope: !4381)
!4429 = !DILocation(line: 1558, column: 8, scope: !4381)
!4430 = !DILocation(line: 1558, column: 14, scope: !4381, atomGroup: 15, atomRank: 1)
!4431 = !DILocation(line: 1559, column: 1, scope: !4381, atomGroup: 16, atomRank: 1)
!4432 = !DISubprogram(name: "EftPart10_UnlinkPtcl", scope: !5, file: !5, line: 1327, type: !4433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4433 = !DISubroutineType(types: !4434)
!4434 = !{null, !4435, !4435, !4436}
!4435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3078, size: 64)
!4436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3079, size: 64)
!4437 = !DISubprogram(name: "EftPart10_UnlinkGroup", scope: !5, file: !5, line: 1328, type: !4438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4438 = !DISubroutineType(types: !4439)
!4439 = !{null, !4440, !4440, !3643}
!4440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3256, size: 64)
!4441 = !DILocation(line: 0, scope: !3640)
!4442 = !DILocation(line: 1772, column: 9, scope: !3651)
!4443 = !DILocation(line: 1772, column: 24, scope: !3651)
!4444 = !DILocation(line: 1772, column: 32, scope: !3651, atomGroup: 1, atomRank: 2)
!4445 = !DILocation(line: 1772, column: 32, scope: !3651, atomGroup: 1, atomRank: 1)
!4446 = !DILocation(line: 1773, column: 32, scope: !3656, atomGroup: 2, atomRank: 1)
!4447 = !DILocation(line: 1775, column: 9, scope: !3640)
!4448 = !DILocation(line: 1775, column: 24, scope: !3640, atomGroup: 3, atomRank: 3)
!4449 = !DILocation(line: 1774, column: 5, scope: !3656)
!4450 = !DILocation(line: 1775, column: 9, scope: !3640, atomGroup: 3, atomRank: 2)
!4451 = !DILocation(line: 1776, column: 5, scope: !3640)
!4452 = !DILocation(line: 1777, column: 14, scope: !3663, atomGroup: 4, atomRank: 2)
!4453 = !DILocation(line: 1778, column: 10, scope: !3663, atomGroup: 5, atomRank: 2)
!4454 = !DILocation(line: 1779, column: 15, scope: !3666, atomGroup: 6, atomRank: 2)
!4455 = !DILocation(line: 1779, column: 15, scope: !3666, atomGroup: 6, atomRank: 1)
!4456 = !DILocation(line: 1782, column: 16, scope: !3669)
!4457 = !DILocation(line: 1782, column: 22, scope: !3669, atomGroup: 8, atomRank: 2)
!4458 = !DILocation(line: 1782, column: 22, scope: !3669, atomGroup: 8, atomRank: 1)
!4459 = !DILocation(line: 1783, column: 22, scope: !3673, atomGroup: 9, atomRank: 1)
!4460 = !DILocation(line: 1784, column: 16, scope: !3673)
!4461 = !DILocation(line: 1784, column: 21, scope: !3673, atomGroup: 10, atomRank: 1)
!4462 = !DILocation(line: 1785, column: 16, scope: !3673)
!4463 = !DILocation(line: 1785, column: 21, scope: !3673, atomGroup: 11, atomRank: 1)
!4464 = !DILocation(line: 1786, column: 16, scope: !3673)
!4465 = !DILocation(line: 1786, column: 21, scope: !3673, atomGroup: 12, atomRank: 1)
!4466 = !DILocation(line: 1787, column: 16, scope: !3673)
!4467 = !DILocation(line: 1787, column: 21, scope: !3673, atomGroup: 13, atomRank: 1)
!4468 = !DILocation(line: 1788, column: 37, scope: !3673)
!4469 = !DILocation(line: 1788, column: 50, scope: !3673)
!4470 = !DILocation(line: 1788, column: 59, scope: !3673)
!4471 = !DILocation(line: 1788, column: 13, scope: !3673)
!4472 = !DILocation(line: 1789, column: 38, scope: !3673, atomGroup: 14, atomRank: 2)
!4473 = !DILocation(line: 1789, column: 13, scope: !3673)
!4474 = !DILocation(line: 1789, column: 28, scope: !3673)
!4475 = !DILocation(line: 1789, column: 36, scope: !3673, atomGroup: 14, atomRank: 1)
!4476 = !DILocation(line: 1790, column: 13, scope: !3673, atomGroup: 15, atomRank: 1)
!4477 = !DILocation(line: 1792, column: 14, scope: !3640)
!4478 = !DILocation(line: 1792, column: 16, scope: !3640, atomGroup: 16, atomRank: 1)
!4479 = !DILocation(line: 1792, column: 5, scope: !3663, atomGroup: 17, atomRank: 1)
!4480 = distinct !{!4480, !4451, !4481}
!4481 = !DILocation(line: 1792, column: 41, scope: !3640)
!4482 = !DILocation(line: 1794, column: 1, scope: !3640, atomGroup: 19, atomRank: 1)
!4483 = !DISubprogram(name: "EftPart10_Emit", scope: !5, file: !5, line: 1330, type: !4484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4484 = !DISubroutineType(types: !4485)
!4485 = !{null, !3412, !3643, !37, !37}
!4486 = !DISubprogram(name: "Mathf_Asin", scope: !5, file: !5, line: 1297, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4487 = !DISubprogram(name: "Port_atan2f", scope: !5, file: !5, line: 1298, type: !4488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4488 = !DISubroutineType(types: !4489)
!4489 = !{!38, !37, !37}
!4490 = !DISubprogram(name: "EftPart10_BuildCorners", scope: !5, file: !5, line: 1331, type: !4491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4491 = !DISubroutineType(types: !4492)
!4492 = !{null, !4436, !3412}
!4493 = !DISubprogram(name: "EftPart10_LinkGroup", scope: !5, file: !5, line: 1329, type: !4438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
