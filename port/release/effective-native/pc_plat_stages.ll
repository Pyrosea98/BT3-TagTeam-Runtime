; ModuleID = '/src/port/src/plat_stages.c'
source_filename = "/src/port/src/plat_stages.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StageAlias = type { [48 x i8], [192 x i8] }

@gPortExtraStageCount = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gPortExtraStages = dso_local local_unnamed_addr global [128 x i32] zeroinitializer, align 16, !dbg !125
@sDir = internal global [256 x i8] zeroinitializer, align 16, !dbg !150
@sDone = internal unnamed_addr global i1 false, align 4, !dbg !178
@.str = private unnamed_addr constant [7 x i8] c"stages\00", align 1, !dbg !8
@.str.1 = private unnamed_addr constant [11 x i8] c"BT3_STAGES\00", align 1, !dbg !15
@.str.2 = private unnamed_addr constant [58 x i8] c"bt3: stages: %d from BT3_EXTRA_STAGES (no stages folder)\0A\00", align 1, !dbg !20
@.str.3 = private unnamed_addr constant [12 x i8] c"%s/maps.txt\00", align 1, !dbg !25
@.str.4 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !30
@PortStages_Init.found = internal global [128 x [128 x i8]] zeroinitializer, align 16, !dbg !35
@.str.5 = private unnamed_addr constant [5 x i8] c".unk\00", align 1, !dbg !80
@.str.6 = private unnamed_addr constant [31 x i8] c"bt3: stages: %d added from %s\0A\00", align 1, !dbg !85
@.str.7 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !90
@gPortStageNames = dso_local global [128 x [64 x i8]] zeroinitializer, align 16, !dbg !121
@sAliasCount = internal unnamed_addr global i32 0, align 4, !dbg !143
@sAliases = internal global [256 x %struct.StageAlias] zeroinitializer, align 16, !dbg !129
@.str.8 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !95
@.str.9 = private unnamed_addr constant [14 x i8] c"BT3_STAGE_BUF\00", align 1, !dbg !97
@sLargest = internal unnamed_addr global i32 0, align 4, !dbg !147
@.str.10 = private unnamed_addr constant [9 x i8] c"pzs3us2/\00", align 1, !dbg !102
@.str.11 = private unnamed_addr constant [3 x i8] c"%d\00", align 1, !dbg !107
@.str.12 = private unnamed_addr constant [9 x i8] c"pzs3us1/\00", align 1, !dbg !109
@.str.13 = private unnamed_addr constant [15 x i8] c"BT3_TEST_STAGE\00", align 1, !dbg !111
@.str.14 = private unnamed_addr constant [16 x i8] c"BT3_TEST_SCREEN\00", align 1, !dbg !116
@.str.15 = private unnamed_addr constant [17 x i8] c"BT3_EXTRA_STAGES\00", align 1, !dbg !152
@.str.16 = private unnamed_addr constant [60 x i8] c"bt3: stages: more than %d added maps, the rest are ignored\0A\00", align 1, !dbg !157
@sFiles = internal global [128 x [128 x i8]] zeroinitializer, align 16, !dbg !174
@.str.17 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !162
@.str.18 = private unnamed_addr constant [80 x i8] c"bt3: stages: %s is %ld bytes, more than the %d a stage can have here: left out\0A\00", align 1, !dbg !167
@.str.19 = private unnamed_addr constant [17 x i8] c"pzs3us2/%05d.bin\00", align 1, !dbg !172
@.str.20 = private unnamed_addr constant [9 x i8] c"pak3us2/\00", align 1, !dbg !176

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_IsAddedStage(i32 noundef %0) local_unnamed_addr #0 !dbg !187 {
    #dbg_value(i32 %0, !191, !DIExpression(), !193)
    #dbg_value(i32 0, !192, !DIExpression(), !193)
  %2 = load i32, ptr @gPortExtraStageCount, align 4
  %3 = icmp sgt i32 %2, 0, !dbg !194
  br i1 %3, label %4, label %14, !dbg !197

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !198
  br label %9, !dbg !199

6:                                                ; preds = %9
  %7 = add nuw nsw i64 %10, 1, !dbg !200
    #dbg_value(i64 %7, !192, !DIExpression(), !193)
  %8 = icmp eq i64 %7, %5, !dbg !198
  br i1 %8, label %14, label %9, !dbg !201, !llvm.loop !202

9:                                                ; preds = %4, %6
  %10 = phi i64 [ 0, %4 ], [ %7, %6 ]
    #dbg_value(i64 %10, !192, !DIExpression(), !193)
  %11 = getelementptr inbounds nuw i32, ptr @gPortExtraStages, i64 %10, !dbg !204
  %12 = load i32, ptr %11, align 4, !dbg !204
  %13 = icmp eq i32 %12, %0, !dbg !207
    #dbg_value(i64 %10, !192, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !193)
  br i1 %13, label %14, label %6, !dbg !208

14:                                               ; preds = %9, %6, %1
  %15 = phi i32 [ 0, %1 ], [ 0, %6 ], [ 1, %9 ], !dbg !193
  ret i32 %15, !dbg !209
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef nonnull ptr @PortStages_Dir() local_unnamed_addr #2 !dbg !210 {
  tail call void @PortStages_Init() #9, !dbg !215
  ret ptr @sDir, !dbg !216
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortStages_Init() local_unnamed_addr #2 !dbg !37 {
  %1 = alloca ptr, align 8, !DIAssignID !217
  %2 = alloca [512 x i8], align 16, !DIAssignID !218
    #dbg_assign(i1 poison, !41, !DIExpression(), !218, ptr %2, !DIExpression(), !219)
  %3 = alloca [256 x i8], align 16, !DIAssignID !220
    #dbg_assign(i1 poison, !45, !DIExpression(), !220, ptr %3, !DIExpression(), !219)
  %4 = alloca [64 x i8], align 16, !DIAssignID !221
    #dbg_assign(i1 poison, !70, !DIExpression(), !221, ptr %4, !DIExpression(), !222)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !223
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !224
  %5 = load i1, ptr @sDone, align 4, !dbg !225
  br i1 %5, label %115, label %6, !dbg !227

6:                                                ; preds = %0
  store i1 true, ptr @sDone, align 4, !dbg !228
  %7 = tail call i32 @PortExtras_Dir(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull @sDir, i32 noundef 256) #11, !dbg !229
  %8 = icmp eq i32 %7, 0, !dbg !231
  br i1 %8, label %9, label %47, !dbg !232

9:                                                ; preds = %6
    #dbg_assign(i1 poison, !233, !DIExpression(), !217, ptr %1, !DIExpression(), !239)
  %10 = tail call ptr @getenv(ptr noundef nonnull @.str.15) #11, !dbg !242
    #dbg_value(ptr %10, !237, !DIExpression(), !243)
  %11 = icmp eq ptr %10, null, !dbg !244
  %12 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !245
  br i1 %11, label %41, label %13, !dbg !247

13:                                               ; preds = %9
    #dbg_value(ptr %10, !237, !DIExpression(), !243)
  %14 = load i8, ptr %10, align 1, !dbg !248
  %15 = icmp ne i8 %14, 0, !dbg !249
  %16 = icmp slt i32 %12, 128
  %17 = select i1 %15, i1 %16, i1 false, !dbg !250
  br i1 %17, label %18, label %41, !dbg !250

18:                                               ; preds = %13, %36
  %19 = phi ptr [ %32, %36 ], [ %10, %13 ]
    #dbg_value(ptr %19, !237, !DIExpression(), !243)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !251
  %20 = call i32 @strtol(ptr noundef nonnull %19, ptr noundef nonnull %1, i32 noundef 0) #11, !dbg !252
    #dbg_value(i32 %20, !238, !DIExpression(), !239)
  %21 = load ptr, ptr %1, align 8, !dbg !253
  %22 = icmp eq ptr %21, %19, !dbg !255
  br i1 %22, label %23, label %25, !dbg !256

23:                                               ; preds = %18
    #dbg_value(ptr poison, !237, !DIExpression(), !243)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !257
  %24 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !245
  br label %41

25:                                               ; preds = %18
  %26 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !258
  %27 = sext i32 %26 to i64, !dbg !259
  %28 = getelementptr inbounds i32, ptr @gPortExtraStages, i64 %27, !dbg !259
  store i32 %20, ptr %28, align 4, !dbg !260
  %29 = getelementptr inbounds [64 x i8], ptr @gPortStageNames, i64 %27, !dbg !261
  store i8 0, ptr %29, align 16, !dbg !262
  %30 = add nsw i32 %26, 1, !dbg !263
  store i32 %30, ptr @gPortExtraStageCount, align 4, !dbg !264
    #dbg_value(ptr %21, !237, !DIExpression(), !243)
  br label %31, !dbg !265

31:                                               ; preds = %34, %25
  %32 = phi ptr [ %21, %25 ], [ %35, %34 ], !dbg !239
    #dbg_value(ptr %32, !237, !DIExpression(), !243)
  %33 = load i8, ptr %32, align 1, !dbg !266
  switch i8 %33, label %36 [
    i8 44, label %34
    i8 32, label %34
  ], !dbg !267

34:                                               ; preds = %31, %31
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 1, !dbg !268
    #dbg_value(ptr %35, !237, !DIExpression(), !243)
  br label %31, !dbg !265, !llvm.loop !270

36:                                               ; preds = %31
    #dbg_value(ptr %32, !237, !DIExpression(), !243)
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !257
  %37 = load i8, ptr %32, align 1, !dbg !248
  %38 = icmp ne i8 %37, 0, !dbg !272
  %39 = icmp slt i32 %26, 127
  %40 = and i1 %38, %39, !dbg !273
  br i1 %40, label %18, label %41, !dbg !273

41:                                               ; preds = %36, %13, %9, %23
  %42 = phi i32 [ %24, %23 ], [ %12, %13 ], [ %12, %9 ], [ %30, %36 ], !dbg !245
  %43 = icmp sgt i32 %42, 0, !dbg !274
  br i1 %43, label %44, label %115, !dbg !275

44:                                               ; preds = %41
  %45 = call ptr @__acrt_iob_func(i32 noundef 2) #11, !dbg !276
  %46 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !278
  call void (ptr, ptr, ...) @fprintf(ptr noundef %45, ptr noundef @.str.2, i32 noundef %46) #9, !dbg !279
  br label %115, !dbg !280

47:                                               ; preds = %6
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %2, i64 noundef 512, ptr noundef @.str.3, ptr noundef nonnull @sDir) #9, !dbg !281
  %48 = call ptr @fopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.4) #11, !dbg !282
    #dbg_value(ptr %48, !49, !DIExpression(), !219)
  %49 = icmp eq ptr %48, null
  br i1 %49, label %99, label %50, !dbg !283

50:                                               ; preds = %47
  %51 = call ptr @fgets(ptr noundef nonnull %3, i32 noundef 256, ptr noundef nonnull %48) #11, !dbg !284
  %52 = icmp eq ptr %51, null, !dbg !285
  br i1 %52, label %97, label %53, !dbg !286

53:                                               ; preds = %50, %94
  %54 = load i8, ptr %3, align 16, !dbg !287
  switch i8 %54, label %55 [
    i8 35, label %94
    i8 13, label %94
    i8 10, label %94
    i8 0, label %94
  ], !dbg !289

55:                                               ; preds = %53
  %56 = call ptr @strchr(ptr noundef nonnull %3, i32 noundef 124) #11, !dbg !290
    #dbg_value(ptr %56, !64, !DIExpression(), !291)
  %57 = icmp eq ptr %56, null, !dbg !292
  br i1 %57, label %94, label %58, !dbg !294

58:                                               ; preds = %55
  store i8 0, ptr %56, align 1, !dbg !295
    #dbg_value(ptr %3, !296, !DIExpression(), !302)
  br label %59, !dbg !304

59:                                               ; preds = %62, %58
  %60 = phi ptr [ %3, %58 ], [ %63, %62 ]
    #dbg_value(ptr %60, !296, !DIExpression(), !302)
  %61 = load i8, ptr %60, align 1, !dbg !305
  switch i8 %61, label %64 [
    i8 32, label %62
    i8 9, label %62
  ], !dbg !306

62:                                               ; preds = %59, %59
  %63 = getelementptr inbounds nuw i8, ptr %60, i64 1, !dbg !307
    #dbg_value(ptr %63, !296, !DIExpression(), !302)
  br label %59, !dbg !304, !llvm.loop !309

64:                                               ; preds = %59
  %65 = call i64 @strlen(ptr noundef nonnull %60) #11, !dbg !311
    #dbg_value(!DIArgList(ptr %60, i64 %65), !301, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !302)
  %66 = icmp eq i64 %65, 0, !dbg !312
  br i1 %66, label %75, label %67, !dbg !313

67:                                               ; preds = %64
  %68 = getelementptr inbounds nuw i8, ptr %60, i64 %65, !dbg !314
    #dbg_value(ptr %68, !301, !DIExpression(), !302)
  br label %69, !dbg !315

69:                                               ; preds = %73, %67
  %70 = phi ptr [ %71, %73 ], [ %68, %67 ]
    #dbg_value(ptr %70, !301, !DIExpression(), !302)
  %71 = getelementptr inbounds i8, ptr %70, i64 -1, !dbg !316
  %72 = load i8, ptr %71, align 1, !dbg !316
  switch i8 %72, label %75 [
    i8 32, label %73
    i8 9, label %73
    i8 13, label %73
    i8 10, label %73
  ], !dbg !317

73:                                               ; preds = %69, %69, %69, %69
    #dbg_value(ptr %71, !301, !DIExpression(), !302)
  store i8 0, ptr %71, align 1, !dbg !318
  %74 = icmp ugt ptr %71, %60, !dbg !320
  br i1 %74, label %69, label %75, !dbg !321, !llvm.loop !322

75:                                               ; preds = %69, %73, %64
  br label %76, !dbg !324

76:                                               ; preds = %80, %75
  %77 = phi ptr [ %56, %75 ], [ %78, %80 ]
    #dbg_value(ptr %78, !296, !DIExpression(), !326)
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 1, !dbg !327
  %79 = load i8, ptr %78, align 1, !dbg !327
  switch i8 %79, label %81 [
    i8 32, label %80
    i8 9, label %80
  ], !dbg !324

80:                                               ; preds = %76, %76
  br label %76, !dbg !327

81:                                               ; preds = %76
  %82 = call i64 @strlen(ptr noundef nonnull %78) #11, !dbg !328
    #dbg_value(!DIArgList(ptr %78, i64 %82), !301, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !326)
  %83 = icmp eq i64 %82, 0, !dbg !329
  br i1 %83, label %93, label %84, !dbg !330

84:                                               ; preds = %81
  %85 = add nsw i64 %82, 1, !dbg !331
    #dbg_value(!DIArgList(ptr %77, i64 %85), !301, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !326)
  br label %86, !dbg !332

86:                                               ; preds = %91, %84
  %87 = phi i64 [ %88, %91 ], [ %85, %84 ]
    #dbg_value(!DIArgList(ptr %77, i64 %87), !301, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !326)
  %88 = add nsw i64 %87, -1, !dbg !333
  %89 = getelementptr inbounds i8, ptr %77, i64 %88, !dbg !333
  %90 = load i8, ptr %89, align 1, !dbg !333
  switch i8 %90, label %93 [
    i8 32, label %91
    i8 9, label %91
    i8 13, label %91
    i8 10, label %91
  ], !dbg !334

91:                                               ; preds = %86, %86, %86, %86
    #dbg_value(ptr %89, !301, !DIExpression(), !326)
  store i8 0, ptr %89, align 1, !dbg !335
  %92 = icmp sgt i64 %87, 2, !dbg !336
  br i1 %92, label %86, label %93, !dbg !337, !llvm.loop !338

93:                                               ; preds = %86, %91, %81
  call fastcc void @add_stage(ptr noundef nonnull %60, ptr noundef %78) #9, !dbg !340
  br label %94, !dbg !341

94:                                               ; preds = %55, %53, %53, %53, %53, %93
  %95 = call ptr @fgets(ptr noundef nonnull %3, i32 noundef 256, ptr noundef nonnull %48) #11, !dbg !284
  %96 = icmp eq ptr %95, null, !dbg !285
  br i1 %96, label %97, label %53, !dbg !342

97:                                               ; preds = %94, %50
  %98 = call i32 @fclose(ptr noundef nonnull %48) #11, !dbg !343
  br label %99, !dbg !346

99:                                               ; preds = %47, %97
  %100 = call i32 @PortExtras_Scan(ptr noundef nonnull @sDir, ptr noundef nonnull @.str.5, ptr noundef nonnull @PortStages_Init.found, i32 noundef 128) #11, !dbg !347
    #dbg_value(i32 %100, !67, !DIExpression(), !348)
    #dbg_value(i32 0, !69, !DIExpression(), !348)
  %101 = icmp sgt i32 %100, 0, !dbg !349
  br i1 %101, label %102, label %109, !dbg !350

102:                                              ; preds = %99
  %103 = zext nneg i32 %100 to i64, !dbg !351
  br label %104, !dbg !352

104:                                              ; preds = %102, %104
  %105 = phi i64 [ 0, %102 ], [ %107, %104 ]
    #dbg_value(i64 %105, !69, !DIExpression(), !348)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !353
  %106 = getelementptr inbounds nuw [128 x i8], ptr @PortStages_Init.found, i64 %105, !dbg !354
  call void @PortExtras_NameFromFile(ptr noundef nonnull %106, ptr noundef nonnull %4, i32 noundef 64) #11, !dbg !355
  call fastcc void @add_stage(ptr noundef nonnull %106, ptr noundef %4) #9, !dbg !356
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !357
  %107 = add nuw nsw i64 %105, 1, !dbg !358
    #dbg_value(i64 %107, !69, !DIExpression(), !348)
  %108 = icmp eq i64 %107, %103, !dbg !351
  br i1 %108, label %109, label %104, !dbg !359, !llvm.loop !360

109:                                              ; preds = %104, %99
  %110 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !362
  %111 = icmp sgt i32 %110, 0, !dbg !364
  br i1 %111, label %112, label %115, !dbg !365

112:                                              ; preds = %109
  %113 = call ptr @__acrt_iob_func(i32 noundef 2) #11, !dbg !366
  %114 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !368
  call void (ptr, ptr, ...) @fprintf(ptr noundef %113, ptr noundef @.str.6, i32 noundef %114, ptr noundef nonnull @sDir) #9, !dbg !369
  br label %115, !dbg !370

115:                                              ; preds = %109, %112, %41, %44, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !371
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !371
  ret void, !dbg !372
}

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local i32 @PortExtras_Dir(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #4 !dbg !377 {
  %3 = alloca ptr, align 8, !DIAssignID !386
    #dbg_assign(i1 poison, !384, !DIExpression(), !386, ptr %3, !DIExpression(), !387)
    #dbg_value(ptr %0, !381, !DIExpression(), !387)
    #dbg_value(ptr %1, !382, !DIExpression(), !387)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !388
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !389
  %4 = load ptr, ptr %3, align 8, !dbg !390
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #11, !dbg !391
    #dbg_value(i32 %5, !383, !DIExpression(), !387)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !392
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !393
  ret void, !dbg !394
}

; Function Attrs: noimplicitfloat
declare !dbg !395 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 noundef range(i64 0, 4294967296) %1, ptr noundef nonnull %2, ...) unnamed_addr #4 !dbg !398 {
  %4 = alloca ptr, align 8, !DIAssignID !410
    #dbg_assign(i1 poison, !409, !DIExpression(), !410, ptr %4, !DIExpression(), !411)
    #dbg_value(ptr %0, !405, !DIExpression(), !411)
    #dbg_value(i64 %1, !406, !DIExpression(), !411)
    #dbg_value(ptr %2, !407, !DIExpression(), !411)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !412
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !413
  %5 = load ptr, ptr %4, align 8, !dbg !414
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #11, !dbg !415
    #dbg_value(i32 %6, !408, !DIExpression(), !411)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !416
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !417
  ret void, !dbg !418
}

; Function Attrs: noimplicitfloat
declare !dbg !419 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @add_stage(ptr noundef %0, ptr noundef nonnull %1) unnamed_addr #2 !dbg !432 {
  %3 = alloca [512 x i8], align 16, !DIAssignID !444
    #dbg_assign(i1 poison, !440, !DIExpression(), !444, ptr %3, !DIExpression(), !445)
    #dbg_value(ptr %0, !436, !DIExpression(), !446)
    #dbg_value(ptr %1, !437, !DIExpression(), !446)
  %4 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !447
  %5 = icmp sgt i32 %4, 127, !dbg !449
  br i1 %5, label %8, label %6, !dbg !450

6:                                                ; preds = %2
    #dbg_value(i32 0, !439, !DIExpression(), !446)
  %7 = icmp sgt i32 %4, 0, !dbg !451
  br i1 %7, label %15, label %20, !dbg !454

8:                                                ; preds = %2
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #11, !dbg !455
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef @.str.16, i32 noundef 128) #9, !dbg !457
  br label %54, !dbg !458

10:                                               ; preds = %15
  %11 = add nuw nsw i64 %16, 1, !dbg !459
    #dbg_value(i64 %11, !439, !DIExpression(), !446)
  %12 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !460
  %13 = sext i32 %12 to i64, !dbg !461
  %14 = icmp slt i64 %11, %13, !dbg !461
  br i1 %14, label %15, label %20, !dbg !462, !llvm.loop !463

15:                                               ; preds = %6, %10
  %16 = phi i64 [ %11, %10 ], [ 0, %6 ]
    #dbg_value(i64 %16, !439, !DIExpression(), !446)
  %17 = getelementptr inbounds nuw [128 x i8], ptr @sFiles, i64 %16, !dbg !466
  %18 = tail call i32 @strcmp(ptr noundef nonnull %17, ptr noundef %0) #11, !dbg !469
  %19 = icmp eq i32 %18, 0, !dbg !470
    #dbg_value(i64 %16, !439, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !446)
  br i1 %19, label %54, label %10, !dbg !471

20:                                               ; preds = %10, %6
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !472
    #dbg_value(i32 0, !443, !DIExpression(), !445)
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 512, ptr noundef @.str.17, ptr noundef nonnull @sDir, ptr noundef %0) #9, !dbg !473
  %21 = call ptr @fopen(ptr noundef nonnull %3, ptr noundef nonnull @.str.4) #11, !dbg !474
    #dbg_value(ptr %21, !442, !DIExpression(), !445)
  %22 = icmp eq ptr %21, null, !dbg !475
  br i1 %22, label %28, label %23, !dbg !477

23:                                               ; preds = %20
  %24 = call i32 @fseek(ptr noundef nonnull %21, i32 noundef 0, i32 noundef 2) #11, !dbg !478
  %25 = call i32 @ftell(ptr noundef nonnull %21) #11, !dbg !480
    #dbg_value(i32 %25, !443, !DIExpression(), !445)
  %26 = call i32 @fclose(ptr noundef nonnull %21) #11, !dbg !481
  %27 = icmp slt i32 %25, 67108865, !dbg !482
  br i1 %27, label %28, label %33, !dbg !484

28:                                               ; preds = %20, %23
  %29 = phi i32 [ %25, %23 ], [ 0, %20 ]
  %30 = load i32, ptr @sLargest, align 4, !dbg !485
  %31 = icmp sgt i32 %29, %30, !dbg !487
  br i1 %31, label %32, label %35, !dbg !488

32:                                               ; preds = %28
  store i32 %29, ptr @sLargest, align 4, !dbg !489
  br label %35, !dbg !491

33:                                               ; preds = %23
  %34 = call ptr @__acrt_iob_func(i32 noundef 2) #11, !dbg !492
  call void (ptr, ptr, ...) @fprintf(ptr noundef %34, ptr noundef @.str.18, ptr noundef %0, i32 noundef %25, i32 noundef 67108864) #9, !dbg !494
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !495
  br label %54

35:                                               ; preds = %28, %32
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !495
  %36 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !496
    #dbg_value(i32 %36, !439, !DIExpression(), !446)
  %37 = sext i32 %36 to i64, !dbg !497
  %38 = getelementptr inbounds [128 x i8], ptr @sFiles, i64 %37, !dbg !497
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %38, i64 noundef 128, ptr noundef @.str.8, ptr noundef %0) #9, !dbg !498
  %39 = add nsw i32 %36, 42, !dbg !499
    #dbg_value(i32 %39, !438, !DIExpression(), !446)
  %40 = getelementptr inbounds [64 x i8], ptr @gPortStageNames, i64 %37, !dbg !500
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %40, i64 noundef 64, ptr noundef @.str.8, ptr noundef nonnull %1) #9, !dbg !501
  %41 = getelementptr inbounds i32, ptr @gPortExtraStages, i64 %37, !dbg !502
  store i32 %39, ptr %41, align 4, !dbg !503
  %42 = load i32, ptr @sAliasCount, align 4, !dbg !504
  %43 = sext i32 %42 to i64, !dbg !505
  %44 = getelementptr inbounds %struct.StageAlias, ptr @sAliases, i64 %43, !dbg !505
  %45 = add nsw i32 %36, 70000, !dbg !506
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %44, i64 noundef 48, ptr noundef @.str.19, i32 noundef %45) #9, !dbg !507
  %46 = load i32, ptr @sAliasCount, align 4, !dbg !508
  %47 = sext i32 %46 to i64, !dbg !509
  %48 = getelementptr inbounds %struct.StageAlias, ptr @sAliases, i64 %47, !dbg !509
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 48, !dbg !510
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %49, i64 noundef 192, ptr noundef @.str.17, ptr noundef nonnull @sDir, ptr noundef %0) #9, !dbg !511
  %50 = load i32, ptr @sAliasCount, align 4, !dbg !512
  %51 = add nsw i32 %50, 1, !dbg !513
  store i32 %51, ptr @sAliasCount, align 4, !dbg !514
  %52 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !515
  %53 = add nsw i32 %52, 1, !dbg !516
  store i32 %53, ptr @gPortExtraStageCount, align 4, !dbg !517
  br label %54, !dbg !518

54:                                               ; preds = %15, %33, %35, %8
  ret void, !dbg !519
}

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !523 dso_local i32 @PortExtras_Scan(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local void @PortExtras_NameFromFile(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @PortStages_Count() local_unnamed_addr #5 !dbg !531 {
  %1 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !534
  ret i32 %1, !dbg !535
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @PortStages_Name(i32 noundef %0) local_unnamed_addr #5 !dbg !536 {
    #dbg_value(i32 %0, !540, !DIExpression(), !541)
  %2 = icmp sgt i32 %0, -1, !dbg !542
  %3 = load i32, ptr @gPortExtraStageCount, align 4
  %4 = icmp slt i32 %0, %3
  %5 = select i1 %2, i1 %4, i1 false, !dbg !544
  %6 = zext nneg i32 %0 to i64, !dbg !544
  %7 = getelementptr inbounds nuw [64 x i8], ptr @gPortStageNames, i64 %6, !dbg !544
  %8 = select i1 %5, ptr %7, ptr @.str.7, !dbg !544
  ret ptr %8, !dbg !545
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortStages_Find(ptr noundef %0) local_unnamed_addr #2 !dbg !546 {
    #dbg_value(ptr %0, !550, !DIExpression(), !552)
    #dbg_value(i32 0, !551, !DIExpression(), !552)
  %2 = icmp ne ptr %0, null
  %3 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !553
  %4 = icmp sgt i32 %3, 0, !dbg !553
  %5 = select i1 %2, i1 %4, i1 false, !dbg !553
  br i1 %5, label %11, label %19, !dbg !556

6:                                                ; preds = %11
  %7 = add nuw nsw i64 %12, 1, !dbg !557
    #dbg_value(i64 %7, !551, !DIExpression(), !552)
  %8 = load i32, ptr @gPortExtraStageCount, align 4, !dbg !558
  %9 = sext i32 %8 to i64, !dbg !558
  %10 = icmp slt i64 %7, %9, !dbg !558
  br i1 %10, label %11, label %19, !dbg !559, !llvm.loop !560

11:                                               ; preds = %1, %6
  %12 = phi i64 [ %7, %6 ], [ 0, %1 ]
    #dbg_value(i64 %12, !551, !DIExpression(), !552)
  %13 = getelementptr inbounds nuw [64 x i8], ptr @gPortStageNames, i64 %12, !dbg !563
  %14 = tail call i32 @strcmp(ptr noundef nonnull %13, ptr noundef nonnull %0) #11, !dbg !566
  %15 = icmp eq i32 %14, 0, !dbg !567
    #dbg_value(i64 %12, !551, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !552)
  br i1 %15, label %16, label %6, !dbg !568

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i32, ptr @gPortExtraStages, i64 %12, !dbg !569
  %18 = load i32, ptr %17, align 4, !dbg !571
  br label %19, !dbg !572

19:                                               ; preds = %6, %1, %16
  %20 = phi i32 [ %18, %16 ], [ -1, %1 ], [ -1, %6 ], !dbg !552
  ret i32 %20, !dbg !573
}

; Function Attrs: noimplicitfloat
declare !dbg !574 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PortStages_Alias(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !577 {
    #dbg_value(ptr %0, !581, !DIExpression(), !585)
    #dbg_value(ptr %1, !582, !DIExpression(), !585)
    #dbg_value(i32 %2, !583, !DIExpression(), !585)
    #dbg_value(i32 0, !584, !DIExpression(), !585)
  %4 = load i32, ptr @sAliasCount, align 4, !dbg !586
  %5 = icmp sgt i32 %4, 0, !dbg !589
  br i1 %5, label %6, label %36, !dbg !590

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %8, !dbg !590

8:                                                ; preds = %6, %31
  %9 = phi i64 [ 0, %6 ], [ %32, %31 ]
    #dbg_value(i64 %9, !584, !DIExpression(), !585)
  %10 = getelementptr inbounds nuw %struct.StageAlias, ptr @sAliases, i64 %9, !dbg !591
  %11 = tail call i32 @strcmp(ptr noundef nonnull %10, ptr noundef %0) #11, !dbg !594
  %12 = icmp eq i32 %11, 0, !dbg !595
  br i1 %12, label %28, label %13, !dbg !596

13:                                               ; preds = %8
    #dbg_value(ptr %10, !597, !DIExpression(), !601)
    #dbg_value(ptr %0, !600, !DIExpression(), !601)
  %14 = tail call i32 @strncmp(ptr noundef nonnull %10, ptr noundef nonnull @.str.10, i64 noundef 8) #11, !dbg !603
  %15 = icmp eq i32 %14, 0, !dbg !605
  br i1 %15, label %16, label %31, !dbg !606

16:                                               ; preds = %13
  %17 = load i8, ptr %0, align 1, !dbg !607
  %18 = icmp eq i8 %17, 47, !dbg !609
  br i1 %18, label %22, label %19, !dbg !610

19:                                               ; preds = %16
  %20 = tail call i32 @strncmp(ptr noundef nonnull %0, ptr noundef nonnull @.str.20, i64 noundef 8) #11, !dbg !611
  %21 = icmp eq i32 %20, 0, !dbg !612
  br i1 %21, label %22, label %31, !dbg !613

22:                                               ; preds = %19, %16
  %23 = phi i64 [ 7, %16 ], [ 8, %19 ]
  %24 = phi ptr [ %0, %16 ], [ %7, %19 ]
  %25 = getelementptr inbounds nuw i8, ptr %10, i64 %23, !dbg !601
  %26 = tail call i32 @strcmp(ptr noundef nonnull %25, ptr noundef nonnull %24) #11, !dbg !601
  %27 = icmp eq i32 %26, 0, !dbg !601
  br i1 %27, label %28, label %31, !dbg !614

28:                                               ; preds = %22, %8
  %29 = zext i32 %2 to i64, !dbg !615
  %30 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !617
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %29, ptr noundef @.str.8, ptr noundef nonnull %30) #9, !dbg !618
  br label %36, !dbg !619

31:                                               ; preds = %19, %13, %22
  %32 = add nuw nsw i64 %9, 1, !dbg !620
    #dbg_value(i64 %32, !584, !DIExpression(), !585)
  %33 = load i32, ptr @sAliasCount, align 4, !dbg !586
  %34 = sext i32 %33 to i64, !dbg !621
  %35 = icmp slt i64 %32, %34, !dbg !621
  br i1 %35, label %8, label %36, !dbg !622, !llvm.loop !623

36:                                               ; preds = %31, %3, %28
  %37 = phi i32 [ 1, %28 ], [ 0, %3 ], [ 0, %31 ], !dbg !585
  ret i32 %37, !dbg !626
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 7124992, 67110912) i32 @Port_StageBufSize() local_unnamed_addr #2 !dbg !627 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.9) #11, !dbg !631
    #dbg_value(ptr %1, !629, !DIExpression(), !632)
    #dbg_value(i32 7124992, !630, !DIExpression(), !632)
  tail call void @PortStages_Init() #9, !dbg !633
  %2 = icmp eq ptr %1, null, !dbg !634
  br i1 %2, label %6, label %3, !dbg !636

3:                                                ; preds = %0
  %4 = tail call i32 @strtol(ptr noundef nonnull %1, ptr noundef null, i32 noundef 0) #11, !dbg !637
    #dbg_value(i32 %4, !630, !DIExpression(), !632)
  %5 = tail call i32 @llvm.smax.i32(i32 %4, i32 7124992), !dbg !639
  br label %12, !dbg !641

6:                                                ; preds = %0
  %7 = tail call i32 @Port_NetSession() #11, !dbg !642
  %8 = icmp eq i32 %7, 0, !dbg !644
  br i1 %8, label %9, label %12, !dbg !645

9:                                                ; preds = %6
  %10 = load i32, ptr @sLargest, align 4, !dbg !646
  %11 = tail call i32 @llvm.smax.i32(i32 %10, i32 7124992), !dbg !647
  br label %12, !dbg !647

12:                                               ; preds = %9, %6, %3
  %13 = phi i32 [ %5, %3 ], [ 7124992, %6 ], [ %11, %9 ], !dbg !632
    #dbg_value(i32 %13, !630, !DIExpression(), !632)
    #dbg_value(i32 %13, !630, !DIExpression(), !632)
  %14 = tail call i32 @llvm.umin.i32(i32 %13, i32 67108864), !dbg !648
    #dbg_value(i32 %14, !630, !DIExpression(), !632)
  %15 = add nuw nsw i32 %14, 2047, !dbg !650
  %16 = and i32 %15, 268433408, !dbg !651
  ret i32 %16, !dbg !652
}

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !657 dso_local i32 @strtol(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !662 dso_local i32 @Port_NetSession() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StageFits(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !663 {
  %3 = alloca i32, align 4, !DIAssignID !670
    #dbg_assign(i1 poison, !669, !DIExpression(), !670, ptr %3, !DIExpression(), !671)
    #dbg_value(ptr %0, !667, !DIExpression(), !671)
    #dbg_value(i32 %1, !668, !DIExpression(), !671)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !672
  store i32 -1, ptr %3, align 4, !dbg !673, !DIAssignID !674
    #dbg_assign(i32 -1, !669, !DIExpression(), !674, ptr %3, !DIExpression(), !671)
  %4 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull @.str.10, i64 noundef 8) #11, !dbg !675
  %5 = icmp eq i32 %4, 0, !dbg !677
  br i1 %5, label %6, label %31, !dbg !678

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !679
  %8 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef nonnull %7, ptr poison, ptr noundef nonnull %3) #9, !dbg !680
  %9 = icmp eq i32 %8, 1, !dbg !681
  %10 = load i32, ptr %3, align 4
  %11 = icmp sgt i32 %10, 69999
  %12 = select i1 %9, i1 %11, i1 false, !dbg !682
  br i1 %12, label %13, label %31, !dbg !682

13:                                               ; preds = %6
  %14 = call ptr @getenv(ptr noundef nonnull @.str.9) #11, !dbg !683
    #dbg_value(ptr %14, !629, !DIExpression(), !686)
    #dbg_value(i32 7124992, !630, !DIExpression(), !686)
  call void @PortStages_Init() #9, !dbg !687
  %15 = icmp eq ptr %14, null, !dbg !688
  br i1 %15, label %19, label %16, !dbg !689

16:                                               ; preds = %13
  %17 = call i32 @strtol(ptr noundef nonnull %14, ptr noundef null, i32 noundef 0) #11, !dbg !690
    #dbg_value(i32 %17, !630, !DIExpression(), !686)
  %18 = call i32 @llvm.smax.i32(i32 %17, i32 7124992), !dbg !691
  br label %25, !dbg !692

19:                                               ; preds = %13
  %20 = call i32 @Port_NetSession() #11, !dbg !693
  %21 = icmp eq i32 %20, 0, !dbg !694
  br i1 %21, label %22, label %25, !dbg !695

22:                                               ; preds = %19
  %23 = load i32, ptr @sLargest, align 4, !dbg !696
  %24 = call i32 @llvm.smax.i32(i32 %23, i32 7124992), !dbg !697
  br label %25, !dbg !697

25:                                               ; preds = %16, %19, %22
  %26 = phi i32 [ %18, %16 ], [ 7124992, %19 ], [ %24, %22 ], !dbg !686
    #dbg_value(i32 %26, !630, !DIExpression(), !686)
    #dbg_value(i32 %26, !630, !DIExpression(), !686)
  %27 = call i32 @llvm.umin.i32(i32 %26, i32 67108864), !dbg !698
    #dbg_value(i32 %27, !630, !DIExpression(), !686)
  %28 = add nuw nsw i32 %27, 2047, !dbg !699
  %29 = and i32 %28, 268433408, !dbg !700
  %30 = icmp sle i32 %1, %29, !dbg !701
  br label %63, !dbg !702

31:                                               ; preds = %6, %2
  %32 = call i32 @strncmp(ptr noundef %0, ptr noundef nonnull @.str.12, i64 noundef 8) #11, !dbg !703
  %33 = icmp eq i32 %32, 0, !dbg !705
  br i1 %33, label %34, label %63, !dbg !706

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !707
  %36 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef nonnull %35, ptr poison, ptr noundef nonnull %3) #9, !dbg !708
  %37 = icmp eq i32 %36, 1, !dbg !709
  br i1 %37, label %38, label %63, !dbg !710

38:                                               ; preds = %34
  %39 = load i32, ptr %3, align 4, !dbg !711
  %40 = add i32 %39, -368, !dbg !713
  %41 = icmp ult i32 %40, 35, !dbg !713
  %42 = add i32 %39, -407
  %43 = icmp ult i32 %42, 35
  %44 = or i1 %41, %43, !dbg !713
  br i1 %44, label %45, label %63, !dbg !713

45:                                               ; preds = %38
  %46 = call ptr @getenv(ptr noundef nonnull @.str.9) #11, !dbg !714
    #dbg_value(ptr %46, !629, !DIExpression(), !717)
    #dbg_value(i32 7124992, !630, !DIExpression(), !717)
  call void @PortStages_Init() #9, !dbg !718
  %47 = icmp eq ptr %46, null, !dbg !719
  br i1 %47, label %51, label %48, !dbg !720

48:                                               ; preds = %45
  %49 = call i32 @strtol(ptr noundef nonnull %46, ptr noundef null, i32 noundef 0) #11, !dbg !721
    #dbg_value(i32 %49, !630, !DIExpression(), !717)
  %50 = call i32 @llvm.smax.i32(i32 %49, i32 7124992), !dbg !722
  br label %57, !dbg !723

51:                                               ; preds = %45
  %52 = call i32 @Port_NetSession() #11, !dbg !724
  %53 = icmp eq i32 %52, 0, !dbg !725
  br i1 %53, label %54, label %57, !dbg !726

54:                                               ; preds = %51
  %55 = load i32, ptr @sLargest, align 4, !dbg !727
  %56 = call i32 @llvm.smax.i32(i32 %55, i32 7124992), !dbg !728
  br label %57, !dbg !728

57:                                               ; preds = %48, %51, %54
  %58 = phi i32 [ %50, %48 ], [ 7124992, %51 ], [ %56, %54 ], !dbg !717
    #dbg_value(i32 %58, !630, !DIExpression(), !717)
    #dbg_value(i32 %58, !630, !DIExpression(), !717)
  %59 = call i32 @llvm.umin.i32(i32 %58, i32 67108864), !dbg !729
    #dbg_value(i32 %59, !630, !DIExpression(), !717)
  %60 = add nuw nsw i32 %59, 2047, !dbg !730
  %61 = and i32 %60, 268433408, !dbg !731
  %62 = icmp sle i32 %1, %61, !dbg !732
  br label %63, !dbg !733

63:                                               ; preds = %38, %31, %34, %57, %25
  %64 = phi i1 [ %30, %25 ], [ true, %31 ], [ %62, %57 ], [ true, %34 ], [ true, %38 ]
  %65 = zext i1 %64 to i32, !dbg !671
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !734
  ret i32 %65, !dbg !735
}

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local i32 @strncmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @sscanf(ptr noundef %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #4 !dbg !739 {
  %3 = alloca ptr, align 8, !DIAssignID !747
    #dbg_assign(i1 poison, !746, !DIExpression(), !747, ptr %3, !DIExpression(), !748)
    #dbg_value(ptr %0, !743, !DIExpression(), !748)
    #dbg_value(ptr @.str.11, !744, !DIExpression(), !748)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !749
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !750
  %4 = load ptr, ptr %3, align 8, !dbg !751
  %5 = call i32 @__mingw_vsscanf(ptr noundef %0, ptr noundef nonnull @.str.11, ptr noundef %4) #11, !dbg !752
    #dbg_value(i32 %5, !745, !DIExpression(), !748)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !753
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !754
  ret i32 %5, !dbg !755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_TestStage() local_unnamed_addr #2 !dbg !756 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.13) #11, !dbg !759
    #dbg_value(ptr %1, !758, !DIExpression(), !760)
  %2 = icmp eq ptr %1, null, !dbg !761
  br i1 %2, label %5, label %3, !dbg !762

3:                                                ; preds = %0
  %4 = tail call i32 @strtol(ptr noundef nonnull %1, ptr noundef null, i32 noundef 0) #11, !dbg !763
  br label %5, !dbg !764

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ -1, %0 ], !dbg !765
  ret i32 %6, !dbg !766
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_TestScreen() local_unnamed_addr #2 !dbg !767 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.14) #11, !dbg !770
    #dbg_value(ptr %1, !769, !DIExpression(), !771)
  %2 = icmp eq ptr %1, null, !dbg !772
  br i1 %2, label %5, label %3, !dbg !773

3:                                                ; preds = %0
  %4 = tail call i32 @strtol(ptr noundef nonnull %1, ptr noundef null, i32 noundef 0) #11, !dbg !774
  br label %5, !dbg !775

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ -1, %0 ], !dbg !776
  ret i32 %6, !dbg !777
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #6

; Function Attrs: noimplicitfloat nounwind
declare !dbg !778 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #6

; Function Attrs: noimplicitfloat
declare !dbg !784 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !787 dso_local i64 @strlen(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !790 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !793 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !796 dso_local i32 @__mingw_vsscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #8

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #7 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!179, !180, !181, !182, !183, !184, !185}
!llvm.ident = !{!186}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortExtraStageCount", scope: !2, file: !10, line: 13, type: !6, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !7, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_stages.c", directory: "/src")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !{!8, !15, !20, !25, !30, !35, !80, !85, !90, !95, !97, !102, !107, !109, !111, !116, !121, !0, !125, !129, !143, !145, !147, !150, !152, !157, !162, !167, !172, !174, !176}
!8 = !DIGlobalVariableExpression(var: !9, expr: !DIExpression())
!9 = distinct !DIGlobalVariable(scope: null, file: !10, line: 159, type: !11, isLocal: true, isDefinition: true)
!10 = !DIFile(filename: "port/src/plat_stages.c", directory: "/src")
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 56, elements: !13)
!12 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!13 = !{!14}
!14 = !DISubrange(count: 7)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(scope: null, file: !10, line: 159, type: !17, isLocal: true, isDefinition: true)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 88, elements: !18)
!18 = !{!19}
!19 = !DISubrange(count: 11)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !10, line: 162, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 464, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 58)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !10, line: 167, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 96, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 12)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !10, line: 168, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 24, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 3)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "found", scope: !37, file: !10, line: 186, type: !77, isLocal: true, isDefinition: true)
!37 = distinct !DISubprogram(name: "PortStages_Init", scope: !10, file: !10, line: 150, type: !38, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !40, keyInstructions: true)
!38 = !DISubroutineType(types: !39)
!39 = !{null}
!40 = !{!41, !45, !49, !64, !66, !67, !69, !70}
!41 = !DILocalVariable(name: "path", scope: !37, file: !10, line: 151, type: !42)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 4096, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 512)
!45 = !DILocalVariable(name: "line", scope: !37, file: !10, line: 152, type: !46)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 2048, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 256)
!49 = !DILocalVariable(name: "fp", scope: !37, file: !10, line: 153, type: !50)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !52, line: 34, baseType: !53)
!52 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !52, line: 24, size: 384, align: 64, elements: !54)
!54 = !{!55, !57, !58, !59, !60, !61, !62, !63}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !53, file: !52, line: 25, baseType: !56, size: 64)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !53, file: !52, line: 26, baseType: !6, size: 32, offset: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !53, file: !52, line: 27, baseType: !56, size: 64, offset: 128)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !53, file: !52, line: 28, baseType: !6, size: 32, offset: 192)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !53, file: !52, line: 29, baseType: !6, size: 32, offset: 224)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !53, file: !52, line: 30, baseType: !6, size: 32, offset: 256)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !53, file: !52, line: 31, baseType: !6, size: 32, offset: 288)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !53, file: !52, line: 32, baseType: !56, size: 64, offset: 320)
!64 = !DILocalVariable(name: "bar", scope: !65, file: !10, line: 170, type: !56)
!65 = distinct !DILexicalBlock(scope: !37, file: !10, line: 169, column: 79)
!66 = !DILocalVariable(name: "file", scope: !65, file: !10, line: 170, type: !56)
!67 = !DILocalVariable(name: "n", scope: !68, file: !10, line: 187, type: !6)
!68 = distinct !DILexicalBlock(scope: !37, file: !10, line: 185, column: 5)
!69 = !DILocalVariable(name: "k", scope: !68, file: !10, line: 187, type: !6)
!70 = !DILocalVariable(name: "name", scope: !71, file: !10, line: 189, type: !74)
!71 = distinct !DILexicalBlock(scope: !72, file: !10, line: 188, column: 33)
!72 = distinct !DILexicalBlock(scope: !73, file: !10, line: 188, column: 9)
!73 = distinct !DILexicalBlock(scope: !68, file: !10, line: 188, column: 9)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 512, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 64)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 131072, elements: !78)
!78 = !{!79, !79}
!79 = !DISubrange(count: 128)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !10, line: 187, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 40, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 5)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !10, line: 195, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 248, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 31)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !10, line: 205, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 8, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 1)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !10, line: 237, type: !32, isLocal: true, isDefinition: true)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !10, line: 246, type: !99, isLocal: true, isDefinition: true)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 112, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 14)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !10, line: 268, type: !104, isLocal: true, isDefinition: true)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 72, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 9)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !10, line: 268, type: !32, isLocal: true, isDefinition: true)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !10, line: 271, type: !104, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !10, line: 284, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 120, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 15)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !10, line: 291, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 16)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(name: "gPortStageNames", scope: !2, file: !10, line: 12, type: !123, isLocal: false, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 65536, elements: !124)
!124 = !{!79, !76}
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(name: "gPortExtraStages", scope: !2, file: !10, line: 14, type: !127, isLocal: false, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 4096, elements: !128)
!128 = !{!79}
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(name: "sAliases", scope: !2, file: !10, line: 34, type: !131, isLocal: true, isDefinition: true)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 491520, elements: !47)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "StageAlias", file: !10, line: 32, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StageAlias", file: !10, line: 29, size: 1920, elements: !134)
!134 = !{!135, !139}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "rel", scope: !133, file: !10, line: 30, baseType: !136, size: 384)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 384, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 48)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !133, file: !10, line: 31, baseType: !140, size: 1536, offset: 384)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 1536, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 192)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(name: "sAliasCount", scope: !2, file: !10, line: 35, type: !6, isLocal: true, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(name: "sDone", scope: !2, file: !10, line: 36, type: !6, isLocal: true, isDefinition: true)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(name: "sLargest", scope: !2, file: !10, line: 37, type: !149, isLocal: true, isDefinition: true)
!149 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "sDir", scope: !2, file: !10, line: 47, type: !46, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !10, line: 132, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 136, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 17)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !10, line: 83, type: !159, isLocal: true, isDefinition: true)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 480, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 60)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !10, line: 96, type: !164, isLocal: true, isDefinition: true)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 48, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 6)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !10, line: 104, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 640, elements: !170)
!170 = !{!171}
!171 = !DISubrange(count: 80)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !10, line: 122, type: !154, isLocal: true, isDefinition: true)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(name: "sFiles", scope: !2, file: !10, line: 48, type: !77, isLocal: true, isDefinition: true)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(scope: null, file: !10, line: 219, type: !104, isLocal: true, isDefinition: true)
!178 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!179 = !{i32 7, !"Dwarf Version", i32 4}
!180 = !{i32 2, !"Debug Info Version", i32 3}
!181 = !{i32 1, !"wchar_size", i32 2}
!182 = !{i32 8, !"PIC Level", i32 2}
!183 = !{i32 7, !"uwtable", i32 2}
!184 = !{i32 1, !"MaxTLSAlign", i32 65536}
!185 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!186 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!187 = distinct !DISubprogram(name: "Port_IsAddedStage", scope: !10, file: !10, line: 18, type: !188, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !190, keyInstructions: true)
!188 = !DISubroutineType(types: !189)
!189 = !{!6, !6}
!190 = !{!191, !192}
!191 = !DILocalVariable(name: "id", arg: 1, scope: !187, file: !10, line: 18, type: !6)
!192 = !DILocalVariable(name: "i", scope: !187, file: !10, line: 19, type: !6)
!193 = !DILocation(line: 0, scope: !187)
!194 = !DILocation(line: 21, column: 19, scope: !195, atomGroup: 29, atomRank: 1)
!195 = distinct !DILexicalBlock(scope: !196, file: !10, line: 21, column: 5)
!196 = distinct !DILexicalBlock(scope: !187, file: !10, line: 21, column: 5)
!197 = !DILocation(line: 21, column: 5, scope: !196, atomGroup: 30, atomRank: 1)
!198 = !DILocation(line: 21, column: 19, scope: !195, atomGroup: 2, atomRank: 1)
!199 = !DILocation(line: 21, column: 5, scope: !196)
!200 = !DILocation(line: 21, column: 44, scope: !195, atomGroup: 6, atomRank: 2)
!201 = !DILocation(line: 21, column: 5, scope: !196, atomGroup: 3, atomRank: 1)
!202 = distinct !{!202, !199, !203}
!203 = !DILocation(line: 25, column: 5, scope: !196)
!204 = !DILocation(line: 22, column: 13, scope: !205)
!205 = distinct !DILexicalBlock(scope: !206, file: !10, line: 22, column: 13)
!206 = distinct !DILexicalBlock(scope: !195, file: !10, line: 21, column: 48)
!207 = !DILocation(line: 22, column: 33, scope: !205, atomGroup: 4, atomRank: 2)
!208 = !DILocation(line: 22, column: 33, scope: !205, atomGroup: 4, atomRank: 1)
!209 = !DILocation(line: 27, column: 1, scope: !187, atomGroup: 9, atomRank: 1)
!210 = distinct !DISubprogram(name: "PortStages_Dir", scope: !10, file: !10, line: 56, type: !211, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!211 = !DISubroutineType(types: !212)
!212 = !{!213}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 64)
!214 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!215 = !DILocation(line: 57, column: 5, scope: !210)
!216 = !DILocation(line: 58, column: 5, scope: !210, atomGroup: 1, atomRank: 1)
!217 = distinct !DIAssignID()
!218 = distinct !DIAssignID()
!219 = !DILocation(line: 0, scope: !37)
!220 = distinct !DIAssignID()
!221 = distinct !DIAssignID()
!222 = !DILocation(line: 0, scope: !71)
!223 = !DILocation(line: 151, column: 5, scope: !37)
!224 = !DILocation(line: 152, column: 5, scope: !37)
!225 = !DILocation(line: 155, column: 9, scope: !226)
!226 = distinct !DILexicalBlock(scope: !37, file: !10, line: 155, column: 9)
!227 = !DILocation(line: 155, column: 9, scope: !226, atomGroup: 1, atomRank: 1)
!228 = !DILocation(line: 158, column: 11, scope: !37, atomGroup: 3, atomRank: 1)
!229 = !DILocation(line: 159, column: 10, scope: !230)
!230 = distinct !DILexicalBlock(scope: !37, file: !10, line: 159, column: 9)
!231 = !DILocation(line: 159, column: 10, scope: !230, atomGroup: 4, atomRank: 2)
!232 = !DILocation(line: 159, column: 9, scope: !230, atomGroup: 4, atomRank: 1)
!233 = !DILocalVariable(name: "end", scope: !234, file: !10, line: 135, type: !56)
!234 = distinct !DILexicalBlock(scope: !235, file: !10, line: 134, column: 74)
!235 = distinct !DISubprogram(name: "from_env", scope: !10, file: !10, line: 131, type: !38, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !236, keyInstructions: true)
!236 = !{!237, !233, !238}
!237 = !DILocalVariable(name: "p", scope: !235, file: !10, line: 132, type: !213)
!238 = !DILocalVariable(name: "id", scope: !234, file: !10, line: 136, type: !149)
!239 = !DILocation(line: 0, scope: !234, inlinedAt: !240)
!240 = distinct !DILocation(line: 160, column: 9, scope: !241)
!241 = distinct !DILexicalBlock(scope: !230, file: !10, line: 159, column: 70)
!242 = !DILocation(line: 132, column: 21, scope: !235, inlinedAt: !240, atomGroup: 1, atomRank: 2)
!243 = !DILocation(line: 0, scope: !235, inlinedAt: !240)
!244 = !DILocation(line: 134, column: 14, scope: !235, inlinedAt: !240, atomGroup: 31, atomRank: 2)
!245 = !DILocation(line: 161, column: 13, scope: !246)
!246 = distinct !DILexicalBlock(scope: !241, file: !10, line: 161, column: 13)
!247 = !DILocation(line: 134, column: 29, scope: !235, inlinedAt: !240, atomGroup: 31, atomRank: 1)
!248 = !DILocation(line: 134, column: 32, scope: !235, inlinedAt: !240)
!249 = !DILocation(line: 134, column: 35, scope: !235, inlinedAt: !240, atomGroup: 39, atomRank: 2)
!250 = !DILocation(line: 134, column: 43, scope: !235, inlinedAt: !240, atomGroup: 39, atomRank: 1)
!251 = !DILocation(line: 135, column: 9, scope: !234, inlinedAt: !240)
!252 = !DILocation(line: 136, column: 19, scope: !234, inlinedAt: !240, atomGroup: 5, atomRank: 2)
!253 = !DILocation(line: 137, column: 13, scope: !254, inlinedAt: !240)
!254 = distinct !DILexicalBlock(scope: !234, file: !10, line: 137, column: 13)
!255 = !DILocation(line: 137, column: 17, scope: !254, inlinedAt: !240, atomGroup: 6, atomRank: 2)
!256 = !DILocation(line: 137, column: 17, scope: !254, inlinedAt: !240, atomGroup: 6, atomRank: 1)
!257 = !DILocation(line: 147, column: 5, scope: !235, inlinedAt: !240)
!258 = !DILocation(line: 140, column: 26, scope: !234, inlinedAt: !240)
!259 = !DILocation(line: 140, column: 9, scope: !234, inlinedAt: !240)
!260 = !DILocation(line: 140, column: 48, scope: !234, inlinedAt: !240, atomGroup: 8, atomRank: 1)
!261 = !DILocation(line: 141, column: 9, scope: !234, inlinedAt: !240)
!262 = !DILocation(line: 141, column: 50, scope: !234, inlinedAt: !240, atomGroup: 9, atomRank: 1)
!263 = !DILocation(line: 142, column: 29, scope: !234, inlinedAt: !240, atomGroup: 10, atomRank: 2)
!264 = !DILocation(line: 142, column: 29, scope: !234, inlinedAt: !240, atomGroup: 10, atomRank: 1)
!265 = !DILocation(line: 144, column: 9, scope: !234, inlinedAt: !240)
!266 = !DILocation(line: 144, column: 16, scope: !234, inlinedAt: !240)
!267 = !DILocation(line: 144, column: 26, scope: !234, inlinedAt: !240, atomGroup: 12, atomRank: 1)
!268 = !DILocation(line: 145, column: 14, scope: !269, inlinedAt: !240, atomGroup: 14, atomRank: 2)
!269 = distinct !DILexicalBlock(scope: !234, file: !10, line: 144, column: 40)
!270 = distinct !{!270, !265, !271}
!271 = !DILocation(line: 146, column: 9, scope: !234, inlinedAt: !240)
!272 = !DILocation(line: 134, column: 35, scope: !235, inlinedAt: !240, atomGroup: 3, atomRank: 2)
!273 = !DILocation(line: 134, column: 43, scope: !235, inlinedAt: !240, atomGroup: 3, atomRank: 1)
!274 = !DILocation(line: 161, column: 34, scope: !246, atomGroup: 5, atomRank: 2)
!275 = !DILocation(line: 161, column: 34, scope: !246, atomGroup: 5, atomRank: 1)
!276 = !DILocation(line: 162, column: 22, scope: !277)
!277 = distinct !DILexicalBlock(scope: !246, file: !10, line: 161, column: 39)
!278 = !DILocation(line: 162, column: 105, scope: !277)
!279 = !DILocation(line: 162, column: 13, scope: !277)
!280 = !DILocation(line: 163, column: 9, scope: !277)
!281 = !DILocation(line: 167, column: 5, scope: !37)
!282 = !DILocation(line: 168, column: 10, scope: !37, atomGroup: 7, atomRank: 2)
!283 = !DILocation(line: 169, column: 30, scope: !37, atomGroup: 36, atomRank: 1)
!284 = !DILocation(line: 169, column: 33, scope: !37)
!285 = !DILocation(line: 169, column: 63, scope: !37)
!286 = !DILocation(line: 169, column: 5, scope: !37, atomGroup: 45, atomRank: 1)
!287 = !DILocation(line: 171, column: 13, scope: !288)
!288 = distinct !DILexicalBlock(scope: !65, file: !10, line: 171, column: 13)
!289 = !DILocation(line: 171, column: 29, scope: !288, atomGroup: 10, atomRank: 1)
!290 = !DILocation(line: 174, column: 15, scope: !65, atomGroup: 15, atomRank: 2)
!291 = !DILocation(line: 0, scope: !65)
!292 = !DILocation(line: 175, column: 17, scope: !293, atomGroup: 16, atomRank: 2)
!293 = distinct !DILexicalBlock(scope: !65, file: !10, line: 175, column: 13)
!294 = !DILocation(line: 175, column: 17, scope: !293, atomGroup: 16, atomRank: 1)
!295 = !DILocation(line: 178, column: 14, scope: !65, atomGroup: 18, atomRank: 1)
!296 = !DILocalVariable(name: "s", arg: 1, scope: !297, file: !10, line: 66, type: !56)
!297 = distinct !DISubprogram(name: "trim", scope: !10, file: !10, line: 66, type: !298, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !300, keyInstructions: true)
!298 = !DISubroutineType(types: !299)
!299 = !{!56, !56}
!300 = !{!296, !301}
!301 = !DILocalVariable(name: "e", scope: !297, file: !10, line: 67, type: !56)
!302 = !DILocation(line: 0, scope: !297, inlinedAt: !303)
!303 = distinct !DILocation(line: 179, column: 16, scope: !65)
!304 = !DILocation(line: 68, column: 5, scope: !297, inlinedAt: !303)
!305 = !DILocation(line: 68, column: 12, scope: !297, inlinedAt: !303)
!306 = !DILocation(line: 68, column: 22, scope: !297, inlinedAt: !303, atomGroup: 1, atomRank: 1)
!307 = !DILocation(line: 69, column: 10, scope: !308, inlinedAt: !303, atomGroup: 3, atomRank: 2)
!308 = distinct !DILexicalBlock(scope: !297, file: !10, line: 68, column: 37)
!309 = distinct !{!309, !304, !310}
!310 = !DILocation(line: 70, column: 5, scope: !297, inlinedAt: !303)
!311 = !DILocation(line: 71, column: 13, scope: !297, inlinedAt: !303)
!312 = !DILocation(line: 72, column: 14, scope: !297, inlinedAt: !303, atomGroup: 32, atomRank: 2)
!313 = !DILocation(line: 72, column: 18, scope: !297, inlinedAt: !303, atomGroup: 32, atomRank: 1)
!314 = !DILocation(line: 71, column: 11, scope: !297, inlinedAt: !303, atomGroup: 4, atomRank: 2)
!315 = !DILocation(line: 72, column: 5, scope: !297, inlinedAt: !303)
!316 = !DILocation(line: 72, column: 22, scope: !297, inlinedAt: !303)
!317 = !DILocation(line: 72, column: 35, scope: !297, inlinedAt: !303, atomGroup: 6, atomRank: 1)
!318 = !DILocation(line: 73, column: 14, scope: !319, inlinedAt: !303, atomGroup: 10, atomRank: 1)
!319 = distinct !DILexicalBlock(scope: !297, file: !10, line: 72, column: 88)
!320 = !DILocation(line: 72, column: 14, scope: !297, inlinedAt: !303, atomGroup: 5, atomRank: 2)
!321 = !DILocation(line: 72, column: 18, scope: !297, inlinedAt: !303, atomGroup: 5, atomRank: 1)
!322 = distinct !{!322, !315, !323}
!323 = !DILocation(line: 74, column: 5, scope: !297, inlinedAt: !303)
!324 = !DILocation(line: 68, column: 22, scope: !297, inlinedAt: !325, atomGroup: 1, atomRank: 1)
!325 = distinct !DILocation(line: 180, column: 25, scope: !65)
!326 = !DILocation(line: 0, scope: !297, inlinedAt: !325)
!327 = !DILocation(line: 68, column: 12, scope: !297, inlinedAt: !325)
!328 = !DILocation(line: 71, column: 13, scope: !297, inlinedAt: !325)
!329 = !DILocation(line: 72, column: 14, scope: !297, inlinedAt: !325, atomGroup: 32, atomRank: 2)
!330 = !DILocation(line: 72, column: 18, scope: !297, inlinedAt: !325, atomGroup: 32, atomRank: 1)
!331 = !DILocation(line: 71, column: 11, scope: !297, inlinedAt: !325, atomGroup: 4, atomRank: 2)
!332 = !DILocation(line: 72, column: 5, scope: !297, inlinedAt: !325)
!333 = !DILocation(line: 72, column: 22, scope: !297, inlinedAt: !325)
!334 = !DILocation(line: 72, column: 35, scope: !297, inlinedAt: !325, atomGroup: 6, atomRank: 1)
!335 = !DILocation(line: 73, column: 14, scope: !319, inlinedAt: !325, atomGroup: 10, atomRank: 1)
!336 = !DILocation(line: 72, column: 14, scope: !297, inlinedAt: !325, atomGroup: 5, atomRank: 2)
!337 = !DILocation(line: 72, column: 18, scope: !297, inlinedAt: !325, atomGroup: 5, atomRank: 1)
!338 = distinct !{!338, !332, !339}
!339 = !DILocation(line: 74, column: 5, scope: !297, inlinedAt: !325)
!340 = !DILocation(line: 180, column: 9, scope: !65)
!341 = !DILocation(line: 181, column: 5, scope: !37)
!342 = !DILocation(line: 169, column: 5, scope: !37, atomGroup: 9, atomRank: 1)
!343 = !DILocation(line: 183, column: 9, scope: !344)
!344 = distinct !DILexicalBlock(scope: !345, file: !10, line: 182, column: 28)
!345 = distinct !DILexicalBlock(scope: !37, file: !10, line: 182, column: 9)
!346 = !DILocation(line: 184, column: 5, scope: !344)
!347 = !DILocation(line: 187, column: 17, scope: !68, atomGroup: 21, atomRank: 2)
!348 = !DILocation(line: 0, scope: !68)
!349 = !DILocation(line: 188, column: 23, scope: !72, atomGroup: 37, atomRank: 1)
!350 = !DILocation(line: 188, column: 9, scope: !73, atomGroup: 38, atomRank: 1)
!351 = !DILocation(line: 188, column: 23, scope: !72, atomGroup: 23, atomRank: 1)
!352 = !DILocation(line: 188, column: 9, scope: !73)
!353 = !DILocation(line: 189, column: 13, scope: !71)
!354 = !DILocation(line: 190, column: 37, scope: !71)
!355 = !DILocation(line: 190, column: 13, scope: !71)
!356 = !DILocation(line: 191, column: 13, scope: !71)
!357 = !DILocation(line: 192, column: 9, scope: !72)
!358 = !DILocation(line: 188, column: 29, scope: !72, atomGroup: 25, atomRank: 2)
!359 = !DILocation(line: 188, column: 9, scope: !73, atomGroup: 24, atomRank: 1)
!360 = distinct !{!360, !352, !361}
!361 = !DILocation(line: 192, column: 9, scope: !73)
!362 = !DILocation(line: 194, column: 9, scope: !363)
!363 = distinct !DILexicalBlock(scope: !37, file: !10, line: 194, column: 9)
!364 = !DILocation(line: 194, column: 30, scope: !363, atomGroup: 27, atomRank: 2)
!365 = !DILocation(line: 194, column: 30, scope: !363, atomGroup: 27, atomRank: 1)
!366 = !DILocation(line: 195, column: 18, scope: !367)
!367 = distinct !DILexicalBlock(scope: !363, file: !10, line: 194, column: 35)
!368 = !DILocation(line: 195, column: 74, scope: !367)
!369 = !DILocation(line: 195, column: 9, scope: !367)
!370 = !DILocation(line: 196, column: 5, scope: !367)
!371 = !DILocation(line: 197, column: 1, scope: !37)
!372 = !DILocation(line: 197, column: 1, scope: !37, atomGroup: 28, atomRank: 1)
!373 = !DISubprogram(name: "PortExtras_Dir", scope: !10, file: !10, line: 50, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{!6, !213, !213, !56, !376}
!376 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!377 = distinct !DISubprogram(name: "fprintf", scope: !52, file: !52, line: 343, type: !378, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !380, keyInstructions: true)
!378 = !DISubroutineType(cc: DW_CC_nocall, types: !379)
!379 = !{!6, !50, !213, null}
!380 = !{!381, !382, !383, !384}
!381 = !DILocalVariable(name: "__stream", arg: 1, scope: !377, file: !52, line: 343, type: !50)
!382 = !DILocalVariable(name: "__format", arg: 2, scope: !377, file: !52, line: 343, type: !213)
!383 = !DILocalVariable(name: "__retval", scope: !377, file: !52, line: 345, type: !6)
!384 = !DILocalVariable(name: "__local_argv", scope: !377, file: !52, line: 346, type: !385)
!385 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !10, baseType: !56)
!386 = distinct !DIAssignID()
!387 = !DILocation(line: 0, scope: !377)
!388 = !DILocation(line: 346, column: 3, scope: !377)
!389 = !DILocation(line: 346, column: 35, scope: !377)
!390 = !DILocation(line: 347, column: 52, scope: !377)
!391 = !DILocation(line: 347, column: 14, scope: !377, atomGroup: 1, atomRank: 2)
!392 = !DILocation(line: 348, column: 3, scope: !377)
!393 = !DILocation(line: 350, column: 1, scope: !377)
!394 = !DILocation(line: 349, column: 3, scope: !377, atomGroup: 3, atomRank: 1)
!395 = !DISubprogram(name: "__acrt_iob_func", scope: !52, file: !52, line: 80, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubroutineType(types: !397)
!397 = !{!50, !376}
!398 = distinct !DISubprogram(name: "snprintf", scope: !52, file: !52, line: 437, type: !399, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !404, keyInstructions: true)
!399 = !DISubroutineType(cc: DW_CC_nocall, types: !400)
!400 = !{!6, !56, !401, !213, null}
!401 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !402, line: 40, baseType: !403)
!402 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!403 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!404 = !{!405, !406, !407, !408, !409}
!405 = !DILocalVariable(name: "__stream", arg: 1, scope: !398, file: !52, line: 437, type: !56)
!406 = !DILocalVariable(name: "__n", arg: 2, scope: !398, file: !52, line: 437, type: !401)
!407 = !DILocalVariable(name: "__format", arg: 3, scope: !398, file: !52, line: 437, type: !213)
!408 = !DILocalVariable(name: "__retval", scope: !398, file: !52, line: 439, type: !6)
!409 = !DILocalVariable(name: "__local_argv", scope: !398, file: !52, line: 440, type: !385)
!410 = distinct !DIAssignID()
!411 = !DILocation(line: 0, scope: !398)
!412 = !DILocation(line: 440, column: 3, scope: !398)
!413 = !DILocation(line: 440, column: 35, scope: !398)
!414 = !DILocation(line: 441, column: 58, scope: !398)
!415 = !DILocation(line: 441, column: 14, scope: !398, atomGroup: 1, atomRank: 2)
!416 = !DILocation(line: 442, column: 3, scope: !398)
!417 = !DILocation(line: 444, column: 1, scope: !398)
!418 = !DILocation(line: 443, column: 3, scope: !398, atomGroup: 3, atomRank: 1)
!419 = !DISubprogram(name: "fopen", scope: !52, file: !52, line: 654, type: !420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!420 = !DISubroutineType(types: !421)
!421 = !{!50, !422, !422}
!422 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !213)
!423 = !DISubprogram(name: "fgets", scope: !52, file: !52, line: 647, type: !424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubroutineType(types: !425)
!425 = !{!56, !426, !6, !427}
!426 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !56)
!427 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !50)
!428 = !DISubprogram(name: "strchr", scope: !429, file: !429, line: 68, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!430 = !DISubroutineType(types: !431)
!431 = !{!56, !213, !6}
!432 = distinct !DISubprogram(name: "add_stage", scope: !10, file: !10, line: 79, type: !433, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !435, keyInstructions: true)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !213, !213}
!435 = !{!436, !437, !438, !439, !440, !442, !443}
!436 = !DILocalVariable(name: "file", arg: 1, scope: !432, file: !10, line: 79, type: !213)
!437 = !DILocalVariable(name: "name", arg: 2, scope: !432, file: !10, line: 79, type: !213)
!438 = !DILocalVariable(name: "id", scope: !432, file: !10, line: 80, type: !6)
!439 = !DILocalVariable(name: "i", scope: !432, file: !10, line: 80, type: !6)
!440 = !DILocalVariable(name: "path", scope: !441, file: !10, line: 93, type: !42)
!441 = distinct !DILexicalBlock(scope: !432, file: !10, line: 91, column: 5)
!442 = !DILocalVariable(name: "fp", scope: !441, file: !10, line: 94, type: !50)
!443 = !DILocalVariable(name: "size", scope: !441, file: !10, line: 95, type: !149)
!444 = distinct !DIAssignID()
!445 = !DILocation(line: 0, scope: !441)
!446 = !DILocation(line: 0, scope: !432)
!447 = !DILocation(line: 82, column: 9, scope: !448)
!448 = distinct !DILexicalBlock(scope: !432, file: !10, line: 82, column: 9)
!449 = !DILocation(line: 82, column: 30, scope: !448, atomGroup: 1, atomRank: 2)
!450 = !DILocation(line: 82, column: 30, scope: !448, atomGroup: 1, atomRank: 1)
!451 = !DILocation(line: 86, column: 19, scope: !452, atomGroup: 34, atomRank: 1)
!452 = distinct !DILexicalBlock(scope: !453, file: !10, line: 86, column: 5)
!453 = distinct !DILexicalBlock(scope: !432, file: !10, line: 86, column: 5)
!454 = !DILocation(line: 86, column: 5, scope: !453, atomGroup: 35, atomRank: 1)
!455 = !DILocation(line: 83, column: 18, scope: !456)
!456 = distinct !DILexicalBlock(scope: !448, file: !10, line: 82, column: 38)
!457 = !DILocation(line: 83, column: 9, scope: !456)
!458 = !DILocation(line: 84, column: 9, scope: !456, atomGroup: 2, atomRank: 1)
!459 = !DILocation(line: 86, column: 44, scope: !452, atomGroup: 8, atomRank: 2)
!460 = !DILocation(line: 86, column: 21, scope: !452)
!461 = !DILocation(line: 86, column: 19, scope: !452, atomGroup: 4, atomRank: 1)
!462 = !DILocation(line: 86, column: 5, scope: !453, atomGroup: 5, atomRank: 1)
!463 = distinct !{!463, !464, !465}
!464 = !DILocation(line: 86, column: 5, scope: !453)
!465 = !DILocation(line: 90, column: 5, scope: !453)
!466 = !DILocation(line: 87, column: 20, scope: !467)
!467 = distinct !DILexicalBlock(scope: !468, file: !10, line: 87, column: 13)
!468 = distinct !DILexicalBlock(scope: !452, file: !10, line: 86, column: 48)
!469 = !DILocation(line: 87, column: 13, scope: !467)
!470 = !DILocation(line: 87, column: 37, scope: !467, atomGroup: 6, atomRank: 2)
!471 = !DILocation(line: 87, column: 37, scope: !467, atomGroup: 6, atomRank: 1)
!472 = !DILocation(line: 93, column: 9, scope: !441)
!473 = !DILocation(line: 96, column: 9, scope: !441)
!474 = !DILocation(line: 97, column: 14, scope: !441, atomGroup: 11, atomRank: 2)
!475 = !DILocation(line: 98, column: 16, scope: !476, atomGroup: 12, atomRank: 2)
!476 = distinct !DILexicalBlock(scope: !441, file: !10, line: 98, column: 13)
!477 = !DILocation(line: 98, column: 16, scope: !476, atomGroup: 12, atomRank: 1)
!478 = !DILocation(line: 99, column: 13, scope: !479)
!479 = distinct !DILexicalBlock(scope: !476, file: !10, line: 98, column: 32)
!480 = !DILocation(line: 100, column: 20, scope: !479, atomGroup: 13, atomRank: 2)
!481 = !DILocation(line: 101, column: 13, scope: !479)
!482 = !DILocation(line: 103, column: 18, scope: !483, atomGroup: 14, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !441, file: !10, line: 103, column: 13)
!484 = !DILocation(line: 103, column: 18, scope: !483, atomGroup: 14, atomRank: 1)
!485 = !DILocation(line: 107, column: 20, scope: !486)
!486 = distinct !DILexicalBlock(scope: !441, file: !10, line: 107, column: 13)
!487 = !DILocation(line: 107, column: 18, scope: !486, atomGroup: 16, atomRank: 2)
!488 = !DILocation(line: 107, column: 18, scope: !486, atomGroup: 16, atomRank: 1)
!489 = !DILocation(line: 108, column: 22, scope: !490, atomGroup: 17, atomRank: 1)
!490 = distinct !DILexicalBlock(scope: !486, file: !10, line: 107, column: 30)
!491 = !DILocation(line: 109, column: 9, scope: !490)
!492 = !DILocation(line: 104, column: 22, scope: !493)
!493 = distinct !DILexicalBlock(scope: !483, file: !10, line: 103, column: 31)
!494 = !DILocation(line: 104, column: 13, scope: !493)
!495 = !DILocation(line: 110, column: 5, scope: !432)
!496 = !DILocation(line: 111, column: 9, scope: !432, atomGroup: 18, atomRank: 2)
!497 = !DILocation(line: 112, column: 14, scope: !432)
!498 = !DILocation(line: 112, column: 5, scope: !432)
!499 = !DILocation(line: 113, column: 15, scope: !432, atomGroup: 19, atomRank: 2)
!500 = !DILocation(line: 114, column: 14, scope: !432)
!501 = !DILocation(line: 114, column: 5, scope: !432)
!502 = !DILocation(line: 115, column: 5, scope: !432)
!503 = !DILocation(line: 115, column: 25, scope: !432, atomGroup: 20, atomRank: 1)
!504 = !DILocation(line: 122, column: 23, scope: !432)
!505 = !DILocation(line: 122, column: 14, scope: !432)
!506 = !DILocation(line: 122, column: 102, scope: !432)
!507 = !DILocation(line: 122, column: 5, scope: !432)
!508 = !DILocation(line: 123, column: 23, scope: !432)
!509 = !DILocation(line: 123, column: 14, scope: !432)
!510 = !DILocation(line: 123, column: 36, scope: !432)
!511 = !DILocation(line: 123, column: 5, scope: !432)
!512 = !DILocation(line: 124, column: 16, scope: !432)
!513 = !DILocation(line: 124, column: 16, scope: !432, atomGroup: 21, atomRank: 2)
!514 = !DILocation(line: 124, column: 16, scope: !432, atomGroup: 21, atomRank: 1)
!515 = !DILocation(line: 126, column: 25, scope: !432)
!516 = !DILocation(line: 126, column: 25, scope: !432, atomGroup: 22, atomRank: 2)
!517 = !DILocation(line: 126, column: 25, scope: !432, atomGroup: 22, atomRank: 1)
!518 = !DILocation(line: 127, column: 1, scope: !432)
!519 = !DILocation(line: 127, column: 1, scope: !432, atomGroup: 23, atomRank: 1)
!520 = !DISubprogram(name: "fclose", scope: !52, file: !52, line: 633, type: !521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubroutineType(types: !522)
!522 = !{!6, !50}
!523 = !DISubprogram(name: "PortExtras_Scan", scope: !10, file: !10, line: 51, type: !524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!524 = !DISubroutineType(types: !525)
!525 = !{!6, !213, !213, !526, !6}
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !527, size: 64)
!527 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 1024, elements: !128)
!528 = !DISubprogram(name: "PortExtras_NameFromFile", scope: !10, file: !10, line: 52, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{null, !213, !56, !376}
!531 = distinct !DISubprogram(name: "PortStages_Count", scope: !10, file: !10, line: 199, type: !532, scopeLine: 199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!532 = !DISubroutineType(types: !533)
!533 = !{!6}
!534 = !DILocation(line: 200, column: 12, scope: !531, atomGroup: 1, atomRank: 2)
!535 = !DILocation(line: 200, column: 5, scope: !531, atomGroup: 1, atomRank: 1)
!536 = distinct !DISubprogram(name: "PortStages_Name", scope: !10, file: !10, line: 203, type: !537, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !539, keyInstructions: true)
!537 = !DISubroutineType(types: !538)
!538 = !{!213, !6}
!539 = !{!540}
!540 = !DILocalVariable(name: "index", arg: 1, scope: !536, file: !10, line: 203, type: !6)
!541 = !DILocation(line: 0, scope: !536)
!542 = !DILocation(line: 204, column: 15, scope: !543, atomGroup: 1, atomRank: 2)
!543 = distinct !DILexicalBlock(scope: !536, file: !10, line: 204, column: 9)
!544 = !DILocation(line: 204, column: 19, scope: !543, atomGroup: 1, atomRank: 1)
!545 = !DILocation(line: 208, column: 1, scope: !536, atomGroup: 5, atomRank: 1)
!546 = distinct !DISubprogram(name: "PortStages_Find", scope: !10, file: !10, line: 223, type: !547, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !549, keyInstructions: true)
!547 = !DISubroutineType(types: !548)
!548 = !{!6, !213}
!549 = !{!550, !551}
!550 = !DILocalVariable(name: "name", arg: 1, scope: !546, file: !10, line: 223, type: !213)
!551 = !DILocalVariable(name: "i", scope: !546, file: !10, line: 224, type: !6)
!552 = !DILocation(line: 0, scope: !546)
!553 = !DILocation(line: 225, column: 37, scope: !554, atomGroup: 40, atomRank: 1)
!554 = distinct !DILexicalBlock(scope: !555, file: !10, line: 225, column: 5)
!555 = distinct !DILexicalBlock(scope: !546, file: !10, line: 225, column: 5)
!556 = !DILocation(line: 225, column: 5, scope: !555, atomGroup: 41, atomRank: 1)
!557 = !DILocation(line: 225, column: 67, scope: !554, atomGroup: 6, atomRank: 2)
!558 = !DILocation(line: 225, column: 37, scope: !554, atomGroup: 2, atomRank: 1)
!559 = !DILocation(line: 225, column: 5, scope: !555, atomGroup: 3, atomRank: 1)
!560 = distinct !{!560, !561, !562}
!561 = !DILocation(line: 225, column: 5, scope: !555)
!562 = !DILocation(line: 229, column: 5, scope: !555)
!563 = !DILocation(line: 226, column: 20, scope: !564)
!564 = distinct !DILexicalBlock(scope: !565, file: !10, line: 226, column: 13)
!565 = distinct !DILexicalBlock(scope: !554, file: !10, line: 225, column: 71)
!566 = !DILocation(line: 226, column: 13, scope: !564)
!567 = !DILocation(line: 226, column: 46, scope: !564, atomGroup: 4, atomRank: 2)
!568 = !DILocation(line: 226, column: 46, scope: !564, atomGroup: 4, atomRank: 1)
!569 = !DILocation(line: 227, column: 20, scope: !570)
!570 = distinct !DILexicalBlock(scope: !564, file: !10, line: 226, column: 52)
!571 = !DILocation(line: 227, column: 20, scope: !570, atomGroup: 5, atomRank: 2)
!572 = !DILocation(line: 227, column: 13, scope: !570, atomGroup: 5, atomRank: 1)
!573 = !DILocation(line: 231, column: 1, scope: !546, atomGroup: 9, atomRank: 1)
!574 = !DISubprogram(name: "strcmp", scope: !429, file: !429, line: 63, type: !575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!575 = !DISubroutineType(types: !576)
!576 = !{!6, !213, !213}
!577 = distinct !DISubprogram(name: "PortStages_Alias", scope: !10, file: !10, line: 233, type: !578, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !580, keyInstructions: true)
!578 = !DISubroutineType(types: !579)
!579 = !{!6, !213, !56, !376}
!580 = !{!581, !582, !583, !584}
!581 = !DILocalVariable(name: "rel", arg: 1, scope: !577, file: !10, line: 233, type: !213)
!582 = !DILocalVariable(name: "out", arg: 2, scope: !577, file: !10, line: 233, type: !56)
!583 = !DILocalVariable(name: "n", arg: 3, scope: !577, file: !10, line: 233, type: !376)
!584 = !DILocalVariable(name: "i", scope: !577, file: !10, line: 234, type: !6)
!585 = !DILocation(line: 0, scope: !577)
!586 = !DILocation(line: 235, column: 21, scope: !587)
!587 = distinct !DILexicalBlock(scope: !588, file: !10, line: 235, column: 5)
!588 = distinct !DILexicalBlock(scope: !577, file: !10, line: 235, column: 5)
!589 = !DILocation(line: 235, column: 19, scope: !587, atomGroup: 43, atomRank: 1)
!590 = !DILocation(line: 235, column: 5, scope: !588, atomGroup: 44, atomRank: 1)
!591 = !DILocation(line: 236, column: 20, scope: !592)
!592 = distinct !DILexicalBlock(scope: !593, file: !10, line: 236, column: 13)
!593 = distinct !DILexicalBlock(scope: !587, file: !10, line: 235, column: 39)
!594 = !DILocation(line: 236, column: 13, scope: !592)
!595 = !DILocation(line: 236, column: 42, scope: !592, atomGroup: 4, atomRank: 2)
!596 = !DILocation(line: 236, column: 47, scope: !592, atomGroup: 4, atomRank: 1)
!597 = !DILocalVariable(name: "alias", arg: 1, scope: !598, file: !10, line: 212, type: !213)
!598 = distinct !DISubprogram(name: "same_part2_file", scope: !10, file: !10, line: 212, type: !575, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !599, keyInstructions: true)
!599 = !{!597, !600}
!600 = !DILocalVariable(name: "rel", arg: 2, scope: !598, file: !10, line: 212, type: !213)
!601 = !DILocation(line: 0, scope: !598, inlinedAt: !602)
!602 = distinct !DILocation(line: 236, column: 50, scope: !592)
!603 = !DILocation(line: 213, column: 9, scope: !604, inlinedAt: !602)
!604 = distinct !DILexicalBlock(scope: !598, file: !10, line: 213, column: 9)
!605 = !DILocation(line: 213, column: 39, scope: !604, inlinedAt: !602, atomGroup: 1, atomRank: 2)
!606 = !DILocation(line: 213, column: 39, scope: !604, inlinedAt: !602, atomGroup: 1, atomRank: 1)
!607 = !DILocation(line: 216, column: 9, scope: !608, inlinedAt: !602)
!608 = distinct !DILexicalBlock(scope: !598, file: !10, line: 216, column: 9)
!609 = !DILocation(line: 216, column: 16, scope: !608, inlinedAt: !602, atomGroup: 3, atomRank: 2)
!610 = !DILocation(line: 216, column: 16, scope: !608, inlinedAt: !602, atomGroup: 3, atomRank: 1)
!611 = !DILocation(line: 219, column: 12, scope: !598, inlinedAt: !602)
!612 = !DILocation(line: 219, column: 40, scope: !598, inlinedAt: !602, atomGroup: 6, atomRank: 2)
!613 = !DILocation(line: 219, column: 45, scope: !598, inlinedAt: !602, atomGroup: 6, atomRank: 1)
!614 = !DILocation(line: 236, column: 47, scope: !592, atomGroup: 5, atomRank: 1)
!615 = !DILocation(line: 237, column: 27, scope: !616)
!616 = distinct !DILexicalBlock(scope: !592, file: !10, line: 236, column: 89)
!617 = !DILocation(line: 237, column: 48, scope: !616)
!618 = !DILocation(line: 237, column: 13, scope: !616)
!619 = !DILocation(line: 238, column: 13, scope: !616, atomGroup: 6, atomRank: 1)
!620 = !DILocation(line: 235, column: 35, scope: !587, atomGroup: 7, atomRank: 2)
!621 = !DILocation(line: 235, column: 19, scope: !587, atomGroup: 2, atomRank: 1)
!622 = !DILocation(line: 235, column: 5, scope: !588, atomGroup: 3, atomRank: 1)
!623 = distinct !{!623, !624, !625}
!624 = !DILocation(line: 235, column: 5, scope: !588)
!625 = !DILocation(line: 240, column: 5, scope: !588)
!626 = !DILocation(line: 242, column: 1, scope: !577, atomGroup: 10, atomRank: 1)
!627 = distinct !DISubprogram(name: "Port_StageBufSize", scope: !10, file: !10, line: 244, type: !532, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "e", scope: !627, file: !10, line: 246, type: !213)
!630 = !DILocalVariable(name: "size", scope: !627, file: !10, line: 247, type: !149)
!631 = !DILocation(line: 246, column: 21, scope: !627, atomGroup: 1, atomRank: 2)
!632 = !DILocation(line: 0, scope: !627)
!633 = !DILocation(line: 249, column: 5, scope: !627)
!634 = !DILocation(line: 250, column: 11, scope: !635, atomGroup: 3, atomRank: 2)
!635 = distinct !DILexicalBlock(scope: !627, file: !10, line: 250, column: 9)
!636 = !DILocation(line: 250, column: 11, scope: !635, atomGroup: 3, atomRank: 1)
!637 = !DILocation(line: 251, column: 16, scope: !638, atomGroup: 4, atomRank: 2)
!638 = distinct !DILexicalBlock(scope: !635, file: !10, line: 250, column: 27)
!639 = !DILocation(line: 255, column: 14, scope: !640, atomGroup: 8, atomRank: 1)
!640 = distinct !DILexicalBlock(scope: !627, file: !10, line: 255, column: 9)
!641 = !DILocation(line: 252, column: 5, scope: !638)
!642 = !DILocation(line: 252, column: 17, scope: !643)
!643 = distinct !DILexicalBlock(scope: !635, file: !10, line: 252, column: 16)
!644 = !DILocation(line: 252, column: 17, scope: !643, atomGroup: 5, atomRank: 2)
!645 = !DILocation(line: 252, column: 35, scope: !643, atomGroup: 5, atomRank: 1)
!646 = !DILocation(line: 252, column: 38, scope: !643)
!647 = !DILocation(line: 252, column: 35, scope: !643, atomGroup: 6, atomRank: 1)
!648 = !DILocation(line: 258, column: 14, scope: !649, atomGroup: 10, atomRank: 1)
!649 = distinct !DILexicalBlock(scope: !627, file: !10, line: 258, column: 9)
!650 = !DILocation(line: 261, column: 24, scope: !627)
!651 = !DILocation(line: 261, column: 33, scope: !627, atomGroup: 13, atomRank: 2)
!652 = !DILocation(line: 261, column: 5, scope: !627, atomGroup: 13, atomRank: 1)
!653 = !DISubprogram(name: "getenv", scope: !654, file: !654, line: 441, type: !655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!655 = !DISubroutineType(types: !656)
!656 = !{!56, !213}
!657 = !DISubprogram(name: "strtol", scope: !654, file: !654, line: 513, type: !658, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!658 = !DISubroutineType(types: !659)
!659 = !{!149, !422, !660, !6}
!660 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !661)
!661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!662 = !DISubprogram(name: "Port_NetSession", scope: !10, file: !10, line: 245, type: !532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!663 = distinct !DISubprogram(name: "Port_StageFits", scope: !10, file: !10, line: 266, type: !664, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !666, keyInstructions: true)
!664 = !DISubroutineType(types: !665)
!665 = !{!6, !213, !149}
!666 = !{!667, !668, !669}
!667 = !DILocalVariable(name: "rel", arg: 1, scope: !663, file: !10, line: 266, type: !213)
!668 = !DILocalVariable(name: "size", arg: 2, scope: !663, file: !10, line: 266, type: !149)
!669 = !DILocalVariable(name: "index", scope: !663, file: !10, line: 267, type: !6)
!670 = distinct !DIAssignID()
!671 = !DILocation(line: 0, scope: !663)
!672 = !DILocation(line: 267, column: 5, scope: !663)
!673 = !DILocation(line: 267, column: 9, scope: !663, atomGroup: 1, atomRank: 1)
!674 = distinct !DIAssignID()
!675 = !DILocation(line: 268, column: 9, scope: !676)
!676 = distinct !DILexicalBlock(scope: !663, file: !10, line: 268, column: 9)
!677 = !DILocation(line: 268, column: 37, scope: !676, atomGroup: 2, atomRank: 2)
!678 = !DILocation(line: 268, column: 42, scope: !676, atomGroup: 2, atomRank: 1)
!679 = !DILocation(line: 268, column: 56, scope: !676)
!680 = !DILocation(line: 268, column: 45, scope: !676)
!681 = !DILocation(line: 268, column: 75, scope: !676, atomGroup: 3, atomRank: 2)
!682 = !DILocation(line: 268, column: 80, scope: !676, atomGroup: 3, atomRank: 1)
!683 = !DILocation(line: 246, column: 21, scope: !627, inlinedAt: !684, atomGroup: 1, atomRank: 2)
!684 = distinct !DILocation(line: 269, column: 24, scope: !685)
!685 = distinct !DILexicalBlock(scope: !676, file: !10, line: 268, column: 99)
!686 = !DILocation(line: 0, scope: !627, inlinedAt: !684)
!687 = !DILocation(line: 249, column: 5, scope: !627, inlinedAt: !684)
!688 = !DILocation(line: 250, column: 11, scope: !635, inlinedAt: !684, atomGroup: 3, atomRank: 2)
!689 = !DILocation(line: 250, column: 11, scope: !635, inlinedAt: !684, atomGroup: 3, atomRank: 1)
!690 = !DILocation(line: 251, column: 16, scope: !638, inlinedAt: !684, atomGroup: 4, atomRank: 2)
!691 = !DILocation(line: 255, column: 14, scope: !640, inlinedAt: !684, atomGroup: 8, atomRank: 1)
!692 = !DILocation(line: 252, column: 5, scope: !638, inlinedAt: !684)
!693 = !DILocation(line: 252, column: 17, scope: !643, inlinedAt: !684)
!694 = !DILocation(line: 252, column: 17, scope: !643, inlinedAt: !684, atomGroup: 5, atomRank: 2)
!695 = !DILocation(line: 252, column: 35, scope: !643, inlinedAt: !684, atomGroup: 5, atomRank: 1)
!696 = !DILocation(line: 252, column: 38, scope: !643, inlinedAt: !684)
!697 = !DILocation(line: 252, column: 35, scope: !643, inlinedAt: !684, atomGroup: 6, atomRank: 1)
!698 = !DILocation(line: 258, column: 14, scope: !649, inlinedAt: !684, atomGroup: 10, atomRank: 1)
!699 = !DILocation(line: 261, column: 24, scope: !627, inlinedAt: !684)
!700 = !DILocation(line: 261, column: 33, scope: !627, inlinedAt: !684, atomGroup: 13, atomRank: 2)
!701 = !DILocation(line: 269, column: 21, scope: !685, atomGroup: 5, atomRank: 3)
!702 = !DILocation(line: 269, column: 9, scope: !685, atomGroup: 5, atomRank: 1)
!703 = !DILocation(line: 271, column: 9, scope: !704)
!704 = distinct !DILexicalBlock(scope: !663, file: !10, line: 271, column: 9)
!705 = !DILocation(line: 271, column: 37, scope: !704, atomGroup: 6, atomRank: 2)
!706 = !DILocation(line: 271, column: 42, scope: !704, atomGroup: 6, atomRank: 1)
!707 = !DILocation(line: 271, column: 56, scope: !704)
!708 = !DILocation(line: 271, column: 45, scope: !704)
!709 = !DILocation(line: 271, column: 75, scope: !704, atomGroup: 7, atomRank: 2)
!710 = !DILocation(line: 271, column: 42, scope: !704, atomGroup: 7, atomRank: 1)
!711 = !DILocation(line: 275, column: 10, scope: !712)
!712 = distinct !DILexicalBlock(scope: !663, file: !10, line: 275, column: 9)
!713 = !DILocation(line: 275, column: 23, scope: !712, atomGroup: 9, atomRank: 1)
!714 = !DILocation(line: 246, column: 21, scope: !627, inlinedAt: !715, atomGroup: 1, atomRank: 2)
!715 = distinct !DILocation(line: 276, column: 24, scope: !716)
!716 = distinct !DILexicalBlock(scope: !712, file: !10, line: 275, column: 75)
!717 = !DILocation(line: 0, scope: !627, inlinedAt: !715)
!718 = !DILocation(line: 249, column: 5, scope: !627, inlinedAt: !715)
!719 = !DILocation(line: 250, column: 11, scope: !635, inlinedAt: !715, atomGroup: 3, atomRank: 2)
!720 = !DILocation(line: 250, column: 11, scope: !635, inlinedAt: !715, atomGroup: 3, atomRank: 1)
!721 = !DILocation(line: 251, column: 16, scope: !638, inlinedAt: !715, atomGroup: 4, atomRank: 2)
!722 = !DILocation(line: 255, column: 14, scope: !640, inlinedAt: !715, atomGroup: 8, atomRank: 1)
!723 = !DILocation(line: 252, column: 5, scope: !638, inlinedAt: !715)
!724 = !DILocation(line: 252, column: 17, scope: !643, inlinedAt: !715)
!725 = !DILocation(line: 252, column: 17, scope: !643, inlinedAt: !715, atomGroup: 5, atomRank: 2)
!726 = !DILocation(line: 252, column: 35, scope: !643, inlinedAt: !715, atomGroup: 5, atomRank: 1)
!727 = !DILocation(line: 252, column: 38, scope: !643, inlinedAt: !715)
!728 = !DILocation(line: 252, column: 35, scope: !643, inlinedAt: !715, atomGroup: 6, atomRank: 1)
!729 = !DILocation(line: 258, column: 14, scope: !649, inlinedAt: !715, atomGroup: 10, atomRank: 1)
!730 = !DILocation(line: 261, column: 24, scope: !627, inlinedAt: !715)
!731 = !DILocation(line: 261, column: 33, scope: !627, inlinedAt: !715, atomGroup: 13, atomRank: 2)
!732 = !DILocation(line: 276, column: 21, scope: !716, atomGroup: 13, atomRank: 3)
!733 = !DILocation(line: 276, column: 9, scope: !716, atomGroup: 13, atomRank: 1)
!734 = !DILocation(line: 279, column: 1, scope: !663)
!735 = !DILocation(line: 279, column: 1, scope: !663, atomGroup: 15, atomRank: 1)
!736 = !DISubprogram(name: "strncmp", scope: !429, file: !429, line: 86, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{!6, !213, !213, !401}
!739 = distinct !DISubprogram(name: "sscanf", scope: !52, file: !52, line: 276, type: !740, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !742, keyInstructions: true)
!740 = !DISubroutineType(types: !741)
!741 = !{!6, !213, !213, null}
!742 = !{!743, !744, !745, !746}
!743 = !DILocalVariable(name: "__source", arg: 1, scope: !739, file: !52, line: 276, type: !213)
!744 = !DILocalVariable(name: "__format", arg: 2, scope: !739, file: !52, line: 276, type: !213)
!745 = !DILocalVariable(name: "__retval", scope: !739, file: !52, line: 278, type: !6)
!746 = !DILocalVariable(name: "__local_argv", scope: !739, file: !52, line: 279, type: !385)
!747 = distinct !DIAssignID()
!748 = !DILocation(line: 0, scope: !739)
!749 = !DILocation(line: 279, column: 3, scope: !739)
!750 = !DILocation(line: 279, column: 35, scope: !739)
!751 = !DILocation(line: 280, column: 51, scope: !739)
!752 = !DILocation(line: 280, column: 14, scope: !739, atomGroup: 1, atomRank: 2)
!753 = !DILocation(line: 281, column: 3, scope: !739)
!754 = !DILocation(line: 283, column: 1, scope: !739)
!755 = !DILocation(line: 282, column: 3, scope: !739, atomGroup: 3, atomRank: 1)
!756 = distinct !DISubprogram(name: "Port_TestStage", scope: !10, file: !10, line: 283, type: !532, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !757, keyInstructions: true)
!757 = !{!758}
!758 = !DILocalVariable(name: "e", scope: !756, file: !10, line: 284, type: !213)
!759 = !DILocation(line: 284, column: 21, scope: !756, atomGroup: 1, atomRank: 2)
!760 = !DILocation(line: 0, scope: !756)
!761 = !DILocation(line: 285, column: 14, scope: !756, atomGroup: 3, atomRank: 2)
!762 = !DILocation(line: 285, column: 12, scope: !756, atomGroup: 3, atomRank: 1)
!763 = !DILocation(line: 285, column: 36, scope: !756)
!764 = !DILocation(line: 285, column: 12, scope: !756)
!765 = !DILocation(line: 285, column: 12, scope: !756, atomGroup: 4, atomRank: 2)
!766 = !DILocation(line: 285, column: 5, scope: !756, atomGroup: 4, atomRank: 1)
!767 = distinct !DISubprogram(name: "Port_TestScreen", scope: !10, file: !10, line: 290, type: !532, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !768, keyInstructions: true)
!768 = !{!769}
!769 = !DILocalVariable(name: "e", scope: !767, file: !10, line: 291, type: !213)
!770 = !DILocation(line: 291, column: 21, scope: !767, atomGroup: 1, atomRank: 2)
!771 = !DILocation(line: 0, scope: !767)
!772 = !DILocation(line: 292, column: 14, scope: !767, atomGroup: 3, atomRank: 2)
!773 = !DILocation(line: 292, column: 12, scope: !767, atomGroup: 3, atomRank: 1)
!774 = !DILocation(line: 292, column: 36, scope: !767)
!775 = !DILocation(line: 292, column: 12, scope: !767)
!776 = !DILocation(line: 292, column: 12, scope: !767, atomGroup: 4, atomRank: 2)
!777 = !DILocation(line: 292, column: 5, scope: !767, atomGroup: 4, atomRank: 1)
!778 = !DISubprogram(name: "__mingw_vfprintf", scope: !52, file: !52, line: 179, type: !779, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!779 = !DISubroutineType(types: !780)
!780 = !{!6, !427, !422, !781}
!781 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !782, line: 31, baseType: !783)
!782 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!783 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !782, line: 24, baseType: !385)
!784 = !DISubprogram(name: "__mingw_vsnprintf", scope: !52, file: !52, line: 163, type: !785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!785 = !DISubroutineType(types: !786)
!786 = !{!6, !426, !401, !422, !781}
!787 = !DISubprogram(name: "strlen", scope: !429, file: !429, line: 64, type: !788, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!788 = !DISubroutineType(types: !789)
!789 = !{!401, !213}
!790 = !DISubprogram(name: "fseek", scope: !52, file: !52, line: 663, type: !791, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!791 = !DISubroutineType(types: !792)
!792 = !{!6, !50, !149, !6}
!793 = !DISubprogram(name: "ftell", scope: !52, file: !52, line: 664, type: !794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!794 = !DISubroutineType(types: !795)
!795 = !{!149, !50}
!796 = !DISubprogram(name: "__mingw_vsscanf", scope: !52, file: !52, line: 147, type: !797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!797 = !DISubroutineType(types: !798)
!798 = !{!6, !422, !422, !781}
