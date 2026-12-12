; ModuleID = '/tmp/bt3-piccolo-ch8-20261206/port/src/plat_file.c'
source_filename = "/tmp/bt3-piccolo-ch8-20261206/port/src/plat_file.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [11 x i8] c"disc/DATA/\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [11 x i8] c"%s/mods/%s\00", align 1, !dbg !14
@.str.4 = private unnamed_addr constant [6 x i8] c"%s/%s\00", align 1, !dbg !16
@sPartDir = internal global [8 x [64 x i8]] zeroinitializer, align 16, !dbg !21
@.str.5 = private unnamed_addr constant [8 x i8] c"pak3us3\00", align 1, !dbg !57
@.str.6 = private unnamed_addr constant [8 x i8] c"pak3us4\00", align 1, !dbg !62
@.str.7 = private unnamed_addr constant [5 x i8] c".PSS\00", align 1, !dbg !64
@gPortMoviePath = dso_local global [512 x i8] zeroinitializer, align 16, !dbg !69
@.str.8 = private unnamed_addr constant [9 x i8] c"BT3_DATA\00", align 1, !dbg !74
@.str.9 = private unnamed_addr constant [9 x i8] c"gamedata\00", align 1, !dbg !79
@.str.10 = private unnamed_addr constant [33 x i8] c"story-clips/ch8/piccolo/%05d.bin\00", align 1, !dbg !81
@.str.11 = private unnamed_addr constant [12 x i8] c"%s/%05d.bin\00", align 1, !dbg !86
@alias_target.buf = internal global [512 x i8] zeroinitializer, align 16, !dbg !91
@.str.12 = private unnamed_addr constant [15 x i8] c"BT3_FILE_ALIAS\00", align 1, !dbg !111

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local nonnull ptr @Port_FileRoot() local_unnamed_addr #0 !dbg !127 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.8) #10, !dbg !130
    #dbg_value(ptr %1, !133, !DIExpression(), !135)
  %2 = icmp eq ptr %1, null, !dbg !136
  %3 = select i1 %2, ptr @.str.9, ptr %1, !dbg !137
  ret ptr %3, !dbg !138
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_FilePath(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(address_is_null) %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !139 {
  %6 = alloca [256 x i8], align 16, !DIAssignID !170
    #dbg_assign(i1 poison, !149, !DIExpression(), !170, ptr %6, !DIExpression(), !171)
    #dbg_value(i32 %0, !144, !DIExpression(), !171)
    #dbg_value(i32 %1, !145, !DIExpression(), !171)
    #dbg_value(ptr %2, !146, !DIExpression(), !171)
    #dbg_value(ptr %3, !147, !DIExpression(), !171)
    #dbg_value(i32 %4, !148, !DIExpression(), !171)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !172
  %7 = icmp eq ptr %2, null, !dbg !173
  br i1 %7, label %42, label %8, !dbg !175

8:                                                ; preds = %5
  %9 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %6, i64 noundef 256, ptr noundef @.str) #12, !dbg !176
    #dbg_value(i32 %9, !167, !DIExpression(), !171)
    #dbg_value(ptr %2, !146, !DIExpression(), !171)
  %10 = load i8, ptr %2, align 1, !dbg !178
  %11 = icmp eq i8 %10, 0, !dbg !181
  br i1 %11, label %38, label %12, !dbg !182

12:                                               ; preds = %8
  %13 = sext i32 %9 to i64, !dbg !183
  br label %14, !dbg !183

14:                                               ; preds = %12, %28
  %15 = phi i64 [ %13, %12 ], [ %30, %28 ]
  %16 = phi i8 [ %10, %12 ], [ %34, %28 ]
  %17 = phi i32 [ %9, %12 ], [ %31, %28 ]
  %18 = phi ptr [ %2, %12 ], [ %33, %28 ]
    #dbg_value(i64 %15, !167, !DIExpression(), !171)
    #dbg_value(ptr %18, !146, !DIExpression(), !171)
  %19 = icmp ne i8 %16, 59, !dbg !184
  %20 = icmp slt i64 %15, 255
  %21 = select i1 %19, i1 %20, i1 false, !dbg !185
  br i1 %21, label %22, label %36, !dbg !185

22:                                               ; preds = %14
  %23 = icmp eq i8 %16, 92, !dbg !186
  br i1 %23, label %28, label %24, !dbg !188

24:                                               ; preds = %22
  %25 = zext i8 %16 to i32, !dbg !189
  %26 = call i32 @toupper(i32 noundef %25) #10, !dbg !190
  %27 = trunc i32 %26 to i8, !dbg !191
  br label %28, !dbg !192

28:                                               ; preds = %22, %24
  %29 = phi i8 [ %27, %24 ], [ 47, %22 ], !dbg !193
  %30 = add nsw i64 %15, 1, !dbg !194
  %31 = add nsw i32 %17, 1, !dbg !194
    #dbg_value(i64 %30, !167, !DIExpression(), !171)
  %32 = getelementptr inbounds i8, ptr %6, i64 %15, !dbg !195
  store i8 %29, ptr %32, align 1, !dbg !196
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !197
    #dbg_value(ptr %33, !146, !DIExpression(), !171)
  %34 = load i8, ptr %33, align 1, !dbg !178
  %35 = icmp eq i8 %34, 0, !dbg !198
  br i1 %35, label %38, label %14, !dbg !199, !llvm.loop !200

36:                                               ; preds = %14
  %37 = trunc nsw i64 %15 to i32
  br label %38, !dbg !202

38:                                               ; preds = %28, %36, %8
  %39 = phi i32 [ %9, %8 ], [ %37, %36 ], [ %31, %28 ], !dbg !203
  %40 = sext i32 %39 to i64, !dbg !202
  %41 = getelementptr inbounds i8, ptr %6, i64 %40, !dbg !202
  store i8 0, ptr %41, align 1, !dbg !204
  br label %56, !dbg !205

42:                                               ; preds = %5
    #dbg_value(i32 %0, !206, !DIExpression(), !215)
    #dbg_value(i32 %1, !211, !DIExpression(), !215)
    #dbg_value(ptr %6, !212, !DIExpression(), !215)
    #dbg_value(i64 256, !213, !DIExpression(), !215)
  %43 = and i32 %0, 7, !dbg !218
  %44 = zext nneg i32 %43 to i64, !dbg !219
  %45 = getelementptr inbounds nuw [64 x i8], ptr @sPartDir, i64 %44, !dbg !219
    #dbg_value(ptr %45, !214, !DIExpression(), !215)
  switch i32 %1, label %54 [
    i32 904, label %46
    i32 896, label %46
    i32 880, label %46
  ], !dbg !220

46:                                               ; preds = %42, %42, %42
  %47 = tail call i32 @strcmp(ptr noundef nonnull %45, ptr noundef nonnull @.str.5) #10, !dbg !222
  %48 = icmp eq i32 %47, 0, !dbg !223
  br i1 %48, label %49, label %54, !dbg !224

49:                                               ; preds = %46
  %50 = tail call i32 @Port_StoryChapter() #10, !dbg !225
  %51 = icmp eq i32 %50, 6, !dbg !226
  br i1 %51, label %52, label %54, !dbg !227

52:                                               ; preds = %49
  %53 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %6, i64 noundef 256, ptr noundef @.str.10, i32 noundef %1) #12, !dbg !228
  br label %56, !dbg !230

54:                                               ; preds = %49, %46, %42
  %55 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %6, i64 noundef 256, ptr noundef @.str.11, ptr noundef nonnull %45, i32 noundef %1) #12, !dbg !231
  br label %56, !dbg !232

56:                                               ; preds = %54, %52, %38
    #dbg_value(ptr %6, !99, !DIExpression(), !233)
  %57 = call ptr @getenv(ptr noundef nonnull @.str.12) #10, !dbg !235
    #dbg_value(ptr %57, !100, !DIExpression(), !233)
  %58 = call i64 @strlen(ptr noundef nonnull %6) #10, !dbg !236
    #dbg_value(i64 %58, !104, !DIExpression(), !233)
  %59 = call i32 @PortStages_Alias(ptr noundef nonnull %6, ptr noundef nonnull @alias_target.buf, i32 noundef 512) #10, !dbg !237
  %60 = icmp eq i32 %59, 0, !dbg !239
  br i1 %60, label %61, label %106, !dbg !240

61:                                               ; preds = %56
  %62 = call i32 @PortSongs_Alias(ptr noundef nonnull %6, ptr noundef nonnull @alias_target.buf, i32 noundef 512) #10, !dbg !241
  %63 = icmp eq i32 %62, 0, !dbg !243
  br i1 %63, label %64, label %106, !dbg !244

64:                                               ; preds = %61
  %65 = icmp eq ptr %57, null, !dbg !245
  br i1 %65, label %115, label %66, !dbg !247

66:                                               ; preds = %64
    #dbg_value(ptr %57, !101, !DIExpression(), !233)
  %67 = load i8, ptr %57, align 1, !dbg !248
  %68 = icmp eq i8 %67, 0, !dbg !249
  br i1 %68, label %115, label %69, !dbg !250

69:                                               ; preds = %66, %102
  %70 = phi ptr [ %103, %102 ], [ %57, %66 ]
    #dbg_value(ptr %70, !101, !DIExpression(), !233)
  %71 = call ptr @strchr(ptr noundef nonnull %70, i32 noundef 61) #10, !dbg !251
    #dbg_value(ptr %71, !102, !DIExpression(), !233)
  %72 = call ptr @strchr(ptr noundef nonnull %70, i32 noundef 59) #10, !dbg !252
    #dbg_value(ptr %72, !103, !DIExpression(), !233)
  %73 = icmp eq ptr %71, null, !dbg !253
  br i1 %73, label %78, label %74, !dbg !255

74:                                               ; preds = %69
  %75 = icmp ne ptr %72, null, !dbg !256
  %76 = icmp ugt ptr %71, %72
  %77 = select i1 %75, i1 %76, i1 false, !dbg !257
  br i1 %77, label %102, label %80, !dbg !257

78:                                               ; preds = %69
  %79 = icmp eq ptr %72, null, !dbg !258
  br i1 %79, label %115, label %102, !dbg !261

80:                                               ; preds = %74
  %81 = ptrtoint ptr %71 to i64, !dbg !262
  %82 = ptrtoint ptr %70 to i64, !dbg !262
  %83 = sub i64 %81, %82, !dbg !262
  %84 = icmp eq i64 %83, %58, !dbg !263
  br i1 %84, label %85, label %101, !dbg !264

85:                                               ; preds = %80
  %86 = call i32 @strncmp(ptr noundef nonnull %70, ptr noundef nonnull %6, i64 noundef %58) #10, !dbg !265
  %87 = icmp eq i32 %86, 0, !dbg !266
  br i1 %87, label %88, label %101, !dbg !267

88:                                               ; preds = %85
  %89 = getelementptr inbounds nuw i8, ptr %71, i64 1, !dbg !268
  br i1 %75, label %90, label %94, !dbg !269

90:                                               ; preds = %88
  %91 = ptrtoint ptr %72 to i64, !dbg !270
  %92 = ptrtoint ptr %89 to i64, !dbg !270
  %93 = sub i64 %91, %92, !dbg !270
  br label %96, !dbg !271

94:                                               ; preds = %88
  %95 = call i64 @strlen(ptr noundef nonnull %89) #10, !dbg !272
  br label %96, !dbg !271

96:                                               ; preds = %94, %90
  %97 = phi i64 [ %93, %90 ], [ %95, %94 ], !dbg !273
    #dbg_value(i64 %97, !105, !DIExpression(), !274)
  %98 = call i64 @llvm.umin.i64(i64 %97, i64 511), !dbg !275
    #dbg_value(i64 %98, !105, !DIExpression(), !274)
  %99 = call ptr @memcpy(ptr noundef nonnull @alias_target.buf, ptr noundef nonnull %89, i64 noundef %98) #10, !dbg !277
  %100 = getelementptr inbounds nuw i8, ptr @alias_target.buf, i64 %98, !dbg !278
  store i8 0, ptr %100, align 1, !dbg !279
  br label %106

101:                                              ; preds = %85, %80
  br i1 %75, label %102, label %115, !dbg !280

102:                                              ; preds = %101, %78, %74
  %103 = getelementptr inbounds nuw i8, ptr %72, i64 1, !dbg !282
    #dbg_value(ptr %103, !101, !DIExpression(), !233)
  %104 = load i8, ptr %103, align 1, !dbg !248
  %105 = icmp eq i8 %104, 0, !dbg !283
  br i1 %105, label %115, label %69, !dbg !284, !llvm.loop !285

106:                                              ; preds = %96, %61, %56
    #dbg_value(ptr @alias_target.buf, !168, !DIExpression(), !288)
  %107 = call ptr @fopen(ptr noundef nonnull @alias_target.buf, ptr noundef nonnull @.str.1) #10, !dbg !289
    #dbg_value(ptr %107, !153, !DIExpression(), !171)
  %108 = icmp eq ptr %107, null, !dbg !292
  br i1 %108, label %113, label %109, !dbg !294

109:                                              ; preds = %106
  %110 = call i32 @fclose(ptr noundef nonnull %107) #10, !dbg !295
  %111 = sext i32 %4 to i64, !dbg !297
  %112 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef %111, ptr noundef @.str.2, ptr noundef nonnull @alias_target.buf) #12, !dbg !298
  br label %133

113:                                              ; preds = %106
  %114 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %6, i64 noundef 256, ptr noundef @.str.2, ptr noundef nonnull @alias_target.buf) #12, !dbg !299
  br label %115, !dbg !300

115:                                              ; preds = %101, %78, %102, %66, %64, %113
  %116 = sext i32 %4 to i64, !dbg !301
  %117 = call ptr @getenv(ptr noundef nonnull @.str.8) #10, !dbg !302
    #dbg_value(ptr %117, !133, !DIExpression(), !304)
  %118 = icmp eq ptr %117, null, !dbg !305
  %119 = select i1 %118, ptr @.str.9, ptr %117, !dbg !306
  %120 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef %116, ptr noundef @.str.3, ptr noundef nonnull %119, ptr noundef nonnull %6) #12, !dbg !307
  %121 = call ptr @fopen(ptr noundef %3, ptr noundef nonnull @.str.1) #10, !dbg !308
    #dbg_value(ptr %121, !153, !DIExpression(), !171)
  %122 = icmp eq ptr %121, null, !dbg !309
  br i1 %122, label %123, label %130, !dbg !311

123:                                              ; preds = %115
  %124 = call ptr @getenv(ptr noundef nonnull @.str.8) #10, !dbg !312
    #dbg_value(ptr %124, !133, !DIExpression(), !315)
  %125 = icmp eq ptr %124, null, !dbg !316
  %126 = select i1 %125, ptr @.str.9, ptr %124, !dbg !317
  %127 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef %116, ptr noundef @.str.4, ptr noundef nonnull %126, ptr noundef nonnull %6) #12, !dbg !318
  %128 = call ptr @fopen(ptr noundef %3, ptr noundef nonnull @.str.1) #10, !dbg !319
    #dbg_value(ptr %128, !153, !DIExpression(), !171)
  %129 = icmp eq ptr %128, null, !dbg !320
  br i1 %129, label %133, label %130, !dbg !322

130:                                              ; preds = %115, %123
  %131 = phi ptr [ %128, %123 ], [ %121, %115 ]
  %132 = call i32 @fclose(ptr noundef nonnull %131) #10, !dbg !323
  br label %133, !dbg !324

133:                                              ; preds = %123, %109, %130
  %134 = phi i32 [ 1, %109 ], [ 1, %130 ], [ 0, %123 ], !dbg !171
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !325
  ret i32 %134, !dbg !326
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @snprintf(ptr noundef %0, i64 noundef range(i64 -2147483648, 2147483648) %1, ptr noundef nonnull %2, ...) unnamed_addr #2 !dbg !327 {
  %4 = alloca ptr, align 8, !DIAssignID !337
    #dbg_assign(i1 poison, !335, !DIExpression(), !337, ptr %4, !DIExpression(), !338)
    #dbg_value(ptr %0, !331, !DIExpression(), !338)
    #dbg_value(i64 %1, !332, !DIExpression(), !338)
    #dbg_value(ptr %2, !333, !DIExpression(), !338)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !339
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !340
  %5 = load ptr, ptr %4, align 8, !dbg !341
  %6 = call i32 @__mingw_vsnprintf(ptr noundef %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #10, !dbg !342
    #dbg_value(i32 %6, !334, !DIExpression(), !338)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !343
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !344
  ret i32 %6, !dbg !345
}

; Function Attrs: noimplicitfloat
declare !dbg !346 dllimport i32 @toupper(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @ADXF_LoadPartitionNw(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readnone captures(none) %2, ptr noundef readnone captures(none) %3) local_unnamed_addr #0 !dbg !357 {
    #dbg_value(i32 %0, !361, !DIExpression(), !368)
    #dbg_value(ptr %1, !362, !DIExpression(), !368)
    #dbg_value(ptr %2, !363, !DIExpression(), !368)
    #dbg_value(ptr %3, !364, !DIExpression(), !368)
    #dbg_value(ptr %1, !365, !DIExpression(), !368)
    #dbg_value(i32 0, !367, !DIExpression(), !368)
    #dbg_value(ptr %1, !366, !DIExpression(), !368)
  br label %5, !dbg !369

5:                                                ; preds = %18, %4
  %6 = phi ptr [ %1, %4 ], [ %19, %18 ], !dbg !368
  %7 = phi ptr [ %1, %4 ], [ %20, %18 ], !dbg !371
    #dbg_value(ptr %7, !366, !DIExpression(), !368)
    #dbg_value(ptr %6, !365, !DIExpression(), !368)
  %8 = load i8, ptr %7, align 1, !dbg !372
  switch i8 %8, label %18 [
    i8 0, label %9
    i8 47, label %16
    i8 92, label %16
  ], !dbg !374

9:                                                ; preds = %5
    #dbg_value(i32 0, !367, !DIExpression(), !368)
    #dbg_value(ptr %6, !366, !DIExpression(), !368)
  %10 = load i8, ptr %6, align 1, !dbg !375
  %11 = icmp eq i8 %10, 0, !dbg !378
  %12 = and i32 %0, 7
  %13 = zext nneg i32 %12 to i64
  br i1 %11, label %44, label %14, !dbg !379

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw [64 x i8], ptr @sPartDir, i64 %13
  br label %21, !dbg !379

16:                                               ; preds = %5, %5
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 1, !dbg !380
    #dbg_value(ptr %17, !365, !DIExpression(), !368)
  br label %18, !dbg !384

18:                                               ; preds = %5, %16
  %19 = phi ptr [ %17, %16 ], [ %6, %5 ], !dbg !368
    #dbg_value(ptr %19, !365, !DIExpression(), !368)
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 1, !dbg !385
    #dbg_value(ptr %20, !366, !DIExpression(), !368)
  br label %5, !dbg !386, !llvm.loop !387

21:                                               ; preds = %14, %29
  %22 = phi i64 [ 0, %14 ], [ %33, %29 ]
  %23 = phi i8 [ %10, %14 ], [ %37, %29 ]
  %24 = phi i32 [ 0, %14 ], [ %34, %29 ]
  %25 = phi ptr [ %6, %14 ], [ %36, %29 ]
    #dbg_value(i64 %22, !367, !DIExpression(), !368)
    #dbg_value(ptr %25, !366, !DIExpression(), !368)
  %26 = icmp ne i8 %23, 46, !dbg !390
  %27 = icmp samesign ult i64 %22, 63
  %28 = select i1 %26, i1 %27, i1 false, !dbg !391
  br i1 %28, label %29, label %39, !dbg !391

29:                                               ; preds = %21
  %30 = zext i8 %23 to i32, !dbg !392
  %31 = tail call i32 @tolower(i32 noundef %30) #10, !dbg !394
  %32 = trunc i32 %31 to i8, !dbg !395
  %33 = add nuw nsw i64 %22, 1, !dbg !396
  %34 = add nuw nsw i32 %24, 1, !dbg !396
    #dbg_value(i64 %33, !367, !DIExpression(), !368)
  %35 = getelementptr inbounds nuw i8, ptr %15, i64 %22, !dbg !397
  store i8 %32, ptr %35, align 1, !dbg !398
  %36 = getelementptr inbounds nuw i8, ptr %25, i64 1, !dbg !399
    #dbg_value(ptr %36, !366, !DIExpression(), !368)
  %37 = load i8, ptr %36, align 1, !dbg !375
  %38 = icmp eq i8 %37, 0, !dbg !400
  br i1 %38, label %41, label %21, !dbg !401, !llvm.loop !402

39:                                               ; preds = %21
  %40 = trunc nuw nsw i64 %22 to i32
  br label %41, !dbg !405

41:                                               ; preds = %29, %39
  %42 = phi i32 [ %40, %39 ], [ %34, %29 ]
  %43 = zext nneg i32 %42 to i64, !dbg !405
  br label %44, !dbg !406

44:                                               ; preds = %9, %41
  %45 = phi i64 [ %43, %41 ], [ 0, %9 ], !dbg !368
  %46 = getelementptr inbounds nuw [64 x i8], ptr @sPartDir, i64 %13, !dbg !405
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 %45, !dbg !405
  store i8 0, ptr %47, align 1, !dbg !407
  %48 = load i8, ptr getelementptr inbounds nuw (i8, ptr @sPartDir, i64 192), align 16, !dbg !408
  %49 = icmp eq i8 %48, 0, !dbg !410
  br i1 %49, label %50, label %52, !dbg !411

50:                                               ; preds = %44
  %51 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPartDir, i64 192), i64 noundef 64, ptr noundef @.str.5) #12, !dbg !412
  br label %52, !dbg !414

52:                                               ; preds = %50, %44
  %53 = load i8, ptr getelementptr inbounds nuw (i8, ptr @sPartDir, i64 256), align 16, !dbg !415
  %54 = icmp eq i8 %53, 0, !dbg !417
  br i1 %54, label %55, label %57, !dbg !418

55:                                               ; preds = %52
  %56 = tail call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPartDir, i64 256), i64 noundef 64, ptr noundef @.str.6) #12, !dbg !419
  br label %57, !dbg !421

57:                                               ; preds = %55, %52
  ret i32 0, !dbg !422
}

; Function Attrs: noimplicitfloat
declare !dbg !423 dllimport i32 @tolower(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 1, 4) i32 @ADXF_GetPtStat(i32 noundef %0) local_unnamed_addr #4 !dbg !424 {
    #dbg_value(i32 %0, !426, !DIExpression(), !427)
  %2 = and i32 %0, 7, !dbg !428
  %3 = zext nneg i32 %2 to i64, !dbg !429
  %4 = getelementptr inbounds nuw [64 x i8], ptr @sPartDir, i64 %3, !dbg !429
  %5 = load i8, ptr %4, align 16, !dbg !429
  %6 = icmp eq i8 %5, 0, !dbg !430
  %7 = select i1 %6, i32 1, i32 3, !dbg !431
  ret i32 %7, !dbg !432
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @ADXF_OpenAfs(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !433 {
  %3 = alloca [128 x i8], align 16, !DIAssignID !440
    #dbg_assign(i1 poison, !439, !DIExpression(), !440, ptr %3, !DIExpression(), !441)
    #dbg_value(i32 %0, !437, !DIExpression(), !441)
    #dbg_value(i32 %1, !438, !DIExpression(), !441)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !442
    #dbg_value(i32 %0, !206, !DIExpression(), !443)
    #dbg_value(i32 %1, !211, !DIExpression(), !443)
    #dbg_value(ptr %3, !212, !DIExpression(), !443)
    #dbg_value(i64 128, !213, !DIExpression(), !443)
  %4 = and i32 %0, 7, !dbg !445
  %5 = zext nneg i32 %4 to i64, !dbg !446
  %6 = getelementptr inbounds nuw [64 x i8], ptr @sPartDir, i64 %5, !dbg !446
    #dbg_value(ptr %6, !214, !DIExpression(), !443)
  switch i32 %1, label %15 [
    i32 904, label %7
    i32 896, label %7
    i32 880, label %7
  ], !dbg !447

7:                                                ; preds = %2, %2, %2
  %8 = tail call i32 @strcmp(ptr noundef nonnull %6, ptr noundef nonnull @.str.5) #10, !dbg !448
  %9 = icmp eq i32 %8, 0, !dbg !449
  br i1 %9, label %10, label %15, !dbg !450

10:                                               ; preds = %7
  %11 = tail call i32 @Port_StoryChapter() #10, !dbg !451
  %12 = icmp eq i32 %11, 6, !dbg !452
  br i1 %12, label %13, label %15, !dbg !453

13:                                               ; preds = %10
  %14 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 128, ptr noundef @.str.10, i32 noundef %1) #12, !dbg !454
  br label %17, !dbg !455

15:                                               ; preds = %10, %7, %2
  %16 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 128, ptr noundef @.str.11, ptr noundef nonnull %6, i32 noundef %1) #12, !dbg !456
  br label %17, !dbg !457

17:                                               ; preds = %13, %15
    #dbg_value(ptr %3, !458, !DIExpression(), !465)
  %18 = call i32 @Port_FileSize(ptr noundef nonnull %3) #10, !dbg !467
    #dbg_value(i32 %18, !464, !DIExpression(), !465)
  %19 = icmp slt i32 %18, 0, !dbg !468
  br i1 %19, label %27, label %20, !dbg !470

20:                                               ; preds = %17
  %21 = call ptr @Port_LowAlloc(i64 noundef 140) #10, !dbg !471
    #dbg_value(ptr %21, !463, !DIExpression(), !465)
  %22 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %21, i64 noundef 128, ptr noundef @.str.2, ptr noundef nonnull %3) #12, !dbg !472
  %23 = add nuw nsw i32 %18, 2047, !dbg !473
  %24 = lshr i32 %23, 11, !dbg !474
  %25 = getelementptr inbounds nuw i8, ptr %21, i64 128, !dbg !475
  store i32 %24, ptr %25, align 4, !dbg !476
  %26 = getelementptr inbounds nuw i8, ptr %21, i64 136, !dbg !477
  store i32 1, ptr %26, align 4, !dbg !478
  br label %27, !dbg !479

27:                                               ; preds = %17, %20
  %28 = phi ptr [ %21, %20 ], [ null, %17 ], !dbg !465
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !480
  ret ptr %28, !dbg !481
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @ADXF_Open(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #0 !dbg !482 {
  %3 = alloca [256 x i8], align 16, !DIAssignID !490
    #dbg_assign(i1 poison, !488, !DIExpression(), !490, ptr %3, !DIExpression(), !491)
    #dbg_value(ptr %0, !486, !DIExpression(), !491)
    #dbg_value(ptr %1, !487, !DIExpression(), !491)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !492
  %4 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %3, i64 noundef 256, ptr noundef @.str) #12, !dbg !493
    #dbg_value(i32 %4, !489, !DIExpression(), !491)
  %5 = load i8, ptr %0, align 1, !dbg !494
  %6 = icmp eq i8 %5, 0, !dbg !497
  br i1 %6, label %33, label %7, !dbg !498

7:                                                ; preds = %2
  %8 = sext i32 %4 to i64, !dbg !499
  br label %9, !dbg !499

9:                                                ; preds = %7, %23
  %10 = phi i64 [ %8, %7 ], [ %25, %23 ]
  %11 = phi i8 [ %5, %7 ], [ %29, %23 ]
  %12 = phi i32 [ %4, %7 ], [ %26, %23 ]
  %13 = phi ptr [ %0, %7 ], [ %28, %23 ]
    #dbg_value(i64 %10, !489, !DIExpression(), !491)
    #dbg_value(ptr %13, !486, !DIExpression(), !491)
  %14 = icmp ne i8 %11, 59, !dbg !500
  %15 = icmp slt i64 %10, 255
  %16 = select i1 %14, i1 %15, i1 false, !dbg !501
  br i1 %16, label %17, label %31, !dbg !501

17:                                               ; preds = %9
  %18 = icmp eq i8 %11, 92, !dbg !502
  br i1 %18, label %23, label %19, !dbg !504

19:                                               ; preds = %17
  %20 = zext i8 %11 to i32, !dbg !505
  %21 = call i32 @toupper(i32 noundef %20) #10, !dbg !506
  %22 = trunc i32 %21 to i8, !dbg !507
  br label %23, !dbg !508

23:                                               ; preds = %17, %19
  %24 = phi i8 [ %22, %19 ], [ 47, %17 ], !dbg !509
  %25 = add nsw i64 %10, 1, !dbg !510
  %26 = add nsw i32 %12, 1, !dbg !510
    #dbg_value(i64 %25, !489, !DIExpression(), !491)
  %27 = getelementptr inbounds i8, ptr %3, i64 %10, !dbg !511
  store i8 %24, ptr %27, align 1, !dbg !512
  %28 = getelementptr inbounds nuw i8, ptr %13, i64 1, !dbg !513
    #dbg_value(ptr %28, !486, !DIExpression(), !491)
  %29 = load i8, ptr %28, align 1, !dbg !494
  %30 = icmp eq i8 %29, 0, !dbg !514
  br i1 %30, label %33, label %9, !dbg !515, !llvm.loop !516

31:                                               ; preds = %9
  %32 = trunc nsw i64 %10 to i32
  br label %33, !dbg !518

33:                                               ; preds = %23, %31, %2
  %34 = phi i32 [ %4, %2 ], [ %32, %31 ], [ %26, %23 ], !dbg !491
  %35 = sext i32 %34 to i64, !dbg !518
  %36 = getelementptr inbounds i8, ptr %3, i64 %35, !dbg !518
  store i8 0, ptr %36, align 1, !dbg !519
  %37 = icmp sgt i32 %34, 4, !dbg !520
  br i1 %37, label %38, label %47, !dbg !522

38:                                               ; preds = %33
  %39 = zext nneg i32 %34 to i64, !dbg !523
  %40 = getelementptr i8, ptr %3, i64 %39, !dbg !523
  %41 = getelementptr i8, ptr %40, i64 -4, !dbg !523
  %42 = call i32 @strcmp(ptr noundef %41, ptr noundef nonnull @.str.7) #10, !dbg !524
  %43 = icmp eq i32 %42, 0, !dbg !525
  br i1 %43, label %44, label %47, !dbg !526

44:                                               ; preds = %38
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 10, !dbg !527
  %46 = call i32 @Port_FilePath(i32 noundef 0, i32 noundef 0, ptr noundef nonnull %45, ptr noundef nonnull @gPortMoviePath, i32 noundef 512) #12, !dbg !529
  br label %47, !dbg !530

47:                                               ; preds = %44, %38, %33
    #dbg_value(ptr %3, !458, !DIExpression(), !531)
  %48 = call i32 @Port_FileSize(ptr noundef nonnull %3) #10, !dbg !533
    #dbg_value(i32 %48, !464, !DIExpression(), !531)
  %49 = icmp slt i32 %48, 0, !dbg !534
  br i1 %49, label %57, label %50, !dbg !535

50:                                               ; preds = %47
  %51 = call ptr @Port_LowAlloc(i64 noundef 140) #10, !dbg !536
    #dbg_value(ptr %51, !463, !DIExpression(), !531)
  %52 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %51, i64 noundef 128, ptr noundef @.str.2, ptr noundef nonnull %3) #12, !dbg !537
  %53 = add nuw nsw i32 %48, 2047, !dbg !538
  %54 = lshr i32 %53, 11, !dbg !539
  %55 = getelementptr inbounds nuw i8, ptr %51, i64 128, !dbg !540
  store i32 %54, ptr %55, align 4, !dbg !541
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 136, !dbg !542
  store i32 1, ptr %56, align 4, !dbg !543
  br label %57, !dbg !544

57:                                               ; preds = %47, %50
  %58 = phi ptr [ %51, %50 ], [ null, %47 ], !dbg !531
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !545
  ret ptr %58, !dbg !546
}

; Function Attrs: noimplicitfloat
declare !dbg !547 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ADXF_Close(ptr noundef %0) local_unnamed_addr #0 !dbg !551 {
    #dbg_value(ptr %0, !555, !DIExpression(), !557)
    #dbg_value(ptr %0, !556, !DIExpression(), !557)
  %2 = icmp eq ptr %0, null, !dbg !558
  br i1 %2, label %4, label %3, !dbg !560

3:                                                ; preds = %1
  tail call void @Port_LowFree(ptr noundef nonnull %0) #10, !dbg !561
  br label %4, !dbg !563

4:                                                ; preds = %3, %1
  ret void, !dbg !564
}

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local void @Port_LowFree(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @ADXF_GetFsizeSct(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !566 {
    #dbg_value(ptr %0, !570, !DIExpression(), !571)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !572
  %3 = load i32, ptr %2, align 4, !dbg !573
  ret i32 %3, !dbg !574
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ADXF_ReadNw(ptr noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !575 {
    #dbg_value(ptr %0, !579, !DIExpression(), !584)
    #dbg_value(i32 %1, !580, !DIExpression(), !584)
    #dbg_value(ptr %2, !581, !DIExpression(), !584)
    #dbg_value(ptr %0, !582, !DIExpression(), !584)
  tail call void @Port_TestSlow(i32 noundef 0, i32 noundef %1) #10, !dbg !585
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !586
  %5 = load i32, ptr %4, align 4, !dbg !586
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !588
  %7 = load i32, ptr %6, align 4, !dbg !588
  %8 = sub nsw i32 %5, %7, !dbg !589
  %9 = tail call i32 @llvm.smin.i32(i32 %1, i32 %8), !dbg !590
    #dbg_value(i32 %9, !580, !DIExpression(), !584)
  %10 = shl nsw i32 %7, 11, !dbg !591
  %11 = sext i32 %9 to i64, !dbg !592
  %12 = shl nsw i64 %11, 11, !dbg !593
  %13 = tail call i64 @Port_FileReadAt(ptr noundef %0, i32 noundef %10, ptr noundef %2, i64 noundef %12) #10, !dbg !594
    #dbg_value(i64 %13, !583, !DIExpression(), !584)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 %13, !dbg !595
  %15 = sub i64 %12, %13, !dbg !596
  %16 = tail call ptr @memset(ptr noundef %14, i32 noundef 0, i64 noundef %15) #10, !dbg !597
  %17 = load i32, ptr %6, align 4, !dbg !598
  %18 = add nsw i32 %17, %9, !dbg !599
  store i32 %18, ptr %6, align 4, !dbg !600
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !601
  store i32 3, ptr %19, align 4, !dbg !602
  ret i32 %9, !dbg !603
}

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @Port_TestSlow(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local i64 @Port_FileReadAt(ptr noundef, i32 noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef i32 @ADXF_Stop(ptr noundef writeonly captures(none) initializes((136, 140)) %0) local_unnamed_addr #6 !dbg !613 {
    #dbg_value(ptr %0, !615, !DIExpression(), !616)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !617
  store i32 1, ptr %2, align 4, !dbg !618
  ret i32 0, !dbg !619
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @ADXF_GetStat(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !620 {
    #dbg_value(ptr %0, !622, !DIExpression(), !623)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !624
  %3 = load i32, ptr %2, align 4, !dbg !625
  ret i32 %3, !dbg !626
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @ADXF_Tell(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !627 {
    #dbg_value(ptr %0, !629, !DIExpression(), !630)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !631
  %3 = load i32, ptr %2, align 4, !dbg !632
  ret i32 %3, !dbg !633
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXPS2_ExecVint(i32 noundef %0) local_unnamed_addr #7 !dbg !634 {
    #dbg_value(i32 %0, !638, !DIExpression(), !639)
  ret void, !dbg !640
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXPS2_SetupDvdFs(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !641 {
    #dbg_value(ptr %0, !643, !DIExpression(), !644)
  ret void, !dbg !645
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXPS2_LoadFcacheDvd(ptr noundef readnone captures(none) %0) local_unnamed_addr #7 !dbg !646 {
    #dbg_value(ptr %0, !648, !DIExpression(), !649)
  ret void, !dbg !650
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXPS2_SetupThrd(ptr noundef readnone captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !651 {
    #dbg_value(ptr %0, !655, !DIExpression(), !657)
    #dbg_value(i32 %1, !656, !DIExpression(), !657)
  ret void, !dbg !658
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXM_ExecMain() local_unnamed_addr #7 !dbg !659 {
  ret void, !dbg !662
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ADXM_WaitVsync() local_unnamed_addr #0 !dbg !663 {
  tail call void @Port_VBlank() #10, !dbg !664
  ret void, !dbg !665
}

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @Port_VBlank() local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ADXERR_EntryErrFunc(ptr noundef readnone captures(none) %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #7 !dbg !667 {
    #dbg_value(ptr %0, !674, !DIExpression(), !676)
    #dbg_value(ptr %1, !675, !DIExpression(), !676)
  ret void, !dbg !677
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceCdGetDiskTypeSafe() local_unnamed_addr #7 !dbg !678 {
  ret i32 20, !dbg !681
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceCdStatus() local_unnamed_addr #7 !dbg !682 {
  ret i32 10, !dbg !683
}

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !695 dso_local i32 @Port_StoryChapter() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local i64 @strlen(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local i32 @PortStages_Alias(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local i32 @PortSongs_Alias(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local i32 @strncmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !711 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local i32 @Port_FileSize(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local ptr @Port_LowAlloc(i64 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!23}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124, !125}
!llvm.ident = !{!126}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_file.c", directory: "/tmp/bt3-piccolo-ch8-20261206")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 11)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 131, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 3)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 134, type: !9, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 140, type: !3, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !2, line: 143, type: !18, isLocal: true, isDefinition: true)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 6)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "sPartDir", scope: !23, file: !2, line: 34, type: !116, isLocal: true, isDefinition: true)
!23 = distinct !DICompileUnit(language: DW_LANG_C99, file: !24, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !25, retainedTypes: !33, globals: !56, splitDebugInlining: false, nameTableKind: None)
!24 = !DIFile(filename: "/tmp/bt3-piccolo-ch8-20261206/port/src/plat_file.c", directory: "/tmp/bt3-piccolo-ch8-20261206")
!25 = !{!26}
!26 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !2, line: 19, baseType: !27, size: 32, elements: !28)
!27 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!28 = !{!29, !30, !31, !32}
!29 = !DIEnumerator(name: "STAT_STOP", value: 1)
!30 = !DIEnumerator(name: "STAT_READING", value: 2)
!31 = !DIEnumerator(name: "STAT_READEND", value: 3)
!32 = !DIEnumerator(name: "STAT_ERROR", value: 4)
!33 = !{!34, !4, !35, !36, !39, !53, !54, !48}
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!35 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !37, line: 40, baseType: !38)
!37 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!38 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortFile", file: !2, line: 28, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortFile", file: !2, line: 23, size: 1120, elements: !42)
!42 = !{!43, !47, !51, !52}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "rel", scope: !41, file: !2, line: 24, baseType: !44, size: 1024)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1024, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 128)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "sizeSct", scope: !41, file: !2, line: 25, baseType: !48, size: 32, offset: 1024)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !49, line: 39, baseType: !50)
!49 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!50 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "posSct", scope: !41, file: !2, line: 26, baseType: !48, size: 32, offset: 1056)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !41, file: !2, line: 27, baseType: !48, size: 32, offset: 1088)
!53 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !49, line: 36, baseType: !35)
!56 = !{!0, !7, !12, !14, !16, !57, !62, !64, !21, !69, !74, !79, !81, !86, !91, !111}
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !2, line: 173, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 8)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !2, line: 176, type: !59, isLocal: true, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !2, line: 203, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 5)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "gPortMoviePath", scope: !23, file: !2, line: 35, type: !71, isLocal: false, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4096, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 512)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !2, line: 41, type: !76, isLocal: true, isDefinition: true)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 9)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !2, line: 42, type: !76, isLocal: true, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !2, line: 53, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 33)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !2, line: 56, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 12)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "buf", scope: !93, file: !2, line: 63, type: !71, isLocal: true, isDefinition: true)
!93 = distinct !DISubprogram(name: "alias_target", scope: !2, file: !2, line: 62, type: !94, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !98, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{!96, !96}
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!97 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!98 = !{!99, !100, !101, !102, !103, !104, !105}
!99 = !DILocalVariable(name: "rel", arg: 1, scope: !93, file: !2, line: 62, type: !96)
!100 = !DILocalVariable(name: "list", scope: !93, file: !2, line: 64, type: !96)
!101 = !DILocalVariable(name: "p", scope: !93, file: !2, line: 65, type: !96)
!102 = !DILocalVariable(name: "eq", scope: !93, file: !2, line: 65, type: !96)
!103 = !DILocalVariable(name: "end", scope: !93, file: !2, line: 65, type: !96)
!104 = !DILocalVariable(name: "rl", scope: !93, file: !2, line: 66, type: !36)
!105 = !DILocalVariable(name: "n", scope: !106, file: !2, line: 85, type: !36)
!106 = distinct !DILexicalBlock(scope: !107, file: !2, line: 84, column: 65)
!107 = distinct !DILexicalBlock(scope: !108, file: !2, line: 84, column: 13)
!108 = distinct !DILexicalBlock(scope: !109, file: !2, line: 77, column: 45)
!109 = distinct !DILexicalBlock(scope: !110, file: !2, line: 77, column: 5)
!110 = distinct !DILexicalBlock(scope: !93, file: !2, line: 77, column: 5)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !2, line: 64, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 15)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 4096, elements: !117)
!117 = !{!61, !118}
!118 = !DISubrange(count: 64)
!119 = !{i32 7, !"Dwarf Version", i32 4}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 2}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 1, !"MaxTLSAlign", i32 65536}
!125 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!126 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!127 = distinct !DISubprogram(name: "Port_FileRoot", scope: !2, file: !2, line: 44, type: !128, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, keyInstructions: true)
!128 = !DISubroutineType(types: !129)
!129 = !{!96}
!130 = !DILocation(line: 41, column: 21, scope: !131, inlinedAt: !134, atomGroup: 1, atomRank: 2)
!131 = distinct !DISubprogram(name: "root", scope: !2, file: !2, line: 40, type: !128, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !132, keyInstructions: true)
!132 = !{!133}
!133 = !DILocalVariable(name: "r", scope: !131, file: !2, line: 41, type: !96)
!134 = distinct !DILocation(line: 44, column: 42, scope: !127)
!135 = !DILocation(line: 0, scope: !131, inlinedAt: !134)
!136 = !DILocation(line: 42, column: 14, scope: !131, inlinedAt: !134, atomGroup: 3, atomRank: 2)
!137 = !DILocation(line: 42, column: 12, scope: !131, inlinedAt: !134, atomGroup: 3, atomRank: 1)
!138 = !DILocation(line: 44, column: 35, scope: !127, atomGroup: 1, atomRank: 1)
!139 = distinct !DISubprogram(name: "Port_FilePath", scope: !2, file: !2, line: 112, type: !140, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !143, keyInstructions: true)
!140 = !DISubroutineType(types: !141)
!141 = !{!50, !50, !50, !96, !142, !50}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!143 = !{!144, !145, !146, !147, !148, !149, !153, !167, !168}
!144 = !DILocalVariable(name: "ptid", arg: 1, scope: !139, file: !2, line: 112, type: !50)
!145 = !DILocalVariable(name: "flid", arg: 2, scope: !139, file: !2, line: 112, type: !50)
!146 = !DILocalVariable(name: "fname", arg: 3, scope: !139, file: !2, line: 112, type: !96)
!147 = !DILocalVariable(name: "out", arg: 4, scope: !139, file: !2, line: 112, type: !142)
!148 = !DILocalVariable(name: "size", arg: 5, scope: !139, file: !2, line: 112, type: !50)
!149 = !DILocalVariable(name: "rel", scope: !139, file: !2, line: 113, type: !150)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 256)
!153 = !DILocalVariable(name: "fp", scope: !139, file: !2, line: 114, type: !154)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !156, line: 34, baseType: !157)
!156 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !156, line: 24, size: 384, align: 64, elements: !158)
!158 = !{!159, !160, !161, !162, !163, !164, !165, !166}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !157, file: !156, line: 25, baseType: !142, size: 64)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !157, file: !156, line: 26, baseType: !50, size: 32, offset: 64)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !157, file: !156, line: 27, baseType: !142, size: 64, offset: 128)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !157, file: !156, line: 28, baseType: !50, size: 32, offset: 192)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !157, file: !156, line: 29, baseType: !50, size: 32, offset: 224)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !157, file: !156, line: 30, baseType: !50, size: 32, offset: 256)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !157, file: !156, line: 31, baseType: !50, size: 32, offset: 288)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !157, file: !156, line: 32, baseType: !142, size: 64, offset: 320)
!167 = !DILocalVariable(name: "n", scope: !139, file: !2, line: 115, type: !50)
!168 = !DILocalVariable(name: "a", scope: !169, file: !2, line: 129, type: !96)
!169 = distinct !DILexicalBlock(scope: !139, file: !2, line: 126, column: 5)
!170 = distinct !DIAssignID()
!171 = !DILocation(line: 0, scope: !139)
!172 = !DILocation(line: 113, column: 5, scope: !139)
!173 = !DILocation(line: 117, column: 15, scope: !174, atomGroup: 1, atomRank: 2)
!174 = distinct !DILexicalBlock(scope: !139, file: !2, line: 117, column: 9)
!175 = !DILocation(line: 117, column: 15, scope: !174, atomGroup: 1, atomRank: 1)
!176 = !DILocation(line: 118, column: 13, scope: !177, atomGroup: 2, atomRank: 2)
!177 = distinct !DILexicalBlock(scope: !174, file: !2, line: 117, column: 31)
!178 = !DILocation(line: 119, column: 16, scope: !179)
!179 = distinct !DILexicalBlock(scope: !180, file: !2, line: 119, column: 9)
!180 = distinct !DILexicalBlock(scope: !177, file: !2, line: 119, column: 9)
!181 = !DILocation(line: 119, column: 23, scope: !179, atomGroup: 39, atomRank: 2)
!182 = !DILocation(line: 119, column: 31, scope: !179, atomGroup: 39, atomRank: 1)
!183 = !DILocation(line: 119, column: 9, scope: !180)
!184 = !DILocation(line: 119, column: 41, scope: !179, atomGroup: 4, atomRank: 2)
!185 = !DILocation(line: 119, column: 48, scope: !179, atomGroup: 4, atomRank: 1)
!186 = !DILocation(line: 120, column: 31, scope: !187, atomGroup: 7, atomRank: 2)
!187 = distinct !DILexicalBlock(scope: !179, file: !2, line: 119, column: 69)
!188 = !DILocation(line: 120, column: 24, scope: !187, atomGroup: 7, atomRank: 1)
!189 = !DILocation(line: 120, column: 61, scope: !187)
!190 = !DILocation(line: 120, column: 53, scope: !187)
!191 = !DILocation(line: 120, column: 24, scope: !187, atomGroup: 6, atomRank: 2)
!192 = !DILocation(line: 120, column: 24, scope: !187)
!193 = !DILocation(line: 120, column: 24, scope: !187, atomGroup: 6, atomRank: 3)
!194 = !DILocation(line: 120, column: 18, scope: !187, atomGroup: 8, atomRank: 2)
!195 = !DILocation(line: 120, column: 13, scope: !187)
!196 = !DILocation(line: 120, column: 22, scope: !187, atomGroup: 6, atomRank: 1)
!197 = !DILocation(line: 119, column: 65, scope: !179, atomGroup: 9, atomRank: 2)
!198 = !DILocation(line: 119, column: 23, scope: !179, atomGroup: 3, atomRank: 2)
!199 = !DILocation(line: 119, column: 31, scope: !179, atomGroup: 3, atomRank: 1)
!200 = distinct !{!200, !183, !201}
!201 = !DILocation(line: 121, column: 9, scope: !180)
!202 = !DILocation(line: 122, column: 9, scope: !177)
!203 = !DILocation(line: 0, scope: !177)
!204 = !DILocation(line: 122, column: 16, scope: !177, atomGroup: 11, atomRank: 1)
!205 = !DILocation(line: 123, column: 5, scope: !177)
!206 = !DILocalVariable(name: "ptid", arg: 1, scope: !207, file: !2, line: 48, type: !50)
!207 = distinct !DISubprogram(name: "partition_entry", scope: !2, file: !2, line: 48, type: !208, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !210, keyInstructions: true)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !50, !50, !142, !36}
!210 = !{!206, !211, !212, !213, !214}
!211 = !DILocalVariable(name: "flid", arg: 2, scope: !207, file: !2, line: 48, type: !50)
!212 = !DILocalVariable(name: "rel", arg: 3, scope: !207, file: !2, line: 48, type: !142)
!213 = !DILocalVariable(name: "size", arg: 4, scope: !207, file: !2, line: 48, type: !36)
!214 = !DILocalVariable(name: "dir", scope: !207, file: !2, line: 50, type: !96)
!215 = !DILocation(line: 0, scope: !207, inlinedAt: !216)
!216 = distinct !DILocation(line: 124, column: 9, scope: !217)
!217 = distinct !DILexicalBlock(scope: !174, file: !2, line: 123, column: 12)
!218 = !DILocation(line: 50, column: 37, scope: !207, inlinedAt: !216)
!219 = !DILocation(line: 50, column: 23, scope: !207, inlinedAt: !216)
!220 = !DILocation(line: 51, column: 22, scope: !221, inlinedAt: !216, atomGroup: 2, atomRank: 1)
!221 = distinct !DILexicalBlock(scope: !207, file: !2, line: 51, column: 9)
!222 = !DILocation(line: 51, column: 56, scope: !221, inlinedAt: !216)
!223 = !DILocation(line: 51, column: 79, scope: !221, inlinedAt: !216, atomGroup: 5, atomRank: 2)
!224 = !DILocation(line: 51, column: 84, scope: !221, inlinedAt: !216, atomGroup: 5, atomRank: 1)
!225 = !DILocation(line: 52, column: 9, scope: !221, inlinedAt: !216)
!226 = !DILocation(line: 52, column: 29, scope: !221, inlinedAt: !216, atomGroup: 6, atomRank: 2)
!227 = !DILocation(line: 51, column: 84, scope: !221, inlinedAt: !216, atomGroup: 6, atomRank: 1)
!228 = !DILocation(line: 53, column: 9, scope: !229, inlinedAt: !216)
!229 = distinct !DILexicalBlock(scope: !221, file: !2, line: 52, column: 35)
!230 = !DILocation(line: 54, column: 9, scope: !229, inlinedAt: !216, atomGroup: 7, atomRank: 1)
!231 = !DILocation(line: 56, column: 5, scope: !207, inlinedAt: !216)
!232 = !DILocation(line: 57, column: 1, scope: !207, inlinedAt: !216)
!233 = !DILocation(line: 0, scope: !93, inlinedAt: !234)
!234 = distinct !DILocation(line: 129, column: 25, scope: !169)
!235 = !DILocation(line: 64, column: 24, scope: !93, inlinedAt: !234, atomGroup: 1, atomRank: 2)
!236 = !DILocation(line: 66, column: 17, scope: !93, inlinedAt: !234, atomGroup: 2, atomRank: 2)
!237 = !DILocation(line: 68, column: 9, scope: !238, inlinedAt: !234)
!238 = distinct !DILexicalBlock(scope: !93, file: !2, line: 68, column: 9)
!239 = !DILocation(line: 68, column: 9, scope: !238, inlinedAt: !234, atomGroup: 3, atomRank: 2)
!240 = !DILocation(line: 68, column: 9, scope: !238, inlinedAt: !234, atomGroup: 3, atomRank: 1)
!241 = !DILocation(line: 71, column: 9, scope: !242, inlinedAt: !234)
!242 = distinct !DILexicalBlock(scope: !93, file: !2, line: 71, column: 9)
!243 = !DILocation(line: 71, column: 9, scope: !242, inlinedAt: !234, atomGroup: 5, atomRank: 2)
!244 = !DILocation(line: 71, column: 9, scope: !242, inlinedAt: !234, atomGroup: 5, atomRank: 1)
!245 = !DILocation(line: 74, column: 14, scope: !246, inlinedAt: !234, atomGroup: 7, atomRank: 2)
!246 = distinct !DILexicalBlock(scope: !93, file: !2, line: 74, column: 9)
!247 = !DILocation(line: 74, column: 14, scope: !246, inlinedAt: !234, atomGroup: 7, atomRank: 1)
!248 = !DILocation(line: 77, column: 20, scope: !109, inlinedAt: !234)
!249 = !DILocation(line: 77, column: 23, scope: !109, inlinedAt: !234, atomGroup: 35, atomRank: 1)
!250 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !234, atomGroup: 36, atomRank: 1)
!251 = !DILocation(line: 78, column: 14, scope: !108, inlinedAt: !234, atomGroup: 12, atomRank: 2)
!252 = !DILocation(line: 79, column: 15, scope: !108, inlinedAt: !234, atomGroup: 13, atomRank: 2)
!253 = !DILocation(line: 80, column: 16, scope: !254, inlinedAt: !234, atomGroup: 14, atomRank: 2)
!254 = distinct !DILexicalBlock(scope: !108, file: !2, line: 80, column: 13)
!255 = !DILocation(line: 80, column: 31, scope: !254, inlinedAt: !234, atomGroup: 14, atomRank: 1)
!256 = !DILocation(line: 80, column: 39, scope: !254, inlinedAt: !234, atomGroup: 15, atomRank: 2)
!257 = !DILocation(line: 80, column: 54, scope: !254, inlinedAt: !234, atomGroup: 15, atomRank: 1)
!258 = !DILocation(line: 81, column: 21, scope: !259, inlinedAt: !234, atomGroup: 17, atomRank: 2)
!259 = distinct !DILexicalBlock(scope: !260, file: !2, line: 81, column: 17)
!260 = distinct !DILexicalBlock(scope: !254, file: !2, line: 80, column: 68)
!261 = !DILocation(line: 81, column: 21, scope: !259, inlinedAt: !234, atomGroup: 17, atomRank: 1)
!262 = !DILocation(line: 84, column: 25, scope: !107, inlinedAt: !234)
!263 = !DILocation(line: 84, column: 30, scope: !107, inlinedAt: !234, atomGroup: 20, atomRank: 2)
!264 = !DILocation(line: 84, column: 36, scope: !107, inlinedAt: !234, atomGroup: 20, atomRank: 1)
!265 = !DILocation(line: 84, column: 39, scope: !107, inlinedAt: !234)
!266 = !DILocation(line: 84, column: 59, scope: !107, inlinedAt: !234, atomGroup: 21, atomRank: 2)
!267 = !DILocation(line: 84, column: 36, scope: !107, inlinedAt: !234, atomGroup: 21, atomRank: 1)
!268 = !DILocation(line: 85, scope: !106, inlinedAt: !234)
!269 = !DILocation(line: 85, column: 24, scope: !106, inlinedAt: !234, atomGroup: 23, atomRank: 1)
!270 = !DILocation(line: 85, column: 58, scope: !106, inlinedAt: !234)
!271 = !DILocation(line: 85, column: 24, scope: !106, inlinedAt: !234)
!272 = !DILocation(line: 85, column: 72, scope: !106, inlinedAt: !234)
!273 = !DILocation(line: 85, column: 24, scope: !106, inlinedAt: !234, atomGroup: 22, atomRank: 2)
!274 = !DILocation(line: 0, scope: !106, inlinedAt: !234)
!275 = !DILocation(line: 86, column: 19, scope: !276, inlinedAt: !234, atomGroup: 24, atomRank: 1)
!276 = distinct !DILexicalBlock(scope: !106, file: !2, line: 86, column: 17)
!277 = !DILocation(line: 87, column: 13, scope: !106, inlinedAt: !234)
!278 = !DILocation(line: 88, column: 13, scope: !106, inlinedAt: !234)
!279 = !DILocation(line: 88, column: 20, scope: !106, inlinedAt: !234, atomGroup: 26, atomRank: 1)
!280 = !DILocation(line: 91, column: 17, scope: !281, inlinedAt: !234, atomGroup: 28, atomRank: 1)
!281 = distinct !DILexicalBlock(scope: !108, file: !2, line: 91, column: 13)
!282 = !DILocation(line: 77, column: 40, scope: !109, inlinedAt: !234, atomGroup: 30, atomRank: 2)
!283 = !DILocation(line: 77, column: 23, scope: !109, inlinedAt: !234, atomGroup: 10, atomRank: 1)
!284 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !234, atomGroup: 11, atomRank: 1)
!285 = distinct !{!285, !286, !287}
!286 = !DILocation(line: 77, column: 5, scope: !110, inlinedAt: !234)
!287 = !DILocation(line: 92, column: 5, scope: !110, inlinedAt: !234)
!288 = !DILocation(line: 0, scope: !169)
!289 = !DILocation(line: 131, column: 18, scope: !290, atomGroup: 14, atomRank: 2)
!290 = distinct !DILexicalBlock(scope: !291, file: !2, line: 130, column: 31)
!291 = distinct !DILexicalBlock(scope: !169, file: !2, line: 130, column: 13)
!292 = !DILocation(line: 132, column: 20, scope: !293, atomGroup: 15, atomRank: 2)
!293 = distinct !DILexicalBlock(scope: !290, file: !2, line: 132, column: 17)
!294 = !DILocation(line: 132, column: 20, scope: !293, atomGroup: 15, atomRank: 1)
!295 = !DILocation(line: 133, column: 17, scope: !296)
!296 = distinct !DILexicalBlock(scope: !293, file: !2, line: 132, column: 36)
!297 = !DILocation(line: 134, column: 31, scope: !296)
!298 = !DILocation(line: 134, column: 17, scope: !296)
!299 = !DILocation(line: 137, column: 13, scope: !290)
!300 = !DILocation(line: 138, column: 9, scope: !290)
!301 = !DILocation(line: 140, column: 19, scope: !139)
!302 = !DILocation(line: 41, column: 21, scope: !131, inlinedAt: !303, atomGroup: 1, atomRank: 2)
!303 = distinct !DILocation(line: 140, column: 47, scope: !139)
!304 = !DILocation(line: 0, scope: !131, inlinedAt: !303)
!305 = !DILocation(line: 42, column: 14, scope: !131, inlinedAt: !303, atomGroup: 3, atomRank: 2)
!306 = !DILocation(line: 42, column: 12, scope: !131, inlinedAt: !303, atomGroup: 3, atomRank: 1)
!307 = !DILocation(line: 140, column: 5, scope: !139)
!308 = !DILocation(line: 141, column: 10, scope: !139, atomGroup: 17, atomRank: 2)
!309 = !DILocation(line: 142, column: 12, scope: !310, atomGroup: 18, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !139, file: !2, line: 142, column: 9)
!311 = !DILocation(line: 142, column: 12, scope: !310, atomGroup: 18, atomRank: 1)
!312 = !DILocation(line: 41, column: 21, scope: !131, inlinedAt: !313, atomGroup: 1, atomRank: 2)
!313 = distinct !DILocation(line: 143, column: 46, scope: !314)
!314 = distinct !DILexicalBlock(scope: !310, file: !2, line: 142, column: 28)
!315 = !DILocation(line: 0, scope: !131, inlinedAt: !313)
!316 = !DILocation(line: 42, column: 14, scope: !131, inlinedAt: !313, atomGroup: 3, atomRank: 2)
!317 = !DILocation(line: 42, column: 12, scope: !131, inlinedAt: !313, atomGroup: 3, atomRank: 1)
!318 = !DILocation(line: 143, column: 9, scope: !314)
!319 = !DILocation(line: 144, column: 14, scope: !314, atomGroup: 19, atomRank: 2)
!320 = !DILocation(line: 146, column: 12, scope: !321, atomGroup: 20, atomRank: 2)
!321 = distinct !DILexicalBlock(scope: !139, file: !2, line: 146, column: 9)
!322 = !DILocation(line: 146, column: 12, scope: !321, atomGroup: 20, atomRank: 1)
!323 = !DILocation(line: 149, column: 5, scope: !139)
!324 = !DILocation(line: 150, column: 5, scope: !139, atomGroup: 22, atomRank: 1)
!325 = !DILocation(line: 151, column: 1, scope: !139)
!326 = !DILocation(line: 151, column: 1, scope: !139, atomGroup: 23, atomRank: 1)
!327 = distinct !DISubprogram(name: "snprintf", scope: !156, file: !156, line: 437, type: !328, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !330, keyInstructions: true)
!328 = !DISubroutineType(types: !329)
!329 = !{!50, !142, !36, !96, null}
!330 = !{!331, !332, !333, !334, !335}
!331 = !DILocalVariable(name: "__stream", arg: 1, scope: !327, file: !156, line: 437, type: !142)
!332 = !DILocalVariable(name: "__n", arg: 2, scope: !327, file: !156, line: 437, type: !36)
!333 = !DILocalVariable(name: "__format", arg: 3, scope: !327, file: !156, line: 437, type: !96)
!334 = !DILocalVariable(name: "__retval", scope: !327, file: !156, line: 439, type: !50)
!335 = !DILocalVariable(name: "__local_argv", scope: !327, file: !156, line: 440, type: !336)
!336 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !142)
!337 = distinct !DIAssignID()
!338 = !DILocation(line: 0, scope: !327)
!339 = !DILocation(line: 440, column: 3, scope: !327)
!340 = !DILocation(line: 440, column: 35, scope: !327)
!341 = !DILocation(line: 441, column: 58, scope: !327)
!342 = !DILocation(line: 441, column: 14, scope: !327, atomGroup: 1, atomRank: 2)
!343 = !DILocation(line: 442, column: 3, scope: !327)
!344 = !DILocation(line: 444, column: 1, scope: !327)
!345 = !DILocation(line: 443, column: 3, scope: !327, atomGroup: 3, atomRank: 1)
!346 = !DISubprogram(name: "toupper", scope: !347, file: !347, line: 132, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/ctype.h", directory: "")
!348 = !DISubroutineType(types: !349)
!349 = !{!50, !50}
!350 = !DISubprogram(name: "fopen", scope: !156, file: !156, line: 654, type: !351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubroutineType(types: !352)
!352 = !{!154, !353, !353}
!353 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !96)
!354 = !DISubprogram(name: "fclose", scope: !156, file: !156, line: 633, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = !DISubroutineType(types: !356)
!356 = !{!50, !154}
!357 = distinct !DISubprogram(name: "ADXF_LoadPartitionNw", scope: !2, file: !2, line: 154, type: !358, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !360, keyInstructions: true)
!358 = !DISubroutineType(types: !359)
!359 = !{!50, !50, !142, !34, !34}
!360 = !{!361, !362, !363, !364, !365, !366, !367}
!361 = !DILocalVariable(name: "ptid", arg: 1, scope: !357, file: !2, line: 154, type: !50)
!362 = !DILocalVariable(name: "fname", arg: 2, scope: !357, file: !2, line: 154, type: !142)
!363 = !DILocalVariable(name: "dir", arg: 3, scope: !357, file: !2, line: 154, type: !34)
!364 = !DILocalVariable(name: "ptinfo", arg: 4, scope: !357, file: !2, line: 154, type: !34)
!365 = !DILocalVariable(name: "base", scope: !357, file: !2, line: 155, type: !96)
!366 = !DILocalVariable(name: "p", scope: !357, file: !2, line: 156, type: !96)
!367 = !DILocalVariable(name: "n", scope: !357, file: !2, line: 157, type: !50)
!368 = !DILocation(line: 0, scope: !357)
!369 = !DILocation(line: 161, column: 10, scope: !370)
!370 = distinct !DILexicalBlock(scope: !357, file: !2, line: 161, column: 5)
!371 = !DILocation(line: 161, scope: !370, atomGroup: 3, atomRank: 1)
!372 = !DILocation(line: 161, column: 21, scope: !373)
!373 = distinct !DILexicalBlock(scope: !370, file: !2, line: 161, column: 5)
!374 = !DILocation(line: 161, column: 5, scope: !370, atomGroup: 5, atomRank: 1)
!375 = !DILocation(line: 166, column: 20, scope: !376)
!376 = distinct !DILexicalBlock(scope: !377, file: !2, line: 166, column: 5)
!377 = distinct !DILexicalBlock(scope: !357, file: !2, line: 166, column: 5)
!378 = !DILocation(line: 166, column: 23, scope: !376, atomGroup: 40, atomRank: 2)
!379 = !DILocation(line: 166, column: 31, scope: !376, atomGroup: 40, atomRank: 1)
!380 = !DILocation(line: 163, column: 22, scope: !381, atomGroup: 8, atomRank: 2)
!381 = distinct !DILexicalBlock(scope: !382, file: !2, line: 162, column: 38)
!382 = distinct !DILexicalBlock(scope: !383, file: !2, line: 162, column: 13)
!383 = distinct !DILexicalBlock(scope: !373, file: !2, line: 161, column: 38)
!384 = !DILocation(line: 164, column: 9, scope: !381)
!385 = !DILocation(line: 161, column: 34, scope: !373, atomGroup: 9, atomRank: 2)
!386 = !DILocation(line: 161, column: 5, scope: !373)
!387 = distinct !{!387, !388, !389}
!388 = !DILocation(line: 161, column: 5, scope: !370)
!389 = !DILocation(line: 165, column: 5, scope: !370)
!390 = !DILocation(line: 166, column: 37, scope: !376, atomGroup: 13, atomRank: 2)
!391 = !DILocation(line: 166, column: 44, scope: !376, atomGroup: 13, atomRank: 1)
!392 = !DILocation(line: 167, column: 49, scope: !393)
!393 = distinct !DILexicalBlock(scope: !376, file: !2, line: 166, column: 60)
!394 = !DILocation(line: 167, column: 41, scope: !393, atomGroup: 15, atomRank: 3)
!395 = !DILocation(line: 167, column: 35, scope: !393, atomGroup: 15, atomRank: 2)
!396 = !DILocation(line: 167, column: 29, scope: !393, atomGroup: 16, atomRank: 2)
!397 = !DILocation(line: 167, column: 9, scope: !393)
!398 = !DILocation(line: 167, column: 33, scope: !393, atomGroup: 15, atomRank: 1)
!399 = !DILocation(line: 166, column: 56, scope: !376, atomGroup: 17, atomRank: 2)
!400 = !DILocation(line: 166, column: 23, scope: !376, atomGroup: 12, atomRank: 2)
!401 = !DILocation(line: 166, column: 31, scope: !376, atomGroup: 12, atomRank: 1)
!402 = distinct !{!402, !403, !404}
!403 = !DILocation(line: 166, column: 5, scope: !377)
!404 = !DILocation(line: 168, column: 5, scope: !377)
!405 = !DILocation(line: 169, column: 5, scope: !357)
!406 = !DILocation(line: 169, column: 19, scope: !357)
!407 = !DILocation(line: 169, column: 27, scope: !357, atomGroup: 19, atomRank: 1)
!408 = !DILocation(line: 172, column: 9, scope: !409)
!409 = distinct !DILexicalBlock(scope: !357, file: !2, line: 172, column: 9)
!410 = !DILocation(line: 172, column: 24, scope: !409, atomGroup: 20, atomRank: 2)
!411 = !DILocation(line: 172, column: 24, scope: !409, atomGroup: 20, atomRank: 1)
!412 = !DILocation(line: 173, column: 9, scope: !413)
!413 = distinct !DILexicalBlock(scope: !409, file: !2, line: 172, column: 33)
!414 = !DILocation(line: 174, column: 5, scope: !413)
!415 = !DILocation(line: 175, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !357, file: !2, line: 175, column: 9)
!417 = !DILocation(line: 175, column: 24, scope: !416, atomGroup: 21, atomRank: 2)
!418 = !DILocation(line: 175, column: 24, scope: !416, atomGroup: 21, atomRank: 1)
!419 = !DILocation(line: 176, column: 9, scope: !420)
!420 = distinct !DILexicalBlock(scope: !416, file: !2, line: 175, column: 33)
!421 = !DILocation(line: 177, column: 5, scope: !420)
!422 = !DILocation(line: 178, column: 5, scope: !357, atomGroup: 23, atomRank: 1)
!423 = !DISubprogram(name: "tolower", scope: !347, file: !347, line: 133, type: !348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = distinct !DISubprogram(name: "ADXF_GetPtStat", scope: !2, file: !2, line: 181, type: !348, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !425, keyInstructions: true)
!425 = !{!426}
!426 = !DILocalVariable(name: "ptid", arg: 1, scope: !424, file: !2, line: 181, type: !50)
!427 = !DILocation(line: 0, scope: !424)
!428 = !DILocation(line: 182, column: 26, scope: !424)
!429 = !DILocation(line: 182, column: 12, scope: !424)
!430 = !DILocation(line: 182, column: 34, scope: !424)
!431 = !DILocation(line: 182, column: 12, scope: !424, atomGroup: 1, atomRank: 2)
!432 = !DILocation(line: 182, column: 5, scope: !424, atomGroup: 1, atomRank: 1)
!433 = distinct !DISubprogram(name: "ADXF_OpenAfs", scope: !2, file: !2, line: 185, type: !434, scopeLine: 185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !436, keyInstructions: true)
!434 = !DISubroutineType(types: !435)
!435 = !{!34, !50, !50}
!436 = !{!437, !438, !439}
!437 = !DILocalVariable(name: "ptid", arg: 1, scope: !433, file: !2, line: 185, type: !50)
!438 = !DILocalVariable(name: "flid", arg: 2, scope: !433, file: !2, line: 185, type: !50)
!439 = !DILocalVariable(name: "rel", scope: !433, file: !2, line: 186, type: !44)
!440 = distinct !DIAssignID()
!441 = !DILocation(line: 0, scope: !433)
!442 = !DILocation(line: 186, column: 5, scope: !433)
!443 = !DILocation(line: 0, scope: !207, inlinedAt: !444)
!444 = distinct !DILocation(line: 188, column: 5, scope: !433)
!445 = !DILocation(line: 50, column: 37, scope: !207, inlinedAt: !444)
!446 = !DILocation(line: 50, column: 23, scope: !207, inlinedAt: !444)
!447 = !DILocation(line: 51, column: 22, scope: !221, inlinedAt: !444, atomGroup: 2, atomRank: 1)
!448 = !DILocation(line: 51, column: 56, scope: !221, inlinedAt: !444)
!449 = !DILocation(line: 51, column: 79, scope: !221, inlinedAt: !444, atomGroup: 5, atomRank: 2)
!450 = !DILocation(line: 51, column: 84, scope: !221, inlinedAt: !444, atomGroup: 5, atomRank: 1)
!451 = !DILocation(line: 52, column: 9, scope: !221, inlinedAt: !444)
!452 = !DILocation(line: 52, column: 29, scope: !221, inlinedAt: !444, atomGroup: 6, atomRank: 2)
!453 = !DILocation(line: 51, column: 84, scope: !221, inlinedAt: !444, atomGroup: 6, atomRank: 1)
!454 = !DILocation(line: 53, column: 9, scope: !229, inlinedAt: !444)
!455 = !DILocation(line: 54, column: 9, scope: !229, inlinedAt: !444, atomGroup: 7, atomRank: 1)
!456 = !DILocation(line: 56, column: 5, scope: !207, inlinedAt: !444)
!457 = !DILocation(line: 57, column: 1, scope: !207, inlinedAt: !444)
!458 = !DILocalVariable(name: "rel", arg: 1, scope: !459, file: !2, line: 96, type: !96)
!459 = distinct !DISubprogram(name: "open_rel", scope: !2, file: !2, line: 96, type: !460, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !462, keyInstructions: true)
!460 = !DISubroutineType(types: !461)
!461 = !{!39, !96}
!462 = !{!458, !463, !464}
!463 = !DILocalVariable(name: "f", scope: !459, file: !2, line: 97, type: !39)
!464 = !DILocalVariable(name: "size", scope: !459, file: !2, line: 98, type: !53)
!465 = !DILocation(line: 0, scope: !459, inlinedAt: !466)
!466 = distinct !DILocation(line: 189, column: 12, scope: !433)
!467 = !DILocation(line: 98, column: 17, scope: !459, inlinedAt: !466, atomGroup: 1, atomRank: 2)
!468 = !DILocation(line: 100, column: 14, scope: !469, inlinedAt: !466, atomGroup: 2, atomRank: 2)
!469 = distinct !DILexicalBlock(scope: !459, file: !2, line: 100, column: 9)
!470 = !DILocation(line: 100, column: 14, scope: !469, inlinedAt: !466, atomGroup: 2, atomRank: 1)
!471 = !DILocation(line: 103, column: 9, scope: !459, inlinedAt: !466, atomGroup: 4, atomRank: 2)
!472 = !DILocation(line: 104, column: 5, scope: !459, inlinedAt: !466)
!473 = !DILocation(line: 105, column: 41, scope: !459, inlinedAt: !466)
!474 = !DILocation(line: 105, column: 46, scope: !459, inlinedAt: !466, atomGroup: 5, atomRank: 2)
!475 = !DILocation(line: 105, column: 8, scope: !459, inlinedAt: !466)
!476 = !DILocation(line: 105, column: 16, scope: !459, inlinedAt: !466, atomGroup: 5, atomRank: 1)
!477 = !DILocation(line: 106, column: 8, scope: !459, inlinedAt: !466)
!478 = !DILocation(line: 106, column: 13, scope: !459, inlinedAt: !466, atomGroup: 6, atomRank: 1)
!479 = !DILocation(line: 107, column: 5, scope: !459, inlinedAt: !466, atomGroup: 7, atomRank: 1)
!480 = !DILocation(line: 190, column: 1, scope: !433)
!481 = !DILocation(line: 189, column: 5, scope: !433, atomGroup: 2, atomRank: 1)
!482 = distinct !DISubprogram(name: "ADXF_Open", scope: !2, file: !2, line: 193, type: !483, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !485, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{!34, !142, !34}
!485 = !{!486, !487, !488, !489}
!486 = !DILocalVariable(name: "fname", arg: 1, scope: !482, file: !2, line: 193, type: !142)
!487 = !DILocalVariable(name: "atr", arg: 2, scope: !482, file: !2, line: 193, type: !34)
!488 = !DILocalVariable(name: "rel", scope: !482, file: !2, line: 194, type: !150)
!489 = !DILocalVariable(name: "n", scope: !482, file: !2, line: 195, type: !50)
!490 = distinct !DIAssignID()
!491 = !DILocation(line: 0, scope: !482)
!492 = !DILocation(line: 194, column: 5, scope: !482)
!493 = !DILocation(line: 198, column: 9, scope: !482, atomGroup: 1, atomRank: 2)
!494 = !DILocation(line: 199, column: 12, scope: !495)
!495 = distinct !DILexicalBlock(scope: !496, file: !2, line: 199, column: 5)
!496 = distinct !DILexicalBlock(scope: !482, file: !2, line: 199, column: 5)
!497 = !DILocation(line: 199, column: 19, scope: !495, atomGroup: 41, atomRank: 2)
!498 = !DILocation(line: 199, column: 27, scope: !495, atomGroup: 41, atomRank: 1)
!499 = !DILocation(line: 199, column: 5, scope: !496)
!500 = !DILocation(line: 199, column: 37, scope: !495, atomGroup: 3, atomRank: 2)
!501 = !DILocation(line: 199, column: 44, scope: !495, atomGroup: 3, atomRank: 1)
!502 = !DILocation(line: 200, column: 27, scope: !503, atomGroup: 6, atomRank: 2)
!503 = distinct !DILexicalBlock(scope: !495, file: !2, line: 199, column: 65)
!504 = !DILocation(line: 200, column: 20, scope: !503, atomGroup: 6, atomRank: 1)
!505 = !DILocation(line: 200, column: 57, scope: !503)
!506 = !DILocation(line: 200, column: 49, scope: !503)
!507 = !DILocation(line: 200, column: 20, scope: !503, atomGroup: 5, atomRank: 2)
!508 = !DILocation(line: 200, column: 20, scope: !503)
!509 = !DILocation(line: 200, column: 20, scope: !503, atomGroup: 5, atomRank: 3)
!510 = !DILocation(line: 200, column: 14, scope: !503, atomGroup: 7, atomRank: 2)
!511 = !DILocation(line: 200, column: 9, scope: !503)
!512 = !DILocation(line: 200, column: 18, scope: !503, atomGroup: 5, atomRank: 1)
!513 = !DILocation(line: 199, column: 61, scope: !495, atomGroup: 8, atomRank: 2)
!514 = !DILocation(line: 199, column: 19, scope: !495, atomGroup: 2, atomRank: 2)
!515 = !DILocation(line: 199, column: 27, scope: !495, atomGroup: 2, atomRank: 1)
!516 = distinct !{!516, !499, !517}
!517 = !DILocation(line: 201, column: 5, scope: !496)
!518 = !DILocation(line: 202, column: 5, scope: !482)
!519 = !DILocation(line: 202, column: 12, scope: !482, atomGroup: 10, atomRank: 1)
!520 = !DILocation(line: 203, column: 11, scope: !521, atomGroup: 11, atomRank: 2)
!521 = distinct !DILexicalBlock(scope: !482, file: !2, line: 203, column: 9)
!522 = !DILocation(line: 203, column: 15, scope: !521, atomGroup: 11, atomRank: 1)
!523 = !DILocation(line: 203, column: 26, scope: !521)
!524 = !DILocation(line: 203, column: 18, scope: !521)
!525 = !DILocation(line: 203, column: 46, scope: !521, atomGroup: 12, atomRank: 2)
!526 = !DILocation(line: 203, column: 15, scope: !521, atomGroup: 12, atomRank: 1)
!527 = !DILocation(line: 204, column: 30, scope: !528)
!528 = distinct !DILexicalBlock(scope: !521, file: !2, line: 203, column: 52)
!529 = !DILocation(line: 204, column: 9, scope: !528)
!530 = !DILocation(line: 205, column: 5, scope: !528)
!531 = !DILocation(line: 0, scope: !459, inlinedAt: !532)
!532 = distinct !DILocation(line: 206, column: 12, scope: !482)
!533 = !DILocation(line: 98, column: 17, scope: !459, inlinedAt: !532, atomGroup: 1, atomRank: 2)
!534 = !DILocation(line: 100, column: 14, scope: !469, inlinedAt: !532, atomGroup: 2, atomRank: 2)
!535 = !DILocation(line: 100, column: 14, scope: !469, inlinedAt: !532, atomGroup: 2, atomRank: 1)
!536 = !DILocation(line: 103, column: 9, scope: !459, inlinedAt: !532, atomGroup: 4, atomRank: 2)
!537 = !DILocation(line: 104, column: 5, scope: !459, inlinedAt: !532)
!538 = !DILocation(line: 105, column: 41, scope: !459, inlinedAt: !532)
!539 = !DILocation(line: 105, column: 46, scope: !459, inlinedAt: !532, atomGroup: 5, atomRank: 2)
!540 = !DILocation(line: 105, column: 8, scope: !459, inlinedAt: !532)
!541 = !DILocation(line: 105, column: 16, scope: !459, inlinedAt: !532, atomGroup: 5, atomRank: 1)
!542 = !DILocation(line: 106, column: 8, scope: !459, inlinedAt: !532)
!543 = !DILocation(line: 106, column: 13, scope: !459, inlinedAt: !532, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 107, column: 5, scope: !459, inlinedAt: !532, atomGroup: 7, atomRank: 1)
!545 = !DILocation(line: 207, column: 1, scope: !482)
!546 = !DILocation(line: 206, column: 5, scope: !482, atomGroup: 14, atomRank: 1)
!547 = !DISubprogram(name: "strcmp", scope: !548, file: !548, line: 63, type: !549, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!548 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!549 = !DISubroutineType(types: !550)
!550 = !{!50, !96, !96}
!551 = distinct !DISubprogram(name: "ADXF_Close", scope: !2, file: !2, line: 209, type: !552, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !554, keyInstructions: true)
!552 = !DISubroutineType(types: !553)
!553 = !{null, !34}
!554 = !{!555, !556}
!555 = !DILocalVariable(name: "h", arg: 1, scope: !551, file: !2, line: 209, type: !34)
!556 = !DILocalVariable(name: "f", scope: !551, file: !2, line: 210, type: !39)
!557 = !DILocation(line: 0, scope: !551)
!558 = !DILocation(line: 212, column: 11, scope: !559, atomGroup: 2, atomRank: 2)
!559 = distinct !DILexicalBlock(scope: !551, file: !2, line: 212, column: 9)
!560 = !DILocation(line: 212, column: 11, scope: !559, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 213, column: 9, scope: !562)
!562 = distinct !DILexicalBlock(scope: !559, file: !2, line: 212, column: 27)
!563 = !DILocation(line: 214, column: 5, scope: !562)
!564 = !DILocation(line: 215, column: 1, scope: !551, atomGroup: 3, atomRank: 1)
!565 = !DISubprogram(name: "Port_LowFree", scope: !2, file: !2, line: 38, type: !552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = distinct !DISubprogram(name: "ADXF_GetFsizeSct", scope: !2, file: !2, line: 217, type: !567, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !569, keyInstructions: true)
!567 = !DISubroutineType(types: !568)
!568 = !{!50, !34}
!569 = !{!570}
!570 = !DILocalVariable(name: "h", arg: 1, scope: !566, file: !2, line: 217, type: !34)
!571 = !DILocation(line: 0, scope: !566)
!572 = !DILocation(line: 218, column: 29, scope: !566)
!573 = !DILocation(line: 218, column: 29, scope: !566, atomGroup: 1, atomRank: 2)
!574 = !DILocation(line: 218, column: 5, scope: !566, atomGroup: 1, atomRank: 1)
!575 = distinct !DISubprogram(name: "ADXF_ReadNw", scope: !2, file: !2, line: 222, type: !576, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !578, keyInstructions: true)
!576 = !DISubroutineType(types: !577)
!577 = !{!50, !34, !50, !34}
!578 = !{!579, !580, !581, !582, !583}
!579 = !DILocalVariable(name: "h", arg: 1, scope: !575, file: !2, line: 222, type: !34)
!580 = !DILocalVariable(name: "nsct", arg: 2, scope: !575, file: !2, line: 222, type: !50)
!581 = !DILocalVariable(name: "buf", arg: 3, scope: !575, file: !2, line: 222, type: !34)
!582 = !DILocalVariable(name: "f", scope: !575, file: !2, line: 223, type: !39)
!583 = !DILocalVariable(name: "got", scope: !575, file: !2, line: 224, type: !36)
!584 = !DILocation(line: 0, scope: !575)
!585 = !DILocation(line: 226, column: 5, scope: !575)
!586 = !DILocation(line: 227, column: 19, scope: !587)
!587 = distinct !DILexicalBlock(scope: !575, file: !2, line: 227, column: 9)
!588 = !DILocation(line: 227, column: 32, scope: !587)
!589 = !DILocation(line: 227, column: 27, scope: !587)
!590 = !DILocation(line: 227, column: 14, scope: !587, atomGroup: 2, atomRank: 1)
!591 = !DILocation(line: 230, column: 51, scope: !575)
!592 = !DILocation(line: 230, column: 64, scope: !575)
!593 = !DILocation(line: 230, column: 77, scope: !575)
!594 = !DILocation(line: 230, column: 11, scope: !575, atomGroup: 4, atomRank: 2)
!595 = !DILocation(line: 231, column: 27, scope: !575)
!596 = !DILocation(line: 231, column: 57, scope: !575)
!597 = !DILocation(line: 231, column: 5, scope: !575)
!598 = !DILocation(line: 232, column: 15, scope: !575)
!599 = !DILocation(line: 232, column: 15, scope: !575, atomGroup: 5, atomRank: 2)
!600 = !DILocation(line: 232, column: 15, scope: !575, atomGroup: 5, atomRank: 1)
!601 = !DILocation(line: 233, column: 8, scope: !575)
!602 = !DILocation(line: 233, column: 13, scope: !575, atomGroup: 6, atomRank: 1)
!603 = !DILocation(line: 234, column: 5, scope: !575, atomGroup: 8, atomRank: 1)
!604 = !DISubprogram(name: "Port_TestSlow", scope: !2, file: !2, line: 31, type: !605, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !50, !50}
!607 = !DISubprogram(name: "Port_FileReadAt", scope: !2, file: !2, line: 32, type: !608, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = !DISubroutineType(types: !609)
!609 = !{!36, !96, !53, !34, !36}
!610 = !DISubprogram(name: "memset", scope: !548, file: !548, line: 53, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubroutineType(types: !612)
!612 = !{!34, !34, !50, !36}
!613 = distinct !DISubprogram(name: "ADXF_Stop", scope: !2, file: !2, line: 237, type: !567, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !614, keyInstructions: true)
!614 = !{!615}
!615 = !DILocalVariable(name: "h", arg: 1, scope: !613, file: !2, line: 237, type: !34)
!616 = !DILocation(line: 0, scope: !613)
!617 = !DILocation(line: 238, column: 22, scope: !613)
!618 = !DILocation(line: 238, column: 27, scope: !613, atomGroup: 1, atomRank: 1)
!619 = !DILocation(line: 239, column: 5, scope: !613, atomGroup: 2, atomRank: 1)
!620 = distinct !DISubprogram(name: "ADXF_GetStat", scope: !2, file: !2, line: 242, type: !567, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !621, keyInstructions: true)
!621 = !{!622}
!622 = !DILocalVariable(name: "h", arg: 1, scope: !620, file: !2, line: 242, type: !34)
!623 = !DILocation(line: 0, scope: !620)
!624 = !DILocation(line: 243, column: 29, scope: !620)
!625 = !DILocation(line: 243, column: 29, scope: !620, atomGroup: 1, atomRank: 2)
!626 = !DILocation(line: 243, column: 5, scope: !620, atomGroup: 1, atomRank: 1)
!627 = distinct !DISubprogram(name: "ADXF_Tell", scope: !2, file: !2, line: 246, type: !567, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !628, keyInstructions: true)
!628 = !{!629}
!629 = !DILocalVariable(name: "h", arg: 1, scope: !627, file: !2, line: 246, type: !34)
!630 = !DILocation(line: 0, scope: !627)
!631 = !DILocation(line: 247, column: 29, scope: !627)
!632 = !DILocation(line: 247, column: 29, scope: !627, atomGroup: 1, atomRank: 2)
!633 = !DILocation(line: 247, column: 5, scope: !627, atomGroup: 1, atomRank: 1)
!634 = distinct !DISubprogram(name: "ADXPS2_ExecVint", scope: !2, file: !2, line: 251, type: !635, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !637, keyInstructions: true)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !50}
!637 = !{!638}
!638 = !DILocalVariable(name: "mode", arg: 1, scope: !634, file: !2, line: 251, type: !50)
!639 = !DILocation(line: 0, scope: !634)
!640 = !DILocation(line: 251, column: 46, scope: !634, atomGroup: 1, atomRank: 1)
!641 = distinct !DISubprogram(name: "ADXPS2_SetupDvdFs", scope: !2, file: !2, line: 252, type: !552, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !642, keyInstructions: true)
!642 = !{!643}
!643 = !DILocalVariable(name: "param", arg: 1, scope: !641, file: !2, line: 252, type: !34)
!644 = !DILocation(line: 0, scope: !641)
!645 = !DILocation(line: 252, column: 52, scope: !641, atomGroup: 1, atomRank: 1)
!646 = distinct !DISubprogram(name: "ADXPS2_LoadFcacheDvd", scope: !2, file: !2, line: 253, type: !552, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !647, keyInstructions: true)
!647 = !{!648}
!648 = !DILocalVariable(name: "param", arg: 1, scope: !646, file: !2, line: 253, type: !34)
!649 = !DILocation(line: 0, scope: !646)
!650 = !DILocation(line: 253, column: 55, scope: !646, atomGroup: 1, atomRank: 1)
!651 = distinct !DISubprogram(name: "ADXPS2_SetupThrd", scope: !2, file: !2, line: 254, type: !652, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !654, keyInstructions: true)
!652 = !DISubroutineType(types: !653)
!653 = !{null, !34, !50}
!654 = !{!655, !656}
!655 = !DILocalVariable(name: "param", arg: 1, scope: !651, file: !2, line: 254, type: !34)
!656 = !DILocalVariable(name: "unk", arg: 2, scope: !651, file: !2, line: 254, type: !50)
!657 = !DILocation(line: 0, scope: !651)
!658 = !DILocation(line: 254, column: 71, scope: !651, atomGroup: 1, atomRank: 1)
!659 = distinct !DISubprogram(name: "ADXM_ExecMain", scope: !2, file: !2, line: 255, type: !660, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, keyInstructions: true)
!660 = !DISubroutineType(types: !661)
!661 = !{null}
!662 = !DILocation(line: 255, column: 27, scope: !659, atomGroup: 1, atomRank: 1)
!663 = distinct !DISubprogram(name: "ADXM_WaitVsync", scope: !2, file: !2, line: 258, type: !660, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, keyInstructions: true)
!664 = !DILocation(line: 258, column: 29, scope: !663)
!665 = !DILocation(line: 258, column: 44, scope: !663, atomGroup: 1, atomRank: 1)
!666 = !DISubprogram(name: "Port_VBlank", scope: !2, file: !2, line: 257, type: !660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = distinct !DISubprogram(name: "ADXERR_EntryErrFunc", scope: !2, file: !2, line: 259, type: !668, scopeLine: 259, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, retainedNodes: !673, keyInstructions: true)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !670, !34}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !671, size: 64)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !34, !142}
!673 = !{!674, !675}
!674 = !DILocalVariable(name: "func", arg: 1, scope: !667, file: !2, line: 259, type: !670)
!675 = !DILocalVariable(name: "obj", arg: 2, scope: !667, file: !2, line: 259, type: !34)
!676 = !DILocation(line: 0, scope: !667)
!677 = !DILocation(line: 259, column: 98, scope: !667, atomGroup: 1, atomRank: 1)
!678 = distinct !DISubprogram(name: "sceCdGetDiskTypeSafe", scope: !2, file: !2, line: 262, type: !679, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, keyInstructions: true)
!679 = !DISubroutineType(types: !680)
!680 = !{!50}
!681 = !DILocation(line: 262, column: 34, scope: !678, atomGroup: 1, atomRank: 1)
!682 = distinct !DISubprogram(name: "sceCdStatus", scope: !2, file: !2, line: 263, type: !679, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !23, keyInstructions: true)
!683 = !DILocation(line: 263, column: 25, scope: !682, atomGroup: 1, atomRank: 1)
!684 = !DISubprogram(name: "getenv", scope: !685, file: !685, line: 441, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!686 = !DISubroutineType(types: !687)
!687 = !{!142, !96}
!688 = !DISubprogram(name: "__mingw_vsnprintf", scope: !156, file: !156, line: 163, type: !689, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = !DISubroutineType(types: !690)
!690 = !{!50, !691, !36, !353, !692}
!691 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !142)
!692 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !693, line: 31, baseType: !694)
!693 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!694 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !693, line: 24, baseType: !336)
!695 = !DISubprogram(name: "Port_StoryChapter", scope: !2, file: !2, line: 49, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!696 = !DISubprogram(name: "strlen", scope: !548, file: !548, line: 64, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{!36, !96}
!699 = !DISubprogram(name: "PortStages_Alias", scope: !700, file: !700, line: 25, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DIFile(filename: "port/include/plat_stages.h", directory: "/tmp/bt3-piccolo-ch8-20261206")
!701 = !DISubroutineType(types: !702)
!702 = !{!50, !96, !142, !27}
!703 = !DISubprogram(name: "PortSongs_Alias", scope: !704, file: !704, line: 36, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DIFile(filename: "port/include/plat_songs.h", directory: "/tmp/bt3-piccolo-ch8-20261206")
!705 = !DISubprogram(name: "strchr", scope: !548, file: !548, line: 68, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!142, !96, !50}
!708 = !DISubprogram(name: "strncmp", scope: !548, file: !548, line: 86, type: !709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubroutineType(types: !710)
!710 = !{!50, !96, !96, !36}
!711 = !DISubprogram(name: "memcpy", scope: !548, file: !548, line: 50, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!712 = !DISubroutineType(types: !713)
!713 = !{!34, !714, !715, !36}
!714 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !34)
!715 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !716)
!716 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !717, size: 64)
!717 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!718 = !DISubprogram(name: "Port_FileSize", scope: !2, file: !2, line: 30, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{!53, !96}
!721 = !DISubprogram(name: "Port_LowAlloc", scope: !2, file: !2, line: 37, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubroutineType(types: !723)
!723 = !{!34, !36}
