; ModuleID = '/src/port/src/plat_fcache.c'
source_filename = "/src/port/src/plat_fcache.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { [128 x i8], ptr, i32, i32 }

@.str = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !9
@.str.3 = private unnamed_addr constant [11 x i8] c"%s/mods/%s\00", align 1, !dbg !14
@sLock = internal global i32 0, align 4, !dbg !19
@sSlot = internal global [32 x %struct.anon] zeroinitializer, align 16, !dbg !31
@sClock = internal unnamed_addr global i32 0, align 4, !dbg !72
@.str.4 = private unnamed_addr constant [25 x i8] c"bt3: file not found: %s\0A\00", align 1, !dbg !62
@.str.5 = private unnamed_addr constant [85 x i8] c"bt3: the stage file %s is %ld bytes; the game has room for %d. It cannot be loaded.\0A\00", align 1, !dbg !67

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_FileOpenHost(ptr noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr #0 !dbg !83 {
  %4 = alloca [256 x i8], align 16, !DIAssignID !100
    #dbg_assign(i1 poison, !95, !DIExpression(), !100, ptr %4, !DIExpression(), !101)
    #dbg_value(ptr %0, !92, !DIExpression(), !101)
    #dbg_value(ptr %1, !93, !DIExpression(), !101)
    #dbg_value(i64 %2, !94, !DIExpression(), !101)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !102
    #dbg_value(ptr null, !99, !DIExpression(), !101)
  %5 = call i32 @PortStages_Alias(ptr noundef %0, ptr noundef nonnull %4, i32 noundef 256) #8, !dbg !103
  %6 = icmp eq i32 %5, 0, !dbg !105
  br i1 %6, label %7, label %10, !dbg !106

7:                                                ; preds = %3
  %8 = call i32 @PortSongs_Alias(ptr noundef %0, ptr noundef nonnull %4, i32 noundef 256) #8, !dbg !107
  %9 = icmp eq i32 %8, 0, !dbg !108
  br i1 %9, label %17, label %10, !dbg !109

10:                                               ; preds = %7, %3
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %2, ptr noundef @.str, ptr noundef nonnull %4) #9, !dbg !110
  %11 = call ptr @fopen(ptr noundef %1, ptr noundef nonnull @.str.1) #8, !dbg !112
    #dbg_value(ptr %11, !99, !DIExpression(), !101)
  %12 = icmp eq ptr %11, null, !dbg !113
  br i1 %12, label %13, label %24, !dbg !115

13:                                               ; preds = %10
  %14 = call ptr @Port_FileRoot() #8, !dbg !116
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %2, ptr noundef @.str.2, ptr noundef %14, ptr noundef nonnull %4) #9, !dbg !118
  %15 = call ptr @fopen(ptr noundef %1, ptr noundef nonnull @.str.1) #8, !dbg !119
    #dbg_value(ptr %15, !99, !DIExpression(), !101)
  %16 = icmp eq ptr %15, null, !dbg !120
  br i1 %16, label %17, label %24, !dbg !122

17:                                               ; preds = %7, %13
  %18 = call ptr @Port_FileRoot() #8, !dbg !123
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %2, ptr noundef @.str.3, ptr noundef %18, ptr noundef %0) #9, !dbg !125
  %19 = call ptr @fopen(ptr noundef %1, ptr noundef nonnull @.str.1) #8, !dbg !126
    #dbg_value(ptr %19, !99, !DIExpression(), !101)
  %20 = icmp eq ptr %19, null, !dbg !127
  br i1 %20, label %21, label %24, !dbg !129

21:                                               ; preds = %17
  %22 = call ptr @Port_FileRoot() #8, !dbg !130
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %2, ptr noundef @.str.2, ptr noundef %22, ptr noundef %0) #9, !dbg !132
  %23 = call ptr @fopen(ptr noundef %1, ptr noundef nonnull @.str.1) #8, !dbg !133
    #dbg_value(ptr %23, !99, !DIExpression(), !101)
  br label %24, !dbg !134

24:                                               ; preds = %10, %13, %21, %17
  %25 = phi ptr [ %23, %21 ], [ %19, %17 ], [ %15, %13 ], [ %11, %10 ], !dbg !101
    #dbg_value(ptr %25, !99, !DIExpression(), !101)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !135
  ret ptr %25, !dbg !136
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !137 dso_local i32 @PortStages_Alias(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !140 dso_local i32 @PortSongs_Alias(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ...) unnamed_addr #3 !dbg !141 {
  %4 = alloca ptr, align 8, !DIAssignID !151
    #dbg_assign(i1 poison, !149, !DIExpression(), !151, ptr %4, !DIExpression(), !152)
    #dbg_value(ptr %0, !145, !DIExpression(), !152)
    #dbg_value(i64 %1, !146, !DIExpression(), !152)
    #dbg_value(ptr %2, !147, !DIExpression(), !152)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !153
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !154
  %5 = load ptr, ptr %4, align 8, !dbg !155
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #8, !dbg !156
    #dbg_value(i32 %6, !148, !DIExpression(), !152)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !157
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !158
  ret void, !dbg !159
}

; Function Attrs: noimplicitfloat
declare !dbg !160 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !164 dso_local ptr @Port_FileRoot() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_FileSize(ptr noundef %0) local_unnamed_addr #0 !dbg !167 {
    #dbg_value(ptr %0, !171, !DIExpression(), !174)
  br label %2, !dbg !175

2:                                                ; preds = %2, %1
  %3 = atomicrmw xchg ptr @sLock, i32 1 seq_cst, align 4, !dbg !176
  %4 = icmp eq i32 %3, 0, !dbg !177
  br i1 %4, label %5, label %2, !dbg !178

5:                                                ; preds = %2
  %6 = tail call fastcc i32 @slot_of(ptr noundef %0) #9, !dbg !179
    #dbg_value(i32 %6, !173, !DIExpression(), !174)
  %7 = icmp slt i32 %6, 0, !dbg !180
  br i1 %7, label %13, label %8, !dbg !181

8:                                                ; preds = %5
  %9 = zext nneg i32 %6 to i64, !dbg !182
  %10 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %9, !dbg !182
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 136, !dbg !183
  %12 = load i32, ptr %11, align 8, !dbg !183
  br label %13, !dbg !184

13:                                               ; preds = %5, %8
  %14 = phi i32 [ %12, %8 ], [ -1, %5 ], !dbg !185
    #dbg_value(i32 %14, !172, !DIExpression(), !174)
  store atomic i32 0, ptr @sLock release, align 4, !dbg !186
  ret i32 %14, !dbg !187
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @slot_of(ptr noundef %0) unnamed_addr #0 !dbg !188 {
  %2 = alloca [512 x i8], align 16, !DIAssignID !200
    #dbg_assign(i1 poison, !193, !DIExpression(), !200, ptr %2, !DIExpression(), !201)
    #dbg_value(ptr %0, !192, !DIExpression(), !201)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !202
    #dbg_value(i32 0, !198, !DIExpression(), !201)
    #dbg_value(i32 0, !197, !DIExpression(), !201)
  br label %3, !dbg !203

3:                                                ; preds = %1, %17
  %4 = phi i64 [ 0, %1 ], [ %18, %17 ]
    #dbg_value(i64 %4, !197, !DIExpression(), !201)
  %5 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %4, !dbg !205
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 128, !dbg !209
  %7 = load ptr, ptr %6, align 16, !dbg !209
  %8 = icmp eq ptr %7, null, !dbg !210
  br i1 %8, label %17, label %9, !dbg !211

9:                                                ; preds = %3
  %10 = tail call i32 @strcmp(ptr noundef nonnull %5, ptr noundef %0) #8, !dbg !212
  %11 = icmp eq i32 %10, 0, !dbg !213
  br i1 %11, label %12, label %17, !dbg !214

12:                                               ; preds = %9
  %13 = trunc nuw nsw i64 %4 to i32, !dbg !215
  %14 = load i32, ptr @sClock, align 4, !dbg !215
  %15 = add i32 %14, 1, !dbg !217
  store i32 %15, ptr @sClock, align 4, !dbg !218
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 140, !dbg !219
  store i32 %15, ptr %16, align 4, !dbg !220
  br label %82, !dbg !221

17:                                               ; preds = %3, %9
  %18 = add nuw nsw i64 %4, 1, !dbg !222
    #dbg_value(i64 %18, !197, !DIExpression(), !201)
  %19 = icmp eq i64 %18, 32, !dbg !223
  br i1 %19, label %20, label %3, !dbg !224, !llvm.loop !225

20:                                               ; preds = %17
  %21 = call ptr @Port_FileOpenHost(ptr noundef %0, ptr noundef nonnull %2, i64 noundef 512) #9, !dbg !228
    #dbg_value(ptr %21, !199, !DIExpression(), !201)
  %22 = icmp eq ptr %21, null, !dbg !229
  br i1 %22, label %23, label %25, !dbg !231

23:                                               ; preds = %20
  %24 = call ptr @__acrt_iob_func(i32 noundef 2) #8, !dbg !232
  call void (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef @.str.4, ptr noundef nonnull %2) #9, !dbg !234
  br label %82, !dbg !235

25:                                               ; preds = %20, %40
  %26 = phi i64 [ %57, %40 ], [ 0, %20 ]
  %27 = phi i32 [ %56, %40 ], [ 0, %20 ]
    #dbg_value(i32 %27, !198, !DIExpression(), !201)
    #dbg_value(i64 %26, !197, !DIExpression(), !201)
  %28 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %26, !dbg !236
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 128, !dbg !241
  %30 = load ptr, ptr %29, align 16, !dbg !241
  %31 = icmp eq ptr %30, null, !dbg !242
  %32 = trunc nuw nsw i64 %26 to i32, !dbg !243
  br i1 %31, label %59, label %33, !dbg !243

33:                                               ; preds = %25
    #dbg_value(i32 poison, !198, !DIExpression(), !201)
  %34 = or disjoint i64 %26, 1, !dbg !244
    #dbg_value(i64 %34, !197, !DIExpression(), !201)
  %35 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %34, !dbg !236
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 128, !dbg !241
  %37 = load ptr, ptr %36, align 16, !dbg !241
  %38 = icmp eq ptr %37, null, !dbg !245
  %39 = trunc nuw nsw i64 %34 to i32, !dbg !246
  br i1 %38, label %59, label %40, !dbg !246

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr %28, i64 140, !dbg !247
  %42 = load i32, ptr %41, align 4, !dbg !247
  %43 = zext nneg i32 %27 to i64, !dbg !249
  %44 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %43, !dbg !249
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 140, !dbg !250
  %46 = load i32, ptr %45, align 4, !dbg !250
  %47 = icmp ult i32 %42, %46, !dbg !251
  %48 = select i1 %47, i32 %32, i32 %27, !dbg !252
    #dbg_value(i32 %48, !198, !DIExpression(), !201)
  %49 = getelementptr inbounds nuw i8, ptr %35, i64 140, !dbg !247
  %50 = load i32, ptr %49, align 4, !dbg !247
  %51 = zext nneg i32 %48 to i64, !dbg !249
  %52 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %51, !dbg !249
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 140, !dbg !250
  %54 = load i32, ptr %53, align 4, !dbg !250
  %55 = icmp ult i32 %50, %54, !dbg !253
  %56 = select i1 %55, i32 %39, i32 %48, !dbg !254
    #dbg_value(i32 %56, !198, !DIExpression(), !201)
  %57 = add nuw nsw i64 %26, 2, !dbg !255
    #dbg_value(i64 %57, !197, !DIExpression(), !201)
  %58 = icmp eq i64 %57, 32, !dbg !256
  br i1 %58, label %59, label %25, !dbg !257, !llvm.loop !258

59:                                               ; preds = %40, %33, %25
  %60 = phi i32 [ %56, %40 ], [ %32, %25 ], [ %39, %33 ], !dbg !201
    #dbg_value(i32 %60, !198, !DIExpression(), !201)
  %61 = sext i32 %60 to i64, !dbg !261
  %62 = getelementptr inbounds %struct.anon, ptr @sSlot, i64 %61, !dbg !261
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 128, !dbg !263
  %64 = load ptr, ptr %63, align 16, !dbg !263
  %65 = icmp eq ptr %64, null, !dbg !264
  br i1 %65, label %68, label %66, !dbg !265

66:                                               ; preds = %59
  %67 = call i32 @fclose(ptr noundef nonnull %64) #8, !dbg !266
  br label %68, !dbg !268

68:                                               ; preds = %66, %59
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %62, i64 noundef 128, ptr noundef @.str, ptr noundef %0) #9, !dbg !269
  store ptr %21, ptr %63, align 16, !dbg !270
  %69 = call i32 @fseek(ptr noundef nonnull %21, i32 noundef 0, i32 noundef 2) #8, !dbg !271
  %70 = call i32 @ftell(ptr noundef nonnull %21) #8, !dbg !272
  %71 = getelementptr inbounds nuw i8, ptr %62, i64 136, !dbg !273
  store i32 %70, ptr %71, align 8, !dbg !274
  %72 = call i32 @Port_StageFits(ptr noundef %0, i32 noundef %70) #8, !dbg !275
  %73 = icmp eq i32 %72, 0, !dbg !278
  br i1 %73, label %74, label %78, !dbg !279

74:                                               ; preds = %68
  %75 = call ptr @__acrt_iob_func(i32 noundef 2) #8, !dbg !280
  %76 = load i32, ptr %71, align 8, !dbg !282
  %77 = call i32 @Port_StageBufSize() #8, !dbg !283
  call void (ptr, ptr, ...) @fprintf(ptr noundef %75, ptr noundef @.str.5, ptr noundef nonnull %2, i32 noundef %76, i32 noundef %77) #9, !dbg !284
  call void @exit(i32 noundef 2) #10, !dbg !285
  unreachable, !dbg !285

78:                                               ; preds = %68
  %79 = load i32, ptr @sClock, align 4, !dbg !286
  %80 = add i32 %79, 1, !dbg !287
  store i32 %80, ptr @sClock, align 4, !dbg !288
  %81 = getelementptr inbounds nuw i8, ptr %62, i64 140, !dbg !289
  store i32 %80, ptr %81, align 4, !dbg !290
  br label %82, !dbg !291

82:                                               ; preds = %78, %23, %12
  %83 = phi i32 [ %13, %12 ], [ -1, %23 ], [ %60, %78 ], !dbg !201
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !292
  ret i32 %83, !dbg !293
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @Port_FileReadAt(ptr noundef %0, i32 noundef %1, ptr noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !294 {
    #dbg_value(ptr %0, !298, !DIExpression(), !304)
    #dbg_value(i32 %1, !299, !DIExpression(), !304)
    #dbg_value(ptr %2, !300, !DIExpression(), !304)
    #dbg_value(i64 %3, !301, !DIExpression(), !304)
    #dbg_value(i64 0, !302, !DIExpression(), !304)
  br label %5, !dbg !305

5:                                                ; preds = %5, %4
  %6 = atomicrmw xchg ptr @sLock, i32 1 seq_cst, align 4, !dbg !306
  %7 = icmp eq i32 %6, 0, !dbg !307
  br i1 %7, label %8, label %5, !dbg !308

8:                                                ; preds = %5
  %9 = tail call fastcc i32 @slot_of(ptr noundef %0) #9, !dbg !309
    #dbg_value(i32 %9, !303, !DIExpression(), !304)
  %10 = icmp sgt i32 %9, -1, !dbg !310
  br i1 %10, label %11, label %22, !dbg !312

11:                                               ; preds = %8
  %12 = zext nneg i32 %9 to i64, !dbg !313
  %13 = getelementptr inbounds nuw %struct.anon, ptr @sSlot, i64 %12, !dbg !313
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 128, !dbg !314
  %15 = load ptr, ptr %14, align 16, !dbg !314
  %16 = tail call i32 @fseek(ptr noundef %15, i32 noundef %1, i32 noundef 0) #8, !dbg !315
  %17 = icmp eq i32 %16, 0, !dbg !316
  br i1 %17, label %18, label %22, !dbg !317

18:                                               ; preds = %11
  %19 = trunc i64 %3 to i32, !dbg !318
  tail call void @Port_StateTouch(ptr noundef %2, i32 noundef %19) #8, !dbg !320
  %20 = load ptr, ptr %14, align 16, !dbg !321
  %21 = tail call i64 @fread(ptr noundef %2, i64 noundef 1, i64 noundef %3, ptr noundef %20) #8, !dbg !322
    #dbg_value(i64 %21, !302, !DIExpression(), !304)
  br label %22, !dbg !323

22:                                               ; preds = %18, %11, %8
  %23 = phi i64 [ %21, %18 ], [ 0, %11 ], [ 0, %8 ], !dbg !304
    #dbg_value(i64 %23, !302, !DIExpression(), !304)
  store atomic i32 0, ptr @sLock release, align 4, !dbg !324
  ret i64 %23, !dbg !325
}

; Function Attrs: noimplicitfloat
declare !dbg !326 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !329 dso_local void @Port_StateTouch(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !332 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noimplicitfloat
declare !dbg !344 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #3 !dbg !348 {
  %3 = alloca ptr, align 8, !DIAssignID !356
    #dbg_assign(i1 poison, !355, !DIExpression(), !356, ptr %3, !DIExpression(), !357)
    #dbg_value(ptr %0, !352, !DIExpression(), !357)
    #dbg_value(ptr %1, !353, !DIExpression(), !357)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !358
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !359
  %4 = load ptr, ptr %3, align 8, !dbg !360
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #8, !dbg !361
    #dbg_value(i32 %5, !354, !DIExpression(), !357)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !362
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !363
  ret void, !dbg !364
}

; Function Attrs: noimplicitfloat
declare !dbg !365 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !371 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !374 dso_local i32 @Port_StageFits(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !377 dso_local i32 @Port_StageBufSize() local_unnamed_addr #2

; Function Attrs: noimplicitfloat noreturn nounwind
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind
declare !dbg !380 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noimplicitfloat noreturn nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat noreturn nounwind "no-builtins" }

!llvm.dbg.cu = !{!21}
!llvm.module.flags = !{!75, !76, !77, !78, !79, !80, !81}
!llvm.ident = !{!82}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 37, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_fcache.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 3)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 38, type: !3, isLocal: true, isDefinition: true)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(scope: null, file: !2, line: 40, type: !11, isLocal: true, isDefinition: true)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !12)
!12 = !{!13}
!13 = !DISubrange(count: 6)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 45, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 11)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "sLock", scope: !21, file: !2, line: 22, type: !74, isLocal: true, isDefinition: true)
!21 = distinct !DICompileUnit(language: DW_LANG_C99, file: !22, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !23, retainedTypes: !28, globals: !30, splitDebugInlining: false, nameTableKind: None)
!22 = !DIFile(filename: "/src/port/src/plat_fcache.c", directory: "/src")
!23 = !{!24}
!24 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !2, line: 19, baseType: !25, size: 32, elements: !26)
!25 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!26 = !{!27}
!27 = !DIEnumerator(name: "SLOTS", value: 32)
!28 = !{!25, !29}
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!30 = !{!0, !7, !9, !14, !31, !19, !62, !67, !72}
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "sSlot", scope: !21, file: !2, line: 20, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 36864, elements: !60)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2, line: 20, size: 1152, elements: !35)
!35 = !{!36, !40, !56, !58}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "rel", scope: !34, file: !2, line: 20, baseType: !37, size: 1024)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1024, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 128)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "fp", scope: !34, file: !2, line: 20, baseType: !41, size: 64, offset: 1024)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !43, line: 34, baseType: !44)
!43 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !43, line: 24, size: 384, align: 64, elements: !45)
!45 = !{!46, !48, !50, !51, !52, !53, !54, !55}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !44, file: !43, line: 25, baseType: !47, size: 64)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !44, file: !43, line: 26, baseType: !49, size: 32, offset: 64)
!49 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !44, file: !43, line: 27, baseType: !47, size: 64, offset: 128)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !44, file: !43, line: 28, baseType: !49, size: 32, offset: 192)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !44, file: !43, line: 29, baseType: !49, size: 32, offset: 224)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !44, file: !43, line: 30, baseType: !49, size: 32, offset: 256)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !44, file: !43, line: 31, baseType: !49, size: 32, offset: 288)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !44, file: !43, line: 32, baseType: !47, size: 64, offset: 320)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !34, file: !2, line: 20, baseType: !57, size: 32, offset: 1088)
!57 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !34, file: !2, line: 20, baseType: !59, size: 32, offset: 1120)
!59 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!60 = !{!61}
!61 = !DISubrange(count: 32)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !2, line: 68, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 25)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !2, line: 91, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 680, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 85)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "sClock", scope: !21, file: !2, line: 21, type: !59, isLocal: true, isDefinition: true)
!74 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !49)
!75 = !{i32 7, !"Dwarf Version", i32 4}
!76 = !{i32 2, !"Debug Info Version", i32 3}
!77 = !{i32 1, !"wchar_size", i32 2}
!78 = !{i32 8, !"PIC Level", i32 2}
!79 = !{i32 7, !"uwtable", i32 2}
!80 = !{i32 1, !"MaxTLSAlign", i32 65536}
!81 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!82 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!83 = distinct !DISubprogram(name: "Port_FileOpenHost", scope: !2, file: !2, line: 28, type: !84, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !91, keyInstructions: true)
!84 = !DISubroutineType(types: !85)
!85 = !{!41, !86, !47, !88}
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 64)
!87 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !89, line: 40, baseType: !90)
!89 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!90 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!91 = !{!92, !93, !94, !95, !99}
!92 = !DILocalVariable(name: "rel", arg: 1, scope: !83, file: !2, line: 28, type: !86)
!93 = !DILocalVariable(name: "path", arg: 2, scope: !83, file: !2, line: 28, type: !47)
!94 = !DILocalVariable(name: "n", arg: 3, scope: !83, file: !2, line: 28, type: !88)
!95 = !DILocalVariable(name: "target", scope: !83, file: !2, line: 31, type: !96)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 256)
!99 = !DILocalVariable(name: "fp", scope: !83, file: !2, line: 32, type: !41)
!100 = distinct !DIAssignID()
!101 = !DILocation(line: 0, scope: !83)
!102 = !DILocation(line: 31, column: 5, scope: !83)
!103 = !DILocation(line: 36, column: 9, scope: !104)
!104 = distinct !DILexicalBlock(scope: !83, file: !2, line: 36, column: 9)
!105 = !DILocation(line: 36, column: 9, scope: !104, atomGroup: 2, atomRank: 2)
!106 = !DILocation(line: 36, column: 65, scope: !104, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 36, column: 68, scope: !104)
!108 = !DILocation(line: 36, column: 68, scope: !104, atomGroup: 3, atomRank: 2)
!109 = !DILocation(line: 36, column: 65, scope: !104, atomGroup: 3, atomRank: 1)
!110 = !DILocation(line: 37, column: 9, scope: !111)
!111 = distinct !DILexicalBlock(scope: !104, file: !2, line: 36, column: 124)
!112 = !DILocation(line: 38, column: 14, scope: !111, atomGroup: 4, atomRank: 2)
!113 = !DILocation(line: 39, column: 16, scope: !114, atomGroup: 5, atomRank: 2)
!114 = distinct !DILexicalBlock(scope: !111, file: !2, line: 39, column: 13)
!115 = !DILocation(line: 39, column: 16, scope: !114, atomGroup: 5, atomRank: 1)
!116 = !DILocation(line: 40, column: 40, scope: !117)
!117 = distinct !DILexicalBlock(scope: !114, file: !2, line: 39, column: 32)
!118 = !DILocation(line: 40, column: 13, scope: !117)
!119 = !DILocation(line: 41, column: 18, scope: !117, atomGroup: 6, atomRank: 2)
!120 = !DILocation(line: 44, column: 12, scope: !121, atomGroup: 7, atomRank: 2)
!121 = distinct !DILexicalBlock(scope: !83, file: !2, line: 44, column: 9)
!122 = !DILocation(line: 44, column: 12, scope: !121, atomGroup: 7, atomRank: 1)
!123 = !DILocation(line: 45, column: 41, scope: !124)
!124 = distinct !DILexicalBlock(scope: !121, file: !2, line: 44, column: 28)
!125 = !DILocation(line: 45, column: 9, scope: !124)
!126 = !DILocation(line: 46, column: 14, scope: !124, atomGroup: 8, atomRank: 2)
!127 = !DILocation(line: 48, column: 12, scope: !128, atomGroup: 9, atomRank: 2)
!128 = distinct !DILexicalBlock(scope: !83, file: !2, line: 48, column: 9)
!129 = !DILocation(line: 48, column: 12, scope: !128, atomGroup: 9, atomRank: 1)
!130 = !DILocation(line: 49, column: 36, scope: !131)
!131 = distinct !DILexicalBlock(scope: !128, file: !2, line: 48, column: 28)
!132 = !DILocation(line: 49, column: 9, scope: !131)
!133 = !DILocation(line: 50, column: 14, scope: !131, atomGroup: 10, atomRank: 2)
!134 = !DILocation(line: 51, column: 5, scope: !131)
!135 = !DILocation(line: 53, column: 1, scope: !83)
!136 = !DILocation(line: 52, column: 5, scope: !83, atomGroup: 12, atomRank: 1)
!137 = !DISubprogram(name: "PortStages_Alias", scope: !2, file: !2, line: 29, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!138 = !DISubroutineType(types: !139)
!139 = !{!49, !86, !47, !25}
!140 = !DISubprogram(name: "PortSongs_Alias", scope: !2, file: !2, line: 30, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!141 = distinct !DISubprogram(name: "snprintf", scope: !43, file: !43, line: 437, type: !142, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !144, keyInstructions: true)
!142 = !DISubroutineType(cc: DW_CC_nocall, types: !143)
!143 = !{!49, !47, !88, !86, null}
!144 = !{!145, !146, !147, !148, !149}
!145 = !DILocalVariable(name: "__stream", arg: 1, scope: !141, file: !43, line: 437, type: !47)
!146 = !DILocalVariable(name: "__n", arg: 2, scope: !141, file: !43, line: 437, type: !88)
!147 = !DILocalVariable(name: "__format", arg: 3, scope: !141, file: !43, line: 437, type: !86)
!148 = !DILocalVariable(name: "__retval", scope: !141, file: !43, line: 439, type: !49)
!149 = !DILocalVariable(name: "__local_argv", scope: !141, file: !43, line: 440, type: !150)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !47)
!151 = distinct !DIAssignID()
!152 = !DILocation(line: 0, scope: !141)
!153 = !DILocation(line: 440, column: 3, scope: !141)
!154 = !DILocation(line: 440, column: 35, scope: !141)
!155 = !DILocation(line: 441, column: 58, scope: !141)
!156 = !DILocation(line: 441, column: 14, scope: !141, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 442, column: 3, scope: !141)
!158 = !DILocation(line: 444, column: 1, scope: !141)
!159 = !DILocation(line: 443, column: 3, scope: !141, atomGroup: 3, atomRank: 1)
!160 = !DISubprogram(name: "fopen", scope: !43, file: !43, line: 654, type: !161, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!161 = !DISubroutineType(types: !162)
!162 = !{!41, !163, !163}
!163 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !86)
!164 = !DISubprogram(name: "Port_FileRoot", scope: !2, file: !2, line: 17, type: !165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!165 = !DISubroutineType(types: !166)
!166 = !{!86}
!167 = distinct !DISubprogram(name: "Port_FileSize", scope: !2, file: !2, line: 101, type: !168, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !170, keyInstructions: true)
!168 = !DISubroutineType(types: !169)
!169 = !{!57, !86}
!170 = !{!171, !172, !173}
!171 = !DILocalVariable(name: "rel", arg: 1, scope: !167, file: !2, line: 101, type: !86)
!172 = !DILocalVariable(name: "size", scope: !167, file: !2, line: 102, type: !57)
!173 = !DILocalVariable(name: "i", scope: !167, file: !2, line: 103, type: !49)
!174 = !DILocation(line: 0, scope: !167)
!175 = !DILocation(line: 104, column: 5, scope: !167)
!176 = !DILocation(line: 104, column: 12, scope: !167)
!177 = !DILocation(line: 104, column: 5, scope: !167, atomGroup: 1, atomRank: 1)
!178 = !DILocation(line: 104, column: 5, scope: !167, atomGroup: 2, atomRank: 1)
!179 = !DILocation(line: 106, column: 9, scope: !167, atomGroup: 3, atomRank: 2)
!180 = !DILocation(line: 107, column: 14, scope: !167, atomGroup: 5, atomRank: 2)
!181 = !DILocation(line: 107, column: 12, scope: !167, atomGroup: 5, atomRank: 1)
!182 = !DILocation(line: 107, column: 25, scope: !167)
!183 = !DILocation(line: 107, column: 34, scope: !167)
!184 = !DILocation(line: 107, column: 12, scope: !167)
!185 = !DILocation(line: 107, column: 12, scope: !167, atomGroup: 4, atomRank: 2)
!186 = !DILocation(line: 108, column: 5, scope: !167)
!187 = !DILocation(line: 109, column: 5, scope: !167, atomGroup: 7, atomRank: 1)
!188 = distinct !DISubprogram(name: "slot_of", scope: !2, file: !2, line: 55, type: !189, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !191, keyInstructions: true)
!189 = !DISubroutineType(types: !190)
!190 = !{!49, !86}
!191 = !{!192, !193, !197, !198, !199}
!192 = !DILocalVariable(name: "rel", arg: 1, scope: !188, file: !2, line: 55, type: !86)
!193 = !DILocalVariable(name: "path", scope: !188, file: !2, line: 56, type: !194)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4096, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 512)
!197 = !DILocalVariable(name: "i", scope: !188, file: !2, line: 57, type: !49)
!198 = !DILocalVariable(name: "old", scope: !188, file: !2, line: 57, type: !49)
!199 = !DILocalVariable(name: "fp", scope: !188, file: !2, line: 58, type: !41)
!200 = distinct !DIAssignID()
!201 = !DILocation(line: 0, scope: !188)
!202 = !DILocation(line: 56, column: 5, scope: !188)
!203 = !DILocation(line: 60, column: 5, scope: !204, atomGroup: 37, atomRank: 1)
!204 = distinct !DILexicalBlock(scope: !188, file: !2, line: 60, column: 5)
!205 = !DILocation(line: 61, column: 13, scope: !206)
!206 = distinct !DILexicalBlock(scope: !207, file: !2, line: 61, column: 13)
!207 = distinct !DILexicalBlock(scope: !208, file: !2, line: 60, column: 33)
!208 = distinct !DILexicalBlock(scope: !204, file: !2, line: 60, column: 5)
!209 = !DILocation(line: 61, column: 22, scope: !206)
!210 = !DILocation(line: 61, column: 25, scope: !206, atomGroup: 5, atomRank: 2)
!211 = !DILocation(line: 61, column: 40, scope: !206, atomGroup: 5, atomRank: 1)
!212 = !DILocation(line: 61, column: 43, scope: !206)
!213 = !DILocation(line: 61, column: 69, scope: !206, atomGroup: 6, atomRank: 2)
!214 = !DILocation(line: 61, column: 40, scope: !206, atomGroup: 6, atomRank: 1)
!215 = !DILocation(line: 62, column: 29, scope: !216)
!216 = distinct !DILexicalBlock(scope: !206, file: !2, line: 61, column: 75)
!217 = !DILocation(line: 62, column: 29, scope: !216, atomGroup: 7, atomRank: 2)
!218 = !DILocation(line: 62, column: 29, scope: !216, atomGroup: 8, atomRank: 1)
!219 = !DILocation(line: 62, column: 22, scope: !216)
!220 = !DILocation(line: 62, column: 27, scope: !216, atomGroup: 7, atomRank: 1)
!221 = !DILocation(line: 63, column: 13, scope: !216, atomGroup: 9, atomRank: 1)
!222 = !DILocation(line: 60, column: 29, scope: !208, atomGroup: 10, atomRank: 2)
!223 = !DILocation(line: 60, column: 19, scope: !208, atomGroup: 3, atomRank: 1)
!224 = !DILocation(line: 60, column: 5, scope: !204, atomGroup: 4, atomRank: 1)
!225 = distinct !{!225, !226, !227}
!226 = !DILocation(line: 60, column: 5, scope: !204)
!227 = !DILocation(line: 65, column: 5, scope: !204)
!228 = !DILocation(line: 66, column: 10, scope: !188, atomGroup: 12, atomRank: 2)
!229 = !DILocation(line: 67, column: 12, scope: !230, atomGroup: 13, atomRank: 2)
!230 = distinct !DILexicalBlock(scope: !188, file: !2, line: 67, column: 9)
!231 = !DILocation(line: 67, column: 12, scope: !230, atomGroup: 13, atomRank: 1)
!232 = !DILocation(line: 68, column: 18, scope: !233)
!233 = distinct !DILexicalBlock(scope: !230, file: !2, line: 67, column: 28)
!234 = !DILocation(line: 68, column: 9, scope: !233)
!235 = !DILocation(line: 69, column: 9, scope: !233, atomGroup: 14, atomRank: 1)
!236 = !DILocation(line: 72, column: 13, scope: !237)
!237 = distinct !DILexicalBlock(scope: !238, file: !2, line: 72, column: 13)
!238 = distinct !DILexicalBlock(scope: !239, file: !2, line: 71, column: 33)
!239 = distinct !DILexicalBlock(scope: !240, file: !2, line: 71, column: 5)
!240 = distinct !DILexicalBlock(scope: !188, file: !2, line: 71, column: 5)
!241 = !DILocation(line: 72, column: 22, scope: !237)
!242 = !DILocation(line: 72, column: 25, scope: !237, atomGroup: 18, atomRank: 2)
!243 = !DILocation(line: 72, column: 25, scope: !237, atomGroup: 18, atomRank: 1)
!244 = !DILocation(line: 71, column: 29, scope: !239, atomGroup: 23, atomRank: 2)
!245 = !DILocation(line: 72, column: 25, scope: !237, atomGroup: 40, atomRank: 2)
!246 = !DILocation(line: 72, column: 25, scope: !237, atomGroup: 40, atomRank: 1)
!247 = !DILocation(line: 76, column: 22, scope: !248)
!248 = distinct !DILexicalBlock(scope: !238, file: !2, line: 76, column: 13)
!249 = !DILocation(line: 76, column: 29, scope: !248)
!250 = !DILocation(line: 76, column: 40, scope: !248)
!251 = !DILocation(line: 76, column: 27, scope: !248, atomGroup: 21, atomRank: 2)
!252 = !DILocation(line: 76, column: 27, scope: !248, atomGroup: 21, atomRank: 1)
!253 = !DILocation(line: 76, column: 27, scope: !248, atomGroup: 41, atomRank: 2)
!254 = !DILocation(line: 76, column: 27, scope: !248, atomGroup: 41, atomRank: 1)
!255 = !DILocation(line: 71, column: 29, scope: !239, atomGroup: 42, atomRank: 2)
!256 = !DILocation(line: 71, column: 19, scope: !239, atomGroup: 43, atomRank: 1)
!257 = !DILocation(line: 71, column: 5, scope: !240, atomGroup: 44, atomRank: 1)
!258 = distinct !{!258, !259, !260}
!259 = !DILocation(line: 71, column: 5, scope: !240)
!260 = !DILocation(line: 79, column: 5, scope: !240)
!261 = !DILocation(line: 80, column: 9, scope: !262)
!262 = distinct !DILexicalBlock(scope: !188, file: !2, line: 80, column: 9)
!263 = !DILocation(line: 80, column: 20, scope: !262)
!264 = !DILocation(line: 80, column: 23, scope: !262, atomGroup: 25, atomRank: 2)
!265 = !DILocation(line: 80, column: 23, scope: !262, atomGroup: 25, atomRank: 1)
!266 = !DILocation(line: 81, column: 9, scope: !267)
!267 = distinct !DILexicalBlock(scope: !262, file: !2, line: 80, column: 39)
!268 = !DILocation(line: 82, column: 5, scope: !267)
!269 = !DILocation(line: 83, column: 5, scope: !188)
!270 = !DILocation(line: 84, column: 19, scope: !188, atomGroup: 26, atomRank: 1)
!271 = !DILocation(line: 85, column: 5, scope: !188)
!272 = !DILocation(line: 86, column: 23, scope: !188, atomGroup: 27, atomRank: 2)
!273 = !DILocation(line: 86, column: 16, scope: !188)
!274 = !DILocation(line: 86, column: 21, scope: !188, atomGroup: 27, atomRank: 1)
!275 = !DILocation(line: 90, column: 14, scope: !276)
!276 = distinct !DILexicalBlock(scope: !277, file: !2, line: 90, column: 13)
!277 = distinct !DILexicalBlock(scope: !188, file: !2, line: 87, column: 5)
!278 = !DILocation(line: 90, column: 14, scope: !276, atomGroup: 28, atomRank: 2)
!279 = !DILocation(line: 90, column: 13, scope: !276, atomGroup: 28, atomRank: 1)
!280 = !DILocation(line: 91, column: 22, scope: !281)
!281 = distinct !DILexicalBlock(scope: !276, file: !2, line: 90, column: 52)
!282 = !DILocation(line: 91, column: 149, scope: !281)
!283 = !DILocation(line: 92, column: 21, scope: !281)
!284 = !DILocation(line: 91, column: 13, scope: !281)
!285 = !DILocation(line: 93, column: 13, scope: !281)
!286 = !DILocation(line: 96, column: 23, scope: !188)
!287 = !DILocation(line: 96, column: 23, scope: !188, atomGroup: 29, atomRank: 2)
!288 = !DILocation(line: 96, column: 23, scope: !188, atomGroup: 30, atomRank: 1)
!289 = !DILocation(line: 96, column: 16, scope: !188)
!290 = !DILocation(line: 96, column: 21, scope: !188, atomGroup: 29, atomRank: 1)
!291 = !DILocation(line: 97, column: 5, scope: !188, atomGroup: 31, atomRank: 1)
!292 = !DILocation(line: 98, column: 1, scope: !188)
!293 = !DILocation(line: 98, column: 1, scope: !188, atomGroup: 32, atomRank: 1)
!294 = distinct !DISubprogram(name: "Port_FileReadAt", scope: !2, file: !2, line: 113, type: !295, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !297, keyInstructions: true)
!295 = !DISubroutineType(types: !296)
!296 = !{!88, !86, !57, !29, !88}
!297 = !{!298, !299, !300, !301, !302, !303}
!298 = !DILocalVariable(name: "rel", arg: 1, scope: !294, file: !2, line: 113, type: !86)
!299 = !DILocalVariable(name: "offset", arg: 2, scope: !294, file: !2, line: 113, type: !57)
!300 = !DILocalVariable(name: "buf", arg: 3, scope: !294, file: !2, line: 113, type: !29)
!301 = !DILocalVariable(name: "bytes", arg: 4, scope: !294, file: !2, line: 113, type: !88)
!302 = !DILocalVariable(name: "got", scope: !294, file: !2, line: 114, type: !88)
!303 = !DILocalVariable(name: "i", scope: !294, file: !2, line: 115, type: !49)
!304 = !DILocation(line: 0, scope: !294)
!305 = !DILocation(line: 116, column: 5, scope: !294)
!306 = !DILocation(line: 116, column: 12, scope: !294)
!307 = !DILocation(line: 116, column: 5, scope: !294, atomGroup: 2, atomRank: 1)
!308 = !DILocation(line: 116, column: 5, scope: !294, atomGroup: 3, atomRank: 1)
!309 = !DILocation(line: 118, column: 9, scope: !294, atomGroup: 4, atomRank: 2)
!310 = !DILocation(line: 119, column: 11, scope: !311, atomGroup: 5, atomRank: 2)
!311 = distinct !DILexicalBlock(scope: !294, file: !2, line: 119, column: 9)
!312 = !DILocation(line: 119, column: 16, scope: !311, atomGroup: 5, atomRank: 1)
!313 = !DILocation(line: 119, column: 25, scope: !311)
!314 = !DILocation(line: 119, column: 34, scope: !311)
!315 = !DILocation(line: 119, column: 19, scope: !311)
!316 = !DILocation(line: 119, column: 49, scope: !311, atomGroup: 6, atomRank: 2)
!317 = !DILocation(line: 119, column: 16, scope: !311, atomGroup: 6, atomRank: 1)
!318 = !DILocation(line: 120, column: 30, scope: !319)
!319 = distinct !DILexicalBlock(scope: !311, file: !2, line: 119, column: 55)
!320 = !DILocation(line: 120, column: 9, scope: !319)
!321 = !DILocation(line: 121, column: 45, scope: !319)
!322 = !DILocation(line: 121, column: 15, scope: !319, atomGroup: 7, atomRank: 2)
!323 = !DILocation(line: 122, column: 5, scope: !319)
!324 = !DILocation(line: 123, column: 5, scope: !294)
!325 = !DILocation(line: 124, column: 5, scope: !294, atomGroup: 9, atomRank: 1)
!326 = !DISubprogram(name: "fseek", scope: !43, file: !43, line: 663, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!327 = !DISubroutineType(types: !328)
!328 = !{!49, !41, !57, !49}
!329 = !DISubprogram(name: "Port_StateTouch", scope: !2, file: !2, line: 15, type: !330, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!330 = !DISubroutineType(types: !331)
!331 = !{null, !29, !59}
!332 = !DISubprogram(name: "fread", scope: !43, file: !43, line: 659, type: !333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!333 = !DISubroutineType(types: !334)
!334 = !{!88, !335, !88, !88, !336}
!335 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !29)
!336 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !41)
!337 = !DISubprogram(name: "__mingw_vsnprintf", scope: !43, file: !43, line: 163, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{!49, !340, !88, !163, !341}
!340 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !47)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !342, line: 31, baseType: !343)
!342 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!343 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !342, line: 24, baseType: !150)
!344 = !DISubprogram(name: "strcmp", scope: !345, file: !345, line: 63, type: !346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!345 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!346 = !DISubroutineType(types: !347)
!347 = !{!49, !86, !86}
!348 = distinct !DISubprogram(name: "fprintf", scope: !43, file: !43, line: 343, type: !349, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !21, retainedNodes: !351, keyInstructions: true)
!349 = !DISubroutineType(cc: DW_CC_nocall, types: !350)
!350 = !{!49, !41, !86, null}
!351 = !{!352, !353, !354, !355}
!352 = !DILocalVariable(name: "__stream", arg: 1, scope: !348, file: !43, line: 343, type: !41)
!353 = !DILocalVariable(name: "__format", arg: 2, scope: !348, file: !43, line: 343, type: !86)
!354 = !DILocalVariable(name: "__retval", scope: !348, file: !43, line: 345, type: !49)
!355 = !DILocalVariable(name: "__local_argv", scope: !348, file: !43, line: 346, type: !150)
!356 = distinct !DIAssignID()
!357 = !DILocation(line: 0, scope: !348)
!358 = !DILocation(line: 346, column: 3, scope: !348)
!359 = !DILocation(line: 346, column: 35, scope: !348)
!360 = !DILocation(line: 347, column: 52, scope: !348)
!361 = !DILocation(line: 347, column: 14, scope: !348, atomGroup: 1, atomRank: 2)
!362 = !DILocation(line: 348, column: 3, scope: !348)
!363 = !DILocation(line: 350, column: 1, scope: !348)
!364 = !DILocation(line: 349, column: 3, scope: !348, atomGroup: 3, atomRank: 1)
!365 = !DISubprogram(name: "__acrt_iob_func", scope: !43, file: !43, line: 80, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubroutineType(types: !367)
!367 = !{!41, !25}
!368 = !DISubprogram(name: "fclose", scope: !43, file: !43, line: 633, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{!49, !41}
!371 = !DISubprogram(name: "ftell", scope: !43, file: !43, line: 664, type: !372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!372 = !DISubroutineType(types: !373)
!373 = !{!57, !41}
!374 = !DISubprogram(name: "Port_StageFits", scope: !2, file: !2, line: 88, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!375 = !DISubroutineType(types: !376)
!376 = !{!49, !86, !57}
!377 = !DISubprogram(name: "Port_StageBufSize", scope: !2, file: !2, line: 89, type: !378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubroutineType(types: !379)
!379 = !{!49}
!380 = !DISubprogram(name: "__mingw_vfprintf", scope: !43, file: !43, line: 179, type: !381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = !DISubroutineType(types: !382)
!382 = !{!49, !336, !163, !341}
