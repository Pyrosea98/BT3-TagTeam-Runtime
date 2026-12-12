; ModuleID = '/src/port/src/plat_songs.c'
source_filename = "/src/port/src/plat_songs.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { [512 x i8], i32, i32 }
%struct.SongAlias = type { [48 x i8], [192 x i8] }

@sDir = internal global [256 x i8] zeroinitializer, align 16, !dbg !0
@sDone = internal unnamed_addr global i1 false, align 4, !dbg !222
@.str = private unnamed_addr constant [6 x i8] c"songs\00", align 1, !dbg !10
@.str.1 = private unnamed_addr constant [10 x i8] c"BT3_SONGS\00", align 1, !dbg !17
@sMadeSeen = internal unnamed_addr global i32 0, align 4, !dbg !120
@gPortSongCount = dso_local local_unnamed_addr global i32 0, align 4, !dbg !91
@.str.2 = private unnamed_addr constant [30 x i8] c"bt3: songs: %d added from %s\0A\00", align 1, !dbg !22
@.str.3 = private unnamed_addr constant [54 x i8] c"bt3: songs: %d more converted from MP3, %d added now\0A\00", align 1, !dbg !27
@gPortSongNames = dso_local global [256 x [64 x i8]] zeroinitializer, align 16, !dbg !85
@.str.4 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !32
@gPortSongOffsets = dso_local local_unnamed_addr global [256 x i32] zeroinitializer, align 16, !dbg !93
@.str.5 = private unnamed_addr constant [20 x i8] c"%s/story-battle.txt\00", align 1, !dbg !37
@.str.6 = private unnamed_addr constant [2 x i8] c"r\00", align 1, !dbg !42
@sFiles = internal global [256 x [128 x i8]] zeroinitializer, align 16, !dbg !115
@.str.7 = private unnamed_addr constant [41 x i8] c"%s/tagteam-ui/history-prefight/%s-%s.adx\00", align 1, !dbg !47
@.str.8 = private unnamed_addr constant [6 x i8] c"title\00", align 1, !dbg !52
@.str.9 = private unnamed_addr constant [6 x i8] c"recap\00", align 1, !dbg !54
@.str.10 = private unnamed_addr constant [41 x i8] c"%s/tagteam-ui/history-prefight/%s-%d.adx\00", align 1, !dbg !56
@.str.11 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !58
@sStoryTrackCount = internal unnamed_addr global i32 0, align 4, !dbg !135
@sStoryTracks = internal global [160 x %struct.anon] zeroinitializer, align 16, !dbg !122
@.str.12 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !63
@sAliasCount = internal unnamed_addr global i32 0, align 4, !dbg !111
@sAliases = internal global [256 x %struct.SongAlias] zeroinitializer, align 16, !dbg !97
@.str.13 = private unnamed_addr constant [9 x i8] c"pak3us2/\00", align 1, !dbg !65
@.str.14 = private unnamed_addr constant [11 x i8] c"pzs3us2/%s\00", align 1, !dbg !70
@.str.15 = private unnamed_addr constant [17 x i8] c"pzs3us2/%d.bin%n\00", align 1, !dbg !75
@.str.16 = private unnamed_addr constant [13 x i8] c"BT3_TEST_BGM\00", align 1, !dbg !80
@.str.17 = private unnamed_addr constant [23 x i8] c"%s/beta8/iso-songs.tsv\00", align 1, !dbg !137
@.str.18 = private unnamed_addr constant [21 x i8] c"%s/pak3us2/%05ld.bin\00", align 1, !dbg !142
@.str.19 = private unnamed_addr constant [10 x i8] c"iso:%05ld\00", align 1, !dbg !147
@.str.20 = private unnamed_addr constant [17 x i8] c"pzs3us2/%05d.bin\00", align 1, !dbg !149
@.str.21 = private unnamed_addr constant [54 x i8] c"bt3: songs: %d unique ISO soundtrack tracks imported\0A\00", align 1, !dbg !151
@.str.22 = private unnamed_addr constant [13 x i8] c"%s/songs.txt\00", align 1, !dbg !153
@.str.23 = private unnamed_addr constant [9 x i8] c"%.*s.adx\00", align 1, !dbg !155
@.str.24 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !157
@collect.found = internal global [64 x [128 x i8]] zeroinitializer, align 16, !dbg !159
@.str.25 = private unnamed_addr constant [5 x i8] c".adx\00", align 1, !dbg !206
@.str.26 = private unnamed_addr constant [48 x i8] c"bt3: songs: more than %d added, %s is left out\0A\00", align 1, !dbg !211
@.str.27 = private unnamed_addr constant [75 x i8] c"bt3: songs: %s is left out: the folder and the name together are too long\0A\00", align 1, !dbg !213
@.str.28 = private unnamed_addr constant [9 x i8] c"BT3_DATA\00", align 1, !dbg !218
@.str.29 = private unnamed_addr constant [9 x i8] c"gamedata\00", align 1, !dbg !220

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef nonnull ptr @PortSongs_Dir() local_unnamed_addr #0 !dbg !231 {
  tail call void @PortSongs_Init() #7, !dbg !236
  ret ptr @sDir, !dbg !237
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortSongs_Init() local_unnamed_addr #0 !dbg !238 {
  %1 = alloca [512 x i8], align 16, !DIAssignID !239
    #dbg_assign(i1 poison, !240, !DIExpression(), !239, ptr %1, !DIExpression(), !258)
  %2 = alloca [256 x i8], align 16, !DIAssignID !260
    #dbg_assign(i1 poison, !243, !DIExpression(), !260, ptr %2, !DIExpression(), !258)
  %3 = alloca ptr, align 8, !DIAssignID !261
    #dbg_assign(i1 poison, !247, !DIExpression(), !261, ptr %3, !DIExpression(), !262)
  %4 = alloca [20 x i8], align 16, !DIAssignID !263
    #dbg_assign(i1 poison, !252, !DIExpression(), !263, ptr %4, !DIExpression(), !262)
  %5 = alloca [192 x i8], align 16, !DIAssignID !264
  %6 = load i1, ptr @sDone, align 4, !dbg !265
  br i1 %6, label %120, label %7, !dbg !267

7:                                                ; preds = %0
  store i1 true, ptr @sDone, align 4, !dbg !268
    #dbg_assign(i1 poison, !257, !DIExpression(), !264, ptr %5, !DIExpression(), !262)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !269
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !269
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.28) #9, !dbg !270
    #dbg_value(ptr %8, !273, !DIExpression(), !275)
  %9 = icmp eq ptr %8, null, !dbg !276
  %10 = select i1 %9, ptr @.str.29, ptr %8, !dbg !277
    #dbg_value(ptr %10, !245, !DIExpression(), !258)
  %11 = load i32, ptr @gPortSongCount, align 4, !dbg !278
    #dbg_value(i32 %11, !246, !DIExpression(), !258)
  %12 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 noundef 512, ptr noundef @.str.17, ptr noundef nonnull %10) #7, !dbg !279
  %13 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.6) #9, !dbg !280
    #dbg_value(ptr %13, !244, !DIExpression(), !258)
  %14 = icmp eq ptr %13, null, !dbg !281
  br i1 %14, label %110, label %15, !dbg !283

15:                                               ; preds = %7
  %16 = call ptr @fgets(ptr noundef nonnull %2, i32 noundef 256, ptr noundef nonnull %13) #9, !dbg !284
  %17 = icmp ne ptr %16, null, !dbg !285
  %18 = load i32, ptr @gPortSongCount, align 4, !dbg !286
  %19 = icmp slt i32 %18, 256, !dbg !286
  %20 = select i1 %17, i1 %19, i1 false, !dbg !286
  br i1 %20, label %21, label %102, !dbg !287

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 1
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 7
  br label %24, !dbg !287

24:                                               ; preds = %96, %21
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !288
  %25 = call i32 @strtol(ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef 10) #9, !dbg !289
    #dbg_value(i32 %25, !250, !DIExpression(), !262)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !290
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !291
  %26 = load ptr, ptr %3, align 8, !dbg !292
  %27 = icmp eq ptr %26, %2, !dbg !294
  br i1 %27, label %96, label %28, !dbg !295

28:                                               ; preds = %24
  %29 = load i8, ptr %26, align 1, !dbg !296
  %30 = icmp ne i8 %29, 9, !dbg !297
  %31 = add i32 %25, -65495, !dbg !298
  %32 = icmp ult i32 %31, -294, !dbg !298
  %33 = select i1 %30, i1 true, i1 %32, !dbg !298
  br i1 %33, label %96, label %34, !dbg !298

34:                                               ; preds = %28, %38
  %35 = phi ptr [ %36, %38 ], [ %26, %28 ]
    #dbg_value(ptr %36, !299, !DIExpression(), !305)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 1, !dbg !307
  %37 = load i8, ptr %36, align 1, !dbg !307
  switch i8 %37, label %39 [
    i8 32, label %38
    i8 9, label %38
  ], !dbg !308

38:                                               ; preds = %34, %34
  br label %34, !dbg !307

39:                                               ; preds = %34
  %40 = call i64 @strlen(ptr noundef nonnull %36) #9, !dbg !309
    #dbg_value(!DIArgList(ptr %36, i64 %40), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !305)
  %41 = icmp eq i64 %40, 0, !dbg !310
  br i1 %41, label %51, label %42, !dbg !311

42:                                               ; preds = %39
  %43 = add nsw i64 %40, 1, !dbg !312
    #dbg_value(!DIArgList(ptr %35, i64 %43), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !305)
  br label %44, !dbg !313

44:                                               ; preds = %49, %42
  %45 = phi i64 [ %46, %49 ], [ %43, %42 ]
    #dbg_value(!DIArgList(ptr %35, i64 %45), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !305)
  %46 = add nsw i64 %45, -1, !dbg !314
  %47 = getelementptr inbounds i8, ptr %35, i64 %46, !dbg !314
  %48 = load i8, ptr %47, align 1, !dbg !314
  switch i8 %48, label %51 [
    i8 32, label %49
    i8 9, label %49
    i8 13, label %49
    i8 10, label %49
  ], !dbg !315

49:                                               ; preds = %44, %44, %44, %44
    #dbg_value(ptr %47, !304, !DIExpression(), !305)
  store i8 0, ptr %47, align 1, !dbg !316
  %50 = icmp sgt i64 %45, 2, !dbg !318
  br i1 %50, label %44, label %51, !dbg !319, !llvm.loop !320

51:                                               ; preds = %49, %44, %39
    #dbg_value(ptr %36, !249, !DIExpression(), !262)
  %52 = load i8, ptr %36, align 1, !dbg !322
  %53 = icmp eq i8 %52, 0, !dbg !324
  br i1 %53, label %96, label %54, !dbg !325

54:                                               ; preds = %51
  %55 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %5, i64 noundef 192, ptr noundef @.str.18, ptr noundef nonnull %10, i32 noundef %25) #7, !dbg !326
  %56 = icmp sgt i32 %55, 191, !dbg !328
  br i1 %56, label %96, label %57, !dbg !329

57:                                               ; preds = %54
  %58 = call ptr @fopen(ptr noundef nonnull %5, ptr noundef nonnull @.str.11) #9, !dbg !330
    #dbg_value(ptr %58, !255, !DIExpression(), !262)
  %59 = icmp eq ptr %58, null, !dbg !331
  br i1 %59, label %96, label %60, !dbg !333

60:                                               ; preds = %57
  %61 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 20, ptr noundef nonnull %58) #9, !dbg !334
    #dbg_value(i64 %61, !256, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !262)
  %62 = call i32 @fclose(ptr noundef nonnull %58) #9, !dbg !335
  %63 = and i64 %61, 4294967295, !dbg !336
  %64 = icmp ne i64 %63, 20, !dbg !336
  %65 = load i8, ptr %4, align 16
  %66 = icmp ne i8 %65, -128
  %67 = select i1 %64, i1 true, i1 %66, !dbg !338
  %68 = load i8, ptr %22, align 1
  %69 = icmp ne i8 %68, 0
  %70 = select i1 %67, i1 true, i1 %69, !dbg !338
  %71 = load i8, ptr %23, align 1
  %72 = icmp ne i8 %71, 2
  %73 = select i1 %70, i1 true, i1 %72, !dbg !338
  br i1 %73, label %96, label %74, !dbg !338

74:                                               ; preds = %60
  %75 = load i32, ptr @gPortSongCount, align 4, !dbg !339
  %76 = add nsw i32 %75, 1, !dbg !340
  store i32 %76, ptr @gPortSongCount, align 4, !dbg !341
    #dbg_value(i32 %75, !256, !DIExpression(), !262)
  %77 = sext i32 %75 to i64, !dbg !342
  %78 = getelementptr inbounds [128 x i8], ptr @sFiles, i64 %77, !dbg !342
  %79 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %78, i64 noundef 128, ptr noundef @.str.19, i32 noundef %25) #7, !dbg !343
  %80 = add nsw i32 %75, 26, !dbg !344
  %81 = getelementptr inbounds i32, ptr @gPortSongOffsets, i64 %77, !dbg !345
  store i32 %80, ptr %81, align 4, !dbg !346
  %82 = getelementptr inbounds [64 x i8], ptr @gPortSongNames, i64 %77, !dbg !347
  %83 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %82, i64 noundef 64, ptr noundef @.str.12, ptr noundef nonnull %36) #7, !dbg !348
  %84 = load i32, ptr @sAliasCount, align 4, !dbg !349
  %85 = sext i32 %84 to i64, !dbg !350
  %86 = getelementptr inbounds %struct.SongAlias, ptr @sAliases, i64 %85, !dbg !350
  %87 = add nsw i32 %75, 73000, !dbg !351
  %88 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %86, i64 noundef 48, ptr noundef @.str.20, i32 noundef %87) #7, !dbg !352
  %89 = load i32, ptr @sAliasCount, align 4, !dbg !353
  %90 = sext i32 %89 to i64, !dbg !354
  %91 = getelementptr inbounds %struct.SongAlias, ptr @sAliases, i64 %90, !dbg !354
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 48, !dbg !355
  %93 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %92, i64 noundef 192, ptr noundef @.str.12, ptr noundef nonnull %5) #7, !dbg !356
  %94 = load i32, ptr @sAliasCount, align 4, !dbg !357
  %95 = add nsw i32 %94, 1, !dbg !358
  store i32 %95, ptr @sAliasCount, align 4, !dbg !359
  br label %96, !dbg !360

96:                                               ; preds = %74, %60, %57, %54, %51, %28, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !360
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !360
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !360
  %97 = call ptr @fgets(ptr noundef nonnull %2, i32 noundef 256, ptr noundef nonnull %13) #9, !dbg !284
  %98 = icmp ne ptr %97, null, !dbg !361
  %99 = load i32, ptr @gPortSongCount, align 4, !dbg !362
  %100 = icmp slt i32 %99, 256, !dbg !362
  %101 = select i1 %98, i1 %100, i1 false, !dbg !362
  br i1 %101, label %24, label %102, !dbg !363

102:                                              ; preds = %96, %15
  %103 = call i32 @fclose(ptr noundef nonnull %13) #9, !dbg !364
  %104 = load i32, ptr @gPortSongCount, align 4, !dbg !365
  %105 = icmp sgt i32 %104, %11, !dbg !367
  br i1 %105, label %106, label %110, !dbg !368

106:                                              ; preds = %102
  %107 = call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !369
  %108 = load i32, ptr @gPortSongCount, align 4, !dbg !370
  %109 = sub nsw i32 %108, %11, !dbg !371
  call void (ptr, ptr, ...) @fprintf(ptr noundef %107, ptr noundef @.str.21, i32 noundef %109) #7, !dbg !372
  br label %110, !dbg !372

110:                                              ; preds = %7, %102, %106
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !373
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !373
  %111 = call i32 @PortExtras_Dir(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull @sDir, i32 noundef 256) #9, !dbg !374
  %112 = icmp eq i32 %111, 0, !dbg !376
  br i1 %112, label %120, label %113, !dbg !377

113:                                              ; preds = %110
  call void @PortSongs_Mp3Start(ptr noundef nonnull @sDir) #9, !dbg !378
  %114 = call i32 @PortSongs_Mp3Made() #9, !dbg !379
  store i32 %114, ptr @sMadeSeen, align 4, !dbg !380
  call fastcc void @collect() #7, !dbg !381
  %115 = load i32, ptr @gPortSongCount, align 4, !dbg !382
  %116 = icmp sgt i32 %115, 0, !dbg !384
  br i1 %116, label %117, label %120, !dbg !385

117:                                              ; preds = %113
  %118 = call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !386
  %119 = load i32, ptr @gPortSongCount, align 4, !dbg !388
  call void (ptr, ptr, ...) @fprintf(ptr noundef %118, ptr noundef @.str.2, i32 noundef %119, ptr noundef nonnull @sDir) #7, !dbg !389
  br label %120, !dbg !390

120:                                              ; preds = %110, %0, %117, %113
  ret void, !dbg !391
}

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local i32 @PortExtras_Dir(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @PortSongs_Mp3Start(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local i32 @PortSongs_Mp3Made() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @collect() unnamed_addr #0 !dbg !161 {
  %1 = alloca [512 x i8], align 16, !DIAssignID !401
    #dbg_assign(i1 poison, !165, !DIExpression(), !401, ptr %1, !DIExpression(), !402)
  %2 = alloca [256 x i8], align 16, !DIAssignID !403
    #dbg_assign(i1 poison, !166, !DIExpression(), !403, ptr %2, !DIExpression(), !402)
  %3 = alloca [160 x i8], align 16, !DIAssignID !404
    #dbg_assign(i1 poison, !187, !DIExpression(), !404, ptr %3, !DIExpression(), !405)
  %4 = alloca [64 x i8], align 16, !DIAssignID !406
    #dbg_assign(i1 poison, !198, !DIExpression(), !406, ptr %4, !DIExpression(), !407)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !408
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !409
  %5 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 noundef 512, ptr noundef @.str.22, ptr noundef nonnull @sDir) #7, !dbg !410
  %6 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.11) #9, !dbg !411
    #dbg_value(ptr %6, !168, !DIExpression(), !402)
  %7 = icmp eq ptr %6, null
  br i1 %7, label %91, label %8, !dbg !412

8:                                                ; preds = %0
  %9 = call ptr @fgets(ptr noundef nonnull %2, i32 noundef 256, ptr noundef nonnull %6) #9, !dbg !413
  %10 = icmp eq ptr %9, null, !dbg !414
  br i1 %10, label %89, label %11, !dbg !415

11:                                               ; preds = %8, %86
  %12 = load i8, ptr %2, align 16, !dbg !416
  switch i8 %12, label %13 [
    i8 35, label %86
    i8 13, label %86
    i8 10, label %86
    i8 0, label %86
  ], !dbg !418

13:                                               ; preds = %11
  %14 = call ptr @strchr(ptr noundef nonnull %2, i32 noundef 124) #9, !dbg !419
    #dbg_value(ptr %14, !183, !DIExpression(), !420)
  %15 = icmp eq ptr %14, null, !dbg !421
  br i1 %15, label %86, label %16, !dbg !423

16:                                               ; preds = %13
  store i8 0, ptr %14, align 1, !dbg !424
    #dbg_value(ptr %2, !299, !DIExpression(), !425)
  br label %17, !dbg !427

17:                                               ; preds = %20, %16
  %18 = phi ptr [ %2, %16 ], [ %21, %20 ]
    #dbg_value(ptr %18, !299, !DIExpression(), !425)
  %19 = load i8, ptr %18, align 1, !dbg !428
  switch i8 %19, label %22 [
    i8 32, label %20
    i8 9, label %20
  ], !dbg !429

20:                                               ; preds = %17, %17
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !430
    #dbg_value(ptr %21, !299, !DIExpression(), !425)
  br label %17, !dbg !427, !llvm.loop !432

22:                                               ; preds = %17
  %23 = call i64 @strlen(ptr noundef nonnull %18) #9, !dbg !434
    #dbg_value(!DIArgList(ptr %18, i64 %23), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !425)
  %24 = icmp eq i64 %23, 0, !dbg !435
  br i1 %24, label %33, label %25, !dbg !436

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i8, ptr %18, i64 %23, !dbg !437
    #dbg_value(ptr %26, !304, !DIExpression(), !425)
  br label %27, !dbg !438

27:                                               ; preds = %31, %25
  %28 = phi ptr [ %29, %31 ], [ %26, %25 ]
    #dbg_value(ptr %28, !304, !DIExpression(), !425)
  %29 = getelementptr inbounds i8, ptr %28, i64 -1, !dbg !439
  %30 = load i8, ptr %29, align 1, !dbg !439
  switch i8 %30, label %33 [
    i8 32, label %31
    i8 9, label %31
    i8 13, label %31
    i8 10, label %31
  ], !dbg !440

31:                                               ; preds = %27, %27, %27, %27
    #dbg_value(ptr %29, !304, !DIExpression(), !425)
  store i8 0, ptr %29, align 1, !dbg !441
  %32 = icmp ugt ptr %29, %18, !dbg !442
  br i1 %32, label %27, label %33, !dbg !443, !llvm.loop !444

33:                                               ; preds = %27, %31, %22
    #dbg_value(ptr %18, !185, !DIExpression(), !405)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !446
  %34 = call i64 @strlen(ptr noundef nonnull %18) #9, !dbg !447
    #dbg_value(i64 %34, !189, !DIExpression(), !405)
  %35 = add i64 %34, -5, !dbg !448
  %36 = icmp ult i64 %35, 155, !dbg !448
  br i1 %36, label %37, label %65, !dbg !448

37:                                               ; preds = %33
  %38 = add nsw i64 %34, -4, !dbg !449
  %39 = getelementptr inbounds nuw i8, ptr %18, i64 %38, !dbg !450
  %40 = load i8, ptr %39, align 1, !dbg !450
  %41 = icmp eq i8 %40, 46, !dbg !451
  br i1 %41, label %42, label %65, !dbg !452

42:                                               ; preds = %37
  %43 = getelementptr i8, ptr %18, i64 %34, !dbg !453
  %44 = getelementptr i8, ptr %43, i64 -3, !dbg !453
  %45 = load i8, ptr %44, align 1, !dbg !453
  %46 = and i8 %45, -33, !dbg !454
  %47 = icmp eq i8 %46, 77, !dbg !454
  br i1 %47, label %48, label %65, !dbg !455

48:                                               ; preds = %42
  %49 = getelementptr i8, ptr %43, i64 -2, !dbg !456
  %50 = load i8, ptr %49, align 1, !dbg !456
  %51 = and i8 %50, -33, !dbg !457
  %52 = icmp eq i8 %51, 80, !dbg !457
  br i1 %52, label %53, label %65, !dbg !458

53:                                               ; preds = %48
  %54 = getelementptr i8, ptr %43, i64 -1, !dbg !459
  %55 = load i8, ptr %54, align 1, !dbg !459
  %56 = icmp eq i8 %55, 51, !dbg !460
  br i1 %56, label %57, label %65, !dbg !461

57:                                               ; preds = %53
  %58 = trunc nuw nsw i64 %38 to i32, !dbg !462
  %59 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 160, ptr noundef @.str.23, i32 noundef %58, ptr noundef nonnull %18) #7, !dbg !463
  %60 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 noundef 512, ptr noundef @.str.24, ptr noundef nonnull @sDir, ptr noundef nonnull %3) #7, !dbg !464
  %61 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.11) #9, !dbg !465
    #dbg_value(ptr %61, !192, !DIExpression(), !467)
  %62 = icmp eq ptr %61, null, !dbg !468
  br i1 %62, label %85, label %63, !dbg !469

63:                                               ; preds = %57
  %64 = call i32 @fclose(ptr noundef nonnull %61) #9, !dbg !470
    #dbg_value(ptr %3, !185, !DIExpression(), !405)
  br label %65

65:                                               ; preds = %63, %53, %48, %42, %37, %33
  %66 = phi ptr [ %3, %63 ], [ %18, %53 ], [ %18, %48 ], [ %18, %42 ], [ %18, %37 ], [ %18, %33 ], !dbg !471
    #dbg_value(ptr %66, !185, !DIExpression(), !405)
    #dbg_value(ptr %14, !299, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !472)
  br label %67, !dbg !474

67:                                               ; preds = %71, %65
  %68 = phi ptr [ %14, %65 ], [ %69, %71 ]
    #dbg_value(ptr %69, !299, !DIExpression(), !472)
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 1, !dbg !475
  %70 = load i8, ptr %69, align 1, !dbg !475
  switch i8 %70, label %72 [
    i8 32, label %71
    i8 9, label %71
  ], !dbg !476

71:                                               ; preds = %67, %67
  br label %67, !dbg !475

72:                                               ; preds = %67
  %73 = call i64 @strlen(ptr noundef nonnull %69) #9, !dbg !477
    #dbg_value(!DIArgList(ptr %69, i64 %73), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !472)
  %74 = icmp eq i64 %73, 0, !dbg !478
  br i1 %74, label %84, label %75, !dbg !479

75:                                               ; preds = %72
  %76 = add nsw i64 %73, 1, !dbg !480
    #dbg_value(!DIArgList(ptr %68, i64 %76), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !472)
  br label %77, !dbg !481

77:                                               ; preds = %82, %75
  %78 = phi i64 [ %79, %82 ], [ %76, %75 ]
    #dbg_value(!DIArgList(ptr %68, i64 %78), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !472)
  %79 = add nsw i64 %78, -1, !dbg !482
  %80 = getelementptr inbounds i8, ptr %68, i64 %79, !dbg !482
  %81 = load i8, ptr %80, align 1, !dbg !482
  switch i8 %81, label %84 [
    i8 32, label %82
    i8 9, label %82
    i8 13, label %82
    i8 10, label %82
  ], !dbg !483

82:                                               ; preds = %77, %77, %77, %77
    #dbg_value(ptr %80, !304, !DIExpression(), !472)
  store i8 0, ptr %80, align 1, !dbg !484
  %83 = icmp sgt i64 %78, 2, !dbg !485
  br i1 %83, label %77, label %84, !dbg !486, !llvm.loop !487

84:                                               ; preds = %77, %82, %72
  call fastcc void @add_song(ptr noundef nonnull %66, ptr noundef nonnull %69) #7, !dbg !489
  br label %85, !dbg !490

85:                                               ; preds = %57, %84
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !490
  br label %86

86:                                               ; preds = %13, %11, %11, %11, %11, %85
  %87 = call ptr @fgets(ptr noundef nonnull %2, i32 noundef 256, ptr noundef nonnull %6) #9, !dbg !413
  %88 = icmp eq ptr %87, null, !dbg !414
  br i1 %88, label %89, label %11, !dbg !491

89:                                               ; preds = %86, %8
  %90 = call i32 @fclose(ptr noundef nonnull %6) #9, !dbg !492
  br label %91, !dbg !495

91:                                               ; preds = %0, %89
  %92 = call i32 @PortExtras_Scan(ptr noundef nonnull @sDir, ptr noundef nonnull @.str.25, ptr noundef nonnull @collect.found, i32 noundef 64) #9, !dbg !496
    #dbg_value(i32 %92, !195, !DIExpression(), !497)
    #dbg_value(i32 0, !197, !DIExpression(), !497)
  %93 = icmp sgt i32 %92, 0, !dbg !498
  br i1 %93, label %94, label %101, !dbg !499

94:                                               ; preds = %91
  %95 = zext nneg i32 %92 to i64, !dbg !500
  br label %96, !dbg !501

96:                                               ; preds = %94, %96
  %97 = phi i64 [ 0, %94 ], [ %99, %96 ]
    #dbg_value(i64 %97, !197, !DIExpression(), !497)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !502
  %98 = getelementptr inbounds nuw [128 x i8], ptr @collect.found, i64 %97, !dbg !503
  call void @PortExtras_NameFromFile(ptr noundef nonnull %98, ptr noundef nonnull %4, i32 noundef 64) #9, !dbg !504
  call fastcc void @add_song(ptr noundef nonnull %98, ptr noundef nonnull %4) #7, !dbg !505
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !506
  %99 = add nuw nsw i64 %97, 1, !dbg !507
    #dbg_value(i64 %99, !197, !DIExpression(), !497)
  %100 = icmp eq i64 %99, %95, !dbg !500
  br i1 %100, label %101, label %96, !dbg !508, !llvm.loop !509

101:                                              ; preds = %96, %91
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !511
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !511
  ret void, !dbg !512
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #2 !dbg !513 {
  %3 = alloca ptr, align 8, !DIAssignID !522
    #dbg_assign(i1 poison, !520, !DIExpression(), !522, ptr %3, !DIExpression(), !523)
    #dbg_value(ptr %0, !517, !DIExpression(), !523)
    #dbg_value(ptr %1, !518, !DIExpression(), !523)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !524
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !525
  %4 = load ptr, ptr %3, align 8, !dbg !526
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #9, !dbg !527
    #dbg_value(i32 %5, !519, !DIExpression(), !523)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !528
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !529
  ret void, !dbg !530
}

; Function Attrs: noimplicitfloat
declare !dbg !531 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PortSongs_Refresh() local_unnamed_addr #0 !dbg !534 {
  %1 = load i32, ptr @gPortSongCount, align 4, !dbg !538
    #dbg_value(i32 %1, !537, !DIExpression(), !539)
  %2 = load i1, ptr @sDone, align 4, !dbg !540
  %3 = load i8, ptr @sDir, align 16
  %4 = icmp ne i8 %3, 0
  %5 = select i1 %2, i1 %4, i1 false, !dbg !542
  br i1 %5, label %6, label %20, !dbg !542

6:                                                ; preds = %0
  %7 = tail call i32 @Port_NetSession() #9, !dbg !543
  %8 = icmp eq i32 %7, 0, !dbg !544
  br i1 %8, label %9, label %20, !dbg !545

9:                                                ; preds = %6
  %10 = tail call i32 @PortSongs_Mp3Made() #9, !dbg !546
    #dbg_value(i32 %10, !536, !DIExpression(), !539)
  %11 = load i32, ptr @sMadeSeen, align 4, !dbg !547
  %12 = icmp eq i32 %10, %11, !dbg !549
  br i1 %12, label %20, label %13, !dbg !550

13:                                               ; preds = %9
  store i32 %10, ptr @sMadeSeen, align 4, !dbg !551
  tail call fastcc void @collect() #7, !dbg !552
  %14 = load i32, ptr @gPortSongCount, align 4, !dbg !553
  %15 = icmp sgt i32 %14, %1, !dbg !555
  br i1 %15, label %16, label %20, !dbg !556

16:                                               ; preds = %13
  %17 = tail call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !557
  %18 = load i32, ptr @gPortSongCount, align 4, !dbg !559
  %19 = sub nsw i32 %18, %1, !dbg !560
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %17, ptr noundef @.str.3, i32 noundef %19, i32 noundef %18) #7, !dbg !561
  br label %20, !dbg !562

20:                                               ; preds = %13, %16, %9, %0, %6
  ret void, !dbg !563
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local i32 @Port_NetSession() local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @PortSongs_Name(i32 noundef %0) local_unnamed_addr #4 !dbg !565 {
    #dbg_value(i32 %0, !569, !DIExpression(), !570)
  %2 = icmp sgt i32 %0, -1, !dbg !571
  %3 = load i32, ptr @gPortSongCount, align 4
  %4 = icmp slt i32 %0, %3
  %5 = select i1 %2, i1 %4, i1 false, !dbg !572
  %6 = zext nneg i32 %0 to i64, !dbg !572
  %7 = getelementptr inbounds nuw [64 x i8], ptr @gPortSongNames, i64 %6, !dbg !572
  %8 = select i1 %5, ptr %7, ptr @.str.4, !dbg !572
  ret ptr %8, !dbg !573
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @PortSongs_Count() local_unnamed_addr #4 !dbg !574 {
  %1 = load i32, ptr @gPortSongCount, align 4, !dbg !575
  ret i32 %1, !dbg !576
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @PortSongs_Offset(i32 noundef %0) local_unnamed_addr #4 !dbg !577 {
    #dbg_value(i32 %0, !581, !DIExpression(), !582)
  %2 = icmp sgt i32 %0, -1, !dbg !583
  %3 = load i32, ptr @gPortSongCount, align 4
  %4 = icmp slt i32 %0, %3
  %5 = select i1 %2, i1 %4, i1 false, !dbg !585
  br i1 %5, label %6, label %10, !dbg !585

6:                                                ; preds = %1
  %7 = zext nneg i32 %0 to i64, !dbg !586
  %8 = getelementptr inbounds nuw i32, ptr @gPortSongOffsets, i64 %7, !dbg !586
  %9 = load i32, ptr %8, align 4, !dbg !587
  br label %10, !dbg !588

10:                                               ; preds = %1, %6
  %11 = phi i32 [ %9, %6 ], [ 0, %1 ], !dbg !582
  ret i32 %11, !dbg !589
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortSongs_StoryBattleBgm(ptr noundef %0) local_unnamed_addr #0 !dbg !590 {
  %2 = alloca [512 x i8], align 16, !DIAssignID !601
    #dbg_assign(i1 poison, !595, !DIExpression(), !601, ptr %2, !DIExpression(), !602)
  %3 = alloca [256 x i8], align 16, !DIAssignID !603
    #dbg_assign(i1 poison, !596, !DIExpression(), !603, ptr %3, !DIExpression(), !602)
    #dbg_value(ptr %0, !594, !DIExpression(), !602)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !604
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !604
  %4 = icmp eq ptr %0, null, !dbg !605
  br i1 %4, label %80, label %5, !dbg !607

5:                                                ; preds = %1
  %6 = load i8, ptr %0, align 1, !dbg !608
  %7 = icmp eq i8 %6, 0, !dbg !609
  br i1 %7, label %80, label %8, !dbg !610

8:                                                ; preds = %5
  tail call void @PortSongs_Init() #7, !dbg !611
  %9 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %2, i64 noundef 512, ptr noundef @.str.5, ptr noundef nonnull @sDir) #7, !dbg !612
  %10 = call ptr @fopen(ptr noundef nonnull %2, ptr noundef nonnull @.str.6) #9, !dbg !613
    #dbg_value(ptr %10, !597, !DIExpression(), !602)
  %11 = icmp eq ptr %10, null, !dbg !614
  br i1 %11, label %80, label %12, !dbg !616

12:                                               ; preds = %8
  %13 = call ptr @fgets(ptr noundef nonnull %3, i32 noundef 256, ptr noundef nonnull %10) #9, !dbg !617
  %14 = icmp eq ptr %13, null, !dbg !618
  br i1 %14, label %78, label %15, !dbg !619

15:                                               ; preds = %12, %75
  %16 = load i8, ptr %3, align 16, !dbg !620
  %17 = icmp eq i8 %16, 35, !dbg !622
  br i1 %17, label %75, label %18, !dbg !623

18:                                               ; preds = %15
  %19 = call ptr @strchr(ptr noundef nonnull %3, i32 noundef 124) #9, !dbg !624
    #dbg_value(ptr %19, !599, !DIExpression(), !625)
  %20 = icmp eq ptr %19, null, !dbg !626
  br i1 %20, label %75, label %21, !dbg !628

21:                                               ; preds = %18
    #dbg_value(ptr %19, !599, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !625)
  store i8 0, ptr %19, align 1, !dbg !629
    #dbg_value(ptr %3, !299, !DIExpression(), !630)
  br label %22, !dbg !633

22:                                               ; preds = %25, %21
  %23 = phi ptr [ %3, %21 ], [ %26, %25 ]
    #dbg_value(ptr %23, !299, !DIExpression(), !630)
  %24 = load i8, ptr %23, align 1, !dbg !634
  switch i8 %24, label %27 [
    i8 32, label %25
    i8 9, label %25
  ], !dbg !635

25:                                               ; preds = %22, %22
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 1, !dbg !636
    #dbg_value(ptr %26, !299, !DIExpression(), !630)
  br label %22, !dbg !633, !llvm.loop !637

27:                                               ; preds = %22
  %28 = call i64 @strlen(ptr noundef nonnull %23) #9, !dbg !639
    #dbg_value(!DIArgList(ptr %23, i64 %28), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !630)
  %29 = icmp eq i64 %28, 0, !dbg !640
  br i1 %29, label %38, label %30, !dbg !641

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 %28, !dbg !642
    #dbg_value(ptr %31, !304, !DIExpression(), !630)
  br label %32, !dbg !643

32:                                               ; preds = %36, %30
  %33 = phi ptr [ %34, %36 ], [ %31, %30 ]
    #dbg_value(ptr %33, !304, !DIExpression(), !630)
  %34 = getelementptr inbounds i8, ptr %33, i64 -1, !dbg !644
  %35 = load i8, ptr %34, align 1, !dbg !644
  switch i8 %35, label %38 [
    i8 32, label %36
    i8 9, label %36
    i8 13, label %36
    i8 10, label %36
  ], !dbg !645

36:                                               ; preds = %32, %32, %32, %32
    #dbg_value(ptr %34, !304, !DIExpression(), !630)
  store i8 0, ptr %34, align 1, !dbg !646
  %37 = icmp ugt ptr %34, %23, !dbg !647
  br i1 %37, label %32, label %38, !dbg !648, !llvm.loop !649

38:                                               ; preds = %32, %36, %27
  %39 = call i32 @strcmp(ptr noundef nonnull %23, ptr noundef nonnull %0) #9, !dbg !651
  %40 = icmp eq i32 %39, 0, !dbg !652
  br i1 %40, label %41, label %75, !dbg !653

41:                                               ; preds = %38, %45
  %42 = phi ptr [ %43, %45 ], [ %19, %38 ]
    #dbg_value(ptr %43, !299, !DIExpression(), !654)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 1, !dbg !656
  %44 = load i8, ptr %43, align 1, !dbg !656
  switch i8 %44, label %46 [
    i8 32, label %45
    i8 9, label %45
  ], !dbg !657

45:                                               ; preds = %41, %41
  br label %41, !dbg !656

46:                                               ; preds = %41
  %47 = call i64 @strlen(ptr noundef nonnull %43) #9, !dbg !658
    #dbg_value(!DIArgList(ptr %43, i64 %47), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !654)
  %48 = icmp eq i64 %47, 0, !dbg !659
  br i1 %48, label %58, label %49, !dbg !660

49:                                               ; preds = %46
  %50 = add nsw i64 %47, 1, !dbg !661
    #dbg_value(!DIArgList(ptr %42, i64 %50), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !654)
  br label %51, !dbg !662

51:                                               ; preds = %56, %49
  %52 = phi i64 [ %53, %56 ], [ %50, %49 ]
    #dbg_value(!DIArgList(ptr %42, i64 %52), !304, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !654)
  %53 = add nsw i64 %52, -1, !dbg !663
  %54 = getelementptr inbounds i8, ptr %42, i64 %53, !dbg !663
  %55 = load i8, ptr %54, align 1, !dbg !663
  switch i8 %55, label %58 [
    i8 32, label %56
    i8 9, label %56
    i8 13, label %56
    i8 10, label %56
  ], !dbg !664

56:                                               ; preds = %51, %51, %51, %51
    #dbg_value(ptr %54, !304, !DIExpression(), !654)
  store i8 0, ptr %54, align 1, !dbg !665
  %57 = icmp sgt i64 %52, 2, !dbg !666
  br i1 %57, label %51, label %58, !dbg !667, !llvm.loop !668

58:                                               ; preds = %51, %56, %46
    #dbg_value(ptr %43, !599, !DIExpression(), !625)
    #dbg_value(i32 0, !598, !DIExpression(), !602)
  %59 = load i32, ptr @gPortSongCount, align 4, !dbg !670
  %60 = icmp sgt i32 %59, 0, !dbg !673
  br i1 %60, label %66, label %75, !dbg !674

61:                                               ; preds = %66
  %62 = add nuw nsw i64 %67, 1, !dbg !675
    #dbg_value(i32 poison, !598, !DIExpression(), !602)
  %63 = load i32, ptr @gPortSongCount, align 4, !dbg !670
  %64 = sext i32 %63 to i64, !dbg !676
  %65 = icmp slt i64 %62, %64, !dbg !676
  br i1 %65, label %66, label %75, !dbg !677, !llvm.loop !678

66:                                               ; preds = %58, %61
  %67 = phi i64 [ %62, %61 ], [ 0, %58 ]
    #dbg_value(i64 %67, !598, !DIExpression(), !602)
  %68 = getelementptr inbounds nuw [128 x i8], ptr @sFiles, i64 %67, !dbg !681
  %69 = call i32 @strcmp(ptr noundef nonnull %68, ptr noundef nonnull %43) #9, !dbg !683
  %70 = icmp eq i32 %69, 0, !dbg !684
    #dbg_value(i64 %67, !598, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !602)
  br i1 %70, label %71, label %61, !dbg !685

71:                                               ; preds = %66
  %72 = call i32 @fclose(ptr noundef nonnull %10) #9, !dbg !686
  %73 = getelementptr inbounds nuw i32, ptr @gPortSongOffsets, i64 %67, !dbg !688
  %74 = load i32, ptr %73, align 4, !dbg !689
  br label %80

75:                                               ; preds = %61, %58, %38, %18, %15
  %76 = call ptr @fgets(ptr noundef nonnull %3, i32 noundef 256, ptr noundef nonnull %10) #9, !dbg !617
  %77 = icmp eq ptr %76, null, !dbg !690
  br i1 %77, label %78, label %15, !dbg !691

78:                                               ; preds = %75, %12
  %79 = call i32 @fclose(ptr noundef nonnull %10) #9, !dbg !692
  br label %80, !dbg !693

80:                                               ; preds = %71, %8, %1, %5, %78
  %81 = phi i32 [ %74, %71 ], [ -1, %78 ], [ -1, %1 ], [ -1, %5 ], [ -1, %8 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !694
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !694
  ret i32 %81, !dbg !695
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @snprintf(ptr noundef %0, i64 noundef range(i64 0, 4294967296) %1, ptr noundef nonnull %2, ...) unnamed_addr #2 !dbg !696 {
  %4 = alloca ptr, align 8, !DIAssignID !705
    #dbg_assign(i1 poison, !704, !DIExpression(), !705, ptr %4, !DIExpression(), !706)
    #dbg_value(ptr %0, !700, !DIExpression(), !706)
    #dbg_value(i64 %1, !701, !DIExpression(), !706)
    #dbg_value(ptr %2, !702, !DIExpression(), !706)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !707
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !708
  %5 = load ptr, ptr %4, align 8, !dbg !709
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #9, !dbg !710
    #dbg_value(i32 %6, !703, !DIExpression(), !706)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !711
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !712
  ret i32 %6, !dbg !713
}

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local ptr @fgets(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !727 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !730 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -2147405248, -2147483648) i32 @PortSongs_StoryBgm(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !733 {
  %4 = alloca [512 x i8], align 16, !DIAssignID !763
    #dbg_assign(i1 poison, !740, !DIExpression(), !763, ptr %4, !DIExpression(), !764)
  %5 = alloca [16 x i8], align 16, !DIAssignID !765
    #dbg_assign(i1 poison, !752, !DIExpression(), !765, ptr %5, !DIExpression(), !766)
    #dbg_value(ptr %0, !737, !DIExpression(), !764)
    #dbg_value(i32 %1, !738, !DIExpression(), !764)
    #dbg_value(i32 %2, !739, !DIExpression(), !764)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !767
  %6 = icmp ult i32 %1, 2, !dbg !768
  %7 = add i32 %1, -2, !dbg !768
  %8 = icmp ult i32 %7, 6, !dbg !768
  %9 = select i1 %8, i32 %1, i32 0, !dbg !768
  %10 = select i1 %6, i32 0, i32 %9, !dbg !768
    #dbg_value(i32 %10, !744, !DIExpression(), !764)
    #dbg_value(i32 0, !743, !DIExpression(), !764)
  %11 = icmp eq i32 %10, 0
  %12 = icmp eq i32 %2, 0
  %13 = select i1 %12, ptr @.str.9, ptr @.str.8
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 1
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 7
    #dbg_value(i32 0, !745, !DIExpression(), !769)
  %16 = icmp eq ptr %0, null
  br i1 %16, label %49, label %17, !dbg !770

17:                                               ; preds = %3
  %18 = load i8, ptr %0, align 1, !dbg !773
  %19 = icmp eq i8 %18, 0, !dbg !774
  br i1 %19, label %49, label %20, !dbg !775

20:                                               ; preds = %17
  %21 = tail call ptr @strchr(ptr noundef nonnull %0, i32 noundef 47) #9, !dbg !776
  %22 = icmp eq ptr %21, null, !dbg !777
  br i1 %22, label %23, label %49, !dbg !778

23:                                               ; preds = %20
  %24 = tail call ptr @strchr(ptr noundef nonnull %0, i32 noundef 92) #9, !dbg !779
  %25 = icmp eq ptr %24, null, !dbg !780
  br i1 %25, label %26, label %49, !dbg !781

26:                                               ; preds = %23
  %27 = tail call ptr @getenv(ptr noundef nonnull @.str.28) #9, !dbg !782
    #dbg_value(ptr %27, !273, !DIExpression(), !784)
  %28 = icmp eq ptr %27, null, !dbg !785
  %29 = select i1 %28, ptr @.str.29, ptr %27, !dbg !786
  %30 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 512, ptr noundef @.str.7, ptr noundef nonnull %29, ptr noundef nonnull %0, ptr noundef nonnull %13) #7, !dbg !787
  %31 = call ptr @fopen(ptr noundef nonnull %4, ptr noundef nonnull @.str.11) #9, !dbg !788
    #dbg_value(ptr %31, !741, !DIExpression(), !764)
  %32 = icmp eq ptr %31, null, !dbg !789
  br i1 %32, label %49, label %33, !dbg !791

33:                                               ; preds = %26
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !792
  %34 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 16, ptr noundef nonnull %31) #9, !dbg !793
  %35 = icmp eq i64 %34, 16, !dbg !794
  %36 = load i8, ptr %5, align 16
  %37 = icmp eq i8 %36, -128
  %38 = select i1 %35, i1 %37, i1 false, !dbg !795
  %39 = load i8, ptr %14, align 1
  %40 = icmp eq i8 %39, 0
  %41 = select i1 %38, i1 %40, i1 false, !dbg !795
  br i1 %41, label %44, label %42, !dbg !795

42:                                               ; preds = %33
    #dbg_value(i1 false, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %43 = call i32 @fclose(ptr noundef nonnull %31) #9, !dbg !796
  br label %48, !dbg !797

44:                                               ; preds = %33
  %45 = load i8, ptr %15, align 1, !dbg !799
  %46 = icmp eq i8 %45, 2, !dbg !800
    #dbg_value(i1 %46, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %47 = call i32 @fclose(ptr noundef nonnull %31) #9, !dbg !796
  br i1 %46, label %71, label %48, !dbg !797

48:                                               ; preds = %44, %42
    #dbg_value(i32 poison, !745, !DIExpression(), !769)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !801
  br label %49

49:                                               ; preds = %3, %17, %20, %23, %26, %48
    #dbg_value(i32 poison, !743, !DIExpression(), !764)
    #dbg_value(i32 0, !745, !DIExpression(), !769)
    #dbg_value(i32 poison, !749, !DIExpression(), !802)
    #dbg_value(i32 %10, !749, !DIExpression(), !802)
  %50 = call ptr @getenv(ptr noundef nonnull @.str.28) #9, !dbg !803
    #dbg_value(ptr %50, !273, !DIExpression(), !805)
  %51 = icmp eq ptr %50, null, !dbg !806
  %52 = select i1 %51, ptr @.str.29, ptr %50, !dbg !807
  %53 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 512, ptr noundef @.str.10, ptr noundef nonnull %52, ptr noundef nonnull %13, i32 noundef %10) #7, !dbg !808
  %54 = call ptr @fopen(ptr noundef nonnull %4, ptr noundef nonnull @.str.11) #9, !dbg !809
    #dbg_value(ptr %54, !741, !DIExpression(), !764)
  %55 = icmp eq ptr %54, null, !dbg !810
  br i1 %55, label %148, label %56, !dbg !811

56:                                               ; preds = %49
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !792
  %57 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 16, ptr noundef nonnull %54) #9, !dbg !793
  %58 = icmp eq i64 %57, 16, !dbg !812
  %59 = load i8, ptr %5, align 16
  %60 = icmp eq i8 %59, -128
  %61 = select i1 %58, i1 %60, i1 false, !dbg !813
  %62 = load i8, ptr %14, align 1
  %63 = icmp eq i8 %62, 0
  %64 = select i1 %61, i1 %63, i1 false, !dbg !813
  br i1 %64, label %67, label %65, !dbg !813

65:                                               ; preds = %56
    #dbg_value(i1 false, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %66 = call i32 @fclose(ptr noundef nonnull %54) #9, !dbg !796
  br label %118, !dbg !814

67:                                               ; preds = %56
  %68 = load i8, ptr %15, align 1, !dbg !799
  %69 = icmp eq i8 %68, 2, !dbg !800
    #dbg_value(i1 %69, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %70 = call i32 @fclose(ptr noundef nonnull %54) #9, !dbg !796
  br i1 %69, label %71, label %118, !dbg !814

71:                                               ; preds = %67, %167, %44
  %72 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !815
  %73 = load i8, ptr %72, align 8, !dbg !815
  %74 = zext i8 %73 to i32, !dbg !816
  %75 = shl nuw i32 %74, 24, !dbg !817
  %76 = getelementptr inbounds nuw i8, ptr %5, i64 9, !dbg !818
  %77 = load i8, ptr %76, align 1, !dbg !818
  %78 = zext i8 %77 to i32, !dbg !819
  %79 = shl nuw nsw i32 %78, 16, !dbg !820
  %80 = or disjoint i32 %79, %75, !dbg !821
  %81 = getelementptr inbounds nuw i8, ptr %5, i64 10, !dbg !822
  %82 = load i8, ptr %81, align 2, !dbg !822
  %83 = zext i8 %82 to i32, !dbg !823
  %84 = shl nuw nsw i32 %83, 8, !dbg !824
  %85 = or disjoint i32 %80, %84, !dbg !825
  %86 = getelementptr inbounds nuw i8, ptr %5, i64 11, !dbg !826
  %87 = load i8, ptr %86, align 1, !dbg !826
  %88 = zext i8 %87 to i32, !dbg !826
  %89 = or disjoint i32 %85, %88, !dbg !827
    #dbg_value(i32 %89, !758, !DIExpression(), !766)
    #dbg_value(!DIArgList(i32 poison, i8 poison), !759, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !766)
  %90 = add i32 %89, -8000, !dbg !828
  %91 = icmp ult i32 %90, 184001, !dbg !828
  br i1 %91, label %92, label %119, !dbg !828

92:                                               ; preds = %71
  %93 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !829
  %94 = load i8, ptr %93, align 4, !dbg !829
  %95 = zext i8 %94 to i64, !dbg !830
  %96 = shl nuw nsw i64 %95, 24, !dbg !831
  %97 = getelementptr inbounds nuw i8, ptr %5, i64 13, !dbg !832
  %98 = load i8, ptr %97, align 1, !dbg !832
  %99 = zext i8 %98 to i64, !dbg !833
  %100 = shl nuw nsw i64 %99, 16, !dbg !834
  %101 = or disjoint i64 %100, %96, !dbg !835
  %102 = getelementptr inbounds nuw i8, ptr %5, i64 14, !dbg !836
  %103 = load i8, ptr %102, align 2, !dbg !836
  %104 = zext i8 %103 to i64, !dbg !837
  %105 = shl nuw nsw i64 %104, 8, !dbg !838
  %106 = or disjoint i64 %101, %105, !dbg !839
  %107 = getelementptr inbounds nuw i8, ptr %5, i64 15, !dbg !840
  %108 = load i8, ptr %107, align 1, !dbg !840
    #dbg_value(!DIArgList(i8 %94, i8 %108, i8 %103, i8 %98), !759, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 24, DW_OP_shl, DW_OP_LLVM_arg, 3, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_shl, DW_OP_or, DW_OP_LLVM_arg, 2, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 8, DW_OP_shl, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !766)
  %109 = zext i8 %108 to i64, !dbg !840
  %110 = or disjoint i64 %106, %109, !dbg !841
    #dbg_value(i64 %110, !759, !DIExpression(), !766)
  %111 = mul nuw nsw i64 %110, 1000, !dbg !842
  %112 = zext nneg i32 %89 to i64, !dbg !843
  %113 = udiv i64 %111, %112, !dbg !844
    #dbg_value(i64 %113, !760, !DIExpression(), !845)
  %114 = add nsw i64 %113, -500, !dbg !846
  %115 = icmp ult i64 %114, 119501, !dbg !846
  %116 = trunc nuw nsw i64 %113 to i32
  %117 = select i1 %115, i32 %116, i32 0, !dbg !846
    #dbg_value(i32 %117, !745, !DIExpression(), !769)
  br label %119, !dbg !848

118:                                              ; preds = %67, %65
    #dbg_value(i32 poison, !745, !DIExpression(), !769)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !801
  br label %148

119:                                              ; preds = %71, %92
  %120 = phi i32 [ 0, %71 ], [ %117, %92 ], !dbg !769
    #dbg_value(i32 %120, !745, !DIExpression(), !769)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !801
    #dbg_value(i32 0, !742, !DIExpression(), !764)
  %121 = load i32, ptr @sStoryTrackCount, align 4, !dbg !849
  %122 = icmp sgt i32 %121, 0, !dbg !852
  br i1 %122, label %123, label %138, !dbg !853

123:                                              ; preds = %119, %131
  %124 = phi i64 [ %132, %131 ], [ 0, %119 ]
    #dbg_value(i64 %124, !742, !DIExpression(), !764)
  %125 = getelementptr inbounds nuw %struct.anon, ptr @sStoryTracks, i64 %124, !dbg !854
  %126 = call i32 @strcmp(ptr noundef nonnull %4, ptr noundef nonnull %125) #9, !dbg !856
  %127 = icmp eq i32 %126, 0, !dbg !857
  br i1 %127, label %128, label %131, !dbg !858

128:                                              ; preds = %123
  %129 = trunc nuw nsw i64 %124 to i32, !dbg !859
  %130 = add nuw nsw i32 %129, 78400, !dbg !859
  br label %177, !dbg !860

131:                                              ; preds = %123
  %132 = add nuw nsw i64 %124, 1, !dbg !861
    #dbg_value(i64 %132, !742, !DIExpression(), !764)
  %133 = load i32, ptr @sStoryTrackCount, align 4, !dbg !849
  %134 = sext i32 %133 to i64, !dbg !862
  %135 = icmp slt i64 %132, %134, !dbg !862
  br i1 %135, label %123, label %136, !dbg !863, !llvm.loop !864

136:                                              ; preds = %131
  %137 = icmp sgt i32 %133, 159, !dbg !867
  br i1 %137, label %172, label %138, !dbg !869

138:                                              ; preds = %119, %136
  %139 = phi i32 [ %133, %136 ], [ %121, %119 ]
  %140 = add nsw i32 %139, 1, !dbg !870
  store i32 %140, ptr @sStoryTrackCount, align 4, !dbg !871
    #dbg_value(i32 %139, !742, !DIExpression(), !764)
  %141 = sext i32 %139 to i64, !dbg !872
  %142 = getelementptr inbounds %struct.anon, ptr @sStoryTracks, i64 %141, !dbg !872
  %143 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %142, i64 noundef 512, ptr noundef @.str.12, ptr noundef nonnull %4) #7, !dbg !873
  %144 = zext i1 %12 to i32, !dbg !874
  %145 = getelementptr inbounds nuw i8, ptr %142, i64 512, !dbg !875
  store i32 %144, ptr %145, align 8, !dbg !876
  %146 = getelementptr inbounds nuw i8, ptr %142, i64 516, !dbg !877
  store i32 %120, ptr %146, align 4, !dbg !878
  %147 = add nsw i32 %139, 78400, !dbg !879
  br label %177, !dbg !880

148:                                              ; preds = %49, %118
    #dbg_value(i32 poison, !743, !DIExpression(), !764)
    #dbg_value(i32 0, !745, !DIExpression(), !769)
    #dbg_value(i32 poison, !749, !DIExpression(), !802)
  br i1 %11, label %172, label %149, !dbg !881

149:                                              ; preds = %148
    #dbg_value(i32 0, !749, !DIExpression(), !802)
  %150 = call ptr @getenv(ptr noundef nonnull @.str.28) #9, !dbg !883
    #dbg_value(ptr %150, !273, !DIExpression(), !805)
  %151 = icmp eq ptr %150, null, !dbg !884
  %152 = select i1 %151, ptr @.str.29, ptr %150, !dbg !885
  %153 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 512, ptr noundef @.str.10, ptr noundef nonnull %152, ptr noundef nonnull %13, i32 noundef 0) #7, !dbg !808
  %154 = call ptr @fopen(ptr noundef nonnull %4, ptr noundef nonnull @.str.11) #9, !dbg !886
    #dbg_value(ptr %154, !741, !DIExpression(), !764)
  %155 = icmp eq ptr %154, null, !dbg !887
  br i1 %155, label %172, label %156, !dbg !888

156:                                              ; preds = %149
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !792
  %157 = call i64 @fread(ptr noundef nonnull %5, i64 noundef 1, i64 noundef 16, ptr noundef nonnull %154) #9, !dbg !793
  %158 = icmp eq i64 %157, 16, !dbg !889
  %159 = load i8, ptr %5, align 16
  %160 = icmp eq i8 %159, -128
  %161 = select i1 %158, i1 %160, i1 false, !dbg !890
  %162 = load i8, ptr %14, align 1
  %163 = icmp eq i8 %162, 0
  %164 = select i1 %161, i1 %163, i1 false, !dbg !890
  br i1 %164, label %167, label %165, !dbg !890

165:                                              ; preds = %156
    #dbg_value(i1 false, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %166 = call i32 @fclose(ptr noundef nonnull %154) #9, !dbg !796
  br label %171, !dbg !891

167:                                              ; preds = %156
  %168 = load i8, ptr %15, align 1, !dbg !799
  %169 = icmp eq i8 %168, 2, !dbg !800
    #dbg_value(i1 %169, !757, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %170 = call i32 @fclose(ptr noundef nonnull %154) #9, !dbg !796
  br i1 %169, label %71, label %171, !dbg !892

171:                                              ; preds = %167, %165
    #dbg_value(i32 poison, !745, !DIExpression(), !769)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !801
  br label %172

172:                                              ; preds = %148, %171, %149, %136
  %173 = icmp eq i32 %1, 5, !dbg !893
  %174 = icmp eq i32 %1, 6, !dbg !894
  %175 = select i1 %174, i32 68382, i32 68380, !dbg !894
  %176 = select i1 %173, i32 68392, i32 %175, !dbg !894
  br label %177, !dbg !895

177:                                              ; preds = %138, %128, %172
  %178 = phi i32 [ %176, %172 ], [ %147, %138 ], [ %130, %128 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !896
  ret i32 %178, !dbg !897
}

; Function Attrs: noimplicitfloat
declare !dbg !898 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortSongs_StoryDurationMs(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !902 {
    #dbg_value(ptr %0, !904, !DIExpression(), !908)
    #dbg_value(i32 %1, !905, !DIExpression(), !908)
    #dbg_value(i32 %2, !906, !DIExpression(), !908)
  %4 = tail call i32 @PortSongs_StoryBgm(ptr noundef %0, i32 noundef %1, i32 noundef %2) #7, !dbg !909
  %5 = add nsw i32 %4, -78400, !dbg !910
    #dbg_value(i32 %5, !907, !DIExpression(), !908)
  %6 = icmp sgt i32 %4, 78399, !dbg !911
  %7 = load i32, ptr @sStoryTrackCount, align 4
  %8 = icmp slt i32 %5, %7
  %9 = select i1 %6, i1 %8, i1 false, !dbg !912
  br i1 %9, label %10, label %15, !dbg !912

10:                                               ; preds = %3
  %11 = zext nneg i32 %5 to i64, !dbg !913
  %12 = getelementptr inbounds nuw %struct.anon, ptr @sStoryTracks, i64 %11, !dbg !913
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 516, !dbg !914
  %14 = load i32, ptr %13, align 4, !dbg !914
  br label %15, !dbg !915

15:                                               ; preds = %3, %10
  %16 = phi i32 [ %14, %10 ], [ 0, %3 ], !dbg !916
  ret i32 %16, !dbg !917
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortSongs_IsFile(ptr noundef %0) local_unnamed_addr #0 !dbg !918 {
    #dbg_value(ptr %0, !920, !DIExpression(), !926)
  %2 = tail call i64 @strlen(ptr noundef %0) #9, !dbg !927
    #dbg_value(i64 %2, !921, !DIExpression(), !926)
    #dbg_value(i32 0, !923, !DIExpression(), !928)
  %3 = freeze i64 %2, !dbg !929
  %4 = load i32, ptr @sStoryTrackCount, align 4, !dbg !934
  %5 = icmp sgt i32 %4, 0, !dbg !936
  br i1 %5, label %15, label %11, !dbg !937

6:                                                ; preds = %15
  %7 = add nuw nsw i64 %16, 1, !dbg !938
    #dbg_value(i64 %7, !923, !DIExpression(), !928)
  %8 = load i32, ptr @sStoryTrackCount, align 4, !dbg !934
  %9 = sext i32 %8 to i64, !dbg !939
  %10 = icmp slt i64 %7, %9, !dbg !939
  br i1 %10, label %15, label %11, !dbg !940, !llvm.loop !941

11:                                               ; preds = %6, %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 %3, !dbg !944
    #dbg_value(i32 0, !925, !DIExpression(), !926)
  %13 = load i32, ptr @sAliasCount, align 4, !dbg !945
  %14 = icmp sgt i32 %13, 0, !dbg !946
  br i1 %14, label %23, label %40, !dbg !947

15:                                               ; preds = %1, %6
  %16 = phi i64 [ %7, %6 ], [ 0, %1 ]
    #dbg_value(i64 %16, !923, !DIExpression(), !928)
  %17 = getelementptr inbounds nuw %struct.anon, ptr @sStoryTracks, i64 %16, !dbg !948
  %18 = tail call i32 @strcmp(ptr noundef %0, ptr noundef nonnull %17) #9, !dbg !950
  %19 = icmp eq i32 %18, 0, !dbg !951
    #dbg_value(i64 %16, !923, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !928)
  br i1 %19, label %20, label %6, !dbg !952

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 512, !dbg !953
  %22 = load i32, ptr %21, align 8, !dbg !954
  br label %40

23:                                               ; preds = %11, %35
  %24 = phi i64 [ %36, %35 ], [ 0, %11 ]
    #dbg_value(i64 %24, !925, !DIExpression(), !926)
  %25 = getelementptr inbounds nuw %struct.SongAlias, ptr @sAliases, i64 %24, !dbg !955
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 48, !dbg !956
  %27 = tail call i64 @strlen(ptr noundef nonnull %26) #9, !dbg !957
    #dbg_value(i64 %27, !922, !DIExpression(), !926)
  %28 = add i64 %27, -1, !dbg !929
  %29 = icmp ult i64 %28, %3, !dbg !929
  br i1 %29, label %30, label %35, !dbg !929

30:                                               ; preds = %23
  %31 = sub i64 0, %27, !dbg !958
  %32 = getelementptr inbounds i8, ptr %12, i64 %31, !dbg !958
  %33 = tail call i32 @strcmp(ptr noundef nonnull %32, ptr noundef nonnull %26) #9, !dbg !959
  %34 = icmp eq i32 %33, 0, !dbg !960
  br i1 %34, label %40, label %35, !dbg !961

35:                                               ; preds = %23, %30
  %36 = add nuw nsw i64 %24, 1, !dbg !962
    #dbg_value(i64 %36, !925, !DIExpression(), !926)
  %37 = load i32, ptr @sAliasCount, align 4, !dbg !945
  %38 = sext i32 %37 to i64, !dbg !963
  %39 = icmp slt i64 %36, %38, !dbg !963
  br i1 %39, label %23, label %40, !dbg !964, !llvm.loop !965

40:                                               ; preds = %35, %30, %11, %20
  %41 = phi i32 [ %22, %20 ], [ 0, %11 ], [ 0, %35 ], [ 1, %30 ], !dbg !926
  ret i32 %41, !dbg !968
}

; Function Attrs: noimplicitfloat
declare !dbg !969 dso_local i64 @strlen(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PortSongs_Alias(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !972 {
  %4 = alloca [256 x i8], align 16, !DIAssignID !984
    #dbg_assign(i1 poison, !980, !DIExpression(), !984, ptr %4, !DIExpression(), !985)
  %5 = alloca i32, align 4, !DIAssignID !986
    #dbg_assign(i1 poison, !981, !DIExpression(), !986, ptr %5, !DIExpression(), !987)
  %6 = alloca i32, align 4, !DIAssignID !988
    #dbg_assign(i1 poison, !983, !DIExpression(), !988, ptr %6, !DIExpression(), !987)
    #dbg_value(ptr %0, !976, !DIExpression(), !985)
    #dbg_value(ptr %1, !977, !DIExpression(), !985)
    #dbg_value(i32 %2, !978, !DIExpression(), !985)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !989
  %7 = tail call i32 @strncmp(ptr noundef %0, ptr noundef nonnull @.str.13, i64 noundef 8) #9, !dbg !990
  %8 = icmp eq i32 %7, 0, !dbg !992
  br i1 %8, label %9, label %12, !dbg !993

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !994
  %11 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 256, ptr noundef @.str.14, ptr noundef nonnull %10) #7, !dbg !996
    #dbg_value(ptr %4, !976, !DIExpression(), !985)
  br label %12, !dbg !997

12:                                               ; preds = %9, %3
  %13 = phi ptr [ %4, %9 ], [ %0, %3 ]
    #dbg_value(ptr %13, !976, !DIExpression(), !985)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !998
  store i32 -1, ptr %5, align 4, !dbg !999, !DIAssignID !1000
    #dbg_assign(i32 -1, !981, !DIExpression(), !1000, ptr %5, !DIExpression(), !987)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !998
  store i32 0, ptr %6, align 4, !dbg !1001, !DIAssignID !1002
    #dbg_assign(i32 0, !983, !DIExpression(), !1002, ptr %6, !DIExpression(), !987)
  %14 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %13, ptr poison, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1003
  %15 = icmp eq i32 %14, 1, !dbg !1005
  br i1 %15, label %16, label %35, !dbg !1006

16:                                               ; preds = %12
  %17 = load i32, ptr %6, align 4, !dbg !1007
  %18 = sext i32 %17 to i64, !dbg !1008
  %19 = getelementptr inbounds i8, ptr %13, i64 %18, !dbg !1008
  %20 = load i8, ptr %19, align 1, !dbg !1008
  %21 = icmp eq i8 %20, 0, !dbg !1009
  %22 = load i32, ptr %5, align 4
  %23 = icmp sgt i32 %22, 74999
  %24 = select i1 %21, i1 %23, i1 false, !dbg !1010
  br i1 %24, label %25, label %35, !dbg !1010

25:                                               ; preds = %16
  %26 = load i32, ptr @sStoryTrackCount, align 4, !dbg !1011
  %27 = add nsw i32 %26, 75000, !dbg !1012
  %28 = icmp slt i32 %22, %27, !dbg !1013
  br i1 %28, label %29, label %35, !dbg !1014

29:                                               ; preds = %25
  %30 = zext i32 %2 to i64, !dbg !1015
  %31 = zext nneg i32 %22 to i64, !dbg !1017
  %32 = getelementptr %struct.anon, ptr @sStoryTracks, i64 %31, !dbg !1017
  %33 = getelementptr i8, ptr %32, i64 -39000000, !dbg !1017
  %34 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %30, ptr noundef @.str.12, ptr noundef %33) #7, !dbg !1018
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1019
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1019
  br label %52

35:                                               ; preds = %12, %16, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1019
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1019
    #dbg_value(i32 0, !979, !DIExpression(), !985)
  %36 = load i32, ptr @sAliasCount, align 4, !dbg !1020
  %37 = icmp sgt i32 %36, 0, !dbg !1023
  br i1 %37, label %43, label %52, !dbg !1024

38:                                               ; preds = %43
  %39 = add nuw nsw i64 %44, 1, !dbg !1025
    #dbg_value(i64 %39, !979, !DIExpression(), !985)
  %40 = load i32, ptr @sAliasCount, align 4, !dbg !1020
  %41 = sext i32 %40 to i64, !dbg !1026
  %42 = icmp slt i64 %39, %41, !dbg !1026
  br i1 %42, label %43, label %52, !dbg !1027, !llvm.loop !1028

43:                                               ; preds = %35, %38
  %44 = phi i64 [ %39, %38 ], [ 0, %35 ]
    #dbg_value(i64 %44, !979, !DIExpression(), !985)
  %45 = getelementptr inbounds nuw %struct.SongAlias, ptr @sAliases, i64 %44, !dbg !1031
  %46 = call i32 @strcmp(ptr noundef nonnull %45, ptr noundef %13) #9, !dbg !1034
  %47 = icmp eq i32 %46, 0, !dbg !1035
    #dbg_value(i64 %44, !979, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !985)
  br i1 %47, label %48, label %38, !dbg !1036

48:                                               ; preds = %43
  %49 = zext i32 %2 to i64, !dbg !1037
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 48, !dbg !1039
  %51 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef %49, ptr noundef @.str.12, ptr noundef nonnull %50) #7, !dbg !1040
  br label %52, !dbg !1041

52:                                               ; preds = %38, %35, %29, %48
  %53 = phi i32 [ 1, %48 ], [ 1, %29 ], [ 0, %35 ], [ 0, %38 ], !dbg !985
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1042
  ret i32 %53, !dbg !1043
}

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local i32 @strncmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @sscanf(ptr noundef %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #2 !dbg !1047 {
  %3 = alloca ptr, align 8, !DIAssignID !1055
    #dbg_assign(i1 poison, !1054, !DIExpression(), !1055, ptr %3, !DIExpression(), !1056)
    #dbg_value(ptr %0, !1051, !DIExpression(), !1056)
    #dbg_value(ptr @.str.15, !1052, !DIExpression(), !1056)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1057
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !1058
  %4 = load ptr, ptr %3, align 8, !dbg !1059
  %5 = call i32 @__mingw_vsscanf(ptr noundef %0, ptr noundef nonnull @.str.15, ptr noundef %4) #9, !dbg !1060
    #dbg_value(i32 %5, !1053, !DIExpression(), !1056)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !1061
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1062
  ret i32 %5, !dbg !1063
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_TestBgm() local_unnamed_addr #0 !dbg !1064 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.16) #9, !dbg !1067
    #dbg_value(ptr %1, !1066, !DIExpression(), !1068)
  %2 = icmp eq ptr %1, null, !dbg !1069
  br i1 %2, label %8, label %3, !dbg !1070

3:                                                ; preds = %0
  %4 = load i8, ptr %1, align 1, !dbg !1071
  %5 = icmp eq i8 %4, 0, !dbg !1072
  br i1 %5, label %8, label %6, !dbg !1073

6:                                                ; preds = %3
  %7 = tail call i32 @strtol(ptr noundef nonnull %1, ptr noundef null, i32 noundef 0) #9, !dbg !1074
  br label %8, !dbg !1075

8:                                                ; preds = %0, %3, %6
  %9 = phi i32 [ %7, %6 ], [ -1, %3 ], [ -1, %0 ], !dbg !1076
  ret i32 %9, !dbg !1077
}

; Function Attrs: noimplicitfloat
declare !dbg !1078 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1082 dso_local i32 @strtol(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @add_song(ptr noundef %0, ptr noundef %1) unnamed_addr #0 !dbg !1087 {
    #dbg_value(ptr %0, !1091, !DIExpression(), !1096)
    #dbg_value(ptr %1, !1092, !DIExpression(), !1096)
    #dbg_value(i32 0, !1093, !DIExpression(), !1096)
  %3 = load i32, ptr @gPortSongCount, align 4, !dbg !1097
  %4 = icmp sgt i32 %3, 0, !dbg !1100
  br i1 %4, label %10, label %19, !dbg !1101

5:                                                ; preds = %10
  %6 = add nuw nsw i64 %11, 1, !dbg !1102
    #dbg_value(i64 %6, !1093, !DIExpression(), !1096)
  %7 = load i32, ptr @gPortSongCount, align 4, !dbg !1097
  %8 = sext i32 %7 to i64, !dbg !1103
  %9 = icmp slt i64 %6, %8, !dbg !1103
  br i1 %9, label %10, label %15, !dbg !1104, !llvm.loop !1105

10:                                               ; preds = %2, %5
  %11 = phi i64 [ %6, %5 ], [ 0, %2 ]
    #dbg_value(i64 %11, !1093, !DIExpression(), !1096)
  %12 = getelementptr inbounds nuw [128 x i8], ptr @sFiles, i64 %11, !dbg !1108
  %13 = tail call i32 @strcmp(ptr noundef nonnull %12, ptr noundef %0) #9, !dbg !1111
  %14 = icmp eq i32 %13, 0, !dbg !1112
    #dbg_value(i64 %11, !1093, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1096)
  br i1 %14, label %53, label %5, !dbg !1113

15:                                               ; preds = %5
  %16 = icmp sgt i32 %7, 255, !dbg !1114
  br i1 %16, label %17, label %19, !dbg !1116

17:                                               ; preds = %15
  %18 = tail call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !1117
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.26, i32 noundef 256, ptr noundef %0) #7, !dbg !1119
  br label %53, !dbg !1120

19:                                               ; preds = %2, %15
  %20 = tail call i64 @strlen(ptr noundef %0) #9, !dbg !1121
  %21 = icmp ugt i64 %20, 127, !dbg !1123
  br i1 %21, label %28, label %22, !dbg !1124

22:                                               ; preds = %19
  %23 = tail call i64 @strlen(ptr noundef nonnull @sDir) #9, !dbg !1125
  %24 = add i64 %23, 1, !dbg !1126
  %25 = tail call i64 @strlen(ptr noundef %0) #9, !dbg !1127
  %26 = add i64 %24, %25, !dbg !1128
  %27 = icmp ugt i64 %26, 191, !dbg !1129
  br i1 %27, label %28, label %30, !dbg !1130

28:                                               ; preds = %22, %19
  %29 = tail call ptr @__acrt_iob_func(i32 noundef 2) #9, !dbg !1131
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %29, ptr noundef @.str.27, ptr noundef %0) #7, !dbg !1133
  br label %53, !dbg !1134

30:                                               ; preds = %22
  %31 = load i32, ptr @gPortSongCount, align 4, !dbg !1135
    #dbg_value(i32 %31, !1093, !DIExpression(), !1096)
  %32 = sext i32 %31 to i64, !dbg !1136
  %33 = getelementptr inbounds [128 x i8], ptr @sFiles, i64 %32, !dbg !1136
  %34 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %33, i64 noundef 128, ptr noundef @.str.12, ptr noundef %0) #7, !dbg !1137
  %35 = add nsw i32 %31, 26, !dbg !1138
    #dbg_value(i32 %35, !1094, !DIExpression(), !1096)
  %36 = add nsw i32 %31, 73000, !dbg !1139
    #dbg_value(i32 %36, !1095, !DIExpression(), !1096)
  %37 = getelementptr inbounds i32, ptr @gPortSongOffsets, i64 %32, !dbg !1140
  store i32 %35, ptr %37, align 4, !dbg !1141
  %38 = getelementptr inbounds [64 x i8], ptr @gPortSongNames, i64 %32, !dbg !1142
  %39 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %38, i64 noundef 64, ptr noundef @.str.12, ptr noundef %1) #7, !dbg !1143
  %40 = load i32, ptr @sAliasCount, align 4, !dbg !1144
  %41 = sext i32 %40 to i64, !dbg !1145
  %42 = getelementptr inbounds %struct.SongAlias, ptr @sAliases, i64 %41, !dbg !1145
  %43 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %42, i64 noundef 48, ptr noundef @.str.20, i32 noundef %36) #7, !dbg !1146
  %44 = load i32, ptr @sAliasCount, align 4, !dbg !1147
  %45 = sext i32 %44 to i64, !dbg !1148
  %46 = getelementptr inbounds %struct.SongAlias, ptr @sAliases, i64 %45, !dbg !1148
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 48, !dbg !1149
  %48 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %47, i64 noundef 192, ptr noundef @.str.24, ptr noundef nonnull @sDir, ptr noundef %0) #7, !dbg !1150
  %49 = load i32, ptr @sAliasCount, align 4, !dbg !1151
  %50 = add nsw i32 %49, 1, !dbg !1152
  store i32 %50, ptr @sAliasCount, align 4, !dbg !1153
  %51 = load i32, ptr @gPortSongCount, align 4, !dbg !1154
  %52 = add nsw i32 %51, 1, !dbg !1155
  store i32 %52, ptr @gPortSongCount, align 4, !dbg !1156
  br label %53, !dbg !1157

53:                                               ; preds = %10, %30, %28, %17
  ret void, !dbg !1158
}

; Function Attrs: noimplicitfloat
declare !dbg !1159 dso_local i32 @PortExtras_Scan(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1165 dso_local void @PortExtras_NameFromFile(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #5

; Function Attrs: noimplicitfloat nounwind
declare !dbg !1168 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #5

; Function Attrs: noimplicitfloat
declare !dbg !1174 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local i32 @__mingw_vsscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #6 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!223, !224, !225, !226, !227, !228, !229}
!llvm.ident = !{!230}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sDir", scope: !2, file: !12, line: 38, type: !167, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_songs.c", directory: "/src")
!4 = !{!5, !6, !7, !8}
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !{!10, !17, !22, !27, !32, !37, !42, !47, !52, !54, !56, !58, !63, !65, !70, !75, !80, !85, !91, !93, !97, !111, !113, !0, !115, !120, !122, !135, !137, !142, !147, !149, !151, !153, !155, !157, !159, !206, !211, !213, !218, !220}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression())
!11 = distinct !DIGlobalVariable(scope: null, file: !12, line: 161, type: !13, isLocal: true, isDefinition: true)
!12 = !DIFile(filename: "port/src/plat_songs.c", directory: "/src")
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 48, elements: !15)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !{!16}
!16 = !DISubrange(count: 6)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !12, line: 161, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 80, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 10)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !12, line: 168, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 240, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 30)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !12, line: 190, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 432, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 54)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !12, line: 195, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 8, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 1)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !12, line: 214, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 160, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 20)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !12, line: 215, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 16, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 2)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !12, line: 234, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 328, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 41)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !12, line: 234, type: !13, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !12, line: 234, type: !13, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !12, line: 235, type: !49, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !12, line: 236, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 24, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 3)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !12, line: 238, type: !60, isLocal: true, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !12, line: 266, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 72, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 9)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !12, line: 267, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 88, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 11)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !12, line: 270, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 136, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 17)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !12, line: 283, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 104, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 13)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "gPortSongNames", scope: !2, file: !12, line: 8, type: !87, isLocal: false, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 131072, elements: !88)
!88 = !{!89, !90}
!89 = !DISubrange(count: 256)
!90 = !DISubrange(count: 64)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "gPortSongCount", scope: !2, file: !12, line: 9, type: !7, isLocal: false, isDefinition: true)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(name: "gPortSongOffsets", scope: !2, file: !12, line: 10, type: !95, isLocal: false, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 8192, elements: !96)
!96 = !{!89}
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "sAliases", scope: !2, file: !12, line: 17, type: !99, isLocal: true, isDefinition: true)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 491520, elements: !96)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "SongAlias", file: !12, line: 15, baseType: !101)
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SongAlias", file: !12, line: 12, size: 1920, elements: !102)
!102 = !{!103, !107}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "rel", scope: !101, file: !12, line: 13, baseType: !104, size: 384)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 384, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 48)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !101, file: !12, line: 14, baseType: !108, size: 1536, offset: 384)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 1536, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 192)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(name: "sAliasCount", scope: !2, file: !12, line: 18, type: !7, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(name: "sDone", scope: !2, file: !12, line: 19, type: !7, isLocal: true, isDefinition: true)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(name: "sFiles", scope: !2, file: !12, line: 39, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 262144, elements: !118)
!118 = !{!89, !119}
!119 = !DISubrange(count: 128)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(name: "sMadeSeen", scope: !2, file: !12, line: 153, type: !7, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(name: "sStoryTracks", scope: !2, file: !12, line: 228, type: !124, isLocal: true, isDefinition: true)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 665600, elements: !133)
!125 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !12, line: 228, size: 4160, elements: !126)
!126 = !{!127, !131, !132}
!127 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !125, file: !12, line: 228, baseType: !128, size: 4096)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 4096, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 512)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "loop", scope: !125, file: !12, line: 228, baseType: !7, size: 32, offset: 4096)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "durationMs", scope: !125, file: !12, line: 228, baseType: !7, size: 32, offset: 4128)
!133 = !{!134}
!134 = !DISubrange(count: 160)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "sStoryTrackCount", scope: !2, file: !12, line: 229, type: !7, isLocal: true, isDefinition: true)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !12, line: 138, type: !139, isLocal: true, isDefinition: true)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 184, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 23)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !12, line: 142, type: !144, isLocal: true, isDefinition: true)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 168, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 21)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !12, line: 145, type: !19, isLocal: true, isDefinition: true)
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(scope: null, file: !12, line: 147, type: !77, isLocal: true, isDefinition: true)
!151 = !DIGlobalVariableExpression(var: !152, expr: !DIExpression())
!152 = distinct !DIGlobalVariable(scope: null, file: !12, line: 150, type: !29, isLocal: true, isDefinition: true)
!153 = !DIGlobalVariableExpression(var: !154, expr: !DIExpression())
!154 = distinct !DIGlobalVariable(scope: null, file: !12, line: 92, type: !82, isLocal: true, isDefinition: true)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !12, line: 111, type: !67, isLocal: true, isDefinition: true)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !12, line: 112, type: !13, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(name: "found", scope: !161, file: !12, line: 126, type: !204, isLocal: true, isDefinition: true)
!161 = distinct !DISubprogram(name: "collect", scope: !12, file: !12, line: 86, type: !162, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !164, keyInstructions: true)
!162 = !DISubroutineType(types: !163)
!163 = !{null}
!164 = !{!165, !166, !168, !183, !185, !187, !189, !192, !195, !197, !198}
!165 = !DILocalVariable(name: "path", scope: !161, file: !12, line: 87, type: !128)
!166 = !DILocalVariable(name: "line", scope: !161, file: !12, line: 88, type: !167)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 2048, elements: !96)
!168 = !DILocalVariable(name: "fp", scope: !161, file: !12, line: 89, type: !169)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !171, line: 34, baseType: !172)
!171 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !171, line: 24, size: 384, align: 64, elements: !173)
!173 = !{!174, !176, !177, !178, !179, !180, !181, !182}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !172, file: !171, line: 25, baseType: !175, size: 64)
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !172, file: !171, line: 26, baseType: !7, size: 32, offset: 64)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !172, file: !171, line: 27, baseType: !175, size: 64, offset: 128)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !172, file: !171, line: 28, baseType: !7, size: 32, offset: 192)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !172, file: !171, line: 29, baseType: !7, size: 32, offset: 224)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !172, file: !171, line: 30, baseType: !7, size: 32, offset: 256)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !172, file: !171, line: 31, baseType: !7, size: 32, offset: 288)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !172, file: !171, line: 32, baseType: !175, size: 64, offset: 320)
!183 = !DILocalVariable(name: "bar", scope: !184, file: !12, line: 95, type: !175)
!184 = distinct !DILexicalBlock(scope: !161, file: !12, line: 94, column: 79)
!185 = !DILocalVariable(name: "file", scope: !186, file: !12, line: 106, type: !175)
!186 = distinct !DILexicalBlock(scope: !184, file: !12, line: 104, column: 9)
!187 = !DILocalVariable(name: "adx", scope: !186, file: !12, line: 106, type: !188)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 1280, elements: !133)
!189 = !DILocalVariable(name: "l", scope: !186, file: !12, line: 107, type: !190)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !191, line: 40, baseType: !6)
!191 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!192 = !DILocalVariable(name: "f", scope: !193, file: !12, line: 110, type: !169)
!193 = distinct !DILexicalBlock(scope: !194, file: !12, line: 109, column: 37)
!194 = distinct !DILexicalBlock(scope: !186, file: !12, line: 108, column: 17)
!195 = !DILocalVariable(name: "n", scope: !196, file: !12, line: 127, type: !7)
!196 = distinct !DILexicalBlock(scope: !161, file: !12, line: 125, column: 5)
!197 = !DILocalVariable(name: "k", scope: !196, file: !12, line: 127, type: !7)
!198 = !DILocalVariable(name: "name", scope: !199, file: !12, line: 129, type: !202)
!199 = distinct !DILexicalBlock(scope: !200, file: !12, line: 128, column: 33)
!200 = distinct !DILexicalBlock(scope: !201, file: !12, line: 128, column: 9)
!201 = distinct !DILexicalBlock(scope: !196, file: !12, line: 128, column: 9)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 512, elements: !203)
!203 = !{!90}
!204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 65536, elements: !205)
!205 = !{!90, !119}
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !12, line: 127, type: !208, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 40, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 5)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !12, line: 64, type: !104, isLocal: true, isDefinition: true)
!213 = !DIGlobalVariableExpression(var: !214, expr: !DIExpression())
!214 = distinct !DIGlobalVariable(scope: null, file: !12, line: 69, type: !215, isLocal: true, isDefinition: true)
!215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 600, elements: !216)
!216 = !{!217}
!217 = !DISubrange(count: 75)
!218 = !DIGlobalVariableExpression(var: !219, expr: !DIExpression())
!219 = distinct !DIGlobalVariable(scope: null, file: !12, line: 22, type: !67, isLocal: true, isDefinition: true)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(scope: null, file: !12, line: 23, type: !67, isLocal: true, isDefinition: true)
!222 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!223 = !{i32 7, !"Dwarf Version", i32 4}
!224 = !{i32 2, !"Debug Info Version", i32 3}
!225 = !{i32 1, !"wchar_size", i32 2}
!226 = !{i32 8, !"PIC Level", i32 2}
!227 = !{i32 7, !"uwtable", i32 2}
!228 = !{i32 1, !"MaxTLSAlign", i32 65536}
!229 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!230 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!231 = distinct !DISubprogram(name: "PortSongs_Dir", scope: !12, file: !12, line: 49, type: !232, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!232 = !DISubroutineType(types: !233)
!233 = !{!234}
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 64)
!235 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!236 = !DILocation(line: 50, column: 5, scope: !231)
!237 = !DILocation(line: 51, column: 5, scope: !231, atomGroup: 1, atomRank: 1)
!238 = distinct !DISubprogram(name: "PortSongs_Init", scope: !12, file: !12, line: 155, type: !162, scopeLine: 155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!239 = distinct !DIAssignID()
!240 = !DILocalVariable(name: "path", scope: !241, file: !12, line: 137, type: !128)
!241 = distinct !DISubprogram(name: "collect_iso", scope: !12, file: !12, line: 136, type: !162, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !242, keyInstructions: true)
!242 = !{!240, !243, !244, !245, !246, !247, !249, !250, !252, !255, !256, !257}
!243 = !DILocalVariable(name: "line", scope: !241, file: !12, line: 137, type: !167)
!244 = !DILocalVariable(name: "fp", scope: !241, file: !12, line: 137, type: !169)
!245 = !DILocalVariable(name: "root", scope: !241, file: !12, line: 137, type: !234)
!246 = !DILocalVariable(name: "before", scope: !241, file: !12, line: 137, type: !7)
!247 = !DILocalVariable(name: "end", scope: !248, file: !12, line: 140, type: !175)
!248 = distinct !DILexicalBlock(scope: !241, file: !12, line: 139, column: 56)
!249 = !DILocalVariable(name: "name", scope: !248, file: !12, line: 140, type: !175)
!250 = !DILocalVariable(name: "entry", scope: !248, file: !12, line: 140, type: !251)
!251 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!252 = !DILocalVariable(name: "head", scope: !248, file: !12, line: 140, type: !253)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 160, elements: !40)
!254 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!255 = !DILocalVariable(name: "audio", scope: !248, file: !12, line: 140, type: !169)
!256 = !DILocalVariable(name: "i", scope: !248, file: !12, line: 140, type: !7)
!257 = !DILocalVariable(name: "target", scope: !248, file: !12, line: 140, type: !108)
!258 = !DILocation(line: 0, scope: !241, inlinedAt: !259)
!259 = distinct !DILocation(line: 160, column: 5, scope: !238)
!260 = distinct !DIAssignID()
!261 = distinct !DIAssignID()
!262 = !DILocation(line: 0, scope: !248, inlinedAt: !259)
!263 = distinct !DIAssignID()
!264 = distinct !DIAssignID()
!265 = !DILocation(line: 156, column: 9, scope: !266)
!266 = distinct !DILexicalBlock(scope: !238, file: !12, line: 156, column: 9)
!267 = !DILocation(line: 156, column: 9, scope: !266, atomGroup: 1, atomRank: 1)
!268 = !DILocation(line: 159, column: 11, scope: !238, atomGroup: 3, atomRank: 1)
!269 = !DILocation(line: 137, column: 2, scope: !241, inlinedAt: !259)
!270 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !274, atomGroup: 1, atomRank: 2)
!271 = distinct !DISubprogram(name: "data_root", scope: !12, file: !12, line: 21, type: !232, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !272, keyInstructions: true)
!272 = !{!273}
!273 = !DILocalVariable(name: "r", scope: !271, file: !12, line: 22, type: !234)
!274 = distinct !DILocation(line: 137, column: 53, scope: !241, inlinedAt: !259)
!275 = !DILocation(line: 0, scope: !271, inlinedAt: !274)
!276 = !DILocation(line: 23, column: 14, scope: !271, inlinedAt: !274, atomGroup: 3, atomRank: 2)
!277 = !DILocation(line: 23, column: 12, scope: !271, inlinedAt: !274, atomGroup: 3, atomRank: 1)
!278 = !DILocation(line: 137, column: 76, scope: !241, inlinedAt: !259, atomGroup: 2, atomRank: 2)
!279 = !DILocation(line: 138, column: 2, scope: !241, inlinedAt: !259)
!280 = !DILocation(line: 138, column: 63, scope: !241, inlinedAt: !259, atomGroup: 3, atomRank: 2)
!281 = !DILocation(line: 138, column: 83, scope: !282, inlinedAt: !259, atomGroup: 4, atomRank: 2)
!282 = distinct !DILexicalBlock(scope: !241, file: !12, line: 138, column: 82)
!283 = !DILocation(line: 138, column: 82, scope: !282, inlinedAt: !259, atomGroup: 4, atomRank: 1)
!284 = !DILocation(line: 139, column: 8, scope: !241, inlinedAt: !259)
!285 = !DILocation(line: 139, column: 8, scope: !241, inlinedAt: !259, atomGroup: 57, atomRank: 2)
!286 = !DILocation(line: 139, column: 35, scope: !241, inlinedAt: !259, atomGroup: 57, atomRank: 1)
!287 = !DILocation(line: 139, column: 2, scope: !241, inlinedAt: !259, atomGroup: 58, atomRank: 1)
!288 = !DILocation(line: 140, column: 3, scope: !248, inlinedAt: !259)
!289 = !DILocation(line: 140, column: 30, scope: !248, inlinedAt: !259, atomGroup: 8, atomRank: 2)
!290 = !DILocation(line: 140, column: 51, scope: !248, inlinedAt: !259)
!291 = !DILocation(line: 140, column: 92, scope: !248, inlinedAt: !259)
!292 = !DILocation(line: 141, column: 6, scope: !293, inlinedAt: !259)
!293 = distinct !DILexicalBlock(scope: !248, file: !12, line: 141, column: 6)
!294 = !DILocation(line: 141, column: 9, scope: !293, inlinedAt: !259, atomGroup: 9, atomRank: 2)
!295 = !DILocation(line: 141, column: 15, scope: !293, inlinedAt: !259, atomGroup: 9, atomRank: 1)
!296 = !DILocation(line: 141, column: 17, scope: !293, inlinedAt: !259)
!297 = !DILocation(line: 141, column: 21, scope: !293, inlinedAt: !259, atomGroup: 10, atomRank: 2)
!298 = !DILocation(line: 141, column: 27, scope: !293, inlinedAt: !259, atomGroup: 10, atomRank: 1)
!299 = !DILocalVariable(name: "s", arg: 1, scope: !300, file: !12, line: 26, type: !175)
!300 = distinct !DISubprogram(name: "trim", scope: !12, file: !12, line: 26, type: !301, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !303, keyInstructions: true)
!301 = !DISubroutineType(types: !302)
!302 = !{!175, !175}
!303 = !{!299, !304}
!304 = !DILocalVariable(name: "e", scope: !300, file: !12, line: 27, type: !175)
!305 = !DILocation(line: 0, scope: !300, inlinedAt: !306)
!306 = distinct !DILocation(line: 141, column: 69, scope: !248, inlinedAt: !259)
!307 = !DILocation(line: 28, column: 12, scope: !300, inlinedAt: !306)
!308 = !DILocation(line: 28, column: 22, scope: !300, inlinedAt: !306, atomGroup: 1, atomRank: 1)
!309 = !DILocation(line: 31, column: 13, scope: !300, inlinedAt: !306)
!310 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !306, atomGroup: 56, atomRank: 2)
!311 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !306, atomGroup: 56, atomRank: 1)
!312 = !DILocation(line: 31, column: 11, scope: !300, inlinedAt: !306, atomGroup: 4, atomRank: 2)
!313 = !DILocation(line: 32, column: 5, scope: !300, inlinedAt: !306)
!314 = !DILocation(line: 32, column: 22, scope: !300, inlinedAt: !306)
!315 = !DILocation(line: 32, column: 35, scope: !300, inlinedAt: !306, atomGroup: 6, atomRank: 1)
!316 = !DILocation(line: 33, column: 14, scope: !317, inlinedAt: !306, atomGroup: 10, atomRank: 1)
!317 = distinct !DILexicalBlock(scope: !300, file: !12, line: 32, column: 88)
!318 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !306, atomGroup: 5, atomRank: 2)
!319 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !306, atomGroup: 5, atomRank: 1)
!320 = distinct !{!320, !313, !321}
!321 = !DILocation(line: 34, column: 5, scope: !300, inlinedAt: !306)
!322 = !DILocation(line: 141, column: 85, scope: !323, inlinedAt: !259)
!323 = distinct !DILexicalBlock(scope: !248, file: !12, line: 141, column: 84)
!324 = !DILocation(line: 141, column: 85, scope: !323, inlinedAt: !259, atomGroup: 15, atomRank: 2)
!325 = !DILocation(line: 141, column: 84, scope: !323, inlinedAt: !259, atomGroup: 15, atomRank: 1)
!326 = !DILocation(line: 142, column: 6, scope: !327, inlinedAt: !259)
!327 = distinct !DILexicalBlock(scope: !248, file: !12, line: 142, column: 6)
!328 = !DILocation(line: 142, column: 71, scope: !327, inlinedAt: !259, atomGroup: 17, atomRank: 2)
!329 = !DILocation(line: 142, column: 71, scope: !327, inlinedAt: !259, atomGroup: 17, atomRank: 1)
!330 = !DILocation(line: 143, column: 9, scope: !248, inlinedAt: !259, atomGroup: 19, atomRank: 2)
!331 = !DILocation(line: 143, column: 32, scope: !332, inlinedAt: !259, atomGroup: 20, atomRank: 2)
!332 = distinct !DILexicalBlock(scope: !248, file: !12, line: 143, column: 31)
!333 = !DILocation(line: 143, column: 31, scope: !332, inlinedAt: !259, atomGroup: 20, atomRank: 1)
!334 = !DILocation(line: 143, column: 49, scope: !248, inlinedAt: !259, atomGroup: 22, atomRank: 3)
!335 = !DILocation(line: 143, column: 72, scope: !248, inlinedAt: !259)
!336 = !DILocation(line: 144, column: 7, scope: !337, inlinedAt: !259, atomGroup: 23, atomRank: 2)
!337 = distinct !DILexicalBlock(scope: !248, file: !12, line: 144, column: 6)
!338 = !DILocation(line: 144, column: 11, scope: !337, inlinedAt: !259, atomGroup: 23, atomRank: 1)
!339 = !DILocation(line: 145, column: 19, scope: !248, inlinedAt: !259, atomGroup: 28, atomRank: 2)
!340 = !DILocation(line: 145, column: 19, scope: !248, inlinedAt: !259, atomGroup: 29, atomRank: 2)
!341 = !DILocation(line: 145, column: 19, scope: !248, inlinedAt: !259, atomGroup: 29, atomRank: 1)
!342 = !DILocation(line: 145, column: 31, scope: !248, inlinedAt: !259)
!343 = !DILocation(line: 145, column: 22, scope: !248, inlinedAt: !259)
!344 = !DILocation(line: 146, column: 28, scope: !248, inlinedAt: !259, atomGroup: 30, atomRank: 2)
!345 = !DILocation(line: 146, column: 3, scope: !248, inlinedAt: !259)
!346 = !DILocation(line: 146, column: 22, scope: !248, inlinedAt: !259, atomGroup: 30, atomRank: 1)
!347 = !DILocation(line: 146, column: 40, scope: !248, inlinedAt: !259)
!348 = !DILocation(line: 146, column: 31, scope: !248, inlinedAt: !259)
!349 = !DILocation(line: 147, column: 21, scope: !248, inlinedAt: !259)
!350 = !DILocation(line: 147, column: 12, scope: !248, inlinedAt: !259)
!351 = !DILocation(line: 147, column: 87, scope: !248, inlinedAt: !259)
!352 = !DILocation(line: 147, column: 3, scope: !248, inlinedAt: !259)
!353 = !DILocation(line: 148, column: 21, scope: !248, inlinedAt: !259)
!354 = !DILocation(line: 148, column: 12, scope: !248, inlinedAt: !259)
!355 = !DILocation(line: 148, column: 34, scope: !248, inlinedAt: !259)
!356 = !DILocation(line: 148, column: 3, scope: !248, inlinedAt: !259)
!357 = !DILocation(line: 148, column: 92, scope: !248, inlinedAt: !259)
!358 = !DILocation(line: 148, column: 92, scope: !248, inlinedAt: !259, atomGroup: 31, atomRank: 2)
!359 = !DILocation(line: 148, column: 92, scope: !248, inlinedAt: !259, atomGroup: 31, atomRank: 1)
!360 = !DILocation(line: 149, column: 2, scope: !241, inlinedAt: !259)
!361 = !DILocation(line: 139, column: 8, scope: !241, inlinedAt: !259, atomGroup: 6, atomRank: 2)
!362 = !DILocation(line: 139, column: 35, scope: !241, inlinedAt: !259, atomGroup: 6, atomRank: 1)
!363 = !DILocation(line: 139, column: 2, scope: !241, inlinedAt: !259, atomGroup: 7, atomRank: 1)
!364 = !DILocation(line: 150, column: 2, scope: !241, inlinedAt: !259)
!365 = !DILocation(line: 150, column: 16, scope: !366, inlinedAt: !259)
!366 = distinct !DILexicalBlock(scope: !241, file: !12, line: 150, column: 16)
!367 = !DILocation(line: 150, column: 30, scope: !366, inlinedAt: !259, atomGroup: 32, atomRank: 2)
!368 = !DILocation(line: 150, column: 30, scope: !366, inlinedAt: !259, atomGroup: 32, atomRank: 1)
!369 = !DILocation(line: 150, column: 47, scope: !366, inlinedAt: !259)
!370 = !DILocation(line: 150, column: 124, scope: !366, inlinedAt: !259)
!371 = !DILocation(line: 150, column: 138, scope: !366, inlinedAt: !259)
!372 = !DILocation(line: 150, column: 38, scope: !366, inlinedAt: !259)
!373 = !DILocation(line: 151, column: 1, scope: !241, inlinedAt: !259)
!374 = !DILocation(line: 161, column: 10, scope: !375)
!375 = distinct !DILexicalBlock(scope: !238, file: !12, line: 161, column: 9)
!376 = !DILocation(line: 161, column: 10, scope: !375, atomGroup: 4, atomRank: 2)
!377 = !DILocation(line: 161, column: 9, scope: !375, atomGroup: 4, atomRank: 1)
!378 = !DILocation(line: 164, column: 5, scope: !238)
!379 = !DILocation(line: 165, column: 17, scope: !238, atomGroup: 6, atomRank: 2)
!380 = !DILocation(line: 165, column: 15, scope: !238, atomGroup: 6, atomRank: 1)
!381 = !DILocation(line: 166, column: 5, scope: !238)
!382 = !DILocation(line: 167, column: 9, scope: !383)
!383 = distinct !DILexicalBlock(scope: !238, file: !12, line: 167, column: 9)
!384 = !DILocation(line: 167, column: 24, scope: !383, atomGroup: 7, atomRank: 2)
!385 = !DILocation(line: 167, column: 24, scope: !383, atomGroup: 7, atomRank: 1)
!386 = !DILocation(line: 168, column: 18, scope: !387)
!387 = distinct !DILexicalBlock(scope: !383, file: !12, line: 167, column: 29)
!388 = !DILocation(line: 168, column: 73, scope: !387)
!389 = !DILocation(line: 168, column: 9, scope: !387)
!390 = !DILocation(line: 169, column: 5, scope: !387)
!391 = !DILocation(line: 170, column: 1, scope: !238, atomGroup: 8, atomRank: 1)
!392 = !DISubprogram(name: "PortExtras_Dir", scope: !12, file: !12, line: 41, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubroutineType(types: !394)
!394 = !{!7, !234, !234, !175, !5}
!395 = !DISubprogram(name: "PortSongs_Mp3Start", scope: !12, file: !12, line: 44, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubroutineType(types: !397)
!397 = !{null, !234}
!398 = !DISubprogram(name: "PortSongs_Mp3Made", scope: !12, file: !12, line: 45, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubroutineType(types: !400)
!400 = !{!7}
!401 = distinct !DIAssignID()
!402 = !DILocation(line: 0, scope: !161)
!403 = distinct !DIAssignID()
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 0, scope: !186)
!406 = distinct !DIAssignID()
!407 = !DILocation(line: 0, scope: !199)
!408 = !DILocation(line: 87, column: 5, scope: !161)
!409 = !DILocation(line: 88, column: 5, scope: !161)
!410 = !DILocation(line: 92, column: 5, scope: !161)
!411 = !DILocation(line: 93, column: 10, scope: !161, atomGroup: 1, atomRank: 2)
!412 = !DILocation(line: 94, column: 30, scope: !161, atomGroup: 61, atomRank: 1)
!413 = !DILocation(line: 94, column: 33, scope: !161)
!414 = !DILocation(line: 94, column: 63, scope: !161)
!415 = !DILocation(line: 94, column: 5, scope: !161, atomGroup: 97, atomRank: 1)
!416 = !DILocation(line: 96, column: 13, scope: !417)
!417 = distinct !DILexicalBlock(scope: !184, file: !12, line: 96, column: 13)
!418 = !DILocation(line: 96, column: 29, scope: !417, atomGroup: 4, atomRank: 1)
!419 = !DILocation(line: 99, column: 15, scope: !184, atomGroup: 9, atomRank: 2)
!420 = !DILocation(line: 0, scope: !184)
!421 = !DILocation(line: 100, column: 17, scope: !422, atomGroup: 10, atomRank: 2)
!422 = distinct !DILexicalBlock(scope: !184, file: !12, line: 100, column: 13)
!423 = !DILocation(line: 100, column: 17, scope: !422, atomGroup: 10, atomRank: 1)
!424 = !DILocation(line: 103, column: 14, scope: !184, atomGroup: 12, atomRank: 1)
!425 = !DILocation(line: 0, scope: !300, inlinedAt: !426)
!426 = distinct !DILocation(line: 106, column: 26, scope: !186)
!427 = !DILocation(line: 28, column: 5, scope: !300, inlinedAt: !426)
!428 = !DILocation(line: 28, column: 12, scope: !300, inlinedAt: !426)
!429 = !DILocation(line: 28, column: 22, scope: !300, inlinedAt: !426, atomGroup: 1, atomRank: 1)
!430 = !DILocation(line: 29, column: 10, scope: !431, inlinedAt: !426, atomGroup: 3, atomRank: 2)
!431 = distinct !DILexicalBlock(scope: !300, file: !12, line: 28, column: 37)
!432 = distinct !{!432, !427, !433}
!433 = !DILocation(line: 30, column: 5, scope: !300, inlinedAt: !426)
!434 = !DILocation(line: 31, column: 13, scope: !300, inlinedAt: !426)
!435 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !426, atomGroup: 56, atomRank: 2)
!436 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !426, atomGroup: 56, atomRank: 1)
!437 = !DILocation(line: 31, column: 11, scope: !300, inlinedAt: !426, atomGroup: 4, atomRank: 2)
!438 = !DILocation(line: 32, column: 5, scope: !300, inlinedAt: !426)
!439 = !DILocation(line: 32, column: 22, scope: !300, inlinedAt: !426)
!440 = !DILocation(line: 32, column: 35, scope: !300, inlinedAt: !426, atomGroup: 6, atomRank: 1)
!441 = !DILocation(line: 33, column: 14, scope: !317, inlinedAt: !426, atomGroup: 10, atomRank: 1)
!442 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !426, atomGroup: 5, atomRank: 2)
!443 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !426, atomGroup: 5, atomRank: 1)
!444 = distinct !{!444, !438, !445}
!445 = !DILocation(line: 34, column: 5, scope: !300, inlinedAt: !426)
!446 = !DILocation(line: 106, column: 13, scope: !186)
!447 = !DILocation(line: 107, column: 24, scope: !186, atomGroup: 14, atomRank: 2)
!448 = !DILocation(line: 108, column: 23, scope: !194, atomGroup: 15, atomRank: 1)
!449 = !DILocation(line: 108, column: 52, scope: !194)
!450 = !DILocation(line: 108, column: 45, scope: !194)
!451 = !DILocation(line: 108, column: 57, scope: !194, atomGroup: 17, atomRank: 2)
!452 = !DILocation(line: 108, column: 64, scope: !194, atomGroup: 17, atomRank: 1)
!453 = !DILocation(line: 108, column: 68, scope: !194)
!454 = !DILocation(line: 108, column: 88, scope: !194, atomGroup: 18, atomRank: 2)
!455 = !DILocation(line: 108, column: 95, scope: !194, atomGroup: 18, atomRank: 1)
!456 = !DILocation(line: 108, column: 99, scope: !194)
!457 = !DILocation(line: 108, column: 119, scope: !194, atomGroup: 19, atomRank: 2)
!458 = !DILocation(line: 108, column: 126, scope: !194, atomGroup: 19, atomRank: 1)
!459 = !DILocation(line: 109, column: 17, scope: !194)
!460 = !DILocation(line: 109, column: 29, scope: !194, atomGroup: 20, atomRank: 2)
!461 = !DILocation(line: 108, column: 126, scope: !194, atomGroup: 20, atomRank: 1)
!462 = !DILocation(line: 111, column: 56, scope: !193)
!463 = !DILocation(line: 111, column: 17, scope: !193)
!464 = !DILocation(line: 112, column: 17, scope: !193)
!465 = !DILocation(line: 113, column: 26, scope: !466, atomGroup: 21, atomRank: 2)
!466 = distinct !DILexicalBlock(scope: !193, file: !12, line: 113, column: 21)
!467 = !DILocation(line: 0, scope: !193)
!468 = !DILocation(line: 113, column: 45, scope: !466, atomGroup: 22, atomRank: 2)
!469 = !DILocation(line: 113, column: 45, scope: !466, atomGroup: 22, atomRank: 1)
!470 = !DILocation(line: 116, column: 17, scope: !193)
!471 = !DILocation(line: 106, column: 19, scope: !186, atomGroup: 13, atomRank: 1)
!472 = !DILocation(line: 0, scope: !300, inlinedAt: !473)
!473 = distinct !DILocation(line: 119, column: 28, scope: !186)
!474 = !DILocation(line: 28, column: 5, scope: !300, inlinedAt: !473)
!475 = !DILocation(line: 28, column: 12, scope: !300, inlinedAt: !473)
!476 = !DILocation(line: 28, column: 22, scope: !300, inlinedAt: !473, atomGroup: 1, atomRank: 1)
!477 = !DILocation(line: 31, column: 13, scope: !300, inlinedAt: !473)
!478 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !473, atomGroup: 56, atomRank: 2)
!479 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !473, atomGroup: 56, atomRank: 1)
!480 = !DILocation(line: 31, column: 11, scope: !300, inlinedAt: !473, atomGroup: 4, atomRank: 2)
!481 = !DILocation(line: 32, column: 5, scope: !300, inlinedAt: !473)
!482 = !DILocation(line: 32, column: 22, scope: !300, inlinedAt: !473)
!483 = !DILocation(line: 32, column: 35, scope: !300, inlinedAt: !473, atomGroup: 6, atomRank: 1)
!484 = !DILocation(line: 33, column: 14, scope: !317, inlinedAt: !473, atomGroup: 10, atomRank: 1)
!485 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !473, atomGroup: 5, atomRank: 2)
!486 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !473, atomGroup: 5, atomRank: 1)
!487 = distinct !{!487, !481, !488}
!488 = !DILocation(line: 34, column: 5, scope: !300, inlinedAt: !473)
!489 = !DILocation(line: 119, column: 13, scope: !186)
!490 = !DILocation(line: 120, column: 9, scope: !184)
!491 = !DILocation(line: 94, column: 5, scope: !161, atomGroup: 3, atomRank: 1)
!492 = !DILocation(line: 123, column: 9, scope: !493)
!493 = distinct !DILexicalBlock(scope: !494, file: !12, line: 122, column: 28)
!494 = distinct !DILexicalBlock(scope: !161, file: !12, line: 122, column: 9)
!495 = !DILocation(line: 124, column: 5, scope: !493)
!496 = !DILocation(line: 127, column: 17, scope: !196, atomGroup: 26, atomRank: 2)
!497 = !DILocation(line: 0, scope: !196)
!498 = !DILocation(line: 128, column: 23, scope: !200, atomGroup: 62, atomRank: 1)
!499 = !DILocation(line: 128, column: 9, scope: !201, atomGroup: 63, atomRank: 1)
!500 = !DILocation(line: 128, column: 23, scope: !200, atomGroup: 28, atomRank: 1)
!501 = !DILocation(line: 128, column: 9, scope: !201)
!502 = !DILocation(line: 129, column: 13, scope: !199)
!503 = !DILocation(line: 130, column: 37, scope: !199)
!504 = !DILocation(line: 130, column: 13, scope: !199)
!505 = !DILocation(line: 131, column: 13, scope: !199)
!506 = !DILocation(line: 132, column: 9, scope: !200)
!507 = !DILocation(line: 128, column: 29, scope: !200, atomGroup: 30, atomRank: 2)
!508 = !DILocation(line: 128, column: 9, scope: !201, atomGroup: 29, atomRank: 1)
!509 = distinct !{!509, !501, !510}
!510 = !DILocation(line: 132, column: 9, scope: !201)
!511 = !DILocation(line: 134, column: 1, scope: !161)
!512 = !DILocation(line: 134, column: 1, scope: !161, atomGroup: 32, atomRank: 1)
!513 = distinct !DISubprogram(name: "fprintf", scope: !171, file: !171, line: 343, type: !514, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !516, keyInstructions: true)
!514 = !DISubroutineType(cc: DW_CC_nocall, types: !515)
!515 = !{!7, !169, !234, null}
!516 = !{!517, !518, !519, !520}
!517 = !DILocalVariable(name: "__stream", arg: 1, scope: !513, file: !171, line: 343, type: !169)
!518 = !DILocalVariable(name: "__format", arg: 2, scope: !513, file: !171, line: 343, type: !234)
!519 = !DILocalVariable(name: "__retval", scope: !513, file: !171, line: 345, type: !7)
!520 = !DILocalVariable(name: "__local_argv", scope: !513, file: !171, line: 346, type: !521)
!521 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !12, baseType: !175)
!522 = distinct !DIAssignID()
!523 = !DILocation(line: 0, scope: !513)
!524 = !DILocation(line: 346, column: 3, scope: !513)
!525 = !DILocation(line: 346, column: 35, scope: !513)
!526 = !DILocation(line: 347, column: 52, scope: !513)
!527 = !DILocation(line: 347, column: 14, scope: !513, atomGroup: 1, atomRank: 2)
!528 = !DILocation(line: 348, column: 3, scope: !513)
!529 = !DILocation(line: 350, column: 1, scope: !513)
!530 = !DILocation(line: 349, column: 3, scope: !513, atomGroup: 3, atomRank: 1)
!531 = !DISubprogram(name: "__acrt_iob_func", scope: !171, file: !171, line: 80, type: !532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!532 = !DISubroutineType(types: !533)
!533 = !{!169, !5}
!534 = distinct !DISubprogram(name: "PortSongs_Refresh", scope: !12, file: !12, line: 176, type: !162, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !535, keyInstructions: true)
!535 = !{!536, !537}
!536 = !DILocalVariable(name: "made", scope: !534, file: !12, line: 178, type: !7)
!537 = !DILocalVariable(name: "had", scope: !534, file: !12, line: 178, type: !7)
!538 = !DILocation(line: 178, column: 21, scope: !534, atomGroup: 1, atomRank: 2)
!539 = !DILocation(line: 0, scope: !534)
!540 = !DILocation(line: 180, column: 10, scope: !541)
!541 = distinct !DILexicalBlock(scope: !534, file: !12, line: 180, column: 9)
!542 = !DILocation(line: 180, column: 16, scope: !541, atomGroup: 2, atomRank: 1)
!543 = !DILocation(line: 180, column: 38, scope: !541)
!544 = !DILocation(line: 180, column: 38, scope: !541, atomGroup: 4, atomRank: 2)
!545 = !DILocation(line: 180, column: 35, scope: !541, atomGroup: 4, atomRank: 1)
!546 = !DILocation(line: 183, column: 12, scope: !534, atomGroup: 6, atomRank: 2)
!547 = !DILocation(line: 184, column: 17, scope: !548)
!548 = distinct !DILexicalBlock(scope: !534, file: !12, line: 184, column: 9)
!549 = !DILocation(line: 184, column: 14, scope: !548, atomGroup: 7, atomRank: 2)
!550 = !DILocation(line: 184, column: 14, scope: !548, atomGroup: 7, atomRank: 1)
!551 = !DILocation(line: 187, column: 15, scope: !534, atomGroup: 9, atomRank: 1)
!552 = !DILocation(line: 188, column: 5, scope: !534)
!553 = !DILocation(line: 189, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !534, file: !12, line: 189, column: 9)
!555 = !DILocation(line: 189, column: 24, scope: !554, atomGroup: 10, atomRank: 2)
!556 = !DILocation(line: 189, column: 24, scope: !554, atomGroup: 10, atomRank: 1)
!557 = !DILocation(line: 190, column: 18, scope: !558)
!558 = distinct !DILexicalBlock(scope: !554, file: !12, line: 189, column: 31)
!559 = !DILocation(line: 190, column: 97, scope: !558)
!560 = !DILocation(line: 190, column: 112, scope: !558)
!561 = !DILocation(line: 190, column: 9, scope: !558)
!562 = !DILocation(line: 191, column: 5, scope: !558)
!563 = !DILocation(line: 192, column: 1, scope: !534, atomGroup: 11, atomRank: 1)
!564 = !DISubprogram(name: "Port_NetSession", scope: !12, file: !12, line: 177, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = distinct !DISubprogram(name: "PortSongs_Name", scope: !12, file: !12, line: 194, type: !566, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !568, keyInstructions: true)
!566 = !DISubroutineType(types: !567)
!567 = !{!234, !7}
!568 = !{!569}
!569 = !DILocalVariable(name: "index", arg: 1, scope: !565, file: !12, line: 194, type: !7)
!570 = !DILocation(line: 0, scope: !565)
!571 = !DILocation(line: 195, column: 18, scope: !565, atomGroup: 2, atomRank: 2)
!572 = !DILocation(line: 195, column: 23, scope: !565, atomGroup: 2, atomRank: 1)
!573 = !DILocation(line: 195, column: 5, scope: !565, atomGroup: 1, atomRank: 1)
!574 = distinct !DISubprogram(name: "PortSongs_Count", scope: !12, file: !12, line: 198, type: !399, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!575 = !DILocation(line: 199, column: 12, scope: !574, atomGroup: 1, atomRank: 2)
!576 = !DILocation(line: 199, column: 5, scope: !574, atomGroup: 1, atomRank: 1)
!577 = distinct !DISubprogram(name: "PortSongs_Offset", scope: !12, file: !12, line: 202, type: !578, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !580, keyInstructions: true)
!578 = !DISubroutineType(types: !579)
!579 = !{!7, !7}
!580 = !{!581}
!581 = !DILocalVariable(name: "index", arg: 1, scope: !577, file: !12, line: 202, type: !7)
!582 = !DILocation(line: 0, scope: !577)
!583 = !DILocation(line: 203, column: 15, scope: !584, atomGroup: 1, atomRank: 2)
!584 = distinct !DILexicalBlock(scope: !577, file: !12, line: 203, column: 9)
!585 = !DILocation(line: 203, column: 19, scope: !584, atomGroup: 1, atomRank: 1)
!586 = !DILocation(line: 206, column: 12, scope: !577)
!587 = !DILocation(line: 206, column: 12, scope: !577, atomGroup: 4, atomRank: 2)
!588 = !DILocation(line: 206, column: 5, scope: !577, atomGroup: 4, atomRank: 1)
!589 = !DILocation(line: 207, column: 1, scope: !577, atomGroup: 5, atomRank: 1)
!590 = distinct !DISubprogram(name: "PortSongs_StoryBattleBgm", scope: !12, file: !12, line: 211, type: !591, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !593, keyInstructions: true)
!591 = !DISubroutineType(types: !592)
!592 = !{!7, !234}
!593 = !{!594, !595, !596, !597, !598, !599}
!594 = !DILocalVariable(name: "chapter", arg: 1, scope: !590, file: !12, line: 211, type: !234)
!595 = !DILocalVariable(name: "path", scope: !590, file: !12, line: 212, type: !128)
!596 = !DILocalVariable(name: "line", scope: !590, file: !12, line: 212, type: !167)
!597 = !DILocalVariable(name: "f", scope: !590, file: !12, line: 212, type: !169)
!598 = !DILocalVariable(name: "i", scope: !590, file: !12, line: 212, type: !7)
!599 = !DILocalVariable(name: "bar", scope: !600, file: !12, line: 216, type: !175)
!600 = distinct !DILexicalBlock(scope: !590, file: !12, line: 216, column: 35)
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 0, scope: !590)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 212, column: 2, scope: !590)
!605 = !DILocation(line: 213, column: 6, scope: !606, atomGroup: 1, atomRank: 2)
!606 = distinct !DILexicalBlock(scope: !590, file: !12, line: 213, column: 5)
!607 = !DILocation(line: 213, column: 13, scope: !606, atomGroup: 1, atomRank: 1)
!608 = !DILocation(line: 213, column: 16, scope: !606)
!609 = !DILocation(line: 213, column: 16, scope: !606, atomGroup: 2, atomRank: 2)
!610 = !DILocation(line: 213, column: 13, scope: !606, atomGroup: 2, atomRank: 1)
!611 = !DILocation(line: 214, column: 2, scope: !590)
!612 = !DILocation(line: 214, column: 19, scope: !590)
!613 = !DILocation(line: 215, column: 4, scope: !590, atomGroup: 4, atomRank: 2)
!614 = !DILocation(line: 215, column: 24, scope: !615, atomGroup: 5, atomRank: 2)
!615 = distinct !DILexicalBlock(scope: !590, file: !12, line: 215, column: 23)
!616 = !DILocation(line: 215, column: 23, scope: !615, atomGroup: 5, atomRank: 1)
!617 = !DILocation(line: 216, column: 8, scope: !590)
!618 = !DILocation(line: 216, column: 2, scope: !590, atomGroup: 66, atomRank: 1)
!619 = !DILocation(line: 216, column: 2, scope: !590, atomGroup: 67, atomRank: 1)
!620 = !DILocation(line: 216, column: 48, scope: !621)
!621 = distinct !DILexicalBlock(scope: !600, file: !12, line: 216, column: 48)
!622 = !DILocation(line: 216, column: 55, scope: !621, atomGroup: 9, atomRank: 2)
!623 = !DILocation(line: 216, column: 55, scope: !621, atomGroup: 9, atomRank: 1)
!624 = !DILocation(line: 216, column: 74, scope: !600, atomGroup: 11, atomRank: 2)
!625 = !DILocation(line: 0, scope: !600)
!626 = !DILocation(line: 216, column: 95, scope: !627, atomGroup: 12, atomRank: 2)
!627 = distinct !DILexicalBlock(scope: !600, file: !12, line: 216, column: 94)
!628 = !DILocation(line: 216, column: 94, scope: !627, atomGroup: 12, atomRank: 1)
!629 = !DILocation(line: 216, column: 114, scope: !600, atomGroup: 14, atomRank: 1)
!630 = !DILocation(line: 0, scope: !300, inlinedAt: !631)
!631 = distinct !DILocation(line: 217, column: 13, scope: !632)
!632 = distinct !DILexicalBlock(scope: !600, file: !12, line: 217, column: 6)
!633 = !DILocation(line: 28, column: 5, scope: !300, inlinedAt: !631)
!634 = !DILocation(line: 28, column: 12, scope: !300, inlinedAt: !631)
!635 = !DILocation(line: 28, column: 22, scope: !300, inlinedAt: !631, atomGroup: 1, atomRank: 1)
!636 = !DILocation(line: 29, column: 10, scope: !431, inlinedAt: !631, atomGroup: 3, atomRank: 2)
!637 = distinct !{!637, !633, !638}
!638 = !DILocation(line: 30, column: 5, scope: !300, inlinedAt: !631)
!639 = !DILocation(line: 31, column: 13, scope: !300, inlinedAt: !631)
!640 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !631, atomGroup: 56, atomRank: 2)
!641 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !631, atomGroup: 56, atomRank: 1)
!642 = !DILocation(line: 31, column: 11, scope: !300, inlinedAt: !631, atomGroup: 4, atomRank: 2)
!643 = !DILocation(line: 32, column: 5, scope: !300, inlinedAt: !631)
!644 = !DILocation(line: 32, column: 22, scope: !300, inlinedAt: !631)
!645 = !DILocation(line: 32, column: 35, scope: !300, inlinedAt: !631, atomGroup: 6, atomRank: 1)
!646 = !DILocation(line: 33, column: 14, scope: !317, inlinedAt: !631, atomGroup: 10, atomRank: 1)
!647 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !631, atomGroup: 5, atomRank: 2)
!648 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !631, atomGroup: 5, atomRank: 1)
!649 = distinct !{!649, !643, !650}
!650 = !DILocation(line: 34, column: 5, scope: !300, inlinedAt: !631)
!651 = !DILocation(line: 217, column: 6, scope: !632)
!652 = !DILocation(line: 217, column: 6, scope: !632, atomGroup: 16, atomRank: 2)
!653 = !DILocation(line: 217, column: 6, scope: !632, atomGroup: 16, atomRank: 1)
!654 = !DILocation(line: 0, scope: !300, inlinedAt: !655)
!655 = distinct !DILocation(line: 218, column: 7, scope: !600)
!656 = !DILocation(line: 28, column: 12, scope: !300, inlinedAt: !655)
!657 = !DILocation(line: 28, column: 22, scope: !300, inlinedAt: !655, atomGroup: 1, atomRank: 1)
!658 = !DILocation(line: 31, column: 13, scope: !300, inlinedAt: !655)
!659 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !655, atomGroup: 56, atomRank: 2)
!660 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !655, atomGroup: 56, atomRank: 1)
!661 = !DILocation(line: 31, column: 11, scope: !300, inlinedAt: !655, atomGroup: 4, atomRank: 2)
!662 = !DILocation(line: 32, column: 5, scope: !300, inlinedAt: !655)
!663 = !DILocation(line: 32, column: 22, scope: !300, inlinedAt: !655)
!664 = !DILocation(line: 32, column: 35, scope: !300, inlinedAt: !655, atomGroup: 6, atomRank: 1)
!665 = !DILocation(line: 33, column: 14, scope: !317, inlinedAt: !655, atomGroup: 10, atomRank: 1)
!666 = !DILocation(line: 32, column: 14, scope: !300, inlinedAt: !655, atomGroup: 5, atomRank: 2)
!667 = !DILocation(line: 32, column: 18, scope: !300, inlinedAt: !655, atomGroup: 5, atomRank: 1)
!668 = distinct !{!668, !662, !669}
!669 = !DILocation(line: 34, column: 5, scope: !300, inlinedAt: !655)
!670 = !DILocation(line: 219, column: 13, scope: !671)
!671 = distinct !DILexicalBlock(scope: !672, file: !12, line: 219, column: 3)
!672 = distinct !DILexicalBlock(scope: !600, file: !12, line: 219, column: 3)
!673 = !DILocation(line: 219, column: 12, scope: !671, atomGroup: 64, atomRank: 1)
!674 = !DILocation(line: 219, column: 3, scope: !672, atomGroup: 65, atomRank: 1)
!675 = !DILocation(line: 219, column: 29, scope: !671, atomGroup: 24, atomRank: 2)
!676 = !DILocation(line: 219, column: 12, scope: !671, atomGroup: 20, atomRank: 1)
!677 = !DILocation(line: 219, column: 3, scope: !672, atomGroup: 21, atomRank: 1)
!678 = distinct !{!678, !679, !680}
!679 = !DILocation(line: 219, column: 3, scope: !672)
!680 = !DILocation(line: 219, column: 96, scope: !672)
!681 = !DILocation(line: 219, column: 43, scope: !682)
!682 = distinct !DILexicalBlock(scope: !671, file: !12, line: 219, column: 35)
!683 = !DILocation(line: 219, column: 36, scope: !682)
!684 = !DILocation(line: 219, column: 36, scope: !682, atomGroup: 22, atomRank: 2)
!685 = !DILocation(line: 219, column: 35, scope: !682, atomGroup: 22, atomRank: 1)
!686 = !DILocation(line: 219, column: 59, scope: !687)
!687 = distinct !DILexicalBlock(scope: !682, file: !12, line: 219, column: 58)
!688 = !DILocation(line: 219, column: 76, scope: !687)
!689 = !DILocation(line: 219, column: 76, scope: !687, atomGroup: 23, atomRank: 2)
!690 = !DILocation(line: 216, column: 2, scope: !590, atomGroup: 7, atomRank: 1)
!691 = !DILocation(line: 216, column: 2, scope: !590, atomGroup: 8, atomRank: 1)
!692 = !DILocation(line: 221, column: 2, scope: !590)
!693 = !DILocation(line: 221, column: 12, scope: !590, atomGroup: 26, atomRank: 1)
!694 = !DILocation(line: 222, column: 1, scope: !590)
!695 = !DILocation(line: 222, column: 1, scope: !590, atomGroup: 27, atomRank: 1)
!696 = distinct !DISubprogram(name: "snprintf", scope: !171, file: !171, line: 437, type: !697, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !699, keyInstructions: true)
!697 = !DISubroutineType(types: !698)
!698 = !{!7, !175, !190, !234, null}
!699 = !{!700, !701, !702, !703, !704}
!700 = !DILocalVariable(name: "__stream", arg: 1, scope: !696, file: !171, line: 437, type: !175)
!701 = !DILocalVariable(name: "__n", arg: 2, scope: !696, file: !171, line: 437, type: !190)
!702 = !DILocalVariable(name: "__format", arg: 3, scope: !696, file: !171, line: 437, type: !234)
!703 = !DILocalVariable(name: "__retval", scope: !696, file: !171, line: 439, type: !7)
!704 = !DILocalVariable(name: "__local_argv", scope: !696, file: !171, line: 440, type: !521)
!705 = distinct !DIAssignID()
!706 = !DILocation(line: 0, scope: !696)
!707 = !DILocation(line: 440, column: 3, scope: !696)
!708 = !DILocation(line: 440, column: 35, scope: !696)
!709 = !DILocation(line: 441, column: 58, scope: !696)
!710 = !DILocation(line: 441, column: 14, scope: !696, atomGroup: 1, atomRank: 2)
!711 = !DILocation(line: 442, column: 3, scope: !696)
!712 = !DILocation(line: 444, column: 1, scope: !696)
!713 = !DILocation(line: 443, column: 3, scope: !696, atomGroup: 3, atomRank: 1)
!714 = !DISubprogram(name: "fopen", scope: !171, file: !171, line: 654, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubroutineType(types: !716)
!716 = !{!169, !717, !717}
!717 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !234)
!718 = !DISubprogram(name: "fgets", scope: !171, file: !171, line: 647, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{!175, !721, !7, !722}
!721 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !175)
!722 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !169)
!723 = !DISubprogram(name: "strchr", scope: !724, file: !724, line: 68, type: !725, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!725 = !DISubroutineType(types: !726)
!726 = !{!175, !234, !7}
!727 = !DISubprogram(name: "strcmp", scope: !724, file: !724, line: 63, type: !728, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!728 = !DISubroutineType(types: !729)
!729 = !{!7, !234, !234}
!730 = !DISubprogram(name: "fclose", scope: !171, file: !171, line: 633, type: !731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!731 = !DISubroutineType(types: !732)
!732 = !{!7, !169}
!733 = distinct !DISubprogram(name: "PortSongs_StoryBgm", scope: !12, file: !12, line: 230, type: !734, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !736, keyInstructions: true)
!734 = !DISubroutineType(types: !735)
!735 = !{!7, !234, !7, !7}
!736 = !{!737, !738, !739, !740, !741, !742, !743, !744, !745, !749, !752, !757, !758, !759, !760}
!737 = !DILocalVariable(name: "chapter", arg: 1, scope: !733, file: !12, line: 230, type: !234)
!738 = !DILocalVariable(name: "saga", arg: 2, scope: !733, file: !12, line: 230, type: !7)
!739 = !DILocalVariable(name: "title", arg: 3, scope: !733, file: !12, line: 230, type: !7)
!740 = !DILocalVariable(name: "path", scope: !733, file: !12, line: 231, type: !128)
!741 = !DILocalVariable(name: "f", scope: !733, file: !12, line: 231, type: !169)
!742 = !DILocalVariable(name: "i", scope: !733, file: !12, line: 231, type: !7)
!743 = !DILocalVariable(name: "pass", scope: !733, file: !12, line: 231, type: !7)
!744 = !DILocalVariable(name: "p", scope: !733, file: !12, line: 231, type: !7)
!745 = !DILocalVariable(name: "durationMs", scope: !746, file: !12, line: 233, type: !7)
!746 = distinct !DILexicalBlock(scope: !747, file: !12, line: 232, column: 27)
!747 = distinct !DILexicalBlock(scope: !748, file: !12, line: 232, column: 2)
!748 = distinct !DILexicalBlock(scope: !733, file: !12, line: 232, column: 2)
!749 = !DILocalVariable(name: "profile", scope: !750, file: !12, line: 235, type: !7)
!750 = distinct !DILexicalBlock(scope: !751, file: !12, line: 235, column: 8)
!751 = distinct !DILexicalBlock(scope: !746, file: !12, line: 234, column: 6)
!752 = !DILocalVariable(name: "h", scope: !753, file: !12, line: 236, type: !754)
!753 = distinct !DILexicalBlock(scope: !746, file: !12, line: 236, column: 37)
!754 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 128, elements: !755)
!755 = !{!756}
!756 = !DISubrange(count: 16)
!757 = !DILocalVariable(name: "valid", scope: !753, file: !12, line: 236, type: !7)
!758 = !DILocalVariable(name: "rate", scope: !753, file: !12, line: 236, type: !5)
!759 = !DILocalVariable(name: "samples", scope: !753, file: !12, line: 236, type: !5)
!760 = !DILocalVariable(name: "ms", scope: !761, file: !12, line: 236, type: !6)
!761 = distinct !DILexicalBlock(scope: !762, file: !12, line: 236, column: 337)
!762 = distinct !DILexicalBlock(scope: !753, file: !12, line: 236, column: 312)
!763 = distinct !DIAssignID()
!764 = !DILocation(line: 0, scope: !733)
!765 = distinct !DIAssignID()
!766 = !DILocation(line: 0, scope: !753)
!767 = !DILocation(line: 231, column: 2, scope: !733)
!768 = !DILocation(line: 231, column: 44, scope: !733, atomGroup: 2, atomRank: 1)
!769 = !DILocation(line: 0, scope: !746)
!770 = !DILocation(line: 234, column: 26, scope: !771, atomGroup: 77, atomRank: 1)
!771 = distinct !DILexicalBlock(scope: !772, file: !12, line: 234, column: 18)
!772 = distinct !DILexicalBlock(scope: !751, file: !12, line: 234, column: 14)
!773 = !DILocation(line: 234, column: 29, scope: !771)
!774 = !DILocation(line: 234, column: 29, scope: !771, atomGroup: 78, atomRank: 2)
!775 = !DILocation(line: 234, column: 37, scope: !771, atomGroup: 78, atomRank: 1)
!776 = !DILocation(line: 234, column: 39, scope: !771)
!777 = !DILocation(line: 234, column: 39, scope: !771, atomGroup: 79, atomRank: 2)
!778 = !DILocation(line: 234, column: 58, scope: !771, atomGroup: 79, atomRank: 1)
!779 = !DILocation(line: 234, column: 60, scope: !771)
!780 = !DILocation(line: 234, column: 60, scope: !771, atomGroup: 80, atomRank: 2)
!781 = !DILocation(line: 234, column: 58, scope: !771, atomGroup: 80, atomRank: 1)
!782 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !783, atomGroup: 81, atomRank: 2)
!783 = distinct !DILocation(line: 234, column: 160, scope: !772)
!784 = !DILocation(line: 0, scope: !271, inlinedAt: !783)
!785 = !DILocation(line: 23, column: 14, scope: !271, inlinedAt: !783, atomGroup: 82, atomRank: 2)
!786 = !DILocation(line: 23, column: 12, scope: !271, inlinedAt: !783, atomGroup: 82, atomRank: 1)
!787 = !DILocation(line: 234, column: 90, scope: !772)
!788 = !DILocation(line: 236, column: 5, scope: !746, atomGroup: 83, atomRank: 2)
!789 = !DILocation(line: 236, column: 26, scope: !790, atomGroup: 84, atomRank: 2)
!790 = distinct !DILexicalBlock(scope: !746, file: !12, line: 236, column: 25)
!791 = !DILocation(line: 236, column: 25, scope: !790, atomGroup: 84, atomRank: 1)
!792 = !DILocation(line: 236, column: 38, scope: !753)
!793 = !DILocation(line: 236, column: 68, scope: !753)
!794 = !DILocation(line: 236, column: 83, scope: !753, atomGroup: 85, atomRank: 2)
!795 = !DILocation(line: 236, column: 87, scope: !753, atomGroup: 85, atomRank: 1)
!796 = !DILocation(line: 236, column: 118, scope: !753)
!797 = !DILocation(line: 236, column: 131, scope: !798, atomGroup: 86, atomRank: 1)
!798 = distinct !DILexicalBlock(scope: !753, file: !12, line: 236, column: 131)
!799 = !DILocation(line: 236, column: 110, scope: !753)
!800 = !DILocation(line: 236, column: 114, scope: !753)
!801 = !DILocation(line: 236, column: 441, scope: !746)
!802 = !DILocation(line: 0, scope: !750)
!803 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !804, atomGroup: 1, atomRank: 2)
!804 = distinct !DILocation(line: 235, column: 126, scope: !750)
!805 = !DILocation(line: 0, scope: !271, inlinedAt: !804)
!806 = !DILocation(line: 23, column: 14, scope: !271, inlinedAt: !804, atomGroup: 3, atomRank: 2)
!807 = !DILocation(line: 23, column: 12, scope: !271, inlinedAt: !804, atomGroup: 3, atomRank: 1)
!808 = !DILocation(line: 235, column: 56, scope: !750)
!809 = !DILocation(line: 236, column: 5, scope: !746, atomGroup: 21, atomRank: 2)
!810 = !DILocation(line: 236, column: 26, scope: !790, atomGroup: 22, atomRank: 2)
!811 = !DILocation(line: 236, column: 25, scope: !790, atomGroup: 22, atomRank: 1)
!812 = !DILocation(line: 236, column: 83, scope: !753, atomGroup: 25, atomRank: 2)
!813 = !DILocation(line: 236, column: 87, scope: !753, atomGroup: 25, atomRank: 1)
!814 = !DILocation(line: 236, column: 131, scope: !798, atomGroup: 28, atomRank: 1)
!815 = !DILocation(line: 236, column: 172, scope: !753)
!816 = !DILocation(line: 236, column: 162, scope: !753)
!817 = !DILocation(line: 236, column: 176, scope: !753)
!818 = !DILocation(line: 236, column: 193, scope: !753)
!819 = !DILocation(line: 236, column: 183, scope: !753)
!820 = !DILocation(line: 236, column: 197, scope: !753)
!821 = !DILocation(line: 236, column: 181, scope: !753)
!822 = !DILocation(line: 236, column: 214, scope: !753)
!823 = !DILocation(line: 236, column: 204, scope: !753)
!824 = !DILocation(line: 236, column: 219, scope: !753)
!825 = !DILocation(line: 236, column: 202, scope: !753)
!826 = !DILocation(line: 236, column: 224, scope: !753)
!827 = !DILocation(line: 236, column: 223, scope: !753, atomGroup: 30, atomRank: 2)
!828 = !DILocation(line: 236, column: 322, scope: !762, atomGroup: 32, atomRank: 1)
!829 = !DILocation(line: 236, column: 249, scope: !753)
!830 = !DILocation(line: 236, column: 239, scope: !753)
!831 = !DILocation(line: 236, column: 254, scope: !753)
!832 = !DILocation(line: 236, column: 271, scope: !753)
!833 = !DILocation(line: 236, column: 261, scope: !753)
!834 = !DILocation(line: 236, column: 276, scope: !753)
!835 = !DILocation(line: 236, column: 259, scope: !753)
!836 = !DILocation(line: 236, column: 293, scope: !753)
!837 = !DILocation(line: 236, column: 283, scope: !753)
!838 = !DILocation(line: 236, column: 298, scope: !753)
!839 = !DILocation(line: 236, column: 281, scope: !753)
!840 = !DILocation(line: 236, column: 303, scope: !753)
!841 = !DILocation(line: 236, column: 302, scope: !753, atomGroup: 31, atomRank: 2)
!842 = !DILocation(line: 236, column: 387, scope: !761)
!843 = !DILocation(line: 236, column: 393, scope: !761)
!844 = !DILocation(line: 236, column: 392, scope: !761, atomGroup: 34, atomRank: 2)
!845 = !DILocation(line: 0, scope: !761)
!846 = !DILocation(line: 236, column: 408, scope: !847, atomGroup: 35, atomRank: 1)
!847 = distinct !DILexicalBlock(scope: !761, file: !12, line: 236, column: 401)
!848 = !DILocation(line: 236, column: 440, scope: !761)
!849 = !DILocation(line: 237, column: 13, scope: !850)
!850 = distinct !DILexicalBlock(scope: !851, file: !12, line: 237, column: 3)
!851 = distinct !DILexicalBlock(scope: !746, file: !12, line: 237, column: 3)
!852 = !DILocation(line: 237, column: 12, scope: !850, atomGroup: 70, atomRank: 1)
!853 = !DILocation(line: 237, column: 3, scope: !851, atomGroup: 71, atomRank: 1)
!854 = !DILocation(line: 237, column: 50, scope: !855)
!855 = distinct !DILexicalBlock(scope: !850, file: !12, line: 237, column: 37)
!856 = !DILocation(line: 237, column: 38, scope: !855)
!857 = !DILocation(line: 237, column: 38, scope: !855, atomGroup: 41, atomRank: 2)
!858 = !DILocation(line: 237, column: 37, scope: !855, atomGroup: 41, atomRank: 1)
!859 = !DILocation(line: 237, column: 93, scope: !855, atomGroup: 42, atomRank: 2)
!860 = !DILocation(line: 237, column: 74, scope: !855, atomGroup: 42, atomRank: 1)
!861 = !DILocation(line: 237, column: 31, scope: !850, atomGroup: 43, atomRank: 2)
!862 = !DILocation(line: 237, column: 12, scope: !850, atomGroup: 39, atomRank: 1)
!863 = !DILocation(line: 237, column: 3, scope: !851, atomGroup: 40, atomRank: 1)
!864 = distinct !{!864, !865, !866}
!865 = !DILocation(line: 237, column: 3, scope: !851)
!866 = !DILocation(line: 237, column: 94, scope: !851)
!867 = !DILocation(line: 238, column: 22, scope: !868, atomGroup: 45, atomRank: 2)
!868 = distinct !DILexicalBlock(scope: !746, file: !12, line: 238, column: 6)
!869 = !DILocation(line: 238, column: 22, scope: !868, atomGroup: 45, atomRank: 1)
!870 = !DILocation(line: 238, column: 52, scope: !746, atomGroup: 48, atomRank: 2)
!871 = !DILocation(line: 238, column: 52, scope: !746, atomGroup: 48, atomRank: 1)
!872 = !DILocation(line: 238, column: 64, scope: !746)
!873 = !DILocation(line: 238, column: 55, scope: !746)
!874 = !DILocation(line: 238, column: 150, scope: !746, atomGroup: 49, atomRank: 2)
!875 = !DILocation(line: 238, column: 145, scope: !746)
!876 = !DILocation(line: 238, column: 149, scope: !746, atomGroup: 49, atomRank: 1)
!877 = !DILocation(line: 238, column: 173, scope: !746)
!878 = !DILocation(line: 238, column: 183, scope: !746, atomGroup: 50, atomRank: 1)
!879 = !DILocation(line: 238, column: 214, scope: !746, atomGroup: 51, atomRank: 2)
!880 = !DILocation(line: 238, column: 195, scope: !746, atomGroup: 51, atomRank: 1)
!881 = !DILocation(line: 235, column: 43, scope: !882, atomGroup: 98, atomRank: 1)
!882 = distinct !DILexicalBlock(scope: !750, file: !12, line: 235, column: 36)
!883 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !804, atomGroup: 100, atomRank: 2)
!884 = !DILocation(line: 23, column: 14, scope: !271, inlinedAt: !804, atomGroup: 101, atomRank: 2)
!885 = !DILocation(line: 23, column: 12, scope: !271, inlinedAt: !804, atomGroup: 101, atomRank: 1)
!886 = !DILocation(line: 236, column: 5, scope: !746, atomGroup: 102, atomRank: 2)
!887 = !DILocation(line: 236, column: 26, scope: !790, atomGroup: 103, atomRank: 2)
!888 = !DILocation(line: 236, column: 25, scope: !790, atomGroup: 103, atomRank: 1)
!889 = !DILocation(line: 236, column: 83, scope: !753, atomGroup: 104, atomRank: 2)
!890 = !DILocation(line: 236, column: 87, scope: !753, atomGroup: 104, atomRank: 1)
!891 = !DILocation(line: 236, column: 131, scope: !798, atomGroup: 105, atomRank: 1)
!892 = !DILocation(line: 236, column: 131, scope: !798, atomGroup: 106, atomRank: 1)
!893 = !DILocation(line: 241, column: 13, scope: !733, atomGroup: 54, atomRank: 2)
!894 = !DILocation(line: 241, column: 9, scope: !733, atomGroup: 54, atomRank: 1)
!895 = !DILocation(line: 241, column: 2, scope: !733, atomGroup: 53, atomRank: 1)
!896 = !DILocation(line: 242, column: 1, scope: !733)
!897 = !DILocation(line: 242, column: 1, scope: !733, atomGroup: 55, atomRank: 1)
!898 = !DISubprogram(name: "fread", scope: !171, file: !171, line: 659, type: !899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!899 = !DISubroutineType(types: !900)
!900 = !{!190, !901, !190, !190, !722}
!901 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !8)
!902 = distinct !DISubprogram(name: "PortSongs_StoryDurationMs", scope: !12, file: !12, line: 244, type: !734, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !903, keyInstructions: true)
!903 = !{!904, !905, !906, !907}
!904 = !DILocalVariable(name: "chapter", arg: 1, scope: !902, file: !12, line: 244, type: !234)
!905 = !DILocalVariable(name: "saga", arg: 2, scope: !902, file: !12, line: 244, type: !7)
!906 = !DILocalVariable(name: "title", arg: 3, scope: !902, file: !12, line: 244, type: !7)
!907 = !DILocalVariable(name: "i", scope: !902, file: !12, line: 244, type: !7)
!908 = !DILocation(line: 0, scope: !902)
!909 = !DILocation(line: 244, column: 76, scope: !902)
!910 = !DILocation(line: 244, column: 120, scope: !902, atomGroup: 1, atomRank: 2)
!911 = !DILocation(line: 244, column: 135, scope: !902, atomGroup: 3, atomRank: 2)
!912 = !DILocation(line: 244, column: 138, scope: !902, atomGroup: 3, atomRank: 1)
!913 = !DILocation(line: 244, column: 159, scope: !902)
!914 = !DILocation(line: 244, column: 175, scope: !902)
!915 = !DILocation(line: 244, column: 134, scope: !902)
!916 = !DILocation(line: 244, column: 134, scope: !902, atomGroup: 5, atomRank: 2)
!917 = !DILocation(line: 244, column: 127, scope: !902, atomGroup: 5, atomRank: 1)
!918 = distinct !DISubprogram(name: "PortSongs_IsFile", scope: !12, file: !12, line: 248, type: !591, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !919, keyInstructions: true)
!919 = !{!920, !921, !922, !923, !925}
!920 = !DILocalVariable(name: "path", arg: 1, scope: !918, file: !12, line: 248, type: !234)
!921 = !DILocalVariable(name: "pl", scope: !918, file: !12, line: 249, type: !190)
!922 = !DILocalVariable(name: "tl", scope: !918, file: !12, line: 249, type: !190)
!923 = !DILocalVariable(name: "k", scope: !924, file: !12, line: 250, type: !7)
!924 = distinct !DILexicalBlock(scope: !918, file: !12, line: 250, column: 5)
!925 = !DILocalVariable(name: "i", scope: !918, file: !12, line: 251, type: !7)
!926 = !DILocation(line: 0, scope: !918)
!927 = !DILocation(line: 249, column: 17, scope: !918, atomGroup: 1, atomRank: 2)
!928 = !DILocation(line: 0, scope: !924)
!929 = !DILocation(line: 254, column: 21, scope: !930, atomGroup: 13, atomRank: 1)
!930 = distinct !DILexicalBlock(scope: !931, file: !12, line: 254, column: 13)
!931 = distinct !DILexicalBlock(scope: !932, file: !12, line: 252, column: 39)
!932 = distinct !DILexicalBlock(scope: !933, file: !12, line: 252, column: 5)
!933 = distinct !DILexicalBlock(scope: !918, file: !12, line: 252, column: 5)
!934 = !DILocation(line: 250, column: 19, scope: !935)
!935 = distinct !DILexicalBlock(scope: !924, file: !12, line: 250, column: 5)
!936 = !DILocation(line: 250, column: 18, scope: !935, atomGroup: 91, atomRank: 1)
!937 = !DILocation(line: 250, column: 5, scope: !924, atomGroup: 92, atomRank: 1)
!938 = !DILocation(line: 250, column: 37, scope: !935, atomGroup: 7, atomRank: 2)
!939 = !DILocation(line: 250, column: 18, scope: !935, atomGroup: 3, atomRank: 1)
!940 = !DILocation(line: 250, column: 5, scope: !924, atomGroup: 4, atomRank: 1)
!941 = distinct !{!941, !942, !943}
!942 = !DILocation(line: 250, column: 5, scope: !924)
!943 = !DILocation(line: 250, column: 103, scope: !924)
!944 = !DILocation(line: 254, column: 48, scope: !930)
!945 = !DILocation(line: 252, column: 21, scope: !932)
!946 = !DILocation(line: 252, column: 19, scope: !932, atomGroup: 93, atomRank: 1)
!947 = !DILocation(line: 252, column: 5, scope: !933, atomGroup: 94, atomRank: 1)
!948 = !DILocation(line: 250, column: 56, scope: !949)
!949 = distinct !DILexicalBlock(scope: !935, file: !12, line: 250, column: 43)
!950 = !DILocation(line: 250, column: 44, scope: !949)
!951 = !DILocation(line: 250, column: 44, scope: !949, atomGroup: 5, atomRank: 2)
!952 = !DILocation(line: 250, column: 43, scope: !949, atomGroup: 5, atomRank: 1)
!953 = !DILocation(line: 250, column: 103, scope: !949)
!954 = !DILocation(line: 250, column: 103, scope: !949, atomGroup: 6, atomRank: 2)
!955 = !DILocation(line: 253, column: 21, scope: !931)
!956 = !DILocation(line: 253, column: 33, scope: !931)
!957 = !DILocation(line: 253, column: 14, scope: !931, atomGroup: 12, atomRank: 2)
!958 = !DILocation(line: 254, column: 53, scope: !930)
!959 = !DILocation(line: 254, column: 36, scope: !930)
!960 = !DILocation(line: 254, column: 79, scope: !930, atomGroup: 15, atomRank: 2)
!961 = !DILocation(line: 254, column: 33, scope: !930, atomGroup: 15, atomRank: 1)
!962 = !DILocation(line: 252, column: 35, scope: !932, atomGroup: 17, atomRank: 2)
!963 = !DILocation(line: 252, column: 19, scope: !932, atomGroup: 10, atomRank: 1)
!964 = !DILocation(line: 252, column: 5, scope: !933, atomGroup: 11, atomRank: 1)
!965 = distinct !{!965, !966, !967}
!966 = !DILocation(line: 252, column: 5, scope: !933)
!967 = !DILocation(line: 257, column: 5, scope: !933)
!968 = !DILocation(line: 259, column: 1, scope: !918, atomGroup: 20, atomRank: 1)
!969 = !DISubprogram(name: "strlen", scope: !724, file: !724, line: 64, type: !970, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!970 = !DISubroutineType(types: !971)
!971 = !{!190, !234}
!972 = distinct !DISubprogram(name: "PortSongs_Alias", scope: !12, file: !12, line: 261, type: !973, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !975, keyInstructions: true)
!973 = !DISubroutineType(types: !974)
!974 = !{!7, !234, !175, !5}
!975 = !{!976, !977, !978, !979, !980, !981, !983}
!976 = !DILocalVariable(name: "rel", arg: 1, scope: !972, file: !12, line: 261, type: !234)
!977 = !DILocalVariable(name: "out", arg: 2, scope: !972, file: !12, line: 261, type: !175)
!978 = !DILocalVariable(name: "n", arg: 3, scope: !972, file: !12, line: 261, type: !5)
!979 = !DILocalVariable(name: "i", scope: !972, file: !12, line: 262, type: !7)
!980 = !DILocalVariable(name: "canonical", scope: !972, file: !12, line: 263, type: !167)
!981 = !DILocalVariable(name: "entry", scope: !982, file: !12, line: 270, type: !7)
!982 = distinct !DILexicalBlock(scope: !972, file: !12, line: 270, column: 5)
!983 = !DILocalVariable(name: "used", scope: !982, file: !12, line: 270, type: !7)
!984 = distinct !DIAssignID()
!985 = !DILocation(line: 0, scope: !972)
!986 = distinct !DIAssignID()
!987 = !DILocation(line: 0, scope: !982)
!988 = distinct !DIAssignID()
!989 = !DILocation(line: 263, column: 5, scope: !972)
!990 = !DILocation(line: 266, column: 9, scope: !991)
!991 = distinct !DILexicalBlock(scope: !972, file: !12, line: 266, column: 9)
!992 = !DILocation(line: 266, column: 34, scope: !991, atomGroup: 1, atomRank: 2)
!993 = !DILocation(line: 266, column: 34, scope: !991, atomGroup: 1, atomRank: 1)
!994 = !DILocation(line: 267, column: 62, scope: !995)
!995 = distinct !DILexicalBlock(scope: !991, file: !12, line: 266, column: 39)
!996 = !DILocation(line: 267, column: 9, scope: !995)
!997 = !DILocation(line: 269, column: 5, scope: !995)
!998 = !DILocation(line: 270, column: 6, scope: !982)
!999 = !DILocation(line: 270, column: 10, scope: !982, atomGroup: 3, atomRank: 1)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 270, column: 19, scope: !982, atomGroup: 4, atomRank: 1)
!1002 = distinct !DIAssignID()
!1003 = !DILocation(line: 270, column: 29, scope: !1004)
!1004 = distinct !DILexicalBlock(scope: !982, file: !12, line: 270, column: 29)
!1005 = !DILocation(line: 270, column: 72, scope: !1004, atomGroup: 5, atomRank: 2)
!1006 = !DILocation(line: 270, column: 75, scope: !1004, atomGroup: 5, atomRank: 1)
!1007 = !DILocation(line: 270, column: 81, scope: !1004)
!1008 = !DILocation(line: 270, column: 77, scope: !1004)
!1009 = !DILocation(line: 270, column: 86, scope: !1004, atomGroup: 6, atomRank: 2)
!1010 = !DILocation(line: 270, column: 89, scope: !1004, atomGroup: 6, atomRank: 1)
!1011 = !DILocation(line: 270, column: 118, scope: !1004)
!1012 = !DILocation(line: 270, column: 117, scope: !1004)
!1013 = !DILocation(line: 270, column: 110, scope: !1004, atomGroup: 8, atomRank: 2)
!1014 = !DILocation(line: 270, column: 103, scope: !1004, atomGroup: 8, atomRank: 1)
!1015 = !DILocation(line: 270, column: 149, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1004, file: !12, line: 270, column: 135)
!1017 = !DILocation(line: 270, column: 156, scope: !1016)
!1018 = !DILocation(line: 270, column: 136, scope: !1016)
!1019 = !DILocation(line: 270, column: 200, scope: !972)
!1020 = !DILocation(line: 271, column: 21, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1022, file: !12, line: 271, column: 5)
!1022 = distinct !DILexicalBlock(scope: !972, file: !12, line: 271, column: 5)
!1023 = !DILocation(line: 271, column: 19, scope: !1021, atomGroup: 95, atomRank: 1)
!1024 = !DILocation(line: 271, column: 5, scope: !1022, atomGroup: 96, atomRank: 1)
!1025 = !DILocation(line: 271, column: 35, scope: !1021, atomGroup: 15, atomRank: 2)
!1026 = !DILocation(line: 271, column: 19, scope: !1021, atomGroup: 11, atomRank: 1)
!1027 = !DILocation(line: 271, column: 5, scope: !1022, atomGroup: 12, atomRank: 1)
!1028 = distinct !{!1028, !1029, !1030}
!1029 = !DILocation(line: 271, column: 5, scope: !1022)
!1030 = !DILocation(line: 276, column: 5, scope: !1022)
!1031 = !DILocation(line: 272, column: 20, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !1033, file: !12, line: 272, column: 13)
!1033 = distinct !DILexicalBlock(scope: !1021, file: !12, line: 271, column: 39)
!1034 = !DILocation(line: 272, column: 13, scope: !1032)
!1035 = !DILocation(line: 272, column: 42, scope: !1032, atomGroup: 13, atomRank: 2)
!1036 = !DILocation(line: 272, column: 42, scope: !1032, atomGroup: 13, atomRank: 1)
!1037 = !DILocation(line: 273, column: 27, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1032, file: !12, line: 272, column: 48)
!1039 = !DILocation(line: 273, column: 48, scope: !1038)
!1040 = !DILocation(line: 273, column: 13, scope: !1038)
!1041 = !DILocation(line: 274, column: 13, scope: !1038, atomGroup: 14, atomRank: 1)
!1042 = !DILocation(line: 278, column: 1, scope: !972)
!1043 = !DILocation(line: 278, column: 1, scope: !972, atomGroup: 18, atomRank: 1)
!1044 = !DISubprogram(name: "strncmp", scope: !724, file: !724, line: 86, type: !1045, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubroutineType(types: !1046)
!1046 = !{!7, !234, !234, !190}
!1047 = distinct !DISubprogram(name: "sscanf", scope: !171, file: !171, line: 276, type: !1048, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1050, keyInstructions: true)
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!7, !234, !234, null}
!1050 = !{!1051, !1052, !1053, !1054}
!1051 = !DILocalVariable(name: "__source", arg: 1, scope: !1047, file: !171, line: 276, type: !234)
!1052 = !DILocalVariable(name: "__format", arg: 2, scope: !1047, file: !171, line: 276, type: !234)
!1053 = !DILocalVariable(name: "__retval", scope: !1047, file: !171, line: 278, type: !7)
!1054 = !DILocalVariable(name: "__local_argv", scope: !1047, file: !171, line: 279, type: !521)
!1055 = distinct !DIAssignID()
!1056 = !DILocation(line: 0, scope: !1047)
!1057 = !DILocation(line: 279, column: 3, scope: !1047)
!1058 = !DILocation(line: 279, column: 35, scope: !1047)
!1059 = !DILocation(line: 280, column: 51, scope: !1047)
!1060 = !DILocation(line: 280, column: 14, scope: !1047, atomGroup: 1, atomRank: 2)
!1061 = !DILocation(line: 281, column: 3, scope: !1047)
!1062 = !DILocation(line: 283, column: 1, scope: !1047)
!1063 = !DILocation(line: 282, column: 3, scope: !1047, atomGroup: 3, atomRank: 1)
!1064 = distinct !DISubprogram(name: "Port_TestBgm", scope: !12, file: !12, line: 282, type: !399, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1065, keyInstructions: true)
!1065 = !{!1066}
!1066 = !DILocalVariable(name: "e", scope: !1064, file: !12, line: 283, type: !234)
!1067 = !DILocation(line: 283, column: 21, scope: !1064, atomGroup: 1, atomRank: 2)
!1068 = !DILocation(line: 0, scope: !1064)
!1069 = !DILocation(line: 284, column: 14, scope: !1064, atomGroup: 3, atomRank: 2)
!1070 = !DILocation(line: 284, column: 29, scope: !1064, atomGroup: 3, atomRank: 1)
!1071 = !DILocation(line: 284, column: 32, scope: !1064)
!1072 = !DILocation(line: 284, column: 37, scope: !1064, atomGroup: 4, atomRank: 2)
!1073 = !DILocation(line: 284, column: 12, scope: !1064, atomGroup: 4, atomRank: 1)
!1074 = !DILocation(line: 284, column: 52, scope: !1064)
!1075 = !DILocation(line: 284, column: 12, scope: !1064)
!1076 = !DILocation(line: 284, column: 12, scope: !1064, atomGroup: 5, atomRank: 2)
!1077 = !DILocation(line: 284, column: 5, scope: !1064, atomGroup: 5, atomRank: 1)
!1078 = !DISubprogram(name: "getenv", scope: !1079, file: !1079, line: 441, type: !1080, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1079 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!1080 = !DISubroutineType(types: !1081)
!1081 = !{!175, !234}
!1082 = !DISubprogram(name: "strtol", scope: !1079, file: !1079, line: 513, type: !1083, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!251, !717, !1085, !7}
!1085 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1086)
!1086 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 64)
!1087 = distinct !DISubprogram(name: "add_song", scope: !12, file: !12, line: 55, type: !1088, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1090, keyInstructions: true)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{null, !234, !234}
!1090 = !{!1091, !1092, !1093, !1094, !1095}
!1091 = !DILocalVariable(name: "file", arg: 1, scope: !1087, file: !12, line: 55, type: !234)
!1092 = !DILocalVariable(name: "name", arg: 2, scope: !1087, file: !12, line: 55, type: !234)
!1093 = !DILocalVariable(name: "i", scope: !1087, file: !12, line: 56, type: !7)
!1094 = !DILocalVariable(name: "offset", scope: !1087, file: !12, line: 56, type: !7)
!1095 = !DILocalVariable(name: "index", scope: !1087, file: !12, line: 56, type: !7)
!1096 = !DILocation(line: 0, scope: !1087)
!1097 = !DILocation(line: 58, column: 21, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1099, file: !12, line: 58, column: 5)
!1099 = distinct !DILexicalBlock(scope: !1087, file: !12, line: 58, column: 5)
!1100 = !DILocation(line: 58, column: 19, scope: !1098, atomGroup: 59, atomRank: 1)
!1101 = !DILocation(line: 58, column: 5, scope: !1099, atomGroup: 60, atomRank: 1)
!1102 = !DILocation(line: 58, column: 38, scope: !1098, atomGroup: 6, atomRank: 2)
!1103 = !DILocation(line: 58, column: 19, scope: !1098, atomGroup: 2, atomRank: 1)
!1104 = !DILocation(line: 58, column: 5, scope: !1099, atomGroup: 3, atomRank: 1)
!1105 = distinct !{!1105, !1106, !1107}
!1106 = !DILocation(line: 58, column: 5, scope: !1099)
!1107 = !DILocation(line: 62, column: 5, scope: !1099)
!1108 = !DILocation(line: 59, column: 20, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1110, file: !12, line: 59, column: 13)
!1110 = distinct !DILexicalBlock(scope: !1098, file: !12, line: 58, column: 42)
!1111 = !DILocation(line: 59, column: 13, scope: !1109)
!1112 = !DILocation(line: 59, column: 37, scope: !1109, atomGroup: 4, atomRank: 2)
!1113 = !DILocation(line: 59, column: 37, scope: !1109, atomGroup: 4, atomRank: 1)
!1114 = !DILocation(line: 63, column: 24, scope: !1115, atomGroup: 8, atomRank: 2)
!1115 = distinct !DILexicalBlock(scope: !1087, file: !12, line: 63, column: 9)
!1116 = !DILocation(line: 63, column: 24, scope: !1115, atomGroup: 8, atomRank: 1)
!1117 = !DILocation(line: 64, column: 18, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1115, file: !12, line: 63, column: 32)
!1119 = !DILocation(line: 64, column: 9, scope: !1118)
!1120 = !DILocation(line: 65, column: 9, scope: !1118, atomGroup: 9, atomRank: 1)
!1121 = !DILocation(line: 67, column: 9, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1087, file: !12, line: 67, column: 9)
!1123 = !DILocation(line: 67, column: 22, scope: !1122, atomGroup: 10, atomRank: 2)
!1124 = !DILocation(line: 67, column: 43, scope: !1122, atomGroup: 10, atomRank: 1)
!1125 = !DILocation(line: 67, column: 46, scope: !1122)
!1126 = !DILocation(line: 67, column: 59, scope: !1122)
!1127 = !DILocation(line: 67, column: 65, scope: !1122)
!1128 = !DILocation(line: 67, column: 63, scope: !1122)
!1129 = !DILocation(line: 67, column: 78, scope: !1122, atomGroup: 11, atomRank: 2)
!1130 = !DILocation(line: 67, column: 43, scope: !1122, atomGroup: 11, atomRank: 1)
!1131 = !DILocation(line: 69, column: 18, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !1122, file: !12, line: 67, column: 109)
!1133 = !DILocation(line: 69, column: 9, scope: !1132)
!1134 = !DILocation(line: 70, column: 9, scope: !1132, atomGroup: 12, atomRank: 1)
!1135 = !DILocation(line: 72, column: 9, scope: !1087, atomGroup: 13, atomRank: 2)
!1136 = !DILocation(line: 73, column: 14, scope: !1087)
!1137 = !DILocation(line: 73, column: 5, scope: !1087)
!1138 = !DILocation(line: 74, column: 19, scope: !1087, atomGroup: 14, atomRank: 2)
!1139 = !DILocation(line: 75, column: 19, scope: !1087, atomGroup: 15, atomRank: 2)
!1140 = !DILocation(line: 76, column: 5, scope: !1087)
!1141 = !DILocation(line: 76, column: 25, scope: !1087, atomGroup: 16, atomRank: 1)
!1142 = !DILocation(line: 77, column: 14, scope: !1087)
!1143 = !DILocation(line: 77, column: 5, scope: !1087)
!1144 = !DILocation(line: 78, column: 23, scope: !1087)
!1145 = !DILocation(line: 78, column: 14, scope: !1087)
!1146 = !DILocation(line: 78, column: 5, scope: !1087)
!1147 = !DILocation(line: 79, column: 23, scope: !1087)
!1148 = !DILocation(line: 79, column: 14, scope: !1087)
!1149 = !DILocation(line: 79, column: 36, scope: !1087)
!1150 = !DILocation(line: 79, column: 5, scope: !1087)
!1151 = !DILocation(line: 80, column: 16, scope: !1087)
!1152 = !DILocation(line: 80, column: 16, scope: !1087, atomGroup: 17, atomRank: 2)
!1153 = !DILocation(line: 80, column: 16, scope: !1087, atomGroup: 17, atomRank: 1)
!1154 = !DILocation(line: 81, column: 19, scope: !1087)
!1155 = !DILocation(line: 81, column: 19, scope: !1087, atomGroup: 18, atomRank: 2)
!1156 = !DILocation(line: 81, column: 19, scope: !1087, atomGroup: 18, atomRank: 1)
!1157 = !DILocation(line: 82, column: 1, scope: !1087)
!1158 = !DILocation(line: 82, column: 1, scope: !1087, atomGroup: 19, atomRank: 1)
!1159 = !DISubprogram(name: "PortExtras_Scan", scope: !12, file: !12, line: 42, type: !1160, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!7, !234, !234, !1162, !7}
!1162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1163, size: 64)
!1163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 1024, elements: !1164)
!1164 = !{!119}
!1165 = !DISubprogram(name: "PortExtras_NameFromFile", scope: !12, file: !12, line: 43, type: !1166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1166 = !DISubroutineType(types: !1167)
!1167 = !{null, !234, !175, !5}
!1168 = !DISubprogram(name: "__mingw_vfprintf", scope: !171, file: !171, line: 179, type: !1169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{!7, !722, !717, !1171}
!1171 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !1172, line: 31, baseType: !1173)
!1172 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!1173 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1172, line: 24, baseType: !521)
!1174 = !DISubprogram(name: "__mingw_vsnprintf", scope: !171, file: !171, line: 163, type: !1175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1175 = !DISubroutineType(types: !1176)
!1176 = !{!7, !721, !190, !717, !1171}
!1177 = !DISubprogram(name: "__mingw_vsscanf", scope: !171, file: !171, line: 147, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{!7, !717, !717, !1171}
