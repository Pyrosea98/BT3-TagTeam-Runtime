; ModuleID = '/src/src/menu/menu_g.c'
source_filename = "/src/src/menu/menu_g.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MItemEntry = type { i8, [2 x i8], i8, [36 x i8] }
%struct.MTextBox = type { [140 x i8] }
%struct.anon = type { [3 x %struct.MItemSet], i32, i16, i16 }
%struct.MItemSet = type { [8 x i16] }
%struct.anon.0 = type { %struct.MItemSet, [12 x i8] }

@gItemPanel = dso_local local_unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !0
@.str = private unnamed_addr constant [16 x i8] c"mc_select_plate\00", align 1, !dbg !82
@.str.1 = private unnamed_addr constant [17 x i8] c"mc_list_plate_%d\00", align 1, !dbg !88
@gCommonRes = external local_unnamed_addr global i32, align 4
@.str.2 = private unnamed_addr constant [18 x i8] c"mc_yajirusi_right\00", align 1, !dbg !93
@.str.3 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_left\00", align 1, !dbg !98
@.str.4 = private unnamed_addr constant [19 x i8] c"mc_select_text_off\00", align 1, !dbg !100
@.str.5 = private unnamed_addr constant [18 x i8] c"mc_select_text_on\00", align 1, !dbg !105
@.str.6 = private unnamed_addr constant [13 x i8] c"mc_name_text\00", align 1, !dbg !107
@.str.7 = private unnamed_addr constant [13 x i8] c"mc_form_text\00", align 1, !dbg !112
@.str.8 = private unnamed_addr constant [25 x i8] c"mc_ability_limit_big_num\00", align 1, !dbg !114
@.str.9 = private unnamed_addr constant [23 x i8] c"mc_ability_limit_s_num\00", align 1, !dbg !119
@.str.10 = private unnamed_addr constant [18 x i8] c"mc_list_plate_off\00", align 1, !dbg !124
@.str.11 = private unnamed_addr constant [17 x i8] c"mc_list_plate_on\00", align 1, !dbg !126
@.str.12 = private unnamed_addr constant [15 x i8] c"mc_icon_custom\00", align 1, !dbg !128
@.str.13 = private unnamed_addr constant [18 x i8] c"mc_icon_item_cost\00", align 1, !dbg !133
@.str.14 = private unnamed_addr constant [20 x i8] c"mc_icon_item_potara\00", align 1, !dbg !135
@.str.15 = private unnamed_addr constant [14 x i8] c"mc_dammy_text\00", align 1, !dbg !140
@.str.16 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !143
@.str.17 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !146
@.str.18 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !148
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.19 = private unnamed_addr constant [10 x i8] c"fl_evo_in\00", align 1, !dbg !153
@.str.20 = private unnamed_addr constant [14 x i8] c"fl_evo_cansel\00", align 1, !dbg !158

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !212 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !233
    #dbg_assign(i1 poison, !220, !DIExpression(), !233, ptr %4, !DIExpression(), !234)
  %5 = alloca [64 x i8], align 16, !DIAssignID !235
    #dbg_assign(i1 poison, !226, !DIExpression(), !235, ptr %5, !DIExpression(), !234)
    #dbg_value(i32 %0, !217, !DIExpression(), !234)
    #dbg_value(i32 %1, !218, !DIExpression(), !234)
    #dbg_value(ptr %2, !219, !DIExpression(), !234)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !236
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !237
  %6 = sext i32 %0 to i64, !dbg !238
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %6, !dbg !238
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !239
    #dbg_value(ptr addrspace(271) %8, !230, !DIExpression(), !234)
    #dbg_value(ptr addrspace(271) %8, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !234)
  switch i32 %1, label %16 [
    i32 0, label %9
    i32 1, label %11
  ], !dbg !240

9:                                                ; preds = %3
  %10 = call i32 @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str) #5, !dbg !241
  br label %16, !dbg !243

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 172, !dbg !244
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !244
  %14 = add nsw i32 %13, 1, !dbg !245
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %14) #5, !dbg !246
  br label %16, !dbg !247

16:                                               ; preds = %3, %11, %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !248
    #dbg_value(ptr addrspace(271) %17, !231, !DIExpression(), !234)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !249
  call void @Flash_FindLabel(ptr noundef %18, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !250
  call void @Flash_ClipGotoLabel(ptr noundef %18, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !251
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !252
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !252
  ret void, !dbg !253
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !254 dso_local i32 @strcpy(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !262 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !267 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Init(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !270 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !280
    #dbg_assign(i1 poison, !277, !DIExpression(), !280, ptr %3, !DIExpression(), !281)
    #dbg_value(ptr %0, !275, !DIExpression(), !281)
    #dbg_value(i32 %1, !276, !DIExpression(), !281)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !282
    #dbg_assign(ptr addrspace(271) null, !277, !DIExpression(), !283, ptr %3, !DIExpression(), !281)
  %4 = tail call ptr @Heap_Alloc(i32 noundef 1736, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !284
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !285
  %6 = sext i32 %1 to i64, !dbg !286
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %6, !dbg !286
  store ptr addrspace(271) %5, ptr %7, align 4, !dbg !287
  %8 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 1736) #5, !dbg !288
  %9 = load ptr addrspace(271), ptr %7, align 4, !dbg !289
    #dbg_value(ptr addrspace(271) %9, !278, !DIExpression(), !281)
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !290
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !291
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !291
  %13 = and i32 %12, -4, !dbg !292
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %13, !dbg !293
  store ptr addrspace(271) %14, ptr %3, align 4, !dbg !294, !DIAssignID !295
    #dbg_assign(ptr addrspace(271) %14, !277, !DIExpression(), !295, ptr %3, !DIExpression(), !281)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !296
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %15, ptr noundef %15) #5, !dbg !297
  %16 = load ptr addrspace(271), ptr %3, align 4, !dbg !298
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !299
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !299
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !300
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 4, !dbg !301
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !302
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !302
  %22 = and i32 %21, -4, !dbg !303
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %22, !dbg !304
  store ptr addrspace(271) %23, ptr %3, align 4, !dbg !305, !DIAssignID !306
    #dbg_assign(ptr addrspace(271) %23, !277, !DIExpression(), !306, ptr %3, !DIExpression(), !281)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !307
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %24, ptr noundef %24) #5, !dbg !308
  %25 = load ptr addrspace(271), ptr %3, align 4, !dbg !309
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !310
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !310
  %28 = icmp eq i32 %1, 0, !dbg !311
  %29 = select i1 %28, i32 0, i32 64, !dbg !312
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %29, !dbg !313
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 132, !dbg !314
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !315
  %32 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !316
  %33 = select i1 %28, i32 128, i32 192, !dbg !317
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %33, !dbg !318
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 136, !dbg !319
  store ptr addrspace(271) %34, ptr addrspace(271) %35, align 4, !dbg !320
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !321
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !321
  %38 = and i32 %37, -4, !dbg !322
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %38, !dbg !323
  store ptr addrspace(271) %39, ptr %3, align 4, !dbg !324, !DIAssignID !325
    #dbg_assign(ptr addrspace(271) %39, !277, !DIExpression(), !325, ptr %3, !DIExpression(), !281)
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !326
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %40, ptr noundef %40) #5, !dbg !327
  %41 = load ptr addrspace(271), ptr %3, align 4, !dbg !328
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !329
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !329
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !330
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !331
  store ptr addrspace(271) %44, ptr addrspace(271) %45, align 4, !dbg !332
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !333
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !333
  %48 = and i32 %47, -4, !dbg !334
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %48, !dbg !335
  store ptr addrspace(271) %49, ptr %3, align 4, !dbg !336, !DIAssignID !337
    #dbg_assign(ptr addrspace(271) %49, !277, !DIExpression(), !337, ptr %3, !DIExpression(), !281)
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !338
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %50, ptr noundef %50) #5, !dbg !339
  %51 = load ptr addrspace(271), ptr %3, align 4, !dbg !340
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !341
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !341
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !342
  store ptr addrspace(271) %53, ptr addrspace(271) %54, align 4, !dbg !343
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 64, !dbg !344
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 100, !dbg !345
  store ptr addrspace(271) %55, ptr addrspace(271) %56, align 4, !dbg !346
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !347
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !347
  %59 = and i32 %58, -4, !dbg !348
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %59, !dbg !349
  store ptr addrspace(271) %60, ptr %3, align 4, !dbg !350, !DIAssignID !351
    #dbg_assign(ptr addrspace(271) %60, !277, !DIExpression(), !351, ptr %3, !DIExpression(), !281)
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !352
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %61, ptr noundef %61) #5, !dbg !353
  %62 = load ptr addrspace(271), ptr %3, align 4, !dbg !354
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !355
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !355
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 64, !dbg !356
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 108, !dbg !357
  store ptr addrspace(271) %65, ptr addrspace(271) %66, align 4, !dbg !358
  %67 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !359
  %68 = select i1 %28, i32 3, i32 4, !dbg !360
  %69 = select i1 %28, i32 1, i32 2, !dbg !360
  %70 = select i1 %28, i32 0, i32 192, !dbg !360
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 %70, !dbg !360
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !361
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !362
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !363
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !364
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !364
  %76 = and i32 %75, -4, !dbg !365
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %76, !dbg !366
  store ptr addrspace(271) %77, ptr %3, align 4, !dbg !367, !DIAssignID !368
    #dbg_assign(ptr addrspace(271) %77, !277, !DIExpression(), !368, ptr %3, !DIExpression(), !281)
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !369
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %78, ptr noundef %78) #5, !dbg !370
  %79 = load ptr addrspace(271), ptr %3, align 4, !dbg !371
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !372
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !372
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !373
  store ptr addrspace(271) %81, ptr addrspace(271) %82, align 4, !dbg !374
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !375
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !375
  %85 = and i32 %84, -4, !dbg !376
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %85, !dbg !377
  store ptr addrspace(271) %86, ptr %3, align 4, !dbg !378, !DIAssignID !379
    #dbg_assign(ptr addrspace(271) %86, !277, !DIExpression(), !379, ptr %3, !DIExpression(), !281)
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !380
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %87, ptr noundef %87) #5, !dbg !381
  %88 = load ptr addrspace(271), ptr %3, align 4, !dbg !382
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !383
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !383
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 64, !dbg !384
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 120, !dbg !385
  store ptr addrspace(271) %91, ptr addrspace(271) %92, align 4, !dbg !386
  %93 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !387
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 128, !dbg !388
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 124, !dbg !389
  store ptr addrspace(271) %94, ptr addrspace(271) %95, align 4, !dbg !390
  %96 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !391
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 192, !dbg !392
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 128, !dbg !393
  store ptr addrspace(271) %97, ptr addrspace(271) %98, align 4, !dbg !394
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !395
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !395
  %101 = and i32 %100, -4, !dbg !396
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %101, !dbg !397
  store ptr addrspace(271) %102, ptr %3, align 4, !dbg !398, !DIAssignID !399
    #dbg_assign(ptr addrspace(271) %102, !277, !DIExpression(), !399, ptr %3, !DIExpression(), !281)
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !400
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %103, ptr noundef %103) #5, !dbg !401
  %104 = load ptr addrspace(271), ptr %3, align 4, !dbg !402
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !403
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !403
  store ptr addrspace(271) %106, ptr addrspace(271) %72, align 4, !dbg !404
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !405
  store ptr addrspace(271) %106, ptr addrspace(271) %107, align 4, !dbg !406
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !407
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !407
  %110 = and i32 %109, -4, !dbg !408
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %110, !dbg !409
  store ptr addrspace(271) %111, ptr %3, align 4, !dbg !410, !DIAssignID !411
    #dbg_assign(ptr addrspace(271) %111, !277, !DIExpression(), !411, ptr %3, !DIExpression(), !281)
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !412
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %112, ptr noundef %112) #5, !dbg !413
  %113 = load ptr addrspace(271), ptr %3, align 4, !dbg !414
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 16, !dbg !415
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !415
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !416
  store ptr addrspace(271) %115, ptr addrspace(271) %116, align 4, !dbg !417
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !418
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !418
  %119 = and i32 %118, -4, !dbg !419
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %119, !dbg !420
  store ptr addrspace(271) %120, ptr %3, align 4, !dbg !421, !DIAssignID !422
    #dbg_assign(ptr addrspace(271) %120, !277, !DIExpression(), !422, ptr %3, !DIExpression(), !281)
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !423
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %121, ptr noundef %121) #5, !dbg !424
  %122 = load ptr addrspace(271), ptr %3, align 4, !dbg !425
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !426
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !426
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !427
  store ptr addrspace(271) %124, ptr addrspace(271) %125, align 4, !dbg !428
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 64, !dbg !429
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !430
  store ptr addrspace(271) %126, ptr addrspace(271) %127, align 4, !dbg !431
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !432
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !432
  %130 = and i32 %129, -4, !dbg !433
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %130, !dbg !434
  store ptr addrspace(271) %131, ptr %3, align 4, !dbg !435, !DIAssignID !436
    #dbg_assign(ptr addrspace(271) %131, !277, !DIExpression(), !436, ptr %3, !DIExpression(), !281)
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !437
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %132, ptr noundef %132) #5, !dbg !438
  %133 = load ptr addrspace(271), ptr %3, align 4, !dbg !439
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 16, !dbg !440
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !440
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 192, !dbg !441
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !442
  store ptr addrspace(271) %136, ptr addrspace(271) %137, align 4, !dbg !443
  %138 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !444
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 256, !dbg !445
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !446
  store ptr addrspace(271) %139, ptr addrspace(271) %140, align 4, !dbg !447
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !448
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !449
  %143 = getelementptr i32, ptr addrspace(271) %10, i32 %1, !dbg !450
  %144 = getelementptr i8, ptr addrspace(271) %143, i32 16, !dbg !450
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !450
  %146 = and i32 %145, -4, !dbg !451
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %146, !dbg !452
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !453
  %149 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !454
  call void @Flash_Create(ptr noundef %142, ptr noundef %148, ptr noundef %149) #5, !dbg !455
  call void @Flash_Play(ptr noundef %142, i32 noundef 1) #5, !dbg !456
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !457
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !457
  %152 = and i32 %151, -4, !dbg !458
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %152, !dbg !459
  store ptr addrspace(271) %153, ptr addrspace(271) %9, align 4, !dbg !460
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !461
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !461
  %156 = and i32 %155, -4, !dbg !462
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %156, !dbg !463
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !464
  store ptr addrspace(271) %157, ptr addrspace(271) %158, align 4, !dbg !465
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 60, !dbg !466
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !466
  %161 = and i32 %160, -4, !dbg !467
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %161, !dbg !468
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !469
  store ptr addrspace(271) %162, ptr addrspace(271) %163, align 4, !dbg !470
  %164 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !471
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 12, !dbg !471
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !471
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 8, !dbg !472
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !472
  %169 = and i32 %168, -4, !dbg !473
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 %169, !dbg !474
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1732, !dbg !475
  store ptr addrspace(271) %170, ptr addrspace(271) %171, align 4, !dbg !476
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 192, !dbg !477
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !478
  %174 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !479
  call void @TextBox_Init(ptr noundef %173, ptr noundef %174, i32 noundef %69) #5, !dbg !480
  call void @TextBox_SetUnk80(ptr noundef %173, i32 noundef 1) #5, !dbg !481
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 332, !dbg !482
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !483
  %177 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !484
  %178 = addrspacecast ptr addrspace(271) %177 to ptr, !dbg !484
  call void @TextBox_Init(ptr noundef %176, ptr noundef %178, i32 noundef %68) #5, !dbg !485
  call void @TextBox_SetUnk80(ptr noundef %176, i32 noundef 1) #5, !dbg !486
    #dbg_value(i32 0, !279, !DIExpression(), !281)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 472
    #dbg_value(i32 0, !279, !DIExpression(), !281)
    #dbg_value(i32 0, !279, !DIExpression(), !281)
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !487
  %181 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %180, ptr noundef %182, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %180, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 1, !279, !DIExpression(), !281)
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 612, !dbg !493
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !487
  %185 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %184, ptr noundef %186, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %184, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 2, !279, !DIExpression(), !281)
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 752, !dbg !493
  %188 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !487
  %189 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %188, ptr noundef %190, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %188, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 3, !279, !DIExpression(), !281)
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 892, !dbg !493
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !487
  %193 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %192, ptr noundef %194, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %192, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 4, !279, !DIExpression(), !281)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1032, !dbg !493
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !487
  %197 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %198 = addrspacecast ptr addrspace(271) %197 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %196, ptr noundef %198, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %196, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 5, !279, !DIExpression(), !281)
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1172, !dbg !493
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !487
  %201 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %200, ptr noundef %202, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %200, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 6, !279, !DIExpression(), !281)
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1312, !dbg !493
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !487
  %205 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %204, ptr noundef %206, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %204, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 7, !279, !DIExpression(), !281)
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1452, !dbg !493
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !487
  %209 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !490
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !490
  call void @TextBox_Init(ptr noundef %208, ptr noundef %210, i32 noundef 6) #5, !dbg !491
  call void @TextBox_SetUnk80(ptr noundef %208, i32 noundef 1) #5, !dbg !492
    #dbg_value(i32 8, !279, !DIExpression(), !281)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !494
  ret void, !dbg !495
}

; Function Attrs: noimplicitfloat
declare !dbg !496 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !500 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !506 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !516 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Term(i32 noundef %0) local_unnamed_addr #0 !dbg !519 {
    #dbg_value(i32 %0, !523, !DIExpression(), !524)
  %2 = sext i32 %0 to i64, !dbg !525
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %2, !dbg !525
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !525
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !526
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !527
  tail call void @Flash_Destroy(ptr noundef %6) #5, !dbg !528
  %7 = load ptr addrspace(271), ptr %3, align 4, !dbg !529
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !531
  br i1 %8, label %11, label %9, !dbg !532

9:                                                ; preds = %1
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !533
  tail call void @Heap_Free(ptr noundef %10) #5, !dbg !535
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !536
  br label %11, !dbg !537

11:                                               ; preds = %9, %1
  ret void, !dbg !538
}

; Function Attrs: noimplicitfloat
declare !dbg !539 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Draw(i32 noundef %0) local_unnamed_addr #0 !dbg !545 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !562
    #dbg_assign(i1 poison, !548, !DIExpression(), !562, ptr %2, !DIExpression(), !563)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !564
    #dbg_assign(i1 poison, !549, !DIExpression(), !564, ptr %3, !DIExpression(), !563)
  %4 = alloca [64 x i8], align 16, !DIAssignID !565
    #dbg_assign(i1 poison, !558, !DIExpression(), !565, ptr %4, !DIExpression(), !563)
    #dbg_value(i32 %0, !547, !DIExpression(), !563)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !566
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !567
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !568
  %5 = sext i32 %0 to i64, !dbg !569
  %6 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %5, !dbg !569
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !570
    #dbg_value(ptr addrspace(271) %7, !559, !DIExpression(), !563)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !571
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !571
  %10 = and i32 %9, 8, !dbg !573
  %11 = icmp eq i32 %10, 0, !dbg !574
  br i1 %11, label %128, label %12, !dbg !575

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !576
    #dbg_value(ptr addrspace(271) %13, !560, !DIExpression(), !563)
  %14 = shl nsw i32 %0, 5, !dbg !577
  store i32 %14, ptr %3, align 4, !dbg !578, !DIAssignID !579
    #dbg_assign(i32 %14, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !579, ptr %3, !DIExpression(), !563)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !580
  store i32 0, ptr %15, align 4, !dbg !581, !DIAssignID !582
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !582, ptr %15, !DIExpression(), !563)
  %16 = add nsw i32 %14, 32, !dbg !583
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !584
  store i32 %16, ptr %17, align 4, !dbg !585, !DIAssignID !586
    #dbg_assign(i32 %16, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !586, ptr %17, !DIExpression(), !563)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !587
  store i32 32, ptr %18, align 4, !dbg !588, !DIAssignID !589
    #dbg_assign(i32 32, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !589, ptr %18, !DIExpression(), !563)
  %19 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !590
  %20 = icmp eq i32 %0, 0, !dbg !591
  %21 = select i1 %20, ptr @.str.3, ptr @.str.2, !dbg !591
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull @.str, ptr noundef nonnull %21, ptr noundef nonnull %2) #5, !dbg !592
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !593
  store i32 0, ptr %3, align 4, !dbg !594, !DIAssignID !595
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !595, ptr %3, !DIExpression(), !563)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !596
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !596
  %24 = shl nsw i32 %23, 5, !dbg !597
  store i32 %24, ptr %15, align 4, !dbg !598, !DIAssignID !599
    #dbg_assign(i32 %24, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !599, ptr %15, !DIExpression(), !563)
  store i32 256, ptr %17, align 4, !dbg !600, !DIAssignID !601
    #dbg_assign(i32 256, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !601, ptr %17, !DIExpression(), !563)
  %25 = add nsw i32 %24, 32, !dbg !602
  store i32 %25, ptr %18, align 4, !dbg !603, !DIAssignID !604
    #dbg_assign(i32 %25, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !604, ptr %18, !DIExpression(), !563)
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull @.str, ptr noundef nonnull @.str.4, ptr noundef nonnull %2) #5, !dbg !605
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !606
  store i32 0, ptr %3, align 4, !dbg !607, !DIAssignID !608
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !608, ptr %3, !DIExpression(), !563)
  %26 = load i32, ptr addrspace(271) %22, align 4, !dbg !609
  %27 = shl nsw i32 %26, 5, !dbg !610
  store i32 %27, ptr %15, align 4, !dbg !611, !DIAssignID !612
    #dbg_assign(i32 %27, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !612, ptr %15, !DIExpression(), !563)
  store i32 256, ptr %17, align 4, !dbg !613, !DIAssignID !614
    #dbg_assign(i32 256, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !614, ptr %17, !DIExpression(), !563)
  %28 = add nsw i32 %27, 32, !dbg !615
  store i32 %28, ptr %18, align 4, !dbg !616, !DIAssignID !617
    #dbg_assign(i32 %28, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !617, ptr %18, !DIExpression(), !563)
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull @.str, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #5, !dbg !618
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !619
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %2) #5, !dbg !620
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !621
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !621
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !622
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !623
  call void @TextBox_AttachLine(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %30, ptr noundef %32) #5, !dbg !624
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %2) #5, !dbg !625
  %33 = load i32, ptr addrspace(271) %29, align 4, !dbg !626
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 332, !dbg !627
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !628
  call void @TextBox_AttachLine(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %33, ptr noundef %35) #5, !dbg !629
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !630
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !630
  %38 = srem i32 %37, 4, !dbg !631
  %39 = shl nsw i32 %38, 6, !dbg !632
  store i32 %39, ptr %3, align 4, !dbg !633, !DIAssignID !634
    #dbg_assign(i32 %39, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !634, ptr %3, !DIExpression(), !563)
  %40 = sdiv i32 %37, 4, !dbg !635
  %41 = shl nsw i32 %40, 6, !dbg !636
  store i32 %41, ptr %15, align 4, !dbg !637, !DIAssignID !638
    #dbg_assign(i32 %41, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !638, ptr %15, !DIExpression(), !563)
  %42 = add nsw i32 %39, 64, !dbg !639
  store i32 %42, ptr %17, align 4, !dbg !640, !DIAssignID !641
    #dbg_assign(i32 %42, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !641, ptr %17, !DIExpression(), !563)
  %43 = add nsw i32 %41, 64, !dbg !642
  store i32 %43, ptr %18, align 4, !dbg !643, !DIAssignID !644
    #dbg_assign(i32 %43, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !644, ptr %18, !DIExpression(), !563)
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %2) #5, !dbg !645
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !646
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !647
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !647
  %46 = srem i32 %45, 4, !dbg !648
  %47 = shl nsw i32 %46, 5, !dbg !649
  store i32 %47, ptr %3, align 4, !dbg !650, !DIAssignID !651
    #dbg_assign(i32 %47, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !651, ptr %3, !DIExpression(), !563)
  %48 = sdiv i32 %45, 4, !dbg !652
  %49 = shl nsw i32 %48, 5, !dbg !653
  store i32 %49, ptr %15, align 4, !dbg !654, !DIAssignID !655
    #dbg_assign(i32 %49, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !655, ptr %15, !DIExpression(), !563)
  %50 = add nsw i32 %47, 32, !dbg !656
  store i32 %50, ptr %17, align 4, !dbg !657, !DIAssignID !658
    #dbg_assign(i32 %50, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !658, ptr %17, !DIExpression(), !563)
  %51 = add nsw i32 %49, 32, !dbg !659
  store i32 %51, ptr %18, align 4, !dbg !660, !DIAssignID !661
    #dbg_assign(i32 %51, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !661, ptr %18, !DIExpression(), !563)
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef null, ptr noundef nonnull @.str.9, ptr noundef nonnull %2) #5, !dbg !662
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !663
    #dbg_value(i32 0, !561, !DIExpression(), !563)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 172
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1732
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 472
  br label %57, !dbg !664

57:                                               ; preds = %12, %125
  %58 = phi i32 [ 0, %12 ], [ %59, %125 ]
    #dbg_value(i32 %58, !561, !DIExpression(), !563)
  %59 = add nuw nsw i32 %58, 1, !dbg !665
  %60 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.1, i32 noundef %59) #5, !dbg !668
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.10, ptr noundef nonnull %2) #5, !dbg !669
  %61 = load i32, ptr addrspace(271) %52, align 4, !dbg !670
  %62 = icmp slt i32 %58, %61, !dbg !672
  %63 = icmp eq i32 %58, 7
  %64 = or i1 %63, %62, !dbg !673
  br i1 %64, label %65, label %70, !dbg !673

65:                                               ; preds = %57
  %66 = getelementptr inbounds nuw i16, ptr addrspace(271) %53, i32 %58, !dbg !674
  %67 = load i16, ptr addrspace(271) %66, align 2, !dbg !674
  %68 = icmp eq i16 %67, 0, !dbg !677
  %69 = select i1 %68, i32 5, i32 4
  br label %70

70:                                               ; preds = %57, %65
  %71 = phi i32 [ %69, %65 ], [ 7, %57 ]
  call void @Flash_ClipSetTex(ptr noundef %19, ptr noundef nonnull %2, i32 noundef %71) #5, !dbg !678
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.11, ptr noundef nonnull %2) #5, !dbg !679
  %72 = getelementptr inbounds nuw i16, ptr addrspace(271) %53, i32 %58, !dbg !680
  %73 = load i16, ptr addrspace(271) %72, align 2, !dbg !680
  %74 = icmp eq i16 %73, 0, !dbg !682
  %75 = zext i1 %74 to i32
  call void @Flash_ClipSetTex(ptr noundef %19, ptr noundef nonnull %2, i32 noundef %75) #5, !dbg !683
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.12, ptr noundef nonnull %2) #5, !dbg !684
  %76 = load i32, ptr addrspace(271) %54, align 4, !dbg !685
  %77 = icmp eq i32 %76, %58, !dbg !687
  br i1 %77, label %78, label %79, !dbg !688

78:                                               ; preds = %70
  store i32 128, ptr %17, align 4, !dbg !689, !DIAssignID !691
    #dbg_assign(i32 128, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !691, ptr %17, !DIExpression(), !563)
  store i32 64, ptr %3, align 4, !dbg !692, !DIAssignID !693
    #dbg_assign(i32 64, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !693, ptr %3, !DIExpression(), !563)
  store i32 0, ptr %15, align 4, !dbg !694, !DIAssignID !695
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !695, ptr %15, !DIExpression(), !563)
  store i32 64, ptr %18, align 4, !dbg !696, !DIAssignID !697
    #dbg_assign(i32 64, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !697, ptr %18, !DIExpression(), !563)
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !698
  br label %79, !dbg !699

79:                                               ; preds = %70, %78
  %80 = phi i32 [ 1, %78 ], [ 0, %70 ]
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %80) #5, !dbg !700
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.13, ptr noundef nonnull %2) #5, !dbg !701
  %81 = load i16, ptr addrspace(271) %72, align 2, !dbg !702
  %82 = icmp eq i16 %81, 0, !dbg !704
  br i1 %82, label %102, label %83, !dbg !705

83:                                               ; preds = %79
  %84 = zext i16 %81 to i32, !dbg !702
  %85 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !706
  %86 = getelementptr %struct.MItemEntry, ptr addrspace(271) %85, i32 %84, !dbg !709
  %87 = getelementptr i8, ptr addrspace(271) %86, i32 -37, !dbg !710
  %88 = load i8, ptr addrspace(271) %87, align 1, !dbg !710
  %89 = icmp eq i8 %88, 0, !dbg !711
  br i1 %89, label %101, label %90, !dbg !712

90:                                               ; preds = %83
  %91 = zext i8 %88 to i32, !dbg !709
  %92 = shl nuw nsw i32 %91, 5, !dbg !713
  %93 = add nsw i32 %92, -32, !dbg !715
  store i32 %93, ptr %3, align 4, !dbg !716, !DIAssignID !717
    #dbg_assign(i32 %93, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !717, ptr %3, !DIExpression(), !563)
  %94 = add nsw i32 %84, -1, !dbg !718
  %95 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !719
  %96 = call i32 @ItemTbl_GetClass(i32 noundef %94, ptr noundef %95) #5, !dbg !720
  %97 = mul nsw i32 %96, 42, !dbg !721
  store i32 %97, ptr %15, align 4, !dbg !722, !DIAssignID !723
    #dbg_assign(i32 %97, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !723, ptr %15, !DIExpression(), !563)
  %98 = load i32, ptr %3, align 4, !dbg !724
  %99 = add nsw i32 %98, 32, !dbg !725
  store i32 %99, ptr %17, align 4, !dbg !726, !DIAssignID !727
    #dbg_assign(i32 %99, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !727, ptr %17, !DIExpression(), !563)
  %100 = add nsw i32 %97, 42, !dbg !728
  store i32 %100, ptr %18, align 4, !dbg !729, !DIAssignID !730
    #dbg_assign(i32 %100, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !730, ptr %18, !DIExpression(), !563)
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 1) #5, !dbg !731
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !732
  br label %103, !dbg !733

101:                                              ; preds = %83
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #5, !dbg !734
  br label %103

102:                                              ; preds = %79
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #5, !dbg !736
  br label %103

103:                                              ; preds = %90, %101, %102
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.14, ptr noundef nonnull %2) #5, !dbg !738
  %104 = load i16, ptr addrspace(271) %72, align 2, !dbg !739
  %105 = icmp eq i16 %104, 0, !dbg !741
  br i1 %105, label %115, label %106, !dbg !742

106:                                              ; preds = %103
  %107 = zext i16 %104 to i32, !dbg !739
  %108 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !743
  %109 = getelementptr %struct.MItemEntry, ptr addrspace(271) %108, i32 %107, !dbg !745
  %110 = getelementptr i8, ptr addrspace(271) %109, i32 -40, !dbg !745
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !746
  %112 = zext i8 %111 to i32, !dbg !745
  %113 = shl nuw nsw i32 %112, 6, !dbg !747
  store i32 %113, ptr %3, align 4, !dbg !748, !DIAssignID !749
    #dbg_assign(i32 %113, !549, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !749, ptr %3, !DIExpression(), !563)
  store i32 0, ptr %15, align 4, !dbg !750, !DIAssignID !751
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !751, ptr %15, !DIExpression(), !563)
  store i32 64, ptr %18, align 4, !dbg !752, !DIAssignID !753
    #dbg_assign(i32 64, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !753, ptr %18, !DIExpression(), !563)
  %114 = add nuw nsw i32 %113, 64, !dbg !754
  store i32 %114, ptr %17, align 4, !dbg !755, !DIAssignID !756
    #dbg_assign(i32 %114, !549, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !756, ptr %17, !DIExpression(), !563)
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 1) #5, !dbg !757
  call void @Flash_ClipSetUv(ptr noundef %19, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !758
  br label %116, !dbg !759

115:                                              ; preds = %103
  call void @Flash_ClipSetFlags(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #5, !dbg !760
  br label %116

116:                                              ; preds = %115, %106
  %117 = load i16, ptr addrspace(271) %72, align 2, !dbg !762
  %118 = icmp eq i16 %117, 0, !dbg !764
  br i1 %118, label %125, label %119, !dbg !765

119:                                              ; preds = %116
  call void @Flash_FindLabel(ptr noundef %19, ptr noundef nonnull %4, ptr noundef nonnull @.str.15, ptr noundef nonnull %2) #5, !dbg !766
  %120 = load i16, ptr addrspace(271) %72, align 2, !dbg !768
  %121 = zext i16 %120 to i32, !dbg !768
  %122 = add nsw i32 %121, -1, !dbg !769
  %123 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %56, i32 %58, !dbg !770
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !771
  call void @TextBox_AttachLine(ptr noundef %19, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %122, ptr noundef %124) #5, !dbg !772
  br label %125, !dbg !773

125:                                              ; preds = %116, %119
    #dbg_value(i32 %59, !561, !DIExpression(), !563)
  %126 = icmp eq i32 %59, 8, !dbg !774
  br i1 %126, label %127, label %57, !dbg !775, !llvm.loop !776

127:                                              ; preds = %125
  call void @Flash_Draw(ptr noundef %19) #5, !dbg !779
  call void @Font_FlushAll() #5, !dbg !780
  br label %128, !dbg !781

128:                                              ; preds = %1, %127
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !781
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !781
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !781
  ret void, !dbg !782
}

; Function Attrs: noimplicitfloat
declare !dbg !783 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !787 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !790 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !793 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !796 dso_local i32 @ItemTbl_GetClass(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !800 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !801 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Update(i32 noundef %0) local_unnamed_addr #0 !dbg !804 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !808
    #dbg_assign(i1 poison, !220, !DIExpression(), !808, ptr %2, !DIExpression(), !809)
  %3 = alloca [64 x i8], align 16, !DIAssignID !815
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !816
    #dbg_assign(i1 poison, !220, !DIExpression(), !816, ptr %4, !DIExpression(), !817)
  %5 = alloca [64 x i8], align 16, !DIAssignID !819
    #dbg_value(i32 %0, !806, !DIExpression(), !820)
  %6 = sext i32 %0 to i64, !dbg !821
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %6, !dbg !821
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !822
    #dbg_value(ptr addrspace(271) %8, !807, !DIExpression(), !820)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 148, !dbg !823
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !823
  %11 = and i32 %10, 8, !dbg !824
  %12 = icmp eq i32 %11, 0, !dbg !825
  br i1 %12, label %44, label %13, !dbg !826

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !827
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !828
  tail call void @Flash_Advance(ptr noundef %15) #5, !dbg !829
  %16 = load i32, ptr addrspace(271) %9, align 4, !dbg !830
  %17 = and i32 %16, 4, !dbg !831
  %18 = icmp eq i32 %17, 0, !dbg !832
  br i1 %18, label %19, label %33, !dbg !833

19:                                               ; preds = %13
    #dbg_assign(i1 poison, !226, !DIExpression(), !819, ptr %5, !DIExpression(), !817)
    #dbg_value(i32 %0, !217, !DIExpression(), !817)
    #dbg_value(i32 0, !218, !DIExpression(), !817)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !817)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !834
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !835
  %20 = load ptr addrspace(271), ptr %7, align 4, !dbg !836
    #dbg_value(ptr addrspace(271) %20, !230, !DIExpression(), !817)
    #dbg_value(ptr addrspace(271) %20, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !817)
  %21 = call i32 @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str) #5, !dbg !837
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !838
    #dbg_value(ptr addrspace(271) %22, !231, !DIExpression(), !817)
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !839
  call void @Flash_FindLabel(ptr noundef %23, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !840
  call void @Flash_ClipGotoLabel(ptr noundef %23, ptr noundef nonnull %4, ptr noundef nonnull @.str.16) #5, !dbg !841
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !842
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !842
    #dbg_assign(i1 poison, !226, !DIExpression(), !815, ptr %3, !DIExpression(), !809)
    #dbg_value(i32 %0, !217, !DIExpression(), !809)
    #dbg_value(i32 1, !218, !DIExpression(), !809)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !809)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !843
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !844
  %24 = load ptr addrspace(271), ptr %7, align 4, !dbg !845
    #dbg_value(ptr addrspace(271) %24, !230, !DIExpression(), !809)
    #dbg_value(ptr addrspace(271) %24, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !809)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 172, !dbg !846
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !846
  %27 = add nsw i32 %26, 1, !dbg !847
  %28 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %27) #5, !dbg !848
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !849
    #dbg_value(ptr addrspace(271) %29, !231, !DIExpression(), !809)
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !850
  call void @Flash_FindLabel(ptr noundef %30, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !851
  call void @Flash_ClipGotoLabel(ptr noundef %30, ptr noundef nonnull %2, ptr noundef nonnull @.str.16) #5, !dbg !852
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !853
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !853
  %31 = load i32, ptr addrspace(271) %9, align 4, !dbg !854
  %32 = or i32 %31, 4, !dbg !855
  store i32 %32, ptr addrspace(271) %9, align 4, !dbg !856
  br label %33, !dbg !857

33:                                               ; preds = %19, %13
  %34 = phi i32 [ %32, %19 ], [ %16, %13 ], !dbg !858
  %35 = and i32 %34, 16, !dbg !860
  %36 = icmp eq i32 %35, 0, !dbg !861
  br i1 %36, label %44, label %37, !dbg !862

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !863
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !863
  %40 = and i32 %39, 2, !dbg !866
  %41 = icmp eq i32 %40, 0, !dbg !867
  br i1 %41, label %44, label %42, !dbg !868

42:                                               ; preds = %37
  %43 = and i32 %34, -25, !dbg !869
  store i32 %43, ptr addrspace(271) %9, align 4, !dbg !871
  br label %44, !dbg !872

44:                                               ; preds = %33, %42, %37, %1
  ret void, !dbg !873
}

; Function Attrs: noimplicitfloat
declare !dbg !874 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 65536) i32 @ItemPanel_Input(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !875 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !935
    #dbg_assign(i1 poison, !220, !DIExpression(), !935, ptr %3, !DIExpression(), !936)
  %4 = alloca [64 x i8], align 16, !DIAssignID !943
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !944
    #dbg_assign(i1 poison, !220, !DIExpression(), !944, ptr %5, !DIExpression(), !945)
  %6 = alloca [64 x i8], align 16, !DIAssignID !947
  %7 = alloca %struct.MFlashRef, align 4, !DIAssignID !948
    #dbg_assign(i1 poison, !220, !DIExpression(), !948, ptr %7, !DIExpression(), !949)
  %8 = alloca [64 x i8], align 16, !DIAssignID !952
  %9 = alloca %struct.MFlashRef, align 4, !DIAssignID !953
    #dbg_assign(i1 poison, !220, !DIExpression(), !953, ptr %9, !DIExpression(), !954)
  %10 = alloca [64 x i8], align 16, !DIAssignID !957
  %11 = alloca %struct.MFlashRef, align 4, !DIAssignID !958
    #dbg_assign(i1 poison, !220, !DIExpression(), !958, ptr %11, !DIExpression(), !959)
  %12 = alloca [64 x i8], align 16, !DIAssignID !961
  %13 = alloca %struct.MFlashRef, align 4, !DIAssignID !962
    #dbg_assign(i1 poison, !220, !DIExpression(), !962, ptr %13, !DIExpression(), !963)
  %14 = alloca [64 x i8], align 16, !DIAssignID !966
  %15 = alloca %struct.MFlashRef, align 4, !DIAssignID !967
    #dbg_assign(i1 poison, !220, !DIExpression(), !967, ptr %15, !DIExpression(), !968)
  %16 = alloca [64 x i8], align 16, !DIAssignID !970
    #dbg_value(i32 %0, !879, !DIExpression(), !971)
    #dbg_value(i32 %1, !880, !DIExpression(), !971)
  %17 = sext i32 %0 to i64, !dbg !972
  %18 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %17, !dbg !972
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !973
    #dbg_value(ptr addrspace(271) %19, !881, !DIExpression(), !971)
    #dbg_value(i32 0, !882, !DIExpression(), !971)
  %20 = tail call ptr @Port_Pad(i32 noundef %1) #5, !dbg !974
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !975
    #dbg_value(ptr addrspace(271) %21, !883, !DIExpression(), !971)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 400, !dbg !976
  %23 = load i32, ptr addrspace(271) %22, align 16, !dbg !976
  %24 = and i32 %23, 8, !dbg !977
  %25 = icmp eq i32 %24, 0, !dbg !978
  br i1 %25, label %55, label %26, !dbg !979

26:                                               ; preds = %2
    #dbg_assign(i1 poison, !226, !DIExpression(), !970, ptr %16, !DIExpression(), !968)
    #dbg_value(i32 %0, !217, !DIExpression(), !968)
    #dbg_value(i32 1, !218, !DIExpression(), !968)
    #dbg_value(ptr @.str.17, !219, !DIExpression(), !968)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #4, !dbg !980
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #4, !dbg !981
  %27 = load ptr addrspace(271), ptr %18, align 4, !dbg !982
    #dbg_value(ptr addrspace(271) %27, !230, !DIExpression(), !968)
    #dbg_value(ptr addrspace(271) %27, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !968)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 172, !dbg !983
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !983
  %30 = add nsw i32 %29, 1, !dbg !984
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %16, ptr noundef nonnull @.str.1, i32 noundef %30) #5, !dbg !985
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !986
    #dbg_value(ptr addrspace(271) %32, !231, !DIExpression(), !968)
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !987
  call void @Flash_FindLabel(ptr noundef %33, ptr noundef null, ptr noundef nonnull %16, ptr noundef nonnull %15) #5, !dbg !988
  call void @Flash_ClipGotoLabel(ptr noundef %33, ptr noundef nonnull %15, ptr noundef nonnull @.str.17) #5, !dbg !989
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #4, !dbg !990
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #4, !dbg !990
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 172, !dbg !991
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !991
  %36 = icmp eq i32 %35, 7, !dbg !993
  br i1 %36, label %37, label %41, !dbg !994

37:                                               ; preds = %26
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 168, !dbg !995
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !995
  %40 = add nsw i32 %39, -1, !dbg !997
  br label %45, !dbg !998

41:                                               ; preds = %26
  %42 = add nsw i32 %35, -1, !dbg !999
  %43 = icmp slt i32 %35, 1, !dbg !1001
  %44 = select i1 %43, i32 7, i32 %42, !dbg !1003
  br label %45, !dbg !1003

45:                                               ; preds = %41, %37
  %46 = phi i32 [ %44, %41 ], [ %40, %37 ], !dbg !1004
  store i32 %46, ptr addrspace(271) %34, align 4, !dbg !1004
    #dbg_assign(i1 poison, !226, !DIExpression(), !966, ptr %14, !DIExpression(), !963)
    #dbg_value(i32 %0, !217, !DIExpression(), !963)
    #dbg_value(i32 1, !218, !DIExpression(), !963)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !963)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !1005
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #4, !dbg !1006
  %47 = load ptr addrspace(271), ptr %18, align 4, !dbg !1007
    #dbg_value(ptr addrspace(271) %47, !230, !DIExpression(), !963)
    #dbg_value(ptr addrspace(271) %47, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !963)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 172, !dbg !1008
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1008
  %50 = add nsw i32 %49, 1, !dbg !1009
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %14, ptr noundef nonnull @.str.1, i32 noundef %50) #5, !dbg !1010
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !1011
    #dbg_value(ptr addrspace(271) %52, !231, !DIExpression(), !963)
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1012
  call void @Flash_FindLabel(ptr noundef %53, ptr noundef null, ptr noundef nonnull %14, ptr noundef nonnull %13) #5, !dbg !1013
  call void @Flash_ClipGotoLabel(ptr noundef %53, ptr noundef nonnull %13, ptr noundef nonnull @.str.16) #5, !dbg !1014
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #4, !dbg !1015
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !1015
  %54 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1016
  br label %131, !dbg !1017

55:                                               ; preds = %2
  %56 = and i32 %23, 4, !dbg !1018
  %57 = icmp eq i32 %56, 0, !dbg !1019
  br i1 %57, label %85, label %58, !dbg !1020

58:                                               ; preds = %55
    #dbg_assign(i1 poison, !226, !DIExpression(), !961, ptr %12, !DIExpression(), !959)
    #dbg_value(i32 %0, !217, !DIExpression(), !959)
    #dbg_value(i32 1, !218, !DIExpression(), !959)
    #dbg_value(ptr @.str.17, !219, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !1021
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !1022
  %59 = load ptr addrspace(271), ptr %18, align 4, !dbg !1023
    #dbg_value(ptr addrspace(271) %59, !230, !DIExpression(), !959)
    #dbg_value(ptr addrspace(271) %59, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !959)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 172, !dbg !1024
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1024
  %62 = add nsw i32 %61, 1, !dbg !1025
  %63 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %12, ptr noundef nonnull @.str.1, i32 noundef %62) #5, !dbg !1026
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 12, !dbg !1027
    #dbg_value(ptr addrspace(271) %64, !231, !DIExpression(), !959)
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1028
  call void @Flash_FindLabel(ptr noundef %65, ptr noundef null, ptr noundef nonnull %12, ptr noundef nonnull %11) #5, !dbg !1029
  call void @Flash_ClipGotoLabel(ptr noundef %65, ptr noundef nonnull %11, ptr noundef nonnull @.str.17) #5, !dbg !1030
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !1031
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !1031
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 172, !dbg !1032
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1032
  %68 = icmp eq i32 %67, 7, !dbg !1034
  br i1 %68, label %75, label %69, !dbg !1035

69:                                               ; preds = %58
  %70 = add nsw i32 %67, 1, !dbg !1036
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 168, !dbg !1038
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1038
  %73 = icmp slt i32 %70, %72, !dbg !1040
  %74 = select i1 %73, i32 %70, i32 7, !dbg !1041
  br label %75, !dbg !1041

75:                                               ; preds = %58, %69
  %76 = phi i32 [ %74, %69 ], [ 0, %58 ], !dbg !1042
  store i32 %76, ptr addrspace(271) %66, align 4, !dbg !1042
    #dbg_assign(i1 poison, !226, !DIExpression(), !957, ptr %10, !DIExpression(), !954)
    #dbg_value(i32 %0, !217, !DIExpression(), !954)
    #dbg_value(i32 1, !218, !DIExpression(), !954)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !954)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !1043
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !1044
  %77 = load ptr addrspace(271), ptr %18, align 4, !dbg !1045
    #dbg_value(ptr addrspace(271) %77, !230, !DIExpression(), !954)
    #dbg_value(ptr addrspace(271) %77, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !954)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 172, !dbg !1046
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1046
  %80 = add nsw i32 %79, 1, !dbg !1047
  %81 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %10, ptr noundef nonnull @.str.1, i32 noundef %80) #5, !dbg !1048
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !1049
    #dbg_value(ptr addrspace(271) %82, !231, !DIExpression(), !954)
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1050
  call void @Flash_FindLabel(ptr noundef %83, ptr noundef null, ptr noundef nonnull %10, ptr noundef nonnull %9) #5, !dbg !1051
  call void @Flash_ClipGotoLabel(ptr noundef %83, ptr noundef nonnull %9, ptr noundef nonnull @.str.16) #5, !dbg !1052
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !1053
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !1053
  %84 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1054
  br label %131, !dbg !1055

85:                                               ; preds = %55
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 396, !dbg !1056
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1056
  %88 = and i32 %87, 512, !dbg !1057
  %89 = icmp eq i32 %88, 0, !dbg !1058
  br i1 %89, label %109, label %90, !dbg !1059

90:                                               ; preds = %85
    #dbg_assign(i1 poison, !226, !DIExpression(), !952, ptr %8, !DIExpression(), !949)
    #dbg_value(i32 %0, !217, !DIExpression(), !949)
    #dbg_value(i32 1, !218, !DIExpression(), !949)
    #dbg_value(ptr @.str.18, !219, !DIExpression(), !949)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !1060
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !1061
  %91 = load ptr addrspace(271), ptr %18, align 4, !dbg !1062
    #dbg_value(ptr addrspace(271) %91, !230, !DIExpression(), !949)
    #dbg_value(ptr addrspace(271) %91, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !949)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 172, !dbg !1063
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1063
  %94 = add nsw i32 %93, 1, !dbg !1064
  %95 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %8, ptr noundef nonnull @.str.1, i32 noundef %94) #5, !dbg !1065
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 12, !dbg !1066
    #dbg_value(ptr addrspace(271) %96, !231, !DIExpression(), !949)
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !1067
  call void @Flash_FindLabel(ptr noundef %97, ptr noundef null, ptr noundef nonnull %8, ptr noundef nonnull %7) #5, !dbg !1068
  call void @Flash_ClipGotoLabel(ptr noundef %97, ptr noundef nonnull %7, ptr noundef nonnull @.str.18) #5, !dbg !1069
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !1070
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !1070
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 176, !dbg !1071
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 172, !dbg !1073
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1073
  %101 = getelementptr inbounds i16, ptr addrspace(271) %98, i32 %100, !dbg !1074
  %102 = load i16, ptr addrspace(271) %101, align 2, !dbg !1074
  %103 = icmp eq i16 %102, 0, !dbg !1075
  br i1 %103, label %107, label %104, !dbg !1076

104:                                              ; preds = %90
  %105 = zext i16 %102 to i32, !dbg !1074
    #dbg_value(i32 %105, !882, !DIExpression(), !971)
  %106 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1077
  br label %131, !dbg !1079

107:                                              ; preds = %90
  %108 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #5, !dbg !1080
  br label %131

109:                                              ; preds = %85
  %110 = icmp ne i32 %0, 0, !dbg !1082
  %111 = and i32 %87, 1025
  %112 = icmp eq i32 %111, 0
  %113 = or i1 %110, %112, !dbg !1083
  br i1 %113, label %114, label %119, !dbg !1083

114:                                              ; preds = %109
  %115 = icmp eq i32 %0, 0, !dbg !1084
  %116 = and i32 %87, 1026
  %117 = icmp eq i32 %116, 0
  %118 = or i1 %115, %117, !dbg !1085
  br i1 %118, label %131, label %119, !dbg !1085

119:                                              ; preds = %114, %109
    #dbg_assign(i1 poison, !226, !DIExpression(), !947, ptr %6, !DIExpression(), !945)
    #dbg_value(i32 %0, !217, !DIExpression(), !945)
    #dbg_value(i32 1, !218, !DIExpression(), !945)
    #dbg_value(ptr @.str.17, !219, !DIExpression(), !945)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1086
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !1087
  %120 = load ptr addrspace(271), ptr %18, align 4, !dbg !1088
    #dbg_value(ptr addrspace(271) %120, !230, !DIExpression(), !945)
    #dbg_value(ptr addrspace(271) %120, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !945)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 172, !dbg !1089
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1089
  %123 = add nsw i32 %122, 1, !dbg !1090
  %124 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.1, i32 noundef %123) #5, !dbg !1091
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 12, !dbg !1092
    #dbg_value(ptr addrspace(271) %125, !231, !DIExpression(), !945)
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !1093
  call void @Flash_FindLabel(ptr noundef %126, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %5) #5, !dbg !1094
  call void @Flash_ClipGotoLabel(ptr noundef %126, ptr noundef nonnull %5, ptr noundef nonnull @.str.17) #5, !dbg !1095
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !1096
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1096
    #dbg_assign(i1 poison, !226, !DIExpression(), !943, ptr %4, !DIExpression(), !936)
    #dbg_value(i32 %0, !217, !DIExpression(), !936)
    #dbg_value(i32 0, !218, !DIExpression(), !936)
    #dbg_value(ptr @.str.17, !219, !DIExpression(), !936)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1097
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1098
  %127 = load ptr addrspace(271), ptr %18, align 4, !dbg !1099
    #dbg_value(ptr addrspace(271) %127, !230, !DIExpression(), !936)
    #dbg_value(ptr addrspace(271) %127, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !936)
  %128 = call i32 @strcpy(ptr noundef nonnull %4, ptr noundef nonnull @.str) #5, !dbg !1100
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 12, !dbg !1101
    #dbg_value(ptr addrspace(271) %129, !231, !DIExpression(), !936)
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !1102
  call void @Flash_FindLabel(ptr noundef %130, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #5, !dbg !1103
  call void @Flash_ClipGotoLabel(ptr noundef %130, ptr noundef nonnull %3, ptr noundef nonnull @.str.17) #5, !dbg !1104
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1105
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1105
    #dbg_value(i32 -1, !882, !DIExpression(), !971)
  br label %131, !dbg !1106

131:                                              ; preds = %75, %114, %119, %104, %107, %45
  %132 = phi i32 [ 0, %45 ], [ 0, %75 ], [ %105, %104 ], [ 0, %107 ], [ -1, %119 ], [ 0, %114 ], !dbg !971
    #dbg_value(i32 %132, !882, !DIExpression(), !971)
  ret i32 %132, !dbg !1107
}

; Function Attrs: noimplicitfloat
declare !dbg !1108 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1112 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_SetChara(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1115 {
    #dbg_value(i32 %0, !1119, !DIExpression(), !1125)
    #dbg_value(i32 %1, !1120, !DIExpression(), !1125)
    #dbg_value(i32 %2, !1121, !DIExpression(), !1125)
    #dbg_value(i32 %3, !1122, !DIExpression(), !1125)
    #dbg_value(i32 %4, !1123, !DIExpression(), !1125)
  %6 = sext i32 %0 to i64, !dbg !1126
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %6, !dbg !1126
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1127
    #dbg_value(ptr addrspace(271) %8, !1124, !DIExpression(), !1125)
  %9 = icmp eq i32 %4, 0, !dbg !1128
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 176, !dbg !1130
  %11 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1130
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 6152, !dbg !1131
  %13 = getelementptr inbounds %struct.anon, ptr addrspace(271) %12, i32 %2, !dbg !1131
  %14 = getelementptr inbounds %struct.MItemSet, ptr addrspace(271) %13, i32 %3, !dbg !1131
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 11584, !dbg !1131
  %16 = getelementptr inbounds %struct.anon.0, ptr addrspace(271) %15, i32 %2, !dbg !1131
  %17 = select i1 %9, ptr addrspace(271) %14, ptr addrspace(271) %16, !dbg !1131
  %p32fix.1 = addrspacecast ptr addrspace(271) %10 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %p32fix.1, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !1130
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 152, !dbg !1132
  store i32 %1, ptr addrspace(271) %18, align 4, !dbg !1133
  %19 = add nsw i32 %3, 1, !dbg !1134
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 156, !dbg !1135
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !1136
  %21 = tail call i32 @ChrTbl_GetLevel(i32 noundef %1, i32 noundef %2, i32 noundef %4) #5, !dbg !1137
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !1138
  store i32 %21, ptr addrspace(271) %22, align 4, !dbg !1139
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 176, !dbg !1140
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1141
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1732, !dbg !1142
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1142
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1143
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 168, !dbg !1144
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1145
  %30 = tail call i32 @ItemSet_Fit(ptr noundef %24, ptr noundef %27, i32 noundef %21, ptr noundef %29) #5, !dbg !1146
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 164, !dbg !1147
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !1148
  br i1 %9, label %33, label %32, !dbg !1149

32:                                               ; preds = %5
  store i32 10, ptr addrspace(271) %31, align 4, !dbg !1151
  store i32 10, ptr addrspace(271) %22, align 4, !dbg !1153
  br label %33, !dbg !1154

33:                                               ; preds = %32, %5
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 172, !dbg !1155
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !1156
  ret void, !dbg !1157
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1158 dso_local i32 @ChrTbl_GetLevel(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1161 dso_local i32 @ItemSet_Fit(ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Show(i32 noundef %0) local_unnamed_addr #0 !dbg !1166 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1170
    #dbg_assign(i1 poison, !220, !DIExpression(), !1170, ptr %2, !DIExpression(), !1171)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1175
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1176
    #dbg_assign(i1 poison, !220, !DIExpression(), !1176, ptr %4, !DIExpression(), !1177)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1179
    #dbg_value(i32 %0, !1168, !DIExpression(), !1180)
  %6 = sext i32 %0 to i64, !dbg !1181
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %6, !dbg !1181
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1182
    #dbg_value(ptr addrspace(271) %8, !1169, !DIExpression(), !1180)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1183
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1184
  tail call void @Flash_GotoLabel(ptr noundef %10, ptr noundef nonnull @.str.19, i32 noundef 1) #5, !dbg !1185
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 148, !dbg !1186
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1187
  %13 = and i32 %12, -25, !dbg !1188
  %14 = or disjoint i32 %13, 8, !dbg !1188
  store i32 %14, ptr addrspace(271) %11, align 4, !dbg !1189
  %15 = and i32 %12, 4, !dbg !1190
  %16 = icmp eq i32 %15, 0, !dbg !1191
  br i1 %16, label %29, label %17, !dbg !1192

17:                                               ; preds = %1
    #dbg_assign(i1 poison, !226, !DIExpression(), !1179, ptr %5, !DIExpression(), !1177)
    #dbg_value(i32 %0, !217, !DIExpression(), !1177)
    #dbg_value(i32 0, !218, !DIExpression(), !1177)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !1177)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1193
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1194
  %18 = load ptr addrspace(271), ptr %7, align 4, !dbg !1195
    #dbg_value(ptr addrspace(271) %18, !230, !DIExpression(), !1177)
    #dbg_value(ptr addrspace(271) %18, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1177)
  %19 = call i32 @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str) #5, !dbg !1196
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1197
    #dbg_value(ptr addrspace(271) %20, !231, !DIExpression(), !1177)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1198
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1199
  call void @Flash_ClipGotoLabel(ptr noundef %21, ptr noundef nonnull %4, ptr noundef nonnull @.str.16) #5, !dbg !1200
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1201
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1201
    #dbg_assign(i1 poison, !226, !DIExpression(), !1175, ptr %3, !DIExpression(), !1171)
    #dbg_value(i32 %0, !217, !DIExpression(), !1171)
    #dbg_value(i32 1, !218, !DIExpression(), !1171)
    #dbg_value(ptr @.str.16, !219, !DIExpression(), !1171)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1202
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1203
  %22 = load ptr addrspace(271), ptr %7, align 4, !dbg !1204
    #dbg_value(ptr addrspace(271) %22, !230, !DIExpression(), !1171)
    #dbg_value(ptr addrspace(271) %22, !231, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1171)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 172, !dbg !1205
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1205
  %25 = add nsw i32 %24, 1, !dbg !1206
  %26 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %25) #5, !dbg !1207
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1208
    #dbg_value(ptr addrspace(271) %27, !231, !DIExpression(), !1171)
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1209
  call void @Flash_FindLabel(ptr noundef %28, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !1210
  call void @Flash_ClipGotoLabel(ptr noundef %28, ptr noundef nonnull %2, ptr noundef nonnull @.str.16) #5, !dbg !1211
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1212
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1212
  br label %29, !dbg !1213

29:                                               ; preds = %17, %1
  %30 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 4) #5, !dbg !1214
  ret void, !dbg !1215
}

; Function Attrs: noimplicitfloat
declare !dbg !1216 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemPanel_Hide(i32 noundef %0) local_unnamed_addr #0 !dbg !1219 {
    #dbg_value(i32 %0, !1221, !DIExpression(), !1223)
  %2 = sext i32 %0 to i64, !dbg !1224
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gItemPanel, i64 %2, !dbg !1224
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1225
    #dbg_value(ptr addrspace(271) %4, !1222, !DIExpression(), !1223)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1226
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1227
  tail call void @Flash_GotoLabel(ptr noundef %6, ptr noundef nonnull @.str.20, i32 noundef 1) #5, !dbg !1228
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !1229
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1230
  %9 = or i32 %8, 16, !dbg !1231
  store i32 %9, ptr addrspace(271) %7, align 4, !dbg !1232
  %10 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 4) #5, !dbg !1233
  ret void, !dbg !1234
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!204, !205, !206, !207, !208, !209, !210}
!llvm.ident = !{!211}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gItemPanel", scope: !2, file: !41, line: 7, type: !160, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !81, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_g.c", directory: "/src")
!4 = !{!5, !18, !21, !24, !39}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !7, line: 50, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !7, line: 47, size: 160, elements: !9)
!9 = !{!10, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 48, baseType: !11, size: 128)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !15)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !8, file: !7, line: 49, baseType: !18, size: 32, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !20)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !23)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "MItemEntry", file: !26, line: 38, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_g.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MItemEntry", file: !26, line: 33, size: 320, elements: !28)
!28 = !{!29, !30, !34, !35}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !27, file: !26, line: 34, baseType: !19, size: 8)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !27, file: !26, line: 35, baseType: !31, size: 16, offset: 8)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 16, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 2)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !27, file: !26, line: 36, baseType: !19, size: 8, offset: 24)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !27, file: !26, line: 37, baseType: !36, size: 288, offset: 32)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 288, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 36)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemPanelSave", file: !41, line: 299, baseType: !42)
!41 = !DIFile(filename: "src/menu/menu_g.c", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemPanelSave", file: !41, line: 287, size: 95808, elements: !43)
!43 = !{!44, !48, !70}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !42, file: !41, line: 288, baseType: !45, size: 49216)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 49216, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 6152)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "custom", scope: !42, file: !41, line: 294, baseType: !49, size: 43456, offset: 49216)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 43456, elements: !68)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !42, file: !41, line: 289, size: 448, elements: !51)
!51 = !{!52, !65, !66, !67}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !50, file: !41, line: 290, baseType: !53, size: 384)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 384, elements: !63)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "MItemSet", file: !26, line: 47, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MItemSet", file: !26, line: 45, size: 128, elements: !56)
!56 = !{!57}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !55, file: !26, line: 46, baseType: !58, size: 128)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 128, elements: !61)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !13, line: 16, baseType: !60)
!60 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!61 = !{!62}
!62 = !DISubrange(count: 8)
!63 = !{!64}
!64 = !DISubrange(count: 3)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !50, file: !41, line: 291, baseType: !12, size: 32, offset: 384)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !50, file: !41, line: 292, baseType: !59, size: 16, offset: 416)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk36", scope: !50, file: !41, line: 293, baseType: !59, size: 16, offset: 432)
!68 = !{!69}
!69 = !DISubrange(count: 97)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !42, file: !41, line: 298, baseType: !71, size: 3136, offset: 92672)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 3136, elements: !79)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !42, file: !41, line: 295, size: 224, elements: !73)
!73 = !{!74, !75}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !72, file: !41, line: 296, baseType: !54, size: 128)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !72, file: !41, line: 297, baseType: !76, size: 96, offset: 128)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 12)
!79 = !{!80}
!80 = !DISubrange(count: 14)
!81 = !{!0, !82, !88, !93, !98, !100, !105, !107, !112, !114, !119, !124, !126, !128, !133, !135, !140, !143, !146, !148, !153, !158}
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !41, line: 24, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 128, elements: !86)
!85 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!86 = !{!87}
!87 = !DISubrange(count: 16)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !41, line: 27, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 136, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 17)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !41, line: 119, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 144, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 18)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !41, line: 119, type: !90, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !41, line: 125, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 152, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 19)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !41, line: 131, type: !95, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !41, line: 133, type: !109, isLocal: true, isDefinition: true)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 104, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 13)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !41, line: 135, type: !109, isLocal: true, isDefinition: true)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !41, line: 141, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 200, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 25)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !41, line: 147, type: !121, isLocal: true, isDefinition: true)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 184, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 23)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !41, line: 151, type: !95, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !41, line: 161, type: !90, isLocal: true, isDefinition: true)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !41, line: 167, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 120, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 15)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !41, line: 178, type: !95, isLocal: true, isDefinition: true)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(scope: null, file: !41, line: 193, type: !137, isLocal: true, isDefinition: true)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 160, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 20)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !41, line: 205, type: !142, isLocal: true, isDefinition: true)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 112, elements: !79)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !41, line: 220, type: !145, isLocal: true, isDefinition: true)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 96, elements: !77)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(scope: null, file: !41, line: 246, type: !109, isLocal: true, isDefinition: true)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !41, line: 270, type: !150, isLocal: true, isDefinition: true)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 48, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 6)
!153 = !DIGlobalVariableExpression(var: !154, expr: !DIExpression())
!154 = distinct !DIGlobalVariable(scope: null, file: !41, line: 327, type: !155, isLocal: true, isDefinition: true)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 80, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 10)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(scope: null, file: !41, line: 341, type: !142, isLocal: true, isDefinition: true)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !161, size: 64, elements: !32)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemPanel", file: !26, line: 70, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemPanel", file: !26, line: 54, size: 13888, elements: !164)
!164 = !{!165, !168, !180, !182, !183, !184, !185, !186, !187, !188, !189, !190, !198, !199, !203}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !163, file: !26, line: 55, baseType: !166, size: 96)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !167, size: 96, elements: !63)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !163, file: !26, line: 56, baseType: !169, size: 352, offset: 96)
!169 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !7, line: 27, baseType: !170)
!170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !7, line: 20, size: 352, elements: !171)
!171 = !{!172, !173, !175, !176, !177, !178}
!172 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !170, file: !7, line: 21, baseType: !18, size: 32)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !170, file: !7, line: 22, baseType: !174, size: 32, offset: 32)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !170, file: !7, line: 23, baseType: !22, size: 32, offset: 64)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !170, file: !7, line: 24, baseType: !22, size: 32, offset: 96)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !170, file: !7, line: 25, baseType: !22, size: 32, offset: 128)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !170, file: !7, line: 26, baseType: !179, size: 192, offset: 160)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 192, elements: !151)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !163, file: !26, line: 57, baseType: !181, size: 736, offset: 448)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 736, elements: !122)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !163, file: !26, line: 58, baseType: !12, size: 32, offset: 1184)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !163, file: !26, line: 59, baseType: !12, size: 32, offset: 1216)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !163, file: !26, line: 60, baseType: !12, size: 32, offset: 1248)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "limit", scope: !163, file: !26, line: 61, baseType: !12, size: 32, offset: 1280)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !163, file: !26, line: 62, baseType: !12, size: 32, offset: 1312)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !163, file: !26, line: 63, baseType: !12, size: 32, offset: 1344)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !163, file: !26, line: 64, baseType: !12, size: 32, offset: 1376)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !163, file: !26, line: 65, baseType: !54, size: 128, offset: 1408)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !163, file: !26, line: 66, baseType: !191, size: 1120, offset: 1536)
!191 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !7, line: 270, baseType: !192)
!192 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !7, line: 268, size: 1120, elements: !193)
!193 = !{!194}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !192, file: !7, line: 269, baseType: !195, size: 1120)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1120, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 140)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !163, file: !26, line: 67, baseType: !191, size: 1120, offset: 2656)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !163, file: !26, line: 68, baseType: !200, size: 10080, offset: 3776)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !191, size: 10080, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 9)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !163, file: !26, line: 69, baseType: !24, size: 32, offset: 13856)
!204 = !{i32 7, !"Dwarf Version", i32 4}
!205 = !{i32 2, !"Debug Info Version", i32 3}
!206 = !{i32 1, !"wchar_size", i32 2}
!207 = !{i32 8, !"PIC Level", i32 2}
!208 = !{i32 7, !"uwtable", i32 2}
!209 = !{i32 1, !"MaxTLSAlign", i32 65536}
!210 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!211 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!212 = distinct !DISubprogram(name: "ItemPanel_ClipGoto", scope: !41, file: !41, line: 16, type: !213, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !216, keyInstructions: true)
!213 = !DISubroutineType(types: !214)
!214 = !{null, !12, !12, !215}
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!216 = !{!217, !218, !219, !220, !226, !230, !231}
!217 = !DILocalVariable(name: "side", arg: 1, scope: !212, file: !41, line: 16, type: !12)
!218 = !DILocalVariable(name: "kind", arg: 2, scope: !212, file: !41, line: 16, type: !12)
!219 = !DILocalVariable(name: "label", arg: 3, scope: !212, file: !41, line: 16, type: !215)
!220 = !DILocalVariable(name: "ref", scope: !212, file: !41, line: 17, type: !221)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !7, line: 35, baseType: !222)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !7, line: 32, size: 64, elements: !223)
!223 = !{!224, !225}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !222, file: !7, line: 33, baseType: !12, size: 32)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !222, file: !7, line: 34, baseType: !12, size: 32, offset: 32)
!226 = !DILocalVariable(name: "name", scope: !212, file: !41, line: 18, type: !227)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 512, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 64)
!230 = !DILocalVariable(name: "p", scope: !212, file: !41, line: 19, type: !161)
!231 = !DILocalVariable(name: "flash", scope: !212, file: !41, line: 20, type: !232)
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 32)
!233 = distinct !DIAssignID()
!234 = !DILocation(line: 0, scope: !212)
!235 = distinct !DIAssignID()
!236 = !DILocation(line: 17, column: 5, scope: !212)
!237 = !DILocation(line: 18, column: 5, scope: !212)
!238 = !DILocation(line: 19, column: 36, scope: !212)
!239 = !DILocation(line: 19, column: 36, scope: !212, atomGroup: 1, atomRank: 2)
!240 = !DILocation(line: 22, column: 5, scope: !212, atomGroup: 3, atomRank: 1)
!241 = !DILocation(line: 24, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !212, file: !41, line: 22, column: 19)
!243 = !DILocation(line: 25, column: 9, scope: !242, atomGroup: 4, atomRank: 1)
!244 = !DILocation(line: 27, column: 46, scope: !242)
!245 = !DILocation(line: 27, column: 53, scope: !242)
!246 = !DILocation(line: 27, column: 9, scope: !242)
!247 = !DILocation(line: 28, column: 9, scope: !242, atomGroup: 5, atomRank: 1)
!248 = !DILocation(line: 20, column: 41, scope: !212, atomGroup: 2, atomRank: 2)
!249 = !DILocation(line: 30, column: 21, scope: !212)
!250 = !DILocation(line: 30, column: 5, scope: !212)
!251 = !DILocation(line: 31, column: 5, scope: !212)
!252 = !DILocation(line: 32, column: 1, scope: !212)
!253 = !DILocation(line: 32, column: 1, scope: !212, atomGroup: 6, atomRank: 1)
!254 = !DISubprogram(name: "strcpy", scope: !41, file: !41, line: 24, type: !255, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!255 = !DISubroutineType(types: !256)
!256 = !{!14}
!257 = !DISubprogram(name: "sprintf", scope: !7, file: !7, line: 87, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{!12, !215, !260, null}
!260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !261, size: 64)
!261 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !85)
!262 = !DISubprogram(name: "Flash_FindLabel", scope: !7, file: !7, line: 105, type: !263, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!263 = !DISubroutineType(types: !264)
!264 = !{null, !265, !215, !215, !266}
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 64)
!267 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !7, file: !7, line: 106, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!268 = !DISubroutineType(types: !269)
!269 = !{null, !265, !266, !215}
!270 = distinct !DISubprogram(name: "ItemPanel_Init", scope: !41, file: !41, line: 39, type: !271, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !274, keyInstructions: true)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !273, !12}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!274 = !{!275, !276, !277, !278, !279}
!275 = !DILocalVariable(name: "pack", arg: 1, scope: !270, file: !41, line: 39, type: !273)
!276 = !DILocalVariable(name: "side", arg: 2, scope: !270, file: !41, line: 39, type: !12)
!277 = !DILocalVariable(name: "res", scope: !270, file: !41, line: 40, type: !5)
!278 = !DILocalVariable(name: "p", scope: !270, file: !41, line: 41, type: !161)
!279 = !DILocalVariable(name: "i", scope: !270, file: !41, line: 42, type: !12)
!280 = distinct !DIAssignID()
!281 = !DILocation(line: 0, scope: !270)
!282 = !DILocation(line: 40, column: 5, scope: !270)
!283 = distinct !DIAssignID()
!284 = !DILocation(line: 44, column: 24, scope: !270, atomGroup: 2, atomRank: 3)
!285 = !DILocation(line: 44, column: 24, scope: !270, atomGroup: 2, atomRank: 2)
!286 = !DILocation(line: 44, column: 5, scope: !270)
!287 = !DILocation(line: 44, column: 22, scope: !270, atomGroup: 2, atomRank: 1)
!288 = !DILocation(line: 45, column: 5, scope: !270)
!289 = !DILocation(line: 46, column: 9, scope: !270, atomGroup: 3, atomRank: 2)
!290 = !DILocation(line: 47, column: 39, scope: !270)
!291 = !DILocation(line: 47, column: 72, scope: !270)
!292 = !DILocation(line: 47, column: 114, scope: !270)
!293 = !DILocation(line: 47, column: 68, scope: !270, atomGroup: 4, atomRank: 2)
!294 = !DILocation(line: 47, column: 9, scope: !270, atomGroup: 4, atomRank: 1)
!295 = distinct !DIAssignID()
!296 = !DILocation(line: 47, column: 148, scope: !270)
!297 = !DILocation(line: 47, column: 122, scope: !270)
!298 = !DILocation(line: 48, column: 20, scope: !270)
!299 = !DILocation(line: 48, column: 26, scope: !270)
!300 = !DILocation(line: 48, column: 5, scope: !270)
!301 = !DILocation(line: 48, column: 16, scope: !270, atomGroup: 5, atomRank: 1)
!302 = !DILocation(line: 49, column: 72, scope: !270)
!303 = !DILocation(line: 49, column: 113, scope: !270)
!304 = !DILocation(line: 49, column: 68, scope: !270, atomGroup: 6, atomRank: 2)
!305 = !DILocation(line: 49, column: 9, scope: !270, atomGroup: 6, atomRank: 1)
!306 = distinct !DIAssignID()
!307 = !DILocation(line: 49, column: 147, scope: !270)
!308 = !DILocation(line: 49, column: 121, scope: !270)
!309 = !DILocation(line: 50, column: 20, scope: !270)
!310 = !DILocation(line: 50, column: 26, scope: !270)
!311 = !DILocation(line: 50, column: 33, scope: !270)
!312 = !DILocation(line: 50, column: 47, scope: !270)
!313 = !DILocation(line: 50, column: 30, scope: !270, atomGroup: 7, atomRank: 2)
!314 = !DILocation(line: 50, column: 5, scope: !270)
!315 = !DILocation(line: 50, column: 16, scope: !270, atomGroup: 7, atomRank: 1)
!316 = !DILocation(line: 51, column: 26, scope: !270)
!317 = !DILocation(line: 51, column: 47, scope: !270)
!318 = !DILocation(line: 51, column: 30, scope: !270, atomGroup: 8, atomRank: 2)
!319 = !DILocation(line: 51, column: 5, scope: !270)
!320 = !DILocation(line: 51, column: 16, scope: !270, atomGroup: 8, atomRank: 1)
!321 = !DILocation(line: 52, column: 72, scope: !270)
!322 = !DILocation(line: 52, column: 113, scope: !270)
!323 = !DILocation(line: 52, column: 68, scope: !270, atomGroup: 9, atomRank: 2)
!324 = !DILocation(line: 52, column: 9, scope: !270, atomGroup: 9, atomRank: 1)
!325 = distinct !DIAssignID()
!326 = !DILocation(line: 52, column: 147, scope: !270)
!327 = !DILocation(line: 52, column: 121, scope: !270)
!328 = !DILocation(line: 53, column: 19, scope: !270)
!329 = !DILocation(line: 53, column: 25, scope: !270)
!330 = !DILocation(line: 53, column: 29, scope: !270, atomGroup: 10, atomRank: 2)
!331 = !DILocation(line: 53, column: 5, scope: !270)
!332 = !DILocation(line: 53, column: 15, scope: !270, atomGroup: 10, atomRank: 1)
!333 = !DILocation(line: 54, column: 72, scope: !270)
!334 = !DILocation(line: 54, column: 113, scope: !270)
!335 = !DILocation(line: 54, column: 68, scope: !270, atomGroup: 11, atomRank: 2)
!336 = !DILocation(line: 54, column: 9, scope: !270, atomGroup: 11, atomRank: 1)
!337 = distinct !DIAssignID()
!338 = !DILocation(line: 54, column: 147, scope: !270)
!339 = !DILocation(line: 54, column: 121, scope: !270)
!340 = !DILocation(line: 55, column: 19, scope: !270)
!341 = !DILocation(line: 55, column: 25, scope: !270)
!342 = !DILocation(line: 55, column: 5, scope: !270)
!343 = !DILocation(line: 55, column: 15, scope: !270, atomGroup: 12, atomRank: 1)
!344 = !DILocation(line: 56, column: 30, scope: !270, atomGroup: 13, atomRank: 2)
!345 = !DILocation(line: 56, column: 5, scope: !270)
!346 = !DILocation(line: 56, column: 16, scope: !270, atomGroup: 13, atomRank: 1)
!347 = !DILocation(line: 57, column: 72, scope: !270)
!348 = !DILocation(line: 57, column: 113, scope: !270)
!349 = !DILocation(line: 57, column: 68, scope: !270, atomGroup: 14, atomRank: 2)
!350 = !DILocation(line: 57, column: 9, scope: !270, atomGroup: 14, atomRank: 1)
!351 = distinct !DIAssignID()
!352 = !DILocation(line: 57, column: 147, scope: !270)
!353 = !DILocation(line: 57, column: 121, scope: !270)
!354 = !DILocation(line: 58, column: 20, scope: !270)
!355 = !DILocation(line: 58, column: 26, scope: !270)
!356 = !DILocation(line: 58, column: 30, scope: !270, atomGroup: 15, atomRank: 2)
!357 = !DILocation(line: 58, column: 5, scope: !270)
!358 = !DILocation(line: 58, column: 16, scope: !270, atomGroup: 15, atomRank: 1)
!359 = !DILocation(line: 59, scope: !270)
!360 = !DILocation(line: 59, column: 18, scope: !270, atomGroup: 17, atomRank: 1)
!361 = !DILocation(line: 48, column: 8, scope: !270)
!362 = !DILocation(line: 59, column: 5, scope: !270)
!363 = !DILocation(line: 59, column: 16, scope: !270, atomGroup: 16, atomRank: 1)
!364 = !DILocation(line: 60, column: 72, scope: !270)
!365 = !DILocation(line: 60, column: 113, scope: !270)
!366 = !DILocation(line: 60, column: 68, scope: !270, atomGroup: 18, atomRank: 2)
!367 = !DILocation(line: 60, column: 9, scope: !270, atomGroup: 18, atomRank: 1)
!368 = distinct !DIAssignID()
!369 = !DILocation(line: 60, column: 147, scope: !270)
!370 = !DILocation(line: 60, column: 121, scope: !270)
!371 = !DILocation(line: 61, column: 20, scope: !270)
!372 = !DILocation(line: 61, column: 26, scope: !270)
!373 = !DILocation(line: 61, column: 5, scope: !270)
!374 = !DILocation(line: 61, column: 16, scope: !270, atomGroup: 19, atomRank: 1)
!375 = !DILocation(line: 62, column: 72, scope: !270)
!376 = !DILocation(line: 62, column: 113, scope: !270)
!377 = !DILocation(line: 62, column: 68, scope: !270, atomGroup: 20, atomRank: 2)
!378 = !DILocation(line: 62, column: 9, scope: !270, atomGroup: 20, atomRank: 1)
!379 = distinct !DIAssignID()
!380 = !DILocation(line: 62, column: 147, scope: !270)
!381 = !DILocation(line: 62, column: 121, scope: !270)
!382 = !DILocation(line: 63, column: 20, scope: !270)
!383 = !DILocation(line: 63, column: 26, scope: !270)
!384 = !DILocation(line: 63, column: 30, scope: !270, atomGroup: 21, atomRank: 2)
!385 = !DILocation(line: 63, column: 5, scope: !270)
!386 = !DILocation(line: 63, column: 16, scope: !270, atomGroup: 21, atomRank: 1)
!387 = !DILocation(line: 64, column: 26, scope: !270)
!388 = !DILocation(line: 64, column: 30, scope: !270, atomGroup: 22, atomRank: 2)
!389 = !DILocation(line: 64, column: 5, scope: !270)
!390 = !DILocation(line: 64, column: 16, scope: !270, atomGroup: 22, atomRank: 1)
!391 = !DILocation(line: 65, column: 26, scope: !270)
!392 = !DILocation(line: 65, column: 30, scope: !270, atomGroup: 23, atomRank: 2)
!393 = !DILocation(line: 65, column: 5, scope: !270)
!394 = !DILocation(line: 65, column: 16, scope: !270, atomGroup: 23, atomRank: 1)
!395 = !DILocation(line: 66, column: 72, scope: !270)
!396 = !DILocation(line: 66, column: 114, scope: !270)
!397 = !DILocation(line: 66, column: 68, scope: !270, atomGroup: 24, atomRank: 2)
!398 = !DILocation(line: 66, column: 9, scope: !270, atomGroup: 24, atomRank: 1)
!399 = distinct !DIAssignID()
!400 = !DILocation(line: 66, column: 148, scope: !270)
!401 = !DILocation(line: 66, column: 122, scope: !270)
!402 = !DILocation(line: 67, column: 19, scope: !270)
!403 = !DILocation(line: 67, column: 25, scope: !270)
!404 = !DILocation(line: 67, column: 15, scope: !270, atomGroup: 25, atomRank: 1)
!405 = !DILocation(line: 68, column: 5, scope: !270)
!406 = !DILocation(line: 68, column: 15, scope: !270, atomGroup: 26, atomRank: 1)
!407 = !DILocation(line: 69, column: 72, scope: !270)
!408 = !DILocation(line: 69, column: 113, scope: !270)
!409 = !DILocation(line: 69, column: 68, scope: !270, atomGroup: 27, atomRank: 2)
!410 = !DILocation(line: 69, column: 9, scope: !270, atomGroup: 27, atomRank: 1)
!411 = distinct !DIAssignID()
!412 = !DILocation(line: 69, column: 147, scope: !270)
!413 = !DILocation(line: 69, column: 121, scope: !270)
!414 = !DILocation(line: 70, column: 19, scope: !270)
!415 = !DILocation(line: 70, column: 25, scope: !270)
!416 = !DILocation(line: 70, column: 5, scope: !270)
!417 = !DILocation(line: 70, column: 15, scope: !270, atomGroup: 28, atomRank: 1)
!418 = !DILocation(line: 71, column: 72, scope: !270)
!419 = !DILocation(line: 71, column: 114, scope: !270)
!420 = !DILocation(line: 71, column: 68, scope: !270, atomGroup: 29, atomRank: 2)
!421 = !DILocation(line: 71, column: 9, scope: !270, atomGroup: 29, atomRank: 1)
!422 = distinct !DIAssignID()
!423 = !DILocation(line: 71, column: 148, scope: !270)
!424 = !DILocation(line: 71, column: 122, scope: !270)
!425 = !DILocation(line: 72, column: 19, scope: !270)
!426 = !DILocation(line: 72, column: 25, scope: !270)
!427 = !DILocation(line: 72, column: 5, scope: !270)
!428 = !DILocation(line: 72, column: 15, scope: !270, atomGroup: 30, atomRank: 1)
!429 = !DILocation(line: 73, column: 29, scope: !270, atomGroup: 31, atomRank: 2)
!430 = !DILocation(line: 73, column: 5, scope: !270)
!431 = !DILocation(line: 73, column: 15, scope: !270, atomGroup: 31, atomRank: 1)
!432 = !DILocation(line: 74, column: 72, scope: !270)
!433 = !DILocation(line: 74, column: 114, scope: !270)
!434 = !DILocation(line: 74, column: 68, scope: !270, atomGroup: 32, atomRank: 2)
!435 = !DILocation(line: 74, column: 9, scope: !270, atomGroup: 32, atomRank: 1)
!436 = distinct !DIAssignID()
!437 = !DILocation(line: 74, column: 148, scope: !270)
!438 = !DILocation(line: 74, column: 122, scope: !270)
!439 = !DILocation(line: 75, column: 19, scope: !270)
!440 = !DILocation(line: 75, column: 25, scope: !270)
!441 = !DILocation(line: 75, column: 29, scope: !270, atomGroup: 33, atomRank: 2)
!442 = !DILocation(line: 75, column: 5, scope: !270)
!443 = !DILocation(line: 75, column: 15, scope: !270, atomGroup: 33, atomRank: 1)
!444 = !DILocation(line: 76, column: 26, scope: !270)
!445 = !DILocation(line: 76, column: 30, scope: !270, atomGroup: 34, atomRank: 2)
!446 = !DILocation(line: 76, column: 5, scope: !270)
!447 = !DILocation(line: 76, column: 16, scope: !270, atomGroup: 34, atomRank: 1)
!448 = !DILocation(line: 77, column: 22, scope: !270)
!449 = !DILocation(line: 77, column: 18, scope: !270)
!450 = !DILocation(line: 77, column: 63, scope: !270)
!451 = !DILocation(line: 77, column: 111, scope: !270)
!452 = !DILocation(line: 77, column: 59, scope: !270)
!453 = !DILocation(line: 77, column: 29, scope: !270)
!454 = !DILocation(line: 77, column: 119, scope: !270)
!455 = !DILocation(line: 77, column: 5, scope: !270)
!456 = !DILocation(line: 78, column: 5, scope: !270)
!457 = !DILocation(line: 79, column: 52, scope: !270)
!458 = !DILocation(line: 79, column: 94, scope: !270)
!459 = !DILocation(line: 79, column: 48, scope: !270, atomGroup: 35, atomRank: 2)
!460 = !DILocation(line: 79, column: 16, scope: !270, atomGroup: 35, atomRank: 1)
!461 = !DILocation(line: 80, column: 52, scope: !270)
!462 = !DILocation(line: 80, column: 94, scope: !270)
!463 = !DILocation(line: 80, column: 48, scope: !270, atomGroup: 36, atomRank: 2)
!464 = !DILocation(line: 80, column: 5, scope: !270)
!465 = !DILocation(line: 80, column: 16, scope: !270, atomGroup: 36, atomRank: 1)
!466 = !DILocation(line: 81, column: 52, scope: !270)
!467 = !DILocation(line: 81, column: 94, scope: !270)
!468 = !DILocation(line: 81, column: 48, scope: !270, atomGroup: 37, atomRank: 2)
!469 = !DILocation(line: 81, column: 5, scope: !270)
!470 = !DILocation(line: 81, column: 16, scope: !270, atomGroup: 37, atomRank: 1)
!471 = !DILocation(line: 82, column: 70, scope: !270)
!472 = !DILocation(line: 82, column: 95, scope: !270)
!473 = !DILocation(line: 82, column: 151, scope: !270)
!474 = !DILocation(line: 82, column: 91, scope: !270, atomGroup: 38, atomRank: 2)
!475 = !DILocation(line: 82, column: 8, scope: !270)
!476 = !DILocation(line: 82, column: 14, scope: !270, atomGroup: 38, atomRank: 1)
!477 = !DILocation(line: 83, column: 22, scope: !270)
!478 = !DILocation(line: 83, column: 18, scope: !270)
!479 = !DILocation(line: 83, column: 28, scope: !270)
!480 = !DILocation(line: 83, column: 5, scope: !270)
!481 = !DILocation(line: 84, column: 5, scope: !270)
!482 = !DILocation(line: 85, column: 22, scope: !270)
!483 = !DILocation(line: 85, column: 18, scope: !270)
!484 = !DILocation(line: 85, column: 28, scope: !270)
!485 = !DILocation(line: 85, column: 5, scope: !270)
!486 = !DILocation(line: 86, column: 5, scope: !270)
!487 = !DILocation(line: 88, column: 22, scope: !488)
!488 = distinct !DILexicalBlock(scope: !489, file: !41, line: 87, column: 29)
!489 = distinct !DILexicalBlock(scope: !270, file: !41, line: 87, column: 5)
!490 = !DILocation(line: 88, column: 35, scope: !488)
!491 = !DILocation(line: 88, column: 9, scope: !488)
!492 = !DILocation(line: 89, column: 9, scope: !488)
!493 = !DILocation(line: 88, column: 23, scope: !488)
!494 = !DILocation(line: 91, column: 1, scope: !270)
!495 = !DILocation(line: 91, column: 1, scope: !270, atomGroup: 44, atomRank: 1)
!496 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!497 = !DISubroutineType(types: !498)
!498 = !{!499, !12, !22, !12, !12}
!499 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!500 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!501 = !DISubroutineType(types: !502)
!502 = !{!499, !499, !12, !22}
!503 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubroutineType(types: !505)
!505 = !{null, !499, !499, !499}
!506 = !DISubprogram(name: "Flash_Create", scope: !7, file: !7, line: 99, type: !507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!507 = !DISubroutineType(types: !508)
!508 = !{null, !265, !499, !499}
!509 = !DISubprogram(name: "Flash_Play", scope: !7, file: !7, line: 103, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{null, !265, !12}
!512 = !DISubprogram(name: "TextBox_Init", scope: !26, file: !26, line: 17, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !515, !499, !22}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !191, size: 64)
!516 = !DISubprogram(name: "TextBox_SetUnk80", scope: !26, file: !26, line: 18, type: !517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!517 = !DISubroutineType(types: !518)
!518 = !{null, !515, !12}
!519 = distinct !DISubprogram(name: "ItemPanel_Term", scope: !41, file: !41, line: 94, type: !520, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !522, keyInstructions: true)
!520 = !DISubroutineType(types: !521)
!521 = !{null, !12}
!522 = !{!523}
!523 = !DILocalVariable(name: "side", arg: 1, scope: !519, file: !41, line: 94, type: !12)
!524 = !DILocation(line: 0, scope: !519)
!525 = !DILocation(line: 95, column: 20, scope: !519)
!526 = !DILocation(line: 95, column: 38, scope: !519)
!527 = !DILocation(line: 95, column: 19, scope: !519)
!528 = !DILocation(line: 95, column: 5, scope: !519)
!529 = !DILocation(line: 96, column: 9, scope: !530)
!530 = distinct !DILexicalBlock(scope: !519, file: !41, line: 96, column: 9)
!531 = !DILocation(line: 96, column: 26, scope: !530, atomGroup: 1, atomRank: 2)
!532 = !DILocation(line: 96, column: 26, scope: !530, atomGroup: 1, atomRank: 1)
!533 = !DILocation(line: 97, column: 19, scope: !534)
!534 = distinct !DILexicalBlock(scope: !530, file: !41, line: 96, column: 32)
!535 = !DILocation(line: 97, column: 9, scope: !534)
!536 = !DILocation(line: 98, column: 26, scope: !534, atomGroup: 2, atomRank: 1)
!537 = !DILocation(line: 99, column: 5, scope: !534)
!538 = !DILocation(line: 100, column: 1, scope: !519, atomGroup: 3, atomRank: 1)
!539 = !DISubprogram(name: "Flash_Destroy", scope: !7, file: !7, line: 100, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!540 = !DISubroutineType(types: !541)
!541 = !{null, !265}
!542 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = !DISubroutineType(types: !544)
!544 = !{null, !499}
!545 = distinct !DISubprogram(name: "ItemPanel_Draw", scope: !41, file: !41, line: 103, type: !520, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !546, keyInstructions: true)
!546 = !{!547, !548, !549, !558, !559, !560, !561}
!547 = !DILocalVariable(name: "side", arg: 1, scope: !545, file: !41, line: 103, type: !12)
!548 = !DILocalVariable(name: "ref", scope: !545, file: !41, line: 104, type: !221)
!549 = !DILocalVariable(name: "uv", scope: !545, file: !41, line: 105, type: !550)
!550 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !7, line: 44, baseType: !551)
!551 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !7, line: 38, size: 160, elements: !552)
!552 = !{!553, !554, !555, !556, !557}
!553 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !551, file: !7, line: 39, baseType: !12, size: 32)
!554 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !551, file: !7, line: 40, baseType: !12, size: 32, offset: 32)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !551, file: !7, line: 41, baseType: !12, size: 32, offset: 64)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !551, file: !7, line: 42, baseType: !12, size: 32, offset: 96)
!557 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !551, file: !7, line: 43, baseType: !12, size: 32, offset: 128)
!558 = !DILocalVariable(name: "name", scope: !545, file: !41, line: 106, type: !227)
!559 = !DILocalVariable(name: "p", scope: !545, file: !41, line: 107, type: !161)
!560 = !DILocalVariable(name: "flash", scope: !545, file: !41, line: 108, type: !232)
!561 = !DILocalVariable(name: "i", scope: !545, file: !41, line: 109, type: !12)
!562 = distinct !DIAssignID()
!563 = !DILocation(line: 0, scope: !545)
!564 = distinct !DIAssignID()
!565 = distinct !DIAssignID()
!566 = !DILocation(line: 104, column: 5, scope: !545)
!567 = !DILocation(line: 105, column: 5, scope: !545)
!568 = !DILocation(line: 106, column: 5, scope: !545)
!569 = !DILocation(line: 107, column: 36, scope: !545)
!570 = !DILocation(line: 107, column: 36, scope: !545, atomGroup: 1, atomRank: 2)
!571 = !DILocation(line: 111, column: 14, scope: !572)
!572 = distinct !DILexicalBlock(scope: !545, file: !41, line: 111, column: 9)
!573 = !DILocation(line: 111, column: 20, scope: !572)
!574 = !DILocation(line: 111, column: 20, scope: !572, atomGroup: 2, atomRank: 2)
!575 = !DILocation(line: 111, column: 9, scope: !572, atomGroup: 2, atomRank: 1)
!576 = !DILocation(line: 114, column: 17, scope: !545, atomGroup: 4, atomRank: 2)
!577 = !DILocation(line: 115, column: 18, scope: !545, atomGroup: 5, atomRank: 2)
!578 = !DILocation(line: 115, column: 11, scope: !545, atomGroup: 5, atomRank: 1)
!579 = distinct !DIAssignID()
!580 = !DILocation(line: 116, column: 8, scope: !545)
!581 = !DILocation(line: 116, column: 11, scope: !545, atomGroup: 6, atomRank: 1)
!582 = distinct !DIAssignID()
!583 = !DILocation(line: 117, column: 19, scope: !545, atomGroup: 7, atomRank: 2)
!584 = !DILocation(line: 117, column: 8, scope: !545)
!585 = !DILocation(line: 117, column: 11, scope: !545, atomGroup: 7, atomRank: 1)
!586 = distinct !DIAssignID()
!587 = !DILocation(line: 118, column: 8, scope: !545)
!588 = !DILocation(line: 118, column: 11, scope: !545, atomGroup: 8, atomRank: 1)
!589 = distinct !DIAssignID()
!590 = !DILocation(line: 119, column: 21, scope: !545)
!591 = !DILocation(line: 119, column: 47, scope: !545)
!592 = !DILocation(line: 119, column: 5, scope: !545)
!593 = !DILocation(line: 120, column: 5, scope: !545)
!594 = !DILocation(line: 121, column: 11, scope: !545, atomGroup: 9, atomRank: 1)
!595 = distinct !DIAssignID()
!596 = !DILocation(line: 122, column: 16, scope: !545)
!597 = !DILocation(line: 122, column: 20, scope: !545, atomGroup: 10, atomRank: 2)
!598 = !DILocation(line: 122, column: 11, scope: !545, atomGroup: 10, atomRank: 1)
!599 = distinct !DIAssignID()
!600 = !DILocation(line: 123, column: 11, scope: !545, atomGroup: 11, atomRank: 1)
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 124, column: 19, scope: !545, atomGroup: 12, atomRank: 2)
!603 = !DILocation(line: 124, column: 11, scope: !545, atomGroup: 12, atomRank: 1)
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 125, column: 5, scope: !545)
!606 = !DILocation(line: 126, column: 5, scope: !545)
!607 = !DILocation(line: 127, column: 11, scope: !545, atomGroup: 13, atomRank: 1)
!608 = distinct !DIAssignID()
!609 = !DILocation(line: 128, column: 16, scope: !545)
!610 = !DILocation(line: 128, column: 20, scope: !545, atomGroup: 14, atomRank: 2)
!611 = !DILocation(line: 128, column: 11, scope: !545, atomGroup: 14, atomRank: 1)
!612 = distinct !DIAssignID()
!613 = !DILocation(line: 129, column: 11, scope: !545, atomGroup: 15, atomRank: 1)
!614 = distinct !DIAssignID()
!615 = !DILocation(line: 130, column: 19, scope: !545, atomGroup: 16, atomRank: 2)
!616 = !DILocation(line: 130, column: 11, scope: !545, atomGroup: 16, atomRank: 1)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 131, column: 5, scope: !545)
!619 = !DILocation(line: 132, column: 5, scope: !545)
!620 = !DILocation(line: 133, column: 5, scope: !545)
!621 = !DILocation(line: 134, column: 46, scope: !545)
!622 = !DILocation(line: 134, column: 57, scope: !545)
!623 = !DILocation(line: 134, column: 53, scope: !545)
!624 = !DILocation(line: 134, column: 5, scope: !545)
!625 = !DILocation(line: 135, column: 5, scope: !545)
!626 = !DILocation(line: 136, column: 46, scope: !545)
!627 = !DILocation(line: 136, column: 57, scope: !545)
!628 = !DILocation(line: 136, column: 53, scope: !545)
!629 = !DILocation(line: 136, column: 5, scope: !545)
!630 = !DILocation(line: 137, column: 17, scope: !545)
!631 = !DILocation(line: 137, column: 22, scope: !545)
!632 = !DILocation(line: 137, column: 27, scope: !545, atomGroup: 17, atomRank: 2)
!633 = !DILocation(line: 137, column: 11, scope: !545, atomGroup: 17, atomRank: 1)
!634 = distinct !DIAssignID()
!635 = !DILocation(line: 138, column: 22, scope: !545)
!636 = !DILocation(line: 138, column: 27, scope: !545, atomGroup: 18, atomRank: 2)
!637 = !DILocation(line: 138, column: 11, scope: !545, atomGroup: 18, atomRank: 1)
!638 = distinct !DIAssignID()
!639 = !DILocation(line: 139, column: 19, scope: !545, atomGroup: 19, atomRank: 2)
!640 = !DILocation(line: 139, column: 11, scope: !545, atomGroup: 19, atomRank: 1)
!641 = distinct !DIAssignID()
!642 = !DILocation(line: 140, column: 19, scope: !545, atomGroup: 20, atomRank: 2)
!643 = !DILocation(line: 140, column: 11, scope: !545, atomGroup: 20, atomRank: 1)
!644 = distinct !DIAssignID()
!645 = !DILocation(line: 141, column: 5, scope: !545)
!646 = !DILocation(line: 142, column: 5, scope: !545)
!647 = !DILocation(line: 143, column: 17, scope: !545)
!648 = !DILocation(line: 143, column: 23, scope: !545)
!649 = !DILocation(line: 143, column: 28, scope: !545, atomGroup: 21, atomRank: 2)
!650 = !DILocation(line: 143, column: 11, scope: !545, atomGroup: 21, atomRank: 1)
!651 = distinct !DIAssignID()
!652 = !DILocation(line: 144, column: 23, scope: !545)
!653 = !DILocation(line: 144, column: 28, scope: !545, atomGroup: 22, atomRank: 2)
!654 = !DILocation(line: 144, column: 11, scope: !545, atomGroup: 22, atomRank: 1)
!655 = distinct !DIAssignID()
!656 = !DILocation(line: 145, column: 19, scope: !545, atomGroup: 23, atomRank: 2)
!657 = !DILocation(line: 145, column: 11, scope: !545, atomGroup: 23, atomRank: 1)
!658 = distinct !DIAssignID()
!659 = !DILocation(line: 146, column: 19, scope: !545, atomGroup: 24, atomRank: 2)
!660 = !DILocation(line: 146, column: 11, scope: !545, atomGroup: 24, atomRank: 1)
!661 = distinct !DIAssignID()
!662 = !DILocation(line: 147, column: 5, scope: !545)
!663 = !DILocation(line: 148, column: 5, scope: !545)
!664 = !DILocation(line: 149, column: 5, scope: !545, atomGroup: 76, atomRank: 1)
!665 = !DILocation(line: 150, column: 45, scope: !666)
!666 = distinct !DILexicalBlock(scope: !667, file: !41, line: 149, column: 29)
!667 = distinct !DILexicalBlock(scope: !545, file: !41, line: 149, column: 5)
!668 = !DILocation(line: 150, column: 9, scope: !666)
!669 = !DILocation(line: 151, column: 9, scope: !666)
!670 = !DILocation(line: 152, column: 20, scope: !671)
!671 = distinct !DILexicalBlock(scope: !666, file: !41, line: 152, column: 13)
!672 = !DILocation(line: 152, column: 15, scope: !671, atomGroup: 28, atomRank: 2)
!673 = !DILocation(line: 152, column: 26, scope: !671, atomGroup: 28, atomRank: 1)
!674 = !DILocation(line: 153, column: 17, scope: !675)
!675 = distinct !DILexicalBlock(scope: !676, file: !41, line: 153, column: 17)
!676 = distinct !DILexicalBlock(scope: !671, file: !41, line: 152, column: 37)
!677 = !DILocation(line: 153, column: 31, scope: !675, atomGroup: 30, atomRank: 2)
!678 = !DILocation(line: 0, scope: !671)
!679 = !DILocation(line: 161, column: 9, scope: !666)
!680 = !DILocation(line: 162, column: 13, scope: !681)
!681 = distinct !DILexicalBlock(scope: !666, file: !41, line: 162, column: 13)
!682 = !DILocation(line: 162, column: 27, scope: !681, atomGroup: 31, atomRank: 2)
!683 = !DILocation(line: 0, scope: !681)
!684 = !DILocation(line: 167, column: 9, scope: !666)
!685 = !DILocation(line: 168, column: 16, scope: !686)
!686 = distinct !DILexicalBlock(scope: !666, file: !41, line: 168, column: 13)
!687 = !DILocation(line: 168, column: 23, scope: !686, atomGroup: 32, atomRank: 2)
!688 = !DILocation(line: 168, column: 23, scope: !686, atomGroup: 32, atomRank: 1)
!689 = !DILocation(line: 169, column: 19, scope: !690, atomGroup: 33, atomRank: 1)
!690 = distinct !DILexicalBlock(scope: !686, file: !41, line: 168, column: 29)
!691 = distinct !DIAssignID()
!692 = !DILocation(line: 170, column: 19, scope: !690, atomGroup: 34, atomRank: 1)
!693 = distinct !DIAssignID()
!694 = !DILocation(line: 171, column: 19, scope: !690, atomGroup: 35, atomRank: 1)
!695 = distinct !DIAssignID()
!696 = !DILocation(line: 172, column: 19, scope: !690, atomGroup: 36, atomRank: 1)
!697 = distinct !DIAssignID()
!698 = !DILocation(line: 173, column: 13, scope: !690)
!699 = !DILocation(line: 175, column: 9, scope: !690)
!700 = !DILocation(line: 0, scope: !686)
!701 = !DILocation(line: 178, column: 9, scope: !666)
!702 = !DILocation(line: 179, column: 13, scope: !703)
!703 = distinct !DILexicalBlock(scope: !666, file: !41, line: 179, column: 13)
!704 = !DILocation(line: 179, column: 27, scope: !703, atomGroup: 37, atomRank: 2)
!705 = !DILocation(line: 179, column: 27, scope: !703, atomGroup: 37, atomRank: 1)
!706 = !DILocation(line: 180, column: 20, scope: !707)
!707 = distinct !DILexicalBlock(scope: !708, file: !41, line: 180, column: 17)
!708 = distinct !DILexicalBlock(scope: !703, file: !41, line: 179, column: 33)
!709 = !DILocation(line: 180, column: 17, scope: !707)
!710 = !DILocation(line: 180, column: 45, scope: !707)
!711 = !DILocation(line: 180, column: 51, scope: !707, atomGroup: 38, atomRank: 2)
!712 = !DILocation(line: 180, column: 51, scope: !707, atomGroup: 38, atomRank: 1)
!713 = !DILocation(line: 181, column: 59, scope: !714)
!714 = distinct !DILexicalBlock(scope: !707, file: !41, line: 180, column: 57)
!715 = !DILocation(line: 181, column: 66, scope: !714, atomGroup: 39, atomRank: 2)
!716 = !DILocation(line: 181, column: 23, scope: !714, atomGroup: 39, atomRank: 1)
!717 = distinct !DIAssignID()
!718 = !DILocation(line: 182, column: 56, scope: !714)
!719 = !DILocation(line: 182, column: 61, scope: !714)
!720 = !DILocation(line: 182, column: 25, scope: !714)
!721 = !DILocation(line: 182, column: 71, scope: !714, atomGroup: 40, atomRank: 2)
!722 = !DILocation(line: 182, column: 23, scope: !714, atomGroup: 40, atomRank: 1)
!723 = distinct !DIAssignID()
!724 = !DILocation(line: 183, column: 28, scope: !714)
!725 = !DILocation(line: 183, column: 31, scope: !714, atomGroup: 41, atomRank: 2)
!726 = !DILocation(line: 183, column: 23, scope: !714, atomGroup: 41, atomRank: 1)
!727 = distinct !DIAssignID()
!728 = !DILocation(line: 184, column: 31, scope: !714, atomGroup: 42, atomRank: 2)
!729 = !DILocation(line: 184, column: 23, scope: !714, atomGroup: 42, atomRank: 1)
!730 = distinct !DIAssignID()
!731 = !DILocation(line: 185, column: 17, scope: !714)
!732 = !DILocation(line: 186, column: 17, scope: !714)
!733 = !DILocation(line: 187, column: 13, scope: !714)
!734 = !DILocation(line: 188, column: 17, scope: !735)
!735 = distinct !DILexicalBlock(scope: !707, file: !41, line: 187, column: 20)
!736 = !DILocation(line: 191, column: 13, scope: !737)
!737 = distinct !DILexicalBlock(scope: !703, file: !41, line: 190, column: 16)
!738 = !DILocation(line: 193, column: 9, scope: !666)
!739 = !DILocation(line: 194, column: 13, scope: !740)
!740 = distinct !DILexicalBlock(scope: !666, file: !41, line: 194, column: 13)
!741 = !DILocation(line: 194, column: 27, scope: !740, atomGroup: 43, atomRank: 2)
!742 = !DILocation(line: 194, column: 27, scope: !740, atomGroup: 43, atomRank: 1)
!743 = !DILocation(line: 195, column: 24, scope: !744)
!744 = distinct !DILexicalBlock(scope: !740, file: !41, line: 194, column: 33)
!745 = !DILocation(line: 195, column: 21, scope: !744)
!746 = !DILocation(line: 195, column: 49, scope: !744)
!747 = !DILocation(line: 195, column: 54, scope: !744, atomGroup: 44, atomRank: 2)
!748 = !DILocation(line: 195, column: 19, scope: !744, atomGroup: 44, atomRank: 1)
!749 = distinct !DIAssignID()
!750 = !DILocation(line: 196, column: 19, scope: !744, atomGroup: 45, atomRank: 1)
!751 = distinct !DIAssignID()
!752 = !DILocation(line: 197, column: 19, scope: !744, atomGroup: 46, atomRank: 1)
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 198, column: 27, scope: !744, atomGroup: 47, atomRank: 2)
!755 = !DILocation(line: 198, column: 19, scope: !744, atomGroup: 47, atomRank: 1)
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 199, column: 13, scope: !744)
!758 = !DILocation(line: 200, column: 13, scope: !744)
!759 = !DILocation(line: 201, column: 9, scope: !744)
!760 = !DILocation(line: 202, column: 13, scope: !761)
!761 = distinct !DILexicalBlock(scope: !740, file: !41, line: 201, column: 16)
!762 = !DILocation(line: 204, column: 13, scope: !763)
!763 = distinct !DILexicalBlock(scope: !666, file: !41, line: 204, column: 13)
!764 = !DILocation(line: 204, column: 27, scope: !763, atomGroup: 48, atomRank: 2)
!765 = !DILocation(line: 204, column: 27, scope: !763, atomGroup: 48, atomRank: 1)
!766 = !DILocation(line: 205, column: 13, scope: !767)
!767 = distinct !DILexicalBlock(scope: !763, file: !41, line: 204, column: 33)
!768 = !DILocation(line: 206, column: 51, scope: !767)
!769 = !DILocation(line: 206, column: 65, scope: !767)
!770 = !DILocation(line: 206, column: 71, scope: !767)
!771 = !DILocation(line: 206, column: 70, scope: !767)
!772 = !DILocation(line: 206, column: 13, scope: !767)
!773 = !DILocation(line: 207, column: 9, scope: !767)
!774 = !DILocation(line: 149, column: 19, scope: !667, atomGroup: 26, atomRank: 1)
!775 = !DILocation(line: 149, column: 5, scope: !545, atomGroup: 27, atomRank: 1)
!776 = distinct !{!776, !777, !778}
!777 = !DILocation(line: 149, column: 5, scope: !545)
!778 = !DILocation(line: 208, column: 5, scope: !545)
!779 = !DILocation(line: 209, column: 5, scope: !545)
!780 = !DILocation(line: 210, column: 5, scope: !545)
!781 = !DILocation(line: 211, column: 1, scope: !545)
!782 = !DILocation(line: 211, column: 1, scope: !545, atomGroup: 51, atomRank: 1)
!783 = !DISubprogram(name: "Flash_ClipSetUv", scope: !7, file: !7, line: 108, type: !784, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!784 = !DISubroutineType(types: !785)
!785 = !{null, !265, !266, !786}
!786 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !550, size: 64)
!787 = !DISubprogram(name: "TextBox_AttachLine", scope: !26, file: !26, line: 19, type: !788, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!788 = !DISubroutineType(types: !789)
!789 = !{null, !265, !266, !12, !12, !12, !515}
!790 = !DISubprogram(name: "Flash_ClipSetTex", scope: !7, file: !7, line: 109, type: !791, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!791 = !DISubroutineType(types: !792)
!792 = !{null, !265, !266, !12}
!793 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !7, file: !7, line: 107, type: !794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!794 = !DISubroutineType(types: !795)
!795 = !{null, !265, !266, !12, !12}
!796 = !DISubprogram(name: "ItemTbl_GetClass", scope: !26, file: !26, line: 42, type: !797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!797 = !DISubroutineType(types: !798)
!798 = !{!12, !12, !799}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!800 = !DISubprogram(name: "Flash_Draw", scope: !7, file: !7, line: 102, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!801 = !DISubprogram(name: "Font_FlushAll", scope: !7, file: !7, line: 169, type: !802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!802 = !DISubroutineType(types: !803)
!803 = !{null}
!804 = distinct !DISubprogram(name: "ItemPanel_Update", scope: !41, file: !41, line: 214, type: !520, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !805, keyInstructions: true)
!805 = !{!806, !807}
!806 = !DILocalVariable(name: "side", arg: 1, scope: !804, file: !41, line: 214, type: !12)
!807 = !DILocalVariable(name: "p", scope: !804, file: !41, line: 215, type: !161)
!808 = distinct !DIAssignID()
!809 = !DILocation(line: 0, scope: !212, inlinedAt: !810)
!810 = distinct !DILocation(line: 221, column: 13, scope: !811)
!811 = distinct !DILexicalBlock(scope: !812, file: !41, line: 219, column: 30)
!812 = distinct !DILexicalBlock(scope: !813, file: !41, line: 219, column: 13)
!813 = distinct !DILexicalBlock(scope: !814, file: !41, line: 217, column: 23)
!814 = distinct !DILexicalBlock(scope: !804, file: !41, line: 217, column: 9)
!815 = distinct !DIAssignID()
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 0, scope: !212, inlinedAt: !818)
!818 = distinct !DILocation(line: 220, column: 13, scope: !811)
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 0, scope: !804)
!821 = !DILocation(line: 215, column: 36, scope: !804)
!822 = !DILocation(line: 215, column: 36, scope: !804, atomGroup: 1, atomRank: 2)
!823 = !DILocation(line: 217, column: 12, scope: !814)
!824 = !DILocation(line: 217, column: 18, scope: !814)
!825 = !DILocation(line: 217, column: 18, scope: !814, atomGroup: 2, atomRank: 2)
!826 = !DILocation(line: 217, column: 18, scope: !814, atomGroup: 2, atomRank: 1)
!827 = !DILocation(line: 218, column: 27, scope: !813)
!828 = !DILocation(line: 218, column: 23, scope: !813)
!829 = !DILocation(line: 218, column: 9, scope: !813)
!830 = !DILocation(line: 219, column: 18, scope: !812)
!831 = !DILocation(line: 219, column: 24, scope: !812)
!832 = !DILocation(line: 219, column: 24, scope: !812, atomGroup: 3, atomRank: 2)
!833 = !DILocation(line: 219, column: 13, scope: !812, atomGroup: 3, atomRank: 1)
!834 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !818)
!835 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !818)
!836 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !818, atomGroup: 1, atomRank: 2)
!837 = !DILocation(line: 24, column: 9, scope: !242, inlinedAt: !818)
!838 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !818, atomGroup: 2, atomRank: 2)
!839 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !818)
!840 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !818)
!841 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !818)
!842 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !818)
!843 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !810)
!844 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !810)
!845 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !810, atomGroup: 1, atomRank: 2)
!846 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !810)
!847 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !810)
!848 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !810)
!849 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !810, atomGroup: 2, atomRank: 2)
!850 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !810)
!851 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !810)
!852 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !810)
!853 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !810)
!854 = !DILocation(line: 222, column: 22, scope: !811)
!855 = !DILocation(line: 222, column: 22, scope: !811, atomGroup: 4, atomRank: 2)
!856 = !DILocation(line: 222, column: 22, scope: !811, atomGroup: 4, atomRank: 1)
!857 = !DILocation(line: 223, column: 9, scope: !811)
!858 = !DILocation(line: 224, column: 16, scope: !859)
!859 = distinct !DILexicalBlock(scope: !813, file: !41, line: 224, column: 13)
!860 = !DILocation(line: 224, column: 22, scope: !859)
!861 = !DILocation(line: 224, column: 22, scope: !859, atomGroup: 5, atomRank: 2)
!862 = !DILocation(line: 224, column: 22, scope: !859, atomGroup: 5, atomRank: 1)
!863 = !DILocation(line: 225, column: 26, scope: !864)
!864 = distinct !DILexicalBlock(scope: !865, file: !41, line: 225, column: 17)
!865 = distinct !DILexicalBlock(scope: !859, file: !41, line: 224, column: 30)
!866 = !DILocation(line: 225, column: 31, scope: !864)
!867 = !DILocation(line: 225, column: 31, scope: !864, atomGroup: 6, atomRank: 2)
!868 = !DILocation(line: 225, column: 31, scope: !864, atomGroup: 6, atomRank: 1)
!869 = !DILocation(line: 227, column: 26, scope: !870, atomGroup: 8, atomRank: 2)
!870 = distinct !DILexicalBlock(scope: !864, file: !41, line: 225, column: 36)
!871 = !DILocation(line: 227, column: 26, scope: !870, atomGroup: 8, atomRank: 1)
!872 = !DILocation(line: 228, column: 13, scope: !870)
!873 = !DILocation(line: 231, column: 1, scope: !804, atomGroup: 9, atomRank: 1)
!874 = !DISubprogram(name: "Flash_Advance", scope: !7, file: !7, line: 101, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!875 = distinct !DISubprogram(name: "ItemPanel_Input", scope: !41, file: !41, line: 235, type: !876, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !878, keyInstructions: true)
!876 = !DISubroutineType(types: !877)
!877 = !{!12, !12, !12}
!878 = !{!879, !880, !881, !882, !883}
!879 = !DILocalVariable(name: "side", arg: 1, scope: !875, file: !41, line: 235, type: !12)
!880 = !DILocalVariable(name: "pad", arg: 2, scope: !875, file: !41, line: 235, type: !12)
!881 = !DILocalVariable(name: "p", scope: !875, file: !41, line: 236, type: !161)
!882 = !DILocalVariable(name: "result", scope: !875, file: !41, line: 237, type: !12)
!883 = !DILocalVariable(name: "input", scope: !875, file: !41, line: 240, type: !884)
!884 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !885, size: 32)
!885 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !886, line: 129, baseType: !887)
!886 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!887 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !886, line: 93, size: 3584, align: 128, elements: !888)
!888 = !{!889, !893, !894, !895, !896, !898, !899, !901, !902, !903, !904, !908, !909, !910, !911, !912, !913, !914, !915, !916, !917, !918, !919, !923, !924, !925, !926, !927, !928, !929, !930, !931, !932, !933, !934}
!889 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !887, file: !886, line: 94, baseType: !890, size: 2048)
!890 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2048, elements: !891)
!891 = !{!892}
!892 = !DISubrange(count: 256)
!893 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !887, file: !886, line: 95, baseType: !12, size: 32, offset: 2048)
!894 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !887, file: !886, line: 96, baseType: !12, size: 32, offset: 2080)
!895 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !887, file: !886, line: 97, baseType: !12, size: 32, offset: 2112)
!896 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !887, file: !886, line: 98, baseType: !897, size: 32, offset: 2144)
!897 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 32, elements: !15)
!898 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !887, file: !886, line: 99, baseType: !12, size: 32, offset: 2176)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !887, file: !886, line: 100, baseType: !900, size: 144, offset: 2208)
!900 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 144, elements: !96)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !887, file: !886, line: 101, baseType: !12, size: 32, offset: 2368)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !887, file: !886, line: 102, baseType: !59, size: 16, offset: 2400)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !887, file: !886, line: 103, baseType: !31, size: 16, offset: 2416)
!904 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !887, file: !886, line: 104, baseType: !905, size: 64, offset: 2432)
!905 = !DICompositeType(tag: DW_TAG_array_type, baseType: !906, size: 64, elements: !32)
!906 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !13, line: 21, baseType: !907)
!907 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !887, file: !886, line: 105, baseType: !905, size: 64, offset: 2496)
!909 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !887, file: !886, line: 106, baseType: !12, size: 32, offset: 2560)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !887, file: !886, line: 107, baseType: !12, size: 32, offset: 2592)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !887, file: !886, line: 108, baseType: !22, size: 32, offset: 2624)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !887, file: !886, line: 109, baseType: !22, size: 32, offset: 2656)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !887, file: !886, line: 110, baseType: !22, size: 32, offset: 2688)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !887, file: !886, line: 111, baseType: !22, size: 32, offset: 2720)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !887, file: !886, line: 112, baseType: !12, size: 32, offset: 2752)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !887, file: !886, line: 113, baseType: !22, size: 32, offset: 2784)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !887, file: !886, line: 114, baseType: !906, size: 32, offset: 2816)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !887, file: !886, line: 115, baseType: !12, size: 32, offset: 2848)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !887, file: !886, line: 116, baseType: !920, size: 192, offset: 2880)
!920 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !921)
!921 = !{!922}
!922 = !DISubrange(count: 24)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !887, file: !886, line: 117, baseType: !12, size: 32, offset: 3072)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !887, file: !886, line: 118, baseType: !12, size: 32, offset: 3104)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !887, file: !886, line: 119, baseType: !22, size: 32, offset: 3136)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !887, file: !886, line: 120, baseType: !22, size: 32, offset: 3168)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !887, file: !886, line: 121, baseType: !22, size: 32, offset: 3200)
!928 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !887, file: !886, line: 122, baseType: !12, size: 32, offset: 3232)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !887, file: !886, line: 123, baseType: !22, size: 32, offset: 3264)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !887, file: !886, line: 124, baseType: !12, size: 32, offset: 3296)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !887, file: !886, line: 125, baseType: !12, size: 32, offset: 3328)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !887, file: !886, line: 126, baseType: !905, size: 64, offset: 3360)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !887, file: !886, line: 127, baseType: !905, size: 64, offset: 3424)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !887, file: !886, line: 128, baseType: !76, size: 96, offset: 3488)
!935 = distinct !DIAssignID()
!936 = !DILocation(line: 0, scope: !212, inlinedAt: !937)
!937 = distinct !DILocation(line: 280, column: 9, scope: !938)
!938 = distinct !DILexicalBlock(scope: !939, file: !41, line: 278, column: 81)
!939 = distinct !DILexicalBlock(scope: !940, file: !41, line: 277, column: 16)
!940 = distinct !DILexicalBlock(scope: !941, file: !41, line: 269, column: 16)
!941 = distinct !DILexicalBlock(scope: !942, file: !41, line: 257, column: 16)
!942 = distinct !DILexicalBlock(scope: !875, file: !41, line: 245, column: 9)
!943 = distinct !DIAssignID()
!944 = distinct !DIAssignID()
!945 = !DILocation(line: 0, scope: !212, inlinedAt: !946)
!946 = distinct !DILocation(line: 279, column: 9, scope: !938)
!947 = distinct !DIAssignID()
!948 = distinct !DIAssignID()
!949 = !DILocation(line: 0, scope: !212, inlinedAt: !950)
!950 = distinct !DILocation(line: 270, column: 9, scope: !951)
!951 = distinct !DILexicalBlock(scope: !940, file: !41, line: 269, column: 49)
!952 = distinct !DIAssignID()
!953 = distinct !DIAssignID()
!954 = !DILocation(line: 0, scope: !212, inlinedAt: !955)
!955 = distinct !DILocation(line: 267, column: 9, scope: !956)
!956 = distinct !DILexicalBlock(scope: !941, file: !41, line: 257, column: 48)
!957 = distinct !DIAssignID()
!958 = distinct !DIAssignID()
!959 = !DILocation(line: 0, scope: !212, inlinedAt: !960)
!960 = distinct !DILocation(line: 258, column: 9, scope: !956)
!961 = distinct !DIAssignID()
!962 = distinct !DIAssignID()
!963 = !DILocation(line: 0, scope: !212, inlinedAt: !964)
!964 = distinct !DILocation(line: 255, column: 9, scope: !965)
!965 = distinct !DILexicalBlock(scope: !942, file: !41, line: 245, column: 41)
!966 = distinct !DIAssignID()
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 0, scope: !212, inlinedAt: !969)
!969 = distinct !DILocation(line: 246, column: 9, scope: !965)
!970 = distinct !DIAssignID()
!971 = !DILocation(line: 0, scope: !875)
!972 = !DILocation(line: 236, column: 36, scope: !875)
!973 = !DILocation(line: 236, column: 36, scope: !875, atomGroup: 1, atomRank: 2)
!974 = !DILocation(line: 240, column: 34, scope: !875, atomGroup: 3, atomRank: 3)
!975 = !DILocation(line: 240, column: 34, scope: !875, atomGroup: 3, atomRank: 2)
!976 = !DILocation(line: 245, column: 16, scope: !942)
!977 = !DILocation(line: 245, column: 27, scope: !942)
!978 = !DILocation(line: 245, column: 27, scope: !942, atomGroup: 4, atomRank: 2)
!979 = !DILocation(line: 245, column: 27, scope: !942, atomGroup: 4, atomRank: 1)
!980 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !969)
!981 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !969)
!982 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !969, atomGroup: 1, atomRank: 2)
!983 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !969)
!984 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !969)
!985 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !969)
!986 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !969, atomGroup: 2, atomRank: 2)
!987 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !969)
!988 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !969)
!989 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !969)
!990 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !969)
!991 = !DILocation(line: 247, column: 16, scope: !992)
!992 = distinct !DILexicalBlock(scope: !965, file: !41, line: 247, column: 13)
!993 = !DILocation(line: 247, column: 23, scope: !992, atomGroup: 5, atomRank: 2)
!994 = !DILocation(line: 247, column: 23, scope: !992, atomGroup: 5, atomRank: 1)
!995 = !DILocation(line: 248, column: 28, scope: !996)
!996 = distinct !DILexicalBlock(scope: !992, file: !41, line: 247, column: 29)
!997 = !DILocation(line: 248, column: 34, scope: !996, atomGroup: 6, atomRank: 2)
!998 = !DILocation(line: 249, column: 9, scope: !996)
!999 = !DILocation(line: 250, column: 22, scope: !1000, atomGroup: 7, atomRank: 2)
!1000 = distinct !DILexicalBlock(scope: !992, file: !41, line: 249, column: 16)
!1001 = !DILocation(line: 251, column: 27, scope: !1002, atomGroup: 8, atomRank: 2)
!1002 = distinct !DILexicalBlock(scope: !1000, file: !41, line: 251, column: 17)
!1003 = !DILocation(line: 251, column: 27, scope: !1002, atomGroup: 8, atomRank: 1)
!1004 = !DILocation(line: 0, scope: !992)
!1005 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !964)
!1006 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !964)
!1007 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !964, atomGroup: 1, atomRank: 2)
!1008 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !964)
!1009 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !964)
!1010 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !964)
!1011 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !964, atomGroup: 2, atomRank: 2)
!1012 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !964)
!1013 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !964)
!1014 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !964)
!1015 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !964)
!1016 = !DILocation(line: 256, column: 9, scope: !965)
!1017 = !DILocation(line: 257, column: 5, scope: !965)
!1018 = !DILocation(line: 257, column: 34, scope: !941)
!1019 = !DILocation(line: 257, column: 34, scope: !941, atomGroup: 10, atomRank: 2)
!1020 = !DILocation(line: 257, column: 34, scope: !941, atomGroup: 10, atomRank: 1)
!1021 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !960)
!1022 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !960)
!1023 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !960, atomGroup: 1, atomRank: 2)
!1024 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !960)
!1025 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !960)
!1026 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !960)
!1027 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !960, atomGroup: 2, atomRank: 2)
!1028 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !960)
!1029 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !960)
!1030 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !960)
!1031 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !960)
!1032 = !DILocation(line: 259, column: 16, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !956, file: !41, line: 259, column: 13)
!1034 = !DILocation(line: 259, column: 23, scope: !1033, atomGroup: 11, atomRank: 2)
!1035 = !DILocation(line: 259, column: 23, scope: !1033, atomGroup: 11, atomRank: 1)
!1036 = !DILocation(line: 262, column: 22, scope: !1037, atomGroup: 13, atomRank: 2)
!1037 = distinct !DILexicalBlock(scope: !1033, file: !41, line: 261, column: 16)
!1038 = !DILocation(line: 263, column: 33, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1037, file: !41, line: 263, column: 17)
!1040 = !DILocation(line: 263, column: 27, scope: !1039, atomGroup: 14, atomRank: 2)
!1041 = !DILocation(line: 263, column: 27, scope: !1039, atomGroup: 14, atomRank: 1)
!1042 = !DILocation(line: 0, scope: !1033)
!1043 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !955)
!1044 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !955)
!1045 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !955, atomGroup: 1, atomRank: 2)
!1046 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !955)
!1047 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !955)
!1048 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !955)
!1049 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !955, atomGroup: 2, atomRank: 2)
!1050 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !955)
!1051 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !955)
!1052 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !955)
!1053 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !955)
!1054 = !DILocation(line: 268, column: 9, scope: !956)
!1055 = !DILocation(line: 269, column: 5, scope: !956)
!1056 = !DILocation(line: 269, column: 23, scope: !940)
!1057 = !DILocation(line: 269, column: 35, scope: !940)
!1058 = !DILocation(line: 269, column: 35, scope: !940, atomGroup: 16, atomRank: 2)
!1059 = !DILocation(line: 269, column: 35, scope: !940, atomGroup: 16, atomRank: 1)
!1060 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !950)
!1061 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !950)
!1062 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !950, atomGroup: 1, atomRank: 2)
!1063 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !950)
!1064 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !950)
!1065 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !950)
!1066 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !950, atomGroup: 2, atomRank: 2)
!1067 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !950)
!1068 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !950)
!1069 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !950)
!1070 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !950)
!1071 = !DILocation(line: 271, column: 16, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !951, file: !41, line: 271, column: 13)
!1073 = !DILocation(line: 271, column: 27, scope: !1072)
!1074 = !DILocation(line: 271, column: 13, scope: !1072)
!1075 = !DILocation(line: 271, column: 35, scope: !1072, atomGroup: 17, atomRank: 2)
!1076 = !DILocation(line: 271, column: 35, scope: !1072, atomGroup: 17, atomRank: 1)
!1077 = !DILocation(line: 273, column: 13, scope: !1078)
!1078 = distinct !DILexicalBlock(scope: !1072, file: !41, line: 271, column: 41)
!1079 = !DILocation(line: 274, column: 9, scope: !1078)
!1080 = !DILocation(line: 275, column: 13, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1072, file: !41, line: 274, column: 16)
!1082 = !DILocation(line: 277, column: 22, scope: !939, atomGroup: 19, atomRank: 2)
!1083 = !DILocation(line: 277, column: 27, scope: !939, atomGroup: 19, atomRank: 1)
!1084 = !DILocation(line: 278, column: 22, scope: !939, atomGroup: 21, atomRank: 2)
!1085 = !DILocation(line: 278, column: 27, scope: !939, atomGroup: 21, atomRank: 1)
!1086 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !946)
!1087 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !946)
!1088 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !946, atomGroup: 1, atomRank: 2)
!1089 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !946)
!1090 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !946)
!1091 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !946)
!1092 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !946, atomGroup: 2, atomRank: 2)
!1093 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !946)
!1094 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !946)
!1095 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !946)
!1096 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !946)
!1097 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !937)
!1098 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !937)
!1099 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !937, atomGroup: 1, atomRank: 2)
!1100 = !DILocation(line: 24, column: 9, scope: !242, inlinedAt: !937)
!1101 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !937, atomGroup: 2, atomRank: 2)
!1102 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !937)
!1103 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !937)
!1104 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !937)
!1105 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !937)
!1106 = !DILocation(line: 282, column: 5, scope: !938)
!1107 = !DILocation(line: 283, column: 5, scope: !875, atomGroup: 25, atomRank: 1)
!1108 = !DISubprogram(name: "Port_Pad", scope: !41, file: !41, line: 239, type: !1109, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!1111, !12}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !885, size: 64)
!1112 = !DISubprogram(name: "Snd_PlaySe", scope: !7, file: !7, line: 130, type: !1113, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1113 = !DISubroutineType(types: !1114)
!1114 = !{!12, !22, !12}
!1115 = distinct !DISubprogram(name: "ItemPanel_SetChara", scope: !41, file: !41, line: 304, type: !1116, scopeLine: 304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1118, keyInstructions: true)
!1116 = !DISubroutineType(types: !1117)
!1117 = !{null, !12, !12, !12, !12, !12}
!1118 = !{!1119, !1120, !1121, !1122, !1123, !1124}
!1119 = !DILocalVariable(name: "side", arg: 1, scope: !1115, file: !41, line: 304, type: !12)
!1120 = !DILocalVariable(name: "chara", arg: 2, scope: !1115, file: !41, line: 304, type: !12)
!1121 = !DILocalVariable(name: "slot", arg: 3, scope: !1115, file: !41, line: 304, type: !12)
!1122 = !DILocalVariable(name: "set", arg: 4, scope: !1115, file: !41, line: 304, type: !12)
!1123 = !DILocalVariable(name: "fromRec", arg: 5, scope: !1115, file: !41, line: 304, type: !12)
!1124 = !DILocalVariable(name: "p", scope: !1115, file: !41, line: 305, type: !161)
!1125 = !DILocation(line: 0, scope: !1115)
!1126 = !DILocation(line: 305, column: 36, scope: !1115)
!1127 = !DILocation(line: 305, column: 36, scope: !1115, atomGroup: 1, atomRank: 2)
!1128 = !DILocation(line: 307, column: 9, scope: !1129, atomGroup: 2, atomRank: 2)
!1129 = distinct !DILexicalBlock(scope: !1115, file: !41, line: 307, column: 9)
!1130 = !DILocation(line: 0, scope: !1129)
!1131 = !DILocation(line: 307, column: 9, scope: !1129, atomGroup: 2, atomRank: 1)
!1132 = !DILocation(line: 312, column: 8, scope: !1115)
!1133 = !DILocation(line: 312, column: 14, scope: !1115, atomGroup: 5, atomRank: 1)
!1134 = !DILocation(line: 313, column: 18, scope: !1115, atomGroup: 6, atomRank: 2)
!1135 = !DILocation(line: 313, column: 8, scope: !1115)
!1136 = !DILocation(line: 313, column: 12, scope: !1115, atomGroup: 6, atomRank: 1)
!1137 = !DILocation(line: 314, column: 16, scope: !1115, atomGroup: 7, atomRank: 2)
!1138 = !DILocation(line: 314, column: 8, scope: !1115)
!1139 = !DILocation(line: 314, column: 14, scope: !1115, atomGroup: 7, atomRank: 1)
!1140 = !DILocation(line: 315, column: 30, scope: !1115)
!1141 = !DILocation(line: 315, column: 27, scope: !1115)
!1142 = !DILocation(line: 315, column: 42, scope: !1115)
!1143 = !DILocation(line: 315, column: 39, scope: !1115)
!1144 = !DILocation(line: 315, column: 63, scope: !1115)
!1145 = !DILocation(line: 315, column: 59, scope: !1115)
!1146 = !DILocation(line: 315, column: 15, scope: !1115, atomGroup: 8, atomRank: 2)
!1147 = !DILocation(line: 315, column: 8, scope: !1115)
!1148 = !DILocation(line: 315, column: 13, scope: !1115, atomGroup: 8, atomRank: 1)
!1149 = !DILocation(line: 316, column: 9, scope: !1150, atomGroup: 9, atomRank: 1)
!1150 = distinct !DILexicalBlock(scope: !1115, file: !41, line: 316, column: 9)
!1151 = !DILocation(line: 317, column: 17, scope: !1152, atomGroup: 10, atomRank: 1)
!1152 = distinct !DILexicalBlock(scope: !1150, file: !41, line: 316, column: 18)
!1153 = !DILocation(line: 318, column: 18, scope: !1152, atomGroup: 11, atomRank: 1)
!1154 = !DILocation(line: 319, column: 5, scope: !1152)
!1155 = !DILocation(line: 320, column: 8, scope: !1115)
!1156 = !DILocation(line: 320, column: 15, scope: !1115, atomGroup: 12, atomRank: 1)
!1157 = !DILocation(line: 321, column: 1, scope: !1115, atomGroup: 13, atomRank: 1)
!1158 = !DISubprogram(name: "ChrTbl_GetLevel", scope: !26, file: !26, line: 40, type: !1159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{!12, !12, !12, !12}
!1161 = !DISubprogram(name: "ItemSet_Fit", scope: !26, file: !26, line: 41, type: !1162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{!12, !1164, !799, !12, !1165}
!1164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!1165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!1166 = distinct !DISubprogram(name: "ItemPanel_Show", scope: !41, file: !41, line: 324, type: !520, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1167, keyInstructions: true)
!1167 = !{!1168, !1169}
!1168 = !DILocalVariable(name: "side", arg: 1, scope: !1166, file: !41, line: 324, type: !12)
!1169 = !DILocalVariable(name: "p", scope: !1166, file: !41, line: 325, type: !161)
!1170 = distinct !DIAssignID()
!1171 = !DILocation(line: 0, scope: !212, inlinedAt: !1172)
!1172 = distinct !DILocation(line: 332, column: 9, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1174, file: !41, line: 330, column: 23)
!1174 = distinct !DILexicalBlock(scope: !1166, file: !41, line: 330, column: 9)
!1175 = distinct !DIAssignID()
!1176 = distinct !DIAssignID()
!1177 = !DILocation(line: 0, scope: !212, inlinedAt: !1178)
!1178 = distinct !DILocation(line: 331, column: 9, scope: !1173)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 0, scope: !1166)
!1181 = !DILocation(line: 325, column: 36, scope: !1166)
!1182 = !DILocation(line: 325, column: 36, scope: !1166, atomGroup: 1, atomRank: 2)
!1183 = !DILocation(line: 327, column: 25, scope: !1166)
!1184 = !DILocation(line: 327, column: 21, scope: !1166)
!1185 = !DILocation(line: 327, column: 5, scope: !1166)
!1186 = !DILocation(line: 328, column: 8, scope: !1166)
!1187 = !DILocation(line: 328, column: 14, scope: !1166)
!1188 = !DILocation(line: 329, column: 14, scope: !1166, atomGroup: 3, atomRank: 2)
!1189 = !DILocation(line: 329, column: 14, scope: !1166, atomGroup: 3, atomRank: 1)
!1190 = !DILocation(line: 330, column: 18, scope: !1174)
!1191 = !DILocation(line: 330, column: 18, scope: !1174, atomGroup: 4, atomRank: 2)
!1192 = !DILocation(line: 330, column: 18, scope: !1174, atomGroup: 4, atomRank: 1)
!1193 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !1178)
!1194 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !1178)
!1195 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !1178, atomGroup: 1, atomRank: 2)
!1196 = !DILocation(line: 24, column: 9, scope: !242, inlinedAt: !1178)
!1197 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !1178, atomGroup: 2, atomRank: 2)
!1198 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !1178)
!1199 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !1178)
!1200 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !1178)
!1201 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !1178)
!1202 = !DILocation(line: 17, column: 5, scope: !212, inlinedAt: !1172)
!1203 = !DILocation(line: 18, column: 5, scope: !212, inlinedAt: !1172)
!1204 = !DILocation(line: 19, column: 36, scope: !212, inlinedAt: !1172, atomGroup: 1, atomRank: 2)
!1205 = !DILocation(line: 27, column: 46, scope: !242, inlinedAt: !1172)
!1206 = !DILocation(line: 27, column: 53, scope: !242, inlinedAt: !1172)
!1207 = !DILocation(line: 27, column: 9, scope: !242, inlinedAt: !1172)
!1208 = !DILocation(line: 20, column: 41, scope: !212, inlinedAt: !1172, atomGroup: 2, atomRank: 2)
!1209 = !DILocation(line: 30, column: 21, scope: !212, inlinedAt: !1172)
!1210 = !DILocation(line: 30, column: 5, scope: !212, inlinedAt: !1172)
!1211 = !DILocation(line: 31, column: 5, scope: !212, inlinedAt: !1172)
!1212 = !DILocation(line: 32, column: 1, scope: !212, inlinedAt: !1172)
!1213 = !DILocation(line: 333, column: 5, scope: !1173)
!1214 = !DILocation(line: 334, column: 5, scope: !1166)
!1215 = !DILocation(line: 335, column: 1, scope: !1166, atomGroup: 5, atomRank: 1)
!1216 = !DISubprogram(name: "Flash_GotoLabel", scope: !7, file: !7, line: 104, type: !1217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1217 = !DISubroutineType(types: !1218)
!1218 = !{null, !265, !215, !12}
!1219 = distinct !DISubprogram(name: "ItemPanel_Hide", scope: !41, file: !41, line: 338, type: !520, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1220, keyInstructions: true)
!1220 = !{!1221, !1222}
!1221 = !DILocalVariable(name: "side", arg: 1, scope: !1219, file: !41, line: 338, type: !12)
!1222 = !DILocalVariable(name: "p", scope: !1219, file: !41, line: 339, type: !161)
!1223 = !DILocation(line: 0, scope: !1219)
!1224 = !DILocation(line: 339, column: 36, scope: !1219)
!1225 = !DILocation(line: 339, column: 36, scope: !1219, atomGroup: 1, atomRank: 2)
!1226 = !DILocation(line: 341, column: 25, scope: !1219)
!1227 = !DILocation(line: 341, column: 21, scope: !1219)
!1228 = !DILocation(line: 341, column: 5, scope: !1219)
!1229 = !DILocation(line: 342, column: 8, scope: !1219)
!1230 = !DILocation(line: 342, column: 14, scope: !1219)
!1231 = !DILocation(line: 342, column: 14, scope: !1219, atomGroup: 2, atomRank: 2)
!1232 = !DILocation(line: 342, column: 14, scope: !1219, atomGroup: 2, atomRank: 1)
!1233 = !DILocation(line: 343, column: 5, scope: !1219)
!1234 = !DILocation(line: 344, column: 1, scope: !1219, atomGroup: 3, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
