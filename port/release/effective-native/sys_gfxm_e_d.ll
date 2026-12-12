; ModuleID = '/src/src/sys/gfxm_e_d.c'
source_filename = "/src/src/sys/gfxm_e_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StgRelocTimer = type { i32, i32, [2 x i32] }
%struct.StgRelocA = type { i16, i16, i32 }
%struct.StgRelocA1 = type { i16, i16, i32, i32, i32 }
%struct.StgRelocA2 = type { [2 x i32], i32, i32 }
%struct.StgRelocB = type { i32, i32 }
%struct.StgRelocB1 = type { i16, i16, i32, i32, [20 x i8] }
%struct.StgRelocC = type { [68 x i8], i32, [8 x i8] }
%struct.StgRelocD = type { i32, i32, i32, i32, i32, i32, i32, [36 x i8] }
%struct.StgRelocD1 = type { [2 x i32], i32, i32 }
%struct.StgRelocE = type { [12 x i8], [2 x i32], [2 x i32], [2 x i32], i32, i32, [36 x i8] }

@gBtlStage = external local_unnamed_addr global i32, align 4

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgOctree_Relocate(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !168 {
  br label %3

3:                                                ; preds = %107, %2
  %4 = phi ptr [ %0, %2 ], [ %110, %107 ]
    #dbg_value(ptr %4, !175, !DIExpression(), !180)
    #dbg_value(ptr %1, !176, !DIExpression(), !180)
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !181
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !183
  br i1 %6, label %12, label %7, !dbg !184

7:                                                ; preds = %3
  %8 = ptrtoint ptr addrspace(271) %5 to i32, !dbg !185
  %9 = sext i32 %8 to i64, !dbg !187
  %10 = getelementptr inbounds i32, ptr %1, i64 %9, !dbg !188
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !189
  store ptr addrspace(271) %11, ptr %4, align 4, !dbg !190
  br label %12, !dbg !191

12:                                               ; preds = %7, %3
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !192
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !192
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !194
  br i1 %15, label %21, label %16, !dbg !195

16:                                               ; preds = %12
  %17 = ptrtoint ptr addrspace(271) %14 to i32, !dbg !196
  %18 = sext i32 %17 to i64, !dbg !198
  %19 = getelementptr inbounds i32, ptr %1, i64 %18, !dbg !199
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !200
  store ptr addrspace(271) %20, ptr %13, align 4, !dbg !201
  br label %21, !dbg !202

21:                                               ; preds = %16, %12
    #dbg_value(i32 0, !177, !DIExpression(), !180)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 56
  %23 = load i32, ptr %22, align 4, !dbg !203
  %24 = icmp sgt i32 %23, 0, !dbg !205
  br i1 %24, label %29, label %25, !dbg !206

25:                                               ; preds = %29, %21
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 4
    #dbg_value(i64 0, !177, !DIExpression(), !180)
    #dbg_value(i64 0, !178, !DIExpression(), !180)
    #dbg_value(i64 0, !179, !DIExpression(), !180)
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !207
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !215
  br i1 %28, label %49, label %44, !dbg !216

29:                                               ; preds = %21, %29
  %30 = phi i32 [ %41, %29 ], [ 0, %21 ]
    #dbg_value(i32 %30, !177, !DIExpression(), !180)
  %31 = load ptr addrspace(271), ptr %13, align 4, !dbg !217
  %32 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %31, i32 %30, !dbg !220
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !220
  %34 = ptrtoint ptr addrspace(271) %33 to i32, !dbg !221
  %35 = add i32 %34, -1, !dbg !221
  %36 = icmp ult i32 %35, -2, !dbg !221
  %37 = sext i32 %34 to i64, !dbg !221
  %38 = getelementptr inbounds i32, ptr %1, i64 %37, !dbg !221
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !221
  %40 = select i1 %36, ptr addrspace(271) %39, ptr addrspace(271) null, !dbg !221
  store ptr addrspace(271) %40, ptr addrspace(271) %32, align 4, !dbg !222
  %41 = add nuw nsw i32 %30, 1, !dbg !223
    #dbg_value(i32 %41, !177, !DIExpression(), !180)
  %42 = load i32, ptr %22, align 4, !dbg !203
  %43 = icmp slt i32 %41, %42, !dbg !224
  br i1 %43, label %29, label %25, !dbg !225, !llvm.loop !226

44:                                               ; preds = %25
  %45 = ptrtoint ptr addrspace(271) %27 to i32, !dbg !229
  %46 = sext i32 %45 to i64, !dbg !231
  %47 = getelementptr inbounds i32, ptr %1, i64 %46, !dbg !232
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !233
  store ptr addrspace(271) %48, ptr %26, align 4, !dbg !234
  tail call void @StgOctree_Relocate(ptr noundef nonnull %47, ptr noundef %1) #3, !dbg !235
  br label %49, !dbg !236

49:                                               ; preds = %25, %44
    #dbg_value(i64 1, !179, !DIExpression(), !180)
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !207
  %51 = load ptr addrspace(271), ptr %50, align 4, !dbg !207
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !237
  br i1 %52, label %58, label %53, !dbg !238

53:                                               ; preds = %49
  %54 = ptrtoint ptr addrspace(271) %51 to i32, !dbg !229
  %55 = sext i32 %54 to i64, !dbg !231
  %56 = getelementptr inbounds i32, ptr %1, i64 %55, !dbg !239
  %57 = addrspacecast ptr %56 to ptr addrspace(271), !dbg !240
  store ptr addrspace(271) %57, ptr %50, align 4, !dbg !241
  tail call void @StgOctree_Relocate(ptr noundef nonnull %56, ptr noundef %1) #3, !dbg !235
  br label %58, !dbg !236

58:                                               ; preds = %53, %49
    #dbg_value(i64 2, !179, !DIExpression(), !180)
    #dbg_value(i64 1, !178, !DIExpression(), !180)
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 12
    #dbg_value(i64 0, !179, !DIExpression(), !180)
  %60 = load ptr addrspace(271), ptr %59, align 4, !dbg !207
  %61 = icmp eq ptr addrspace(271) %60, null, !dbg !242
  br i1 %61, label %67, label %62, !dbg !243

62:                                               ; preds = %58
  %63 = ptrtoint ptr addrspace(271) %60 to i32, !dbg !229
  %64 = sext i32 %63 to i64, !dbg !231
  %65 = getelementptr inbounds i32, ptr %1, i64 %64, !dbg !244
  %66 = addrspacecast ptr %65 to ptr addrspace(271), !dbg !245
  store ptr addrspace(271) %66, ptr %59, align 4, !dbg !246
  tail call void @StgOctree_Relocate(ptr noundef nonnull %65, ptr noundef %1) #3, !dbg !235
  br label %67, !dbg !236

67:                                               ; preds = %62, %58
    #dbg_value(i64 1, !179, !DIExpression(), !180)
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !207
  %69 = load ptr addrspace(271), ptr %68, align 4, !dbg !207
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !247
  br i1 %70, label %76, label %71, !dbg !248

71:                                               ; preds = %67
  %72 = ptrtoint ptr addrspace(271) %69 to i32, !dbg !229
  %73 = sext i32 %72 to i64, !dbg !231
  %74 = getelementptr inbounds i32, ptr %1, i64 %73, !dbg !249
  %75 = addrspacecast ptr %74 to ptr addrspace(271), !dbg !250
  store ptr addrspace(271) %75, ptr %68, align 4, !dbg !251
  tail call void @StgOctree_Relocate(ptr noundef nonnull %74, ptr noundef %1) #3, !dbg !235
  br label %76, !dbg !236

76:                                               ; preds = %71, %67
    #dbg_value(i64 2, !179, !DIExpression(), !180)
    #dbg_value(i64 2, !178, !DIExpression(), !180)
    #dbg_value(i64 1, !177, !DIExpression(), !180)
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 20
    #dbg_value(i64 0, !178, !DIExpression(), !180)
    #dbg_value(i64 0, !179, !DIExpression(), !180)
  %78 = load ptr addrspace(271), ptr %77, align 4, !dbg !207
  %79 = icmp eq ptr addrspace(271) %78, null, !dbg !252
  br i1 %79, label %85, label %80, !dbg !253

80:                                               ; preds = %76
  %81 = ptrtoint ptr addrspace(271) %78 to i32, !dbg !229
  %82 = sext i32 %81 to i64, !dbg !231
  %83 = getelementptr inbounds i32, ptr %1, i64 %82, !dbg !254
  %84 = addrspacecast ptr %83 to ptr addrspace(271), !dbg !255
  store ptr addrspace(271) %84, ptr %77, align 4, !dbg !256
  tail call void @StgOctree_Relocate(ptr noundef nonnull %83, ptr noundef %1) #3, !dbg !235
  br label %85, !dbg !236

85:                                               ; preds = %80, %76
    #dbg_value(i64 1, !179, !DIExpression(), !180)
  %86 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !207
  %87 = load ptr addrspace(271), ptr %86, align 4, !dbg !207
  %88 = icmp eq ptr addrspace(271) %87, null, !dbg !257
  br i1 %88, label %94, label %89, !dbg !258

89:                                               ; preds = %85
  %90 = ptrtoint ptr addrspace(271) %87 to i32, !dbg !229
  %91 = sext i32 %90 to i64, !dbg !231
  %92 = getelementptr inbounds i32, ptr %1, i64 %91, !dbg !259
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !260
  store ptr addrspace(271) %93, ptr %86, align 4, !dbg !261
  tail call void @StgOctree_Relocate(ptr noundef nonnull %92, ptr noundef %1) #3, !dbg !235
  br label %94, !dbg !236

94:                                               ; preds = %89, %85
    #dbg_value(i64 2, !179, !DIExpression(), !180)
    #dbg_value(i64 1, !178, !DIExpression(), !180)
  %95 = getelementptr inbounds nuw i8, ptr %4, i64 28
    #dbg_value(i64 0, !179, !DIExpression(), !180)
  %96 = load ptr addrspace(271), ptr %95, align 4, !dbg !207
  %97 = icmp eq ptr addrspace(271) %96, null, !dbg !262
  br i1 %97, label %103, label %98, !dbg !263

98:                                               ; preds = %94
  %99 = ptrtoint ptr addrspace(271) %96 to i32, !dbg !229
  %100 = sext i32 %99 to i64, !dbg !231
  %101 = getelementptr inbounds i32, ptr %1, i64 %100, !dbg !264
  %102 = addrspacecast ptr %101 to ptr addrspace(271), !dbg !265
  store ptr addrspace(271) %102, ptr %95, align 4, !dbg !266
  tail call void @StgOctree_Relocate(ptr noundef nonnull %101, ptr noundef %1) #3, !dbg !235
  br label %103, !dbg !236

103:                                              ; preds = %98, %94
    #dbg_value(i64 1, !179, !DIExpression(), !180)
  %104 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !207
  %105 = load ptr addrspace(271), ptr %104, align 4, !dbg !207
  %106 = icmp eq ptr addrspace(271) %105, null, !dbg !267
  br i1 %106, label %112, label %107, !dbg !268

107:                                              ; preds = %103
  %108 = ptrtoint ptr addrspace(271) %105 to i32, !dbg !229
  %109 = sext i32 %108 to i64, !dbg !231
  %110 = getelementptr inbounds i32, ptr %1, i64 %109, !dbg !269
  %111 = addrspacecast ptr %110 to ptr addrspace(271), !dbg !270
  store ptr addrspace(271) %111, ptr %104, align 4, !dbg !271
  br label %3, !dbg !235

112:                                              ; preds = %103
    #dbg_value(i64 2, !179, !DIExpression(), !180)
    #dbg_value(i64 2, !178, !DIExpression(), !180)
    #dbg_value(i64 2, !177, !DIExpression(), !180)
  ret void, !dbg !272
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_Relocate(ptr noundef %0) local_unnamed_addr #1 !dbg !273 {
    #dbg_value(ptr %0, !277, !DIExpression(), !320)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !321
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !322
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !323
  store ptr addrspace(271) %2, ptr addrspace(271) %4, align 4, !dbg !324
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !325
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !326
  br i1 %6, label %394, label %7, !dbg !327

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !328
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !328
  %10 = ptrtoint ptr addrspace(271) %9 to i32, !dbg !329
  %11 = sext i32 %10 to i64, !dbg !330
  %12 = getelementptr inbounds i32, ptr %0, i64 %11, !dbg !331
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !332
  store ptr addrspace(271) %13, ptr addrspace(271) %8, align 4, !dbg !333
  %14 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !334
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !335
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !335
  %17 = ptrtoint ptr addrspace(271) %16 to i32, !dbg !336
  %18 = sext i32 %17 to i64, !dbg !337
  %19 = getelementptr inbounds i32, ptr %0, i64 %18, !dbg !338
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !339
  store ptr addrspace(271) %20, ptr addrspace(271) %15, align 4, !dbg !340
  %21 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !341
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 36, !dbg !342
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !342
  %24 = ptrtoint ptr addrspace(271) %23 to i32, !dbg !343
  %25 = sext i32 %24 to i64, !dbg !344
  %26 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !345
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !346
  store ptr addrspace(271) %27, ptr addrspace(271) %22, align 4, !dbg !347
  %28 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !348
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 44, !dbg !349
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !349
  %31 = ptrtoint ptr addrspace(271) %30 to i32, !dbg !350
  %32 = sext i32 %31 to i64, !dbg !351
  %33 = getelementptr inbounds i32, ptr %0, i64 %32, !dbg !352
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !353
  store ptr addrspace(271) %34, ptr addrspace(271) %29, align 4, !dbg !354
  %35 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !355
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 52, !dbg !356
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !356
  %38 = ptrtoint ptr addrspace(271) %37 to i32, !dbg !357
  %39 = sext i32 %38 to i64, !dbg !358
  %40 = getelementptr inbounds i32, ptr %0, i64 %39, !dbg !359
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !360
  store ptr addrspace(271) %41, ptr addrspace(271) %36, align 4, !dbg !361
  %42 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !362
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 60, !dbg !363
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !363
  %45 = ptrtoint ptr addrspace(271) %44 to i32, !dbg !364
  %46 = sext i32 %45 to i64, !dbg !365
  %47 = getelementptr inbounds i32, ptr %0, i64 %46, !dbg !366
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !367
  store ptr addrspace(271) %48, ptr addrspace(271) %43, align 4, !dbg !368
  %49 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !369
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 64, !dbg !370
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !370
  %52 = ptrtoint ptr addrspace(271) %51 to i32, !dbg !371
  %53 = sext i32 %52 to i64, !dbg !372
  %54 = getelementptr inbounds i32, ptr %0, i64 %53, !dbg !373
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !374
  store ptr addrspace(271) %55, ptr addrspace(271) %50, align 4, !dbg !375
  %56 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !376
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 72, !dbg !377
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !377
  %59 = ptrtoint ptr addrspace(271) %58 to i32, !dbg !378
  %60 = sext i32 %59 to i64, !dbg !379
  %61 = getelementptr inbounds i32, ptr %0, i64 %60, !dbg !380
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !381
  store ptr addrspace(271) %62, ptr addrspace(271) %57, align 4, !dbg !382
  %63 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !383
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 80, !dbg !384
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !384
  %66 = ptrtoint ptr addrspace(271) %65 to i32, !dbg !385
  %67 = sext i32 %66 to i64, !dbg !386
  %68 = getelementptr inbounds i32, ptr %0, i64 %67, !dbg !387
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !388
  store ptr addrspace(271) %69, ptr addrspace(271) %64, align 4, !dbg !389
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %70 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !390
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !391
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !391
  %73 = icmp eq i32 %72, 0, !dbg !392
  br i1 %73, label %74, label %79, !dbg !393

74:                                               ; preds = %79, %7
  %75 = phi ptr addrspace(271) [ %70, %7 ], [ %92, %79 ], !dbg !394
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 24, !dbg !395
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !395
  %78 = icmp eq i32 %77, 0, !dbg !396
  br i1 %78, label %96, label %101, !dbg !397

79:                                               ; preds = %7, %79
  %80 = phi ptr addrspace(271) [ %92, %79 ], [ %70, %7 ]
  %81 = phi i32 [ %91, %79 ], [ 0, %7 ]
    #dbg_value(i32 %81, !278, !DIExpression(), !320)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 20, !dbg !398
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !398
  %84 = getelementptr inbounds nuw %struct.StgRelocTimer, ptr addrspace(271) %83, i32 %81, !dbg !399
    #dbg_value(ptr addrspace(271) %84, !281, !DIExpression(), !400)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 4, !dbg !401
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !401
  %87 = ptrtoint ptr addrspace(271) %86 to i32, !dbg !402
  %88 = sext i32 %87 to i64, !dbg !403
  %89 = getelementptr inbounds i32, ptr %0, i64 %88, !dbg !404
  %90 = addrspacecast ptr %89 to ptr addrspace(271), !dbg !405
  store ptr addrspace(271) %90, ptr addrspace(271) %85, align 4, !dbg !406
  %91 = add nuw i32 %81, 1, !dbg !407
    #dbg_value(i32 %91, !278, !DIExpression(), !320)
  %92 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !390
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !391
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !391
  %95 = icmp ult i32 %91, %94, !dbg !408
  br i1 %95, label %79, label %74, !dbg !409, !llvm.loop !410

96:                                               ; preds = %163, %74
  %97 = phi ptr addrspace(271) [ %75, %74 ], [ %165, %163 ], !dbg !413
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 32, !dbg !414
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !414
  %100 = icmp eq i32 %99, 0, !dbg !415
  br i1 %100, label %169, label %174, !dbg !416

101:                                              ; preds = %74, %163
  %102 = phi ptr addrspace(271) [ %165, %163 ], [ %75, %74 ]
  %103 = phi i32 [ %164, %163 ], [ 0, %74 ]
    #dbg_value(i32 %103, !278, !DIExpression(), !320)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 28, !dbg !417
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !417
  %106 = getelementptr inbounds nuw %struct.StgRelocA, ptr addrspace(271) %105, i32 %103, !dbg !418
    #dbg_value(ptr addrspace(271) %106, !286, !DIExpression(), !419)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 4, !dbg !420
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !420
  %109 = ptrtoint ptr addrspace(271) %108 to i32, !dbg !421
  %110 = sext i32 %109 to i64, !dbg !422
  %111 = getelementptr inbounds i32, ptr %0, i64 %110, !dbg !423
  %112 = addrspacecast ptr %111 to ptr addrspace(271), !dbg !424
  store ptr addrspace(271) %112, ptr addrspace(271) %107, align 4, !dbg !425
    #dbg_value(i32 0, !279, !DIExpression(), !320)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 2
  %114 = load i16, ptr addrspace(271) %113, align 2, !dbg !426
  %115 = icmp eq i16 %114, 0, !dbg !427
  br i1 %115, label %163, label %116, !dbg !428

116:                                              ; preds = %101, %158
  %117 = phi i32 [ %159, %158 ], [ 0, %101 ]
    #dbg_value(i32 %117, !279, !DIExpression(), !320)
  %118 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !429
  %119 = getelementptr inbounds nuw %struct.StgRelocA1, ptr addrspace(271) %118, i32 %117, !dbg !430
    #dbg_value(ptr addrspace(271) %119, !289, !DIExpression(), !431)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 8, !dbg !432
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !432
  %122 = icmp eq ptr addrspace(271) %121, null, !dbg !434
  br i1 %122, label %128, label %123, !dbg !435

123:                                              ; preds = %116
  %124 = ptrtoint ptr addrspace(271) %121 to i32, !dbg !436
  %125 = sext i32 %124 to i64, !dbg !438
  %126 = getelementptr inbounds i32, ptr %0, i64 %125, !dbg !439
  %127 = addrspacecast ptr %126 to ptr addrspace(271), !dbg !440
  store ptr addrspace(271) %127, ptr addrspace(271) %120, align 4, !dbg !441
  br label %128, !dbg !442

128:                                              ; preds = %123, %116
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 4, !dbg !443
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !443
  %131 = ptrtoint ptr addrspace(271) %130 to i32, !dbg !444
  %132 = sext i32 %131 to i64, !dbg !445
  %133 = getelementptr inbounds i32, ptr %0, i64 %132, !dbg !446
  %134 = addrspacecast ptr %133 to ptr addrspace(271), !dbg !447
  store ptr addrspace(271) %134, ptr addrspace(271) %129, align 4, !dbg !448
    #dbg_value(i32 0, !280, !DIExpression(), !320)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 2
  %136 = load i16, ptr addrspace(271) %135, align 2, !dbg !449
  %137 = icmp eq i16 %136, 0, !dbg !450
  br i1 %137, label %158, label %138, !dbg !451

138:                                              ; preds = %128, %138
  %139 = phi i32 [ %154, %138 ], [ 0, %128 ]
    #dbg_value(i32 %139, !280, !DIExpression(), !320)
  %140 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !452
  %141 = getelementptr inbounds nuw %struct.StgRelocA2, ptr addrspace(271) %140, i32 %139, !dbg !453
    #dbg_value(ptr addrspace(271) %141, !292, !DIExpression(), !454)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 8, !dbg !455
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !456
  %144 = ptrtoint ptr addrspace(271) %143 to i32, !dbg !457
    #dbg_value(i32 %144, !295, !DIExpression(), !454)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 12, !dbg !458
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !459
  %147 = ptrtoint ptr addrspace(271) %146 to i32, !dbg !460
    #dbg_value(i32 %147, !296, !DIExpression(), !454)
  %148 = sext i32 %144 to i64, !dbg !461
  %149 = getelementptr inbounds i32, ptr %0, i64 %148, !dbg !462
  %150 = addrspacecast ptr %149 to ptr addrspace(271), !dbg !463
  store ptr addrspace(271) %150, ptr addrspace(271) %142, align 4, !dbg !464
  %151 = sext i32 %147 to i64, !dbg !465
  %152 = getelementptr inbounds i32, ptr %0, i64 %151, !dbg !466
  %153 = addrspacecast ptr %152 to ptr addrspace(271), !dbg !467
  store ptr addrspace(271) %153, ptr addrspace(271) %145, align 4, !dbg !468
  %154 = add nuw nsw i32 %139, 1, !dbg !469
    #dbg_value(i32 %154, !280, !DIExpression(), !320)
  %155 = load i16, ptr addrspace(271) %135, align 2, !dbg !449
  %156 = zext i16 %155 to i32, !dbg !470
  %157 = icmp samesign ult i32 %154, %156, !dbg !471
  br i1 %157, label %138, label %158, !dbg !472, !llvm.loop !473

158:                                              ; preds = %138, %128
  %159 = add nuw nsw i32 %117, 1, !dbg !476
    #dbg_value(i32 %159, !279, !DIExpression(), !320)
  %160 = load i16, ptr addrspace(271) %113, align 2, !dbg !426
  %161 = zext i16 %160 to i32, !dbg !477
  %162 = icmp samesign ult i32 %159, %161, !dbg !478
  br i1 %162, label %116, label %163, !dbg !479, !llvm.loop !480

163:                                              ; preds = %158, %101
  %164 = add nuw i32 %103, 1, !dbg !483
    #dbg_value(i32 %164, !278, !DIExpression(), !320)
  %165 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !394
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 24, !dbg !395
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !395
  %168 = icmp ult i32 %164, %167, !dbg !484
  br i1 %168, label %101, label %96, !dbg !485, !llvm.loop !486

169:                                              ; preds = %226, %96
  %170 = phi ptr addrspace(271) [ %97, %96 ], [ %228, %226 ], !dbg !489
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 48, !dbg !490
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !490
  %173 = icmp eq i32 %172, 0, !dbg !491
  br i1 %173, label %232, label %237, !dbg !492

174:                                              ; preds = %96, %226
  %175 = phi ptr addrspace(271) [ %228, %226 ], [ %97, %96 ]
  %176 = phi i32 [ %227, %226 ], [ 0, %96 ]
    #dbg_value(i32 %176, !278, !DIExpression(), !320)
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 36, !dbg !493
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !493
  %179 = getelementptr inbounds nuw %struct.StgRelocB, ptr addrspace(271) %178, i32 %176, !dbg !494
    #dbg_value(ptr addrspace(271) %179, !297, !DIExpression(), !495)
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4, !dbg !496
  %181 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !496
  %182 = ptrtoint ptr addrspace(271) %181 to i32, !dbg !497
  %183 = sext i32 %182 to i64, !dbg !498
  %184 = getelementptr inbounds i32, ptr %0, i64 %183, !dbg !499
  %185 = addrspacecast ptr %184 to ptr addrspace(271), !dbg !500
  store ptr addrspace(271) %185, ptr addrspace(271) %180, align 4, !dbg !501
    #dbg_value(i32 0, !279, !DIExpression(), !320)
  %186 = load i32, ptr addrspace(271) %179, align 4, !dbg !502
  %187 = icmp eq i32 %186, 0, !dbg !503
  br i1 %187, label %226, label %188, !dbg !504

188:                                              ; preds = %174, %222
  %189 = phi i32 [ %223, %222 ], [ 0, %174 ]
    #dbg_value(i32 %189, !279, !DIExpression(), !320)
  %190 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !505
  %191 = getelementptr inbounds nuw %struct.StgRelocB1, ptr addrspace(271) %190, i32 %189, !dbg !506
    #dbg_value(ptr addrspace(271) %191, !300, !DIExpression(), !507)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 8, !dbg !508
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !508
  %194 = icmp eq ptr addrspace(271) %193, null, !dbg !510
  br i1 %194, label %200, label %195, !dbg !511

195:                                              ; preds = %188
  %196 = ptrtoint ptr addrspace(271) %193 to i32, !dbg !512
  %197 = sext i32 %196 to i64, !dbg !514
  %198 = getelementptr inbounds i32, ptr %0, i64 %197, !dbg !515
  %199 = addrspacecast ptr %198 to ptr addrspace(271), !dbg !516
  store ptr addrspace(271) %199, ptr addrspace(271) %192, align 4, !dbg !517
  br label %200, !dbg !518

200:                                              ; preds = %195, %188
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 4, !dbg !519
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !519
  %203 = ptrtoint ptr addrspace(271) %202 to i32, !dbg !520
  %204 = sext i32 %203 to i64, !dbg !521
  %205 = getelementptr inbounds i32, ptr %0, i64 %204, !dbg !522
  %206 = addrspacecast ptr %205 to ptr addrspace(271), !dbg !523
  store ptr addrspace(271) %206, ptr addrspace(271) %201, align 4, !dbg !524
    #dbg_value(i32 0, !280, !DIExpression(), !320)
  %207 = load i16, ptr addrspace(271) %191, align 4, !dbg !525
  %208 = icmp eq i16 %207, 0, !dbg !527
  br i1 %208, label %222, label %209, !dbg !528

209:                                              ; preds = %200, %209
  %210 = phi i32 [ %218, %209 ], [ 0, %200 ]
    #dbg_value(i32 %210, !280, !DIExpression(), !320)
  %211 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !529
  %212 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %211, i32 %210, !dbg !531
  %213 = load ptr addrspace(271), ptr addrspace(271) %212, align 4, !dbg !531
  %214 = ptrtoint ptr addrspace(271) %213 to i32, !dbg !532
  %215 = sext i32 %214 to i64, !dbg !533
  %216 = getelementptr inbounds i32, ptr %0, i64 %215, !dbg !534
  %217 = addrspacecast ptr %216 to ptr addrspace(271), !dbg !535
  store ptr addrspace(271) %217, ptr addrspace(271) %212, align 4, !dbg !536
  %218 = add nuw nsw i32 %210, 1, !dbg !537
    #dbg_value(i32 %218, !280, !DIExpression(), !320)
  %219 = load i16, ptr addrspace(271) %191, align 4, !dbg !525
  %220 = zext i16 %219 to i32, !dbg !538
  %221 = icmp samesign ult i32 %218, %220, !dbg !539
  br i1 %221, label %209, label %222, !dbg !540, !llvm.loop !541

222:                                              ; preds = %209, %200
  %223 = add nuw nsw i32 %189, 1, !dbg !544
    #dbg_value(i32 %223, !279, !DIExpression(), !320)
  %224 = load i32, ptr addrspace(271) %179, align 4, !dbg !502
  %225 = icmp ult i32 %223, %224, !dbg !545
  br i1 %225, label %188, label %226, !dbg !546, !llvm.loop !547

226:                                              ; preds = %222, %174
  %227 = add nuw i32 %176, 1, !dbg !550
    #dbg_value(i32 %227, !278, !DIExpression(), !320)
  %228 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !413
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 32, !dbg !414
  %230 = load i32, ptr addrspace(271) %229, align 4, !dbg !414
  %231 = icmp ult i32 %227, %230, !dbg !551
  br i1 %231, label %174, label %169, !dbg !552, !llvm.loop !553

232:                                              ; preds = %237, %169
  %233 = phi ptr addrspace(271) [ %170, %169 ], [ %250, %237 ], !dbg !556
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 56, !dbg !557
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !557
  %236 = icmp eq i32 %235, 0, !dbg !558
  br i1 %236, label %254, label %259, !dbg !559

237:                                              ; preds = %169, %237
  %238 = phi ptr addrspace(271) [ %250, %237 ], [ %170, %169 ]
  %239 = phi i32 [ %249, %237 ], [ 0, %169 ]
    #dbg_value(i32 %239, !278, !DIExpression(), !320)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 52, !dbg !560
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !560
  %242 = getelementptr inbounds nuw %struct.StgRelocC, ptr addrspace(271) %241, i32 %239, !dbg !561
    #dbg_value(ptr addrspace(271) %242, !303, !DIExpression(), !562)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 68, !dbg !563
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !563
  %245 = ptrtoint ptr addrspace(271) %244 to i32, !dbg !564
  %246 = sext i32 %245 to i64, !dbg !565
  %247 = getelementptr inbounds i32, ptr %0, i64 %246, !dbg !566
  %248 = addrspacecast ptr %247 to ptr addrspace(271), !dbg !567
  store ptr addrspace(271) %248, ptr addrspace(271) %243, align 4, !dbg !568
  %249 = add nuw i32 %239, 1, !dbg !569
    #dbg_value(i32 %249, !278, !DIExpression(), !320)
  %250 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !489
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 48, !dbg !490
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !490
  %253 = icmp ult i32 %249, %252, !dbg !570
  br i1 %253, label %237, label %232, !dbg !571, !llvm.loop !572

254:                                              ; preds = %305, %232
  %255 = phi ptr addrspace(271) [ %233, %232 ], [ %307, %305 ], !dbg !575
    #dbg_value(i32 0, !278, !DIExpression(), !320)
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 68, !dbg !576
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !576
  %258 = icmp eq i32 %257, 0, !dbg !577
  br i1 %258, label %380, label %311, !dbg !578

259:                                              ; preds = %232, %305
  %260 = phi ptr addrspace(271) [ %307, %305 ], [ %233, %232 ]
  %261 = phi i32 [ %306, %305 ], [ 0, %232 ]
    #dbg_value(i32 %261, !278, !DIExpression(), !320)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 60, !dbg !579
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !579
  %264 = getelementptr inbounds nuw %struct.StgRelocD, ptr addrspace(271) %263, i32 %261, !dbg !580
    #dbg_value(ptr addrspace(271) %264, !306, !DIExpression(), !581)
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 4, !dbg !582
  %266 = load ptr addrspace(271), ptr addrspace(271) %265, align 4, !dbg !583
  %267 = ptrtoint ptr addrspace(271) %266 to i32, !dbg !584
    #dbg_value(i32 %267, !309, !DIExpression(), !585)
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 12, !dbg !586
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !587
  %270 = ptrtoint ptr addrspace(271) %269 to i32, !dbg !588
    #dbg_value(i32 %270, !311, !DIExpression(), !585)
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 16, !dbg !589
  %272 = load ptr addrspace(271), ptr addrspace(271) %271, align 4, !dbg !590
  %273 = ptrtoint ptr addrspace(271) %272 to i32, !dbg !591
    #dbg_value(i32 %273, !312, !DIExpression(), !585)
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 24, !dbg !592
  %275 = load ptr addrspace(271), ptr addrspace(271) %274, align 4, !dbg !593
  %276 = ptrtoint ptr addrspace(271) %275 to i32, !dbg !594
    #dbg_value(i32 %276, !313, !DIExpression(), !585)
  %277 = sext i32 %267 to i64, !dbg !595
  %278 = getelementptr inbounds i32, ptr %0, i64 %277, !dbg !596
  %279 = addrspacecast ptr %278 to ptr addrspace(271), !dbg !597
  store ptr addrspace(271) %279, ptr addrspace(271) %265, align 4, !dbg !598
  %280 = sext i32 %270 to i64, !dbg !599
  %281 = getelementptr inbounds i32, ptr %0, i64 %280, !dbg !600
  %282 = addrspacecast ptr %281 to ptr addrspace(271), !dbg !601
  store ptr addrspace(271) %282, ptr addrspace(271) %268, align 4, !dbg !602
  %283 = sext i32 %273 to i64, !dbg !603
  %284 = getelementptr inbounds i32, ptr %0, i64 %283, !dbg !604
  %285 = addrspacecast ptr %284 to ptr addrspace(271), !dbg !605
  store ptr addrspace(271) %285, ptr addrspace(271) %271, align 4, !dbg !606
  %286 = sext i32 %276 to i64, !dbg !607
  %287 = getelementptr inbounds i32, ptr %0, i64 %286, !dbg !608
  %288 = addrspacecast ptr %287 to ptr addrspace(271), !dbg !609
  store ptr addrspace(271) %288, ptr addrspace(271) %274, align 4, !dbg !610
    #dbg_value(i32 0, !279, !DIExpression(), !320)
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 20
  %290 = load i32, ptr addrspace(271) %289, align 4, !dbg !611
  %291 = icmp sgt i32 %290, 0, !dbg !612
  br i1 %291, label %292, label %305, !dbg !613

292:                                              ; preds = %259, %292
  %293 = phi i32 [ %302, %292 ], [ 0, %259 ]
    #dbg_value(i32 %293, !279, !DIExpression(), !320)
  %294 = load ptr addrspace(271), ptr addrspace(271) %274, align 4, !dbg !614
  %295 = getelementptr inbounds nuw %struct.StgRelocD1, ptr addrspace(271) %294, i32 %293, !dbg !615
    #dbg_value(ptr addrspace(271) %295, !314, !DIExpression(), !616)
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 8, !dbg !617
  %297 = load ptr addrspace(271), ptr addrspace(271) %296, align 4, !dbg !617
  %298 = ptrtoint ptr addrspace(271) %297 to i32, !dbg !618
  %299 = sext i32 %298 to i64, !dbg !619
  %300 = getelementptr inbounds i32, ptr %0, i64 %299, !dbg !620
  %301 = addrspacecast ptr %300 to ptr addrspace(271), !dbg !621
  store ptr addrspace(271) %301, ptr addrspace(271) %296, align 4, !dbg !622
  %302 = add nuw nsw i32 %293, 1, !dbg !623
    #dbg_value(i32 %302, !279, !DIExpression(), !320)
  %303 = load i32, ptr addrspace(271) %289, align 4, !dbg !611
  %304 = icmp slt i32 %302, %303, !dbg !624
  br i1 %304, label %292, label %305, !dbg !625, !llvm.loop !626

305:                                              ; preds = %292, %259
  %306 = add nuw i32 %261, 1, !dbg !629
    #dbg_value(i32 %306, !278, !DIExpression(), !320)
  %307 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !556
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 56, !dbg !557
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !557
  %310 = icmp ult i32 %306, %309, !dbg !630
  br i1 %310, label %259, label %254, !dbg !631, !llvm.loop !632

311:                                              ; preds = %254, %326
  %312 = phi ptr addrspace(271) [ %364, %326 ], [ %255, %254 ]
  %313 = phi i32 [ %363, %326 ], [ 0, %254 ]
    #dbg_value(i32 %313, !278, !DIExpression(), !320)
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 72, !dbg !635
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !635
  %316 = getelementptr inbounds nuw %struct.StgRelocE, ptr addrspace(271) %315, i32 %313, !dbg !636
    #dbg_value(ptr addrspace(271) %316, !317, !DIExpression(), !637)
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 40, !dbg !638
  %318 = load ptr addrspace(271), ptr addrspace(271) %317, align 4, !dbg !638
  %319 = ptrtoint ptr addrspace(271) %318 to i32, !dbg !639
  %320 = sext i32 %319 to i64, !dbg !640
  %321 = getelementptr inbounds i32, ptr %0, i64 %320, !dbg !641
  %322 = addrspacecast ptr %321 to ptr addrspace(271), !dbg !642
  store ptr addrspace(271) %322, ptr addrspace(271) %317, align 4, !dbg !643
    #dbg_value(i32 0, !279, !DIExpression(), !320)
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 36
  %324 = load i32, ptr addrspace(271) %323, align 4, !dbg !644
  %325 = icmp eq i32 %324, 0, !dbg !646
  br i1 %325, label %326, label %368, !dbg !647

326:                                              ; preds = %368, %311
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 12
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 20
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 28
    #dbg_value(i32 0, !279, !DIExpression(), !320)
  %330 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !648
  %331 = ptrtoint ptr addrspace(271) %330 to i32, !dbg !651
  %332 = sext i32 %331 to i64, !dbg !652
  %333 = getelementptr inbounds i32, ptr %0, i64 %332, !dbg !653
  %334 = addrspacecast ptr %333 to ptr addrspace(271), !dbg !654
  store ptr addrspace(271) %334, ptr addrspace(271) %327, align 4, !dbg !655
  %335 = load ptr addrspace(271), ptr addrspace(271) %328, align 4, !dbg !656
  %336 = ptrtoint ptr addrspace(271) %335 to i32, !dbg !657
  %337 = sext i32 %336 to i64, !dbg !658
  %338 = getelementptr inbounds i32, ptr %0, i64 %337, !dbg !659
  %339 = addrspacecast ptr %338 to ptr addrspace(271), !dbg !660
  store ptr addrspace(271) %339, ptr addrspace(271) %328, align 4, !dbg !661
  %340 = load ptr addrspace(271), ptr addrspace(271) %329, align 4, !dbg !662
  %341 = ptrtoint ptr addrspace(271) %340 to i32, !dbg !663
  %342 = sext i32 %341 to i64, !dbg !664
  %343 = getelementptr inbounds i32, ptr %0, i64 %342, !dbg !665
  %344 = addrspacecast ptr %343 to ptr addrspace(271), !dbg !666
  store ptr addrspace(271) %344, ptr addrspace(271) %329, align 4, !dbg !667
    #dbg_value(i32 1, !279, !DIExpression(), !320)
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 16, !dbg !648
  %346 = load ptr addrspace(271), ptr addrspace(271) %345, align 4, !dbg !648
  %347 = ptrtoint ptr addrspace(271) %346 to i32, !dbg !651
  %348 = sext i32 %347 to i64, !dbg !652
  %349 = getelementptr inbounds i32, ptr %0, i64 %348, !dbg !668
  %350 = addrspacecast ptr %349 to ptr addrspace(271), !dbg !669
  store ptr addrspace(271) %350, ptr addrspace(271) %345, align 4, !dbg !670
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 24, !dbg !656
  %352 = load ptr addrspace(271), ptr addrspace(271) %351, align 4, !dbg !656
  %353 = ptrtoint ptr addrspace(271) %352 to i32, !dbg !657
  %354 = sext i32 %353 to i64, !dbg !658
  %355 = getelementptr inbounds i32, ptr %0, i64 %354, !dbg !671
  %356 = addrspacecast ptr %355 to ptr addrspace(271), !dbg !672
  store ptr addrspace(271) %356, ptr addrspace(271) %351, align 4, !dbg !673
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 32, !dbg !662
  %358 = load ptr addrspace(271), ptr addrspace(271) %357, align 4, !dbg !662
  %359 = ptrtoint ptr addrspace(271) %358 to i32, !dbg !663
  %360 = sext i32 %359 to i64, !dbg !664
  %361 = getelementptr inbounds i32, ptr %0, i64 %360, !dbg !674
  %362 = addrspacecast ptr %361 to ptr addrspace(271), !dbg !675
  store ptr addrspace(271) %362, ptr addrspace(271) %357, align 4, !dbg !676
    #dbg_value(i32 2, !279, !DIExpression(), !320)
  %363 = add nuw i32 %313, 1, !dbg !677
    #dbg_value(i32 %363, !278, !DIExpression(), !320)
  %364 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !575
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 68, !dbg !576
  %366 = load i32, ptr addrspace(271) %365, align 4, !dbg !576
  %367 = icmp ult i32 %363, %366, !dbg !678
  br i1 %367, label %311, label %380, !dbg !679, !llvm.loop !680

368:                                              ; preds = %311, %368
  %369 = phi i32 [ %377, %368 ], [ 0, %311 ]
    #dbg_value(i32 %369, !279, !DIExpression(), !320)
  %370 = load ptr addrspace(271), ptr addrspace(271) %317, align 4, !dbg !683
  %371 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %370, i32 %369, !dbg !685
  %372 = load ptr addrspace(271), ptr addrspace(271) %371, align 4, !dbg !685
  %373 = ptrtoint ptr addrspace(271) %372 to i32, !dbg !686
  %374 = sext i32 %373 to i64, !dbg !687
  %375 = getelementptr inbounds i32, ptr %0, i64 %374, !dbg !688
  %376 = addrspacecast ptr %375 to ptr addrspace(271), !dbg !689
  store ptr addrspace(271) %376, ptr addrspace(271) %371, align 4, !dbg !690
  %377 = add nuw nsw i32 %369, 1, !dbg !691
    #dbg_value(i32 %377, !279, !DIExpression(), !320)
  %378 = load i32, ptr addrspace(271) %323, align 4, !dbg !644
  %379 = icmp ult i32 %377, %378, !dbg !692
  br i1 %379, label %368, label %326, !dbg !693, !llvm.loop !694

380:                                              ; preds = %326, %254
  %381 = phi ptr addrspace(271) [ %255, %254 ], [ %364, %326 ], !dbg !575
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 80, !dbg !697
  %383 = load ptr addrspace(271), ptr addrspace(271) %382, align 4, !dbg !697
  %384 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !698
  tail call void @StgOctree_Relocate(ptr noundef %384, ptr noundef %0) #3, !dbg !699
  %385 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !700
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 88, !dbg !701
  %387 = addrspacecast ptr addrspace(271) %386 to ptr, !dbg !702
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 92, !dbg !703
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !703
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 84, !dbg !704
  %391 = load i32, ptr addrspace(271) %390, align 4, !dbg !704
  %392 = getelementptr inbounds i32, ptr addrspace(271) %389, i32 %391, !dbg !705
  %393 = addrspacecast ptr addrspace(271) %392 to ptr, !dbg !706
  tail call void @Res_RelocateOffsets(ptr noundef %387, ptr noundef %0, ptr noundef %393) #4, !dbg !707
  br label %394, !dbg !708

394:                                              ; preds = %380, %1
  ret void, !dbg !709
}

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!160, !161, !162, !163, !164, !165, !166}
!llvm.ident = !{!167}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_e_d.c", directory: "/src")
!2 = !{!3, !4, !7, !8, !27, !37, !62, !33, !80, !93, !115, !46, !53, !70, !67, !77, !104, !130, !131}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgOctNode", file: !10, line: 178, baseType: !11)
!10 = !DIFile(filename: "include/sys/gfxm_e.h", directory: "/src")
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgOctNode", file: !10, line: 172, size: 512, elements: !12)
!12 = !{!13, !14, !19, !25, !26}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !11, file: !10, line: 173, baseType: !3, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !11, file: !10, line: 174, baseType: !15, size: 256, offset: 32)
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !17)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!17 = !{!18, !18, !18}
!18 = !DISubrange(count: 2)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !11, file: !10, line: 175, baseType: !20, size: 160, offset: 288)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 160, elements: !23)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !22)
!22 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 20)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !11, file: !10, line: 176, baseType: !4, size: 32, offset: 448)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !11, file: !10, line: 177, baseType: !7, size: 32, offset: 480)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocTimer", file: !10, line: 185, baseType: !29)
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocTimer", file: !10, line: 181, size: 128, elements: !30)
!30 = !{!31, !32, !34}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !29, file: !10, line: 182, baseType: !4, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !29, file: !10, line: 183, baseType: !33, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !29, file: !10, line: 184, baseType: !35, size: 64, offset: 64)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !36)
!36 = !{!18}
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocA", file: !10, line: 205, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocA", file: !10, line: 201, size: 64, elements: !40)
!40 = !{!41, !44, !45}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !39, file: !10, line: 202, baseType: !42, size: 16)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !43)
!43 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !39, file: !10, line: 203, baseType: !42, size: 16, offset: 16)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !39, file: !10, line: 204, baseType: !46, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocA1", file: !10, line: 199, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocA1", file: !10, line: 193, size: 128, elements: !49)
!49 = !{!50, !51, !52, !60, !61}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !48, file: !10, line: 194, baseType: !42, size: 16)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !48, file: !10, line: 195, baseType: !42, size: 16, offset: 16)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !48, file: !10, line: 196, baseType: !53, size: 32, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocA2", file: !10, line: 191, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocA2", file: !10, line: 187, size: 128, elements: !56)
!56 = !{!57, !58, !59}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !55, file: !10, line: 188, baseType: !35, size: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "ptr8", scope: !55, file: !10, line: 189, baseType: !33, size: 32, offset: 64)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "ptrC", scope: !55, file: !10, line: 190, baseType: !33, size: 32, offset: 96)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "opt", scope: !48, file: !10, line: 197, baseType: !33, size: 32, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !48, file: !10, line: 198, baseType: !4, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocB", file: !10, line: 218, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocB", file: !10, line: 215, size: 64, elements: !65)
!65 = !{!66, !69}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !64, file: !10, line: 216, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !68)
!68 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !64, file: !10, line: 217, baseType: !70, size: 32, offset: 32)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocB1", file: !10, line: 213, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocB1", file: !10, line: 207, size: 256, elements: !73)
!73 = !{!74, !75, !76, !78, !79}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !72, file: !10, line: 208, baseType: !42, size: 16)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk02", scope: !72, file: !10, line: 209, baseType: !42, size: 16, offset: 16)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !72, file: !10, line: 210, baseType: !77, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "opt", scope: !72, file: !10, line: 211, baseType: !33, size: 32, offset: 64)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !72, file: !10, line: 212, baseType: !20, size: 160, offset: 96)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocC", file: !10, line: 224, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocC", file: !10, line: 220, size: 640, elements: !83)
!83 = !{!84, !88, !89}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !82, file: !10, line: 221, baseType: !85, size: 544)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 544, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 68)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "ptr44", scope: !82, file: !10, line: 222, baseType: !33, size: 32, offset: 544)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !82, file: !10, line: 223, baseType: !90, size: 64, offset: 576)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 8)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocD", file: !10, line: 241, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocD", file: !10, line: 232, size: 512, elements: !96)
!96 = !{!97, !98, !99, !100, !101, !102, !103, !111}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !95, file: !10, line: 233, baseType: !4, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "ptr04", scope: !95, file: !10, line: 234, baseType: !33, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !95, file: !10, line: 235, baseType: !4, size: 32, offset: 64)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "ptr0C", scope: !95, file: !10, line: 236, baseType: !33, size: 32, offset: 96)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "ptr10", scope: !95, file: !10, line: 237, baseType: !33, size: 32, offset: 128)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !95, file: !10, line: 238, baseType: !4, size: 32, offset: 160)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !95, file: !10, line: 239, baseType: !104, size: 32, offset: 192)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocD1", file: !10, line: 230, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocD1", file: !10, line: 226, size: 128, elements: !107)
!107 = !{!108, !109, !110}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !106, file: !10, line: 227, baseType: !35, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "ptr8", scope: !106, file: !10, line: 228, baseType: !33, size: 32, offset: 64)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !106, file: !10, line: 229, baseType: !4, size: 32, offset: 96)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !95, file: !10, line: 240, baseType: !112, size: 288, offset: 224)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 288, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 36)
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRelocE", file: !10, line: 251, baseType: !117)
!117 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRelocE", file: !10, line: 243, size: 640, elements: !118)
!118 = !{!119, !123, !125, !126, !127, !128, !129}
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !117, file: !10, line: 244, baseType: !120, size: 96)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 12)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "ptr0C", scope: !117, file: !10, line: 245, baseType: !124, size: 64, offset: 96)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !36)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "ptr14", scope: !117, file: !10, line: 246, baseType: !124, size: 64, offset: 160)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "ptr1C", scope: !117, file: !10, line: 247, baseType: !124, size: 64, offset: 224)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !117, file: !10, line: 248, baseType: !67, size: 32, offset: 288)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !117, file: !10, line: 249, baseType: !77, size: 32, offset: 320)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !117, file: !10, line: 250, baseType: !112, size: 288, offset: 352)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexFile", file: !133, line: 52, baseType: !134)
!133 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/src")
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexFile", file: !133, line: 47, size: 160, elements: !135)
!135 = !{!136, !137, !138, !139}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !134, file: !133, line: 48, baseType: !67, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "entOfs", scope: !134, file: !133, line: 49, baseType: !67, size: 32, offset: 32)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !134, file: !133, line: 50, baseType: !90, size: 64, offset: 64)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !134, file: !133, line: 51, baseType: !140, size: 32, offset: 128)
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !133, line: 44, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !133, line: 29, size: 512, elements: !143)
!143 = !{!144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !158, !159}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !142, file: !133, line: 30, baseType: !67, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !142, file: !133, line: 31, baseType: !67, size: 32, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !142, file: !133, line: 32, baseType: !4, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !142, file: !133, line: 33, baseType: !4, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !142, file: !133, line: 34, baseType: !4, size: 32, offset: 128)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !142, file: !133, line: 35, baseType: !4, size: 32, offset: 160)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !142, file: !133, line: 36, baseType: !67, size: 32, offset: 192)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !142, file: !133, line: 37, baseType: !67, size: 32, offset: 224)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !142, file: !133, line: 38, baseType: !4, size: 32, offset: 256)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !142, file: !133, line: 39, baseType: !4, size: 32, offset: 288)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !142, file: !133, line: 40, baseType: !90, size: 64, offset: 320)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !142, file: !133, line: 41, baseType: !156, size: 64, offset: 384)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !157)
!157 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !142, file: !133, line: 42, baseType: !33, size: 32, offset: 448)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !142, file: !133, line: 43, baseType: !33, size: 32, offset: 480)
!160 = !{i32 7, !"Dwarf Version", i32 4}
!161 = !{i32 2, !"Debug Info Version", i32 3}
!162 = !{i32 1, !"wchar_size", i32 2}
!163 = !{i32 8, !"PIC Level", i32 2}
!164 = !{i32 7, !"uwtable", i32 2}
!165 = !{i32 1, !"MaxTLSAlign", i32 65536}
!166 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!167 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!168 = distinct !DISubprogram(name: "StgOctree_Relocate", scope: !169, file: !169, line: 17, type: !170, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !174, keyInstructions: true)
!169 = !DIFile(filename: "src/sys/gfxm_e_d.c", directory: "/src")
!170 = !DISubroutineType(types: !171)
!171 = !{null, !172, !173}
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!174 = !{!175, !176, !177, !178, !179}
!175 = !DILocalVariable(name: "node", arg: 1, scope: !168, file: !169, line: 17, type: !172)
!176 = !DILocalVariable(name: "base", arg: 2, scope: !168, file: !169, line: 17, type: !173)
!177 = !DILocalVariable(name: "i", scope: !168, file: !169, line: 18, type: !4)
!178 = !DILocalVariable(name: "j", scope: !168, file: !169, line: 19, type: !4)
!179 = !DILocalVariable(name: "k", scope: !168, file: !169, line: 20, type: !4)
!180 = !DILocation(line: 0, scope: !168)
!181 = !DILocation(line: 22, column: 15, scope: !182)
!182 = distinct !DILexicalBlock(scope: !168, file: !169, line: 22, column: 9)
!183 = !DILocation(line: 22, column: 21, scope: !182, atomGroup: 1, atomRank: 2)
!184 = !DILocation(line: 22, column: 21, scope: !182, atomGroup: 1, atomRank: 1)
!185 = !DILocation(line: 23, column: 57, scope: !186)
!186 = distinct !DILexicalBlock(scope: !182, file: !169, line: 22, column: 27)
!187 = !DILocation(line: 23, column: 55, scope: !186)
!188 = !DILocation(line: 23, column: 55, scope: !186, atomGroup: 2, atomRank: 3)
!189 = !DILocation(line: 23, column: 26, scope: !186, atomGroup: 2, atomRank: 2)
!190 = !DILocation(line: 23, column: 24, scope: !186, atomGroup: 2, atomRank: 1)
!191 = !DILocation(line: 24, column: 5, scope: !186)
!192 = !DILocation(line: 25, column: 15, scope: !193)
!193 = distinct !DILexicalBlock(scope: !168, file: !169, line: 25, column: 9)
!194 = !DILocation(line: 25, column: 20, scope: !193, atomGroup: 3, atomRank: 2)
!195 = !DILocation(line: 25, column: 20, scope: !193, atomGroup: 3, atomRank: 1)
!196 = !DILocation(line: 26, column: 73, scope: !197)
!197 = distinct !DILexicalBlock(scope: !193, file: !169, line: 25, column: 26)
!198 = !DILocation(line: 26, column: 71, scope: !197)
!199 = !DILocation(line: 26, column: 71, scope: !197, atomGroup: 4, atomRank: 3)
!200 = !DILocation(line: 26, column: 25, scope: !197, atomGroup: 4, atomRank: 2)
!201 = !DILocation(line: 26, column: 23, scope: !197, atomGroup: 4, atomRank: 1)
!202 = !DILocation(line: 27, column: 5, scope: !197)
!203 = !DILocation(line: 28, column: 27, scope: !204)
!204 = distinct !DILexicalBlock(scope: !168, file: !169, line: 28, column: 5)
!205 = !DILocation(line: 28, column: 19, scope: !204, atomGroup: 117, atomRank: 1)
!206 = !DILocation(line: 28, column: 5, scope: !168, atomGroup: 118, atomRank: 1)
!207 = !DILocation(line: 38, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !209, file: !169, line: 38, column: 21)
!209 = distinct !DILexicalBlock(scope: !210, file: !169, line: 37, column: 37)
!210 = distinct !DILexicalBlock(scope: !211, file: !169, line: 37, column: 13)
!211 = distinct !DILexicalBlock(scope: !212, file: !169, line: 36, column: 33)
!212 = distinct !DILexicalBlock(scope: !213, file: !169, line: 36, column: 9)
!213 = distinct !DILexicalBlock(scope: !214, file: !169, line: 35, column: 29)
!214 = distinct !DILexicalBlock(scope: !168, file: !169, line: 35, column: 5)
!215 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 23, atomRank: 2)
!216 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 23, atomRank: 1)
!217 = !DILocation(line: 29, column: 19, scope: !218)
!218 = distinct !DILexicalBlock(scope: !219, file: !169, line: 29, column: 13)
!219 = distinct !DILexicalBlock(scope: !204, file: !169, line: 28, column: 39)
!220 = !DILocation(line: 29, column: 13, scope: !218)
!221 = !DILocation(line: 29, column: 32, scope: !218, atomGroup: 8, atomRank: 1)
!222 = !DILocation(line: 0, scope: !218)
!223 = !DILocation(line: 28, column: 35, scope: !204, atomGroup: 12, atomRank: 2)
!224 = !DILocation(line: 28, column: 19, scope: !204, atomGroup: 6, atomRank: 1)
!225 = !DILocation(line: 28, column: 5, scope: !168, atomGroup: 7, atomRank: 1)
!226 = distinct !{!226, !227, !228}
!227 = !DILocation(line: 28, column: 5, scope: !168)
!228 = !DILocation(line: 34, column: 5, scope: !168)
!229 = !DILocation(line: 39, column: 85, scope: !230)
!230 = distinct !DILexicalBlock(scope: !208, file: !169, line: 38, column: 48)
!231 = !DILocation(line: 39, column: 83, scope: !230)
!232 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 24, atomRank: 3)
!233 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 24, atomRank: 2)
!234 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 24, atomRank: 1)
!235 = !DILocation(line: 40, column: 21, scope: !230)
!236 = !DILocation(line: 41, column: 17, scope: !230)
!237 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 125, atomRank: 2)
!238 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 125, atomRank: 1)
!239 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 126, atomRank: 3)
!240 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 126, atomRank: 2)
!241 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 126, atomRank: 1)
!242 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 131, atomRank: 2)
!243 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 131, atomRank: 1)
!244 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 132, atomRank: 3)
!245 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 132, atomRank: 2)
!246 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 132, atomRank: 1)
!247 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 133, atomRank: 2)
!248 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 133, atomRank: 1)
!249 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 134, atomRank: 3)
!250 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 134, atomRank: 2)
!251 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 134, atomRank: 1)
!252 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 140, atomRank: 2)
!253 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 140, atomRank: 1)
!254 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 141, atomRank: 3)
!255 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 141, atomRank: 2)
!256 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 141, atomRank: 1)
!257 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 142, atomRank: 2)
!258 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 142, atomRank: 1)
!259 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 143, atomRank: 3)
!260 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 143, atomRank: 2)
!261 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 143, atomRank: 1)
!262 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 145, atomRank: 2)
!263 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 145, atomRank: 1)
!264 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 146, atomRank: 3)
!265 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 146, atomRank: 2)
!266 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 146, atomRank: 1)
!267 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 147, atomRank: 2)
!268 = !DILocation(line: 38, column: 42, scope: !208, atomGroup: 147, atomRank: 1)
!269 = !DILocation(line: 39, column: 83, scope: !230, atomGroup: 148, atomRank: 3)
!270 = !DILocation(line: 39, column: 47, scope: !230, atomGroup: 148, atomRank: 2)
!271 = !DILocation(line: 39, column: 45, scope: !230, atomGroup: 148, atomRank: 1)
!272 = !DILocation(line: 45, column: 1, scope: !168, atomGroup: 31, atomRank: 1)
!273 = distinct !DISubprogram(name: "BtlStage_Relocate", scope: !169, file: !169, line: 49, type: !274, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !276, keyInstructions: true)
!274 = !DISubroutineType(types: !275)
!275 = !{null, !173}
!276 = !{!277, !278, !279, !280, !281, !286, !289, !292, !295, !296, !297, !300, !303, !306, !309, !311, !312, !313, !314, !317}
!277 = !DILocalVariable(name: "base", arg: 1, scope: !273, file: !169, line: 49, type: !173)
!278 = !DILocalVariable(name: "i", scope: !273, file: !169, line: 50, type: !67)
!279 = !DILocalVariable(name: "j", scope: !273, file: !169, line: 51, type: !4)
!280 = !DILocalVariable(name: "k", scope: !273, file: !169, line: 52, type: !4)
!281 = !DILocalVariable(name: "t", scope: !282, file: !169, line: 66, type: !27)
!282 = distinct !DILexicalBlock(scope: !283, file: !169, line: 65, column: 53)
!283 = distinct !DILexicalBlock(scope: !284, file: !169, line: 65, column: 9)
!284 = distinct !DILexicalBlock(scope: !285, file: !169, line: 55, column: 25)
!285 = distinct !DILexicalBlock(scope: !273, file: !169, line: 55, column: 9)
!286 = !DILocalVariable(name: "a", scope: !287, file: !169, line: 71, type: !37)
!287 = distinct !DILexicalBlock(scope: !288, file: !169, line: 70, column: 49)
!288 = distinct !DILexicalBlock(scope: !284, file: !169, line: 70, column: 9)
!289 = !DILocalVariable(name: "a1", scope: !290, file: !169, line: 75, type: !46)
!290 = distinct !DILexicalBlock(scope: !291, file: !169, line: 74, column: 44)
!291 = distinct !DILexicalBlock(scope: !287, file: !169, line: 74, column: 13)
!292 = !DILocalVariable(name: "a2", scope: !293, file: !169, line: 82, type: !53)
!293 = distinct !DILexicalBlock(scope: !294, file: !169, line: 81, column: 49)
!294 = distinct !DILexicalBlock(scope: !290, file: !169, line: 81, column: 17)
!295 = !DILocalVariable(name: "o8", scope: !293, file: !169, line: 83, type: !4)
!296 = !DILocalVariable(name: "oC", scope: !293, file: !169, line: 84, type: !4)
!297 = !DILocalVariable(name: "b", scope: !298, file: !169, line: 92, type: !62)
!298 = distinct !DILexicalBlock(scope: !299, file: !169, line: 91, column: 49)
!299 = distinct !DILexicalBlock(scope: !284, file: !169, line: 91, column: 9)
!300 = !DILocalVariable(name: "b1", scope: !301, file: !169, line: 96, type: !70)
!301 = distinct !DILexicalBlock(scope: !302, file: !169, line: 95, column: 49)
!302 = distinct !DILexicalBlock(scope: !298, file: !169, line: 95, column: 13)
!303 = !DILocalVariable(name: "c", scope: !304, file: !169, line: 108, type: !80)
!304 = distinct !DILexicalBlock(scope: !305, file: !169, line: 107, column: 49)
!305 = distinct !DILexicalBlock(scope: !284, file: !169, line: 107, column: 9)
!306 = !DILocalVariable(name: "d", scope: !307, file: !169, line: 113, type: !93)
!307 = distinct !DILexicalBlock(scope: !308, file: !169, line: 112, column: 49)
!308 = distinct !DILexicalBlock(scope: !284, file: !169, line: 112, column: 9)
!309 = !DILocalVariable(name: "o04", scope: !310, file: !169, line: 116, type: !4)
!310 = distinct !DILexicalBlock(scope: !307, file: !169, line: 115, column: 13)
!311 = !DILocalVariable(name: "o0C", scope: !310, file: !169, line: 117, type: !4)
!312 = !DILocalVariable(name: "o10", scope: !310, file: !169, line: 118, type: !4)
!313 = !DILocalVariable(name: "o18", scope: !310, file: !169, line: 119, type: !4)
!314 = !DILocalVariable(name: "d1", scope: !315, file: !169, line: 127, type: !104)
!315 = distinct !DILexicalBlock(scope: !316, file: !169, line: 126, column: 44)
!316 = distinct !DILexicalBlock(scope: !307, file: !169, line: 126, column: 13)
!317 = !DILocalVariable(name: "e", scope: !318, file: !169, line: 133, type: !115)
!318 = distinct !DILexicalBlock(scope: !319, file: !169, line: 132, column: 49)
!319 = distinct !DILexicalBlock(scope: !284, file: !169, line: 132, column: 9)
!320 = !DILocation(line: 0, scope: !273)
!321 = !DILocation(line: 54, column: 23, scope: !273, atomGroup: 1, atomRank: 2)
!322 = !DILocation(line: 54, column: 5, scope: !273)
!323 = !DILocation(line: 54, column: 16, scope: !273)
!324 = !DILocation(line: 54, column: 21, scope: !273, atomGroup: 1, atomRank: 1)
!325 = !DILocation(line: 55, column: 9, scope: !285)
!326 = !DILocation(line: 55, column: 19, scope: !285, atomGroup: 2, atomRank: 2)
!327 = !DILocation(line: 55, column: 19, scope: !285, atomGroup: 2, atomRank: 1)
!328 = !DILocation(line: 56, column: 90, scope: !284)
!329 = !DILocation(line: 56, column: 73, scope: !284)
!330 = !DILocation(line: 56, column: 71, scope: !284)
!331 = !DILocation(line: 56, column: 71, scope: !284, atomGroup: 3, atomRank: 3)
!332 = !DILocation(line: 56, column: 32, scope: !284, atomGroup: 3, atomRank: 2)
!333 = !DILocation(line: 56, column: 30, scope: !284, atomGroup: 3, atomRank: 1)
!334 = !DILocation(line: 57, column: 70, scope: !284)
!335 = !DILocation(line: 57, column: 81, scope: !284)
!336 = !DILocation(line: 57, column: 64, scope: !284)
!337 = !DILocation(line: 57, column: 62, scope: !284)
!338 = !DILocation(line: 57, column: 62, scope: !284, atomGroup: 4, atomRank: 3)
!339 = !DILocation(line: 57, column: 27, scope: !284, atomGroup: 4, atomRank: 2)
!340 = !DILocation(line: 57, column: 25, scope: !284, atomGroup: 4, atomRank: 1)
!341 = !DILocation(line: 58, column: 70, scope: !284)
!342 = !DILocation(line: 58, column: 81, scope: !284)
!343 = !DILocation(line: 58, column: 64, scope: !284)
!344 = !DILocation(line: 58, column: 62, scope: !284)
!345 = !DILocation(line: 58, column: 62, scope: !284, atomGroup: 5, atomRank: 3)
!346 = !DILocation(line: 58, column: 27, scope: !284, atomGroup: 5, atomRank: 2)
!347 = !DILocation(line: 58, column: 25, scope: !284, atomGroup: 5, atomRank: 1)
!348 = !DILocation(line: 59, column: 69, scope: !284)
!349 = !DILocation(line: 59, column: 80, scope: !284)
!350 = !DILocation(line: 59, column: 63, scope: !284)
!351 = !DILocation(line: 59, column: 61, scope: !284)
!352 = !DILocation(line: 59, column: 61, scope: !284, atomGroup: 6, atomRank: 3)
!353 = !DILocation(line: 59, column: 31, scope: !284, atomGroup: 6, atomRank: 2)
!354 = !DILocation(line: 59, column: 29, scope: !284, atomGroup: 6, atomRank: 1)
!355 = !DILocation(line: 60, column: 70, scope: !284)
!356 = !DILocation(line: 60, column: 81, scope: !284)
!357 = !DILocation(line: 60, column: 64, scope: !284)
!358 = !DILocation(line: 60, column: 62, scope: !284)
!359 = !DILocation(line: 60, column: 62, scope: !284, atomGroup: 7, atomRank: 3)
!360 = !DILocation(line: 60, column: 27, scope: !284, atomGroup: 7, atomRank: 2)
!361 = !DILocation(line: 60, column: 25, scope: !284, atomGroup: 7, atomRank: 1)
!362 = !DILocation(line: 61, column: 70, scope: !284)
!363 = !DILocation(line: 61, column: 81, scope: !284)
!364 = !DILocation(line: 61, column: 64, scope: !284)
!365 = !DILocation(line: 61, column: 62, scope: !284)
!366 = !DILocation(line: 61, column: 62, scope: !284, atomGroup: 8, atomRank: 3)
!367 = !DILocation(line: 61, column: 27, scope: !284, atomGroup: 8, atomRank: 2)
!368 = !DILocation(line: 61, column: 25, scope: !284, atomGroup: 8, atomRank: 1)
!369 = !DILocation(line: 62, column: 69, scope: !284)
!370 = !DILocation(line: 62, column: 80, scope: !284)
!371 = !DILocation(line: 62, column: 63, scope: !284)
!372 = !DILocation(line: 62, column: 61, scope: !284)
!373 = !DILocation(line: 62, column: 61, scope: !284, atomGroup: 9, atomRank: 3)
!374 = !DILocation(line: 62, column: 31, scope: !284, atomGroup: 9, atomRank: 2)
!375 = !DILocation(line: 62, column: 29, scope: !284, atomGroup: 9, atomRank: 1)
!376 = !DILocation(line: 63, column: 70, scope: !284)
!377 = !DILocation(line: 63, column: 81, scope: !284)
!378 = !DILocation(line: 63, column: 64, scope: !284)
!379 = !DILocation(line: 63, column: 62, scope: !284)
!380 = !DILocation(line: 63, column: 62, scope: !284, atomGroup: 10, atomRank: 3)
!381 = !DILocation(line: 63, column: 27, scope: !284, atomGroup: 10, atomRank: 2)
!382 = !DILocation(line: 63, column: 25, scope: !284, atomGroup: 10, atomRank: 1)
!383 = !DILocation(line: 64, column: 74, scope: !284)
!384 = !DILocation(line: 64, column: 85, scope: !284)
!385 = !DILocation(line: 64, column: 68, scope: !284)
!386 = !DILocation(line: 64, column: 66, scope: !284)
!387 = !DILocation(line: 64, column: 66, scope: !284, atomGroup: 11, atomRank: 3)
!388 = !DILocation(line: 64, column: 30, scope: !284, atomGroup: 11, atomRank: 2)
!389 = !DILocation(line: 64, column: 28, scope: !284, atomGroup: 11, atomRank: 1)
!390 = !DILocation(line: 65, column: 25, scope: !283)
!391 = !DILocation(line: 65, column: 36, scope: !283)
!392 = !DILocation(line: 65, column: 23, scope: !283, atomGroup: 152, atomRank: 1)
!393 = !DILocation(line: 65, column: 9, scope: !284, atomGroup: 153, atomRank: 1)
!394 = !DILocation(line: 70, column: 25, scope: !288)
!395 = !DILocation(line: 70, column: 36, scope: !288)
!396 = !DILocation(line: 70, column: 23, scope: !288, atomGroup: 158, atomRank: 1)
!397 = !DILocation(line: 70, column: 9, scope: !284, atomGroup: 159, atomRank: 1)
!398 = !DILocation(line: 66, column: 60, scope: !282)
!399 = !DILocation(line: 66, column: 49, scope: !282, atomGroup: 15, atomRank: 2)
!400 = !DILocation(line: 0, scope: !282)
!401 = !DILocation(line: 68, column: 66, scope: !282)
!402 = !DILocation(line: 68, column: 57, scope: !282)
!403 = !DILocation(line: 68, column: 55, scope: !282)
!404 = !DILocation(line: 68, column: 55, scope: !282, atomGroup: 16, atomRank: 3)
!405 = !DILocation(line: 68, column: 25, scope: !282, atomGroup: 16, atomRank: 2)
!406 = !DILocation(line: 68, column: 23, scope: !282, atomGroup: 16, atomRank: 1)
!407 = !DILocation(line: 65, column: 49, scope: !283, atomGroup: 17, atomRank: 2)
!408 = !DILocation(line: 65, column: 23, scope: !283, atomGroup: 13, atomRank: 1)
!409 = !DILocation(line: 65, column: 9, scope: !284, atomGroup: 14, atomRank: 1)
!410 = distinct !{!410, !411, !412}
!411 = !DILocation(line: 65, column: 9, scope: !284)
!412 = !DILocation(line: 69, column: 9, scope: !284)
!413 = !DILocation(line: 91, column: 25, scope: !299)
!414 = !DILocation(line: 91, column: 36, scope: !299)
!415 = !DILocation(line: 91, column: 23, scope: !299, atomGroup: 164, atomRank: 1)
!416 = !DILocation(line: 91, column: 9, scope: !284, atomGroup: 165, atomRank: 1)
!417 = !DILocation(line: 71, column: 56, scope: !287)
!418 = !DILocation(line: 71, column: 45, scope: !287, atomGroup: 22, atomRank: 2)
!419 = !DILocation(line: 0, scope: !287)
!420 = !DILocation(line: 73, column: 74, scope: !287)
!421 = !DILocation(line: 73, column: 65, scope: !287)
!422 = !DILocation(line: 73, column: 63, scope: !287)
!423 = !DILocation(line: 73, column: 63, scope: !287, atomGroup: 23, atomRank: 3)
!424 = !DILocation(line: 73, column: 27, scope: !287, atomGroup: 23, atomRank: 2)
!425 = !DILocation(line: 73, column: 25, scope: !287, atomGroup: 23, atomRank: 1)
!426 = !DILocation(line: 74, column: 32, scope: !291)
!427 = !DILocation(line: 74, column: 27, scope: !291, atomGroup: 156, atomRank: 1)
!428 = !DILocation(line: 74, column: 13, scope: !287, atomGroup: 157, atomRank: 1)
!429 = !DILocation(line: 75, column: 54, scope: !290)
!430 = !DILocation(line: 75, column: 51, scope: !290, atomGroup: 27, atomRank: 2)
!431 = !DILocation(line: 0, scope: !290)
!432 = !DILocation(line: 77, column: 25, scope: !433)
!433 = distinct !DILexicalBlock(scope: !290, file: !169, line: 77, column: 21)
!434 = !DILocation(line: 77, column: 29, scope: !433, atomGroup: 28, atomRank: 2)
!435 = !DILocation(line: 77, column: 29, scope: !433, atomGroup: 28, atomRank: 1)
!436 = !DILocation(line: 78, column: 66, scope: !437)
!437 = distinct !DILexicalBlock(scope: !433, file: !169, line: 77, column: 35)
!438 = !DILocation(line: 78, column: 64, scope: !437)
!439 = !DILocation(line: 78, column: 64, scope: !437, atomGroup: 29, atomRank: 3)
!440 = !DILocation(line: 78, column: 34, scope: !437, atomGroup: 29, atomRank: 2)
!441 = !DILocation(line: 78, column: 32, scope: !437, atomGroup: 29, atomRank: 1)
!442 = !DILocation(line: 79, column: 17, scope: !437)
!443 = !DILocation(line: 80, column: 80, scope: !290)
!444 = !DILocation(line: 80, column: 70, scope: !290)
!445 = !DILocation(line: 80, column: 68, scope: !290)
!446 = !DILocation(line: 80, column: 68, scope: !290, atomGroup: 30, atomRank: 3)
!447 = !DILocation(line: 80, column: 32, scope: !290, atomGroup: 30, atomRank: 2)
!448 = !DILocation(line: 80, column: 30, scope: !290, atomGroup: 30, atomRank: 1)
!449 = !DILocation(line: 81, column: 37, scope: !294)
!450 = !DILocation(line: 81, column: 31, scope: !294, atomGroup: 154, atomRank: 1)
!451 = !DILocation(line: 81, column: 17, scope: !290, atomGroup: 155, atomRank: 1)
!452 = !DILocation(line: 82, column: 59, scope: !293)
!453 = !DILocation(line: 82, column: 55, scope: !293, atomGroup: 34, atomRank: 2)
!454 = !DILocation(line: 0, scope: !293)
!455 = !DILocation(line: 83, column: 39, scope: !293)
!456 = !DILocation(line: 83, column: 39, scope: !293, atomGroup: 35, atomRank: 3)
!457 = !DILocation(line: 83, column: 30, scope: !293, atomGroup: 35, atomRank: 2)
!458 = !DILocation(line: 84, column: 39, scope: !293)
!459 = !DILocation(line: 84, column: 39, scope: !293, atomGroup: 36, atomRank: 3)
!460 = !DILocation(line: 84, column: 30, scope: !293, atomGroup: 36, atomRank: 2)
!461 = !DILocation(line: 86, column: 37, scope: !293)
!462 = !DILocation(line: 86, column: 37, scope: !293, atomGroup: 37, atomRank: 3)
!463 = !DILocation(line: 86, column: 32, scope: !293, atomGroup: 37, atomRank: 2)
!464 = !DILocation(line: 86, column: 30, scope: !293, atomGroup: 37, atomRank: 1)
!465 = !DILocation(line: 87, column: 37, scope: !293)
!466 = !DILocation(line: 87, column: 37, scope: !293, atomGroup: 38, atomRank: 3)
!467 = !DILocation(line: 87, column: 32, scope: !293, atomGroup: 38, atomRank: 2)
!468 = !DILocation(line: 87, column: 30, scope: !293, atomGroup: 38, atomRank: 1)
!469 = !DILocation(line: 81, column: 45, scope: !294, atomGroup: 39, atomRank: 2)
!470 = !DILocation(line: 81, column: 33, scope: !294)
!471 = !DILocation(line: 81, column: 31, scope: !294, atomGroup: 32, atomRank: 1)
!472 = !DILocation(line: 81, column: 17, scope: !290, atomGroup: 33, atomRank: 1)
!473 = distinct !{!473, !474, !475}
!474 = !DILocation(line: 81, column: 17, scope: !290)
!475 = !DILocation(line: 88, column: 17, scope: !290)
!476 = !DILocation(line: 74, column: 40, scope: !291, atomGroup: 41, atomRank: 2)
!477 = !DILocation(line: 74, column: 29, scope: !291)
!478 = !DILocation(line: 74, column: 27, scope: !291, atomGroup: 25, atomRank: 1)
!479 = !DILocation(line: 74, column: 13, scope: !287, atomGroup: 26, atomRank: 1)
!480 = distinct !{!480, !481, !482}
!481 = !DILocation(line: 74, column: 13, scope: !287)
!482 = !DILocation(line: 89, column: 13, scope: !287)
!483 = !DILocation(line: 70, column: 45, scope: !288, atomGroup: 43, atomRank: 2)
!484 = !DILocation(line: 70, column: 23, scope: !288, atomGroup: 20, atomRank: 1)
!485 = !DILocation(line: 70, column: 9, scope: !284, atomGroup: 21, atomRank: 1)
!486 = distinct !{!486, !487, !488}
!487 = !DILocation(line: 70, column: 9, scope: !284)
!488 = !DILocation(line: 90, column: 9, scope: !284)
!489 = !DILocation(line: 107, column: 25, scope: !305)
!490 = !DILocation(line: 107, column: 36, scope: !305)
!491 = !DILocation(line: 107, column: 23, scope: !305, atomGroup: 166, atomRank: 1)
!492 = !DILocation(line: 107, column: 9, scope: !284, atomGroup: 167, atomRank: 1)
!493 = !DILocation(line: 92, column: 56, scope: !298)
!494 = !DILocation(line: 92, column: 45, scope: !298, atomGroup: 48, atomRank: 2)
!495 = !DILocation(line: 0, scope: !298)
!496 = !DILocation(line: 94, column: 74, scope: !298)
!497 = !DILocation(line: 94, column: 65, scope: !298)
!498 = !DILocation(line: 94, column: 63, scope: !298)
!499 = !DILocation(line: 94, column: 63, scope: !298, atomGroup: 49, atomRank: 3)
!500 = !DILocation(line: 94, column: 27, scope: !298, atomGroup: 49, atomRank: 2)
!501 = !DILocation(line: 94, column: 25, scope: !298, atomGroup: 49, atomRank: 1)
!502 = !DILocation(line: 95, column: 37, scope: !302)
!503 = !DILocation(line: 95, column: 32, scope: !302, atomGroup: 162, atomRank: 1)
!504 = !DILocation(line: 95, column: 13, scope: !298, atomGroup: 163, atomRank: 1)
!505 = !DILocation(line: 96, column: 54, scope: !301)
!506 = !DILocation(line: 96, column: 51, scope: !301, atomGroup: 53, atomRank: 2)
!507 = !DILocation(line: 0, scope: !301)
!508 = !DILocation(line: 98, column: 25, scope: !509)
!509 = distinct !DILexicalBlock(scope: !301, file: !169, line: 98, column: 21)
!510 = !DILocation(line: 98, column: 29, scope: !509, atomGroup: 54, atomRank: 2)
!511 = !DILocation(line: 98, column: 29, scope: !509, atomGroup: 54, atomRank: 1)
!512 = !DILocation(line: 99, column: 66, scope: !513)
!513 = distinct !DILexicalBlock(scope: !509, file: !169, line: 98, column: 35)
!514 = !DILocation(line: 99, column: 64, scope: !513)
!515 = !DILocation(line: 99, column: 64, scope: !513, atomGroup: 55, atomRank: 3)
!516 = !DILocation(line: 99, column: 34, scope: !513, atomGroup: 55, atomRank: 2)
!517 = !DILocation(line: 99, column: 32, scope: !513, atomGroup: 55, atomRank: 1)
!518 = !DILocation(line: 100, column: 17, scope: !513)
!519 = !DILocation(line: 101, column: 90, scope: !301)
!520 = !DILocation(line: 101, column: 80, scope: !301)
!521 = !DILocation(line: 101, column: 78, scope: !301)
!522 = !DILocation(line: 101, column: 78, scope: !301, atomGroup: 56, atomRank: 3)
!523 = !DILocation(line: 101, column: 31, scope: !301, atomGroup: 56, atomRank: 2)
!524 = !DILocation(line: 101, column: 29, scope: !301, atomGroup: 56, atomRank: 1)
!525 = !DILocation(line: 102, column: 37, scope: !526)
!526 = distinct !DILexicalBlock(scope: !301, file: !169, line: 102, column: 17)
!527 = !DILocation(line: 102, column: 31, scope: !526, atomGroup: 160, atomRank: 1)
!528 = !DILocation(line: 102, column: 17, scope: !301, atomGroup: 161, atomRank: 1)
!529 = !DILocation(line: 103, column: 80, scope: !530)
!530 = distinct !DILexicalBlock(scope: !526, file: !169, line: 102, column: 49)
!531 = !DILocation(line: 103, column: 76, scope: !530)
!532 = !DILocation(line: 103, column: 70, scope: !530)
!533 = !DILocation(line: 103, column: 68, scope: !530)
!534 = !DILocation(line: 103, column: 68, scope: !530, atomGroup: 60, atomRank: 3)
!535 = !DILocation(line: 103, column: 38, scope: !530, atomGroup: 60, atomRank: 2)
!536 = !DILocation(line: 103, column: 36, scope: !530, atomGroup: 60, atomRank: 1)
!537 = !DILocation(line: 102, column: 45, scope: !526, atomGroup: 61, atomRank: 2)
!538 = !DILocation(line: 102, column: 33, scope: !526)
!539 = !DILocation(line: 102, column: 31, scope: !526, atomGroup: 58, atomRank: 1)
!540 = !DILocation(line: 102, column: 17, scope: !301, atomGroup: 59, atomRank: 1)
!541 = distinct !{!541, !542, !543}
!542 = !DILocation(line: 102, column: 17, scope: !301)
!543 = !DILocation(line: 104, column: 17, scope: !301)
!544 = !DILocation(line: 95, column: 45, scope: !302, atomGroup: 63, atomRank: 2)
!545 = !DILocation(line: 95, column: 32, scope: !302, atomGroup: 51, atomRank: 1)
!546 = !DILocation(line: 95, column: 13, scope: !298, atomGroup: 52, atomRank: 1)
!547 = distinct !{!547, !548, !549}
!548 = !DILocation(line: 95, column: 13, scope: !298)
!549 = !DILocation(line: 105, column: 13, scope: !298)
!550 = !DILocation(line: 91, column: 45, scope: !299, atomGroup: 65, atomRank: 2)
!551 = !DILocation(line: 91, column: 23, scope: !299, atomGroup: 46, atomRank: 1)
!552 = !DILocation(line: 91, column: 9, scope: !284, atomGroup: 47, atomRank: 1)
!553 = distinct !{!553, !554, !555}
!554 = !DILocation(line: 91, column: 9, scope: !284)
!555 = !DILocation(line: 106, column: 9, scope: !284)
!556 = !DILocation(line: 112, column: 25, scope: !308)
!557 = !DILocation(line: 112, column: 36, scope: !308)
!558 = !DILocation(line: 112, column: 23, scope: !308, atomGroup: 170, atomRank: 1)
!559 = !DILocation(line: 112, column: 9, scope: !284, atomGroup: 171, atomRank: 1)
!560 = !DILocation(line: 108, column: 56, scope: !304)
!561 = !DILocation(line: 108, column: 45, scope: !304, atomGroup: 70, atomRank: 2)
!562 = !DILocation(line: 0, scope: !304)
!563 = !DILocation(line: 110, column: 68, scope: !304)
!564 = !DILocation(line: 110, column: 59, scope: !304)
!565 = !DILocation(line: 110, column: 57, scope: !304)
!566 = !DILocation(line: 110, column: 57, scope: !304, atomGroup: 71, atomRank: 3)
!567 = !DILocation(line: 110, column: 27, scope: !304, atomGroup: 71, atomRank: 2)
!568 = !DILocation(line: 110, column: 25, scope: !304, atomGroup: 71, atomRank: 1)
!569 = !DILocation(line: 107, column: 45, scope: !305, atomGroup: 72, atomRank: 2)
!570 = !DILocation(line: 107, column: 23, scope: !305, atomGroup: 68, atomRank: 1)
!571 = !DILocation(line: 107, column: 9, scope: !284, atomGroup: 69, atomRank: 1)
!572 = distinct !{!572, !573, !574}
!573 = !DILocation(line: 107, column: 9, scope: !284)
!574 = !DILocation(line: 111, column: 9, scope: !284)
!575 = !DILocation(line: 132, column: 25, scope: !319)
!576 = !DILocation(line: 132, column: 36, scope: !319)
!577 = !DILocation(line: 132, column: 23, scope: !319, atomGroup: 176, atomRank: 1)
!578 = !DILocation(line: 132, column: 9, scope: !284, atomGroup: 177, atomRank: 1)
!579 = !DILocation(line: 113, column: 56, scope: !307)
!580 = !DILocation(line: 113, column: 45, scope: !307, atomGroup: 77, atomRank: 2)
!581 = !DILocation(line: 0, scope: !307)
!582 = !DILocation(line: 116, column: 35, scope: !310)
!583 = !DILocation(line: 116, column: 35, scope: !310, atomGroup: 78, atomRank: 3)
!584 = !DILocation(line: 116, column: 27, scope: !310, atomGroup: 78, atomRank: 2)
!585 = !DILocation(line: 0, scope: !310)
!586 = !DILocation(line: 117, column: 35, scope: !310)
!587 = !DILocation(line: 117, column: 35, scope: !310, atomGroup: 79, atomRank: 3)
!588 = !DILocation(line: 117, column: 27, scope: !310, atomGroup: 79, atomRank: 2)
!589 = !DILocation(line: 118, column: 35, scope: !310)
!590 = !DILocation(line: 118, column: 35, scope: !310, atomGroup: 80, atomRank: 3)
!591 = !DILocation(line: 118, column: 27, scope: !310, atomGroup: 80, atomRank: 2)
!592 = !DILocation(line: 119, column: 35, scope: !310)
!593 = !DILocation(line: 119, column: 35, scope: !310, atomGroup: 81, atomRank: 3)
!594 = !DILocation(line: 119, column: 27, scope: !310, atomGroup: 81, atomRank: 2)
!595 = !DILocation(line: 121, column: 33, scope: !310)
!596 = !DILocation(line: 121, column: 33, scope: !310, atomGroup: 82, atomRank: 3)
!597 = !DILocation(line: 121, column: 28, scope: !310, atomGroup: 82, atomRank: 2)
!598 = !DILocation(line: 121, column: 26, scope: !310, atomGroup: 82, atomRank: 1)
!599 = !DILocation(line: 122, column: 33, scope: !310)
!600 = !DILocation(line: 122, column: 33, scope: !310, atomGroup: 83, atomRank: 3)
!601 = !DILocation(line: 122, column: 28, scope: !310, atomGroup: 83, atomRank: 2)
!602 = !DILocation(line: 122, column: 26, scope: !310, atomGroup: 83, atomRank: 1)
!603 = !DILocation(line: 123, column: 33, scope: !310)
!604 = !DILocation(line: 123, column: 33, scope: !310, atomGroup: 84, atomRank: 3)
!605 = !DILocation(line: 123, column: 28, scope: !310, atomGroup: 84, atomRank: 2)
!606 = !DILocation(line: 123, column: 26, scope: !310, atomGroup: 84, atomRank: 1)
!607 = !DILocation(line: 124, column: 64, scope: !310)
!608 = !DILocation(line: 124, column: 64, scope: !310, atomGroup: 85, atomRank: 3)
!609 = !DILocation(line: 124, column: 28, scope: !310, atomGroup: 85, atomRank: 2)
!610 = !DILocation(line: 124, column: 26, scope: !310, atomGroup: 85, atomRank: 1)
!611 = !DILocation(line: 126, column: 32, scope: !316)
!612 = !DILocation(line: 126, column: 27, scope: !316, atomGroup: 168, atomRank: 1)
!613 = !DILocation(line: 126, column: 13, scope: !307, atomGroup: 169, atomRank: 1)
!614 = !DILocation(line: 127, column: 54, scope: !315)
!615 = !DILocation(line: 127, column: 51, scope: !315, atomGroup: 89, atomRank: 2)
!616 = !DILocation(line: 0, scope: !315)
!617 = !DILocation(line: 129, column: 73, scope: !315)
!618 = !DILocation(line: 129, column: 63, scope: !315)
!619 = !DILocation(line: 129, column: 61, scope: !315)
!620 = !DILocation(line: 129, column: 61, scope: !315, atomGroup: 90, atomRank: 3)
!621 = !DILocation(line: 129, column: 31, scope: !315, atomGroup: 90, atomRank: 2)
!622 = !DILocation(line: 129, column: 29, scope: !315, atomGroup: 90, atomRank: 1)
!623 = !DILocation(line: 126, column: 40, scope: !316, atomGroup: 91, atomRank: 2)
!624 = !DILocation(line: 126, column: 27, scope: !316, atomGroup: 87, atomRank: 1)
!625 = !DILocation(line: 126, column: 13, scope: !307, atomGroup: 88, atomRank: 1)
!626 = distinct !{!626, !627, !628}
!627 = !DILocation(line: 126, column: 13, scope: !307)
!628 = !DILocation(line: 130, column: 13, scope: !307)
!629 = !DILocation(line: 112, column: 45, scope: !308, atomGroup: 93, atomRank: 2)
!630 = !DILocation(line: 112, column: 23, scope: !308, atomGroup: 75, atomRank: 1)
!631 = !DILocation(line: 112, column: 9, scope: !284, atomGroup: 76, atomRank: 1)
!632 = distinct !{!632, !633, !634}
!633 = !DILocation(line: 112, column: 9, scope: !284)
!634 = !DILocation(line: 131, column: 9, scope: !284)
!635 = !DILocation(line: 133, column: 56, scope: !318)
!636 = !DILocation(line: 133, column: 45, scope: !318, atomGroup: 98, atomRank: 2)
!637 = !DILocation(line: 0, scope: !318)
!638 = !DILocation(line: 135, column: 84, scope: !318)
!639 = !DILocation(line: 135, column: 75, scope: !318)
!640 = !DILocation(line: 135, column: 73, scope: !318)
!641 = !DILocation(line: 135, column: 73, scope: !318, atomGroup: 99, atomRank: 3)
!642 = !DILocation(line: 135, column: 26, scope: !318, atomGroup: 99, atomRank: 2)
!643 = !DILocation(line: 135, column: 24, scope: !318, atomGroup: 99, atomRank: 1)
!644 = !DILocation(line: 136, column: 37, scope: !645)
!645 = distinct !DILexicalBlock(scope: !318, file: !169, line: 136, column: 13)
!646 = !DILocation(line: 136, column: 32, scope: !645, atomGroup: 172, atomRank: 1)
!647 = !DILocation(line: 136, column: 13, scope: !318, atomGroup: 173, atomRank: 1)
!648 = !DILocation(line: 140, column: 72, scope: !649)
!649 = distinct !DILexicalBlock(scope: !650, file: !169, line: 139, column: 37)
!650 = distinct !DILexicalBlock(scope: !318, file: !169, line: 139, column: 13)
!651 = !DILocation(line: 140, column: 66, scope: !649)
!652 = !DILocation(line: 140, column: 64, scope: !649)
!653 = !DILocation(line: 140, column: 64, scope: !649, atomGroup: 109, atomRank: 3)
!654 = !DILocation(line: 140, column: 34, scope: !649, atomGroup: 109, atomRank: 2)
!655 = !DILocation(line: 140, column: 32, scope: !649, atomGroup: 109, atomRank: 1)
!656 = !DILocation(line: 141, column: 72, scope: !649)
!657 = !DILocation(line: 141, column: 66, scope: !649)
!658 = !DILocation(line: 141, column: 64, scope: !649)
!659 = !DILocation(line: 141, column: 64, scope: !649, atomGroup: 110, atomRank: 3)
!660 = !DILocation(line: 141, column: 34, scope: !649, atomGroup: 110, atomRank: 2)
!661 = !DILocation(line: 141, column: 32, scope: !649, atomGroup: 110, atomRank: 1)
!662 = !DILocation(line: 142, column: 72, scope: !649)
!663 = !DILocation(line: 142, column: 66, scope: !649)
!664 = !DILocation(line: 142, column: 64, scope: !649)
!665 = !DILocation(line: 142, column: 64, scope: !649, atomGroup: 111, atomRank: 3)
!666 = !DILocation(line: 142, column: 34, scope: !649, atomGroup: 111, atomRank: 2)
!667 = !DILocation(line: 142, column: 32, scope: !649, atomGroup: 111, atomRank: 1)
!668 = !DILocation(line: 140, column: 64, scope: !649, atomGroup: 178, atomRank: 3)
!669 = !DILocation(line: 140, column: 34, scope: !649, atomGroup: 178, atomRank: 2)
!670 = !DILocation(line: 140, column: 32, scope: !649, atomGroup: 178, atomRank: 1)
!671 = !DILocation(line: 141, column: 64, scope: !649, atomGroup: 179, atomRank: 3)
!672 = !DILocation(line: 141, column: 34, scope: !649, atomGroup: 179, atomRank: 2)
!673 = !DILocation(line: 141, column: 32, scope: !649, atomGroup: 179, atomRank: 1)
!674 = !DILocation(line: 142, column: 64, scope: !649, atomGroup: 180, atomRank: 3)
!675 = !DILocation(line: 142, column: 34, scope: !649, atomGroup: 180, atomRank: 2)
!676 = !DILocation(line: 142, column: 32, scope: !649, atomGroup: 180, atomRank: 1)
!677 = !DILocation(line: 132, column: 45, scope: !319, atomGroup: 114, atomRank: 2)
!678 = !DILocation(line: 132, column: 23, scope: !319, atomGroup: 96, atomRank: 1)
!679 = !DILocation(line: 132, column: 9, scope: !284, atomGroup: 97, atomRank: 1)
!680 = distinct !{!680, !681, !682}
!681 = !DILocation(line: 132, column: 9, scope: !284)
!682 = !DILocation(line: 144, column: 9, scope: !284)
!683 = !DILocation(line: 137, column: 74, scope: !684)
!684 = distinct !DILexicalBlock(scope: !645, file: !169, line: 136, column: 49)
!685 = !DILocation(line: 137, column: 71, scope: !684)
!686 = !DILocation(line: 137, column: 65, scope: !684)
!687 = !DILocation(line: 137, column: 63, scope: !684)
!688 = !DILocation(line: 137, column: 63, scope: !684, atomGroup: 103, atomRank: 3)
!689 = !DILocation(line: 137, column: 33, scope: !684, atomGroup: 103, atomRank: 2)
!690 = !DILocation(line: 137, column: 31, scope: !684, atomGroup: 103, atomRank: 1)
!691 = !DILocation(line: 136, column: 45, scope: !645, atomGroup: 104, atomRank: 2)
!692 = !DILocation(line: 136, column: 32, scope: !645, atomGroup: 101, atomRank: 1)
!693 = !DILocation(line: 136, column: 13, scope: !318, atomGroup: 102, atomRank: 1)
!694 = distinct !{!694, !695, !696}
!695 = !DILocation(line: 136, column: 13, scope: !318)
!696 = !DILocation(line: 138, column: 13, scope: !318)
!697 = !DILocation(line: 145, column: 39, scope: !284)
!698 = !DILocation(line: 145, column: 28, scope: !284)
!699 = !DILocation(line: 145, column: 9, scope: !284)
!700 = !DILocation(line: 146, column: 30, scope: !284)
!701 = !DILocation(line: 146, column: 41, scope: !284)
!702 = !DILocation(line: 146, column: 29, scope: !284)
!703 = !DILocation(line: 146, column: 113, scope: !284)
!704 = !DILocation(line: 146, column: 131, scope: !284)
!705 = !DILocation(line: 146, column: 118, scope: !284)
!706 = !DILocation(line: 146, column: 74, scope: !284)
!707 = !DILocation(line: 146, column: 9, scope: !284)
!708 = !DILocation(line: 147, column: 5, scope: !284)
!709 = !DILocation(line: 148, column: 1, scope: !273, atomGroup: 116, atomRank: 1)
!710 = !DISubprogram(name: "Res_RelocateOffsets", scope: !133, file: !133, line: 65, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubroutineType(types: !712)
!712 = !{null, !713, !714, !715}
!713 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
