; ModuleID = '/src/port/src/plat_story_clips.c'
source_filename = "/src/port/src/plat_story_clips.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { i32, i32, ptr }
%struct.anon.0 = type { i32, i32, ptr }

@Port_StoryClipBytes.cache = internal unnamed_addr global [64 x %struct.anon] zeroinitializer, align 16, !dbg !0
@Port_StoryClipBytes.used = internal unnamed_addr global i32 0, align 4, !dbg !22
@.str = private unnamed_addr constant [33 x i8] c"%s/story-clips/ch8/%05d-%03d.bin\00", align 1, !dbg !24
@.str.1 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !30
@Port_StoryGameplayClipBytes.cache = internal unnamed_addr global [192 x %struct.anon.0] zeroinitializer, align 16, !dbg !35
@Port_StoryGameplayClipBytes.n = internal unnamed_addr global i32 0, align 4, !dbg !76
@.str.2 = private unnamed_addr constant [25 x i8] c"%s/mods/pak3us3/%05d.bin\00", align 1, !dbg !78
@.str.3 = private unnamed_addr constant [50 x i8] c"bt3: missing Story gameplay clip bank%d motion%d\0A\00", align 1, !dbg !83
@Port_StoryGameplaySuper.data = internal unnamed_addr global [2 x ptr] zeroinitializer, align 16, !dbg !88
@Port_StoryGameplaySuper.ranges = internal unnamed_addr constant [8 x [3 x i32]] [[3 x i32] [i32 0, i32 24, i32 4], [3 x i32] [i32 24, i32 36, i32 2], [3 x i32] [i32 36, i32 144, i32 4], [3 x i32] [i32 144, i32 363, i32 1], [3 x i32] [i32 364, i32 520, i32 4], [3 x i32] [i32 520, i32 532, i32 2], [3 x i32] [i32 532, i32 556, i32 1], [3 x i32] [i32 556, i32 640, i32 4]], align 16, !dbg !107
@.str.4 = private unnamed_addr constant [20 x i8] c"%s/pak3us3/%05d.bin\00", align 1, !dbg !113

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_StoryClipBytes(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2 {
  %3 = alloca [768 x i8], align 16, !DIAssignID !144
    #dbg_assign(i1 poison, !121, !DIExpression(), !144, ptr %3, !DIExpression(), !145)
    #dbg_value(i32 %0, !119, !DIExpression(), !145)
    #dbg_value(i32 %1, !120, !DIExpression(), !145)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !146
  %4 = icmp ugt i32 %0, 99999, !dbg !147
  %5 = icmp ugt i32 %1, 439, !dbg !147
  %6 = or i1 %4, %5, !dbg !147
  br i1 %6, label %69, label %7, !dbg !147

7:                                                ; preds = %2
  %8 = load i32, ptr @Port_StoryClipBytes.used, align 4
    #dbg_value(i32 0, !127, !DIExpression(), !145)
  %9 = icmp sgt i32 %8, 0, !dbg !149
  br i1 %9, label %10, label %29, !dbg !152

10:                                               ; preds = %7
  %11 = zext nneg i32 %8 to i64, !dbg !153
  br label %12, !dbg !154

12:                                               ; preds = %10, %24
  %13 = phi i64 [ 0, %10 ], [ %25, %24 ]
    #dbg_value(i64 %13, !127, !DIExpression(), !145)
  %14 = getelementptr inbounds nuw %struct.anon, ptr @Port_StoryClipBytes.cache, i64 %13, !dbg !155
  %15 = load i32, ptr %14, align 16, !dbg !157
  %16 = icmp eq i32 %15, %0, !dbg !158
  br i1 %16, label %17, label %24, !dbg !159

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !160
  %19 = load i32, ptr %18, align 4, !dbg !160
  %20 = icmp eq i32 %19, %1, !dbg !161
  br i1 %20, label %21, label %24, !dbg !162

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !163
  %23 = load ptr, ptr %22, align 8, !dbg !164
  br label %69, !dbg !165

24:                                               ; preds = %12, %17
  %25 = add nuw nsw i64 %13, 1, !dbg !166
    #dbg_value(i64 %25, !127, !DIExpression(), !145)
  %26 = icmp eq i64 %25, %11, !dbg !153
  br i1 %26, label %27, label %12, !dbg !167, !llvm.loop !168

27:                                               ; preds = %24
  %28 = icmp sgt i32 %8, 63, !dbg !170
  br i1 %28, label %69, label %29, !dbg !172

29:                                               ; preds = %7, %27
  %30 = tail call ptr @Port_FileRoot() #7, !dbg !173
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 poison, ptr noundef @.str, ptr noundef %30, i32 noundef %0, i32 noundef %1) #8, !dbg !174
  %31 = call ptr @fopen(ptr noundef nonnull %3, ptr noundef nonnull @.str.1) #7, !dbg !175
    #dbg_value(ptr %31, !122, !DIExpression(), !145)
  %32 = icmp eq ptr %31, null, !dbg !176
  br i1 %32, label %69, label %33, !dbg !178

33:                                               ; preds = %29
  %34 = call i32 @fseek(ptr noundef nonnull %31, i32 noundef 0, i32 noundef 2) #7, !dbg !179
  %35 = icmp eq i32 %34, 0, !dbg !181
  br i1 %35, label %36, label %43, !dbg !182

36:                                               ; preds = %33
  %37 = call i32 @ftell(ptr noundef nonnull %31) #7, !dbg !183
    #dbg_value(i32 %37, !123, !DIExpression(), !145)
  %38 = add i32 %37, -65537, !dbg !184
  %39 = icmp ult i32 %38, -65529, !dbg !184
  br i1 %39, label %43, label %40, !dbg !184

40:                                               ; preds = %36
  %41 = call i32 @fseek(ptr noundef nonnull %31, i32 noundef 0, i32 noundef 0) #7, !dbg !185
  %42 = icmp eq i32 %41, 0, !dbg !186
  br i1 %42, label %45, label %43, !dbg !187

43:                                               ; preds = %40, %36, %33
  %44 = call i32 @fclose(ptr noundef nonnull %31) #7, !dbg !188
  br label %69, !dbg !190

45:                                               ; preds = %40
  %46 = zext nneg i32 %37 to i64, !dbg !191
  %47 = call ptr @Port_LowAlloc(i64 noundef %46) #7, !dbg !192
    #dbg_value(ptr %47, !125, !DIExpression(), !145)
  %48 = icmp eq ptr %47, null, !dbg !193
  br i1 %48, label %49, label %51, !dbg !195

49:                                               ; preds = %45
  %50 = call i32 @fclose(ptr noundef nonnull %31) #7, !dbg !196
  br label %69, !dbg !198

51:                                               ; preds = %45
  %52 = call i64 @fread(ptr noundef nonnull %47, i64 noundef 1, i64 noundef %46, ptr noundef nonnull %31) #7, !dbg !199
  %53 = icmp eq i64 %52, %46, !dbg !201
  br i1 %53, label %56, label %54, !dbg !202

54:                                               ; preds = %51
  call void @Port_LowFree(ptr noundef nonnull %47) #7, !dbg !203
  %55 = call i32 @fclose(ptr noundef nonnull %31) #7, !dbg !205
  br label %69, !dbg !206

56:                                               ; preds = %51
  %57 = call i32 @fclose(ptr noundef nonnull %31) #7, !dbg !207
  %58 = load i32, ptr %47, align 4, !dbg !208
    #dbg_value(i32 %58, !126, !DIExpression(), !145)
  %59 = add i32 %58, -49153, !dbg !209
  %60 = icmp ult i32 %59, -49005, !dbg !209
  br i1 %60, label %61, label %62, !dbg !209

61:                                               ; preds = %56
  call void @Port_LowFree(ptr noundef nonnull %47) #7, !dbg !211
  br label %69, !dbg !213

62:                                               ; preds = %56
  %63 = load i32, ptr @Port_StoryClipBytes.used, align 4, !dbg !214
  %64 = sext i32 %63 to i64, !dbg !215
  %65 = getelementptr inbounds %struct.anon, ptr @Port_StoryClipBytes.cache, i64 %64, !dbg !215
  store i32 %0, ptr %65, align 16, !dbg !216
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 4, !dbg !217
  store i32 %1, ptr %66, align 4, !dbg !218
  %67 = add nsw i32 %63, 1, !dbg !219
  store i32 %67, ptr @Port_StoryClipBytes.used, align 4, !dbg !220
  %68 = getelementptr inbounds nuw i8, ptr %65, i64 8, !dbg !221
  store ptr %47, ptr %68, align 8, !dbg !222
  br label %69, !dbg !223

69:                                               ; preds = %29, %27, %2, %62, %61, %54, %49, %43, %21
  %70 = phi ptr [ null, %27 ], [ %23, %21 ], [ null, %2 ], [ null, %43 ], [ null, %54 ], [ null, %61 ], [ %47, %62 ], [ null, %49 ], [ null, %29 ], !dbg !145
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !224
  ret ptr %70, !dbg !225
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef nonnull %0, i64 %1, ptr noundef nonnull %2, ...) unnamed_addr #2 !dbg !226 {
  %4 = alloca ptr, align 8, !DIAssignID !238
    #dbg_assign(i1 poison, !236, !DIExpression(), !238, ptr %4, !DIExpression(), !239)
    #dbg_value(ptr %0, !232, !DIExpression(), !239)
    #dbg_value(i64 768, !233, !DIExpression(), !239)
    #dbg_value(ptr %2, !234, !DIExpression(), !239)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !240
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !241
  %5 = load ptr, ptr %4, align 8, !dbg !242
  %6 = call i32 @__mingw_vsnprintf(ptr noundef nonnull %0, i64 noundef 768, ptr noundef nonnull %2, ptr noundef %5) #7, !dbg !243
    #dbg_value(i32 %6, !235, !DIExpression(), !239)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !244
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !245
  ret void, !dbg !246
}

; Function Attrs: noimplicitfloat
declare !dbg !247 dso_local ptr @Port_FileRoot() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !250 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !254 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local ptr @Port_LowAlloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local void @Port_LowFree(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_StoryGameplayClipBytes(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !37 {
  %3 = alloca [768 x i8], align 16, !DIAssignID !274
  %4 = alloca i32, align 4, !DIAssignID !275
    #dbg_assign(i1 poison, !57, !DIExpression(), !275, ptr %4, !DIExpression(), !276)
  %5 = alloca i32, align 4, !DIAssignID !277
    #dbg_assign(i1 poison, !58, !DIExpression(), !277, ptr %5, !DIExpression(), !276)
  %6 = alloca [768 x i8], align 16, !DIAssignID !278
    #dbg_assign(i1 poison, !62, !DIExpression(), !278, ptr %6, !DIExpression(), !279)
    #dbg_value(i32 %0, !39, !DIExpression(), !276)
    #dbg_value(i32 %1, !40, !DIExpression(), !276)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !280
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !280
    #dbg_value(ptr null, !60, !DIExpression(), !276)
  %7 = add i32 %0, -898, !dbg !281
  %8 = icmp ult i32 %7, -2, !dbg !281
  %9 = icmp ne i32 %0, 1016
  %10 = and i1 %9, %8, !dbg !281
  %11 = icmp ugt i32 %1, 413, !dbg !281
  %12 = or i1 %11, %10, !dbg !281
  br i1 %12, label %104, label %13, !dbg !281

13:                                               ; preds = %2
  %14 = load i32, ptr @Port_StoryGameplayClipBytes.n, align 4
    #dbg_value(i32 0, !41, !DIExpression(), !276)
  %15 = icmp sgt i32 %14, 0, !dbg !283
  br i1 %15, label %16, label %35, !dbg !286

16:                                               ; preds = %13
  %17 = zext nneg i32 %14 to i64, !dbg !287
  br label %18, !dbg !288

18:                                               ; preds = %16, %30
  %19 = phi i64 [ 0, %16 ], [ %31, %30 ]
    #dbg_value(i64 %19, !41, !DIExpression(), !276)
  %20 = getelementptr inbounds nuw %struct.anon.0, ptr @Port_StoryGameplayClipBytes.cache, i64 %19, !dbg !289
  %21 = load i32, ptr %20, align 16, !dbg !291
  %22 = icmp eq i32 %21, %0, !dbg !292
  br i1 %22, label %23, label %30, !dbg !293

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !294
  %25 = load i32, ptr %24, align 4, !dbg !294
  %26 = icmp eq i32 %25, %1, !dbg !295
  br i1 %26, label %27, label %30, !dbg !296

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !297
  %29 = load ptr, ptr %28, align 8, !dbg !298
  br label %104, !dbg !299

30:                                               ; preds = %18, %23
  %31 = add nuw nsw i64 %19, 1, !dbg !300
    #dbg_value(i64 %31, !41, !DIExpression(), !276)
  %32 = icmp eq i64 %31, %17, !dbg !287
  br i1 %32, label %33, label %18, !dbg !301, !llvm.loop !302

33:                                               ; preds = %30
  %34 = icmp sgt i32 %14, 191, !dbg !304
  br i1 %34, label %104, label %35, !dbg !306

35:                                               ; preds = %13, %33
    #dbg_value(ptr null, !42, !DIExpression(), !276)
  %36 = icmp eq i32 %0, 897, !dbg !307
  br i1 %36, label %37, label %41, !dbg !308

37:                                               ; preds = %35
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !309
  %38 = tail call ptr @Port_FileRoot() #7, !dbg !310
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %6, i64 poison, ptr noundef @.str.2, ptr noundef %38, i32 noundef 897) #8, !dbg !311
  %39 = call ptr @fopen(ptr noundef nonnull %6, ptr noundef nonnull @.str.1) #7, !dbg !312
    #dbg_value(ptr %39, !42, !DIExpression(), !276)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !313
  %40 = icmp eq ptr %39, null, !dbg !314
  br i1 %40, label %41, label %45, !dbg !316

41:                                               ; preds = %35, %37
    #dbg_assign(i1 poison, !317, !DIExpression(), !274, ptr %3, !DIExpression(), !323)
    #dbg_value(i32 %0, !322, !DIExpression(), !323)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !325
  %42 = call ptr @Port_FileRoot() #7, !dbg !326
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 poison, ptr noundef @.str.4, ptr noundef %42, i32 noundef %0) #8, !dbg !327
  %43 = call ptr @fopen(ptr noundef nonnull %3, ptr noundef nonnull @.str.1) #7, !dbg !328
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !329
    #dbg_value(ptr %43, !42, !DIExpression(), !276)
  %44 = icmp eq ptr %43, null, !dbg !330
  br i1 %44, label %93, label %45, !dbg !332

45:                                               ; preds = %37, %41
  %46 = phi ptr [ %43, %41 ], [ %39, %37 ]
  %47 = shl nuw nsw i32 %1, 2, !dbg !333
  %48 = add nuw nsw i32 %47, 4, !dbg !333
  %49 = call i32 @fseek(ptr noundef nonnull %46, i32 noundef %48, i32 noundef 0) #7, !dbg !336
  %50 = icmp eq i32 %49, 0, !dbg !337
  br i1 %50, label %51, label %90, !dbg !338

51:                                               ; preds = %45
  %52 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 4, i64 noundef 1, ptr noundef nonnull %46) #7, !dbg !339
  %53 = icmp eq i64 %52, 1, !dbg !340
  br i1 %53, label %54, label %90, !dbg !341

54:                                               ; preds = %51
  %55 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 4, i64 noundef 1, ptr noundef nonnull %46) #7, !dbg !342
  %56 = icmp eq i64 %55, 1, !dbg !343
  br i1 %56, label %57, label %90, !dbg !344

57:                                               ; preds = %54
  %58 = load i32, ptr %5, align 4, !dbg !345
  %59 = load i32, ptr %4, align 4, !dbg !346
  %60 = icmp ugt i32 %58, %59, !dbg !347
  %61 = sub nuw i32 %58, %59
  %62 = icmp ult i32 %61, 65537
  %63 = select i1 %60, i1 %62, i1 false, !dbg !348
  br i1 %63, label %64, label %90, !dbg !348

64:                                               ; preds = %57
  %65 = call i32 @fseek(ptr noundef nonnull %46, i32 noundef %59, i32 noundef 0) #7, !dbg !349
  %66 = icmp eq i32 %65, 0, !dbg !350
  br i1 %66, label %67, label %90, !dbg !351

67:                                               ; preds = %64
  %68 = load i32, ptr %5, align 4, !dbg !352
  %69 = load i32, ptr %4, align 4, !dbg !354
  %70 = sub i32 %68, %69, !dbg !355
  %71 = zext i32 %70 to i64, !dbg !352
  %72 = call ptr @Port_LowAlloc(i64 noundef %71) #7, !dbg !356
    #dbg_value(ptr %72, !60, !DIExpression(), !276)
  %73 = icmp eq ptr %72, null, !dbg !357
  br i1 %73, label %90, label %74, !dbg !359

74:                                               ; preds = %67
  %75 = load i32, ptr %5, align 4, !dbg !360
  %76 = load i32, ptr %4, align 4, !dbg !361
  %77 = sub i32 %75, %76, !dbg !362
  %78 = zext i32 %77 to i64, !dbg !360
  %79 = call i64 @fread(ptr noundef nonnull %72, i64 noundef 1, i64 noundef %78, ptr noundef nonnull %46) #7, !dbg !363
  %80 = load i32, ptr %5, align 4, !dbg !364
  %81 = load i32, ptr %4, align 4, !dbg !365
  %82 = sub i32 %80, %81, !dbg !366
  %83 = zext i32 %82 to i64, !dbg !364
  %84 = icmp eq i64 %79, %83, !dbg !367
  br i1 %84, label %85, label %89, !dbg !368

85:                                               ; preds = %74
  %86 = load i32, ptr %72, align 4, !dbg !369
  %87 = add i32 %86, -49153, !dbg !370
  %88 = icmp ult i32 %87, -49005, !dbg !370
  br i1 %88, label %89, label %90, !dbg !370

89:                                               ; preds = %85, %74
  call void @Port_LowFree(ptr noundef nonnull %72) #7, !dbg !371
    #dbg_value(ptr null, !60, !DIExpression(), !276)
  br label %90, !dbg !373

90:                                               ; preds = %85, %67, %89, %64, %57, %54, %51, %45
  %91 = phi ptr [ null, %45 ], [ null, %64 ], [ null, %89 ], [ %72, %85 ], [ null, %67 ], [ null, %51 ], [ null, %57 ], [ null, %54 ], !dbg !276
    #dbg_value(ptr %91, !60, !DIExpression(), !276)
  %92 = call i32 @fclose(ptr noundef nonnull %46) #7, !dbg !374
  br label %93, !dbg !375

93:                                               ; preds = %90, %41
  %94 = phi ptr [ %91, %90 ], [ null, %41 ], !dbg !376
    #dbg_value(ptr %94, !60, !DIExpression(), !276)
  %95 = load i32, ptr @Port_StoryGameplayClipBytes.n, align 4, !dbg !377
  %96 = sext i32 %95 to i64, !dbg !378
  %97 = getelementptr inbounds %struct.anon.0, ptr @Port_StoryGameplayClipBytes.cache, i64 %96, !dbg !378
  store i32 %0, ptr %97, align 16, !dbg !379
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 4, !dbg !380
  store i32 %1, ptr %98, align 4, !dbg !381
  %99 = add nsw i32 %95, 1, !dbg !382
  store i32 %99, ptr @Port_StoryGameplayClipBytes.n, align 4, !dbg !383
  %100 = getelementptr inbounds nuw i8, ptr %97, i64 8, !dbg !384
  store ptr %94, ptr %100, align 8, !dbg !385
  %101 = icmp eq ptr %94, null, !dbg !386
  br i1 %101, label %102, label %104, !dbg !388

102:                                              ; preds = %93
  %103 = call ptr @__acrt_iob_func(i32 noundef 2) #7, !dbg !389
  call void (ptr, ptr, ...) @fprintf(ptr noundef %103, ptr poison, i32 noundef %0, i32 noundef %1) #8, !dbg !390
  br label %104, !dbg !390

104:                                              ; preds = %93, %102, %33, %2, %27
  %105 = phi ptr [ null, %33 ], [ %29, %27 ], [ null, %2 ], [ null, %102 ], [ %94, %93 ], !dbg !276
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !391
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !391
  ret ptr %105, !dbg !392
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #2 !dbg !393 {
  %3 = alloca ptr, align 8, !DIAssignID !401
    #dbg_assign(i1 poison, !400, !DIExpression(), !401, ptr %3, !DIExpression(), !402)
    #dbg_value(ptr %0, !397, !DIExpression(), !402)
    #dbg_value(ptr @.str.3, !398, !DIExpression(), !402)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !403
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !404
  %4 = load ptr, ptr %3, align 8, !dbg !405
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull @.str.3, ptr noundef %4) #7, !dbg !406
    #dbg_value(i32 %5, !399, !DIExpression(), !402)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !407
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !408
  ret void, !dbg !409
}

; Function Attrs: noimplicitfloat
declare !dbg !410 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_StoryGameplaySuper(i32 noundef %0) local_unnamed_addr #0 !dbg !90 {
  %2 = alloca [640 x i8], align 16, !DIAssignID !413
    #dbg_assign(i1 poison, !95, !DIExpression(), !413, ptr %2, !DIExpression(), !414)
    #dbg_value(i32 %0, !94, !DIExpression(), !414)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !415
  %3 = icmp eq i32 %0, 880, !dbg !416
  %4 = icmp eq i32 %0, 1001, !dbg !417
  %5 = select i1 %4, i32 1, i32 -1, !dbg !417
  %6 = select i1 %3, i32 0, i32 %5, !dbg !417
    #dbg_value(i32 %6, !99, !DIExpression(), !414)
  %7 = icmp slt i32 %6, 0, !dbg !418
  br i1 %7, label %59, label %8, !dbg !420

8:                                                ; preds = %1
  %9 = zext nneg i32 %6 to i64, !dbg !421
  %10 = getelementptr inbounds nuw ptr, ptr @Port_StoryGameplaySuper.data, i64 %9, !dbg !421
  %11 = load ptr, ptr %10, align 8, !dbg !421
  %12 = icmp eq ptr %11, null, !dbg !423
  br i1 %12, label %13, label %59, !dbg !424

13:                                               ; preds = %8
  %14 = tail call ptr @Port_LowAlloc(i64 noundef 640) #7, !dbg !425
  store ptr %14, ptr %10, align 8, !dbg !426
  %15 = icmp eq ptr %14, null, !dbg !427
  br i1 %15, label %59, label %16, !dbg !429

16:                                               ; preds = %13
  %17 = tail call fastcc i32 @story_super_part(i32 noundef %0, ptr noundef %14) #8, !dbg !430
  %18 = icmp eq i32 %17, 0, !dbg !432
  br i1 %18, label %19, label %21, !dbg !433

19:                                               ; preds = %16
  %20 = load ptr, ptr %10, align 8, !dbg !434
  tail call void @Port_LowFree(ptr noundef %20) #7, !dbg !436
  store ptr null, ptr %10, align 8, !dbg !437
  br label %59, !dbg !438

21:                                               ; preds = %16
  br i1 %4, label %22, label %57, !dbg !439

22:                                               ; preds = %21
  %23 = call fastcc i32 @story_super_part(i32 noundef 1000, ptr noundef %2) #8, !dbg !440
  %24 = icmp eq i32 %23, 0, !dbg !442
  br i1 %24, label %25, label %27, !dbg !443

25:                                               ; preds = %22
  %26 = load ptr, ptr %10, align 8, !dbg !444
  call void @Port_LowFree(ptr noundef %26) #7, !dbg !446
  store ptr null, ptr %10, align 8, !dbg !447
  br label %59

27:                                               ; preds = %22, %54
  %28 = phi i64 [ %55, %54 ], [ 0, %22 ]
    #dbg_value(i64 %28, !100, !DIExpression(), !448)
  %29 = getelementptr inbounds nuw [3 x i32], ptr @Port_StoryGameplaySuper.ranges, i64 %28, !dbg !449
  %30 = load i32, ptr %29, align 4, !dbg !453
    #dbg_value(i32 %30, !103, !DIExpression(), !448)
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 4
  %32 = load i32, ptr %31, align 4
  %33 = icmp slt i32 %30, %32, !dbg !454
  br i1 %33, label %34, label %54, !dbg !456

34:                                               ; preds = %27
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 8
  %36 = load i32, ptr %35, align 4
  %37 = shl nsw i32 %36, 1
  %38 = sext i32 %37 to i64
  %39 = getelementptr i8, ptr %2, i64 %38, !dbg !456
  %40 = sext i32 %36 to i64
  %41 = mul i32 %36, 3
  %42 = sext i32 %30 to i64, !dbg !456
  %43 = sext i32 %41 to i64, !dbg !456
  %44 = sext i32 %32 to i64, !dbg !456
  br label %45, !dbg !456

45:                                               ; preds = %34, %45
  %46 = phi i64 [ %42, %34 ], [ %52, %45 ]
    #dbg_value(i64 %46, !103, !DIExpression(), !448)
  %47 = load ptr, ptr %10, align 8, !dbg !457
  %48 = getelementptr inbounds i8, ptr %47, i64 %46, !dbg !458
  %49 = getelementptr inbounds i8, ptr %48, i64 %38, !dbg !459
  %50 = getelementptr i8, ptr %39, i64 %46, !dbg !460
  %51 = call ptr @memcpy(ptr noundef %49, ptr noundef nonnull %50, i64 noundef %40) #7, !dbg !461
  %52 = add nsw i64 %46, %43, !dbg !462
    #dbg_value(i64 %52, !103, !DIExpression(), !448)
  %53 = icmp slt i64 %52, %44, !dbg !463
  br i1 %53, label %45, label %54, !dbg !464, !llvm.loop !465

54:                                               ; preds = %45, %27
  %55 = add nuw nsw i64 %28, 1, !dbg !468
    #dbg_value(i64 %55, !100, !DIExpression(), !448)
  %56 = icmp eq i64 %55, 8, !dbg !469
  br i1 %56, label %57, label %27, !dbg !470, !llvm.loop !471

57:                                               ; preds = %54, %21
  %58 = load ptr, ptr %10, align 8, !dbg !474
  br label %59, !dbg !475

59:                                               ; preds = %25, %13, %8, %1, %57, %19
  %60 = phi ptr [ %11, %8 ], [ null, %1 ], [ %58, %57 ], [ null, %25 ], [ null, %19 ], [ null, %13 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !476
  ret ptr %60, !dbg !477
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @story_super_part(i32 noundef %0, ptr noundef nonnull %1) unnamed_addr #0 !dbg !478 {
  %3 = alloca [768 x i8], align 16, !DIAssignID !490
  %4 = alloca [26 x i32], align 16, !DIAssignID !491
    #dbg_assign(i1 poison, !485, !DIExpression(), !491, ptr %4, !DIExpression(), !492)
    #dbg_value(i32 %0, !482, !DIExpression(), !492)
    #dbg_value(ptr %1, !483, !DIExpression(), !492)
    #dbg_assign(i1 poison, !317, !DIExpression(), !490, ptr %3, !DIExpression(), !493)
    #dbg_value(i32 %0, !322, !DIExpression(), !493)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !495
  %5 = tail call ptr @Port_FileRoot() #7, !dbg !496
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 poison, ptr noundef @.str.4, ptr noundef %5, i32 noundef %0) #8, !dbg !497
  %6 = call ptr @fopen(ptr noundef nonnull %3, ptr noundef nonnull @.str.1) #7, !dbg !498
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !499
    #dbg_value(ptr %6, !484, !DIExpression(), !492)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !500
    #dbg_value(i32 0, !489, !DIExpression(), !492)
  %7 = icmp eq ptr %6, null, !dbg !501
  br i1 %7, label %28, label %8, !dbg !503

8:                                                ; preds = %2
  %9 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 4, i64 noundef 26, ptr noundef nonnull %6) #7, !dbg !504
  %10 = icmp eq i64 %9, 26, !dbg !506
  br i1 %10, label %11, label %25, !dbg !507

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 100, !dbg !508
  %13 = load i32, ptr %12, align 4, !dbg !508
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !509
  %15 = load i32, ptr %14, align 16, !dbg !509
  %16 = sub i32 %13, %15, !dbg !510
  %17 = icmp eq i32 %16, 640, !dbg !511
  br i1 %17, label %18, label %25, !dbg !512

18:                                               ; preds = %11
  %19 = call i32 @fseek(ptr noundef nonnull %6, i32 noundef %15, i32 noundef 0) #7, !dbg !513
  %20 = icmp eq i32 %19, 0, !dbg !514
  br i1 %20, label %21, label %25, !dbg !515

21:                                               ; preds = %18
  %22 = call i64 @fread(ptr noundef nonnull %1, i64 noundef 1, i64 noundef 640, ptr noundef nonnull %6) #7, !dbg !516
  %23 = icmp eq i64 %22, 640, !dbg !517
  %24 = zext i1 %23 to i32, !dbg !518
  br label %25, !dbg !518

25:                                               ; preds = %21, %18, %11, %8
  %26 = phi i32 [ 0, %18 ], [ 0, %8 ], [ %24, %21 ], [ 0, %11 ], !dbg !492
    #dbg_value(i32 %26, !489, !DIExpression(), !492)
  %27 = call i32 @fclose(ptr noundef nonnull %6) #7, !dbg !519
  br label %28, !dbg !520

28:                                               ; preds = %2, %25
  %29 = phi i32 [ %26, %25 ], [ 0, %2 ], !dbg !492
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !521
  ret i32 %29, !dbg !522
}

; Function Attrs: noimplicitfloat
declare !dbg !523 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #4

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #4

; Function Attrs: noimplicitfloat nounwind
declare !dbg !535 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #5 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!136, !137, !138, !139, !140, !141, !142}
!llvm.ident = !{!143}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "cache", scope: !2, file: !3, line: 8, type: !128, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_StoryClipBytes", scope: !3, file: !3, line: 7, type: !4, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !118, keyInstructions: true)
!3 = !DIFile(filename: "port/src/plat_story_clips.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !8, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = distinct !DICompileUnit(language: DW_LANG_C99, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !21, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/port/src/plat_story_clips.c", directory: "/src")
!11 = !{!12, !15, !19}
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !13, line: 40, baseType: !14)
!13 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!14 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !17, line: 40, baseType: !18)
!17 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !{!0, !22, !24, !30, !35, !76, !78, !83, !88, !107, !113}
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(name: "used", scope: !2, file: !3, line: 8, type: !8, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 12, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 264, elements: !28)
!27 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!28 = !{!29}
!29 = !DISubrange(count: 33)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 13, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 24, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 3)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "cache", scope: !37, file: !3, line: 24, type: !68, isLocal: true, isDefinition: true)
!37 = distinct !DISubprogram(name: "Port_StoryGameplayClipBytes", scope: !3, file: !3, line: 23, type: !4, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !38, keyInstructions: true)
!38 = !{!39, !40, !41, !42, !57, !58, !59, !60, !62}
!39 = !DILocalVariable(name: "bank", arg: 1, scope: !37, file: !3, line: 23, type: !8)
!40 = !DILocalVariable(name: "motion", arg: 2, scope: !37, file: !3, line: 23, type: !8)
!41 = !DILocalVariable(name: "i", scope: !37, file: !3, line: 24, type: !8)
!42 = !DILocalVariable(name: "f", scope: !37, file: !3, line: 24, type: !43)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !45, line: 34, baseType: !46)
!45 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !45, line: 24, size: 384, align: 64, elements: !47)
!47 = !{!48, !50, !51, !52, !53, !54, !55, !56}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !46, file: !45, line: 25, baseType: !49, size: 64)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !46, file: !45, line: 26, baseType: !8, size: 32, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !46, file: !45, line: 27, baseType: !49, size: 64, offset: 128)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !46, file: !45, line: 28, baseType: !8, size: 32, offset: 192)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !46, file: !45, line: 29, baseType: !8, size: 32, offset: 224)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !46, file: !45, line: 30, baseType: !8, size: 32, offset: 256)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !46, file: !45, line: 31, baseType: !8, size: 32, offset: 288)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !46, file: !45, line: 32, baseType: !49, size: 64, offset: 320)
!57 = !DILocalVariable(name: "a", scope: !37, file: !3, line: 24, type: !16)
!58 = !DILocalVariable(name: "b", scope: !37, file: !3, line: 24, type: !16)
!59 = !DILocalVariable(name: "decoded", scope: !37, file: !3, line: 24, type: !16)
!60 = !DILocalVariable(name: "p", scope: !37, file: !3, line: 24, type: !61)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!62 = !DILocalVariable(name: "path", scope: !63, file: !3, line: 28, type: !65)
!63 = distinct !DILexicalBlock(scope: !64, file: !3, line: 28, column: 15)
!64 = distinct !DILexicalBlock(scope: !37, file: !3, line: 28, column: 5)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 6144, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 768)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !69, size: 24576, elements: !74)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !37, file: !3, line: 24, size: 128, elements: !70)
!70 = !{!71, !72, !73}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !69, file: !3, line: 24, baseType: !8, size: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !69, file: !3, line: 24, baseType: !8, size: 32, offset: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !69, file: !3, line: 24, baseType: !61, size: 64, offset: 64)
!74 = !{!75}
!75 = !DISubrange(count: 192)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(name: "n", scope: !37, file: !3, line: 24, type: !8, isLocal: true, isDefinition: true)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !3, line: 28, type: !80, isLocal: true, isDefinition: true)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 200, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 25)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !3, line: 33, type: !85, isLocal: true, isDefinition: true)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 400, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 50)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "data", scope: !90, file: !3, line: 37, type: !104, isLocal: true, isDefinition: true)
!90 = distinct !DISubprogram(name: "Port_StoryGameplaySuper", scope: !3, file: !3, line: 37, type: !91, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !93, keyInstructions: true)
!91 = !DISubroutineType(types: !92)
!92 = !{!6, !8}
!93 = !{!94, !95, !99, !100, !103}
!94 = !DILocalVariable(name: "profile", arg: 1, scope: !90, file: !3, line: 37, type: !8)
!95 = !DILocalVariable(name: "donor", scope: !90, file: !3, line: 37, type: !96)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 5120, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 640)
!99 = !DILocalVariable(name: "k", scope: !90, file: !3, line: 37, type: !8)
!100 = !DILocalVariable(name: "r", scope: !101, file: !3, line: 42, type: !8)
!101 = distinct !DILexicalBlock(scope: !102, file: !3, line: 40, column: 19)
!102 = distinct !DILexicalBlock(scope: !90, file: !3, line: 40, column: 5)
!103 = !DILocalVariable(name: "j", scope: !101, file: !3, line: 42, type: !8)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !61, size: 128, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 2)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(name: "ranges", scope: !90, file: !3, line: 42, type: !109, isLocal: true, isDefinition: true)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 768, elements: !111)
!110 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!111 = !{!112, !34}
!112 = !DISubrange(count: 8)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !3, line: 22, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 160, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 20)
!118 = !{!119, !120, !121, !122, !123, !125, !126, !127}
!119 = !DILocalVariable(name: "bank", arg: 1, scope: !2, file: !3, line: 7, type: !8)
!120 = !DILocalVariable(name: "motion", arg: 2, scope: !2, file: !3, line: 7, type: !8)
!121 = !DILocalVariable(name: "path", scope: !2, file: !3, line: 8, type: !65)
!122 = !DILocalVariable(name: "f", scope: !2, file: !3, line: 8, type: !43)
!123 = !DILocalVariable(name: "n", scope: !2, file: !3, line: 8, type: !124)
!124 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!125 = !DILocalVariable(name: "p", scope: !2, file: !3, line: 8, type: !61)
!126 = !DILocalVariable(name: "decoded", scope: !2, file: !3, line: 8, type: !16)
!127 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 8, type: !8)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 8192, elements: !134)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !2, file: !3, line: 8, size: 128, elements: !130)
!130 = !{!131, !132, !133}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !129, file: !3, line: 8, baseType: !8, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !129, file: !3, line: 8, baseType: !8, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !129, file: !3, line: 8, baseType: !61, size: 64, offset: 64)
!134 = !{!135}
!135 = !DISubrange(count: 64)
!136 = !{i32 7, !"Dwarf Version", i32 4}
!137 = !{i32 2, !"Debug Info Version", i32 3}
!138 = !{i32 1, !"wchar_size", i32 2}
!139 = !{i32 8, !"PIC Level", i32 2}
!140 = !{i32 7, !"uwtable", i32 2}
!141 = !{i32 1, !"MaxTLSAlign", i32 65536}
!142 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!143 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!144 = distinct !DIAssignID()
!145 = !DILocation(line: 0, scope: !2)
!146 = !DILocation(line: 8, column: 71, scope: !2)
!147 = !DILocation(line: 9, column: 11, scope: !148, atomGroup: 1, atomRank: 1)
!148 = distinct !DILexicalBlock(scope: !2, file: !3, line: 9, column: 5)
!149 = !DILocation(line: 10, column: 11, scope: !150, atomGroup: 43, atomRank: 1)
!150 = distinct !DILexicalBlock(scope: !151, file: !3, line: 10, column: 2)
!151 = distinct !DILexicalBlock(scope: !2, file: !3, line: 10, column: 2)
!152 = !DILocation(line: 10, column: 2, scope: !151, atomGroup: 44, atomRank: 1)
!153 = !DILocation(line: 10, column: 11, scope: !150, atomGroup: 7, atomRank: 1)
!154 = !DILocation(line: 10, column: 2, scope: !151)
!155 = !DILocation(line: 10, column: 24, scope: !156)
!156 = distinct !DILexicalBlock(scope: !150, file: !3, line: 10, column: 24)
!157 = !DILocation(line: 10, column: 33, scope: !156)
!158 = !DILocation(line: 10, column: 37, scope: !156, atomGroup: 9, atomRank: 2)
!159 = !DILocation(line: 10, column: 43, scope: !156, atomGroup: 9, atomRank: 1)
!160 = !DILocation(line: 10, column: 54, scope: !156)
!161 = !DILocation(line: 10, column: 60, scope: !156, atomGroup: 10, atomRank: 2)
!162 = !DILocation(line: 10, column: 43, scope: !156, atomGroup: 10, atomRank: 1)
!163 = !DILocation(line: 10, column: 85, scope: !156)
!164 = !DILocation(line: 10, column: 85, scope: !156, atomGroup: 11, atomRank: 2)
!165 = !DILocation(line: 10, column: 69, scope: !156, atomGroup: 11, atomRank: 1)
!166 = !DILocation(line: 10, column: 18, scope: !150, atomGroup: 12, atomRank: 2)
!167 = !DILocation(line: 10, column: 2, scope: !151, atomGroup: 8, atomRank: 1)
!168 = distinct !{!168, !154, !169}
!169 = !DILocation(line: 10, column: 85, scope: !151)
!170 = !DILocation(line: 11, column: 9, scope: !171, atomGroup: 14, atomRank: 2)
!171 = distinct !DILexicalBlock(scope: !2, file: !3, line: 11, column: 5)
!172 = !DILocation(line: 11, column: 9, scope: !171, atomGroup: 14, atomRank: 1)
!173 = !DILocation(line: 12, column: 64, scope: !2)
!174 = !DILocation(line: 12, column: 2, scope: !2)
!175 = !DILocation(line: 13, column: 4, scope: !2, atomGroup: 16, atomRank: 2)
!176 = !DILocation(line: 13, column: 25, scope: !177, atomGroup: 17, atomRank: 2)
!177 = distinct !DILexicalBlock(scope: !2, file: !3, line: 13, column: 24)
!178 = !DILocation(line: 13, column: 24, scope: !177, atomGroup: 17, atomRank: 1)
!179 = !DILocation(line: 14, column: 5, scope: !180)
!180 = distinct !DILexicalBlock(scope: !2, file: !3, line: 14, column: 5)
!181 = !DILocation(line: 14, column: 5, scope: !180, atomGroup: 19, atomRank: 2)
!182 = !DILocation(line: 14, column: 17, scope: !180, atomGroup: 19, atomRank: 1)
!183 = !DILocation(line: 14, column: 22, scope: !180, atomGroup: 20, atomRank: 2)
!184 = !DILocation(line: 14, column: 33, scope: !180, atomGroup: 21, atomRank: 1)
!185 = !DILocation(line: 14, column: 44, scope: !180)
!186 = !DILocation(line: 14, column: 44, scope: !180, atomGroup: 23, atomRank: 2)
!187 = !DILocation(line: 14, column: 42, scope: !180, atomGroup: 23, atomRank: 1)
!188 = !DILocation(line: 14, column: 58, scope: !189)
!189 = distinct !DILexicalBlock(scope: !180, file: !3, line: 14, column: 57)
!190 = !DILocation(line: 14, column: 68, scope: !189, atomGroup: 24, atomRank: 1)
!191 = !DILocation(line: 15, column: 18, scope: !2)
!192 = !DILocation(line: 15, column: 4, scope: !2, atomGroup: 25, atomRank: 2)
!193 = !DILocation(line: 15, column: 33, scope: !194, atomGroup: 26, atomRank: 2)
!194 = distinct !DILexicalBlock(scope: !2, file: !3, line: 15, column: 32)
!195 = !DILocation(line: 15, column: 32, scope: !194, atomGroup: 26, atomRank: 1)
!196 = !DILocation(line: 15, column: 36, scope: !197)
!197 = distinct !DILexicalBlock(scope: !194, file: !3, line: 15, column: 35)
!198 = !DILocation(line: 15, column: 46, scope: !197, atomGroup: 27, atomRank: 1)
!199 = !DILocation(line: 16, column: 5, scope: !200)
!200 = distinct !DILexicalBlock(scope: !2, file: !3, line: 16, column: 5)
!201 = !DILocation(line: 16, column: 27, scope: !200, atomGroup: 28, atomRank: 2)
!202 = !DILocation(line: 16, column: 27, scope: !200, atomGroup: 28, atomRank: 1)
!203 = !DILocation(line: 16, column: 40, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !3, line: 16, column: 39)
!205 = !DILocation(line: 16, column: 56, scope: !204)
!206 = !DILocation(line: 16, column: 66, scope: !204, atomGroup: 29, atomRank: 1)
!207 = !DILocation(line: 16, column: 86, scope: !2)
!208 = !DILocation(line: 17, column: 10, scope: !2, atomGroup: 30, atomRank: 2)
!209 = !DILocation(line: 17, column: 39, scope: !210, atomGroup: 31, atomRank: 1)
!210 = distinct !DILexicalBlock(scope: !2, file: !3, line: 17, column: 27)
!211 = !DILocation(line: 17, column: 56, scope: !212)
!212 = distinct !DILexicalBlock(scope: !210, file: !3, line: 17, column: 55)
!213 = !DILocation(line: 17, column: 72, scope: !212, atomGroup: 33, atomRank: 1)
!214 = !DILocation(line: 18, column: 8, scope: !2)
!215 = !DILocation(line: 18, column: 2, scope: !2)
!216 = !DILocation(line: 18, column: 18, scope: !2, atomGroup: 34, atomRank: 1)
!217 = !DILocation(line: 18, column: 36, scope: !2)
!218 = !DILocation(line: 18, column: 42, scope: !2, atomGroup: 35, atomRank: 1)
!219 = !DILocation(line: 18, column: 60, scope: !2, atomGroup: 37, atomRank: 2)
!220 = !DILocation(line: 18, column: 60, scope: !2, atomGroup: 37, atomRank: 1)
!221 = !DILocation(line: 18, column: 64, scope: !2)
!222 = !DILocation(line: 18, column: 68, scope: !2, atomGroup: 36, atomRank: 1)
!223 = !DILocation(line: 18, column: 71, scope: !2, atomGroup: 38, atomRank: 1)
!224 = !DILocation(line: 19, column: 1, scope: !2)
!225 = !DILocation(line: 19, column: 1, scope: !2, atomGroup: 39, atomRank: 1)
!226 = distinct !DISubprogram(name: "snprintf", scope: !45, file: !45, line: 437, type: !227, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !231, keyInstructions: true)
!227 = !DISubroutineType(cc: DW_CC_nocall, types: !228)
!228 = !{!8, !49, !12, !229, null}
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !230, size: 64)
!230 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!231 = !{!232, !233, !234, !235, !236}
!232 = !DILocalVariable(name: "__stream", arg: 1, scope: !226, file: !45, line: 437, type: !49)
!233 = !DILocalVariable(name: "__n", arg: 2, scope: !226, file: !45, line: 437, type: !12)
!234 = !DILocalVariable(name: "__format", arg: 3, scope: !226, file: !45, line: 437, type: !229)
!235 = !DILocalVariable(name: "__retval", scope: !226, file: !45, line: 439, type: !8)
!236 = !DILocalVariable(name: "__local_argv", scope: !226, file: !45, line: 440, type: !237)
!237 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !3, baseType: !49)
!238 = distinct !DIAssignID()
!239 = !DILocation(line: 0, scope: !226)
!240 = !DILocation(line: 440, column: 3, scope: !226)
!241 = !DILocation(line: 440, column: 35, scope: !226)
!242 = !DILocation(line: 441, column: 58, scope: !226)
!243 = !DILocation(line: 441, column: 14, scope: !226, atomGroup: 1, atomRank: 2)
!244 = !DILocation(line: 442, column: 3, scope: !226)
!245 = !DILocation(line: 444, column: 1, scope: !226)
!246 = !DILocation(line: 443, column: 3, scope: !226, atomGroup: 3, atomRank: 1)
!247 = !DISubprogram(name: "Port_FileRoot", scope: !3, file: !3, line: 6, type: !248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!248 = !DISubroutineType(types: !249)
!249 = !{!229}
!250 = !DISubprogram(name: "fopen", scope: !45, file: !45, line: 654, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!251 = !DISubroutineType(types: !252)
!252 = !{!43, !253, !253}
!253 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !229)
!254 = !DISubprogram(name: "fseek", scope: !45, file: !45, line: 663, type: !255, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!255 = !DISubroutineType(types: !256)
!256 = !{!8, !43, !124, !8}
!257 = !DISubprogram(name: "ftell", scope: !45, file: !45, line: 664, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{!124, !43}
!260 = !DISubprogram(name: "fclose", scope: !45, file: !45, line: 633, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubroutineType(types: !262)
!262 = !{!8, !43}
!263 = !DISubprogram(name: "Port_LowAlloc", scope: !3, file: !3, line: 6, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubroutineType(types: !265)
!265 = !{!61, !12}
!266 = !DISubprogram(name: "fread", scope: !45, file: !45, line: 659, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DISubroutineType(types: !268)
!268 = !{!12, !269, !12, !12, !270}
!269 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !61)
!270 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !43)
!271 = !DISubprogram(name: "Port_LowFree", scope: !3, file: !3, line: 6, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubroutineType(types: !273)
!273 = !{null, !61}
!274 = distinct !DIAssignID()
!275 = distinct !DIAssignID()
!276 = !DILocation(line: 0, scope: !37)
!277 = distinct !DIAssignID()
!278 = distinct !DIAssignID()
!279 = !DILocation(line: 0, scope: !63)
!280 = !DILocation(line: 24, column: 80, scope: !37)
!281 = !DILocation(line: 25, column: 15, scope: !282, atomGroup: 2, atomRank: 1)
!282 = distinct !DILexicalBlock(scope: !37, file: !3, line: 25, column: 5)
!283 = !DILocation(line: 26, column: 11, scope: !284, atomGroup: 48, atomRank: 1)
!284 = distinct !DILexicalBlock(scope: !285, file: !3, line: 26, column: 2)
!285 = distinct !DILexicalBlock(scope: !37, file: !3, line: 26, column: 2)
!286 = !DILocation(line: 26, column: 2, scope: !285, atomGroup: 49, atomRank: 1)
!287 = !DILocation(line: 26, column: 11, scope: !284, atomGroup: 9, atomRank: 1)
!288 = !DILocation(line: 26, column: 2, scope: !285)
!289 = !DILocation(line: 26, column: 21, scope: !290)
!290 = distinct !DILexicalBlock(scope: !284, file: !3, line: 26, column: 21)
!291 = !DILocation(line: 26, column: 30, scope: !290)
!292 = !DILocation(line: 26, column: 34, scope: !290, atomGroup: 11, atomRank: 2)
!293 = !DILocation(line: 26, column: 40, scope: !290, atomGroup: 11, atomRank: 1)
!294 = !DILocation(line: 26, column: 51, scope: !290)
!295 = !DILocation(line: 26, column: 57, scope: !290, atomGroup: 12, atomRank: 2)
!296 = !DILocation(line: 26, column: 40, scope: !290, atomGroup: 12, atomRank: 1)
!297 = !DILocation(line: 26, column: 82, scope: !290)
!298 = !DILocation(line: 26, column: 82, scope: !290, atomGroup: 13, atomRank: 2)
!299 = !DILocation(line: 26, column: 66, scope: !290, atomGroup: 13, atomRank: 1)
!300 = !DILocation(line: 26, column: 15, scope: !284, atomGroup: 14, atomRank: 2)
!301 = !DILocation(line: 26, column: 2, scope: !285, atomGroup: 10, atomRank: 1)
!302 = distinct !{!302, !288, !303}
!303 = !DILocation(line: 26, column: 82, scope: !285)
!304 = !DILocation(line: 27, column: 6, scope: !305, atomGroup: 16, atomRank: 2)
!305 = distinct !DILexicalBlock(scope: !37, file: !3, line: 27, column: 5)
!306 = !DILocation(line: 27, column: 6, scope: !305, atomGroup: 16, atomRank: 1)
!307 = !DILocation(line: 28, column: 9, scope: !64, atomGroup: 19, atomRank: 2)
!308 = !DILocation(line: 28, column: 9, scope: !64, atomGroup: 19, atomRank: 1)
!309 = !DILocation(line: 28, column: 16, scope: !63)
!310 = !DILocation(line: 28, column: 85, scope: !63)
!311 = !DILocation(line: 28, column: 31, scope: !63)
!312 = !DILocation(line: 28, column: 109, scope: !63, atomGroup: 20, atomRank: 2)
!313 = !DILocation(line: 28, column: 126, scope: !64)
!314 = !DILocation(line: 29, column: 6, scope: !315, atomGroup: 21, atomRank: 2)
!315 = distinct !DILexicalBlock(scope: !37, file: !3, line: 29, column: 5)
!316 = !DILocation(line: 29, column: 5, scope: !315, atomGroup: 21, atomRank: 1)
!317 = !DILocalVariable(name: "p", scope: !318, file: !3, line: 22, type: !65)
!318 = distinct !DISubprogram(name: "story_base_file", scope: !3, file: !3, line: 22, type: !319, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !321, keyInstructions: true)
!319 = !DISubroutineType(types: !320)
!320 = !{!43, !8}
!321 = !{!322, !317}
!322 = !DILocalVariable(name: "entry", arg: 1, scope: !318, file: !3, line: 22, type: !8)
!323 = !DILocation(line: 0, scope: !318, inlinedAt: !324)
!324 = distinct !DILocation(line: 29, column: 10, scope: !315)
!325 = !DILocation(line: 22, column: 41, scope: !318, inlinedAt: !324)
!326 = !DILocation(line: 22, column: 96, scope: !318, inlinedAt: !324)
!327 = !DILocation(line: 22, column: 53, scope: !318, inlinedAt: !324)
!328 = !DILocation(line: 22, column: 126, scope: !318, inlinedAt: !324, atomGroup: 2, atomRank: 2)
!329 = !DILocation(line: 22, column: 140, scope: !318, inlinedAt: !324)
!330 = !DILocation(line: 30, column: 5, scope: !331, atomGroup: 23, atomRank: 2)
!331 = distinct !DILexicalBlock(scope: !37, file: !3, line: 30, column: 5)
!332 = !DILocation(line: 30, column: 5, scope: !331, atomGroup: 23, atomRank: 1)
!333 = !DILocation(line: 30, column: 30, scope: !334)
!334 = distinct !DILexicalBlock(scope: !335, file: !3, line: 30, column: 11)
!335 = distinct !DILexicalBlock(scope: !331, file: !3, line: 30, column: 7)
!336 = !DILocation(line: 30, column: 12, scope: !334)
!337 = !DILocation(line: 30, column: 12, scope: !334, atomGroup: 24, atomRank: 2)
!338 = !DILocation(line: 30, column: 35, scope: !334, atomGroup: 24, atomRank: 1)
!339 = !DILocation(line: 30, column: 37, scope: !334)
!340 = !DILocation(line: 30, column: 52, scope: !334, atomGroup: 25, atomRank: 2)
!341 = !DILocation(line: 30, column: 55, scope: !334, atomGroup: 25, atomRank: 1)
!342 = !DILocation(line: 30, column: 57, scope: !334)
!343 = !DILocation(line: 30, column: 72, scope: !334, atomGroup: 26, atomRank: 2)
!344 = !DILocation(line: 30, column: 75, scope: !334, atomGroup: 26, atomRank: 1)
!345 = !DILocation(line: 30, column: 77, scope: !334)
!346 = !DILocation(line: 30, column: 79, scope: !334)
!347 = !DILocation(line: 30, column: 78, scope: !334, atomGroup: 27, atomRank: 2)
!348 = !DILocation(line: 30, column: 80, scope: !334, atomGroup: 27, atomRank: 1)
!349 = !DILocation(line: 30, column: 95, scope: !334)
!350 = !DILocation(line: 30, column: 95, scope: !334, atomGroup: 29, atomRank: 2)
!351 = !DILocation(line: 30, column: 92, scope: !334, atomGroup: 29, atomRank: 1)
!352 = !DILocation(line: 31, column: 19, scope: !353)
!353 = distinct !DILexicalBlock(scope: !334, file: !3, line: 30, column: 108)
!354 = !DILocation(line: 31, column: 21, scope: !353)
!355 = !DILocation(line: 31, column: 20, scope: !353)
!356 = !DILocation(line: 31, column: 5, scope: !353, atomGroup: 30, atomRank: 2)
!357 = !DILocation(line: 31, column: 27, scope: !358, atomGroup: 31, atomRank: 2)
!358 = distinct !DILexicalBlock(scope: !353, file: !3, line: 31, column: 27)
!359 = !DILocation(line: 31, column: 28, scope: !358, atomGroup: 31, atomRank: 1)
!360 = !DILocation(line: 31, column: 41, scope: !358)
!361 = !DILocation(line: 31, column: 43, scope: !358)
!362 = !DILocation(line: 31, column: 42, scope: !358)
!363 = !DILocation(line: 31, column: 31, scope: !358)
!364 = !DILocation(line: 31, column: 49, scope: !358)
!365 = !DILocation(line: 31, column: 51, scope: !358)
!366 = !DILocation(line: 31, column: 50, scope: !358)
!367 = !DILocation(line: 31, column: 47, scope: !358, atomGroup: 32, atomRank: 2)
!368 = !DILocation(line: 31, column: 52, scope: !358, atomGroup: 32, atomRank: 1)
!369 = !DILocation(line: 31, column: 54, scope: !358)
!370 = !DILocation(line: 31, column: 72, scope: !358, atomGroup: 33, atomRank: 1)
!371 = !DILocation(line: 31, column: 96, scope: !372)
!372 = distinct !DILexicalBlock(scope: !358, file: !3, line: 31, column: 95)
!373 = !DILocation(line: 31, column: 116, scope: !372)
!374 = !DILocation(line: 32, column: 2, scope: !335)
!375 = !DILocation(line: 32, column: 12, scope: !335)
!376 = !DILocation(line: 24, column: 106, scope: !37, atomGroup: 1, atomRank: 1)
!377 = !DILocation(line: 32, column: 19, scope: !37)
!378 = !DILocation(line: 32, column: 13, scope: !37)
!379 = !DILocation(line: 32, column: 26, scope: !37, atomGroup: 36, atomRank: 1)
!380 = !DILocation(line: 32, column: 41, scope: !37)
!381 = !DILocation(line: 32, column: 47, scope: !37, atomGroup: 37, atomRank: 1)
!382 = !DILocation(line: 32, column: 62, scope: !37, atomGroup: 39, atomRank: 2)
!383 = !DILocation(line: 32, column: 62, scope: !37, atomGroup: 39, atomRank: 1)
!384 = !DILocation(line: 32, column: 66, scope: !37)
!385 = !DILocation(line: 32, column: 70, scope: !37, atomGroup: 38, atomRank: 1)
!386 = !DILocation(line: 33, column: 6, scope: !387, atomGroup: 40, atomRank: 2)
!387 = distinct !DILexicalBlock(scope: !37, file: !3, line: 33, column: 5)
!388 = !DILocation(line: 33, column: 5, scope: !387, atomGroup: 40, atomRank: 1)
!389 = !DILocation(line: 33, column: 17, scope: !387)
!390 = !DILocation(line: 33, column: 8, scope: !387)
!391 = !DILocation(line: 34, column: 1, scope: !37)
!392 = !DILocation(line: 34, column: 1, scope: !37, atomGroup: 42, atomRank: 1)
!393 = distinct !DISubprogram(name: "fprintf", scope: !45, file: !45, line: 343, type: !394, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !396, keyInstructions: true)
!394 = !DISubroutineType(cc: DW_CC_nocall, types: !395)
!395 = !{!8, !43, !229, null}
!396 = !{!397, !398, !399, !400}
!397 = !DILocalVariable(name: "__stream", arg: 1, scope: !393, file: !45, line: 343, type: !43)
!398 = !DILocalVariable(name: "__format", arg: 2, scope: !393, file: !45, line: 343, type: !229)
!399 = !DILocalVariable(name: "__retval", scope: !393, file: !45, line: 345, type: !8)
!400 = !DILocalVariable(name: "__local_argv", scope: !393, file: !45, line: 346, type: !237)
!401 = distinct !DIAssignID()
!402 = !DILocation(line: 0, scope: !393)
!403 = !DILocation(line: 346, column: 3, scope: !393)
!404 = !DILocation(line: 346, column: 35, scope: !393)
!405 = !DILocation(line: 347, column: 52, scope: !393)
!406 = !DILocation(line: 347, column: 14, scope: !393, atomGroup: 1, atomRank: 2)
!407 = !DILocation(line: 348, column: 3, scope: !393)
!408 = !DILocation(line: 350, column: 1, scope: !393)
!409 = !DILocation(line: 349, column: 3, scope: !393, atomGroup: 3, atomRank: 1)
!410 = !DISubprogram(name: "__acrt_iob_func", scope: !45, file: !45, line: 80, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!411 = !DISubroutineType(types: !412)
!412 = !{!43, !18}
!413 = distinct !DIAssignID()
!414 = !DILocation(line: 0, scope: !90)
!415 = !DILocation(line: 37, column: 69, scope: !90)
!416 = !DILocation(line: 37, column: 107, scope: !90, atomGroup: 2, atomRank: 2)
!417 = !DILocation(line: 37, column: 100, scope: !90, atomGroup: 2, atomRank: 1)
!418 = !DILocation(line: 38, column: 6, scope: !419, atomGroup: 3, atomRank: 2)
!419 = distinct !DILexicalBlock(scope: !90, file: !3, line: 38, column: 5)
!420 = !DILocation(line: 38, column: 6, scope: !419, atomGroup: 3, atomRank: 1)
!421 = !DILocation(line: 38, column: 21, scope: !422)
!422 = distinct !DILexicalBlock(scope: !90, file: !3, line: 38, column: 21)
!423 = !DILocation(line: 38, column: 21, scope: !422, atomGroup: 5, atomRank: 2)
!424 = !DILocation(line: 38, column: 21, scope: !422, atomGroup: 5, atomRank: 1)
!425 = !DILocation(line: 38, column: 52, scope: !90, atomGroup: 7, atomRank: 2)
!426 = !DILocation(line: 38, column: 51, scope: !90, atomGroup: 7, atomRank: 1)
!427 = !DILocation(line: 38, column: 75, scope: !428, atomGroup: 8, atomRank: 2)
!428 = distinct !DILexicalBlock(scope: !90, file: !3, line: 38, column: 74)
!429 = !DILocation(line: 38, column: 74, scope: !428, atomGroup: 8, atomRank: 1)
!430 = !DILocation(line: 39, column: 6, scope: !431)
!431 = distinct !DILexicalBlock(scope: !90, file: !3, line: 39, column: 5)
!432 = !DILocation(line: 39, column: 6, scope: !431, atomGroup: 10, atomRank: 2)
!433 = !DILocation(line: 39, column: 5, scope: !431, atomGroup: 10, atomRank: 1)
!434 = !DILocation(line: 39, column: 54, scope: !435)
!435 = distinct !DILexicalBlock(scope: !431, file: !3, line: 39, column: 40)
!436 = !DILocation(line: 39, column: 41, scope: !435)
!437 = !DILocation(line: 39, column: 70, scope: !435, atomGroup: 11, atomRank: 1)
!438 = !DILocation(line: 39, column: 73, scope: !435, atomGroup: 12, atomRank: 1)
!439 = !DILocation(line: 40, column: 12, scope: !102, atomGroup: 13, atomRank: 1)
!440 = !DILocation(line: 43, column: 7, scope: !441)
!441 = distinct !DILexicalBlock(scope: !101, file: !3, line: 43, column: 6)
!442 = !DILocation(line: 43, column: 7, scope: !441, atomGroup: 14, atomRank: 2)
!443 = !DILocation(line: 43, column: 6, scope: !441, atomGroup: 14, atomRank: 1)
!444 = !DILocation(line: 43, column: 50, scope: !445)
!445 = distinct !DILexicalBlock(scope: !441, file: !3, line: 43, column: 36)
!446 = !DILocation(line: 43, column: 37, scope: !445)
!447 = !DILocation(line: 43, column: 66, scope: !445, atomGroup: 15, atomRank: 1)
!448 = !DILocation(line: 0, scope: !101)
!449 = !DILocation(line: 44, column: 25, scope: !450)
!450 = distinct !DILexicalBlock(scope: !451, file: !3, line: 44, column: 19)
!451 = distinct !DILexicalBlock(scope: !452, file: !3, line: 44, column: 3)
!452 = distinct !DILexicalBlock(scope: !101, file: !3, line: 44, column: 3)
!453 = !DILocation(line: 44, column: 25, scope: !450, atomGroup: 20, atomRank: 2)
!454 = !DILocation(line: 44, column: 39, scope: !455, atomGroup: 51, atomRank: 1)
!455 = distinct !DILexicalBlock(scope: !450, file: !3, line: 44, column: 19)
!456 = !DILocation(line: 44, column: 19, scope: !450, atomGroup: 52, atomRank: 1)
!457 = !DILocation(line: 44, column: 94, scope: !455)
!458 = !DILocation(line: 44, column: 101, scope: !455)
!459 = !DILocation(line: 44, column: 103, scope: !455)
!460 = !DILocation(line: 44, column: 126, scope: !455)
!461 = !DILocation(line: 44, column: 71, scope: !455)
!462 = !DILocation(line: 44, column: 54, scope: !455, atomGroup: 23, atomRank: 2)
!463 = !DILocation(line: 44, column: 39, scope: !455, atomGroup: 21, atomRank: 1)
!464 = !DILocation(line: 44, column: 19, scope: !450, atomGroup: 22, atomRank: 1)
!465 = distinct !{!465, !466, !467}
!466 = !DILocation(line: 44, column: 19, scope: !450)
!467 = !DILocation(line: 44, column: 154, scope: !450)
!468 = !DILocation(line: 44, column: 16, scope: !451, atomGroup: 25, atomRank: 2)
!469 = !DILocation(line: 44, column: 12, scope: !451, atomGroup: 18, atomRank: 1)
!470 = !DILocation(line: 44, column: 3, scope: !452, atomGroup: 19, atomRank: 1)
!471 = distinct !{!471, !472, !473}
!472 = !DILocation(line: 44, column: 3, scope: !452)
!473 = !DILocation(line: 44, column: 154, scope: !452)
!474 = !DILocation(line: 46, column: 9, scope: !90, atomGroup: 27, atomRank: 2)
!475 = !DILocation(line: 46, column: 2, scope: !90, atomGroup: 27, atomRank: 1)
!476 = !DILocation(line: 47, column: 1, scope: !90)
!477 = !DILocation(line: 47, column: 1, scope: !90, atomGroup: 28, atomRank: 1)
!478 = distinct !DISubprogram(name: "story_super_part", scope: !3, file: !3, line: 35, type: !479, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !481, keyInstructions: true)
!479 = !DISubroutineType(types: !480)
!480 = !{!8, !8, !19}
!481 = !{!482, !483, !484, !485, !489}
!482 = !DILocalVariable(name: "entry", arg: 1, scope: !478, file: !3, line: 35, type: !8)
!483 = !DILocalVariable(name: "out", arg: 2, scope: !478, file: !3, line: 35, type: !19)
!484 = !DILocalVariable(name: "f", scope: !478, file: !3, line: 35, type: !43)
!485 = !DILocalVariable(name: "offsets", scope: !478, file: !3, line: 35, type: !486)
!486 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 832, elements: !487)
!487 = !{!488}
!488 = !DISubrange(count: 26)
!489 = !DILocalVariable(name: "ok", scope: !478, file: !3, line: 35, type: !8)
!490 = distinct !DIAssignID()
!491 = distinct !DIAssignID()
!492 = !DILocation(line: 0, scope: !478)
!493 = !DILocation(line: 0, scope: !318, inlinedAt: !494)
!494 = distinct !DILocation(line: 35, column: 65, scope: !478)
!495 = !DILocation(line: 22, column: 41, scope: !318, inlinedAt: !494)
!496 = !DILocation(line: 22, column: 96, scope: !318, inlinedAt: !494)
!497 = !DILocation(line: 22, column: 53, scope: !318, inlinedAt: !494)
!498 = !DILocation(line: 22, column: 126, scope: !318, inlinedAt: !494, atomGroup: 2, atomRank: 2)
!499 = !DILocation(line: 22, column: 140, scope: !318, inlinedAt: !494)
!500 = !DILocation(line: 35, column: 88, scope: !478)
!501 = !DILocation(line: 35, column: 122, scope: !502, atomGroup: 3, atomRank: 2)
!502 = distinct !DILexicalBlock(scope: !478, file: !3, line: 35, column: 121)
!503 = !DILocation(line: 35, column: 121, scope: !502, atomGroup: 3, atomRank: 1)
!504 = !DILocation(line: 36, column: 5, scope: !505)
!505 = distinct !DILexicalBlock(scope: !478, file: !3, line: 36, column: 5)
!506 = !DILocation(line: 36, column: 26, scope: !505, atomGroup: 5, atomRank: 2)
!507 = !DILocation(line: 36, column: 30, scope: !505, atomGroup: 5, atomRank: 1)
!508 = !DILocation(line: 36, column: 32, scope: !505)
!509 = !DILocation(line: 36, column: 44, scope: !505)
!510 = !DILocation(line: 36, column: 43, scope: !505)
!511 = !DILocation(line: 36, column: 55, scope: !505, atomGroup: 6, atomRank: 2)
!512 = !DILocation(line: 36, column: 60, scope: !505, atomGroup: 6, atomRank: 1)
!513 = !DILocation(line: 36, column: 63, scope: !505)
!514 = !DILocation(line: 36, column: 63, scope: !505, atomGroup: 7, atomRank: 2)
!515 = !DILocation(line: 36, column: 85, scope: !505, atomGroup: 7, atomRank: 1)
!516 = !DILocation(line: 36, column: 87, scope: !505)
!517 = !DILocation(line: 36, column: 105, scope: !505, atomGroup: 8, atomRank: 2)
!518 = !DILocation(line: 36, column: 85, scope: !505, atomGroup: 8, atomRank: 1)
!519 = !DILocation(line: 36, column: 116, scope: !478)
!520 = !DILocation(line: 36, column: 126, scope: !478, atomGroup: 10, atomRank: 1)
!521 = !DILocation(line: 36, column: 136, scope: !478)
!522 = !DILocation(line: 36, column: 136, scope: !478, atomGroup: 11, atomRank: 1)
!523 = !DISubprogram(name: "memcpy", scope: !524, file: !524, line: 50, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!524 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!525 = !DISubroutineType(types: !526)
!526 = !{!61, !269, !527, !12}
!527 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !6)
!528 = !DISubprogram(name: "__mingw_vsnprintf", scope: !45, file: !45, line: 163, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{!8, !531, !12, !253, !532}
!531 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !49)
!532 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !533, line: 31, baseType: !534)
!533 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!534 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !533, line: 24, baseType: !237)
!535 = !DISubprogram(name: "__mingw_vfprintf", scope: !45, file: !45, line: 179, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!536 = !DISubroutineType(types: !537)
!537 = !{!8, !270, !253, !532}
