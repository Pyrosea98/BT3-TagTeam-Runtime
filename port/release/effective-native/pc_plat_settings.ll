; ModuleID = '/src/port/src/plat_settings.c'
source_filename = "/src/port/src/plat_settings.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { [64 x i8], i32 }
%struct.anon.0 = type { [64 x i8], [64 x i8] }

@sOnce = internal global i32 0, align 4, !dbg !0
@sLock = internal global i64 -1, align 8, !dbg !73
@sCount = internal unnamed_addr global i32 0, align 4, !dbg !49
@sSet = internal global [512 x %struct.anon] zeroinitializer, align 16, !dbg !23
@.str = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !16
@sDirty = internal unnamed_addr global i1 false, align 4, !dbg !89
@sTextCount = internal unnamed_addr global i32 0, align 4, !dbg !45
@sText = internal global [8 x %struct.anon.0] zeroinitializer, align 16, !dbg !36
@.str.1 = private unnamed_addr constant [2 x i8] c"r\00", align 1, !dbg !51
@.str.2 = private unnamed_addr constant [24 x i8] c" %63[a-z0-9_]=\22%63[^\22\0A]\00", align 1, !dbg !56
@.str.3 = private unnamed_addr constant [17 x i8] c" %63[a-z0-9_]=%d\00", align 1, !dbg !61
@.str.4 = private unnamed_addr constant [13 x i8] c"BT3_SETTINGS\00", align 1, !dbg !66
@.str.5 = private unnamed_addr constant [17 x i8] c"bt3_settings.txt\00", align 1, !dbg !71
@.str.6 = private unnamed_addr constant [2 x i8] c"w\00", align 1, !dbg !75
@.str.7 = private unnamed_addr constant [7 x i8] c"%s=%d\0A\00", align 1, !dbg !77
@.str.8 = private unnamed_addr constant [9 x i8] c"%s=\22%s\22\0A\00", align 1, !dbg !82

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Setting(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !98 {
    #dbg_value(ptr %0, !104, !DIExpression(), !108)
    #dbg_value(i32 %1, !105, !DIExpression(), !108)
    #dbg_value(i32 %1, !107, !DIExpression(), !108)
  %3 = tail call i32 @pthread_once(ptr noundef nonnull @sOnce, ptr noundef nonnull @load) #6, !dbg !109
  %4 = tail call i32 @pthread_mutex_lock(ptr noundef nonnull @sLock) #6, !dbg !110
    #dbg_value(i32 0, !106, !DIExpression(), !108)
  %5 = load i32, ptr @sCount, align 4, !dbg !111
  %6 = icmp sgt i32 %5, 0, !dbg !114
  br i1 %6, label %7, label %22, !dbg !115

7:                                                ; preds = %2, %16
  %8 = phi i64 [ %18, %16 ], [ 0, %2 ]
  %9 = phi i32 [ %17, %16 ], [ %1, %2 ]
    #dbg_value(i32 %9, !107, !DIExpression(), !108)
    #dbg_value(i64 %8, !106, !DIExpression(), !108)
  %10 = getelementptr inbounds nuw %struct.anon, ptr @sSet, i64 %8, !dbg !116
  %11 = tail call i32 @strcmp(ptr noundef nonnull %10, ptr noundef %0) #6, !dbg !119
  %12 = icmp eq i32 %11, 0, !dbg !120
  br i1 %12, label %13, label %16, !dbg !121

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 64, !dbg !122
  %15 = load i32, ptr %14, align 4, !dbg !124
    #dbg_value(i32 %15, !107, !DIExpression(), !108)
  br label %16, !dbg !125

16:                                               ; preds = %7, %13
  %17 = phi i32 [ %15, %13 ], [ %9, %7 ], !dbg !108
    #dbg_value(i32 %17, !107, !DIExpression(), !108)
  %18 = add nuw nsw i64 %8, 1, !dbg !126
    #dbg_value(i64 %18, !106, !DIExpression(), !108)
  %19 = load i32, ptr @sCount, align 4, !dbg !111
  %20 = sext i32 %19 to i64, !dbg !127
  %21 = icmp slt i64 %18, %20, !dbg !127
  br i1 %21, label %7, label %22, !dbg !128, !llvm.loop !129

22:                                               ; preds = %16, %2
  %23 = phi i32 [ %1, %2 ], [ %17, %16 ], !dbg !108
  %24 = tail call i32 @pthread_mutex_unlock(ptr noundef nonnull @sLock) #6, !dbg !132
  ret i32 %23, !dbg !133
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !134 dso_local i32 @pthread_once(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @load() #0 !dbg !141 {
  %1 = alloca [256 x i8], align 16, !DIAssignID !166
    #dbg_assign(i1 poison, !143, !DIExpression(), !166, ptr %1, !DIExpression(), !167)
  %2 = alloca [64 x i8], align 16, !DIAssignID !168
    #dbg_assign(i1 poison, !147, !DIExpression(), !168, ptr %2, !DIExpression(), !167)
  %3 = alloca i32, align 4, !DIAssignID !169
    #dbg_assign(i1 poison, !148, !DIExpression(), !169, ptr %3, !DIExpression(), !167)
  %4 = alloca [64 x i8], align 16, !DIAssignID !170
    #dbg_assign(i1 poison, !164, !DIExpression(), !170, ptr %4, !DIExpression(), !171)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #7, !dbg !172
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !172
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !173
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #6, !dbg !174
    #dbg_value(ptr %5, !179, !DIExpression(), !181)
  %6 = icmp eq ptr %5, null, !dbg !182
  br i1 %6, label %10, label %7, !dbg !183

7:                                                ; preds = %0
  %8 = load i8, ptr %5, align 1, !dbg !184
  %9 = icmp eq i8 %8, 0, !dbg !185
  br i1 %9, label %65, label %10, !dbg !186

10:                                               ; preds = %7, %0
  %11 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #6, !dbg !187
    #dbg_value(ptr %11, !179, !DIExpression(), !189)
  %12 = icmp eq ptr %11, null, !dbg !190
  br i1 %12, label %17, label %13, !dbg !191

13:                                               ; preds = %10
  %14 = load i8, ptr %11, align 1, !dbg !192
  %15 = icmp eq i8 %14, 0, !dbg !193
  %16 = select i1 %15, ptr null, ptr %11, !dbg !194
  br label %17, !dbg !195

17:                                               ; preds = %13, %10
  %18 = phi ptr [ %16, %13 ], [ @.str.5, %10 ], !dbg !196
  %19 = tail call ptr @fopen(ptr noundef %18, ptr noundef nonnull @.str.1) #6, !dbg !197
    #dbg_value(ptr %19, !149, !DIExpression(), !167)
  %20 = icmp eq ptr %19, null
  br i1 %20, label %65, label %21, !dbg !198

21:                                               ; preds = %17
  %22 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 256, ptr noundef nonnull %19) #6, !dbg !199
  %23 = icmp ne ptr %22, null, !dbg !200
  %24 = load i32, ptr @sCount, align 4
  %25 = icmp slt i32 %24, 512
  %26 = select i1 %23, i1 %25, i1 false, !dbg !201
  br i1 %26, label %27, label %63, !dbg !201

27:                                               ; preds = %21, %57
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !202
  %28 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %1, ptr noundef @.str.2, ptr noundef nonnull %2, ptr noundef nonnull %4) #8, !dbg !203
  %29 = icmp eq i32 %28, 2, !dbg !205
  br i1 %29, label %30, label %43, !dbg !206

30:                                               ; preds = %27
  %31 = load i32, ptr @sTextCount, align 4, !dbg !207
  %32 = icmp slt i32 %31, 8, !dbg !210
  br i1 %32, label %33, label %57, !dbg !211

33:                                               ; preds = %30
  %34 = sext i32 %31 to i64, !dbg !212
  %35 = getelementptr inbounds %struct.anon.0, ptr @sText, i64 %34, !dbg !212
  %36 = call ptr @strcpy(ptr noundef nonnull %35, ptr noundef nonnull %2) #6, !dbg !214
  %37 = load i32, ptr @sTextCount, align 4, !dbg !215
  %38 = add nsw i32 %37, 1, !dbg !216
  store i32 %38, ptr @sTextCount, align 4, !dbg !217
  %39 = sext i32 %37 to i64, !dbg !218
  %40 = getelementptr inbounds %struct.anon.0, ptr @sText, i64 %39, !dbg !218
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 64, !dbg !219
  %42 = call ptr @strcpy(ptr noundef nonnull %41, ptr noundef nonnull %4) #6, !dbg !220
  br label %57, !dbg !221

43:                                               ; preds = %27
  %44 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %1, ptr noundef @.str.3, ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !222
  %45 = icmp eq i32 %44, 2, !dbg !224
  br i1 %45, label %46, label %57, !dbg !225

46:                                               ; preds = %43
  %47 = load i32, ptr @sCount, align 4, !dbg !226
  %48 = sext i32 %47 to i64, !dbg !228
  %49 = getelementptr inbounds %struct.anon, ptr @sSet, i64 %48, !dbg !228
  %50 = call ptr @strcpy(ptr noundef nonnull %49, ptr noundef nonnull %2) #6, !dbg !229
  %51 = load i32, ptr %3, align 4, !dbg !230
  %52 = load i32, ptr @sCount, align 4, !dbg !231
  %53 = add nsw i32 %52, 1, !dbg !232
  store i32 %53, ptr @sCount, align 4, !dbg !233
  %54 = sext i32 %52 to i64, !dbg !234
  %55 = getelementptr inbounds %struct.anon, ptr @sSet, i64 %54, !dbg !234
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 64, !dbg !235
  store i32 %51, ptr %56, align 4, !dbg !236
  br label %57, !dbg !237

57:                                               ; preds = %43, %46, %30, %33
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !238
  %58 = call ptr @fgets(ptr noundef nonnull %1, i32 noundef 256, ptr noundef nonnull %19) #6, !dbg !199
  %59 = icmp ne ptr %58, null, !dbg !239
  %60 = load i32, ptr @sCount, align 4
  %61 = icmp slt i32 %60, 512
  %62 = select i1 %59, i1 %61, i1 false, !dbg !240
  br i1 %62, label %27, label %63, !dbg !240

63:                                               ; preds = %57, %21
  %64 = call i32 @fclose(ptr noundef nonnull %19) #6, !dbg !241
  br label %65, !dbg !244

65:                                               ; preds = %7, %17, %63
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !245
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !245
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #7, !dbg !245
  ret void, !dbg !246
}

; Function Attrs: noimplicitfloat
declare !dbg !247 dso_local i32 @pthread_mutex_lock(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local i32 @pthread_mutex_unlock(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SettingSave(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !256 {
    #dbg_value(ptr %0, !260, !DIExpression(), !263)
    #dbg_value(i32 %1, !261, !DIExpression(), !263)
    #dbg_value(ptr %0, !264, !DIExpression(), !272)
    #dbg_value(i64 0, !269, !DIExpression(), !272)
  %3 = icmp eq ptr %0, null, !dbg !275
  br i1 %3, label %75, label %4, !dbg !277

4:                                                ; preds = %2
  %5 = load i8, ptr %0, align 1, !dbg !278
  %6 = icmp eq i8 %5, 0, !dbg !279
  br i1 %6, label %75, label %7, !dbg !280

7:                                                ; preds = %4, %33
  %8 = phi i8 [ %35, %33 ], [ %5, %4 ]
  %9 = phi i64 [ %23, %33 ], [ 0, %4 ]
    #dbg_value(i64 %9, !269, !DIExpression(), !272)
    #dbg_value(i64 %9, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !272)
    #dbg_value(i8 %8, !270, !DIExpression(), !281)
  %10 = add i8 %8, -97, !dbg !282
  %11 = icmp ult i8 %10, 26, !dbg !282
  br i1 %11, label %17, label %12, !dbg !282

12:                                               ; preds = %7
  %13 = add i8 %8, -48, !dbg !284
  %14 = icmp ult i8 %13, 10, !dbg !284
  %15 = icmp eq i8 %8, 95
  %16 = or i1 %15, %14, !dbg !284
  br i1 %16, label %17, label %75, !dbg !284

17:                                               ; preds = %12, %7
    #dbg_value(i64 %9, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !272)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 %9, !dbg !285
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !285
  %20 = load i8, ptr %19, align 1, !dbg !285
  %21 = icmp eq i8 %20, 0, !dbg !286
  br i1 %21, label %37, label %22, !dbg !287

22:                                               ; preds = %17
    #dbg_value(i64 %9, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !272)
  %23 = add nuw nsw i64 %9, 2, !dbg !288
    #dbg_value(i64 %23, !269, !DIExpression(), !272)
    #dbg_value(i8 %20, !270, !DIExpression(), !281)
  %24 = icmp eq i64 %9, 62, !dbg !289
  br i1 %24, label %75, label %25, !dbg !290

25:                                               ; preds = %22
  %26 = add i8 %20, -97, !dbg !291
  %27 = icmp ult i8 %26, 26, !dbg !291
  br i1 %27, label %33, label %28, !dbg !291

28:                                               ; preds = %25
  %29 = add i8 %20, -48, !dbg !292
  %30 = icmp ult i8 %29, 10, !dbg !292
  %31 = icmp eq i8 %20, 95
  %32 = or i1 %31, %30, !dbg !292
  br i1 %32, label %33, label %75, !dbg !292

33:                                               ; preds = %28, %25
    #dbg_value(i64 %23, !269, !DIExpression(), !272)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 %23, !dbg !285
  %35 = load i8, ptr %34, align 1, !dbg !285
  %36 = icmp eq i8 %35, 0, !dbg !293
  br i1 %36, label %37, label %7, !dbg !294

37:                                               ; preds = %33, %17
  %38 = tail call i32 @pthread_once(ptr noundef nonnull @sOnce, ptr noundef nonnull @load) #6, !dbg !295
  %39 = tail call i32 @pthread_mutex_lock(ptr noundef nonnull @sLock) #6, !dbg !296
    #dbg_value(i32 0, !262, !DIExpression(), !263)
  %40 = load i32, ptr @sCount, align 4, !dbg !297
  %41 = icmp sgt i32 %40, 0, !dbg !300
  br i1 %41, label %42, label %56, !dbg !301

42:                                               ; preds = %37, %47
  %43 = phi i64 [ %48, %47 ], [ 0, %37 ]
    #dbg_value(i64 %43, !262, !DIExpression(), !263)
  %44 = getelementptr inbounds nuw %struct.anon, ptr @sSet, i64 %43, !dbg !302
  %45 = tail call i32 @strcmp(ptr noundef nonnull %44, ptr noundef nonnull %0) #6, !dbg !303
  %46 = icmp eq i32 %45, 0, !dbg !304
  br i1 %46, label %52, label %47, !dbg !305

47:                                               ; preds = %42
  %48 = add nuw nsw i64 %43, 1, !dbg !306
    #dbg_value(i64 %48, !262, !DIExpression(), !263)
  %49 = load i32, ptr @sCount, align 4, !dbg !297
  %50 = sext i32 %49 to i64, !dbg !307
  %51 = icmp slt i64 %48, %50, !dbg !307
  br i1 %51, label %42, label %52, !dbg !308, !llvm.loop !309

52:                                               ; preds = %42, %47
  %53 = phi i64 [ %43, %42 ], [ %48, %47 ]
  %54 = trunc i64 %53 to i32, !dbg !312
  %55 = icmp samesign ult i32 %54, 512, !dbg !313
  br i1 %55, label %56, label %73, !dbg !315

56:                                               ; preds = %37, %52
  %57 = phi i32 [ %54, %52 ], [ 0, %37 ]
  %58 = load i32, ptr @sCount, align 4, !dbg !316
  %59 = icmp eq i32 %57, %58, !dbg !319
  br i1 %59, label %62, label %60, !dbg !320

60:                                               ; preds = %56
  %61 = zext nneg i32 %57 to i64, !dbg !321
  br label %66, !dbg !320

62:                                               ; preds = %56
  %63 = add nuw nsw i32 %57, 1, !dbg !323
  store i32 %63, ptr @sCount, align 4, !dbg !325
  %64 = zext nneg i32 %57 to i64, !dbg !326
  %65 = getelementptr inbounds nuw %struct.anon, ptr @sSet, i64 %64, !dbg !326
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %65, i64 noundef 64, ptr poison, ptr noundef nonnull %0) #8, !dbg !327
  store i1 true, ptr @sDirty, align 4, !dbg !328
  br label %66, !dbg !329

66:                                               ; preds = %60, %62
  %67 = phi i64 [ %61, %60 ], [ %64, %62 ], !dbg !321
  %68 = getelementptr inbounds nuw %struct.anon, ptr @sSet, i64 %67, !dbg !321
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 64, !dbg !330
  %70 = load i32, ptr %69, align 4, !dbg !330
  %71 = icmp eq i32 %70, %1, !dbg !331
  br i1 %71, label %73, label %72, !dbg !332

72:                                               ; preds = %66
  store i32 %1, ptr %69, align 4, !dbg !333
  store i1 true, ptr @sDirty, align 4, !dbg !335
  br label %73, !dbg !336

73:                                               ; preds = %66, %72, %52
  %74 = tail call i32 @pthread_mutex_unlock(ptr noundef nonnull @sLock) #6, !dbg !337
  br label %75, !dbg !338

75:                                               ; preds = %12, %22, %28, %2, %4, %73
  ret void, !dbg !339
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr nonnull readnone captures(none) %2, ...) unnamed_addr #3 !dbg !340 {
  %4 = alloca ptr, align 8, !DIAssignID !350
    #dbg_assign(i1 poison, !348, !DIExpression(), !350, ptr %4, !DIExpression(), !351)
    #dbg_value(ptr %0, !344, !DIExpression(), !351)
    #dbg_value(i64 %1, !345, !DIExpression(), !351)
    #dbg_value(ptr @.str, !346, !DIExpression(), !351)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !352
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !353
  %5 = load ptr, ptr %4, align 8, !dbg !354
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull @.str, ptr noundef %5) #6, !dbg !355
    #dbg_value(i32 %6, !347, !DIExpression(), !351)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !356
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !357
  ret void, !dbg !358
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SettingText(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !359 {
    #dbg_value(ptr %0, !363, !DIExpression(), !368)
    #dbg_value(ptr %1, !364, !DIExpression(), !368)
    #dbg_value(ptr %2, !365, !DIExpression(), !368)
    #dbg_value(i32 %3, !366, !DIExpression(), !368)
  %5 = tail call i32 @pthread_once(ptr noundef nonnull @sOnce, ptr noundef nonnull @load) #6, !dbg !369
  %6 = tail call i32 @pthread_mutex_lock(ptr noundef nonnull @sLock) #6, !dbg !370
  %7 = sext i32 %3 to i64, !dbg !371
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %2, i64 noundef %7, ptr poison, ptr noundef %1) #8, !dbg !372
    #dbg_value(i32 0, !367, !DIExpression(), !368)
  %8 = load i32, ptr @sTextCount, align 4, !dbg !373
  %9 = icmp sgt i32 %8, 0, !dbg !376
  br i1 %9, label %10, label %22, !dbg !377

10:                                               ; preds = %4, %17
  %11 = phi i64 [ %18, %17 ], [ 0, %4 ]
    #dbg_value(i64 %11, !367, !DIExpression(), !368)
  %12 = getelementptr inbounds nuw %struct.anon.0, ptr @sText, i64 %11, !dbg !378
  %13 = tail call i32 @strcmp(ptr noundef nonnull %12, ptr noundef %0) #6, !dbg !381
  %14 = icmp eq i32 %13, 0, !dbg !382
  br i1 %14, label %15, label %17, !dbg !383

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !384
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %2, i64 noundef %7, ptr poison, ptr noundef nonnull %16) #8, !dbg !386
  br label %17, !dbg !387

17:                                               ; preds = %10, %15
  %18 = add nuw nsw i64 %11, 1, !dbg !388
    #dbg_value(i64 %18, !367, !DIExpression(), !368)
  %19 = load i32, ptr @sTextCount, align 4, !dbg !373
  %20 = sext i32 %19 to i64, !dbg !389
  %21 = icmp slt i64 %18, %20, !dbg !389
  br i1 %21, label %10, label %22, !dbg !390, !llvm.loop !391

22:                                               ; preds = %17, %4
  %23 = tail call i32 @pthread_mutex_unlock(ptr noundef nonnull @sLock) #6, !dbg !394
  ret void, !dbg !395
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SettingTextSave(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !396 {
  %3 = alloca [64 x i8], align 16, !DIAssignID !404
    #dbg_assign(i1 poison, !402, !DIExpression(), !404, ptr %3, !DIExpression(), !405)
    #dbg_value(ptr %0, !400, !DIExpression(), !405)
    #dbg_value(ptr %1, !401, !DIExpression(), !405)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !406
    #dbg_value(ptr %0, !264, !DIExpression(), !407)
    #dbg_value(i64 0, !269, !DIExpression(), !407)
  %4 = icmp eq ptr %0, null, !dbg !410
  br i1 %4, label %88, label %5, !dbg !411

5:                                                ; preds = %2
  %6 = load i8, ptr %0, align 1, !dbg !412
  %7 = icmp eq i8 %6, 0, !dbg !413
  br i1 %7, label %88, label %8, !dbg !414

8:                                                ; preds = %5, %34
  %9 = phi i8 [ %36, %34 ], [ %6, %5 ]
  %10 = phi i64 [ %24, %34 ], [ 0, %5 ]
    #dbg_value(i64 %10, !269, !DIExpression(), !407)
    #dbg_value(i64 %10, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !407)
    #dbg_value(i8 %9, !270, !DIExpression(), !415)
  %11 = add i8 %9, -97, !dbg !416
  %12 = icmp ult i8 %11, 26, !dbg !416
  br i1 %12, label %18, label %13, !dbg !416

13:                                               ; preds = %8
  %14 = add i8 %9, -48, !dbg !417
  %15 = icmp ult i8 %14, 10, !dbg !417
  %16 = icmp eq i8 %9, 95
  %17 = or i1 %16, %15, !dbg !417
  br i1 %17, label %18, label %88, !dbg !417

18:                                               ; preds = %13, %8
    #dbg_value(i64 %10, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !407)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 %10, !dbg !418
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 1, !dbg !418
  %21 = load i8, ptr %20, align 1, !dbg !418
  %22 = icmp eq i8 %21, 0, !dbg !419
  br i1 %22, label %38, label %23, !dbg !420

23:                                               ; preds = %18
    #dbg_value(i64 %10, !269, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !407)
  %24 = add nuw nsw i64 %10, 2, !dbg !421
    #dbg_value(i64 %24, !269, !DIExpression(), !407)
    #dbg_value(i8 %21, !270, !DIExpression(), !415)
  %25 = icmp eq i64 %10, 62, !dbg !422
  br i1 %25, label %88, label %26, !dbg !423

26:                                               ; preds = %23
  %27 = add i8 %21, -97, !dbg !424
  %28 = icmp ult i8 %27, 26, !dbg !424
  br i1 %28, label %34, label %29, !dbg !424

29:                                               ; preds = %26
  %30 = add i8 %21, -48, !dbg !425
  %31 = icmp ult i8 %30, 10, !dbg !425
  %32 = icmp eq i8 %21, 95
  %33 = or i1 %32, %31, !dbg !425
  br i1 %33, label %34, label %88, !dbg !425

34:                                               ; preds = %29, %26
    #dbg_value(i64 %24, !269, !DIExpression(), !407)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 %24, !dbg !418
  %36 = load i8, ptr %35, align 1, !dbg !418
  %37 = icmp eq i8 %36, 0, !dbg !426
  br i1 %37, label %38, label %8, !dbg !427

38:                                               ; preds = %34, %18
  %39 = icmp eq ptr %1, null
  br i1 %39, label %88, label %40, !dbg !428

40:                                               ; preds = %38
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 64, ptr poison, ptr noundef nonnull %1) #8, !dbg !429
    #dbg_value(i32 0, !403, !DIExpression(), !405)
  br label %41, !dbg !430

41:                                               ; preds = %47, %40
  %42 = phi i64 [ %49, %47 ], [ 0, %40 ], !dbg !432
    #dbg_value(i64 %42, !403, !DIExpression(), !405)
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 %42, !dbg !433
  %44 = load i8, ptr %43, align 1, !dbg !433
  switch i8 %44, label %45 [
    i8 0, label %50
    i8 34, label %47
    i8 10, label %46
    i8 13, label %46
  ], !dbg !435

45:                                               ; preds = %41
  br label %47, !dbg !436

46:                                               ; preds = %41, %41
  br label %47, !dbg !438

47:                                               ; preds = %41, %46, %45
  %48 = phi i8 [ 39, %41 ], [ %44, %45 ], [ 32, %46 ], !dbg !439
  store i8 %48, ptr %43, align 1, !dbg !438
  %49 = add nuw nsw i64 %42, 1, !dbg !440
    #dbg_value(i64 %49, !403, !DIExpression(), !405)
  br label %41, !dbg !441, !llvm.loop !442

50:                                               ; preds = %41
  %51 = call i32 @pthread_once(ptr noundef nonnull @sOnce, ptr noundef nonnull @load) #6, !dbg !445
  %52 = call i32 @pthread_mutex_lock(ptr noundef nonnull @sLock) #6, !dbg !446
    #dbg_value(i32 0, !403, !DIExpression(), !405)
  %53 = load i32, ptr @sTextCount, align 4, !dbg !447
  %54 = icmp sgt i32 %53, 0, !dbg !450
  br i1 %54, label %55, label %69, !dbg !451

55:                                               ; preds = %50, %60
  %56 = phi i64 [ %61, %60 ], [ 0, %50 ]
    #dbg_value(i64 %56, !403, !DIExpression(), !405)
  %57 = getelementptr inbounds nuw %struct.anon.0, ptr @sText, i64 %56, !dbg !452
  %58 = call i32 @strcmp(ptr noundef nonnull %57, ptr noundef nonnull %0) #6, !dbg !453
  %59 = icmp eq i32 %58, 0, !dbg !454
  br i1 %59, label %65, label %60, !dbg !455

60:                                               ; preds = %55
  %61 = add nuw nsw i64 %56, 1, !dbg !456
    #dbg_value(i64 %61, !403, !DIExpression(), !405)
  %62 = load i32, ptr @sTextCount, align 4, !dbg !447
  %63 = sext i32 %62 to i64, !dbg !457
  %64 = icmp slt i64 %61, %63, !dbg !457
  br i1 %64, label %55, label %65, !dbg !458, !llvm.loop !459

65:                                               ; preds = %55, %60
  %66 = phi i64 [ %56, %55 ], [ %61, %60 ]
  %67 = trunc i64 %66 to i32, !dbg !462
  %68 = icmp samesign ult i32 %67, 8, !dbg !463
  br i1 %68, label %69, label %86, !dbg !465

69:                                               ; preds = %50, %65
  %70 = phi i32 [ %67, %65 ], [ 0, %50 ]
  %71 = load i32, ptr @sTextCount, align 4, !dbg !466
  %72 = icmp eq i32 %70, %71, !dbg !469
  %73 = zext nneg i32 %70 to i64, !dbg !470
  br i1 %72, label %74, label %79, !dbg !471

74:                                               ; preds = %69
  %75 = getelementptr inbounds nuw %struct.anon.0, ptr @sText, i64 %73, !dbg !472
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %75, i64 noundef 64, ptr poison, ptr noundef nonnull %0) #8, !dbg !474
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 64, !dbg !475
  store i8 0, ptr %76, align 16, !dbg !476
  %77 = load i32, ptr @sTextCount, align 4, !dbg !477
  %78 = add nsw i32 %77, 1, !dbg !478
  store i32 %78, ptr @sTextCount, align 4, !dbg !479
  store i1 true, ptr @sDirty, align 4, !dbg !480
  br label %79, !dbg !481

79:                                               ; preds = %69, %74
  %80 = getelementptr inbounds nuw %struct.anon.0, ptr @sText, i64 %73, !dbg !482
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 64, !dbg !484
  %82 = call i32 @strcmp(ptr noundef nonnull %81, ptr noundef nonnull %3) #6, !dbg !485
  %83 = icmp eq i32 %82, 0, !dbg !486
  br i1 %83, label %86, label %84, !dbg !487

84:                                               ; preds = %79
  %85 = call ptr @strcpy(ptr noundef nonnull %81, ptr noundef nonnull %3) #6, !dbg !488
  store i1 true, ptr @sDirty, align 4, !dbg !490
  br label %86, !dbg !491

86:                                               ; preds = %79, %84, %65
  %87 = call i32 @pthread_mutex_unlock(ptr noundef nonnull @sLock) #6, !dbg !492
  br label %88, !dbg !493

88:                                               ; preds = %13, %23, %29, %2, %5, %38, %86
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !493
  ret void, !dbg !494
}

; Function Attrs: noimplicitfloat
declare !dbg !495 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SettingsWrite() local_unnamed_addr #0 !dbg !500 {
  %1 = tail call fastcc i32 @settings_write(i32 noundef 0) #8, !dbg !501
  ret void, !dbg !502
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @settings_write(i32 noundef range(i32 0, 2) %0) unnamed_addr #0 !dbg !503 {
    #dbg_value(i32 %0, !507, !DIExpression(), !511)
    #dbg_value(i32 1, !510, !DIExpression(), !511)
  %2 = tail call i32 @pthread_once(ptr noundef nonnull @sOnce, ptr noundef nonnull @load) #6, !dbg !512
  %3 = tail call i32 @pthread_mutex_lock(ptr noundef nonnull @sLock) #6, !dbg !513
  %4 = icmp eq i32 %0, 0, !dbg !514
  br i1 %4, label %6, label %5, !dbg !516

5:                                                ; preds = %1
  store i1 true, ptr @sDirty, align 4, !dbg !517
  br label %8, !dbg !518

6:                                                ; preds = %1
  %7 = load i1, ptr @sDirty, align 4, !dbg !519
  br i1 %7, label %8, label %66, !dbg !518

8:                                                ; preds = %5, %6
  %9 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #6, !dbg !520
    #dbg_value(ptr %9, !179, !DIExpression(), !522)
  %10 = icmp eq ptr %9, null, !dbg !523
  br i1 %10, label %14, label %11, !dbg !524

11:                                               ; preds = %8
  %12 = load i8, ptr %9, align 1, !dbg !525
  %13 = icmp eq i8 %12, 0, !dbg !526
  br i1 %13, label %64, label %14, !dbg !527

14:                                               ; preds = %11, %8
  %15 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #6, !dbg !528
    #dbg_value(ptr %15, !179, !DIExpression(), !530)
  %16 = icmp eq ptr %15, null, !dbg !531
  br i1 %16, label %21, label %17, !dbg !532

17:                                               ; preds = %14
  %18 = load i8, ptr %15, align 1, !dbg !533
  %19 = icmp eq i8 %18, 0, !dbg !534
  %20 = select i1 %19, ptr null, ptr %15, !dbg !535
  br label %21, !dbg !536

21:                                               ; preds = %17, %14
  %22 = phi ptr [ %20, %17 ], [ @.str.5, %14 ], !dbg !537
  %23 = tail call ptr @fopen(ptr noundef %22, ptr noundef nonnull @.str.6) #6, !dbg !538
    #dbg_value(ptr %23, !508, !DIExpression(), !511)
  %24 = icmp eq ptr %23, null, !dbg !539
  br i1 %24, label %64, label %25, !dbg !541

25:                                               ; preds = %21
    #dbg_value(i32 1, !510, !DIExpression(), !511)
    #dbg_value(i32 0, !509, !DIExpression(), !511)
  %26 = load i32, ptr @sCount, align 4, !dbg !542
  %27 = icmp sgt i32 %26, 0, !dbg !546
  br i1 %27, label %32, label %28, !dbg !547

28:                                               ; preds = %32, %25
  %29 = phi i32 [ 1, %25 ], [ %40, %32 ], !dbg !511
    #dbg_value(i32 %29, !510, !DIExpression(), !511)
    #dbg_value(i32 0, !509, !DIExpression(), !511)
  %30 = load i32, ptr @sTextCount, align 4, !dbg !548
  %31 = icmp sgt i32 %30, 0, !dbg !551
  br i1 %31, label %45, label %57, !dbg !552

32:                                               ; preds = %25, %32
  %33 = phi i64 [ %41, %32 ], [ 0, %25 ]
  %34 = phi i32 [ %40, %32 ], [ 1, %25 ]
    #dbg_value(i32 %34, !510, !DIExpression(), !511)
    #dbg_value(i64 %33, !509, !DIExpression(), !511)
  %35 = getelementptr inbounds nuw %struct.anon, ptr @sSet, i64 %33, !dbg !553
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 64, !dbg !556
  %37 = load i32, ptr %36, align 4, !dbg !556
  %38 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %23, ptr noundef @.str.7, ptr noundef nonnull %35, i32 noundef %37) #8, !dbg !557
  %39 = icmp slt i32 %38, 0, !dbg !558
  %40 = select i1 %39, i32 0, i32 %34, !dbg !559
    #dbg_value(i32 %40, !510, !DIExpression(), !511)
  %41 = add nuw nsw i64 %33, 1, !dbg !560
    #dbg_value(i64 %41, !509, !DIExpression(), !511)
  %42 = load i32, ptr @sCount, align 4, !dbg !542
  %43 = sext i32 %42 to i64, !dbg !561
  %44 = icmp slt i64 %41, %43, !dbg !561
  br i1 %44, label %32, label %28, !dbg !562, !llvm.loop !563

45:                                               ; preds = %28, %45
  %46 = phi i64 [ %53, %45 ], [ 0, %28 ]
  %47 = phi i32 [ %52, %45 ], [ %29, %28 ]
    #dbg_value(i32 %47, !510, !DIExpression(), !511)
    #dbg_value(i64 %46, !509, !DIExpression(), !511)
  %48 = getelementptr inbounds nuw %struct.anon.0, ptr @sText, i64 %46, !dbg !566
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 64, !dbg !569
  %50 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %23, ptr noundef @.str.8, ptr noundef nonnull %48, ptr noundef nonnull %49) #8, !dbg !570
  %51 = icmp slt i32 %50, 0, !dbg !571
  %52 = select i1 %51, i32 0, i32 %47, !dbg !572
    #dbg_value(i32 %52, !510, !DIExpression(), !511)
  %53 = add nuw nsw i64 %46, 1, !dbg !573
    #dbg_value(i64 %53, !509, !DIExpression(), !511)
  %54 = load i32, ptr @sTextCount, align 4, !dbg !548
  %55 = sext i32 %54 to i64, !dbg !574
  %56 = icmp slt i64 %53, %55, !dbg !574
  br i1 %56, label %45, label %57, !dbg !575, !llvm.loop !576

57:                                               ; preds = %45, %28
  %58 = phi i32 [ %29, %28 ], [ %52, %45 ], !dbg !511
  %59 = tail call i32 @fclose(ptr noundef nonnull %23) #6, !dbg !579
  %60 = icmp ne i32 %59, 0, !dbg !581
    #dbg_value(i32 poison, !510, !DIExpression(), !511)
  %61 = icmp eq i32 %58, 0, !dbg !582
  %62 = select i1 %60, i1 true, i1 %61, !dbg !582
  br i1 %62, label %64, label %63, !dbg !584

63:                                               ; preds = %57
  store i1 false, ptr @sDirty, align 4, !dbg !585
  br label %66, !dbg !586

64:                                               ; preds = %11, %57, %21
  %65 = load i1, ptr @sDirty, align 4, !dbg !587
  br i1 %65, label %73, label %66, !dbg !586

66:                                               ; preds = %6, %63, %64
  %67 = tail call ptr @getenv(ptr noundef nonnull @.str.4) #6, !dbg !588
    #dbg_value(ptr %67, !179, !DIExpression(), !590)
  %68 = icmp eq ptr %67, null, !dbg !591
  br i1 %68, label %73, label %69, !dbg !592

69:                                               ; preds = %66
  %70 = load i8, ptr %67, align 1, !dbg !593
  %71 = icmp ne i8 %70, 0, !dbg !594
  %72 = zext i1 %71 to i32, !dbg !595
  br label %73, !dbg !596

73:                                               ; preds = %69, %66, %64
  %74 = phi i32 [ 0, %64 ], [ %72, %69 ], [ 1, %66 ], !dbg !511
    #dbg_value(i32 %74, !510, !DIExpression(), !511)
  %75 = tail call i32 @pthread_mutex_unlock(ptr noundef nonnull @sLock) #6, !dbg !597
  ret i32 %74, !dbg !598
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_SettingsFlush() local_unnamed_addr #0 !dbg !599 {
  %1 = tail call fastcc i32 @settings_write(i32 noundef 1) #8, !dbg !602
  ret i32 %1, !dbg !603
}

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @sscanf(ptr noundef nonnull %0, ptr noundef nonnull %1, ...) unnamed_addr #3 !dbg !611 {
  %3 = alloca ptr, align 8, !DIAssignID !619
    #dbg_assign(i1 poison, !618, !DIExpression(), !619, ptr %3, !DIExpression(), !620)
    #dbg_value(ptr %0, !615, !DIExpression(), !620)
    #dbg_value(ptr %1, !616, !DIExpression(), !620)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !621
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !622
  %4 = load ptr, ptr %3, align 8, !dbg !623
  %5 = call i32 @__mingw_vsscanf(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef %4) #6, !dbg !624
    #dbg_value(i32 %5, !617, !DIExpression(), !620)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !625
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !626
  ret i32 %5, !dbg !627
}

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local i32 @__mingw_vsscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @fprintf(ptr noundef nonnull %0, ptr noundef nonnull %1, ...) unnamed_addr #3 !dbg !644 {
  %3 = alloca ptr, align 8, !DIAssignID !652
    #dbg_assign(i1 poison, !651, !DIExpression(), !652, ptr %3, !DIExpression(), !653)
    #dbg_value(ptr %0, !648, !DIExpression(), !653)
    #dbg_value(ptr %1, !649, !DIExpression(), !653)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !654
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !655
  %4 = load ptr, ptr %3, align 8, !dbg !656
  %5 = call i32 @__mingw_vfprintf(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef %4) #6, !dbg !657
    #dbg_value(i32 %5, !650, !DIExpression(), !653)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !658
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !659
  ret i32 %5, !dbg !660
}

; Function Attrs: noimplicitfloat nounwind
declare !dbg !661 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!90, !91, !92, !93, !94, !95, !96}
!llvm.ident = !{!97}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sOnce", scope: !2, file: !18, line: 27, type: !87, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_settings.c", directory: "/src")
!4 = !{!5, !8, !9, !14}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "")
!7 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_mutex_t", file: !10, line: 269, baseType: !11)
!10 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/pthread.h", directory: "")
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !12, line: 67, baseType: !13)
!12 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!13 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!14 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!15 = !{!16, !23, !36, !45, !47, !49, !0, !51, !56, !61, !66, !71, !73, !75, !77, !82}
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !18, line: 96, type: !19, isLocal: true, isDefinition: true)
!18 = !DIFile(filename: "port/src/plat_settings.c", directory: "/src")
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 24, elements: !21)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !{!22}
!22 = !DISubrange(count: 3)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "sSet", scope: !2, file: !18, line: 19, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 278528, elements: !34)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !18, line: 19, size: 544, elements: !27)
!27 = !{!28, !32}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !26, file: !18, line: 19, baseType: !29, size: 512)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 512, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 64)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !26, file: !18, line: 19, baseType: !33, size: 32, offset: 512)
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !{!35}
!35 = !DISubrange(count: 512)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "sText", scope: !2, file: !18, line: 23, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 8192, elements: !43)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !18, line: 23, size: 1024, elements: !40)
!40 = !{!41, !42}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !39, file: !18, line: 23, baseType: !29, size: 512)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !39, file: !18, line: 23, baseType: !29, size: 512, offset: 512)
!43 = !{!44}
!44 = !DISubrange(count: 8)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "sTextCount", scope: !2, file: !18, line: 24, type: !33, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "sDirty", scope: !2, file: !18, line: 25, type: !33, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "sCount", scope: !2, file: !18, line: 26, type: !33, isLocal: true, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !18, line: 38, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 16, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 2)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !18, line: 42, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 192, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 24)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !18, line: 47, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 136, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 17)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !18, line: 31, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 104, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 13)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !18, line: 32, type: !63, isLocal: true, isDefinition: true)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "sLock", scope: !2, file: !18, line: 28, type: !9, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !18, line: 158, type: !53, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !18, line: 161, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 56, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 7)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !18, line: 164, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 72, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 9)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_once_t", file: !10, line: 180, baseType: !88)
!88 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!89 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!90 = !{i32 7, !"Dwarf Version", i32 4}
!91 = !{i32 2, !"Debug Info Version", i32 3}
!92 = !{i32 1, !"wchar_size", i32 2}
!93 = !{i32 8, !"PIC Level", i32 2}
!94 = !{i32 7, !"uwtable", i32 2}
!95 = !{i32 1, !"MaxTLSAlign", i32 65536}
!96 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!97 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!98 = distinct !DISubprogram(name: "Port_Setting", scope: !18, file: !18, line: 70, type: !99, scopeLine: 70, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !103, keyInstructions: true)
!99 = !DISubroutineType(types: !100)
!100 = !{!33, !101, !33}
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!102 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !20)
!103 = !{!104, !105, !106, !107}
!104 = !DILocalVariable(name: "name", arg: 1, scope: !98, file: !18, line: 70, type: !101)
!105 = !DILocalVariable(name: "def", arg: 2, scope: !98, file: !18, line: 70, type: !33)
!106 = !DILocalVariable(name: "i", scope: !98, file: !18, line: 71, type: !33)
!107 = !DILocalVariable(name: "v", scope: !98, file: !18, line: 71, type: !33)
!108 = !DILocation(line: 0, scope: !98)
!109 = !DILocation(line: 73, column: 5, scope: !98)
!110 = !DILocation(line: 74, column: 5, scope: !98)
!111 = !DILocation(line: 75, column: 21, scope: !112)
!112 = distinct !DILexicalBlock(scope: !113, file: !18, line: 75, column: 5)
!113 = distinct !DILexicalBlock(scope: !98, file: !18, line: 75, column: 5)
!114 = !DILocation(line: 75, column: 19, scope: !112, atomGroup: 34, atomRank: 1)
!115 = !DILocation(line: 75, column: 5, scope: !113, atomGroup: 35, atomRank: 1)
!116 = !DILocation(line: 76, column: 20, scope: !117)
!117 = distinct !DILexicalBlock(scope: !118, file: !18, line: 76, column: 13)
!118 = distinct !DILexicalBlock(scope: !112, file: !18, line: 75, column: 34)
!119 = !DILocation(line: 76, column: 13, scope: !117)
!120 = !DILocation(line: 76, column: 40, scope: !117, atomGroup: 5, atomRank: 2)
!121 = !DILocation(line: 76, column: 40, scope: !117, atomGroup: 5, atomRank: 1)
!122 = !DILocation(line: 77, column: 25, scope: !123)
!123 = distinct !DILexicalBlock(scope: !117, file: !18, line: 76, column: 46)
!124 = !DILocation(line: 77, column: 25, scope: !123, atomGroup: 6, atomRank: 2)
!125 = !DILocation(line: 78, column: 9, scope: !123)
!126 = !DILocation(line: 75, column: 30, scope: !112, atomGroup: 7, atomRank: 2)
!127 = !DILocation(line: 75, column: 19, scope: !112, atomGroup: 3, atomRank: 1)
!128 = !DILocation(line: 75, column: 5, scope: !113, atomGroup: 4, atomRank: 1)
!129 = distinct !{!129, !130, !131}
!130 = !DILocation(line: 75, column: 5, scope: !113)
!131 = !DILocation(line: 79, column: 5, scope: !113)
!132 = !DILocation(line: 80, column: 5, scope: !98)
!133 = !DILocation(line: 81, column: 5, scope: !98, atomGroup: 10, atomRank: 1)
!134 = !DISubprogram(name: "pthread_once", scope: !10, file: !10, line: 298, type: !135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!135 = !DISubroutineType(types: !136)
!136 = !{!33, !137, !138}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 64)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!139 = !DISubroutineType(types: !140)
!140 = !{null}
!141 = distinct !DISubprogram(name: "load", scope: !18, file: !18, line: 35, type: !139, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !142, keyInstructions: true)
!142 = !{!143, !147, !148, !149, !164}
!143 = !DILocalVariable(name: "line", scope: !141, file: !18, line: 36, type: !144)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 2048, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 256)
!147 = !DILocalVariable(name: "name", scope: !141, file: !18, line: 36, type: !29)
!148 = !DILocalVariable(name: "value", scope: !141, file: !18, line: 37, type: !33)
!149 = !DILocalVariable(name: "fp", scope: !141, file: !18, line: 38, type: !150)
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 64)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !152, line: 34, baseType: !153)
!152 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !152, line: 24, size: 384, align: 64, elements: !154)
!154 = !{!155, !157, !158, !159, !160, !161, !162, !163}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !153, file: !152, line: 25, baseType: !156, size: 64)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !153, file: !152, line: 26, baseType: !33, size: 32, offset: 64)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !153, file: !152, line: 27, baseType: !156, size: 64, offset: 128)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !153, file: !152, line: 28, baseType: !33, size: 32, offset: 192)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !153, file: !152, line: 29, baseType: !33, size: 32, offset: 224)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !153, file: !152, line: 30, baseType: !33, size: 32, offset: 256)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !153, file: !152, line: 31, baseType: !33, size: 32, offset: 288)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !153, file: !152, line: 32, baseType: !156, size: 64, offset: 320)
!164 = !DILocalVariable(name: "text", scope: !165, file: !18, line: 41, type: !29)
!165 = distinct !DILexicalBlock(scope: !141, file: !18, line: 40, column: 93)
!166 = distinct !DIAssignID()
!167 = !DILocation(line: 0, scope: !141)
!168 = distinct !DIAssignID()
!169 = distinct !DIAssignID()
!170 = distinct !DIAssignID()
!171 = !DILocation(line: 0, scope: !165)
!172 = !DILocation(line: 36, column: 5, scope: !141)
!173 = !DILocation(line: 37, column: 5, scope: !141)
!174 = !DILocation(line: 31, column: 21, scope: !175, inlinedAt: !180, atomGroup: 1, atomRank: 2)
!175 = distinct !DISubprogram(name: "path", scope: !18, file: !18, line: 30, type: !176, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !178, keyInstructions: true)
!176 = !DISubroutineType(types: !177)
!177 = !{!101}
!178 = !{!179}
!179 = !DILocalVariable(name: "p", scope: !175, file: !18, line: 31, type: !101)
!180 = distinct !DILocation(line: 38, column: 16, scope: !141)
!181 = !DILocation(line: 0, scope: !175, inlinedAt: !180)
!182 = !DILocation(line: 32, column: 14, scope: !175, inlinedAt: !180, atomGroup: 3, atomRank: 2)
!183 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !180, atomGroup: 3, atomRank: 1)
!184 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !180)
!185 = !DILocation(line: 32, column: 56, scope: !175, inlinedAt: !180, atomGroup: 4, atomRank: 2)
!186 = !DILocation(line: 32, scope: !175, inlinedAt: !180, atomGroup: 4, atomRank: 1)
!187 = !DILocation(line: 31, column: 21, scope: !175, inlinedAt: !188, atomGroup: 1, atomRank: 2)
!188 = distinct !DILocation(line: 38, column: 45, scope: !141)
!189 = !DILocation(line: 0, scope: !175, inlinedAt: !188)
!190 = !DILocation(line: 32, column: 14, scope: !175, inlinedAt: !188, atomGroup: 3, atomRank: 2)
!191 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !188, atomGroup: 3, atomRank: 1)
!192 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !188)
!193 = !DILocation(line: 32, column: 56, scope: !175, inlinedAt: !188, atomGroup: 4, atomRank: 2)
!194 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !188, atomGroup: 4, atomRank: 1)
!195 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !188)
!196 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !188, atomGroup: 5, atomRank: 2)
!197 = !DILocation(line: 38, column: 39, scope: !141)
!198 = !DILocation(line: 40, column: 29, scope: !141, atomGroup: 32, atomRank: 1)
!199 = !DILocation(line: 40, column: 32, scope: !141)
!200 = !DILocation(line: 40, column: 62, scope: !141, atomGroup: 56, atomRank: 2)
!201 = !DILocation(line: 40, column: 76, scope: !141, atomGroup: 56, atomRank: 1)
!202 = !DILocation(line: 41, column: 9, scope: !165)
!203 = !DILocation(line: 42, column: 13, scope: !204)
!204 = distinct !DILexicalBlock(scope: !165, file: !18, line: 42, column: 13)
!205 = !DILocation(line: 42, column: 68, scope: !204, atomGroup: 6, atomRank: 2)
!206 = !DILocation(line: 42, column: 68, scope: !204, atomGroup: 6, atomRank: 1)
!207 = !DILocation(line: 43, column: 17, scope: !208)
!208 = distinct !DILexicalBlock(scope: !209, file: !18, line: 43, column: 17)
!209 = distinct !DILexicalBlock(scope: !204, file: !18, line: 42, column: 74)
!210 = !DILocation(line: 43, column: 28, scope: !208, atomGroup: 7, atomRank: 2)
!211 = !DILocation(line: 43, column: 28, scope: !208, atomGroup: 7, atomRank: 1)
!212 = !DILocation(line: 44, column: 24, scope: !213)
!213 = distinct !DILexicalBlock(scope: !208, file: !18, line: 43, column: 33)
!214 = !DILocation(line: 44, column: 17, scope: !213)
!215 = !DILocation(line: 45, column: 40, scope: !213)
!216 = !DILocation(line: 45, column: 40, scope: !213, atomGroup: 8, atomRank: 2)
!217 = !DILocation(line: 45, column: 40, scope: !213, atomGroup: 8, atomRank: 1)
!218 = !DILocation(line: 45, column: 24, scope: !213)
!219 = !DILocation(line: 45, column: 44, scope: !213)
!220 = !DILocation(line: 45, column: 17, scope: !213)
!221 = !DILocation(line: 46, column: 13, scope: !213)
!222 = !DILocation(line: 47, column: 20, scope: !223)
!223 = distinct !DILexicalBlock(scope: !204, file: !18, line: 47, column: 20)
!224 = !DILocation(line: 47, column: 67, scope: !223, atomGroup: 9, atomRank: 2)
!225 = !DILocation(line: 47, column: 67, scope: !223, atomGroup: 9, atomRank: 1)
!226 = !DILocation(line: 48, column: 25, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !18, line: 47, column: 73)
!228 = !DILocation(line: 48, column: 20, scope: !227)
!229 = !DILocation(line: 48, column: 13, scope: !227)
!230 = !DILocation(line: 49, column: 36, scope: !227, atomGroup: 10, atomRank: 2)
!231 = !DILocation(line: 49, column: 24, scope: !227)
!232 = !DILocation(line: 49, column: 24, scope: !227, atomGroup: 11, atomRank: 2)
!233 = !DILocation(line: 49, column: 24, scope: !227, atomGroup: 11, atomRank: 1)
!234 = !DILocation(line: 49, column: 13, scope: !227)
!235 = !DILocation(line: 49, column: 28, scope: !227)
!236 = !DILocation(line: 49, column: 34, scope: !227, atomGroup: 10, atomRank: 1)
!237 = !DILocation(line: 50, column: 9, scope: !227)
!238 = !DILocation(line: 51, column: 5, scope: !141)
!239 = !DILocation(line: 40, column: 62, scope: !141, atomGroup: 4, atomRank: 2)
!240 = !DILocation(line: 40, column: 76, scope: !141, atomGroup: 4, atomRank: 1)
!241 = !DILocation(line: 53, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !243, file: !18, line: 52, column: 27)
!243 = distinct !DILexicalBlock(scope: !141, file: !18, line: 52, column: 9)
!244 = !DILocation(line: 54, column: 5, scope: !242)
!245 = !DILocation(line: 55, column: 1, scope: !141)
!246 = !DILocation(line: 55, column: 1, scope: !141, atomGroup: 13, atomRank: 1)
!247 = !DISubprogram(name: "pthread_mutex_lock", scope: !10, file: !10, line: 339, type: !248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!248 = !DISubroutineType(types: !249)
!249 = !{!33, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!251 = !DISubprogram(name: "strcmp", scope: !252, file: !252, line: 63, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!253 = !DISubroutineType(types: !254)
!254 = !{!33, !101, !101}
!255 = !DISubprogram(name: "pthread_mutex_unlock", scope: !10, file: !10, line: 341, type: !248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = distinct !DISubprogram(name: "Port_SettingSave", scope: !18, file: !18, line: 85, type: !257, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !259, keyInstructions: true)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !101, !33}
!259 = !{!260, !261, !262}
!260 = !DILocalVariable(name: "name", arg: 1, scope: !256, file: !18, line: 85, type: !101)
!261 = !DILocalVariable(name: "value", arg: 2, scope: !256, file: !18, line: 85, type: !33)
!262 = !DILocalVariable(name: "i", scope: !256, file: !18, line: 86, type: !33)
!263 = !DILocation(line: 0, scope: !256)
!264 = !DILocalVariable(name: "name", arg: 1, scope: !265, file: !18, line: 58, type: !101)
!265 = distinct !DISubprogram(name: "valid_name", scope: !18, file: !18, line: 58, type: !266, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !268, keyInstructions: true)
!266 = !DISubroutineType(types: !267)
!267 = !{!33, !101}
!268 = !{!264, !269, !270}
!269 = !DILocalVariable(name: "n", scope: !265, file: !18, line: 59, type: !5)
!270 = !DILocalVariable(name: "c", scope: !271, file: !18, line: 62, type: !14)
!271 = distinct !DILexicalBlock(scope: !265, file: !18, line: 61, column: 29)
!272 = !DILocation(line: 0, scope: !265, inlinedAt: !273)
!273 = distinct !DILocation(line: 88, column: 10, scope: !274)
!274 = distinct !DILexicalBlock(scope: !256, file: !18, line: 88, column: 9)
!275 = !DILocation(line: 60, column: 14, scope: !276, inlinedAt: !273, atomGroup: 2, atomRank: 2)
!276 = distinct !DILexicalBlock(scope: !265, file: !18, line: 60, column: 9)
!277 = !DILocation(line: 60, column: 28, scope: !276, inlinedAt: !273, atomGroup: 2, atomRank: 1)
!278 = !DILocation(line: 60, column: 31, scope: !276, inlinedAt: !273)
!279 = !DILocation(line: 60, column: 39, scope: !276, inlinedAt: !273, atomGroup: 3, atomRank: 2)
!280 = !DILocation(line: 60, column: 28, scope: !276, inlinedAt: !273, atomGroup: 3, atomRank: 1)
!281 = !DILocation(line: 0, scope: !271, inlinedAt: !273)
!282 = !DILocation(line: 63, column: 36, scope: !283, inlinedAt: !273, atomGroup: 10, atomRank: 1)
!283 = distinct !DILexicalBlock(scope: !271, file: !18, line: 63, column: 13)
!284 = !DILocation(line: 64, column: 23, scope: !283, inlinedAt: !273, atomGroup: 12, atomRank: 1)
!285 = !DILocation(line: 61, column: 12, scope: !265, inlinedAt: !273)
!286 = !DILocation(line: 61, column: 20, scope: !265, inlinedAt: !273, atomGroup: 5, atomRank: 1)
!287 = !DILocation(line: 61, column: 5, scope: !265, inlinedAt: !273, atomGroup: 6, atomRank: 1)
!288 = !DILocation(line: 62, column: 48, scope: !271, inlinedAt: !273, atomGroup: 57, atomRank: 2)
!289 = !DILocation(line: 63, column: 15, scope: !283, inlinedAt: !273, atomGroup: 58, atomRank: 2)
!290 = !DILocation(line: 63, column: 21, scope: !283, inlinedAt: !273, atomGroup: 58, atomRank: 1)
!291 = !DILocation(line: 63, column: 36, scope: !283, inlinedAt: !273, atomGroup: 59, atomRank: 1)
!292 = !DILocation(line: 64, column: 23, scope: !283, inlinedAt: !273, atomGroup: 60, atomRank: 1)
!293 = !DILocation(line: 61, column: 20, scope: !265, inlinedAt: !273, atomGroup: 61, atomRank: 1)
!294 = !DILocation(line: 61, column: 5, scope: !265, inlinedAt: !273, atomGroup: 62, atomRank: 1)
!295 = !DILocation(line: 90, column: 5, scope: !256)
!296 = !DILocation(line: 91, column: 5, scope: !256)
!297 = !DILocation(line: 92, column: 21, scope: !298)
!298 = distinct !DILexicalBlock(scope: !299, file: !18, line: 92, column: 5)
!299 = distinct !DILexicalBlock(scope: !256, file: !18, line: 92, column: 5)
!300 = !DILocation(line: 92, column: 19, scope: !298, atomGroup: 39, atomRank: 2)
!301 = !DILocation(line: 92, column: 28, scope: !298, atomGroup: 39, atomRank: 1)
!302 = !DILocation(line: 92, column: 38, scope: !298)
!303 = !DILocation(line: 92, column: 31, scope: !298)
!304 = !DILocation(line: 92, column: 58, scope: !298)
!305 = !DILocation(line: 92, column: 5, scope: !299, atomGroup: 5, atomRank: 1)
!306 = !DILocation(line: 92, column: 65, scope: !298, atomGroup: 6, atomRank: 2)
!307 = !DILocation(line: 92, column: 19, scope: !298, atomGroup: 4, atomRank: 2)
!308 = !DILocation(line: 92, column: 28, scope: !298, atomGroup: 4, atomRank: 1)
!309 = distinct !{!309, !310, !311}
!310 = !DILocation(line: 92, column: 5, scope: !299)
!311 = !DILocation(line: 93, column: 5, scope: !299)
!312 = !DILocation(line: 92, scope: !299, atomGroup: 5, atomRank: 1)
!313 = !DILocation(line: 94, column: 11, scope: !314, atomGroup: 8, atomRank: 2)
!314 = distinct !DILexicalBlock(scope: !256, file: !18, line: 94, column: 9)
!315 = !DILocation(line: 94, column: 11, scope: !314, atomGroup: 8, atomRank: 1)
!316 = !DILocation(line: 95, column: 18, scope: !317)
!317 = distinct !DILexicalBlock(scope: !318, file: !18, line: 95, column: 13)
!318 = distinct !DILexicalBlock(scope: !314, file: !18, line: 94, column: 18)
!319 = !DILocation(line: 95, column: 15, scope: !317, atomGroup: 9, atomRank: 2)
!320 = !DILocation(line: 95, column: 15, scope: !317, atomGroup: 9, atomRank: 1)
!321 = !DILocation(line: 99, column: 13, scope: !322)
!322 = distinct !DILexicalBlock(scope: !318, file: !18, line: 99, column: 13)
!323 = !DILocation(line: 96, column: 33, scope: !324, atomGroup: 10, atomRank: 2)
!324 = distinct !DILexicalBlock(scope: !317, file: !18, line: 95, column: 26)
!325 = !DILocation(line: 96, column: 33, scope: !324, atomGroup: 10, atomRank: 1)
!326 = !DILocation(line: 96, column: 22, scope: !324)
!327 = !DILocation(line: 96, column: 13, scope: !324)
!328 = !DILocation(line: 97, column: 20, scope: !324, atomGroup: 11, atomRank: 1)
!329 = !DILocation(line: 98, column: 9, scope: !324)
!330 = !DILocation(line: 99, column: 21, scope: !322)
!331 = !DILocation(line: 99, column: 27, scope: !322, atomGroup: 12, atomRank: 2)
!332 = !DILocation(line: 99, column: 27, scope: !322, atomGroup: 12, atomRank: 1)
!333 = !DILocation(line: 100, column: 27, scope: !334, atomGroup: 13, atomRank: 1)
!334 = distinct !DILexicalBlock(scope: !322, file: !18, line: 99, column: 37)
!335 = !DILocation(line: 101, column: 20, scope: !334, atomGroup: 14, atomRank: 1)
!336 = !DILocation(line: 102, column: 9, scope: !334)
!337 = !DILocation(line: 104, column: 5, scope: !256)
!338 = !DILocation(line: 105, column: 1, scope: !256)
!339 = !DILocation(line: 105, column: 1, scope: !256, atomGroup: 15, atomRank: 1)
!340 = distinct !DISubprogram(name: "snprintf", scope: !152, file: !152, line: 437, type: !341, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !343, keyInstructions: true)
!341 = !DISubroutineType(cc: DW_CC_nocall, types: !342)
!342 = !{!33, !156, !5, !101, null}
!343 = !{!344, !345, !346, !347, !348}
!344 = !DILocalVariable(name: "__stream", arg: 1, scope: !340, file: !152, line: 437, type: !156)
!345 = !DILocalVariable(name: "__n", arg: 2, scope: !340, file: !152, line: 437, type: !5)
!346 = !DILocalVariable(name: "__format", arg: 3, scope: !340, file: !152, line: 437, type: !101)
!347 = !DILocalVariable(name: "__retval", scope: !340, file: !152, line: 439, type: !33)
!348 = !DILocalVariable(name: "__local_argv", scope: !340, file: !152, line: 440, type: !349)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !18, baseType: !156)
!350 = distinct !DIAssignID()
!351 = !DILocation(line: 0, scope: !340)
!352 = !DILocation(line: 440, column: 3, scope: !340)
!353 = !DILocation(line: 440, column: 35, scope: !340)
!354 = !DILocation(line: 441, column: 58, scope: !340)
!355 = !DILocation(line: 441, column: 14, scope: !340, atomGroup: 1, atomRank: 2)
!356 = !DILocation(line: 442, column: 3, scope: !340)
!357 = !DILocation(line: 444, column: 1, scope: !340)
!358 = !DILocation(line: 443, column: 3, scope: !340, atomGroup: 3, atomRank: 1)
!359 = distinct !DISubprogram(name: "Port_SettingText", scope: !18, file: !18, line: 108, type: !360, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !362, keyInstructions: true)
!360 = !DISubroutineType(types: !361)
!361 = !{null, !101, !101, !156, !33}
!362 = !{!363, !364, !365, !366, !367}
!363 = !DILocalVariable(name: "name", arg: 1, scope: !359, file: !18, line: 108, type: !101)
!364 = !DILocalVariable(name: "def", arg: 2, scope: !359, file: !18, line: 108, type: !101)
!365 = !DILocalVariable(name: "out", arg: 3, scope: !359, file: !18, line: 108, type: !156)
!366 = !DILocalVariable(name: "size", arg: 4, scope: !359, file: !18, line: 108, type: !33)
!367 = !DILocalVariable(name: "i", scope: !359, file: !18, line: 109, type: !33)
!368 = !DILocation(line: 0, scope: !359)
!369 = !DILocation(line: 111, column: 5, scope: !359)
!370 = !DILocation(line: 112, column: 5, scope: !359)
!371 = !DILocation(line: 113, column: 19, scope: !359)
!372 = !DILocation(line: 113, column: 5, scope: !359)
!373 = !DILocation(line: 114, column: 21, scope: !374)
!374 = distinct !DILexicalBlock(scope: !375, file: !18, line: 114, column: 5)
!375 = distinct !DILexicalBlock(scope: !359, file: !18, line: 114, column: 5)
!376 = !DILocation(line: 114, column: 19, scope: !374, atomGroup: 42, atomRank: 1)
!377 = !DILocation(line: 114, column: 5, scope: !375, atomGroup: 43, atomRank: 1)
!378 = !DILocation(line: 115, column: 20, scope: !379)
!379 = distinct !DILexicalBlock(scope: !380, file: !18, line: 115, column: 13)
!380 = distinct !DILexicalBlock(scope: !374, file: !18, line: 114, column: 38)
!381 = !DILocation(line: 115, column: 13, scope: !379)
!382 = !DILocation(line: 115, column: 41, scope: !379, atomGroup: 4, atomRank: 2)
!383 = !DILocation(line: 115, column: 41, scope: !379, atomGroup: 4, atomRank: 1)
!384 = !DILocation(line: 116, column: 56, scope: !385)
!385 = distinct !DILexicalBlock(scope: !379, file: !18, line: 115, column: 47)
!386 = !DILocation(line: 116, column: 13, scope: !385)
!387 = !DILocation(line: 117, column: 9, scope: !385)
!388 = !DILocation(line: 114, column: 34, scope: !374, atomGroup: 5, atomRank: 2)
!389 = !DILocation(line: 114, column: 19, scope: !374, atomGroup: 2, atomRank: 1)
!390 = !DILocation(line: 114, column: 5, scope: !375, atomGroup: 3, atomRank: 1)
!391 = distinct !{!391, !392, !393}
!392 = !DILocation(line: 114, column: 5, scope: !375)
!393 = !DILocation(line: 118, column: 5, scope: !375)
!394 = !DILocation(line: 119, column: 5, scope: !359)
!395 = !DILocation(line: 120, column: 1, scope: !359, atomGroup: 7, atomRank: 1)
!396 = distinct !DISubprogram(name: "Port_SettingTextSave", scope: !18, file: !18, line: 123, type: !397, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !399, keyInstructions: true)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !101, !101}
!399 = !{!400, !401, !402, !403}
!400 = !DILocalVariable(name: "name", arg: 1, scope: !396, file: !18, line: 123, type: !101)
!401 = !DILocalVariable(name: "value", arg: 2, scope: !396, file: !18, line: 123, type: !101)
!402 = !DILocalVariable(name: "clean", scope: !396, file: !18, line: 124, type: !29)
!403 = !DILocalVariable(name: "i", scope: !396, file: !18, line: 125, type: !33)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 0, scope: !396)
!406 = !DILocation(line: 124, column: 5, scope: !396)
!407 = !DILocation(line: 0, scope: !265, inlinedAt: !408)
!408 = distinct !DILocation(line: 127, column: 10, scope: !409)
!409 = distinct !DILexicalBlock(scope: !396, file: !18, line: 127, column: 9)
!410 = !DILocation(line: 60, column: 14, scope: !276, inlinedAt: !408, atomGroup: 2, atomRank: 2)
!411 = !DILocation(line: 60, column: 28, scope: !276, inlinedAt: !408, atomGroup: 2, atomRank: 1)
!412 = !DILocation(line: 60, column: 31, scope: !276, inlinedAt: !408)
!413 = !DILocation(line: 60, column: 39, scope: !276, inlinedAt: !408, atomGroup: 3, atomRank: 2)
!414 = !DILocation(line: 60, column: 28, scope: !276, inlinedAt: !408, atomGroup: 3, atomRank: 1)
!415 = !DILocation(line: 0, scope: !271, inlinedAt: !408)
!416 = !DILocation(line: 63, column: 36, scope: !283, inlinedAt: !408, atomGroup: 10, atomRank: 1)
!417 = !DILocation(line: 64, column: 23, scope: !283, inlinedAt: !408, atomGroup: 12, atomRank: 1)
!418 = !DILocation(line: 61, column: 12, scope: !265, inlinedAt: !408)
!419 = !DILocation(line: 61, column: 20, scope: !265, inlinedAt: !408, atomGroup: 5, atomRank: 1)
!420 = !DILocation(line: 61, column: 5, scope: !265, inlinedAt: !408, atomGroup: 6, atomRank: 1)
!421 = !DILocation(line: 62, column: 48, scope: !271, inlinedAt: !408, atomGroup: 63, atomRank: 2)
!422 = !DILocation(line: 63, column: 15, scope: !283, inlinedAt: !408, atomGroup: 64, atomRank: 2)
!423 = !DILocation(line: 63, column: 21, scope: !283, inlinedAt: !408, atomGroup: 64, atomRank: 1)
!424 = !DILocation(line: 63, column: 36, scope: !283, inlinedAt: !408, atomGroup: 65, atomRank: 1)
!425 = !DILocation(line: 64, column: 23, scope: !283, inlinedAt: !408, atomGroup: 66, atomRank: 1)
!426 = !DILocation(line: 61, column: 20, scope: !265, inlinedAt: !408, atomGroup: 67, atomRank: 1)
!427 = !DILocation(line: 61, column: 5, scope: !265, inlinedAt: !408, atomGroup: 68, atomRank: 1)
!428 = !DILocation(line: 127, column: 27, scope: !409, atomGroup: 1, atomRank: 1)
!429 = !DILocation(line: 128, column: 5, scope: !396)
!430 = !DILocation(line: 129, column: 10, scope: !431)
!431 = distinct !DILexicalBlock(scope: !396, file: !18, line: 129, column: 5)
!432 = !DILocation(line: 129, scope: !431, atomGroup: 4, atomRank: 1)
!433 = !DILocation(line: 129, column: 17, scope: !434)
!434 = distinct !DILexicalBlock(scope: !431, file: !18, line: 129, column: 5)
!435 = !DILocation(line: 129, column: 5, scope: !431, atomGroup: 6, atomRank: 1)
!436 = !DILocation(line: 130, column: 45, scope: !437)
!437 = distinct !DILexicalBlock(scope: !434, file: !18, line: 129, column: 40)
!438 = !DILocation(line: 130, column: 18, scope: !437, atomGroup: 7, atomRank: 1)
!439 = !DILocation(line: 130, column: 20, scope: !437, atomGroup: 7, atomRank: 3)
!440 = !DILocation(line: 129, column: 36, scope: !434, atomGroup: 11, atomRank: 2)
!441 = !DILocation(line: 129, column: 5, scope: !434)
!442 = distinct !{!442, !443, !444}
!443 = !DILocation(line: 129, column: 5, scope: !431)
!444 = !DILocation(line: 131, column: 5, scope: !431)
!445 = !DILocation(line: 132, column: 5, scope: !396)
!446 = !DILocation(line: 133, column: 5, scope: !396)
!447 = !DILocation(line: 134, column: 21, scope: !448)
!448 = distinct !DILexicalBlock(scope: !449, file: !18, line: 134, column: 5)
!449 = distinct !DILexicalBlock(scope: !396, file: !18, line: 134, column: 5)
!450 = !DILocation(line: 134, column: 19, scope: !448, atomGroup: 45, atomRank: 2)
!451 = !DILocation(line: 134, column: 32, scope: !448, atomGroup: 45, atomRank: 1)
!452 = !DILocation(line: 134, column: 42, scope: !448)
!453 = !DILocation(line: 134, column: 35, scope: !448)
!454 = !DILocation(line: 134, column: 63, scope: !448)
!455 = !DILocation(line: 134, column: 5, scope: !449, atomGroup: 15, atomRank: 1)
!456 = !DILocation(line: 134, column: 70, scope: !448, atomGroup: 16, atomRank: 2)
!457 = !DILocation(line: 134, column: 19, scope: !448, atomGroup: 14, atomRank: 2)
!458 = !DILocation(line: 134, column: 32, scope: !448, atomGroup: 14, atomRank: 1)
!459 = distinct !{!459, !460, !461}
!460 = !DILocation(line: 134, column: 5, scope: !449)
!461 = !DILocation(line: 135, column: 5, scope: !449)
!462 = !DILocation(line: 134, scope: !449, atomGroup: 15, atomRank: 1)
!463 = !DILocation(line: 136, column: 11, scope: !464, atomGroup: 18, atomRank: 2)
!464 = distinct !DILexicalBlock(scope: !396, file: !18, line: 136, column: 9)
!465 = !DILocation(line: 136, column: 11, scope: !464, atomGroup: 18, atomRank: 1)
!466 = !DILocation(line: 137, column: 18, scope: !467)
!467 = distinct !DILexicalBlock(scope: !468, file: !18, line: 137, column: 13)
!468 = distinct !DILexicalBlock(scope: !464, file: !18, line: 136, column: 16)
!469 = !DILocation(line: 137, column: 15, scope: !467, atomGroup: 19, atomRank: 2)
!470 = !DILocation(line: 0, scope: !468)
!471 = !DILocation(line: 137, column: 15, scope: !467, atomGroup: 19, atomRank: 1)
!472 = !DILocation(line: 138, column: 22, scope: !473)
!473 = distinct !DILexicalBlock(scope: !467, file: !18, line: 137, column: 30)
!474 = !DILocation(line: 138, column: 13, scope: !473)
!475 = !DILocation(line: 139, column: 22, scope: !473)
!476 = !DILocation(line: 139, column: 31, scope: !473, atomGroup: 20, atomRank: 1)
!477 = !DILocation(line: 140, column: 23, scope: !473)
!478 = !DILocation(line: 140, column: 23, scope: !473, atomGroup: 21, atomRank: 2)
!479 = !DILocation(line: 140, column: 23, scope: !473, atomGroup: 21, atomRank: 1)
!480 = !DILocation(line: 141, column: 20, scope: !473, atomGroup: 22, atomRank: 1)
!481 = !DILocation(line: 142, column: 9, scope: !473)
!482 = !DILocation(line: 143, column: 20, scope: !483)
!483 = distinct !DILexicalBlock(scope: !468, file: !18, line: 143, column: 13)
!484 = !DILocation(line: 143, column: 29, scope: !483)
!485 = !DILocation(line: 143, column: 13, scope: !483)
!486 = !DILocation(line: 143, column: 43, scope: !483, atomGroup: 23, atomRank: 2)
!487 = !DILocation(line: 143, column: 43, scope: !483, atomGroup: 23, atomRank: 1)
!488 = !DILocation(line: 144, column: 13, scope: !489)
!489 = distinct !DILexicalBlock(scope: !483, file: !18, line: 143, column: 49)
!490 = !DILocation(line: 145, column: 20, scope: !489, atomGroup: 24, atomRank: 1)
!491 = !DILocation(line: 146, column: 9, scope: !489)
!492 = !DILocation(line: 148, column: 5, scope: !396)
!493 = !DILocation(line: 149, column: 1, scope: !396)
!494 = !DILocation(line: 149, column: 1, scope: !396, atomGroup: 25, atomRank: 1)
!495 = !DISubprogram(name: "strcpy", scope: !252, file: !252, line: 61, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!496 = !DISubroutineType(types: !497)
!497 = !{!156, !498, !499}
!498 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !156)
!499 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !101)
!500 = distinct !DISubprogram(name: "Port_SettingsWrite", scope: !18, file: !18, line: 173, type: !139, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!501 = !DILocation(line: 173, column: 37, scope: !500)
!502 = !DILocation(line: 173, column: 55, scope: !500, atomGroup: 1, atomRank: 1)
!503 = distinct !DISubprogram(name: "settings_write", scope: !18, file: !18, line: 151, type: !504, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !506, keyInstructions: true)
!504 = !DISubroutineType(types: !505)
!505 = !{!33, !33}
!506 = !{!507, !508, !509, !510}
!507 = !DILocalVariable(name: "force", arg: 1, scope: !503, file: !18, line: 151, type: !33)
!508 = !DILocalVariable(name: "fp", scope: !503, file: !18, line: 152, type: !150)
!509 = !DILocalVariable(name: "i", scope: !503, file: !18, line: 153, type: !33)
!510 = !DILocalVariable(name: "ok", scope: !503, file: !18, line: 153, type: !33)
!511 = !DILocation(line: 0, scope: !503)
!512 = !DILocation(line: 155, column: 5, scope: !503)
!513 = !DILocation(line: 156, column: 5, scope: !503)
!514 = !DILocation(line: 157, column: 8, scope: !515, atomGroup: 2, atomRank: 2)
!515 = distinct !DILexicalBlock(scope: !503, file: !18, line: 157, column: 8)
!516 = !DILocation(line: 157, column: 8, scope: !515, atomGroup: 2, atomRank: 1)
!517 = !DILocation(line: 157, column: 21, scope: !515, atomGroup: 3, atomRank: 1)
!518 = !DILocation(line: 158, column: 17, scope: !503, atomGroup: 5, atomRank: 1)
!519 = !DILocation(line: 158, column: 10, scope: !503)
!520 = !DILocation(line: 31, column: 21, scope: !175, inlinedAt: !521, atomGroup: 1, atomRank: 2)
!521 = distinct !DILocation(line: 158, column: 20, scope: !503)
!522 = !DILocation(line: 0, scope: !175, inlinedAt: !521)
!523 = !DILocation(line: 32, column: 14, scope: !175, inlinedAt: !521, atomGroup: 3, atomRank: 2)
!524 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !521, atomGroup: 3, atomRank: 1)
!525 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !521)
!526 = !DILocation(line: 32, column: 56, scope: !175, inlinedAt: !521, atomGroup: 4, atomRank: 2)
!527 = !DILocation(line: 32, scope: !175, inlinedAt: !521, atomGroup: 4, atomRank: 1)
!528 = !DILocation(line: 31, column: 21, scope: !175, inlinedAt: !529, atomGroup: 1, atomRank: 2)
!529 = distinct !DILocation(line: 158, column: 49, scope: !503)
!530 = !DILocation(line: 0, scope: !175, inlinedAt: !529)
!531 = !DILocation(line: 32, column: 14, scope: !175, inlinedAt: !529, atomGroup: 3, atomRank: 2)
!532 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !529, atomGroup: 3, atomRank: 1)
!533 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !529)
!534 = !DILocation(line: 32, column: 56, scope: !175, inlinedAt: !529, atomGroup: 4, atomRank: 2)
!535 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !529, atomGroup: 4, atomRank: 1)
!536 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !529)
!537 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !529, atomGroup: 5, atomRank: 2)
!538 = !DILocation(line: 158, column: 43, scope: !503)
!539 = !DILocation(line: 159, column: 12, scope: !540, atomGroup: 7, atomRank: 2)
!540 = distinct !DILexicalBlock(scope: !503, file: !18, line: 159, column: 9)
!541 = !DILocation(line: 159, column: 12, scope: !540, atomGroup: 7, atomRank: 1)
!542 = !DILocation(line: 160, column: 25, scope: !543)
!543 = distinct !DILexicalBlock(scope: !544, file: !18, line: 160, column: 9)
!544 = distinct !DILexicalBlock(scope: !545, file: !18, line: 160, column: 9)
!545 = distinct !DILexicalBlock(scope: !540, file: !18, line: 159, column: 27)
!546 = !DILocation(line: 160, column: 23, scope: !543, atomGroup: 52, atomRank: 1)
!547 = !DILocation(line: 160, column: 9, scope: !544, atomGroup: 53, atomRank: 1)
!548 = !DILocation(line: 163, column: 25, scope: !549)
!549 = distinct !DILexicalBlock(scope: !550, file: !18, line: 163, column: 9)
!550 = distinct !DILexicalBlock(scope: !545, file: !18, line: 163, column: 9)
!551 = !DILocation(line: 163, column: 23, scope: !549, atomGroup: 54, atomRank: 1)
!552 = !DILocation(line: 163, column: 9, scope: !550, atomGroup: 55, atomRank: 1)
!553 = !DILocation(line: 161, column: 40, scope: !554)
!554 = distinct !DILexicalBlock(scope: !555, file: !18, line: 161, column: 17)
!555 = distinct !DILexicalBlock(scope: !543, file: !18, line: 160, column: 38)
!556 = !DILocation(line: 161, column: 62, scope: !554)
!557 = !DILocation(line: 161, column: 17, scope: !554)
!558 = !DILocation(line: 161, column: 69, scope: !554, atomGroup: 11, atomRank: 2)
!559 = !DILocation(line: 161, column: 69, scope: !554, atomGroup: 11, atomRank: 1)
!560 = !DILocation(line: 160, column: 34, scope: !543, atomGroup: 13, atomRank: 2)
!561 = !DILocation(line: 160, column: 23, scope: !543, atomGroup: 9, atomRank: 1)
!562 = !DILocation(line: 160, column: 9, scope: !544, atomGroup: 10, atomRank: 1)
!563 = distinct !{!563, !564, !565}
!564 = !DILocation(line: 160, column: 9, scope: !544)
!565 = !DILocation(line: 162, column: 9, scope: !544)
!566 = !DILocation(line: 164, column: 44, scope: !567)
!567 = distinct !DILexicalBlock(scope: !568, file: !18, line: 164, column: 17)
!568 = distinct !DILexicalBlock(scope: !549, file: !18, line: 163, column: 42)
!569 = !DILocation(line: 164, column: 68, scope: !567)
!570 = !DILocation(line: 164, column: 17, scope: !567)
!571 = !DILocation(line: 164, column: 75, scope: !567, atomGroup: 18, atomRank: 2)
!572 = !DILocation(line: 164, column: 75, scope: !567, atomGroup: 18, atomRank: 1)
!573 = !DILocation(line: 163, column: 38, scope: !549, atomGroup: 20, atomRank: 2)
!574 = !DILocation(line: 163, column: 23, scope: !549, atomGroup: 16, atomRank: 1)
!575 = !DILocation(line: 163, column: 9, scope: !550, atomGroup: 17, atomRank: 1)
!576 = distinct !{!576, !577, !578}
!577 = !DILocation(line: 163, column: 9, scope: !550)
!578 = !DILocation(line: 165, column: 9, scope: !550)
!579 = !DILocation(line: 166, column: 13, scope: !580)
!580 = distinct !DILexicalBlock(scope: !545, file: !18, line: 166, column: 13)
!581 = !DILocation(line: 166, column: 24, scope: !580, atomGroup: 22, atomRank: 2)
!582 = !DILocation(line: 167, column: 13, scope: !583, atomGroup: 24, atomRank: 2)
!583 = distinct !DILexicalBlock(scope: !545, file: !18, line: 167, column: 13)
!584 = !DILocation(line: 167, column: 13, scope: !583, atomGroup: 24, atomRank: 1)
!585 = !DILocation(line: 167, column: 24, scope: !583, atomGroup: 25, atomRank: 1)
!586 = !DILocation(line: 169, column: 18, scope: !503, atomGroup: 27, atomRank: 1)
!587 = !DILocation(line: 169, column: 11, scope: !503)
!588 = !DILocation(line: 31, column: 21, scope: !175, inlinedAt: !589, atomGroup: 1, atomRank: 2)
!589 = distinct !DILocation(line: 169, column: 21, scope: !503)
!590 = !DILocation(line: 0, scope: !175, inlinedAt: !589)
!591 = !DILocation(line: 32, column: 14, scope: !175, inlinedAt: !589, atomGroup: 3, atomRank: 2)
!592 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !589, atomGroup: 3, atomRank: 1)
!593 = !DILocation(line: 32, column: 51, scope: !175, inlinedAt: !589)
!594 = !DILocation(line: 32, column: 56, scope: !175, inlinedAt: !589, atomGroup: 4, atomRank: 2)
!595 = !DILocation(line: 169, column: 18, scope: !503, atomGroup: 26, atomRank: 2)
!596 = !DILocation(line: 32, column: 12, scope: !175, inlinedAt: !589)
!597 = !DILocation(line: 170, column: 5, scope: !503)
!598 = !DILocation(line: 171, column: 5, scope: !503, atomGroup: 29, atomRank: 1)
!599 = distinct !DISubprogram(name: "Port_SettingsFlush", scope: !18, file: !18, line: 174, type: !600, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!600 = !DISubroutineType(types: !601)
!601 = !{!33}
!602 = !DILocation(line: 174, column: 37, scope: !599, atomGroup: 1, atomRank: 2)
!603 = !DILocation(line: 174, column: 30, scope: !599, atomGroup: 1, atomRank: 1)
!604 = !DISubprogram(name: "fopen", scope: !152, file: !152, line: 654, type: !605, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubroutineType(types: !606)
!606 = !{!150, !499, !499}
!607 = !DISubprogram(name: "fgets", scope: !152, file: !152, line: 647, type: !608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = !DISubroutineType(types: !609)
!609 = !{!156, !498, !33, !610}
!610 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !150)
!611 = distinct !DISubprogram(name: "sscanf", scope: !152, file: !152, line: 276, type: !612, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !614, keyInstructions: true)
!612 = !DISubroutineType(types: !613)
!613 = !{!33, !101, !101, null}
!614 = !{!615, !616, !617, !618}
!615 = !DILocalVariable(name: "__source", arg: 1, scope: !611, file: !152, line: 276, type: !101)
!616 = !DILocalVariable(name: "__format", arg: 2, scope: !611, file: !152, line: 276, type: !101)
!617 = !DILocalVariable(name: "__retval", scope: !611, file: !152, line: 278, type: !33)
!618 = !DILocalVariable(name: "__local_argv", scope: !611, file: !152, line: 279, type: !349)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 0, scope: !611)
!621 = !DILocation(line: 279, column: 3, scope: !611)
!622 = !DILocation(line: 279, column: 35, scope: !611)
!623 = !DILocation(line: 280, column: 51, scope: !611)
!624 = !DILocation(line: 280, column: 14, scope: !611, atomGroup: 1, atomRank: 2)
!625 = !DILocation(line: 281, column: 3, scope: !611)
!626 = !DILocation(line: 283, column: 1, scope: !611)
!627 = !DILocation(line: 282, column: 3, scope: !611, atomGroup: 3, atomRank: 1)
!628 = !DISubprogram(name: "fclose", scope: !152, file: !152, line: 633, type: !629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubroutineType(types: !630)
!630 = !{!33, !150}
!631 = !DISubprogram(name: "getenv", scope: !632, file: !632, line: 441, type: !633, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!633 = !DISubroutineType(types: !634)
!634 = !{!156, !101}
!635 = !DISubprogram(name: "__mingw_vsscanf", scope: !152, file: !152, line: 147, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!33, !499, !499, !638}
!638 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !639, line: 31, baseType: !640)
!639 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!640 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !639, line: 24, baseType: !349)
!641 = !DISubprogram(name: "__mingw_vsnprintf", scope: !152, file: !152, line: 163, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{!33, !498, !5, !499, !638}
!644 = distinct !DISubprogram(name: "fprintf", scope: !152, file: !152, line: 343, type: !645, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !647, keyInstructions: true)
!645 = !DISubroutineType(types: !646)
!646 = !{!33, !150, !101, null}
!647 = !{!648, !649, !650, !651}
!648 = !DILocalVariable(name: "__stream", arg: 1, scope: !644, file: !152, line: 343, type: !150)
!649 = !DILocalVariable(name: "__format", arg: 2, scope: !644, file: !152, line: 343, type: !101)
!650 = !DILocalVariable(name: "__retval", scope: !644, file: !152, line: 345, type: !33)
!651 = !DILocalVariable(name: "__local_argv", scope: !644, file: !152, line: 346, type: !349)
!652 = distinct !DIAssignID()
!653 = !DILocation(line: 0, scope: !644)
!654 = !DILocation(line: 346, column: 3, scope: !644)
!655 = !DILocation(line: 346, column: 35, scope: !644)
!656 = !DILocation(line: 347, column: 52, scope: !644)
!657 = !DILocation(line: 347, column: 14, scope: !644, atomGroup: 1, atomRank: 2)
!658 = !DILocation(line: 348, column: 3, scope: !644)
!659 = !DILocation(line: 350, column: 1, scope: !644)
!660 = !DILocation(line: 349, column: 3, scope: !644, atomGroup: 3, atomRank: 1)
!661 = !DISubprogram(name: "__mingw_vfprintf", scope: !152, file: !152, line: 179, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!662 = !DISubroutineType(types: !663)
!663 = !{!33, !610, !499, !638}
