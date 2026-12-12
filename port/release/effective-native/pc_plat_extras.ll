; ModuleID = '/src/port/src/plat_extras.c'
source_filename = "/src/port/src/plat_extras.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.stat = type { i32, i16, i16, i16, i16, i16, i32, i32, i64, i64, i64 }

@.str = private unnamed_addr constant [9 x i8] c"BT3_DATA\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [9 x i8] c"gamedata\00", align 1, !dbg !17

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PortExtras_Dir(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !38 {
  %5 = alloca %struct.stat, align 8, !DIAssignID !52
  %6 = alloca %struct.stat, align 8, !DIAssignID !53
  %7 = alloca %struct.stat, align 8, !DIAssignID !54
    #dbg_value(ptr %0, !46, !DIExpression(), !55)
    #dbg_value(ptr %1, !47, !DIExpression(), !55)
    #dbg_value(ptr %2, !48, !DIExpression(), !55)
    #dbg_value(i32 %3, !49, !DIExpression(), !55)
  %8 = tail call ptr @getenv(ptr noundef %1) #8, !dbg !56
    #dbg_value(ptr %8, !50, !DIExpression(), !55)
  %9 = tail call ptr @getenv(ptr noundef nonnull @.str) #8, !dbg !57
    #dbg_value(ptr %9, !51, !DIExpression(), !55)
  %10 = icmp eq ptr %8, null, !dbg !58
  br i1 %10, label %23, label %11, !dbg !60

11:                                               ; preds = %4
  %12 = load i8, ptr %8, align 1, !dbg !61
  %13 = icmp eq i8 %12, 0, !dbg !62
  br i1 %13, label %23, label %14, !dbg !63

14:                                               ; preds = %11
  %15 = zext i32 %3 to i64, !dbg !64
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %2, i64 noundef %15, ptr noundef @.str.1, ptr noundef nonnull %8) #9, !dbg !66
    #dbg_assign(i1 poison, !67, !DIExpression(), !54, ptr %7, !DIExpression(), !97)
    #dbg_value(ptr %2, !72, !DIExpression(), !97)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !99
  %16 = call i32 @stat(ptr noundef %2, ptr noundef nonnull %7) #8, !dbg !100
  %17 = icmp eq i32 %16, 0, !dbg !101
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 6, !dbg !102
  %19 = load i16, ptr %18, align 2, !dbg !102
  %20 = and i16 %19, -4096, !dbg !102
  %21 = icmp eq i16 %20, 16384, !dbg !102
  %22 = select i1 %17, i1 %21, i1 false, !dbg !102
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !103
  br label %42, !dbg !104

23:                                               ; preds = %11, %4
  %24 = zext i32 %3 to i64, !dbg !105
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %2, i64 noundef %24, ptr noundef @.str.1, ptr noundef %0) #9, !dbg !106
    #dbg_assign(i1 poison, !67, !DIExpression(), !53, ptr %6, !DIExpression(), !107)
    #dbg_value(ptr %2, !72, !DIExpression(), !107)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !110
  %25 = call i32 @stat(ptr noundef %2, ptr noundef nonnull %6) #8, !dbg !111
  %26 = icmp ne i32 %25, 0, !dbg !112
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 6, !dbg !113
  %28 = load i16, ptr %27, align 2, !dbg !113
  %29 = and i16 %28, -4096, !dbg !113
  %30 = icmp ne i16 %29, 16384, !dbg !113
  %31 = select i1 %26, i1 true, i1 %30, !dbg !114
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !114
  br i1 %31, label %32, label %42, !dbg !115

32:                                               ; preds = %23
  %33 = icmp eq ptr %9, null, !dbg !116
  %34 = select i1 %33, ptr @.str.3, ptr %9, !dbg !117
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %2, i64 noundef %24, ptr noundef @.str.2, ptr noundef nonnull %34, ptr noundef %0) #9, !dbg !118
    #dbg_assign(i1 poison, !67, !DIExpression(), !52, ptr %5, !DIExpression(), !119)
    #dbg_value(ptr %2, !72, !DIExpression(), !119)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !121
  %35 = call i32 @stat(ptr noundef %2, ptr noundef nonnull %5) #8, !dbg !122
  %36 = icmp eq i32 %35, 0, !dbg !123
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 6, !dbg !124
  %38 = load i16, ptr %37, align 2, !dbg !124
  %39 = and i16 %38, -4096, !dbg !124
  %40 = icmp eq i16 %39, 16384, !dbg !124
  %41 = select i1 %36, i1 %40, i1 false, !dbg !124
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !125
  br label %42, !dbg !126

42:                                               ; preds = %23, %32, %14
  %43 = phi i1 [ %22, %14 ], [ %41, %32 ], [ true, %23 ]
  %44 = zext i1 %43 to i32, !dbg !55
  ret i32 %44, !dbg !127
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !128 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 noundef range(i64 0, 4294967296) %1, ptr noundef nonnull %2, ...) unnamed_addr #3 !dbg !132 {
  %4 = alloca ptr, align 8, !DIAssignID !143
    #dbg_assign(i1 poison, !141, !DIExpression(), !143, ptr %4, !DIExpression(), !144)
    #dbg_value(ptr %0, !137, !DIExpression(), !144)
    #dbg_value(i64 %1, !138, !DIExpression(), !144)
    #dbg_value(ptr %2, !139, !DIExpression(), !144)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !145
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !146
  %5 = load ptr, ptr %4, align 8, !dbg !147
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #8, !dbg !148
    #dbg_value(i32 %6, !140, !DIExpression(), !144)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !149
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !150
  ret void, !dbg !151
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortExtras_Scan(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !152 {
    #dbg_value(ptr %0, !160, !DIExpression(), !206)
    #dbg_value(ptr %1, !161, !DIExpression(), !206)
    #dbg_value(ptr %2, !162, !DIExpression(), !206)
    #dbg_value(i32 %3, !163, !DIExpression(), !206)
  %5 = tail call ptr @opendir(ptr noundef %0) #8, !dbg !207
    #dbg_value(ptr %5, !164, !DIExpression(), !206)
  %6 = tail call i64 @strlen(ptr noundef %1) #8, !dbg !208
    #dbg_value(i64 %6, !201, !DIExpression(), !206)
    #dbg_value(i32 0, !202, !DIExpression(), !206)
  %7 = icmp eq ptr %5, null, !dbg !209
  br i1 %7, label %55, label %8, !dbg !211

8:                                                ; preds = %4
    #dbg_value(i32 0, !202, !DIExpression(), !206)
  %9 = tail call ptr @readdir(ptr noundef nonnull %5) #8, !dbg !212
  %10 = icmp ne ptr %9, null, !dbg !213
  %11 = icmp sgt i32 %3, 0, !dbg !214
  %12 = and i1 %10, %11, !dbg !214
  br i1 %12, label %13, label %51, !dbg !215

13:                                               ; preds = %8
  %14 = icmp eq i64 %6, 0
  br label %15, !dbg !215

15:                                               ; preds = %13, %45
  %16 = phi ptr [ %9, %13 ], [ %47, %45 ]
  %17 = phi i32 [ 0, %13 ], [ %46, %45 ]
    #dbg_value(i32 %17, !202, !DIExpression(), !206)
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !216
  %19 = tail call i64 @strlen(ptr noundef nonnull %18) #8, !dbg !217
    #dbg_value(i64 %19, !203, !DIExpression(), !218)
  %20 = icmp ule i64 %19, %6, !dbg !219
  %21 = icmp ugt i64 %19, 127
  %22 = or i1 %20, %21, !dbg !221
  br i1 %22, label %45, label %23, !dbg !221

23:                                               ; preds = %15
  %24 = sub nuw i64 %19, %6, !dbg !222
  %25 = getelementptr i8, ptr %18, i64 %24, !dbg !225
    #dbg_value(i64 0, !205, !DIExpression(), !218)
  br i1 %14, label %41, label %26, !dbg !226

26:                                               ; preds = %23, %36
  %27 = phi i64 [ %37, %36 ], [ 0, %23 ]
    #dbg_value(i64 %27, !205, !DIExpression(), !218)
  %28 = getelementptr i8, ptr %25, i64 %27, !dbg !225
  %29 = load i8, ptr %28, align 1, !dbg !225
  %30 = zext i8 %29 to i32, !dbg !227
  %31 = tail call i32 @tolower(i32 noundef %30) #8, !dbg !228
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 %27, !dbg !229
  %33 = load i8, ptr %32, align 1, !dbg !229
  %34 = sext i8 %33 to i32, !dbg !229
  %35 = icmp eq i32 %31, %34, !dbg !230
  br i1 %35, label %36, label %39, !dbg !231

36:                                               ; preds = %26
  %37 = add nuw i64 %27, 1, !dbg !232
    #dbg_value(i64 %37, !205, !DIExpression(), !218)
  %38 = icmp eq i64 %37, %6, !dbg !233
  br i1 %38, label %41, label %26, !dbg !234, !llvm.loop !235

39:                                               ; preds = %26
  %40 = icmp eq i64 %27, %6, !dbg !238
  br i1 %40, label %41, label %45, !dbg !240

41:                                               ; preds = %36, %23, %39
  %42 = add nsw i32 %17, 1, !dbg !241
    #dbg_value(i32 %42, !202, !DIExpression(), !206)
  %43 = sext i32 %17 to i64, !dbg !243
  %44 = getelementptr inbounds [128 x i8], ptr %2, i64 %43, !dbg !243
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %44, i64 noundef 128, ptr noundef @.str.1, ptr noundef nonnull %18) #9, !dbg !244
  br label %45, !dbg !245

45:                                               ; preds = %39, %41, %15
  %46 = phi i32 [ %17, %15 ], [ %42, %41 ], [ %17, %39 ], !dbg !206
    #dbg_value(i32 %46, !202, !DIExpression(), !206)
  %47 = tail call ptr @readdir(ptr noundef nonnull %5) #8, !dbg !246
    #dbg_value(ptr %47, !199, !DIExpression(), !206)
  %48 = icmp ne ptr %47, null, !dbg !247
  %49 = icmp slt i32 %46, %3, !dbg !248
  %50 = select i1 %48, i1 %49, i1 false, !dbg !248
  br i1 %50, label %15, label %51, !dbg !249

51:                                               ; preds = %45, %8
  %52 = phi i32 [ 0, %8 ], [ %46, %45 ], !dbg !250
  %53 = tail call i32 @closedir(ptr noundef nonnull %5) #8, !dbg !251
  %54 = sext i32 %52 to i64, !dbg !252
  tail call void @qsort(ptr noundef %2, i64 noundef %54, i64 noundef 128, ptr noundef nonnull @name_cmp) #8, !dbg !253
  br label %55, !dbg !254

55:                                               ; preds = %4, %51
  %56 = phi i32 [ %52, %51 ], [ 0, %4 ], !dbg !206
  ret i32 %56, !dbg !255
}

; Function Attrs: noimplicitfloat nounwind
declare !dbg !256 dso_local ptr @opendir(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !259 dso_local i64 @strlen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind
declare !dbg !263 dso_local ptr @readdir(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !266 dllimport i32 @tolower(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind
declare !dbg !270 dso_local i32 @closedir(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !273 dso_local void @qsort(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal i32 @name_cmp(ptr noundef %0, ptr noundef %1) #0 !dbg !281 {
    #dbg_value(ptr %0, !283, !DIExpression(), !289)
    #dbg_value(ptr %1, !284, !DIExpression(), !289)
    #dbg_value(ptr %0, !285, !DIExpression(), !289)
    #dbg_value(ptr %1, !288, !DIExpression(), !289)
  %3 = load i8, ptr %0, align 1, !dbg !290
  %4 = icmp eq i8 %3, 0, !dbg !293
  br i1 %4, label %23, label %5, !dbg !294

5:                                                ; preds = %2, %18
  %6 = phi i8 [ %21, %18 ], [ %3, %2 ]
  %7 = phi ptr [ %20, %18 ], [ %1, %2 ]
  %8 = phi ptr [ %19, %18 ], [ %0, %2 ]
    #dbg_value(ptr %7, !288, !DIExpression(), !289)
    #dbg_value(ptr %8, !285, !DIExpression(), !289)
  %9 = zext i8 %6 to i32, !dbg !290
  %10 = tail call i32 @tolower(i32 noundef %9) #8, !dbg !295
  %11 = load i8, ptr %7, align 1, !dbg !296
  %12 = zext i8 %11 to i32, !dbg !296
  %13 = tail call i32 @tolower(i32 noundef %12) #8, !dbg !297
  %14 = icmp eq i32 %10, %13, !dbg !298
  br i1 %14, label %18, label %15, !dbg !299

15:                                               ; preds = %5
  %16 = load i8, ptr %8, align 1, !dbg !300
  %17 = zext i8 %16 to i32, !dbg !300
  br label %23, !dbg !299

18:                                               ; preds = %5
  %19 = getelementptr inbounds nuw i8, ptr %8, i64 1, !dbg !301
    #dbg_value(ptr %19, !285, !DIExpression(), !289)
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1, !dbg !302
    #dbg_value(ptr %20, !288, !DIExpression(), !289)
  %21 = load i8, ptr %19, align 1, !dbg !290
  %22 = icmp eq i8 %21, 0, !dbg !303
  br i1 %22, label %23, label %5, !dbg !304, !llvm.loop !305

23:                                               ; preds = %18, %15, %2
  %24 = phi i32 [ 0, %2 ], [ %17, %15 ], [ 0, %18 ], !dbg !300
  %25 = phi ptr [ %0, %2 ], [ %8, %15 ], [ %19, %18 ], !dbg !289
  %26 = phi ptr [ %1, %2 ], [ %7, %15 ], [ %20, %18 ], !dbg !289
  %27 = tail call i32 @tolower(i32 noundef %24) #8, !dbg !308
  %28 = load i8, ptr %26, align 1, !dbg !309
  %29 = zext i8 %28 to i32, !dbg !309
  %30 = tail call i32 @tolower(i32 noundef %29) #8, !dbg !310
  %31 = icmp eq i32 %27, %30, !dbg !311
  br i1 %31, label %40, label %32, !dbg !312

32:                                               ; preds = %23
  %33 = load i8, ptr %25, align 1, !dbg !313
  %34 = zext i8 %33 to i32, !dbg !313
  %35 = tail call i32 @tolower(i32 noundef %34) #8, !dbg !314
  %36 = load i8, ptr %26, align 1, !dbg !315
  %37 = zext i8 %36 to i32, !dbg !315
  %38 = tail call i32 @tolower(i32 noundef %37) #8, !dbg !316
  %39 = sub nsw i32 %35, %38, !dbg !317
  br label %42, !dbg !308

40:                                               ; preds = %23
  %41 = tail call i32 @strcmp(ptr noundef nonnull %0, ptr noundef %1) #8, !dbg !318
  br label %42, !dbg !308

42:                                               ; preds = %40, %32
  %43 = phi i32 [ %39, %32 ], [ %41, %40 ], !dbg !319
  ret i32 %43, !dbg !320
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortExtras_NameFromFile(ptr noundef %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !321 {
    #dbg_value(ptr %0, !325, !DIExpression(), !331)
    #dbg_value(ptr %1, !326, !DIExpression(), !331)
    #dbg_value(i32 %2, !327, !DIExpression(), !331)
  %4 = tail call ptr @strrchr(ptr noundef %0, i32 noundef 46) #8, !dbg !332
    #dbg_value(ptr %4, !328, !DIExpression(), !331)
  %5 = icmp eq ptr %4, null, !dbg !333
  br i1 %5, label %10, label %6, !dbg !334

6:                                                ; preds = %3
  %7 = ptrtoint ptr %4 to i64, !dbg !335
  %8 = ptrtoint ptr %0 to i64, !dbg !335
  %9 = sub i64 %7, %8, !dbg !335
  br label %14, !dbg !336

10:                                               ; preds = %3
  %11 = tail call i64 @strlen(ptr noundef %0) #8, !dbg !337
  %12 = shl i64 %11, 32, !dbg !338
  %13 = ashr exact i64 %12, 32, !dbg !338
  br label %14, !dbg !336

14:                                               ; preds = %10, %6
  %15 = phi i64 [ %9, %6 ], [ %13, %10 ], !dbg !339
  %16 = trunc i64 %15 to i32, !dbg !340
    #dbg_value(i32 %16, !330, !DIExpression(), !331)
    #dbg_value(i32 0, !329, !DIExpression(), !331)
  %17 = icmp ne i32 %16, 0, !dbg !341
  %18 = icmp ugt i32 %2, 1, !dbg !344
  %19 = and i1 %17, %18, !dbg !344
  br i1 %19, label %20, label %64, !dbg !345

20:                                               ; preds = %14
  %21 = add i32 %16, -1, !dbg !346
  %22 = add i32 %2, -2, !dbg !346
  %23 = tail call i32 @llvm.umin.i32(i32 %21, i32 %22), !dbg !346
  %24 = add nuw i32 %23, 1, !dbg !346
  %25 = zext i32 %24 to i64, !dbg !347
  %26 = and i64 %25, 1, !dbg !346
  %27 = icmp eq i32 %23, 0, !dbg !346
  br i1 %27, label %52, label %28, !dbg !346

28:                                               ; preds = %20
  %29 = and i64 %25, 4294967294, !dbg !346
  br label %30, !dbg !346

30:                                               ; preds = %30, %28
  %31 = phi i64 [ 0, %28 ], [ %46, %30 ]
  %32 = phi i64 [ 1, %28 ], [ %45, %30 ]
  %33 = phi i64 [ 0, %28 ], [ %47, %30 ]
    #dbg_value(i64 %31, !329, !DIExpression(), !331)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 %31, !dbg !348
  %35 = load i8, ptr %34, align 1, !dbg !348
  %36 = icmp eq i8 %35, 95, !dbg !350
  %37 = select i1 %36, i8 32, i8 %35, !dbg !351
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 %31, !dbg !352
  store i8 %37, ptr %38, align 1, !dbg !353
    #dbg_value(i64 %32, !329, !DIExpression(), !331)
  %39 = or disjoint i64 %31, 1, !dbg !354
    #dbg_value(i64 %39, !329, !DIExpression(), !331)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %39, !dbg !348
  %41 = load i8, ptr %40, align 1, !dbg !348
  %42 = icmp eq i8 %41, 95, !dbg !355
  %43 = select i1 %42, i8 32, i8 %41, !dbg !356
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 %39, !dbg !352
  store i8 %43, ptr %44, align 1, !dbg !357
    #dbg_value(i64 %32, !329, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !331)
  %45 = add nuw nsw i64 %32, 2, !dbg !358
  %46 = add nuw nsw i64 %31, 2, !dbg !359
  %47 = add i64 %33, 2, !dbg !359
  %48 = icmp eq i64 %47, %29, !dbg !359
  br i1 %48, label %49, label %30, !dbg !359, !llvm.loop !360

49:                                               ; preds = %30
  %50 = add nuw nsw i64 %32, 1, !dbg !347
    #dbg_value(i64 %50, !329, !DIExpression(), !331)
  %51 = icmp eq i64 %26, 0, !dbg !346
  br i1 %51, label %61, label %52, !dbg !346

52:                                               ; preds = %49, %20
  %53 = phi i64 [ 0, %20 ], [ %46, %49 ]
  %54 = phi i64 [ 1, %20 ], [ %45, %49 ]
  %55 = icmp ne i64 %26, 0, !dbg !354
  tail call void @llvm.assume(i1 %55), !dbg !354
    #dbg_value(i64 %53, !329, !DIExpression(), !331)
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 %53, !dbg !348
  %57 = load i8, ptr %56, align 1, !dbg !348
  %58 = icmp eq i8 %57, 95, !dbg !362
  %59 = select i1 %58, i8 32, i8 %57, !dbg !363
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 %53, !dbg !352
  store i8 %59, ptr %60, align 1, !dbg !364
    #dbg_value(i64 %54, !329, !DIExpression(), !331)
  br label %61, !dbg !365

61:                                               ; preds = %49, %52
  %62 = phi i64 [ %50, %49 ], [ %54, %52 ]
  %63 = and i64 %62, 4294967295, !dbg !365
  br label %64, !dbg !365

64:                                               ; preds = %61, %14
  %65 = phi i64 [ 0, %14 ], [ %63, %61 ], !dbg !366
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 %65, !dbg !365
  store i8 0, ptr %66, align 1, !dbg !367
  ret void, !dbg !368
}

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #5

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #5

; Function Attrs: noimplicitfloat
declare !dbg !380 dso_local i32 @stat(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !385 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!19}
!llvm.module.flags = !{!30, !31, !32, !33, !34, !35, !36}
!llvm.ident = !{!37}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 24, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_extras.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 9)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 27, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 3)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 34, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 6)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 34, type: !3, isLocal: true, isDefinition: true)
!19 = distinct !DICompileUnit(language: DW_LANG_C99, file: !20, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !21, globals: !29, splitDebugInlining: false, nameTableKind: None)
!20 = !DIFile(filename: "/src/port/src/plat_extras.c", directory: "/src")
!21 = !{!22, !23, !24, !27, !28}
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !25, line: 40, baseType: !26)
!25 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!26 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!27 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!28 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!29 = !{!0, !7, !12, !17}
!30 = !{i32 7, !"Dwarf Version", i32 4}
!31 = !{i32 2, !"Debug Info Version", i32 3}
!32 = !{i32 1, !"wchar_size", i32 2}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 2}
!35 = !{i32 1, !"MaxTLSAlign", i32 65536}
!36 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!37 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!38 = distinct !DISubprogram(name: "PortExtras_Dir", scope: !2, file: !2, line: 23, type: !39, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !45, keyInstructions: true)
!39 = !DISubroutineType(types: !40)
!40 = !{!41, !42, !42, !44, !27}
!41 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!45 = !{!46, !47, !48, !49, !50, !51}
!46 = !DILocalVariable(name: "kind", arg: 1, scope: !38, file: !2, line: 23, type: !42)
!47 = !DILocalVariable(name: "env", arg: 2, scope: !38, file: !2, line: 23, type: !42)
!48 = !DILocalVariable(name: "out", arg: 3, scope: !38, file: !2, line: 23, type: !44)
!49 = !DILocalVariable(name: "size", arg: 4, scope: !38, file: !2, line: 23, type: !27)
!50 = !DILocalVariable(name: "e", scope: !38, file: !2, line: 24, type: !42)
!51 = !DILocalVariable(name: "data", scope: !38, file: !2, line: 24, type: !42)
!52 = distinct !DIAssignID()
!53 = distinct !DIAssignID()
!54 = distinct !DIAssignID()
!55 = !DILocation(line: 0, scope: !38)
!56 = !DILocation(line: 24, column: 21, scope: !38, atomGroup: 1, atomRank: 2)
!57 = !DILocation(line: 24, column: 42, scope: !38, atomGroup: 2, atomRank: 2)
!58 = !DILocation(line: 26, column: 11, scope: !59, atomGroup: 3, atomRank: 2)
!59 = distinct !DILexicalBlock(scope: !38, file: !2, line: 26, column: 9)
!60 = !DILocation(line: 26, column: 26, scope: !59, atomGroup: 3, atomRank: 1)
!61 = !DILocation(line: 26, column: 29, scope: !59)
!62 = !DILocation(line: 26, column: 34, scope: !59, atomGroup: 4, atomRank: 2)
!63 = !DILocation(line: 26, column: 26, scope: !59, atomGroup: 4, atomRank: 1)
!64 = !DILocation(line: 27, column: 23, scope: !65)
!65 = distinct !DILexicalBlock(scope: !59, file: !2, line: 26, column: 43)
!66 = !DILocation(line: 27, column: 9, scope: !65)
!67 = !DILocalVariable(name: "st", scope: !68, file: !2, line: 18, type: !73)
!68 = distinct !DISubprogram(name: "is_dir", scope: !2, file: !2, line: 17, type: !69, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !71, keyInstructions: true)
!69 = !DISubroutineType(types: !70)
!70 = !{!41, !42}
!71 = !{!72, !67}
!72 = !DILocalVariable(name: "path", arg: 1, scope: !68, file: !2, line: 17, type: !42)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "stat", file: !74, line: 40, size: 384, align: 64, elements: !75)
!74 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/_mingw_stat64.h", directory: "")
!75 = !{!76, !79, !82, !83, !85, !86, !87, !88, !91, !95, !96}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "st_dev", scope: !73, file: !74, line: 41, baseType: !77, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "_dev_t", file: !78, line: 51, baseType: !27)
!78 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/sys/types.h", directory: "")
!79 = !DIDerivedType(tag: DW_TAG_member, name: "st_ino", scope: !73, file: !74, line: 42, baseType: !80, size: 16, offset: 32)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "_ino_t", file: !78, line: 43, baseType: !81)
!81 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "st_mode", scope: !73, file: !74, line: 43, baseType: !81, size: 16, offset: 48)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "st_nlink", scope: !73, file: !74, line: 44, baseType: !84, size: 16, offset: 64)
!84 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "st_uid", scope: !73, file: !74, line: 45, baseType: !84, size: 16, offset: 80)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "st_gid", scope: !73, file: !74, line: 46, baseType: !84, size: 16, offset: 96)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "st_rdev", scope: !73, file: !74, line: 47, baseType: !77, size: 32, offset: 128)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !73, file: !74, line: 48, baseType: !89, size: 32, offset: 160)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "_off_t", file: !90, line: 5, baseType: !28)
!90 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h", directory: "")
!91 = !DIDerivedType(tag: DW_TAG_member, name: "st_atime", scope: !73, file: !74, line: 49, baseType: !92, size: 64, offset: 192)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !25, line: 143, baseType: !93)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time64_t", file: !25, line: 128, baseType: !94)
!94 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "st_mtime", scope: !73, file: !74, line: 50, baseType: !92, size: 64, offset: 256)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "st_ctime", scope: !73, file: !74, line: 51, baseType: !92, size: 64, offset: 320)
!97 = !DILocation(line: 0, scope: !68, inlinedAt: !98)
!98 = distinct !DILocation(line: 28, column: 16, scope: !65)
!99 = !DILocation(line: 18, column: 5, scope: !68, inlinedAt: !98)
!100 = !DILocation(line: 19, column: 12, scope: !68, inlinedAt: !98)
!101 = !DILocation(line: 19, column: 28, scope: !68, inlinedAt: !98, atomGroup: 2, atomRank: 2)
!102 = !DILocation(line: 19, column: 33, scope: !68, inlinedAt: !98, atomGroup: 2, atomRank: 1)
!103 = !DILocation(line: 20, column: 1, scope: !68, inlinedAt: !98)
!104 = !DILocation(line: 28, column: 9, scope: !65, atomGroup: 5, atomRank: 1)
!105 = !DILocation(line: 30, column: 19, scope: !38)
!106 = !DILocation(line: 30, column: 5, scope: !38)
!107 = !DILocation(line: 0, scope: !68, inlinedAt: !108)
!108 = distinct !DILocation(line: 31, column: 9, scope: !109)
!109 = distinct !DILexicalBlock(scope: !38, file: !2, line: 31, column: 9)
!110 = !DILocation(line: 18, column: 5, scope: !68, inlinedAt: !108)
!111 = !DILocation(line: 19, column: 12, scope: !68, inlinedAt: !108)
!112 = !DILocation(line: 19, column: 28, scope: !68, inlinedAt: !108, atomGroup: 2, atomRank: 2)
!113 = !DILocation(line: 19, column: 33, scope: !68, inlinedAt: !108, atomGroup: 2, atomRank: 1)
!114 = !DILocation(line: 20, column: 1, scope: !68, inlinedAt: !108)
!115 = !DILocation(line: 31, column: 9, scope: !109, atomGroup: 6, atomRank: 1)
!116 = !DILocation(line: 34, column: 39, scope: !38, atomGroup: 8, atomRank: 2)
!117 = !DILocation(line: 34, column: 34, scope: !38, atomGroup: 8, atomRank: 1)
!118 = !DILocation(line: 34, column: 5, scope: !38)
!119 = !DILocation(line: 0, scope: !68, inlinedAt: !120)
!120 = distinct !DILocation(line: 35, column: 12, scope: !38)
!121 = !DILocation(line: 18, column: 5, scope: !68, inlinedAt: !120)
!122 = !DILocation(line: 19, column: 12, scope: !68, inlinedAt: !120)
!123 = !DILocation(line: 19, column: 28, scope: !68, inlinedAt: !120, atomGroup: 2, atomRank: 2)
!124 = !DILocation(line: 19, column: 33, scope: !68, inlinedAt: !120, atomGroup: 2, atomRank: 1)
!125 = !DILocation(line: 20, column: 1, scope: !68, inlinedAt: !120)
!126 = !DILocation(line: 35, column: 5, scope: !38, atomGroup: 9, atomRank: 1)
!127 = !DILocation(line: 36, column: 1, scope: !38, atomGroup: 10, atomRank: 1)
!128 = !DISubprogram(name: "getenv", scope: !129, file: !129, line: 441, type: !130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!129 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!130 = !DISubroutineType(types: !131)
!131 = !{!44, !42}
!132 = distinct !DISubprogram(name: "snprintf", scope: !133, file: !133, line: 437, type: !134, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !136, keyInstructions: true)
!133 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!134 = !DISubroutineType(cc: DW_CC_nocall, types: !135)
!135 = !{!41, !44, !24, !42, null}
!136 = !{!137, !138, !139, !140, !141}
!137 = !DILocalVariable(name: "__stream", arg: 1, scope: !132, file: !133, line: 437, type: !44)
!138 = !DILocalVariable(name: "__n", arg: 2, scope: !132, file: !133, line: 437, type: !24)
!139 = !DILocalVariable(name: "__format", arg: 3, scope: !132, file: !133, line: 437, type: !42)
!140 = !DILocalVariable(name: "__retval", scope: !132, file: !133, line: 439, type: !41)
!141 = !DILocalVariable(name: "__local_argv", scope: !132, file: !133, line: 440, type: !142)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !44)
!143 = distinct !DIAssignID()
!144 = !DILocation(line: 0, scope: !132)
!145 = !DILocation(line: 440, column: 3, scope: !132)
!146 = !DILocation(line: 440, column: 35, scope: !132)
!147 = !DILocation(line: 441, column: 58, scope: !132)
!148 = !DILocation(line: 441, column: 14, scope: !132, atomGroup: 1, atomRank: 2)
!149 = !DILocation(line: 442, column: 3, scope: !132)
!150 = !DILocation(line: 444, column: 1, scope: !132)
!151 = !DILocation(line: 443, column: 3, scope: !132, atomGroup: 3, atomRank: 1)
!152 = distinct !DISubprogram(name: "PortExtras_Scan", scope: !2, file: !2, line: 47, type: !153, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !159, keyInstructions: true)
!153 = !DISubroutineType(types: !154)
!154 = !{!41, !42, !42, !155, !41}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1024, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 128)
!159 = !{!160, !161, !162, !163, !164, !199, !201, !202, !203, !205}
!160 = !DILocalVariable(name: "dir", arg: 1, scope: !152, file: !2, line: 47, type: !42)
!161 = !DILocalVariable(name: "ext", arg: 2, scope: !152, file: !2, line: 47, type: !42)
!162 = !DILocalVariable(name: "names", arg: 3, scope: !152, file: !2, line: 47, type: !155)
!163 = !DILocalVariable(name: "max", arg: 4, scope: !152, file: !2, line: 47, type: !41)
!164 = !DILocalVariable(name: "d", scope: !152, file: !2, line: 48, type: !165)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !166, size: 64)
!166 = !DIDerivedType(tag: DW_TAG_typedef, name: "DIR", file: !167, line: 61, baseType: !168)
!167 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/dirent.h", directory: "")
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !167, line: 38, size: 4672, align: 64, elements: !169)
!169 = !{!170, !185, !192, !194, !195}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "dd_dta", scope: !168, file: !167, line: 41, baseType: !171, size: 2368, align: 64)
!171 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_finddata64i32_t", file: !172, line: 53, size: 2368, align: 64, elements: !173)
!172 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/io.h", directory: "")
!173 = !{!174, !175, !176, !177, !178, !181}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "attrib", scope: !171, file: !172, line: 54, baseType: !27, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "time_create", scope: !171, file: !172, line: 55, baseType: !93, size: 64, offset: 64)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "time_access", scope: !171, file: !172, line: 56, baseType: !93, size: 64, offset: 128)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "time_write", scope: !171, file: !172, line: 57, baseType: !93, size: 64, offset: 192)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !171, file: !172, line: 58, baseType: !179, size: 32, offset: 256)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "_fsize_t", file: !172, line: 29, baseType: !180)
!180 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !171, file: !172, line: 59, baseType: !182, size: 2080, offset: 288)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2080, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 260)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "dd_dir", scope: !168, file: !167, line: 46, baseType: !186, size: 2144, align: 32, offset: 2368)
!186 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dirent", file: !167, line: 25, size: 2144, align: 32, elements: !187)
!187 = !{!188, !189, !190, !191}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino", scope: !186, file: !167, line: 27, baseType: !28, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "d_reclen", scope: !186, file: !167, line: 28, baseType: !81, size: 16, offset: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "d_namlen", scope: !186, file: !167, line: 29, baseType: !81, size: 16, offset: 48)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "d_name", scope: !186, file: !167, line: 30, baseType: !182, size: 2080, offset: 64)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "dd_handle", scope: !168, file: !167, line: 49, baseType: !193, size: 64, offset: 4544)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !25, line: 67, baseType: !94)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "dd_stat", scope: !168, file: !167, line: 57, baseType: !41, size: 32, offset: 4608)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "dd_name", scope: !168, file: !167, line: 60, baseType: !196, size: 8, offset: 4640)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 1)
!199 = !DILocalVariable(name: "de", scope: !152, file: !2, line: 49, type: !200)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 64)
!201 = !DILocalVariable(name: "el", scope: !152, file: !2, line: 50, type: !24)
!202 = !DILocalVariable(name: "n", scope: !152, file: !2, line: 51, type: !41)
!203 = !DILocalVariable(name: "l", scope: !204, file: !2, line: 57, type: !24)
!204 = distinct !DILexicalBlock(scope: !152, file: !2, line: 56, column: 57)
!205 = !DILocalVariable(name: "k", scope: !204, file: !2, line: 58, type: !24)
!206 = !DILocation(line: 0, scope: !152)
!207 = !DILocation(line: 48, column: 14, scope: !152, atomGroup: 1, atomRank: 2)
!208 = !DILocation(line: 50, column: 17, scope: !152, atomGroup: 2, atomRank: 2)
!209 = !DILocation(line: 53, column: 11, scope: !210, atomGroup: 4, atomRank: 2)
!210 = distinct !DILexicalBlock(scope: !152, file: !2, line: 53, column: 9)
!211 = !DILocation(line: 53, column: 11, scope: !210, atomGroup: 4, atomRank: 1)
!212 = !DILocation(line: 56, column: 18, scope: !152, atomGroup: 24, atomRank: 2)
!213 = !DILocation(line: 56, column: 30, scope: !152, atomGroup: 25, atomRank: 2)
!214 = !DILocation(line: 56, column: 45, scope: !152, atomGroup: 25, atomRank: 1)
!215 = !DILocation(line: 56, column: 5, scope: !152, atomGroup: 26, atomRank: 1)
!216 = !DILocation(line: 57, column: 31, scope: !204)
!217 = !DILocation(line: 57, column: 20, scope: !204, atomGroup: 9, atomRank: 2)
!218 = !DILocation(line: 0, scope: !204)
!219 = !DILocation(line: 59, column: 15, scope: !220, atomGroup: 10, atomRank: 2)
!220 = distinct !DILexicalBlock(scope: !204, file: !2, line: 59, column: 13)
!221 = !DILocation(line: 59, column: 21, scope: !220, atomGroup: 10, atomRank: 1)
!222 = !DILocation(line: 62, column: 67, scope: !223)
!223 = distinct !DILexicalBlock(scope: !224, file: !2, line: 62, column: 9)
!224 = distinct !DILexicalBlock(scope: !204, file: !2, line: 62, column: 9)
!225 = !DILocation(line: 62, column: 54, scope: !223)
!226 = !DILocation(line: 62, column: 28, scope: !223, atomGroup: 23, atomRank: 1)
!227 = !DILocation(line: 62, column: 39, scope: !223)
!228 = !DILocation(line: 62, column: 31, scope: !223)
!229 = !DILocation(line: 62, column: 81, scope: !223)
!230 = !DILocation(line: 62, column: 78, scope: !223)
!231 = !DILocation(line: 62, column: 9, scope: !224, atomGroup: 15, atomRank: 1)
!232 = !DILocation(line: 62, column: 90, scope: !223, atomGroup: 16, atomRank: 2)
!233 = !DILocation(line: 62, column: 23, scope: !223, atomGroup: 14, atomRank: 2)
!234 = !DILocation(line: 62, column: 28, scope: !223, atomGroup: 14, atomRank: 1)
!235 = distinct !{!235, !236, !237}
!236 = !DILocation(line: 62, column: 9, scope: !224)
!237 = !DILocation(line: 63, column: 9, scope: !224)
!238 = !DILocation(line: 64, column: 15, scope: !239, atomGroup: 18, atomRank: 2)
!239 = distinct !DILexicalBlock(scope: !204, file: !2, line: 64, column: 13)
!240 = !DILocation(line: 64, column: 15, scope: !239, atomGroup: 18, atomRank: 1)
!241 = !DILocation(line: 65, column: 29, scope: !242, atomGroup: 19, atomRank: 2)
!242 = distinct !DILexicalBlock(scope: !239, file: !2, line: 64, column: 22)
!243 = !DILocation(line: 65, column: 22, scope: !242)
!244 = !DILocation(line: 65, column: 13, scope: !242)
!245 = !DILocation(line: 66, column: 9, scope: !242)
!246 = !DILocation(line: 56, column: 18, scope: !152, atomGroup: 6, atomRank: 2)
!247 = !DILocation(line: 56, column: 30, scope: !152, atomGroup: 7, atomRank: 2)
!248 = !DILocation(line: 56, column: 45, scope: !152, atomGroup: 7, atomRank: 1)
!249 = !DILocation(line: 56, column: 5, scope: !152, atomGroup: 8, atomRank: 1)
!250 = !DILocation(line: 51, column: 9, scope: !152, atomGroup: 3, atomRank: 1)
!251 = !DILocation(line: 68, column: 5, scope: !152)
!252 = !DILocation(line: 69, column: 18, scope: !152)
!253 = !DILocation(line: 69, column: 5, scope: !152)
!254 = !DILocation(line: 70, column: 5, scope: !152, atomGroup: 20, atomRank: 1)
!255 = !DILocation(line: 71, column: 1, scope: !152, atomGroup: 21, atomRank: 1)
!256 = !DISubprogram(name: "opendir", scope: !167, file: !167, line: 63, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DISubroutineType(types: !258)
!258 = !{!165, !42}
!259 = !DISubprogram(name: "strlen", scope: !260, file: !260, line: 64, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!260 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!261 = !DISubroutineType(types: !262)
!262 = !{!24, !42}
!263 = !DISubprogram(name: "readdir", scope: !167, file: !167, line: 64, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubroutineType(types: !265)
!265 = !{!200, !165}
!266 = !DISubprogram(name: "tolower", scope: !267, file: !267, line: 133, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/ctype.h", directory: "")
!268 = !DISubroutineType(types: !269)
!269 = !{!41, !41}
!270 = !DISubprogram(name: "closedir", scope: !167, file: !167, line: 65, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubroutineType(types: !272)
!272 = !{!41, !165}
!273 = !DISubprogram(name: "qsort", scope: !129, file: !129, line: 435, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!274 = !DISubroutineType(types: !275)
!275 = !{null, !22, !24, !24, !276}
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !277, size: 64)
!277 = !DISubroutineType(types: !278)
!278 = !{!41, !279, !279}
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 64)
!280 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!281 = distinct !DISubprogram(name: "name_cmp", scope: !2, file: !2, line: 38, type: !277, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !282, keyInstructions: true)
!282 = !{!283, !284, !285, !288}
!283 = !DILocalVariable(name: "a", arg: 1, scope: !281, file: !2, line: 38, type: !279)
!284 = !DILocalVariable(name: "b", arg: 2, scope: !281, file: !2, line: 38, type: !279)
!285 = !DILocalVariable(name: "x", scope: !281, file: !2, line: 39, type: !286)
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!287 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!288 = !DILocalVariable(name: "y", scope: !281, file: !2, line: 39, type: !286)
!289 = !DILocation(line: 0, scope: !281)
!290 = !DILocation(line: 40, column: 12, scope: !291)
!291 = distinct !DILexicalBlock(scope: !292, file: !2, line: 40, column: 5)
!292 = distinct !DILexicalBlock(scope: !281, file: !2, line: 40, column: 5)
!293 = !DILocation(line: 40, column: 15, scope: !291, atomGroup: 22, atomRank: 2)
!294 = !DILocation(line: 40, column: 23, scope: !291, atomGroup: 22, atomRank: 1)
!295 = !DILocation(line: 40, column: 26, scope: !291)
!296 = !DILocation(line: 40, column: 49, scope: !291)
!297 = !DILocation(line: 40, column: 41, scope: !291)
!298 = !DILocation(line: 40, column: 38, scope: !291)
!299 = !DILocation(line: 40, column: 5, scope: !292, atomGroup: 4, atomRank: 1)
!300 = !DILocation(line: 42, column: 20, scope: !281)
!301 = !DILocation(line: 40, column: 55, scope: !291, atomGroup: 5, atomRank: 2)
!302 = !DILocation(line: 40, column: 60, scope: !291, atomGroup: 6, atomRank: 2)
!303 = !DILocation(line: 40, column: 15, scope: !291, atomGroup: 3, atomRank: 2)
!304 = !DILocation(line: 40, column: 23, scope: !291, atomGroup: 3, atomRank: 1)
!305 = distinct !{!305, !306, !307}
!306 = !DILocation(line: 40, column: 5, scope: !292)
!307 = !DILocation(line: 41, column: 5, scope: !292)
!308 = !DILocation(line: 42, column: 12, scope: !281)
!309 = !DILocation(line: 42, column: 35, scope: !281)
!310 = !DILocation(line: 42, column: 27, scope: !281)
!311 = !DILocation(line: 42, column: 24, scope: !281, atomGroup: 9, atomRank: 2)
!312 = !DILocation(line: 42, column: 12, scope: !281, atomGroup: 9, atomRank: 1)
!313 = !DILocation(line: 42, column: 49, scope: !281)
!314 = !DILocation(line: 42, column: 41, scope: !281)
!315 = !DILocation(line: 42, column: 63, scope: !281)
!316 = !DILocation(line: 42, column: 55, scope: !281)
!317 = !DILocation(line: 42, column: 53, scope: !281)
!318 = !DILocation(line: 42, column: 69, scope: !281)
!319 = !DILocation(line: 42, column: 12, scope: !281, atomGroup: 10, atomRank: 2)
!320 = !DILocation(line: 42, column: 5, scope: !281, atomGroup: 10, atomRank: 1)
!321 = distinct !DISubprogram(name: "PortExtras_NameFromFile", scope: !2, file: !2, line: 74, type: !322, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !324, keyInstructions: true)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !42, !44, !27}
!324 = !{!325, !326, !327, !328, !329, !330}
!325 = !DILocalVariable(name: "file", arg: 1, scope: !321, file: !2, line: 74, type: !42)
!326 = !DILocalVariable(name: "name", arg: 2, scope: !321, file: !2, line: 74, type: !44)
!327 = !DILocalVariable(name: "size", arg: 3, scope: !321, file: !2, line: 74, type: !27)
!328 = !DILocalVariable(name: "dot", scope: !321, file: !2, line: 75, type: !42)
!329 = !DILocalVariable(name: "i", scope: !321, file: !2, line: 76, type: !27)
!330 = !DILocalVariable(name: "n", scope: !321, file: !2, line: 76, type: !27)
!331 = !DILocation(line: 0, scope: !321)
!332 = !DILocation(line: 75, column: 23, scope: !321, atomGroup: 1, atomRank: 2)
!333 = !DILocation(line: 76, column: 36, scope: !321, atomGroup: 3, atomRank: 2)
!334 = !DILocation(line: 76, column: 32, scope: !321, atomGroup: 3, atomRank: 1)
!335 = !DILocation(line: 76, column: 57, scope: !321)
!336 = !DILocation(line: 76, column: 32, scope: !321)
!337 = !DILocation(line: 76, column: 72, scope: !321)
!338 = !DILocation(line: 76, column: 66, scope: !321)
!339 = !DILocation(line: 76, column: 32, scope: !321, atomGroup: 2, atomRank: 3)
!340 = !DILocation(line: 76, column: 21, scope: !321, atomGroup: 2, atomRank: 2)
!341 = !DILocation(line: 78, column: 19, scope: !342, atomGroup: 29, atomRank: 2)
!342 = distinct !DILexicalBlock(scope: !343, file: !2, line: 78, column: 5)
!343 = distinct !DILexicalBlock(scope: !321, file: !2, line: 78, column: 5)
!344 = !DILocation(line: 78, column: 23, scope: !342, atomGroup: 29, atomRank: 1)
!345 = !DILocation(line: 78, column: 5, scope: !343, atomGroup: 30, atomRank: 1)
!346 = !DILocation(line: 78, column: 5, scope: !343)
!347 = !DILocation(line: 78, column: 23, scope: !342, atomGroup: 5, atomRank: 1)
!348 = !DILocation(line: 79, column: 19, scope: !349)
!349 = distinct !DILexicalBlock(scope: !342, file: !2, line: 78, column: 45)
!350 = !DILocation(line: 79, column: 27, scope: !349, atomGroup: 8, atomRank: 2)
!351 = !DILocation(line: 79, column: 19, scope: !349, atomGroup: 8, atomRank: 1)
!352 = !DILocation(line: 79, column: 9, scope: !349)
!353 = !DILocation(line: 79, column: 17, scope: !349, atomGroup: 7, atomRank: 1)
!354 = !DILocation(line: 78, column: 5, scope: !343, atomGroup: 6, atomRank: 1)
!355 = !DILocation(line: 79, column: 27, scope: !349, atomGroup: 35, atomRank: 2)
!356 = !DILocation(line: 79, column: 19, scope: !349, atomGroup: 35, atomRank: 1)
!357 = !DILocation(line: 79, column: 17, scope: !349, atomGroup: 36, atomRank: 1)
!358 = !DILocation(line: 78, column: 23, scope: !342, atomGroup: 37, atomRank: 1)
!359 = !DILocation(line: 78, column: 5, scope: !343, atomGroup: 38, atomRank: 1)
!360 = distinct !{!360, !346, !361}
!361 = !DILocation(line: 80, column: 5, scope: !343)
!362 = !DILocation(line: 79, column: 27, scope: !349, atomGroup: 31, atomRank: 2)
!363 = !DILocation(line: 79, column: 19, scope: !349, atomGroup: 31, atomRank: 1)
!364 = !DILocation(line: 79, column: 17, scope: !349, atomGroup: 32, atomRank: 1)
!365 = !DILocation(line: 81, column: 5, scope: !321)
!366 = !DILocation(line: 78, scope: !343, atomGroup: 4, atomRank: 1)
!367 = !DILocation(line: 81, column: 13, scope: !321, atomGroup: 11, atomRank: 1)
!368 = !DILocation(line: 82, column: 1, scope: !321, atomGroup: 12, atomRank: 1)
!369 = !DISubprogram(name: "strrchr", scope: !260, file: !260, line: 93, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubroutineType(types: !371)
!371 = !{!44, !42, !41}
!372 = !DISubprogram(name: "__mingw_vsnprintf", scope: !133, file: !133, line: 163, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{!41, !375, !24, !376, !377}
!375 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !44)
!376 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !42)
!377 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !378, line: 31, baseType: !379)
!378 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!379 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !378, line: 24, baseType: !142)
!380 = !DISubprogram(name: "stat", scope: !381, file: !381, line: 185, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/sys/stat.h", directory: "")
!382 = !DISubroutineType(types: !383)
!383 = !{!41, !42, !384}
!384 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!385 = !DISubprogram(name: "strcmp", scope: !260, file: !260, line: 63, type: !386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!386 = !DISubroutineType(types: !387)
!387 = !{!41, !42, !42}
