; ModuleID = '/src/port/src/plat_mc.c'
source_filename = "/src/port/src/plat_mc.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { i32, i32, i32, [600 x i8] }
%struct.stat = type { i32, i16, i16, i16, i16, i16, i32, i32, i64, i64, i64 }

@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !0
@sSeen = internal unnamed_addr global i1 false, align 4, !dbg !7
@sMc = internal global [8 x %struct.anon] zeroinitializer, align 16, !dbg !42
@.str.1 = private unnamed_addr constant [4 x i8] c"r+b\00", align 1, !dbg !18
@.str.2 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !23
@.str.3 = private unnamed_addr constant [4 x i8] c"w+b\00", align 1, !dbg !28
@sHost = internal unnamed_addr global [8 x ptr] zeroinitializer, section ".porthst", align 16, !dbg !76
@sHostPath = internal global [8 x [600 x i8]] zeroinitializer, section ".porthst", align 16, !dbg !93
@.str.4 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !30
@.str.5 = private unnamed_addr constant [2 x i8] c"*\00", align 1, !dbg !32
@sLastCmd = internal unnamed_addr global i32 0, align 4, !dbg !37
@sLastResult = internal unnamed_addr global i32 0, align 4, !dbg !39
@.str.6 = private unnamed_addr constant [10 x i8] c"BT3_SAVES\00", align 1, !dbg !57
@.str.7 = private unnamed_addr constant [6 x i8] c"saves\00", align 1, !dbg !62
@.str.8 = private unnamed_addr constant [9 x i8] c"%s/card1\00", align 1, !dbg !67
@.str.9 = private unnamed_addr constant [3 x i8] c"..\00", align 1, !dbg !72
@.str.10 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !74

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @func_002A1A48() local_unnamed_addr #0 !dbg !105 {
  ret i32 0, !dbg !108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A25B8(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4) local_unnamed_addr #1 !dbg !109 {
  %6 = alloca [600 x i8], align 16, !DIAssignID !121
    #dbg_assign(i1 poison, !119, !DIExpression(), !121, ptr %6, !DIExpression(), !122)
    #dbg_value(i32 %0, !114, !DIExpression(), !122)
    #dbg_value(i32 %1, !115, !DIExpression(), !122)
    #dbg_value(ptr %2, !116, !DIExpression(), !122)
    #dbg_value(ptr %3, !117, !DIExpression(), !122)
    #dbg_value(ptr %4, !118, !DIExpression(), !122)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !123
  %7 = icmp eq i32 %1, 0, !dbg !124
  br i1 %7, label %8, label %11, !dbg !125

8:                                                ; preds = %5
  %9 = call fastcc i32 @host_path(i32 noundef %0, ptr noundef nonnull @.str, ptr noundef %6) #10, !dbg !126
  %10 = icmp ne i32 %9, 0, !dbg !127
  br label %11

11:                                               ; preds = %8, %5
  %12 = phi i1 [ false, %5 ], [ %10, %8 ], !dbg !122
    #dbg_value(i1 %12, !120, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !122)
  %13 = icmp eq ptr %2, null, !dbg !128
  br i1 %13, label %16, label %14, !dbg !130

14:                                               ; preds = %11
  %15 = select i1 %12, i32 2, i32 0, !dbg !131
  store i32 %15, ptr %2, align 4, !dbg !133
  br label %16, !dbg !134

16:                                               ; preds = %14, %11
  %17 = icmp eq ptr %3, null, !dbg !135
  br i1 %17, label %20, label %18, !dbg !137

18:                                               ; preds = %16
  %19 = select i1 %12, i32 8000, i32 0, !dbg !138
  store i32 %19, ptr %3, align 4, !dbg !140
  br label %20, !dbg !141

20:                                               ; preds = %18, %16
  %21 = icmp eq ptr %4, null, !dbg !142
  br i1 %21, label %24, label %22, !dbg !144

22:                                               ; preds = %20
  %23 = zext i1 %12 to i32, !dbg !145
  store i32 %23, ptr %4, align 4, !dbg !147
  br label %24, !dbg !148

24:                                               ; preds = %22, %20
  br i1 %12, label %25, label %28, !dbg !149

25:                                               ; preds = %24
  %26 = load i1, ptr @sSeen, align 4, !dbg !151
  br i1 %26, label %28, label %27, !dbg !153

27:                                               ; preds = %25
  store i1 true, ptr @sSeen, align 4, !dbg !154
    #dbg_value(i32 1, !156, !DIExpression(), !162)
    #dbg_value(i32 -1, !161, !DIExpression(), !162)
  br label %28, !dbg !164

28:                                               ; preds = %25, %24, %27
  %29 = phi i32 [ -10, %24 ], [ -1, %27 ], [ 0, %25 ]
  store i32 1, ptr @sLastCmd, align 4, !dbg !165
  store i32 %29, ptr @sLastResult, align 4, !dbg !166
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !167
  ret i32 0, !dbg !168
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @host_path(i32 noundef %0, ptr noundef %1, ptr noundef nonnull %2) unnamed_addr #1 !dbg !169 {
  %4 = alloca [512 x i8], align 16, !DIAssignID !184
    #dbg_assign(i1 poison, !180, !DIExpression(), !184, ptr %4, !DIExpression(), !185)
    #dbg_value(i32 %0, !175, !DIExpression(), !185)
    #dbg_value(ptr %1, !176, !DIExpression(), !185)
    #dbg_value(ptr %2, !177, !DIExpression(), !185)
    #dbg_value(i64 600, !178, !DIExpression(), !185)
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.6) #11, !dbg !186
  %6 = icmp eq ptr %5, null, !dbg !187
  br i1 %6, label %9, label %7, !dbg !188

7:                                                ; preds = %3
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.6) #11, !dbg !189
  br label %9, !dbg !186

9:                                                ; preds = %3, %7
  %10 = phi ptr [ %8, %7 ], [ @.str.7, %3 ], !dbg !190
    #dbg_value(ptr %10, !179, !DIExpression(), !185)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !191
  %11 = icmp eq i32 %0, 0, !dbg !192
  br i1 %11, label %12, label %24, !dbg !194

12:                                               ; preds = %9
  %13 = tail call i32 @_mkdir(ptr noundef %10) #11, !dbg !195
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 512, ptr noundef @.str.8, ptr noundef %10) #10, !dbg !196
  %14 = call i32 @_mkdir(ptr noundef nonnull %4) #11, !dbg !197
  br label %15, !dbg !198

15:                                               ; preds = %15, %12
  %16 = phi ptr [ %1, %12 ], [ %19, %15 ]
    #dbg_value(ptr %16, !176, !DIExpression(), !185)
  %17 = load i8, ptr %16, align 1, !dbg !199
  %18 = icmp eq i8 %17, 47, !dbg !200
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 1, !dbg !201
    #dbg_value(ptr %19, !176, !DIExpression(), !185)
  br i1 %18, label %15, label %20, !dbg !203, !llvm.loop !204

20:                                               ; preds = %15
  %21 = call ptr @strstr(ptr noundef nonnull %16, ptr noundef nonnull @.str.9) #11, !dbg !206
  %22 = icmp eq ptr %21, null, !dbg !208
  br i1 %22, label %23, label %24, !dbg !209

23:                                               ; preds = %20
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %2, i64 noundef 600, ptr noundef @.str.10, ptr noundef nonnull %4, ptr noundef nonnull %16) #10, !dbg !210
  br label %24, !dbg !211

24:                                               ; preds = %20, %9, %23
  %25 = phi i32 [ 1, %23 ], [ 0, %9 ], [ 0, %20 ], !dbg !185
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !212
  ret i32 %25, !dbg !213
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A1E58(i32 noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !214 {
  %5 = alloca [600 x i8], align 16, !DIAssignID !225
    #dbg_assign(i1 poison, !222, !DIExpression(), !225, ptr %5, !DIExpression(), !226)
    #dbg_value(i32 %0, !218, !DIExpression(), !226)
    #dbg_value(i32 %1, !219, !DIExpression(), !226)
    #dbg_value(ptr %2, !220, !DIExpression(), !226)
    #dbg_value(i32 %3, !221, !DIExpression(), !226)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !227
  %6 = icmp eq i32 %1, 0, !dbg !228
  br i1 %6, label %7, label %61, !dbg !230

7:                                                ; preds = %4
  %8 = call fastcc i32 @host_path(i32 noundef %0, ptr noundef %2, ptr noundef %5) #10, !dbg !231
  %9 = icmp eq i32 %8, 0, !dbg !232
  br i1 %9, label %61, label %10, !dbg !233

10:                                               ; preds = %7
    #dbg_value(i64 0, !224, !DIExpression(), !226)
  %11 = load i32, ptr @sMc, align 16, !dbg !234
  %12 = icmp eq i32 %11, 0, !dbg !237
  br i1 %12, label %34, label %13, !dbg !238

13:                                               ; preds = %10
    #dbg_value(i64 1, !224, !DIExpression(), !226)
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 612), align 4, !dbg !234
  %15 = icmp eq i32 %14, 0, !dbg !237
  br i1 %15, label %34, label %16, !dbg !239

16:                                               ; preds = %13
    #dbg_value(i64 2, !224, !DIExpression(), !226)
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 1224), align 8, !dbg !234
  %18 = icmp eq i32 %17, 0, !dbg !237
  br i1 %18, label %34, label %19, !dbg !240

19:                                               ; preds = %16
    #dbg_value(i64 3, !224, !DIExpression(), !226)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 1836), align 4, !dbg !234
  %21 = icmp eq i32 %20, 0, !dbg !237
  br i1 %21, label %34, label %22, !dbg !241

22:                                               ; preds = %19
    #dbg_value(i64 4, !224, !DIExpression(), !226)
  %23 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 2448), align 16, !dbg !234
  %24 = icmp eq i32 %23, 0, !dbg !237
  br i1 %24, label %34, label %25, !dbg !242

25:                                               ; preds = %22
    #dbg_value(i64 5, !224, !DIExpression(), !226)
  %26 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 3060), align 4, !dbg !234
  %27 = icmp eq i32 %26, 0, !dbg !237
  br i1 %27, label %34, label %28, !dbg !243

28:                                               ; preds = %25
    #dbg_value(i64 6, !224, !DIExpression(), !226)
  %29 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 3672), align 8, !dbg !234
  %30 = icmp eq i32 %29, 0, !dbg !237
  br i1 %30, label %34, label %31, !dbg !244

31:                                               ; preds = %28
    #dbg_value(i64 7, !224, !DIExpression(), !226)
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sMc, i64 4284), align 4, !dbg !234
  %33 = icmp eq i32 %32, 0, !dbg !237
  br i1 %33, label %34, label %61, !dbg !245

34:                                               ; preds = %10, %13, %16, %19, %22, %25, %28, %31
  %35 = phi i32 [ 0, %10 ], [ 1, %13 ], [ 2, %16 ], [ 3, %19 ], [ 4, %22 ], [ 5, %25 ], [ 6, %28 ], [ 7, %31 ]
  %36 = and i32 %3, 2, !dbg !246
  %37 = icmp eq i32 %36, 0, !dbg !247
  %38 = select i1 %37, ptr @.str.2, ptr @.str.1, !dbg !247
  %39 = call ptr @fopen(ptr noundef nonnull %5, ptr noundef nonnull %38) #11, !dbg !248
    #dbg_value(ptr %39, !223, !DIExpression(), !226)
  %40 = icmp eq ptr %39, null, !dbg !249
  br i1 %40, label %41, label %47, !dbg !251

41:                                               ; preds = %34
  %42 = and i32 %3, 512, !dbg !252
  %43 = icmp eq i32 %42, 0, !dbg !253
  br i1 %43, label %61, label %44, !dbg !254

44:                                               ; preds = %41
  %45 = call ptr @fopen(ptr noundef nonnull %5, ptr noundef nonnull @.str.3) #11, !dbg !255
    #dbg_value(ptr %45, !223, !DIExpression(), !226)
  %46 = icmp eq ptr %45, null, !dbg !257
  br i1 %46, label %61, label %47, !dbg !259

47:                                               ; preds = %34, %44
  %48 = phi ptr [ %45, %44 ], [ %39, %34 ]
  %49 = zext nneg i32 %35 to i64, !dbg !260
  %50 = getelementptr inbounds nuw ptr, ptr @sHost, i64 %49, !dbg !260
  %51 = load ptr, ptr %50, align 8, !dbg !260
  %52 = icmp eq ptr %51, null, !dbg !262
  br i1 %52, label %55, label %53, !dbg !263

53:                                               ; preds = %47
  %54 = call i32 @fclose(ptr noundef nonnull %51) #11, !dbg !264
  br label %55, !dbg !266

55:                                               ; preds = %53, %47
  store ptr %48, ptr %50, align 8, !dbg !267
  %56 = getelementptr inbounds nuw [600 x i8], ptr @sHostPath, i64 %49, !dbg !268
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %56, i64 noundef 600, ptr noundef @.str.4, ptr noundef nonnull %5) #10, !dbg !269
  %57 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %49, !dbg !270
  store i32 1, ptr %57, align 4, !dbg !271
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !272
  store i32 %3, ptr %58, align 4, !dbg !273
  %59 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !274
  store i32 0, ptr %59, align 4, !dbg !275
  %60 = getelementptr inbounds nuw i8, ptr %57, i64 12, !dbg !276
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %60, i64 noundef 600, ptr noundef @.str.4, ptr noundef nonnull %5) #10, !dbg !277
    #dbg_value(i32 2, !156, !DIExpression(), !278)
    #dbg_value(i32 %35, !161, !DIExpression(), !278)
  br label %61, !dbg !280

61:                                               ; preds = %44, %41, %31, %4, %7, %55
  %62 = phi i32 [ %35, %55 ], [ -7, %31 ], [ -10, %4 ], [ -10, %7 ], [ -4, %41 ], [ -4, %44 ]
  store i32 2, ptr @sLastCmd, align 4, !dbg !281
  store i32 %62, ptr @sLastResult, align 4, !dbg !282
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !283
  ret i32 0, !dbg !284
}

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !289 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 noundef range(i64 512, 601) %1, ptr noundef nonnull %2, ...) unnamed_addr #4 !dbg !292 {
  %4 = alloca ptr, align 8, !DIAssignID !302
    #dbg_assign(i1 poison, !300, !DIExpression(), !302, ptr %4, !DIExpression(), !303)
    #dbg_value(ptr %0, !296, !DIExpression(), !303)
    #dbg_value(i64 %1, !297, !DIExpression(), !303)
    #dbg_value(ptr %2, !298, !DIExpression(), !303)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !304
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !305
  %5 = load ptr, ptr %4, align 8, !dbg !306
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #11, !dbg !307
    #dbg_value(i32 %6, !299, !DIExpression(), !303)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !308
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !309
  ret void, !dbg !310
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A1F80(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !311 {
  %4 = alloca [600 x i8], align 16, !DIAssignID !319
    #dbg_assign(i1 poison, !318, !DIExpression(), !319, ptr %4, !DIExpression(), !320)
    #dbg_value(i32 %0, !315, !DIExpression(), !320)
    #dbg_value(i32 %1, !316, !DIExpression(), !320)
    #dbg_value(ptr %2, !317, !DIExpression(), !320)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !321
  %5 = icmp eq i32 %1, 0, !dbg !322
  br i1 %5, label %6, label %13, !dbg !324

6:                                                ; preds = %3
  %7 = call fastcc i32 @host_path(i32 noundef %0, ptr noundef %2, ptr noundef %4) #10, !dbg !325
  %8 = icmp eq i32 %7, 0, !dbg !326
  br i1 %8, label %13, label %9, !dbg !327

9:                                                ; preds = %6
  %10 = call i32 @_mkdir(ptr noundef nonnull %4) #11, !dbg !328
  %11 = icmp eq i32 %10, 0, !dbg !329
  %12 = select i1 %11, i32 0, i32 -4, !dbg !328
    #dbg_value(i32 11, !156, !DIExpression(), !330)
    #dbg_value(i32 %12, !161, !DIExpression(), !330)
  br label %13, !dbg !332

13:                                               ; preds = %3, %6, %9
  %14 = phi i32 [ %12, %9 ], [ -10, %6 ], [ -10, %3 ], !dbg !333
  store i32 11, ptr @sLastCmd, align 4, !dbg !334
  store i32 %14, ptr @sLastResult, align 4, !dbg !333
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !335
  ret i32 0, !dbg !336
}

; Function Attrs: noimplicitfloat
declare !dbg !337 dllimport i32 @_mkdir(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A1FB8(i32 noundef %0) local_unnamed_addr #1 !dbg !341 {
    #dbg_value(i32 %0, !345, !DIExpression(), !346)
  %2 = icmp ugt i32 %0, 7, !dbg !347
  br i1 %2, label %15, label %3, !dbg !347

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !349
  %5 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %4, !dbg !349
  %6 = load i32, ptr %5, align 4, !dbg !350
  %7 = icmp eq i32 %6, 0, !dbg !351
  br i1 %7, label %15, label %8, !dbg !352

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw ptr, ptr @sHost, i64 %4, !dbg !353
  %10 = load ptr, ptr %9, align 8, !dbg !353
  %11 = icmp eq ptr %10, null, !dbg !355
  br i1 %11, label %14, label %12, !dbg !356

12:                                               ; preds = %8
  %13 = tail call i32 @fclose(ptr noundef nonnull %10) #11, !dbg !357
  store ptr null, ptr %9, align 8, !dbg !359
  br label %14, !dbg !360

14:                                               ; preds = %12, %8
  store i32 0, ptr %5, align 4, !dbg !361
    #dbg_value(i32 3, !156, !DIExpression(), !362)
    #dbg_value(i32 0, !161, !DIExpression(), !362)
  br label %15, !dbg !364

15:                                               ; preds = %1, %3, %14
  %16 = phi i32 [ 0, %14 ], [ -4, %3 ], [ -4, %1 ], !dbg !365
  store i32 3, ptr @sLastCmd, align 4, !dbg !366
  store i32 %16, ptr @sLastResult, align 4, !dbg !365
  ret i32 0, !dbg !367
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A2078(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !368 {
    #dbg_value(i32 %0, !372, !DIExpression(), !376)
    #dbg_value(i32 %1, !373, !DIExpression(), !376)
    #dbg_value(i32 %2, !374, !DIExpression(), !376)
  %4 = icmp ugt i32 %0, 7, !dbg !377
  br i1 %4, label %23, label %5, !dbg !377

5:                                                ; preds = %3
  %6 = zext nneg i32 %0 to i64, !dbg !379
  %7 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %6, !dbg !379
  %8 = load i32, ptr %7, align 4, !dbg !380
  %9 = icmp eq i32 %8, 0, !dbg !381
  br i1 %9, label %23, label %10, !dbg !382

10:                                               ; preds = %5
  %11 = tail call fastcc ptr @host_file(i32 noundef %0) #10, !dbg !383
    #dbg_value(ptr %11, !375, !DIExpression(), !376)
  %12 = icmp eq ptr %11, null, !dbg !384
  br i1 %12, label %23, label %13, !dbg !385

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !386
  %15 = load i32, ptr %14, align 4, !dbg !386
  %16 = tail call i32 @fseek(ptr noundef nonnull %11, i32 noundef %15, i32 noundef 0) #11, !dbg !387
  %17 = icmp eq i32 %2, 0, !dbg !388
  %18 = icmp eq i32 %2, 1, !dbg !389
  %19 = select i1 %18, i32 1, i32 2, !dbg !389
  %20 = select i1 %17, i32 0, i32 %19, !dbg !389
  %21 = tail call i32 @fseek(ptr noundef nonnull %11, i32 noundef %1, i32 noundef %20) #11, !dbg !390
  %22 = tail call i32 @ftell(ptr noundef nonnull %11) #11, !dbg !391
  store i32 %22, ptr %14, align 4, !dbg !392
    #dbg_value(i32 4, !156, !DIExpression(), !393)
    #dbg_value(i32 %22, !161, !DIExpression(), !393)
  br label %23, !dbg !395

23:                                               ; preds = %3, %5, %10, %13
  %24 = phi i32 [ %22, %13 ], [ -4, %10 ], [ -4, %5 ], [ -4, %3 ], !dbg !396
  store i32 4, ptr @sLastCmd, align 4, !dbg !397
  store i32 %24, ptr @sLastResult, align 4, !dbg !396
  ret i32 0, !dbg !398
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc ptr @host_file(i32 noundef range(i32 0, 8) %0) unnamed_addr #1 !dbg !399 {
    #dbg_value(i32 %0, !403, !DIExpression(), !404)
  %2 = zext nneg i32 %0 to i64, !dbg !405
  %3 = getelementptr inbounds nuw ptr, ptr @sHost, i64 %2, !dbg !405
  %4 = load ptr, ptr %3, align 8, !dbg !405
  %5 = icmp eq ptr %4, null, !dbg !407
  br i1 %5, label %17, label %6, !dbg !408

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw [600 x i8], ptr @sHostPath, i64 %2, !dbg !409
  %8 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %2, !dbg !410
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !411
  %10 = tail call i32 @strcmp(ptr noundef nonnull %7, ptr noundef nonnull %9) #11, !dbg !412
  %11 = icmp eq i32 %10, 0, !dbg !413
  %12 = load ptr, ptr %3, align 8, !dbg !404
  br i1 %11, label %15, label %13, !dbg !414

13:                                               ; preds = %6
  %14 = tail call i32 @fclose(ptr noundef %12) #11, !dbg !415
  store ptr null, ptr %3, align 8, !dbg !417
  br label %17, !dbg !418

15:                                               ; preds = %6
  %16 = icmp eq ptr %12, null, !dbg !419
  br i1 %16, label %17, label %28, !dbg !421

17:                                               ; preds = %1, %13, %15
  %18 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %2, !dbg !422
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !424
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !425
  %21 = load i32, ptr %20, align 4, !dbg !425
  %22 = and i32 %21, 2, !dbg !426
  %23 = icmp eq i32 %22, 0, !dbg !427
  %24 = select i1 %23, ptr @.str.2, ptr @.str.1, !dbg !427
  %25 = tail call ptr @fopen(ptr noundef nonnull %19, ptr noundef nonnull %24) #11, !dbg !428
  store ptr %25, ptr %3, align 8, !dbg !429
  %26 = getelementptr inbounds nuw [600 x i8], ptr @sHostPath, i64 %2, !dbg !430
  tail call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %26, i64 noundef 600, ptr noundef @.str.4, ptr noundef nonnull %19) #10, !dbg !431
  %27 = load ptr, ptr %3, align 8, !dbg !432
  br label %28, !dbg !433

28:                                               ; preds = %17, %15
  %29 = phi ptr [ %27, %17 ], [ %12, %15 ], !dbg !432
  ret ptr %29, !dbg !434
}

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A2208(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !441 {
    #dbg_value(i32 %0, !445, !DIExpression(), !450)
    #dbg_value(ptr %1, !446, !DIExpression(), !450)
    #dbg_value(i32 %2, !447, !DIExpression(), !450)
  %4 = icmp ugt i32 %0, 7, !dbg !451
  br i1 %4, label %22, label %5, !dbg !451

5:                                                ; preds = %3
  %6 = zext nneg i32 %0 to i64, !dbg !453
  %7 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %6, !dbg !453
  %8 = load i32, ptr %7, align 4, !dbg !454
  %9 = icmp eq i32 %8, 0, !dbg !455
  br i1 %9, label %22, label %10, !dbg !456

10:                                               ; preds = %5
  %11 = tail call fastcc ptr @host_file(i32 noundef %0) #10, !dbg !457
    #dbg_value(ptr %11, !448, !DIExpression(), !450)
  %12 = icmp eq ptr %11, null, !dbg !458
  br i1 %12, label %22, label %13, !dbg !459

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !460
  %15 = load i32, ptr %14, align 4, !dbg !460
  %16 = tail call i32 @fseek(ptr noundef nonnull %11, i32 noundef %15, i32 noundef 0) #11, !dbg !461
  %17 = sext i32 %2 to i64, !dbg !462
  tail call void @Port_StateTouch(ptr noundef %1, i32 noundef %2) #11, !dbg !463
  %18 = tail call i64 @fread(ptr noundef %1, i64 noundef 1, i64 noundef %17, ptr noundef nonnull %11) #11, !dbg !464
  %19 = trunc i64 %18 to i32, !dbg !465
    #dbg_value(i32 %19, !449, !DIExpression(), !450)
  %20 = load i32, ptr %14, align 4, !dbg !466
  %21 = add nsw i32 %20, %19, !dbg !467
  store i32 %21, ptr %14, align 4, !dbg !468
    #dbg_value(i32 5, !156, !DIExpression(), !469)
    #dbg_value(i32 %19, !161, !DIExpression(), !469)
  br label %22, !dbg !471

22:                                               ; preds = %3, %5, %10, %13
  %23 = phi i32 [ %19, %13 ], [ -4, %10 ], [ -4, %5 ], [ -4, %3 ], !dbg !472
  store i32 5, ptr @sLastCmd, align 4, !dbg !473
  store i32 %23, ptr @sLastResult, align 4, !dbg !472
  ret i32 0, !dbg !474
}

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local void @Port_StateTouch(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !479 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A2320(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !484 {
    #dbg_value(i32 %0, !486, !DIExpression(), !491)
    #dbg_value(ptr %1, !487, !DIExpression(), !491)
    #dbg_value(i32 %2, !488, !DIExpression(), !491)
  %4 = icmp ugt i32 %0, 7, !dbg !492
  br i1 %4, label %23, label %5, !dbg !492

5:                                                ; preds = %3
  %6 = zext nneg i32 %0 to i64, !dbg !494
  %7 = getelementptr inbounds nuw %struct.anon, ptr @sMc, i64 %6, !dbg !494
  %8 = load i32, ptr %7, align 4, !dbg !495
  %9 = icmp eq i32 %8, 0, !dbg !496
  br i1 %9, label %23, label %10, !dbg !497

10:                                               ; preds = %5
  %11 = tail call fastcc ptr @host_file(i32 noundef %0) #10, !dbg !498
    #dbg_value(ptr %11, !490, !DIExpression(), !491)
  %12 = icmp eq ptr %11, null, !dbg !499
  br i1 %12, label %23, label %13, !dbg !500

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !501
  %15 = load i32, ptr %14, align 4, !dbg !501
  %16 = tail call i32 @fseek(ptr noundef nonnull %11, i32 noundef %15, i32 noundef 0) #11, !dbg !502
  %17 = sext i32 %2 to i64, !dbg !503
  %18 = tail call i64 @fwrite(ptr noundef %1, i64 noundef 1, i64 noundef %17, ptr noundef nonnull %11) #11, !dbg !504
  %19 = trunc i64 %18 to i32, !dbg !505
    #dbg_value(i32 %19, !489, !DIExpression(), !491)
  %20 = tail call i32 @fflush(ptr noundef nonnull %11) #11, !dbg !506
  %21 = load i32, ptr %14, align 4, !dbg !507
  %22 = add nsw i32 %21, %19, !dbg !508
  store i32 %22, ptr %14, align 4, !dbg !509
    #dbg_value(i32 6, !156, !DIExpression(), !510)
    #dbg_value(i32 %19, !161, !DIExpression(), !510)
  br label %23, !dbg !512

23:                                               ; preds = %3, %5, %10, %13
  %24 = phi i32 [ %19, %13 ], [ -4, %10 ], [ -4, %5 ], [ -4, %3 ], !dbg !513
  store i32 6, ptr @sLastCmd, align 4, !dbg !514
  store i32 %24, ptr @sLastResult, align 4, !dbg !513
  ret i32 0, !dbg !515
}

; Function Attrs: noimplicitfloat
declare !dbg !516 dso_local i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !522 dso_local i32 @fflush(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @func_002A27A8(i32 noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readnone captures(none) %5) local_unnamed_addr #1 !dbg !523 {
  %7 = alloca [600 x i8], align 16, !DIAssignID !597
    #dbg_assign(i1 poison, !533, !DIExpression(), !597, ptr %7, !DIExpression(), !598)
  %8 = alloca %struct.stat, align 8, !DIAssignID !599
    #dbg_assign(i1 poison, !534, !DIExpression(), !599, ptr %8, !DIExpression(), !598)
    #dbg_value(i32 %0, !527, !DIExpression(), !598)
    #dbg_value(i32 %1, !528, !DIExpression(), !598)
    #dbg_value(ptr %2, !529, !DIExpression(), !598)
    #dbg_value(i32 %3, !530, !DIExpression(), !598)
    #dbg_value(i32 %4, !531, !DIExpression(), !598)
    #dbg_value(ptr %5, !532, !DIExpression(), !598)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #9, !dbg !600
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #9, !dbg !601
    #dbg_value(i32 0, !561, !DIExpression(), !598)
  %9 = icmp eq i32 %1, 0, !dbg !602
  br i1 %9, label %10, label %42, !dbg !604

10:                                               ; preds = %6
  %11 = tail call i32 @strcmp(ptr noundef %2, ptr noundef nonnull @.str.5) #11, !dbg !605
  %12 = icmp eq i32 %11, 0, !dbg !606
  %13 = select i1 %12, ptr @.str, ptr %2, !dbg !607
  %14 = call fastcc i32 @host_path(i32 noundef %0, ptr noundef %13, ptr noundef %7) #10, !dbg !608
  %15 = icmp eq i32 %14, 0, !dbg !609
  br i1 %15, label %42, label %16, !dbg !610

16:                                               ; preds = %10
  %17 = call i32 @strcmp(ptr noundef %2, ptr noundef nonnull @.str.5) #11, !dbg !611
  %18 = icmp eq i32 %17, 0, !dbg !612
  br i1 %18, label %19, label %38, !dbg !613

19:                                               ; preds = %16
  %20 = call ptr @opendir(ptr noundef nonnull %7) #11, !dbg !614
    #dbg_value(ptr %20, !562, !DIExpression(), !615)
  %21 = icmp eq ptr %20, null
    #dbg_value(i32 0, !561, !DIExpression(), !598)
  br i1 %21, label %42, label %22, !dbg !616

22:                                               ; preds = %19
    #dbg_value(i32 0, !561, !DIExpression(), !598)
  %23 = call ptr @readdir(ptr noundef nonnull %20) #11, !dbg !617
  %24 = icmp eq ptr %23, null, !dbg !618
  br i1 %24, label %35, label %25, !dbg !619

25:                                               ; preds = %22, %25
  %26 = phi ptr [ %33, %25 ], [ %23, %22 ]
  %27 = phi i32 [ %32, %25 ], [ 0, %22 ]
    #dbg_value(i32 %27, !561, !DIExpression(), !598)
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !620
  %29 = load i8, ptr %28, align 4, !dbg !623
  %30 = icmp ne i8 %29, 46, !dbg !624
  %31 = zext i1 %30 to i32, !dbg !625
  %32 = add nuw nsw i32 %27, %31, !dbg !625
    #dbg_value(i32 %32, !561, !DIExpression(), !598)
  %33 = call ptr @readdir(ptr noundef nonnull %20) #11, !dbg !626
    #dbg_value(ptr %33, !595, !DIExpression(), !615)
  %34 = icmp eq ptr %33, null, !dbg !618
  br i1 %34, label %35, label %25, !dbg !627

35:                                               ; preds = %25, %22
  %36 = phi i32 [ 0, %22 ], [ %32, %25 ]
  %37 = call i32 @closedir(ptr noundef nonnull %20) #11, !dbg !628
  br label %42, !dbg !631

38:                                               ; preds = %16
  %39 = call i32 @stat(ptr noundef nonnull %7, ptr noundef nonnull %8) #11, !dbg !632
  %40 = icmp eq i32 %39, 0, !dbg !634
  %41 = zext i1 %40 to i32, !dbg !635
    #dbg_value(i32 %41, !561, !DIExpression(), !598)
  br label %42

42:                                               ; preds = %19, %38, %35, %6, %10
  %43 = phi i32 [ -10, %6 ], [ -10, %10 ], [ %41, %38 ], [ %36, %35 ], [ 0, %19 ], !dbg !636
  store i32 13, ptr @sLastCmd, align 4, !dbg !637
  store i32 %43, ptr @sLastResult, align 4, !dbg !636
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #9, !dbg !638
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #9, !dbg !638
  ret i32 0, !dbg !639
}

; Function Attrs: noimplicitfloat
declare !dbg !640 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind
declare !dbg !644 dso_local ptr @opendir(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind
declare !dbg !647 dso_local ptr @readdir(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind
declare !dbg !650 dso_local i32 @closedir(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local i32 @stat(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef i32 @func_002A2AC8(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !658 {
    #dbg_value(i32 %0, !660, !DIExpression(), !662)
    #dbg_value(i32 %1, !661, !DIExpression(), !662)
  %3 = icmp eq i32 %0, 0, !dbg !663
  %4 = select i1 %3, i32 0, i32 -10, !dbg !664
    #dbg_value(i32 16, !156, !DIExpression(), !665)
    #dbg_value(i32 %4, !161, !DIExpression(), !665)
  store i32 16, ptr @sLastCmd, align 4, !dbg !667
  store i32 %4, ptr @sLastResult, align 4, !dbg !668
  ret i32 0, !dbg !669
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -1, 2) i32 @func_002A2498(i32 noundef %0, ptr noundef writeonly captures(address_is_null) %1, ptr noundef writeonly captures(address_is_null) %2) local_unnamed_addr #7 !dbg !670 {
    #dbg_value(i32 %0, !674, !DIExpression(), !677)
    #dbg_value(ptr %1, !675, !DIExpression(), !677)
    #dbg_value(ptr %2, !676, !DIExpression(), !677)
  %4 = load i32, ptr @sLastCmd, align 4, !dbg !678
  %5 = icmp eq i32 %4, 0, !dbg !680
  br i1 %5, label %14, label %6, !dbg !681

6:                                                ; preds = %3
  %7 = icmp eq ptr %1, null, !dbg !682
  br i1 %7, label %9, label %8, !dbg !684

8:                                                ; preds = %6
  store i32 %4, ptr %1, align 4, !dbg !685
  br label %9, !dbg !687

9:                                                ; preds = %8, %6
  %10 = icmp eq ptr %2, null, !dbg !688
  br i1 %10, label %13, label %11, !dbg !690

11:                                               ; preds = %9
  %12 = load i32, ptr @sLastResult, align 4, !dbg !691
  store i32 %12, ptr %2, align 4, !dbg !693
  br label %13, !dbg !694

13:                                               ; preds = %11, %9
  store i32 0, ptr @sLastCmd, align 4, !dbg !695
  br label %14, !dbg !696

14:                                               ; preds = %3, %13
  %15 = phi i32 [ 1, %13 ], [ -1, %3 ], !dbg !677
  ret i32 %15, !dbg !697
}

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local ptr @strstr(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { nounwind }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!97, !98, !99, !100, !101, !102, !103}
!llvm.ident = !{!104}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_mc.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 1)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!8 = distinct !DIGlobalVariable(name: "sSeen", scope: !9, file: !2, line: 36, type: !13, isLocal: true, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C99, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !17, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/port/src/plat_mc.c", directory: "/src")
!11 = !{!12, !13, !14}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !15, line: 18, baseType: !16)
!15 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "")
!16 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!0, !18, !23, !28, !30, !32, !37, !39, !41, !42, !57, !62, !67, !72, !74, !76, !93}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 3)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !20, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !2, line: 130, type: !25, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !2, line: 210, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 2)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "sLastCmd", scope: !9, file: !2, line: 35, type: !13, isLocal: true, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "sLastResult", scope: !9, file: !2, line: 35, type: !13, isLocal: true, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "sMc", scope: !9, file: !2, line: 42, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 39168, elements: !55)
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2, line: 42, size: 4896, elements: !46)
!46 = !{!47, !48, !49, !51}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !45, file: !2, line: 42, baseType: !13, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !45, file: !2, line: 42, baseType: !13, size: 32, offset: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !45, file: !2, line: 42, baseType: !50, size: 32, offset: 64)
!50 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !45, file: !2, line: 42, baseType: !52, size: 4800, offset: 96)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4800, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 600)
!55 = !{!56}
!56 = !DISubrange(count: 8)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 10)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 6)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !2, line: 73, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 9)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 78, type: !25, isLocal: true, isDefinition: true)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !2, line: 81, type: !64, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(name: "sHost", scope: !9, file: !2, line: 43, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 512, elements: !55)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !81, line: 34, baseType: !82)
!81 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !81, line: 24, size: 384, align: 64, elements: !83)
!83 = !{!84, !86, !87, !88, !89, !90, !91, !92}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !82, file: !81, line: 25, baseType: !85, size: 64)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !82, file: !81, line: 26, baseType: !13, size: 32, offset: 64)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !82, file: !81, line: 27, baseType: !85, size: 64, offset: 128)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !82, file: !81, line: 28, baseType: !13, size: 32, offset: 192)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !82, file: !81, line: 29, baseType: !13, size: 32, offset: 224)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !82, file: !81, line: 30, baseType: !13, size: 32, offset: 256)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !82, file: !81, line: 31, baseType: !13, size: 32, offset: 288)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !82, file: !81, line: 32, baseType: !85, size: 64, offset: 320)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(name: "sHostPath", scope: !9, file: !2, line: 44, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 38400, elements: !96)
!96 = !{!56, !54}
!97 = !{i32 7, !"Dwarf Version", i32 4}
!98 = !{i32 2, !"Debug Info Version", i32 3}
!99 = !{i32 1, !"wchar_size", i32 2}
!100 = !{i32 8, !"PIC Level", i32 2}
!101 = !{i32 7, !"uwtable", i32 2}
!102 = !{i32 1, !"MaxTLSAlign", i32 65536}
!103 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!104 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!105 = distinct !DISubprogram(name: "func_002A1A48", scope: !2, file: !2, line: 85, type: !106, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!106 = !DISubroutineType(types: !107)
!107 = !{!13}
!108 = !DILocation(line: 85, column: 27, scope: !105, atomGroup: 1, atomRank: 1)
!109 = distinct !DISubprogram(name: "func_002A25B8", scope: !2, file: !2, line: 88, type: !110, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !113, keyInstructions: true)
!110 = !DISubroutineType(types: !111)
!111 = !{!13, !13, !13, !112, !112, !112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!113 = !{!114, !115, !116, !117, !118, !119, !120}
!114 = !DILocalVariable(name: "port", arg: 1, scope: !109, file: !2, line: 88, type: !13)
!115 = !DILocalVariable(name: "slot", arg: 2, scope: !109, file: !2, line: 88, type: !13)
!116 = !DILocalVariable(name: "type", arg: 3, scope: !109, file: !2, line: 88, type: !112)
!117 = !DILocalVariable(name: "freeClusters", arg: 4, scope: !109, file: !2, line: 88, type: !112)
!118 = !DILocalVariable(name: "format", arg: 5, scope: !109, file: !2, line: 88, type: !112)
!119 = !DILocalVariable(name: "path", scope: !109, file: !2, line: 89, type: !52)
!120 = !DILocalVariable(name: "card", scope: !109, file: !2, line: 90, type: !13)
!121 = distinct !DIAssignID()
!122 = !DILocation(line: 0, scope: !109)
!123 = !DILocation(line: 89, column: 5, scope: !109)
!124 = !DILocation(line: 90, column: 21, scope: !109, atomGroup: 2, atomRank: 2)
!125 = !DILocation(line: 90, column: 26, scope: !109, atomGroup: 2, atomRank: 1)
!126 = !DILocation(line: 90, column: 29, scope: !109)
!127 = !DILocation(line: 90, column: 26, scope: !109)
!128 = !DILocation(line: 92, column: 14, scope: !129, atomGroup: 3, atomRank: 2)
!129 = distinct !DILexicalBlock(scope: !109, file: !2, line: 92, column: 9)
!130 = !DILocation(line: 92, column: 14, scope: !129, atomGroup: 3, atomRank: 1)
!131 = !DILocation(line: 92, column: 39, scope: !132, atomGroup: 4, atomRank: 2)
!132 = distinct !DILexicalBlock(scope: !129, file: !2, line: 92, column: 29)
!133 = !DILocation(line: 92, column: 37, scope: !132, atomGroup: 4, atomRank: 1)
!134 = !DILocation(line: 92, column: 53, scope: !132)
!135 = !DILocation(line: 93, column: 22, scope: !136, atomGroup: 5, atomRank: 2)
!136 = distinct !DILexicalBlock(scope: !109, file: !2, line: 93, column: 9)
!137 = !DILocation(line: 93, column: 22, scope: !136, atomGroup: 5, atomRank: 1)
!138 = !DILocation(line: 93, column: 55, scope: !139, atomGroup: 6, atomRank: 2)
!139 = distinct !DILexicalBlock(scope: !136, file: !2, line: 93, column: 37)
!140 = !DILocation(line: 93, column: 53, scope: !139, atomGroup: 6, atomRank: 1)
!141 = !DILocation(line: 93, column: 72, scope: !139)
!142 = !DILocation(line: 94, column: 16, scope: !143, atomGroup: 7, atomRank: 2)
!143 = distinct !DILexicalBlock(scope: !109, file: !2, line: 94, column: 9)
!144 = !DILocation(line: 94, column: 16, scope: !143, atomGroup: 7, atomRank: 1)
!145 = !DILocation(line: 94, column: 43, scope: !146, atomGroup: 8, atomRank: 2)
!146 = distinct !DILexicalBlock(scope: !143, file: !2, line: 94, column: 31)
!147 = !DILocation(line: 94, column: 41, scope: !146, atomGroup: 8, atomRank: 1)
!148 = !DILocation(line: 94, column: 57, scope: !146)
!149 = !DILocation(line: 95, column: 9, scope: !150, atomGroup: 9, atomRank: 1)
!150 = distinct !DILexicalBlock(scope: !109, file: !2, line: 95, column: 9)
!151 = !DILocation(line: 98, column: 10, scope: !152)
!152 = distinct !DILexicalBlock(scope: !109, file: !2, line: 98, column: 9)
!153 = !DILocation(line: 98, column: 9, scope: !152, atomGroup: 11, atomRank: 1)
!154 = !DILocation(line: 99, column: 15, scope: !155, atomGroup: 12, atomRank: 1)
!155 = distinct !DILexicalBlock(scope: !152, file: !2, line: 98, column: 17)
!156 = !DILocalVariable(name: "cmd", arg: 1, scope: !157, file: !2, line: 58, type: !13)
!157 = distinct !DISubprogram(name: "request", scope: !2, file: !2, line: 58, type: !158, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !160, keyInstructions: true)
!158 = !DISubroutineType(types: !159)
!159 = !{!13, !13, !13}
!160 = !{!156, !161}
!161 = !DILocalVariable(name: "result", arg: 2, scope: !157, file: !2, line: 58, type: !13)
!162 = !DILocation(line: 0, scope: !157, inlinedAt: !163)
!163 = distinct !DILocation(line: 100, column: 16, scope: !155)
!164 = !DILocation(line: 100, column: 9, scope: !155, atomGroup: 13, atomRank: 1)
!165 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !122, atomGroup: 27, atomRank: 1)
!166 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !122, atomGroup: 25, atomRank: 1)
!167 = !DILocation(line: 103, column: 1, scope: !109)
!168 = !DILocation(line: 103, column: 1, scope: !109, atomGroup: 15, atomRank: 1)
!169 = distinct !DISubprogram(name: "host_path", scope: !2, file: !2, line: 65, type: !170, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !174, keyInstructions: true)
!170 = !DISubroutineType(cc: DW_CC_nocall, types: !171)
!171 = !{!13, !13, !172, !85, !14}
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 64)
!173 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!174 = !{!175, !176, !177, !178, !179, !180}
!175 = !DILocalVariable(name: "port", arg: 1, scope: !169, file: !2, line: 65, type: !13)
!176 = !DILocalVariable(name: "name", arg: 2, scope: !169, file: !2, line: 65, type: !172)
!177 = !DILocalVariable(name: "out", arg: 3, scope: !169, file: !2, line: 65, type: !85)
!178 = !DILocalVariable(name: "size", arg: 4, scope: !169, file: !2, line: 65, type: !14)
!179 = !DILocalVariable(name: "root", scope: !169, file: !2, line: 66, type: !172)
!180 = !DILocalVariable(name: "dir", scope: !169, file: !2, line: 67, type: !181)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4096, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 512)
!184 = distinct !DIAssignID()
!185 = !DILocation(line: 0, scope: !169)
!186 = !DILocation(line: 66, column: 24, scope: !169)
!187 = !DILocation(line: 66, column: 44, scope: !169, atomGroup: 2, atomRank: 2)
!188 = !DILocation(line: 66, column: 24, scope: !169, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 66, column: 60, scope: !169)
!190 = !DILocation(line: 66, column: 24, scope: !169, atomGroup: 1, atomRank: 2)
!191 = !DILocation(line: 67, column: 5, scope: !169)
!192 = !DILocation(line: 69, column: 14, scope: !193, atomGroup: 3, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !169, file: !2, line: 69, column: 9)
!194 = !DILocation(line: 69, column: 14, scope: !193, atomGroup: 3, atomRank: 1)
!195 = !DILocation(line: 72, column: 5, scope: !169)
!196 = !DILocation(line: 73, column: 5, scope: !169)
!197 = !DILocation(line: 74, column: 5, scope: !169)
!198 = !DILocation(line: 75, column: 5, scope: !169)
!199 = !DILocation(line: 75, column: 12, scope: !169)
!200 = !DILocation(line: 75, column: 18, scope: !169, atomGroup: 5, atomRank: 1)
!201 = !DILocation(line: 76, column: 13, scope: !202, atomGroup: 7, atomRank: 2)
!202 = distinct !DILexicalBlock(scope: !169, file: !2, line: 75, column: 26)
!203 = !DILocation(line: 75, column: 5, scope: !169, atomGroup: 6, atomRank: 1)
!204 = distinct !{!204, !198, !205}
!205 = !DILocation(line: 77, column: 5, scope: !169)
!206 = !DILocation(line: 78, column: 9, scope: !207)
!207 = distinct !DILexicalBlock(scope: !169, file: !2, line: 78, column: 9)
!208 = !DILocation(line: 78, column: 28, scope: !207, atomGroup: 8, atomRank: 2)
!209 = !DILocation(line: 78, column: 28, scope: !207, atomGroup: 8, atomRank: 1)
!210 = !DILocation(line: 81, column: 5, scope: !169)
!211 = !DILocation(line: 82, column: 5, scope: !169, atomGroup: 10, atomRank: 1)
!212 = !DILocation(line: 83, column: 1, scope: !169)
!213 = !DILocation(line: 83, column: 1, scope: !169, atomGroup: 11, atomRank: 1)
!214 = distinct !DISubprogram(name: "func_002A1E58", scope: !2, file: !2, line: 106, type: !215, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !217, keyInstructions: true)
!215 = !DISubroutineType(types: !216)
!216 = !{!13, !13, !13, !85, !13}
!217 = !{!218, !219, !220, !221, !222, !223, !224}
!218 = !DILocalVariable(name: "port", arg: 1, scope: !214, file: !2, line: 106, type: !13)
!219 = !DILocalVariable(name: "slot", arg: 2, scope: !214, file: !2, line: 106, type: !13)
!220 = !DILocalVariable(name: "name", arg: 3, scope: !214, file: !2, line: 106, type: !85)
!221 = !DILocalVariable(name: "mode", arg: 4, scope: !214, file: !2, line: 106, type: !13)
!222 = !DILocalVariable(name: "path", scope: !214, file: !2, line: 107, type: !52)
!223 = !DILocalVariable(name: "f", scope: !214, file: !2, line: 108, type: !79)
!224 = !DILocalVariable(name: "fd", scope: !214, file: !2, line: 109, type: !13)
!225 = distinct !DIAssignID()
!226 = !DILocation(line: 0, scope: !214)
!227 = !DILocation(line: 107, column: 5, scope: !214)
!228 = !DILocation(line: 111, column: 14, scope: !229, atomGroup: 1, atomRank: 2)
!229 = distinct !DILexicalBlock(scope: !214, file: !2, line: 111, column: 9)
!230 = !DILocation(line: 111, column: 19, scope: !229, atomGroup: 1, atomRank: 1)
!231 = !DILocation(line: 111, column: 23, scope: !229)
!232 = !DILocation(line: 111, column: 23, scope: !229, atomGroup: 2, atomRank: 2)
!233 = !DILocation(line: 111, column: 19, scope: !229, atomGroup: 2, atomRank: 1)
!234 = !DILocation(line: 114, column: 36, scope: !235)
!235 = distinct !DILexicalBlock(scope: !236, file: !2, line: 114, column: 5)
!236 = distinct !DILexicalBlock(scope: !214, file: !2, line: 114, column: 5)
!237 = !DILocation(line: 114, column: 25, scope: !235)
!238 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 6, atomRank: 1)
!239 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 32, atomRank: 1)
!240 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 35, atomRank: 1)
!241 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 38, atomRank: 1)
!242 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 41, atomRank: 1)
!243 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 44, atomRank: 1)
!244 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 47, atomRank: 1)
!245 = !DILocation(line: 114, column: 5, scope: !236, atomGroup: 50, atomRank: 1)
!246 = !DILocation(line: 119, column: 27, scope: !214)
!247 = !DILocation(line: 119, column: 21, scope: !214)
!248 = !DILocation(line: 119, column: 9, scope: !214, atomGroup: 11, atomRank: 2)
!249 = !DILocation(line: 120, column: 11, scope: !250, atomGroup: 12, atomRank: 2)
!250 = distinct !DILexicalBlock(scope: !214, file: !2, line: 120, column: 9)
!251 = !DILocation(line: 120, column: 25, scope: !250, atomGroup: 12, atomRank: 1)
!252 = !DILocation(line: 120, column: 34, scope: !250)
!253 = !DILocation(line: 120, column: 34, scope: !250, atomGroup: 13, atomRank: 2)
!254 = !DILocation(line: 120, column: 25, scope: !250, atomGroup: 13, atomRank: 1)
!255 = !DILocation(line: 121, column: 13, scope: !256, atomGroup: 14, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !250, file: !2, line: 120, column: 44)
!257 = !DILocation(line: 123, column: 11, scope: !258, atomGroup: 15, atomRank: 2)
!258 = distinct !DILexicalBlock(scope: !214, file: !2, line: 123, column: 9)
!259 = !DILocation(line: 123, column: 11, scope: !258, atomGroup: 15, atomRank: 1)
!260 = !DILocation(line: 126, column: 9, scope: !261)
!261 = distinct !DILexicalBlock(scope: !214, file: !2, line: 126, column: 9)
!262 = !DILocation(line: 126, column: 19, scope: !261, atomGroup: 17, atomRank: 2)
!263 = !DILocation(line: 126, column: 19, scope: !261, atomGroup: 17, atomRank: 1)
!264 = !DILocation(line: 127, column: 9, scope: !265)
!265 = distinct !DILexicalBlock(scope: !261, file: !2, line: 126, column: 34)
!266 = !DILocation(line: 128, column: 5, scope: !265)
!267 = !DILocation(line: 129, column: 15, scope: !214, atomGroup: 18, atomRank: 1)
!268 = !DILocation(line: 130, column: 14, scope: !214)
!269 = !DILocation(line: 130, column: 5, scope: !214)
!270 = !DILocation(line: 131, column: 5, scope: !214)
!271 = !DILocation(line: 131, column: 18, scope: !214, atomGroup: 19, atomRank: 1)
!272 = !DILocation(line: 132, column: 13, scope: !214)
!273 = !DILocation(line: 132, column: 18, scope: !214, atomGroup: 20, atomRank: 1)
!274 = !DILocation(line: 133, column: 13, scope: !214)
!275 = !DILocation(line: 133, column: 17, scope: !214, atomGroup: 21, atomRank: 1)
!276 = !DILocation(line: 134, column: 22, scope: !214)
!277 = !DILocation(line: 134, column: 5, scope: !214)
!278 = !DILocation(line: 0, scope: !157, inlinedAt: !279)
!279 = distinct !DILocation(line: 135, column: 12, scope: !214)
!280 = !DILocation(line: 135, column: 5, scope: !214, atomGroup: 22, atomRank: 1)
!281 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !226, atomGroup: 58, atomRank: 1)
!282 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !226, atomGroup: 55, atomRank: 1)
!283 = !DILocation(line: 136, column: 1, scope: !214)
!284 = !DILocation(line: 136, column: 1, scope: !214, atomGroup: 23, atomRank: 1)
!285 = !DISubprogram(name: "fopen", scope: !81, file: !81, line: 654, type: !286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = !DISubroutineType(types: !287)
!287 = !{!79, !288, !288}
!288 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !172)
!289 = !DISubprogram(name: "fclose", scope: !81, file: !81, line: 633, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!290 = !DISubroutineType(types: !291)
!291 = !{!13, !79}
!292 = distinct !DISubprogram(name: "snprintf", scope: !81, file: !81, line: 437, type: !293, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !295, keyInstructions: true)
!293 = !DISubroutineType(cc: DW_CC_nocall, types: !294)
!294 = !{!13, !85, !14, !172, null}
!295 = !{!296, !297, !298, !299, !300}
!296 = !DILocalVariable(name: "__stream", arg: 1, scope: !292, file: !81, line: 437, type: !85)
!297 = !DILocalVariable(name: "__n", arg: 2, scope: !292, file: !81, line: 437, type: !14)
!298 = !DILocalVariable(name: "__format", arg: 3, scope: !292, file: !81, line: 437, type: !172)
!299 = !DILocalVariable(name: "__retval", scope: !292, file: !81, line: 439, type: !13)
!300 = !DILocalVariable(name: "__local_argv", scope: !292, file: !81, line: 440, type: !301)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !85)
!302 = distinct !DIAssignID()
!303 = !DILocation(line: 0, scope: !292)
!304 = !DILocation(line: 440, column: 3, scope: !292)
!305 = !DILocation(line: 440, column: 35, scope: !292)
!306 = !DILocation(line: 441, column: 58, scope: !292)
!307 = !DILocation(line: 441, column: 14, scope: !292, atomGroup: 1, atomRank: 2)
!308 = !DILocation(line: 442, column: 3, scope: !292)
!309 = !DILocation(line: 444, column: 1, scope: !292)
!310 = !DILocation(line: 443, column: 3, scope: !292, atomGroup: 3, atomRank: 1)
!311 = distinct !DISubprogram(name: "func_002A1F80", scope: !2, file: !2, line: 139, type: !312, scopeLine: 139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !314, keyInstructions: true)
!312 = !DISubroutineType(types: !313)
!313 = !{!13, !13, !13, !85}
!314 = !{!315, !316, !317, !318}
!315 = !DILocalVariable(name: "port", arg: 1, scope: !311, file: !2, line: 139, type: !13)
!316 = !DILocalVariable(name: "slot", arg: 2, scope: !311, file: !2, line: 139, type: !13)
!317 = !DILocalVariable(name: "name", arg: 3, scope: !311, file: !2, line: 139, type: !85)
!318 = !DILocalVariable(name: "path", scope: !311, file: !2, line: 140, type: !52)
!319 = distinct !DIAssignID()
!320 = !DILocation(line: 0, scope: !311)
!321 = !DILocation(line: 140, column: 5, scope: !311)
!322 = !DILocation(line: 142, column: 14, scope: !323, atomGroup: 1, atomRank: 2)
!323 = distinct !DILexicalBlock(scope: !311, file: !2, line: 142, column: 9)
!324 = !DILocation(line: 142, column: 19, scope: !323, atomGroup: 1, atomRank: 1)
!325 = !DILocation(line: 142, column: 23, scope: !323)
!326 = !DILocation(line: 142, column: 23, scope: !323, atomGroup: 2, atomRank: 2)
!327 = !DILocation(line: 142, column: 19, scope: !323, atomGroup: 2, atomRank: 1)
!328 = !DILocation(line: 145, column: 24, scope: !311)
!329 = !DILocation(line: 145, column: 37, scope: !311)
!330 = !DILocation(line: 0, scope: !157, inlinedAt: !331)
!331 = distinct !DILocation(line: 145, column: 12, scope: !311)
!332 = !DILocation(line: 145, column: 5, scope: !311, atomGroup: 4, atomRank: 1)
!333 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !320, atomGroup: 59, atomRank: 1)
!334 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !320, atomGroup: 60, atomRank: 1)
!335 = !DILocation(line: 146, column: 1, scope: !311)
!336 = !DILocation(line: 146, column: 1, scope: !311, atomGroup: 5, atomRank: 1)
!337 = !DISubprogram(name: "_mkdir", scope: !338, file: !338, line: 32, type: !339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/direct.h", directory: "")
!339 = !DISubroutineType(types: !340)
!340 = !{!13, !172}
!341 = distinct !DISubprogram(name: "func_002A1FB8", scope: !2, file: !2, line: 149, type: !342, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !344, keyInstructions: true)
!342 = !DISubroutineType(types: !343)
!343 = !{!13, !13}
!344 = !{!345}
!345 = !DILocalVariable(name: "fd", arg: 1, scope: !341, file: !2, line: 149, type: !13)
!346 = !DILocation(line: 0, scope: !341)
!347 = !DILocation(line: 150, column: 16, scope: !348, atomGroup: 1, atomRank: 1)
!348 = distinct !DILexicalBlock(scope: !341, file: !2, line: 150, column: 9)
!349 = !DILocation(line: 150, column: 31, scope: !348)
!350 = !DILocation(line: 150, column: 39, scope: !348)
!351 = !DILocation(line: 150, column: 31, scope: !348, atomGroup: 3, atomRank: 2)
!352 = !DILocation(line: 150, column: 27, scope: !348, atomGroup: 3, atomRank: 1)
!353 = !DILocation(line: 153, column: 9, scope: !354)
!354 = distinct !DILexicalBlock(scope: !341, file: !2, line: 153, column: 9)
!355 = !DILocation(line: 153, column: 19, scope: !354, atomGroup: 5, atomRank: 2)
!356 = !DILocation(line: 153, column: 19, scope: !354, atomGroup: 5, atomRank: 1)
!357 = !DILocation(line: 154, column: 9, scope: !358)
!358 = distinct !DILexicalBlock(scope: !354, file: !2, line: 153, column: 34)
!359 = !DILocation(line: 155, column: 19, scope: !358, atomGroup: 6, atomRank: 1)
!360 = !DILocation(line: 156, column: 5, scope: !358)
!361 = !DILocation(line: 157, column: 18, scope: !341, atomGroup: 7, atomRank: 1)
!362 = !DILocation(line: 0, scope: !157, inlinedAt: !363)
!363 = distinct !DILocation(line: 158, column: 12, scope: !341)
!364 = !DILocation(line: 158, column: 5, scope: !341, atomGroup: 8, atomRank: 1)
!365 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !346, atomGroup: 61, atomRank: 1)
!366 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !346, atomGroup: 62, atomRank: 1)
!367 = !DILocation(line: 159, column: 1, scope: !341, atomGroup: 9, atomRank: 1)
!368 = distinct !DISubprogram(name: "func_002A2078", scope: !2, file: !2, line: 162, type: !369, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !371, keyInstructions: true)
!369 = !DISubroutineType(types: !370)
!370 = !{!13, !13, !13, !13}
!371 = !{!372, !373, !374, !375}
!372 = !DILocalVariable(name: "fd", arg: 1, scope: !368, file: !2, line: 162, type: !13)
!373 = !DILocalVariable(name: "offset", arg: 2, scope: !368, file: !2, line: 162, type: !13)
!374 = !DILocalVariable(name: "origin", arg: 3, scope: !368, file: !2, line: 162, type: !13)
!375 = !DILocalVariable(name: "f", scope: !368, file: !2, line: 163, type: !79)
!376 = !DILocation(line: 0, scope: !368)
!377 = !DILocation(line: 164, column: 16, scope: !378, atomGroup: 1, atomRank: 1)
!378 = distinct !DILexicalBlock(scope: !368, file: !2, line: 164, column: 9)
!379 = !DILocation(line: 164, column: 31, scope: !378)
!380 = !DILocation(line: 164, column: 39, scope: !378)
!381 = !DILocation(line: 164, column: 31, scope: !378, atomGroup: 3, atomRank: 2)
!382 = !DILocation(line: 164, column: 44, scope: !378, atomGroup: 3, atomRank: 1)
!383 = !DILocation(line: 164, column: 52, scope: !378, atomGroup: 4, atomRank: 2)
!384 = !DILocation(line: 164, column: 67, scope: !378, atomGroup: 5, atomRank: 2)
!385 = !DILocation(line: 164, column: 44, scope: !378, atomGroup: 5, atomRank: 1)
!386 = !DILocation(line: 167, column: 22, scope: !368)
!387 = !DILocation(line: 167, column: 5, scope: !368)
!388 = !DILocation(line: 168, column: 29, scope: !368, atomGroup: 7, atomRank: 2)
!389 = !DILocation(line: 168, column: 22, scope: !368, atomGroup: 7, atomRank: 1)
!390 = !DILocation(line: 168, column: 5, scope: !368)
!391 = !DILocation(line: 169, column: 19, scope: !368, atomGroup: 8, atomRank: 2)
!392 = !DILocation(line: 169, column: 17, scope: !368, atomGroup: 8, atomRank: 1)
!393 = !DILocation(line: 0, scope: !157, inlinedAt: !394)
!394 = distinct !DILocation(line: 170, column: 12, scope: !368)
!395 = !DILocation(line: 170, column: 5, scope: !368, atomGroup: 9, atomRank: 1)
!396 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !376, atomGroup: 64, atomRank: 1)
!397 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !376, atomGroup: 65, atomRank: 1)
!398 = !DILocation(line: 171, column: 1, scope: !368, atomGroup: 10, atomRank: 1)
!399 = distinct !DISubprogram(name: "host_file", scope: !2, file: !2, line: 46, type: !400, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !402, keyInstructions: true)
!400 = !DISubroutineType(types: !401)
!401 = !{!79, !13}
!402 = !{!403}
!403 = !DILocalVariable(name: "fd", arg: 1, scope: !399, file: !2, line: 46, type: !13)
!404 = !DILocation(line: 0, scope: !399)
!405 = !DILocation(line: 47, column: 9, scope: !406)
!406 = distinct !DILexicalBlock(scope: !399, file: !2, line: 47, column: 9)
!407 = !DILocation(line: 47, column: 19, scope: !406, atomGroup: 1, atomRank: 2)
!408 = !DILocation(line: 47, column: 33, scope: !406, atomGroup: 1, atomRank: 1)
!409 = !DILocation(line: 47, column: 43, scope: !406)
!410 = !DILocation(line: 47, column: 58, scope: !406)
!411 = !DILocation(line: 47, column: 66, scope: !406)
!412 = !DILocation(line: 47, column: 36, scope: !406)
!413 = !DILocation(line: 47, column: 72, scope: !406, atomGroup: 2, atomRank: 2)
!414 = !DILocation(line: 47, column: 33, scope: !406, atomGroup: 2, atomRank: 1)
!415 = !DILocation(line: 48, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !406, file: !2, line: 47, column: 78)
!417 = !DILocation(line: 49, column: 19, scope: !416, atomGroup: 3, atomRank: 1)
!418 = !DILocation(line: 50, column: 5, scope: !416)
!419 = !DILocation(line: 51, column: 19, scope: !420, atomGroup: 4, atomRank: 2)
!420 = distinct !DILexicalBlock(scope: !399, file: !2, line: 51, column: 9)
!421 = !DILocation(line: 51, column: 19, scope: !420, atomGroup: 4, atomRank: 1)
!422 = !DILocation(line: 52, column: 27, scope: !423)
!423 = distinct !DILexicalBlock(scope: !420, file: !2, line: 51, column: 34)
!424 = !DILocation(line: 52, column: 35, scope: !423)
!425 = !DILocation(line: 52, column: 50, scope: !423)
!426 = !DILocation(line: 52, column: 55, scope: !423)
!427 = !DILocation(line: 52, column: 41, scope: !423)
!428 = !DILocation(line: 52, column: 21, scope: !423, atomGroup: 5, atomRank: 2)
!429 = !DILocation(line: 52, column: 19, scope: !423, atomGroup: 5, atomRank: 1)
!430 = !DILocation(line: 53, column: 18, scope: !423)
!431 = !DILocation(line: 53, column: 9, scope: !423)
!432 = !DILocation(line: 55, column: 12, scope: !399, atomGroup: 6, atomRank: 2)
!433 = !DILocation(line: 54, column: 5, scope: !423)
!434 = !DILocation(line: 55, column: 5, scope: !399, atomGroup: 6, atomRank: 1)
!435 = !DISubprogram(name: "fseek", scope: !81, file: !81, line: 663, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{!13, !79, !50, !13}
!438 = !DISubprogram(name: "ftell", scope: !81, file: !81, line: 664, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubroutineType(types: !440)
!440 = !{!50, !79}
!441 = distinct !DISubprogram(name: "func_002A2208", scope: !2, file: !2, line: 174, type: !442, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !444, keyInstructions: true)
!442 = !DISubroutineType(types: !443)
!443 = !{!13, !13, !12, !13}
!444 = !{!445, !446, !447, !448, !449}
!445 = !DILocalVariable(name: "fd", arg: 1, scope: !441, file: !2, line: 174, type: !13)
!446 = !DILocalVariable(name: "buf", arg: 2, scope: !441, file: !2, line: 174, type: !12)
!447 = !DILocalVariable(name: "size", arg: 3, scope: !441, file: !2, line: 174, type: !13)
!448 = !DILocalVariable(name: "f", scope: !441, file: !2, line: 175, type: !79)
!449 = !DILocalVariable(name: "n", scope: !441, file: !2, line: 176, type: !13)
!450 = !DILocation(line: 0, scope: !441)
!451 = !DILocation(line: 177, column: 16, scope: !452, atomGroup: 1, atomRank: 1)
!452 = distinct !DILexicalBlock(scope: !441, file: !2, line: 177, column: 9)
!453 = !DILocation(line: 177, column: 31, scope: !452)
!454 = !DILocation(line: 177, column: 39, scope: !452)
!455 = !DILocation(line: 177, column: 31, scope: !452, atomGroup: 3, atomRank: 2)
!456 = !DILocation(line: 177, column: 44, scope: !452, atomGroup: 3, atomRank: 1)
!457 = !DILocation(line: 177, column: 52, scope: !452, atomGroup: 4, atomRank: 2)
!458 = !DILocation(line: 177, column: 67, scope: !452, atomGroup: 5, atomRank: 2)
!459 = !DILocation(line: 177, column: 44, scope: !452, atomGroup: 5, atomRank: 1)
!460 = !DILocation(line: 180, column: 22, scope: !441)
!461 = !DILocation(line: 180, column: 5, scope: !441)
!462 = !DILocation(line: 181, column: 26, scope: !441)
!463 = !DILocation(line: 181, column: 5, scope: !441)
!464 = !DILocation(line: 182, column: 14, scope: !441, atomGroup: 7, atomRank: 3)
!465 = !DILocation(line: 182, column: 9, scope: !441, atomGroup: 7, atomRank: 2)
!466 = !DILocation(line: 183, column: 17, scope: !441)
!467 = !DILocation(line: 183, column: 17, scope: !441, atomGroup: 8, atomRank: 2)
!468 = !DILocation(line: 183, column: 17, scope: !441, atomGroup: 8, atomRank: 1)
!469 = !DILocation(line: 0, scope: !157, inlinedAt: !470)
!470 = distinct !DILocation(line: 184, column: 12, scope: !441)
!471 = !DILocation(line: 184, column: 5, scope: !441, atomGroup: 9, atomRank: 1)
!472 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !450, atomGroup: 66, atomRank: 1)
!473 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !450, atomGroup: 67, atomRank: 1)
!474 = !DILocation(line: 185, column: 1, scope: !441, atomGroup: 10, atomRank: 1)
!475 = !DISubprogram(name: "Port_StateTouch", scope: !2, file: !2, line: 41, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{null, !12, !478}
!478 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!479 = !DISubprogram(name: "fread", scope: !81, file: !81, line: 659, type: !480, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = !DISubroutineType(types: !481)
!481 = !{!14, !482, !14, !14, !483}
!482 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !12)
!483 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !79)
!484 = distinct !DISubprogram(name: "func_002A2320", scope: !2, file: !2, line: 188, type: !442, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !485, keyInstructions: true)
!485 = !{!486, !487, !488, !489, !490}
!486 = !DILocalVariable(name: "fd", arg: 1, scope: !484, file: !2, line: 188, type: !13)
!487 = !DILocalVariable(name: "buf", arg: 2, scope: !484, file: !2, line: 188, type: !12)
!488 = !DILocalVariable(name: "size", arg: 3, scope: !484, file: !2, line: 188, type: !13)
!489 = !DILocalVariable(name: "n", scope: !484, file: !2, line: 189, type: !13)
!490 = !DILocalVariable(name: "f", scope: !484, file: !2, line: 191, type: !79)
!491 = !DILocation(line: 0, scope: !484)
!492 = !DILocation(line: 192, column: 16, scope: !493, atomGroup: 1, atomRank: 1)
!493 = distinct !DILexicalBlock(scope: !484, file: !2, line: 192, column: 9)
!494 = !DILocation(line: 192, column: 31, scope: !493)
!495 = !DILocation(line: 192, column: 39, scope: !493)
!496 = !DILocation(line: 192, column: 31, scope: !493, atomGroup: 3, atomRank: 2)
!497 = !DILocation(line: 192, column: 44, scope: !493, atomGroup: 3, atomRank: 1)
!498 = !DILocation(line: 192, column: 52, scope: !493, atomGroup: 4, atomRank: 2)
!499 = !DILocation(line: 192, column: 67, scope: !493, atomGroup: 5, atomRank: 2)
!500 = !DILocation(line: 192, column: 44, scope: !493, atomGroup: 5, atomRank: 1)
!501 = !DILocation(line: 195, column: 22, scope: !484)
!502 = !DILocation(line: 195, column: 5, scope: !484)
!503 = !DILocation(line: 196, column: 29, scope: !484)
!504 = !DILocation(line: 196, column: 14, scope: !484, atomGroup: 7, atomRank: 3)
!505 = !DILocation(line: 196, column: 9, scope: !484, atomGroup: 7, atomRank: 2)
!506 = !DILocation(line: 197, column: 5, scope: !484)
!507 = !DILocation(line: 198, column: 17, scope: !484)
!508 = !DILocation(line: 198, column: 17, scope: !484, atomGroup: 8, atomRank: 2)
!509 = !DILocation(line: 198, column: 17, scope: !484, atomGroup: 8, atomRank: 1)
!510 = !DILocation(line: 0, scope: !157, inlinedAt: !511)
!511 = distinct !DILocation(line: 199, column: 12, scope: !484)
!512 = !DILocation(line: 199, column: 5, scope: !484, atomGroup: 9, atomRank: 1)
!513 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !491, atomGroup: 68, atomRank: 1)
!514 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !491, atomGroup: 69, atomRank: 1)
!515 = !DILocation(line: 200, column: 1, scope: !484, atomGroup: 10, atomRank: 1)
!516 = !DISubprogram(name: "fwrite", scope: !81, file: !81, line: 705, type: !517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!517 = !DISubroutineType(types: !518)
!518 = !{!14, !519, !14, !14, !483}
!519 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !520)
!520 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !521, size: 64)
!521 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!522 = !DISubprogram(name: "fflush", scope: !81, file: !81, line: 642, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!523 = distinct !DISubprogram(name: "func_002A27A8", scope: !2, file: !2, line: 204, type: !524, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !526, keyInstructions: true)
!524 = !DISubroutineType(types: !525)
!525 = !{!13, !13, !13, !85, !13, !13, !12}
!526 = !{!527, !528, !529, !530, !531, !532, !533, !534, !561, !562, !595}
!527 = !DILocalVariable(name: "port", arg: 1, scope: !523, file: !2, line: 204, type: !13)
!528 = !DILocalVariable(name: "slot", arg: 2, scope: !523, file: !2, line: 204, type: !13)
!529 = !DILocalVariable(name: "name", arg: 3, scope: !523, file: !2, line: 204, type: !85)
!530 = !DILocalVariable(name: "mode", arg: 4, scope: !523, file: !2, line: 204, type: !13)
!531 = !DILocalVariable(name: "maxent", arg: 5, scope: !523, file: !2, line: 204, type: !13)
!532 = !DILocalVariable(name: "table", arg: 6, scope: !523, file: !2, line: 204, type: !12)
!533 = !DILocalVariable(name: "path", scope: !523, file: !2, line: 205, type: !52)
!534 = !DILocalVariable(name: "st", scope: !523, file: !2, line: 206, type: !535)
!535 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "stat", file: !536, line: 40, size: 384, align: 64, elements: !537)
!536 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/_mingw_stat64.h", directory: "")
!537 = !{!538, !542, !545, !546, !548, !549, !550, !551, !554, !559, !560}
!538 = !DIDerivedType(tag: DW_TAG_member, name: "st_dev", scope: !535, file: !536, line: 41, baseType: !539, size: 32)
!539 = !DIDerivedType(tag: DW_TAG_typedef, name: "_dev_t", file: !540, line: 51, baseType: !541)
!540 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/sys/types.h", directory: "")
!541 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "st_ino", scope: !535, file: !536, line: 42, baseType: !543, size: 16, offset: 32)
!543 = !DIDerivedType(tag: DW_TAG_typedef, name: "_ino_t", file: !540, line: 43, baseType: !544)
!544 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "st_mode", scope: !535, file: !536, line: 43, baseType: !544, size: 16, offset: 48)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "st_nlink", scope: !535, file: !536, line: 44, baseType: !547, size: 16, offset: 64)
!547 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "st_uid", scope: !535, file: !536, line: 45, baseType: !547, size: 16, offset: 80)
!549 = !DIDerivedType(tag: DW_TAG_member, name: "st_gid", scope: !535, file: !536, line: 46, baseType: !547, size: 16, offset: 96)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "st_rdev", scope: !535, file: !536, line: 47, baseType: !539, size: 32, offset: 128)
!551 = !DIDerivedType(tag: DW_TAG_member, name: "st_size", scope: !535, file: !536, line: 48, baseType: !552, size: 32, offset: 160)
!552 = !DIDerivedType(tag: DW_TAG_typedef, name: "_off_t", file: !553, line: 5, baseType: !50)
!553 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h", directory: "")
!554 = !DIDerivedType(tag: DW_TAG_member, name: "st_atime", scope: !535, file: !536, line: 49, baseType: !555, size: 64, offset: 192)
!555 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !556, line: 143, baseType: !557)
!556 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!557 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time64_t", file: !556, line: 128, baseType: !558)
!558 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!559 = !DIDerivedType(tag: DW_TAG_member, name: "st_mtime", scope: !535, file: !536, line: 50, baseType: !555, size: 64, offset: 256)
!560 = !DIDerivedType(tag: DW_TAG_member, name: "st_ctime", scope: !535, file: !536, line: 51, baseType: !555, size: 64, offset: 320)
!561 = !DILocalVariable(name: "n", scope: !523, file: !2, line: 207, type: !13)
!562 = !DILocalVariable(name: "d", scope: !563, file: !2, line: 214, type: !565)
!563 = distinct !DILexicalBlock(scope: !564, file: !2, line: 213, column: 33)
!564 = distinct !DILexicalBlock(scope: !523, file: !2, line: 213, column: 9)
!565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !566, size: 64)
!566 = !DIDerivedType(tag: DW_TAG_typedef, name: "DIR", file: !567, line: 61, baseType: !568)
!567 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/dirent.h", directory: "")
!568 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !567, line: 38, size: 4672, align: 64, elements: !569)
!569 = !{!570, !584, !591, !593, !594}
!570 = !DIDerivedType(tag: DW_TAG_member, name: "dd_dta", scope: !568, file: !567, line: 41, baseType: !571, size: 2368, align: 64)
!571 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_finddata64i32_t", file: !572, line: 53, size: 2368, align: 64, elements: !573)
!572 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/io.h", directory: "")
!573 = !{!574, !575, !576, !577, !578, !580}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "attrib", scope: !571, file: !572, line: 54, baseType: !541, size: 32)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "time_create", scope: !571, file: !572, line: 55, baseType: !557, size: 64, offset: 64)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "time_access", scope: !571, file: !572, line: 56, baseType: !557, size: 64, offset: 128)
!577 = !DIDerivedType(tag: DW_TAG_member, name: "time_write", scope: !571, file: !572, line: 57, baseType: !557, size: 64, offset: 192)
!578 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !571, file: !572, line: 58, baseType: !579, size: 32, offset: 256)
!579 = !DIDerivedType(tag: DW_TAG_typedef, name: "_fsize_t", file: !572, line: 29, baseType: !478)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !571, file: !572, line: 59, baseType: !581, size: 2080, offset: 288)
!581 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2080, elements: !582)
!582 = !{!583}
!583 = !DISubrange(count: 260)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "dd_dir", scope: !568, file: !567, line: 46, baseType: !585, size: 2144, align: 32, offset: 2368)
!585 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dirent", file: !567, line: 25, size: 2144, align: 32, elements: !586)
!586 = !{!587, !588, !589, !590}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "d_ino", scope: !585, file: !567, line: 27, baseType: !50, size: 32)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "d_reclen", scope: !585, file: !567, line: 28, baseType: !544, size: 16, offset: 32)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "d_namlen", scope: !585, file: !567, line: 29, baseType: !544, size: 16, offset: 48)
!590 = !DIDerivedType(tag: DW_TAG_member, name: "d_name", scope: !585, file: !567, line: 30, baseType: !581, size: 2080, offset: 64)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "dd_handle", scope: !568, file: !567, line: 49, baseType: !592, size: 64, offset: 4544)
!592 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !556, line: 67, baseType: !558)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "dd_stat", scope: !568, file: !567, line: 57, baseType: !13, size: 32, offset: 4608)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "dd_name", scope: !568, file: !567, line: 60, baseType: !3, size: 8, offset: 4640)
!595 = !DILocalVariable(name: "e", scope: !563, file: !2, line: 215, type: !596)
!596 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !585, size: 64)
!597 = distinct !DIAssignID()
!598 = !DILocation(line: 0, scope: !523)
!599 = distinct !DIAssignID()
!600 = !DILocation(line: 205, column: 5, scope: !523)
!601 = !DILocation(line: 206, column: 5, scope: !523)
!602 = !DILocation(line: 210, column: 14, scope: !603, atomGroup: 2, atomRank: 2)
!603 = distinct !DILexicalBlock(scope: !523, file: !2, line: 210, column: 9)
!604 = !DILocation(line: 210, column: 19, scope: !603, atomGroup: 2, atomRank: 1)
!605 = !DILocation(line: 210, column: 39, scope: !603)
!606 = !DILocation(line: 210, column: 57, scope: !603, atomGroup: 3, atomRank: 2)
!607 = !DILocation(line: 210, column: 39, scope: !603, atomGroup: 3, atomRank: 1)
!608 = !DILocation(line: 210, column: 23, scope: !603)
!609 = !DILocation(line: 210, column: 23, scope: !603, atomGroup: 4, atomRank: 2)
!610 = !DILocation(line: 210, column: 19, scope: !603, atomGroup: 4, atomRank: 1)
!611 = !DILocation(line: 213, column: 9, scope: !564)
!612 = !DILocation(line: 213, column: 27, scope: !564, atomGroup: 6, atomRank: 2)
!613 = !DILocation(line: 213, column: 27, scope: !564, atomGroup: 6, atomRank: 1)
!614 = !DILocation(line: 214, column: 18, scope: !563, atomGroup: 7, atomRank: 2)
!615 = !DILocation(line: 0, scope: !563)
!616 = !DILocation(line: 216, column: 32, scope: !563, atomGroup: 72, atomRank: 1)
!617 = !DILocation(line: 216, column: 40, scope: !563, atomGroup: 73, atomRank: 2)
!618 = !DILocation(line: 216, column: 52, scope: !563)
!619 = !DILocation(line: 216, column: 9, scope: !563, atomGroup: 74, atomRank: 1)
!620 = !DILocation(line: 217, column: 20, scope: !621)
!621 = distinct !DILexicalBlock(scope: !622, file: !2, line: 217, column: 17)
!622 = distinct !DILexicalBlock(scope: !563, file: !2, line: 216, column: 67)
!623 = !DILocation(line: 217, column: 17, scope: !621)
!624 = !DILocation(line: 217, column: 30, scope: !621, atomGroup: 11, atomRank: 2)
!625 = !DILocation(line: 217, column: 30, scope: !621, atomGroup: 11, atomRank: 1)
!626 = !DILocation(line: 216, column: 40, scope: !563, atomGroup: 9, atomRank: 2)
!627 = !DILocation(line: 216, column: 9, scope: !563, atomGroup: 10, atomRank: 1)
!628 = !DILocation(line: 222, column: 13, scope: !629)
!629 = distinct !DILexicalBlock(scope: !630, file: !2, line: 221, column: 30)
!630 = distinct !DILexicalBlock(scope: !563, file: !2, line: 221, column: 13)
!631 = !DILocation(line: 223, column: 9, scope: !629)
!632 = !DILocation(line: 225, column: 13, scope: !633)
!633 = distinct !DILexicalBlock(scope: !564, file: !2, line: 224, column: 12)
!634 = !DILocation(line: 225, column: 29, scope: !633)
!635 = !DILocation(line: 225, column: 13, scope: !633, atomGroup: 14, atomRank: 2)
!636 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !598, atomGroup: 70, atomRank: 1)
!637 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !598, atomGroup: 71, atomRank: 1)
!638 = !DILocation(line: 228, column: 1, scope: !523)
!639 = !DILocation(line: 228, column: 1, scope: !523, atomGroup: 16, atomRank: 1)
!640 = !DISubprogram(name: "strcmp", scope: !641, file: !641, line: 63, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!641 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!642 = !DISubroutineType(types: !643)
!643 = !{!13, !172, !172}
!644 = !DISubprogram(name: "opendir", scope: !567, file: !567, line: 63, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubroutineType(types: !646)
!646 = !{!565, !172}
!647 = !DISubprogram(name: "readdir", scope: !567, file: !567, line: 64, type: !648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = !DISubroutineType(types: !649)
!649 = !{!596, !565}
!650 = !DISubprogram(name: "closedir", scope: !567, file: !567, line: 65, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubroutineType(types: !652)
!652 = !{!13, !565}
!653 = !DISubprogram(name: "stat", scope: !654, file: !654, line: 185, type: !655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/sys/stat.h", directory: "")
!655 = !DISubroutineType(types: !656)
!656 = !{!13, !172, !657}
!657 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !535, size: 64)
!658 = distinct !DISubprogram(name: "func_002A2AC8", scope: !2, file: !2, line: 231, type: !158, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !659, keyInstructions: true)
!659 = !{!660, !661}
!660 = !DILocalVariable(name: "port", arg: 1, scope: !658, file: !2, line: 231, type: !13)
!661 = !DILocalVariable(name: "slot", arg: 2, scope: !658, file: !2, line: 231, type: !13)
!662 = !DILocation(line: 0, scope: !658)
!663 = !DILocation(line: 233, column: 29, scope: !658)
!664 = !DILocation(line: 233, column: 24, scope: !658)
!665 = !DILocation(line: 0, scope: !157, inlinedAt: !666)
!666 = distinct !DILocation(line: 233, column: 12, scope: !658)
!667 = !DILocation(line: 59, column: 14, scope: !157, inlinedAt: !666, atomGroup: 1, atomRank: 1)
!668 = !DILocation(line: 60, column: 17, scope: !157, inlinedAt: !666, atomGroup: 2, atomRank: 1)
!669 = !DILocation(line: 233, column: 5, scope: !658, atomGroup: 1, atomRank: 1)
!670 = distinct !DISubprogram(name: "func_002A2498", scope: !2, file: !2, line: 237, type: !671, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !673, keyInstructions: true)
!671 = !DISubroutineType(types: !672)
!672 = !{!13, !13, !112, !112}
!673 = !{!674, !675, !676}
!674 = !DILocalVariable(name: "mode", arg: 1, scope: !670, file: !2, line: 237, type: !13)
!675 = !DILocalVariable(name: "cmd", arg: 2, scope: !670, file: !2, line: 237, type: !112)
!676 = !DILocalVariable(name: "result", arg: 3, scope: !670, file: !2, line: 237, type: !112)
!677 = !DILocation(line: 0, scope: !670)
!678 = !DILocation(line: 239, column: 9, scope: !679)
!679 = distinct !DILexicalBlock(scope: !670, file: !2, line: 239, column: 9)
!680 = !DILocation(line: 239, column: 18, scope: !679, atomGroup: 1, atomRank: 2)
!681 = !DILocation(line: 239, column: 18, scope: !679, atomGroup: 1, atomRank: 1)
!682 = !DILocation(line: 242, column: 13, scope: !683, atomGroup: 3, atomRank: 2)
!683 = distinct !DILexicalBlock(scope: !670, file: !2, line: 242, column: 9)
!684 = !DILocation(line: 242, column: 13, scope: !683, atomGroup: 3, atomRank: 1)
!685 = !DILocation(line: 242, column: 35, scope: !686, atomGroup: 4, atomRank: 1)
!686 = distinct !DILexicalBlock(scope: !683, file: !2, line: 242, column: 28)
!687 = !DILocation(line: 242, column: 47, scope: !686)
!688 = !DILocation(line: 243, column: 16, scope: !689, atomGroup: 5, atomRank: 2)
!689 = distinct !DILexicalBlock(scope: !670, file: !2, line: 243, column: 9)
!690 = !DILocation(line: 243, column: 16, scope: !689, atomGroup: 5, atomRank: 1)
!691 = !DILocation(line: 243, column: 43, scope: !692, atomGroup: 6, atomRank: 2)
!692 = distinct !DILexicalBlock(scope: !689, file: !2, line: 243, column: 31)
!693 = !DILocation(line: 243, column: 41, scope: !692, atomGroup: 6, atomRank: 1)
!694 = !DILocation(line: 243, column: 56, scope: !692)
!695 = !DILocation(line: 244, column: 14, scope: !670, atomGroup: 7, atomRank: 1)
!696 = !DILocation(line: 245, column: 5, scope: !670, atomGroup: 8, atomRank: 1)
!697 = !DILocation(line: 246, column: 1, scope: !670, atomGroup: 9, atomRank: 1)
!698 = !DISubprogram(name: "getenv", scope: !699, file: !699, line: 441, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!700 = !DISubroutineType(types: !701)
!701 = !{!85, !172}
!702 = !DISubprogram(name: "strstr", scope: !641, file: !641, line: 96, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{!85, !172, !172}
!705 = !DISubprogram(name: "__mingw_vsnprintf", scope: !81, file: !81, line: 163, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!13, !708, !14, !288, !709}
!708 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !85)
!709 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !710, line: 31, baseType: !711)
!710 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!711 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !710, line: 24, baseType: !301)
