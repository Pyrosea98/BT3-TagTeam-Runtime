; ModuleID = '/src/src/sys/misc_a.c'
source_filename = "/src/src/sys/misc_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gOldPassMtIndex = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gOldPassMtState = external local_unnamed_addr global [624 x i32], align 16
@gOldPassBits = external local_unnamed_addr global [32 x i8], align 16
@.str = private unnamed_addr constant [2 x i8] c"Q\00", align 1, !dbg !5
@.str.1 = private unnamed_addr constant [2 x i8] c"R\00", align 1, !dbg !12
@.str.2 = private unnamed_addr constant [2 x i8] c"S\00", align 1, !dbg !14
@.str.3 = private unnamed_addr constant [2 x i8] c"T\00", align 1, !dbg !16
@.str.4 = private unnamed_addr constant [2 x i8] c"U\00", align 1, !dbg !18
@.str.5 = private unnamed_addr constant [2 x i8] c"V\00", align 1, !dbg !20
@.str.6 = private unnamed_addr constant [2 x i8] c"W\00", align 1, !dbg !22
@.str.7 = private unnamed_addr constant [2 x i8] c"X\00", align 1, !dbg !24
@.str.8 = private unnamed_addr constant [2 x i8] c"I\00", align 1, !dbg !26
@.str.9 = private unnamed_addr constant [2 x i8] c"J\00", align 1, !dbg !28
@.str.10 = private unnamed_addr constant [2 x i8] c"K\00", align 1, !dbg !30
@.str.11 = private unnamed_addr constant [2 x i8] c"L\00", align 1, !dbg !32
@.str.12 = private unnamed_addr constant [2 x i8] c"M\00", align 1, !dbg !34
@.str.13 = private unnamed_addr constant [2 x i8] c"N\00", align 1, !dbg !36
@.str.14 = private unnamed_addr constant [2 x i8] c"O\00", align 1, !dbg !38
@.str.15 = private unnamed_addr constant [2 x i8] c"P\00", align 1, !dbg !40
@.str.16 = private unnamed_addr constant [2 x i8] c"A\00", align 1, !dbg !42
@.str.17 = private unnamed_addr constant [2 x i8] c"B\00", align 1, !dbg !44
@.str.18 = private unnamed_addr constant [2 x i8] c"C\00", align 1, !dbg !46
@.str.19 = private unnamed_addr constant [2 x i8] c"D\00", align 1, !dbg !48
@.str.20 = private unnamed_addr constant [2 x i8] c"E\00", align 1, !dbg !50
@.str.21 = private unnamed_addr constant [2 x i8] c"F\00", align 1, !dbg !52
@.str.22 = private unnamed_addr constant [2 x i8] c"G\00", align 1, !dbg !54
@.str.23 = private unnamed_addr constant [2 x i8] c"H\00", align 1, !dbg !56
@.str.24 = private unnamed_addr constant [2 x i8] c"Y\00", align 1, !dbg !58
@.str.25 = private unnamed_addr constant [2 x i8] c"Z\00", align 1, !dbg !60
@.str.26 = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !62
@.str.27 = private unnamed_addr constant [2 x i8] c"b\00", align 1, !dbg !64
@.str.28 = private unnamed_addr constant [2 x i8] c"c\00", align 1, !dbg !66
@.str.29 = private unnamed_addr constant [2 x i8] c"d\00", align 1, !dbg !68
@.str.30 = private unnamed_addr constant [2 x i8] c"e\00", align 1, !dbg !70
@.str.31 = private unnamed_addr constant [2 x i8] c"f\00", align 1, !dbg !72
@.str.32 = private unnamed_addr constant [2 x i8] c"w\00", align 1, !dbg !74
@.str.33 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !76
@.str.34 = private unnamed_addr constant [2 x i8] c"y\00", align 1, !dbg !78
@.str.35 = private unnamed_addr constant [2 x i8] c"z\00", align 1, !dbg !80
@.str.36 = private unnamed_addr constant [2 x i8] c"!\00", align 1, !dbg !82
@.str.37 = private unnamed_addr constant [2 x i8] c"#\00", align 1, !dbg !84
@.str.38 = private unnamed_addr constant [2 x i8] c"$\00", align 1, !dbg !86
@.str.39 = private unnamed_addr constant [2 x i8] c"%\00", align 1, !dbg !88
@.str.40 = private unnamed_addr constant [2 x i8] c"o\00", align 1, !dbg !90
@.str.41 = private unnamed_addr constant [2 x i8] c"p\00", align 1, !dbg !92
@.str.42 = private unnamed_addr constant [2 x i8] c"q\00", align 1, !dbg !94
@.str.43 = private unnamed_addr constant [2 x i8] c"r\00", align 1, !dbg !96
@.str.44 = private unnamed_addr constant [2 x i8] c"s\00", align 1, !dbg !98
@.str.45 = private unnamed_addr constant [2 x i8] c"t\00", align 1, !dbg !100
@.str.46 = private unnamed_addr constant [2 x i8] c"u\00", align 1, !dbg !102
@.str.47 = private unnamed_addr constant [2 x i8] c"v\00", align 1, !dbg !104
@.str.48 = private unnamed_addr constant [2 x i8] c"g\00", align 1, !dbg !106
@.str.49 = private unnamed_addr constant [2 x i8] c"h\00", align 1, !dbg !108
@.str.50 = private unnamed_addr constant [2 x i8] c"i\00", align 1, !dbg !110
@.str.51 = private unnamed_addr constant [2 x i8] c"j\00", align 1, !dbg !112
@.str.52 = private unnamed_addr constant [2 x i8] c"k\00", align 1, !dbg !114
@.str.53 = private unnamed_addr constant [2 x i8] c"l\00", align 1, !dbg !116
@.str.54 = private unnamed_addr constant [2 x i8] c"m\00", align 1, !dbg !118
@.str.55 = private unnamed_addr constant [2 x i8] c"n\00", align 1, !dbg !120
@.str.56 = private unnamed_addr constant [2 x i8] c"&\00", align 1, !dbg !122
@.str.57 = private unnamed_addr constant [2 x i8] c"@\00", align 1, !dbg !124
@.str.58 = private unnamed_addr constant [2 x i8] c"-\00", align 1, !dbg !126
@.str.59 = private unnamed_addr constant [2 x i8] c"+\00", align 1, !dbg !128
@.str.60 = private unnamed_addr constant [2 x i8] c"*\00", align 1, !dbg !130
@.str.61 = private unnamed_addr constant [2 x i8] c"(\00", align 1, !dbg !132
@.str.62 = private unnamed_addr constant [2 x i8] c")\00", align 1, !dbg !134
@.str.63 = private unnamed_addr constant [2 x i8] c"?\00", align 1, !dbg !136
@gOldPassText = external global [48 x i8], align 16
@__const.OldPass_TextToBits.charset = private unnamed_addr constant [64 x i32] [i32 ptrtoint (ptr @.str to i32), i32 ptrtoint (ptr @.str.1 to i32), i32 ptrtoint (ptr @.str.2 to i32), i32 ptrtoint (ptr @.str.3 to i32), i32 ptrtoint (ptr @.str.4 to i32), i32 ptrtoint (ptr @.str.5 to i32), i32 ptrtoint (ptr @.str.6 to i32), i32 ptrtoint (ptr @.str.7 to i32), i32 ptrtoint (ptr @.str.8 to i32), i32 ptrtoint (ptr @.str.9 to i32), i32 ptrtoint (ptr @.str.10 to i32), i32 ptrtoint (ptr @.str.11 to i32), i32 ptrtoint (ptr @.str.12 to i32), i32 ptrtoint (ptr @.str.13 to i32), i32 ptrtoint (ptr @.str.14 to i32), i32 ptrtoint (ptr @.str.15 to i32), i32 ptrtoint (ptr @.str.16 to i32), i32 ptrtoint (ptr @.str.17 to i32), i32 ptrtoint (ptr @.str.18 to i32), i32 ptrtoint (ptr @.str.19 to i32), i32 ptrtoint (ptr @.str.20 to i32), i32 ptrtoint (ptr @.str.21 to i32), i32 ptrtoint (ptr @.str.22 to i32), i32 ptrtoint (ptr @.str.23 to i32), i32 ptrtoint (ptr @.str.24 to i32), i32 ptrtoint (ptr @.str.25 to i32), i32 ptrtoint (ptr @.str.26 to i32), i32 ptrtoint (ptr @.str.27 to i32), i32 ptrtoint (ptr @.str.28 to i32), i32 ptrtoint (ptr @.str.29 to i32), i32 ptrtoint (ptr @.str.30 to i32), i32 ptrtoint (ptr @.str.31 to i32), i32 ptrtoint (ptr @.str.32 to i32), i32 ptrtoint (ptr @.str.33 to i32), i32 ptrtoint (ptr @.str.34 to i32), i32 ptrtoint (ptr @.str.35 to i32), i32 ptrtoint (ptr @.str.36 to i32), i32 ptrtoint (ptr @.str.37 to i32), i32 ptrtoint (ptr @.str.38 to i32), i32 ptrtoint (ptr @.str.39 to i32), i32 ptrtoint (ptr @.str.40 to i32), i32 ptrtoint (ptr @.str.41 to i32), i32 ptrtoint (ptr @.str.42 to i32), i32 ptrtoint (ptr @.str.43 to i32), i32 ptrtoint (ptr @.str.44 to i32), i32 ptrtoint (ptr @.str.45 to i32), i32 ptrtoint (ptr @.str.46 to i32), i32 ptrtoint (ptr @.str.47 to i32), i32 ptrtoint (ptr @.str.48 to i32), i32 ptrtoint (ptr @.str.49 to i32), i32 ptrtoint (ptr @.str.50 to i32), i32 ptrtoint (ptr @.str.51 to i32), i32 ptrtoint (ptr @.str.52 to i32), i32 ptrtoint (ptr @.str.53 to i32), i32 ptrtoint (ptr @.str.54 to i32), i32 ptrtoint (ptr @.str.55 to i32), i32 ptrtoint (ptr @.str.56 to i32), i32 ptrtoint (ptr @.str.57 to i32), i32 ptrtoint (ptr @.str.58 to i32), i32 ptrtoint (ptr @.str.59 to i32), i32 ptrtoint (ptr @.str.60 to i32), i32 ptrtoint (ptr @.str.61 to i32), i32 ptrtoint (ptr @.str.62 to i32), i32 ptrtoint (ptr @.str.63 to i32)], align 16
@.str.64 = private unnamed_addr constant [10 x i8] c"No Debug\0A\00", align 1, !dbg !138

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_MtSeed(i32 noundef %0) local_unnamed_addr #0 !dbg !154 {
    #dbg_value(i32 %0, !160, !DIExpression(), !162)
  store i32 %0, ptr @gOldPassMtState, align 16, !dbg !163
    #dbg_value(i32 1, !161, !DIExpression(), !162)
  br label %2, !dbg !164

2:                                                ; preds = %13, %1
  %3 = phi i32 [ %0, %1 ], [ %19, %13 ], !dbg !165
  %4 = phi i64 [ 1, %1 ], [ %20, %13 ]
    #dbg_value(i64 %4, !161, !DIExpression(), !162)
  %5 = getelementptr i32, ptr @gOldPassMtState, i64 %4, !dbg !165
  %6 = lshr i32 %3, 30, !dbg !168
  %7 = xor i32 %6, %3, !dbg !169
  %8 = mul i32 %7, 1812433253, !dbg !170
  %9 = trunc nuw nsw i64 %4 to i32, !dbg !171
  %10 = add i32 %8, %9, !dbg !171
  store i32 %10, ptr %5, align 4, !dbg !172
  %11 = add nuw nsw i64 %4, 1, !dbg !173
    #dbg_value(i64 %11, !161, !DIExpression(), !162)
  %12 = icmp eq i64 %11, 624, !dbg !174
  br i1 %12, label %21, label %13, !dbg !175, !llvm.loop !176

13:                                               ; preds = %2
    #dbg_value(i64 %11, !161, !DIExpression(), !162)
  %14 = getelementptr i32, ptr @gOldPassMtState, i64 %11, !dbg !165
  %15 = lshr i32 %10, 30, !dbg !168
  %16 = xor i32 %15, %10, !dbg !169
  %17 = mul i32 %16, 1812433253, !dbg !170
  %18 = trunc nuw nsw i64 %11 to i32, !dbg !179
  %19 = add i32 %17, %18, !dbg !179
  store i32 %19, ptr %14, align 4, !dbg !180
  %20 = add nuw nsw i64 %4, 2, !dbg !181
    #dbg_value(i64 %20, !161, !DIExpression(), !162)
  br label %2, !dbg !182

21:                                               ; preds = %2
  store i32 1, ptr @gOldPassMtIndex, align 4, !dbg !183
  ret void, !dbg !184
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_MtSeedByArray(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !185 {
    #dbg_value(ptr %0, !190, !DIExpression(), !195)
    #dbg_value(i32 %1, !191, !DIExpression(), !195)
    #dbg_value(i32 1, !192, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
    #dbg_value(i32 %23, !194, !DIExpression(), !195)
    #dbg_value(i32 19650218, !160, !DIExpression(), !196)
  store i32 19650218, ptr @gOldPassMtState, align 16, !dbg !198
    #dbg_value(i32 1, !161, !DIExpression(), !196)
  br label %3, !dbg !199

3:                                                ; preds = %14, %2
  %4 = phi i32 [ 19650218, %2 ], [ %20, %14 ], !dbg !200
  %5 = phi i64 [ 1, %2 ], [ %21, %14 ]
    #dbg_value(i64 %5, !161, !DIExpression(), !196)
  %6 = getelementptr i32, ptr @gOldPassMtState, i64 %5, !dbg !200
  %7 = lshr i32 %4, 30, !dbg !201
  %8 = xor i32 %7, %4, !dbg !202
  %9 = mul i32 %8, 1812433253, !dbg !203
  %10 = trunc nuw nsw i64 %5 to i32, !dbg !204
  %11 = add i32 %9, %10, !dbg !204
  store i32 %11, ptr %6, align 4, !dbg !205
  %12 = add nuw nsw i64 %5, 1, !dbg !206
    #dbg_value(i64 %12, !161, !DIExpression(), !196)
  %13 = icmp eq i64 %12, 624, !dbg !207
  br i1 %13, label %22, label %14, !dbg !208, !llvm.loop !209

14:                                               ; preds = %3
    #dbg_value(i64 %12, !161, !DIExpression(), !196)
  %15 = getelementptr i32, ptr @gOldPassMtState, i64 %12, !dbg !200
  %16 = lshr i32 %11, 30, !dbg !201
  %17 = xor i32 %16, %11, !dbg !202
  %18 = mul i32 %17, 1812433253, !dbg !203
  %19 = trunc nuw nsw i64 %12 to i32, !dbg !212
  %20 = add i32 %18, %19, !dbg !212
  store i32 %20, ptr %15, align 4, !dbg !213
  %21 = add nuw nsw i64 %5, 2, !dbg !214
    #dbg_value(i64 %21, !161, !DIExpression(), !196)
  br label %3, !dbg !215

22:                                               ; preds = %3
  %23 = tail call i32 @llvm.smax.i32(i32 %1, i32 624), !dbg !216
  store i32 1, ptr @gOldPassMtIndex, align 4, !dbg !217
    #dbg_value(i32 %23, !194, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
    #dbg_value(i32 1, !192, !DIExpression(), !195)
  br label %24, !dbg !218

24:                                               ; preds = %22, %47
  %25 = phi i32 [ %23, %22 ], [ %51, %47 ]
  %26 = phi i32 [ 0, %22 ], [ %50, %47 ]
  %27 = phi i32 [ 1, %22 ], [ %48, %47 ]
    #dbg_value(i32 %25, !194, !DIExpression(), !195)
    #dbg_value(i32 %26, !193, !DIExpression(), !195)
    #dbg_value(i32 %27, !192, !DIExpression(), !195)
  %28 = sext i32 %27 to i64, !dbg !219
  %29 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %28, !dbg !219
  %30 = load i32, ptr %29, align 4, !dbg !219
  %31 = getelementptr i8, ptr %29, i64 -4, !dbg !222
  %32 = load i32, ptr %31, align 4, !dbg !222
  %33 = lshr i32 %32, 30, !dbg !223
  %34 = xor i32 %33, %32, !dbg !224
  %35 = mul i32 %34, 1664525, !dbg !225
  %36 = xor i32 %35, %30, !dbg !226
  %37 = sext i32 %26 to i64, !dbg !227
  %38 = getelementptr inbounds i32, ptr %0, i64 %37, !dbg !227
  %39 = load i32, ptr %38, align 4, !dbg !227
  %40 = add i32 %39, %26, !dbg !228
  %41 = add i32 %40, %36, !dbg !229
  store i32 %41, ptr %29, align 4, !dbg !230
  %42 = add nsw i32 %27, 1, !dbg !231
    #dbg_value(i32 %42, !192, !DIExpression(), !195)
  %43 = add nsw i32 %26, 1, !dbg !232
    #dbg_value(i32 %43, !193, !DIExpression(), !195)
  %44 = icmp sgt i32 %27, 622, !dbg !233
  br i1 %44, label %45, label %47, !dbg !235

45:                                               ; preds = %24
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gOldPassMtState, i64 2492), align 4, !dbg !236
  store i32 %46, ptr @gOldPassMtState, align 16, !dbg !238
    #dbg_value(i32 1, !192, !DIExpression(), !195)
  br label %47, !dbg !239

47:                                               ; preds = %45, %24
  %48 = phi i32 [ 1, %45 ], [ %42, %24 ], !dbg !240
    #dbg_value(i32 %48, !192, !DIExpression(), !195)
  %49 = icmp slt i32 %43, %1, !dbg !241
  %50 = select i1 %49, i32 %43, i32 0, !dbg !243
    #dbg_value(i32 %50, !193, !DIExpression(), !195)
  %51 = add nsw i32 %25, -1, !dbg !244
    #dbg_value(i32 %51, !194, !DIExpression(), !195)
  %52 = icmp eq i32 %51, 0, !dbg !245
  br i1 %52, label %53, label %24, !dbg !246, !llvm.loop !247

53:                                               ; preds = %47, %70
  %54 = phi i32 [ %72, %70 ], [ 623, %47 ]
  %55 = phi i32 [ %71, %70 ], [ %48, %47 ]
    #dbg_value(i32 %54, !194, !DIExpression(), !195)
    #dbg_value(i32 %55, !192, !DIExpression(), !195)
  %56 = sext i32 %55 to i64, !dbg !250
  %57 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %56, !dbg !250
  %58 = load i32, ptr %57, align 4, !dbg !250
  %59 = getelementptr i8, ptr %57, i64 -4, !dbg !253
  %60 = load i32, ptr %59, align 4, !dbg !253
  %61 = lshr i32 %60, 30, !dbg !254
  %62 = xor i32 %61, %60, !dbg !255
  %63 = mul i32 %62, 1566083941, !dbg !256
  %64 = xor i32 %63, %58, !dbg !257
  %65 = sub i32 %64, %55, !dbg !258
  store i32 %65, ptr %57, align 4, !dbg !259
  %66 = add nsw i32 %55, 1, !dbg !260
    #dbg_value(i32 %66, !192, !DIExpression(), !195)
  %67 = icmp sgt i32 %55, 622, !dbg !261
  br i1 %67, label %68, label %70, !dbg !263

68:                                               ; preds = %53
  %69 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gOldPassMtState, i64 2492), align 4, !dbg !264
  store i32 %69, ptr @gOldPassMtState, align 16, !dbg !266
    #dbg_value(i32 1, !192, !DIExpression(), !195)
  br label %70, !dbg !267

70:                                               ; preds = %53, %68
  %71 = phi i32 [ 1, %68 ], [ %66, %53 ], !dbg !268
    #dbg_value(i32 %71, !192, !DIExpression(), !195)
  %72 = add nsw i32 %54, -1, !dbg !269
    #dbg_value(i32 %72, !194, !DIExpression(), !195)
  %73 = icmp eq i32 %72, 0, !dbg !270
  br i1 %73, label %74, label %53, !dbg !271, !llvm.loop !272

74:                                               ; preds = %70
  ret void, !dbg !275
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @OldPass_MtNext() local_unnamed_addr #3 !dbg !276 {
  %1 = load i32, ptr @gOldPassMtIndex, align 4, !dbg !281
  %2 = add nsw i32 %1, 1, !dbg !282
  store i32 %2, ptr @gOldPassMtIndex, align 4, !dbg !283
  %3 = sext i32 %1 to i64, !dbg !284
  %4 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %3, !dbg !284
  %5 = load i32, ptr %4, align 4, !dbg !285
    #dbg_value(i32 %5, !280, !DIExpression(), !286)
  %6 = lshr i32 %5, 11, !dbg !287
  %7 = xor i32 %6, %5, !dbg !288
    #dbg_value(i32 %7, !280, !DIExpression(), !286)
  %8 = shl i32 %7, 7, !dbg !289
  %9 = and i32 %8, -1658038656, !dbg !290
  %10 = xor i32 %9, %7, !dbg !291
    #dbg_value(i32 %10, !280, !DIExpression(), !286)
  %11 = shl i32 %10, 15, !dbg !292
  %12 = and i32 %11, -272236544, !dbg !293
  %13 = xor i32 %12, %10, !dbg !294
    #dbg_value(i32 %13, !280, !DIExpression(), !286)
  %14 = lshr i32 %13, 18, !dbg !295
  %15 = xor i32 %14, %13, !dbg !296
    #dbg_value(i32 %15, !280, !DIExpression(), !286)
  ret i32 %15, !dbg !297
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_ClearBits() local_unnamed_addr #4 !dbg !298 {
    #dbg_value(i32 0, !302, !DIExpression(), !303)
    #dbg_value(i64 0, !302, !DIExpression(), !303)
  store i8 0, ptr @gOldPassBits, align 16, !dbg !304
    #dbg_value(i64 1, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !307
    #dbg_value(i64 2, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !308
    #dbg_value(i64 3, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !309
    #dbg_value(i64 4, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !310
    #dbg_value(i64 5, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !311
    #dbg_value(i64 6, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !312
    #dbg_value(i64 7, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !313
    #dbg_value(i64 8, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !314
    #dbg_value(i64 9, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !315
    #dbg_value(i64 10, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !316
    #dbg_value(i64 11, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !317
    #dbg_value(i64 12, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !318
    #dbg_value(i64 13, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !319
    #dbg_value(i64 14, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !320
    #dbg_value(i64 15, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !321
    #dbg_value(i64 16, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 16), align 16, !dbg !322
    #dbg_value(i64 17, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 17), align 1, !dbg !323
    #dbg_value(i64 18, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 18), align 2, !dbg !324
    #dbg_value(i64 19, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 19), align 1, !dbg !325
    #dbg_value(i64 20, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 20), align 4, !dbg !326
    #dbg_value(i64 21, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 21), align 1, !dbg !327
    #dbg_value(i64 22, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 22), align 2, !dbg !328
    #dbg_value(i64 23, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 23), align 1, !dbg !329
    #dbg_value(i64 24, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 24), align 8, !dbg !330
    #dbg_value(i64 25, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 25), align 1, !dbg !331
    #dbg_value(i64 26, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 26), align 2, !dbg !332
    #dbg_value(i64 27, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 27), align 1, !dbg !333
    #dbg_value(i64 28, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 28), align 4, !dbg !334
    #dbg_value(i64 29, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 29), align 1, !dbg !335
    #dbg_value(i64 30, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 30), align 2, !dbg !336
    #dbg_value(i64 31, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 31), align 1, !dbg !337
    #dbg_value(i64 32, !302, !DIExpression(), !303)
  ret void, !dbg !338
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_PutBits(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !339 {
    #dbg_value(i32 %0, !343, !DIExpression(), !351)
    #dbg_value(i32 %1, !344, !DIExpression(), !351)
    #dbg_value(i32 %2, !345, !DIExpression(), !351)
    #dbg_value(i32 0, !346, !DIExpression(), !351)
  %4 = icmp sgt i32 %2, 0, !dbg !352
  br i1 %4, label %5, label %24, !dbg !353

5:                                                ; preds = %3, %5
  %6 = phi i32 [ %22, %5 ], [ 0, %3 ]
    #dbg_value(i32 %6, !346, !DIExpression(), !351)
    #dbg_value(!DIArgList(i32 %0, i32 %6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !354)
  %7 = add nsw i32 %6, %1, !dbg !355
    #dbg_value(i32 %7, !350, !DIExpression(), !354)
  %8 = shl nuw i32 1, %6, !dbg !356
  %9 = and i32 %8, %0, !dbg !356
  %10 = icmp eq i32 %9, 0, !dbg !356
  %11 = and i32 %7, 7, !dbg !358
  %12 = shl nuw nsw i32 1, %11, !dbg !358
  %13 = sdiv i32 %7, 8, !dbg !358
  %14 = sext i32 %13 to i64, !dbg !358
  %15 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %14, !dbg !358
  %16 = load i8, ptr %15, align 1, !dbg !358
  %17 = trunc nuw i32 %12 to i8, !dbg !358
  %18 = xor i8 %17, -1, !dbg !359
  %19 = and i8 %16, %18, !dbg !359
  %20 = or i8 %16, %17, !dbg !359
  %21 = select i1 %10, i8 %19, i8 %20, !dbg !359
  store i8 %21, ptr %15, align 1, !dbg !358
  %22 = add nuw nsw i32 %6, 1, !dbg !360
    #dbg_value(i32 %22, !346, !DIExpression(), !351)
  %23 = icmp eq i32 %22, %2, !dbg !361
  br i1 %23, label %24, label %5, !dbg !362, !llvm.loop !363

24:                                               ; preds = %5, %3
  ret void, !dbg !366
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @OldPass_GetBit(i32 noundef %0) local_unnamed_addr #5 !dbg !367 {
    #dbg_value(i32 %0, !371, !DIExpression(), !372)
  %2 = sdiv i32 %0, 8, !dbg !373
  %3 = sext i32 %2 to i64, !dbg !374
  %4 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %3, !dbg !374
  %5 = load i8, ptr %4, align 1, !dbg !374
  %6 = zext i8 %5 to i32, !dbg !374
  %7 = and i32 %0, 7, !dbg !375
  %8 = lshr i32 %6, %7, !dbg !375
  %9 = and i32 %8, 1, !dbg !376
  ret i32 %9, !dbg !377
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @OldPass_GetBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !378 {
    #dbg_value(i32 %0, !382, !DIExpression(), !386)
    #dbg_value(i32 %1, !383, !DIExpression(), !386)
    #dbg_value(i32 0, !384, !DIExpression(), !386)
    #dbg_value(i32 0, !385, !DIExpression(), !386)
  %3 = icmp sgt i32 %1, 0, !dbg !387
  br i1 %3, label %4, label %20, !dbg !389

4:                                                ; preds = %2, %4
  %5 = phi i32 [ %18, %4 ], [ 0, %2 ]
  %6 = phi i32 [ %17, %4 ], [ 0, %2 ]
    #dbg_value(i32 %5, !385, !DIExpression(), !386)
    #dbg_value(i32 %6, !384, !DIExpression(), !386)
  %7 = add nsw i32 %5, %0, !dbg !390
    #dbg_value(i32 %7, !371, !DIExpression(), !392)
  %8 = sdiv i32 %7, 8, !dbg !394
  %9 = sext i32 %8 to i64, !dbg !395
  %10 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %9, !dbg !395
  %11 = load i8, ptr %10, align 1, !dbg !395
  %12 = zext i8 %11 to i32, !dbg !395
  %13 = and i32 %7, 7, !dbg !396
  %14 = lshr i32 %12, %13, !dbg !396
  %15 = and i32 %14, 1, !dbg !397
  %16 = shl nuw i32 %15, %5, !dbg !398
  %17 = or i32 %16, %6, !dbg !399
    #dbg_value(i32 %17, !384, !DIExpression(), !386)
  %18 = add nuw nsw i32 %5, 1, !dbg !400
    #dbg_value(i32 %18, !385, !DIExpression(), !386)
  %19 = icmp eq i32 %18, %1, !dbg !401
  br i1 %19, label %20, label %4, !dbg !402, !llvm.loop !403

20:                                               ; preds = %4, %2
  %21 = phi i32 [ 0, %2 ], [ %17, %4 ], !dbg !386
  ret i32 %21, !dbg !406
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_BitsToText(i32 noundef %0) local_unnamed_addr #2 !dbg !407 {
    #dbg_value(i32 %0, !411, !DIExpression(), !420)
    #dbg_value(i32 0, !417, !DIExpression(), !420)
  %2 = icmp sgt i32 %0, 5, !dbg !421
  br i1 %2, label %3, label %86, !dbg !423

3:                                                ; preds = %1
  %4 = udiv i32 %0, 6
  %5 = zext nneg i32 %4 to i64, !dbg !424
  br label %6, !dbg !425

6:                                                ; preds = %3, %6
  %7 = phi i64 [ 0, %3 ], [ %83, %6 ]
    #dbg_value(i64 %7, !417, !DIExpression(), !420)
  %8 = mul nuw nsw i64 %7, 6
    #dbg_value(i32 0, !419, !DIExpression(), !420)
    #dbg_value(i32 0, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(), !426)
  %9 = trunc nuw nsw i64 %8 to i32, !dbg !431
  %10 = lshr i64 %8, 3, !dbg !431
  %11 = and i64 %10, 536870911, !dbg !432
  %12 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %11, !dbg !432
  %13 = load i8, ptr %12, align 1, !dbg !432
  %14 = zext i8 %13 to i32, !dbg !432
  %15 = and i32 %9, 6, !dbg !433
  %16 = lshr i32 %14, %15, !dbg !433
  %17 = and i32 %16, 1, !dbg !434
    #dbg_value(i32 %17, !419, !DIExpression(), !420)
    #dbg_value(i32 1, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !426)
  %18 = trunc i64 %8 to i32, !dbg !431
  %19 = lshr i64 %8, 3, !dbg !431
  %20 = and i64 %19, 536870911, !dbg !432
  %21 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %20, !dbg !432
  %22 = load i8, ptr %21, align 1, !dbg !432
  %23 = zext i8 %22 to i32, !dbg !432
  %24 = and i32 %18, 6, !dbg !433
  %25 = or disjoint i32 %24, 1, !dbg !433
  %26 = lshr i32 %23, %25, !dbg !433
  %27 = shl nuw nsw i32 %26, 1, !dbg !435
  %28 = and i32 %27, 2, !dbg !435
  %29 = or disjoint i32 %28, %17, !dbg !436
    #dbg_value(i32 %29, !419, !DIExpression(), !420)
    #dbg_value(i32 2, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !426)
  %30 = trunc i64 %8 to i32, !dbg !431
  %31 = add i32 %30, 2, !dbg !431
  %32 = lshr i32 %31, 3, !dbg !431
  %33 = zext nneg i32 %32 to i64, !dbg !432
  %34 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %33, !dbg !432
  %35 = load i8, ptr %34, align 1, !dbg !432
  %36 = zext i8 %35 to i32, !dbg !432
  %37 = and i32 %31, 6, !dbg !433
  %38 = lshr i32 %36, %37, !dbg !433
  %39 = shl nuw nsw i32 %38, 2, !dbg !435
  %40 = and i32 %39, 4, !dbg !435
  %41 = or disjoint i32 %40, %29, !dbg !437
    #dbg_value(i32 %41, !419, !DIExpression(), !420)
    #dbg_value(i32 3, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !426)
  %42 = trunc i64 %8 to i32, !dbg !431
  %43 = add i32 %42, 3, !dbg !431
  %44 = lshr i32 %43, 3, !dbg !431
  %45 = zext nneg i32 %44 to i64, !dbg !432
  %46 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %45, !dbg !432
  %47 = load i8, ptr %46, align 1, !dbg !432
  %48 = zext i8 %47 to i32, !dbg !432
  %49 = and i32 %43, 7, !dbg !433
  %50 = lshr i32 %48, %49, !dbg !433
  %51 = shl nuw nsw i32 %50, 3, !dbg !435
  %52 = and i32 %51, 8, !dbg !435
  %53 = or disjoint i32 %52, %41, !dbg !438
    #dbg_value(i32 %53, !419, !DIExpression(), !420)
    #dbg_value(i32 4, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !426)
  %54 = trunc i64 %8 to i32, !dbg !431
  %55 = add i32 %54, 4, !dbg !431
  %56 = lshr i32 %55, 3, !dbg !431
  %57 = zext nneg i32 %56 to i64, !dbg !432
  %58 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %57, !dbg !432
  %59 = load i8, ptr %58, align 1, !dbg !432
  %60 = zext i8 %59 to i32, !dbg !432
  %61 = and i32 %55, 6, !dbg !433
  %62 = lshr i32 %60, %61, !dbg !433
  %63 = shl nuw nsw i32 %62, 4, !dbg !435
  %64 = and i32 %63, 16, !dbg !435
  %65 = or disjoint i32 %64, %53, !dbg !439
    #dbg_value(i32 %65, !419, !DIExpression(), !420)
    #dbg_value(i32 5, !418, !DIExpression(), !420)
    #dbg_value(i64 %8, !371, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !426)
  %66 = trunc i64 %8 to i32, !dbg !431
  %67 = add i32 %66, 5, !dbg !431
  %68 = lshr i32 %67, 3, !dbg !431
  %69 = zext nneg i32 %68 to i64, !dbg !432
  %70 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %69, !dbg !432
  %71 = load i8, ptr %70, align 1, !dbg !432
  %72 = zext i8 %71 to i32, !dbg !432
  %73 = and i32 %67, 7, !dbg !433
  %74 = lshr i32 %72, %73, !dbg !433
  %75 = shl nuw nsw i32 %74, 5, !dbg !435
  %76 = and i32 %75, 32, !dbg !435
  %77 = or disjoint i32 %76, %65, !dbg !440
    #dbg_value(i32 %77, !419, !DIExpression(), !420)
    #dbg_value(i32 6, !418, !DIExpression(), !420)
  %78 = zext nneg i32 %77 to i64, !dbg !441
  %79 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.OldPass_TextToBits.charset, i64 %78, !dbg !441
  %80 = load ptr addrspace(271), ptr %79, align 4, !dbg !441
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !442
  %82 = getelementptr inbounds nuw i8, ptr @gOldPassText, i64 %7, !dbg !443
  store i8 %81, ptr %82, align 1, !dbg !444
  %83 = add nuw nsw i64 %7, 1, !dbg !445
  %84 = getelementptr inbounds nuw i8, ptr @gOldPassText, i64 %83, !dbg !446
  store i8 0, ptr %84, align 1, !dbg !447
    #dbg_value(i64 %83, !417, !DIExpression(), !420)
  %85 = icmp eq i64 %83, %5, !dbg !424
  br i1 %85, label %86, label %6, !dbg !448, !llvm.loop !449

86:                                               ; preds = %6, %1
  ret void, !dbg !451
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @OldPass_TextToBits(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !452 {
    #dbg_value(ptr %0, !457, !DIExpression(), !462)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !463
    #dbg_value(ptr addrspace(271) %2, !459, !DIExpression(), !462)
    #dbg_value(i32 0, !460, !DIExpression(), !462)
  %3 = load i8, ptr addrspace(271) %2, align 1, !dbg !464
  %4 = icmp eq i8 %3, 0, !dbg !465
  br i1 %4, label %128, label %5, !dbg !466

5:                                                ; preds = %1, %123
  %6 = phi i8 [ %126, %123 ], [ %3, %1 ]
  %7 = phi i32 [ %124, %123 ], [ 0, %1 ]
  %8 = phi ptr addrspace(271) [ %125, %123 ], [ %2, %1 ]
    #dbg_value(i32 %7, !460, !DIExpression(), !462)
    #dbg_value(ptr addrspace(271) %8, !459, !DIExpression(), !462)
    #dbg_value(i32 0, !461, !DIExpression(), !462)
  br label %9, !dbg !467

9:                                                ; preds = %120, %5
  %10 = phi i64 [ 0, %5 ], [ %121, %120 ]
    #dbg_value(i64 %10, !461, !DIExpression(), !462)
  %11 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.OldPass_TextToBits.charset, i64 %10, !dbg !469
  %12 = load ptr addrspace(271), ptr %11, align 16, !dbg !469
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !473
  %14 = icmp eq i8 %6, %13, !dbg !474
  br i1 %14, label %15, label %102, !dbg !475

15:                                               ; preds = %114, %108, %102, %9
  %16 = phi i64 [ %10, %9 ], [ %103, %102 ], [ %109, %108 ], [ %115, %114 ]
  %17 = trunc nuw nsw i64 %16 to i32, !dbg !476
    #dbg_value(i32 0, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
    #dbg_value(i32 %7, !350, !DIExpression(), !480)
  %18 = and i32 %17, 1, !dbg !481
  %19 = icmp eq i32 %18, 0, !dbg !481
  %20 = and i32 %7, 7, !dbg !482
  %21 = shl nuw nsw i32 1, %20, !dbg !482
  %22 = sdiv i32 %7, 8, !dbg !482
  %23 = sext i32 %22 to i64, !dbg !482
  %24 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %23, !dbg !482
  %25 = load i8, ptr %24, align 1, !dbg !482
  %26 = trunc nuw i32 %21 to i8, !dbg !482
  %27 = xor i8 %26, -1, !dbg !483
  %28 = and i8 %25, %27, !dbg !483
  %29 = or i8 %25, %26, !dbg !483
  %30 = select i1 %19, i8 %28, i8 %29, !dbg !483
  store i8 %30, ptr %24, align 1, !dbg !482
    #dbg_value(i32 1, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
  %31 = add nsw i32 %7, 1, !dbg !484
    #dbg_value(i32 %31, !350, !DIExpression(), !480)
  %32 = and i32 %17, 2, !dbg !485
  %33 = icmp eq i32 %32, 0, !dbg !485
  %34 = and i32 %31, 7, !dbg !482
  %35 = shl nuw nsw i32 1, %34, !dbg !482
  %36 = sdiv i32 %31, 8, !dbg !482
  %37 = sext i32 %36 to i64, !dbg !482
  %38 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %37, !dbg !482
  %39 = load i8, ptr %38, align 1, !dbg !482
  %40 = trunc nuw i32 %35 to i8, !dbg !482
  %41 = xor i8 %40, -1, !dbg !486
  %42 = and i8 %39, %41, !dbg !486
  %43 = or i8 %39, %40, !dbg !486
  %44 = select i1 %33, i8 %42, i8 %43, !dbg !486
  store i8 %44, ptr %38, align 1, !dbg !482
    #dbg_value(i32 2, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
  %45 = add nsw i32 %7, 2, !dbg !487
    #dbg_value(i32 %45, !350, !DIExpression(), !480)
  %46 = and i32 %17, 4, !dbg !488
  %47 = icmp eq i32 %46, 0, !dbg !488
  %48 = and i32 %45, 7, !dbg !482
  %49 = shl nuw nsw i32 1, %48, !dbg !482
  %50 = sdiv i32 %45, 8, !dbg !482
  %51 = sext i32 %50 to i64, !dbg !482
  %52 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %51, !dbg !482
  %53 = load i8, ptr %52, align 1, !dbg !482
  %54 = trunc nuw i32 %49 to i8, !dbg !482
  %55 = xor i8 %54, -1, !dbg !489
  %56 = and i8 %53, %55, !dbg !489
  %57 = or i8 %53, %54, !dbg !489
  %58 = select i1 %47, i8 %56, i8 %57, !dbg !489
  store i8 %58, ptr %52, align 1, !dbg !482
    #dbg_value(i32 3, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
  %59 = add nsw i32 %7, 3, !dbg !490
    #dbg_value(i32 %59, !350, !DIExpression(), !480)
  %60 = and i32 %17, 8, !dbg !491
  %61 = icmp eq i32 %60, 0, !dbg !491
  %62 = and i32 %59, 7, !dbg !482
  %63 = shl nuw nsw i32 1, %62, !dbg !482
  %64 = sdiv i32 %59, 8, !dbg !482
  %65 = sext i32 %64 to i64, !dbg !482
  %66 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %65, !dbg !482
  %67 = load i8, ptr %66, align 1, !dbg !482
  %68 = trunc nuw i32 %63 to i8, !dbg !482
  %69 = xor i8 %68, -1, !dbg !492
  %70 = and i8 %67, %69, !dbg !492
  %71 = or i8 %67, %68, !dbg !492
  %72 = select i1 %61, i8 %70, i8 %71, !dbg !492
  store i8 %72, ptr %66, align 1, !dbg !482
    #dbg_value(i32 4, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
  %73 = add nsw i32 %7, 4, !dbg !493
    #dbg_value(i32 %73, !350, !DIExpression(), !480)
  %74 = and i32 %17, 16, !dbg !494
  %75 = icmp eq i32 %74, 0, !dbg !494
  %76 = and i32 %73, 7, !dbg !482
  %77 = shl nuw nsw i32 1, %76, !dbg !482
  %78 = sdiv i32 %73, 8, !dbg !482
  %79 = sext i32 %78 to i64, !dbg !482
  %80 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %79, !dbg !482
  %81 = load i8, ptr %80, align 1, !dbg !482
  %82 = trunc nuw i32 %77 to i8, !dbg !482
  %83 = xor i8 %82, -1, !dbg !495
  %84 = and i8 %81, %83, !dbg !495
  %85 = or i8 %81, %82, !dbg !495
  %86 = select i1 %75, i8 %84, i8 %85, !dbg !495
  store i8 %86, ptr %80, align 1, !dbg !482
    #dbg_value(i32 5, !346, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 %17, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !480)
  %87 = add nsw i32 %7, 5, !dbg !496
    #dbg_value(i32 %87, !350, !DIExpression(), !480)
  %88 = and i32 %17, 32, !dbg !497
  %89 = icmp eq i32 %88, 0, !dbg !497
  %90 = and i32 %87, 7, !dbg !482
  %91 = shl nuw nsw i32 1, %90, !dbg !482
  %92 = sdiv i32 %87, 8, !dbg !482
  %93 = sext i32 %92 to i64, !dbg !482
  %94 = getelementptr inbounds i8, ptr @gOldPassBits, i64 %93, !dbg !482
  %95 = load i8, ptr %94, align 1, !dbg !482
  %96 = trunc nuw i32 %91 to i8, !dbg !482
  %97 = xor i8 %96, -1, !dbg !498
  %98 = and i8 %95, %97, !dbg !498
  %99 = or i8 %95, %96, !dbg !498
  %100 = select i1 %89, i8 %98, i8 %99, !dbg !498
  store i8 %100, ptr %94, align 1, !dbg !482
    #dbg_value(i32 6, !346, !DIExpression(), !479)
  %101 = add nsw i32 %7, 6, !dbg !499
    #dbg_value(i32 %101, !460, !DIExpression(), !462)
  br label %123, !dbg !500

102:                                              ; preds = %9
  %103 = or disjoint i64 %10, 1, !dbg !501
    #dbg_value(i64 %103, !461, !DIExpression(), !462)
  %104 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.OldPass_TextToBits.charset, i64 %103, !dbg !469
  %105 = load ptr addrspace(271), ptr %104, align 4, !dbg !469
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !473
  %107 = icmp eq i8 %6, %106, !dbg !502
  br i1 %107, label %15, label %108, !dbg !503

108:                                              ; preds = %102
  %109 = or disjoint i64 %10, 2, !dbg !504
    #dbg_value(i64 %109, !461, !DIExpression(), !462)
  %110 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.OldPass_TextToBits.charset, i64 %109, !dbg !469
  %111 = load ptr addrspace(271), ptr %110, align 8, !dbg !469
  %112 = load i8, ptr addrspace(271) %111, align 1, !dbg !473
  %113 = icmp eq i8 %6, %112, !dbg !505
  br i1 %113, label %15, label %114, !dbg !506

114:                                              ; preds = %108
  %115 = or disjoint i64 %10, 3, !dbg !507
    #dbg_value(i64 %115, !461, !DIExpression(), !462)
  %116 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.OldPass_TextToBits.charset, i64 %115, !dbg !469
  %117 = load ptr addrspace(271), ptr %116, align 4, !dbg !469
  %118 = load i8, ptr addrspace(271) %117, align 1, !dbg !473
  %119 = icmp eq i8 %6, %118, !dbg !508
  br i1 %119, label %15, label %120, !dbg !509

120:                                              ; preds = %114
  %121 = add nuw nsw i64 %10, 4, !dbg !510
    #dbg_value(i64 %121, !461, !DIExpression(), !462)
  %122 = icmp eq i64 %121, 64, !dbg !511
  br i1 %122, label %123, label %9, !dbg !512, !llvm.loop !513

123:                                              ; preds = %120, %15
  %124 = phi i32 [ %101, %15 ], [ %7, %120 ], !dbg !462
    #dbg_value(i32 %124, !460, !DIExpression(), !462)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1, !dbg !516
    #dbg_value(ptr addrspace(271) %125, !459, !DIExpression(), !462)
  %126 = load i8, ptr addrspace(271) %125, align 1, !dbg !464
  %127 = icmp eq i8 %126, 0, !dbg !517
  br i1 %127, label %128, label %5, !dbg !518, !llvm.loop !519

128:                                              ; preds = %123, %1
  ret void, !dbg !522
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @OldPass_Nop() local_unnamed_addr #7 !dbg !523 {
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @OldPass_DecodeChar(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #8 !dbg !525 {
  %3 = alloca [4 x i32], align 16, !DIAssignID !549
    #dbg_value(ptr %0, !543, !DIExpression(), !550)
    #dbg_value(ptr %1, !544, !DIExpression(), !550)
  %4 = tail call i32 @strlen(ptr noundef %1) #11, !dbg !551
  %5 = icmp eq i32 %4, 32, !dbg !553
  br i1 %5, label %6, label %316, !dbg !554

6:                                                ; preds = %2
  tail call void @OldPass_TextToBits(ptr noundef %1) #12, !dbg !555
    #dbg_value(i32 0, !382, !DIExpression(), !556)
    #dbg_value(i32 32, !383, !DIExpression(), !556)
    #dbg_value(i32 0, !384, !DIExpression(), !556)
    #dbg_value(i32 0, !385, !DIExpression(), !556)
  br label %7, !dbg !558

7:                                                ; preds = %7, %6
  %8 = phi i32 [ 0, %6 ], [ %27, %7 ]
  %9 = phi i32 [ 0, %6 ], [ %26, %7 ]
    #dbg_value(i32 %8, !385, !DIExpression(), !556)
    #dbg_value(i32 %9, !384, !DIExpression(), !556)
    #dbg_value(i32 %8, !371, !DIExpression(), !559)
  %10 = lshr i32 %8, 3, !dbg !561
  %11 = zext nneg i32 %10 to i64, !dbg !562
  %12 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %11, !dbg !562
  %13 = load i8, ptr %12, align 1, !dbg !562
  %14 = zext i8 %13 to i32, !dbg !562
  %15 = and i32 %8, 6, !dbg !563
  %16 = lshr i32 %14, %15, !dbg !563
  %17 = and i32 %16, 1, !dbg !564
  %18 = shl nuw i32 %17, %8, !dbg !565
  %19 = or i32 %18, %9, !dbg !566
    #dbg_value(i32 %19, !384, !DIExpression(), !556)
  %20 = or disjoint i32 %8, 1, !dbg !567
    #dbg_value(i32 %20, !385, !DIExpression(), !556)
    #dbg_value(i32 %20, !371, !DIExpression(), !559)
  %21 = zext i8 %13 to i32, !dbg !562
  %22 = and i32 %20, 7, !dbg !563
  %23 = lshr i32 %21, %22, !dbg !563
  %24 = and i32 %23, 1, !dbg !568
  %25 = shl nuw i32 %24, %20, !dbg !565
  %26 = or i32 %25, %19, !dbg !569
    #dbg_value(i32 %26, !384, !DIExpression(), !556)
  %27 = add nuw nsw i32 %8, 2, !dbg !570
    #dbg_value(i32 %27, !385, !DIExpression(), !556)
  %28 = icmp eq i32 %27, 32, !dbg !571
  br i1 %28, label %29, label %7, !dbg !572, !llvm.loop !573

29:                                               ; preds = %7
    #dbg_value(i32 %26, !547, !DIExpression(), !550)
    #dbg_assign(i1 poison, !576, !DIExpression(), !549, ptr %3, !DIExpression(), !583)
    #dbg_value(i32 %26, !579, !DIExpression(), !583)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !585
  store i32 %26, ptr %3, align 16, !dbg !586, !DIAssignID !587
    #dbg_assign(i32 %26, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !587, ptr %3, !DIExpression(), !583)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !588
  %31 = shl i32 %26, 1, !dbg !589
  store i32 %31, ptr %30, align 4, !dbg !586, !DIAssignID !590
    #dbg_assign(i32 %31, !576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !590, ptr %30, !DIExpression(), !583)
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !588
  %33 = mul i32 %26, 3, !dbg !591
  store i32 %33, ptr %32, align 8, !dbg !586, !DIAssignID !592
    #dbg_assign(i32 %33, !576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !592, ptr %32, !DIExpression(), !583)
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !588
  %35 = shl i32 %26, 2, !dbg !593
  store i32 %35, ptr %34, align 4, !dbg !586, !DIAssignID !594
    #dbg_assign(i32 %35, !576, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !594, ptr %34, !DIExpression(), !583)
  call void @OldPass_MtSeedByArray(ptr noundef nonnull %3, i32 noundef 4) #12, !dbg !595
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !596
    #dbg_value(i32 4, !545, !DIExpression(), !550)
  %36 = load i32, ptr @gOldPassMtIndex, align 4
  %37 = sext i32 %36 to i64, !dbg !597
  br label %40, !dbg !597

38:                                               ; preds = %40
  %39 = trunc nsw i64 %43 to i32, !dbg !598
  store i32 %39, ptr @gOldPassMtIndex, align 4, !dbg !598
    #dbg_value(i32 0, !546, !DIExpression(), !550)
    #dbg_value(i32 0, !545, !DIExpression(), !550)
  br label %90, !dbg !602

40:                                               ; preds = %29, %40
  %41 = phi i64 [ %37, %29 ], [ %43, %40 ]
  %42 = phi i64 [ 4, %29 ], [ %60, %40 ]
    #dbg_value(i64 %42, !545, !DIExpression(), !550)
  %43 = add nsw i64 %41, 1, !dbg !603
  %44 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %41, !dbg !604
  %45 = load i32, ptr %44, align 4, !dbg !605
    #dbg_value(i32 %45, !280, !DIExpression(), !606)
  %46 = lshr i32 %45, 11, !dbg !607
  %47 = xor i32 %46, %45, !dbg !608
    #dbg_value(i32 %47, !280, !DIExpression(), !606)
  %48 = shl i32 %47, 7, !dbg !609
  %49 = and i32 %48, -1658038656, !dbg !610
  %50 = xor i32 %49, %47, !dbg !611
    #dbg_value(i32 %50, !280, !DIExpression(), !606)
  %51 = shl i32 %50, 15, !dbg !612
  %52 = and i32 %51, 63176704, !dbg !613
  %53 = xor i32 %52, %50, !dbg !614
    #dbg_value(!DIArgList(i32 %51, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !606)
  %54 = lshr i32 %53, 18, !dbg !615
  %55 = xor i32 %54, %50, !dbg !616
    #dbg_value(!DIArgList(i32 %53, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !606)
  %56 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %42, !dbg !617
  %57 = load i8, ptr %56, align 1, !dbg !618
  %58 = trunc i32 %55 to i8, !dbg !619
  %59 = xor i8 %57, %58, !dbg !619
  store i8 %59, ptr %56, align 1, !dbg !620
  %60 = add nuw nsw i64 %42, 1, !dbg !621
    #dbg_value(i64 %60, !545, !DIExpression(), !550)
  %61 = icmp eq i64 %60, 24, !dbg !622
  br i1 %61, label %38, label %40, !dbg !623, !llvm.loop !624

62:                                               ; preds = %90
    #dbg_value(i32 0, !385, !DIExpression(), !627)
    #dbg_value(i32 0, !384, !DIExpression(), !627)
    #dbg_value(i32 119, !371, !DIExpression(), !630)
  %63 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !632
  %64 = lshr i8 %63, 7, !dbg !633
  %65 = zext nneg i8 %64 to i32, !dbg !633
    #dbg_value(i32 %65, !384, !DIExpression(), !627)
    #dbg_value(i32 1, !385, !DIExpression(), !627)
    #dbg_value(i32 120, !371, !DIExpression(), !630)
  %66 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !632
  %67 = zext i8 %66 to i32, !dbg !632
  %68 = shl nuw nsw i32 %67, 1, !dbg !634
  %69 = and i32 %68, 2, !dbg !634
  %70 = or disjoint i32 %69, %65, !dbg !635
    #dbg_value(i32 %70, !384, !DIExpression(), !627)
    #dbg_value(i32 2, !385, !DIExpression(), !627)
    #dbg_value(i32 121, !371, !DIExpression(), !630)
  %71 = shl nuw nsw i32 %67, 1, !dbg !634
  %72 = and i32 %71, 4, !dbg !634
  %73 = or disjoint i32 %72, %70, !dbg !636
    #dbg_value(i32 %73, !384, !DIExpression(), !627)
    #dbg_value(i32 3, !385, !DIExpression(), !627)
    #dbg_value(i32 122, !371, !DIExpression(), !630)
  %74 = shl nuw nsw i32 %67, 1, !dbg !634
  %75 = and i32 %74, 8, !dbg !634
  %76 = or disjoint i32 %75, %73, !dbg !637
    #dbg_value(i32 %76, !384, !DIExpression(), !627)
    #dbg_value(i32 4, !385, !DIExpression(), !627)
    #dbg_value(i32 123, !371, !DIExpression(), !630)
  %77 = shl nuw nsw i32 %67, 1, !dbg !634
  %78 = and i32 %77, 16, !dbg !634
  %79 = or disjoint i32 %78, %76, !dbg !638
    #dbg_value(i32 %79, !384, !DIExpression(), !627)
    #dbg_value(i32 5, !385, !DIExpression(), !627)
    #dbg_value(i32 124, !371, !DIExpression(), !630)
  %80 = shl nuw nsw i32 %67, 1, !dbg !634
  %81 = and i32 %80, 32, !dbg !634
  %82 = or i32 %81, %79, !dbg !639
    #dbg_value(i32 %82, !384, !DIExpression(), !627)
    #dbg_value(i32 6, !385, !DIExpression(), !627)
    #dbg_value(i32 125, !371, !DIExpression(), !630)
  %83 = shl nuw nsw i32 %67, 1, !dbg !634
  %84 = and i32 %83, 64, !dbg !634
  %85 = or i32 %84, %82, !dbg !640
    #dbg_value(i32 %85, !384, !DIExpression(), !627)
    #dbg_value(i32 7, !385, !DIExpression(), !627)
    #dbg_value(i32 126, !371, !DIExpression(), !630)
  %86 = shl nuw nsw i32 %67, 1, !dbg !634
  %87 = and i32 %86, 128, !dbg !634
  %88 = or i32 %87, %85, !dbg !641
    #dbg_value(i32 %88, !384, !DIExpression(), !627)
    #dbg_value(i32 8, !385, !DIExpression(), !627)
  %89 = icmp eq i32 %101, %88, !dbg !642
  br i1 %89, label %111, label %316, !dbg !643

90:                                               ; preds = %103, %38
  %91 = phi i32 [ 0, %38 ], [ %109, %103 ]
  %92 = phi i32 [ 0, %38 ], [ %110, %103 ]
    #dbg_value(i32 %91, !546, !DIExpression(), !550)
    #dbg_value(i32 %92, !545, !DIExpression(), !550)
    #dbg_value(i32 %92, !371, !DIExpression(), !644)
  %93 = lshr i32 %92, 3, !dbg !648
  %94 = zext nneg i32 %93 to i64, !dbg !649
  %95 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %94, !dbg !649
  %96 = load i8, ptr %95, align 1, !dbg !649
  %97 = zext i8 %96 to i32, !dbg !649
  %98 = and i32 %92, 6, !dbg !650
  %99 = lshr i32 %97, %98, !dbg !650
  %100 = and i32 %99, 1, !dbg !651
  %101 = add nuw nsw i32 %100, %91, !dbg !652
    #dbg_value(i32 %101, !546, !DIExpression(), !550)
    #dbg_value(i32 %92, !545, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !550)
  %102 = icmp eq i32 %92, 118, !dbg !653
  br i1 %102, label %62, label %103, !dbg !654, !llvm.loop !655

103:                                              ; preds = %90
    #dbg_value(i32 %92, !545, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !550)
    #dbg_value(i32 %101, !546, !DIExpression(), !550)
    #dbg_value(i32 %92, !545, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !550)
    #dbg_value(i32 %92, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !644)
  %104 = zext i8 %96 to i32, !dbg !649
  %105 = and i32 %92, 6, !dbg !650
  %106 = or disjoint i32 %105, 1, !dbg !650
  %107 = lshr i32 %104, %106, !dbg !650
  %108 = and i32 %107, 1, !dbg !658
  %109 = add nuw nsw i32 %108, %101, !dbg !659
    #dbg_value(i32 %109, !546, !DIExpression(), !550)
  %110 = add nuw nsw i32 %92, 2, !dbg !660
    #dbg_value(i32 %110, !545, !DIExpression(), !550)
  br label %90, !dbg !661

111:                                              ; preds = %62
    #dbg_value(i64 0, !545, !DIExpression(), !550)
  %112 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 16), align 16, !dbg !662
  %113 = load i8, ptr @gOldPassBits, align 16, !dbg !666
  %114 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !667
  %115 = xor i8 %114, %113, !dbg !668
  %116 = icmp eq i8 %112, %115, !dbg !669
    #dbg_value(i64 0, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %116, label %117, label %316, !dbg !670

117:                                              ; preds = %111
    #dbg_value(i64 1, !545, !DIExpression(), !550)
  %118 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 17), align 1, !dbg !662
  %119 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !666
  %120 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !667
  %121 = xor i8 %120, %119, !dbg !668
  %122 = icmp eq i8 %118, %121, !dbg !671
    #dbg_value(i64 1, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %122, label %123, label %316, !dbg !672

123:                                              ; preds = %117
    #dbg_value(i64 2, !545, !DIExpression(), !550)
  %124 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 18), align 2, !dbg !662
  %125 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !666
  %126 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !667
  %127 = xor i8 %126, %125, !dbg !668
  %128 = icmp eq i8 %124, %127, !dbg !673
    #dbg_value(i64 2, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %128, label %129, label %316, !dbg !674

129:                                              ; preds = %123
    #dbg_value(i64 3, !545, !DIExpression(), !550)
  %130 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 19), align 1, !dbg !662
  %131 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !666
  %132 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !667
  %133 = xor i8 %132, %131, !dbg !668
  %134 = icmp eq i8 %130, %133, !dbg !675
    #dbg_value(i64 3, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %134, label %135, label %316, !dbg !676

135:                                              ; preds = %129
    #dbg_value(i64 4, !545, !DIExpression(), !550)
  %136 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 20), align 4, !dbg !662
  %137 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !666
  %138 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !667
  %139 = xor i8 %138, %137, !dbg !668
  %140 = icmp eq i8 %136, %139, !dbg !677
    #dbg_value(i64 4, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %140, label %141, label %316, !dbg !678

141:                                              ; preds = %135
    #dbg_value(i64 5, !545, !DIExpression(), !550)
  %142 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 21), align 1, !dbg !662
  %143 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !666
  %144 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !667
  %145 = xor i8 %144, %143, !dbg !668
  %146 = icmp eq i8 %142, %145, !dbg !679
    #dbg_value(i64 5, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %146, label %147, label %316, !dbg !680

147:                                              ; preds = %141
    #dbg_value(i64 6, !545, !DIExpression(), !550)
  %148 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 22), align 2, !dbg !662
  %149 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !666
  %150 = xor i8 %63, %149, !dbg !668
  %151 = icmp eq i8 %148, %150, !dbg !681
    #dbg_value(i64 6, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %151, label %152, label %316, !dbg !682

152:                                              ; preds = %147
    #dbg_value(i64 7, !545, !DIExpression(), !550)
  %153 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 23), align 1, !dbg !662
  %154 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !666
  %155 = xor i8 %66, %154, !dbg !668
  %156 = icmp eq i8 %153, %155, !dbg !683
    #dbg_value(i64 7, !545, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !550)
  br i1 %156, label %157, label %316, !dbg !684

157:                                              ; preds = %152
    #dbg_value(i64 8, !545, !DIExpression(), !550)
    #dbg_value(i32 0, !385, !DIExpression(), !685)
    #dbg_value(i32 0, !384, !DIExpression(), !685)
    #dbg_value(i32 0, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !687)
  %158 = zext i8 %137 to i32, !dbg !689
    #dbg_value(i32 7, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !687)
    #dbg_value(i32 %158, !384, !DIExpression(), !685)
    #dbg_value(i32 8, !385, !DIExpression(), !685)
  store i32 %158, ptr %0, align 4, !dbg !690
    #dbg_value(i32 0, !548, !DIExpression(), !550)
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %160, !dbg !691

160:                                              ; preds = %157, %160
  %161 = phi i64 [ 0, %157 ], [ %282, %160 ]
    #dbg_value(i64 %161, !548, !DIExpression(), !550)
  %162 = mul nuw nsw i64 %161, 10, !dbg !692
    #dbg_value(i64 %162, !382, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !695)
    #dbg_value(i32 10, !383, !DIExpression(), !695)
    #dbg_value(i32 0, !385, !DIExpression(), !695)
    #dbg_value(i32 0, !384, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !697)
  %163 = trunc i64 %162 to i32, !dbg !699
  %164 = add nuw i64 %162, 40, !dbg !699
  %165 = lshr i64 %164, 3, !dbg !699
  %166 = and i64 %165, 536870911, !dbg !700
  %167 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %166, !dbg !700
  %168 = load i8, ptr %167, align 1, !dbg !700
  %169 = zext i8 %168 to i32, !dbg !700
  %170 = and i32 %163, 6, !dbg !701
  %171 = lshr i32 %169, %170, !dbg !701
  %172 = and i32 %171, 1, !dbg !702
    #dbg_value(i32 %172, !384, !DIExpression(), !695)
    #dbg_value(i32 1, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 41, DW_OP_stack_value), !697)
  %173 = trunc i64 %162 to i32, !dbg !699
  %174 = add i32 %173, 41, !dbg !699
  %175 = lshr i32 %174, 3, !dbg !699
  %176 = zext nneg i32 %175 to i64, !dbg !700
  %177 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %176, !dbg !700
  %178 = load i8, ptr %177, align 1, !dbg !700
  %179 = zext i8 %178 to i32, !dbg !700
  %180 = and i32 %174, 7, !dbg !701
  %181 = lshr i32 %179, %180, !dbg !701
  %182 = shl nuw nsw i32 %181, 1, !dbg !703
  %183 = and i32 %182, 2, !dbg !703
  %184 = or disjoint i32 %183, %172, !dbg !704
    #dbg_value(i32 %184, !384, !DIExpression(), !695)
    #dbg_value(i32 2, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 42, DW_OP_stack_value), !697)
  %185 = trunc i64 %162 to i32, !dbg !699
  %186 = add i32 %185, 42, !dbg !699
  %187 = lshr i32 %186, 3, !dbg !699
  %188 = zext nneg i32 %187 to i64, !dbg !700
  %189 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %188, !dbg !700
  %190 = load i8, ptr %189, align 1, !dbg !700
  %191 = zext i8 %190 to i32, !dbg !700
  %192 = and i32 %186, 6, !dbg !701
  %193 = lshr i32 %191, %192, !dbg !701
  %194 = shl nuw nsw i32 %193, 2, !dbg !703
  %195 = and i32 %194, 4, !dbg !703
  %196 = or disjoint i32 %195, %184, !dbg !705
    #dbg_value(i32 %196, !384, !DIExpression(), !695)
    #dbg_value(i32 3, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 43, DW_OP_stack_value), !697)
  %197 = trunc i64 %162 to i32, !dbg !699
  %198 = add i32 %197, 43, !dbg !699
  %199 = lshr i32 %198, 3, !dbg !699
  %200 = zext nneg i32 %199 to i64, !dbg !700
  %201 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %200, !dbg !700
  %202 = load i8, ptr %201, align 1, !dbg !700
  %203 = zext i8 %202 to i32, !dbg !700
  %204 = and i32 %198, 7, !dbg !701
  %205 = lshr i32 %203, %204, !dbg !701
  %206 = shl nuw nsw i32 %205, 3, !dbg !703
  %207 = and i32 %206, 8, !dbg !703
  %208 = or disjoint i32 %207, %196, !dbg !706
    #dbg_value(i32 %208, !384, !DIExpression(), !695)
    #dbg_value(i32 4, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 44, DW_OP_stack_value), !697)
  %209 = trunc i64 %162 to i32, !dbg !699
  %210 = add i32 %209, 44, !dbg !699
  %211 = lshr i32 %210, 3, !dbg !699
  %212 = zext nneg i32 %211 to i64, !dbg !700
  %213 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %212, !dbg !700
  %214 = load i8, ptr %213, align 1, !dbg !700
  %215 = zext i8 %214 to i32, !dbg !700
  %216 = and i32 %210, 6, !dbg !701
  %217 = lshr i32 %215, %216, !dbg !701
  %218 = shl nuw nsw i32 %217, 4, !dbg !703
  %219 = and i32 %218, 16, !dbg !703
  %220 = or disjoint i32 %219, %208, !dbg !707
    #dbg_value(i32 %220, !384, !DIExpression(), !695)
    #dbg_value(i32 5, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 45, DW_OP_stack_value), !697)
  %221 = trunc i64 %162 to i32, !dbg !699
  %222 = add i32 %221, 45, !dbg !699
  %223 = lshr i32 %222, 3, !dbg !699
  %224 = zext nneg i32 %223 to i64, !dbg !700
  %225 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %224, !dbg !700
  %226 = load i8, ptr %225, align 1, !dbg !700
  %227 = zext i8 %226 to i32, !dbg !700
  %228 = and i32 %222, 7, !dbg !701
  %229 = lshr i32 %227, %228, !dbg !701
  %230 = shl nuw nsw i32 %229, 5, !dbg !703
  %231 = and i32 %230, 32, !dbg !703
  %232 = or disjoint i32 %231, %220, !dbg !708
    #dbg_value(i32 %232, !384, !DIExpression(), !695)
    #dbg_value(i32 6, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 46, DW_OP_stack_value), !697)
  %233 = trunc i64 %162 to i32, !dbg !699
  %234 = add i32 %233, 46, !dbg !699
  %235 = lshr i32 %234, 3, !dbg !699
  %236 = zext nneg i32 %235 to i64, !dbg !700
  %237 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %236, !dbg !700
  %238 = load i8, ptr %237, align 1, !dbg !700
  %239 = zext i8 %238 to i32, !dbg !700
  %240 = and i32 %234, 6, !dbg !701
  %241 = lshr i32 %239, %240, !dbg !701
  %242 = shl nuw nsw i32 %241, 6, !dbg !703
  %243 = and i32 %242, 64, !dbg !703
  %244 = or i32 %243, %232, !dbg !709
    #dbg_value(i32 %244, !384, !DIExpression(), !695)
    #dbg_value(i32 7, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 47, DW_OP_stack_value), !697)
  %245 = trunc i64 %162 to i32, !dbg !699
  %246 = add i32 %245, 47, !dbg !699
  %247 = lshr i32 %246, 3, !dbg !699
  %248 = zext nneg i32 %247 to i64, !dbg !700
  %249 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %248, !dbg !700
  %250 = load i8, ptr %249, align 1, !dbg !700
  %251 = zext i8 %250 to i32, !dbg !700
  %252 = and i32 %246, 7, !dbg !701
  %253 = lshr i32 %251, %252, !dbg !701
  %254 = shl nuw nsw i32 %253, 7, !dbg !703
  %255 = and i32 %254, 128, !dbg !703
  %256 = or i32 %255, %244, !dbg !710
    #dbg_value(i32 %256, !384, !DIExpression(), !695)
    #dbg_value(i32 8, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !697)
  %257 = trunc i64 %162 to i32, !dbg !699
  %258 = add nuw i64 %162, 48, !dbg !699
  %259 = lshr i64 %258, 3, !dbg !699
  %260 = and i64 %259, 536870911, !dbg !700
  %261 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %260, !dbg !700
  %262 = load i8, ptr %261, align 1, !dbg !700
  %263 = zext i8 %262 to i32, !dbg !700
  %264 = and i32 %257, 6, !dbg !701
  %265 = lshr i32 %263, %264, !dbg !701
  %266 = shl nuw nsw i32 %265, 8, !dbg !703
  %267 = and i32 %266, 256, !dbg !703
  %268 = or i32 %267, %256, !dbg !711
    #dbg_value(i32 %268, !384, !DIExpression(), !695)
    #dbg_value(i32 9, !385, !DIExpression(), !695)
    #dbg_value(i64 %162, !371, !DIExpression(DW_OP_plus_uconst, 49, DW_OP_stack_value), !697)
  %269 = trunc i64 %162 to i32, !dbg !699
  %270 = add i32 %269, 49, !dbg !699
  %271 = lshr i32 %270, 3, !dbg !699
  %272 = zext nneg i32 %271 to i64, !dbg !700
  %273 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %272, !dbg !700
  %274 = load i8, ptr %273, align 1, !dbg !700
  %275 = zext i8 %274 to i32, !dbg !700
  %276 = and i32 %270, 7, !dbg !701
  %277 = lshr i32 %275, %276, !dbg !701
  %278 = shl nuw nsw i32 %277, 9, !dbg !703
  %279 = and i32 %278, 512, !dbg !703
  %280 = or i32 %279, %268, !dbg !712
    #dbg_value(i32 %280, !384, !DIExpression(), !695)
    #dbg_value(i32 10, !385, !DIExpression(), !695)
  %281 = getelementptr inbounds nuw i32, ptr %159, i64 %161, !dbg !713
  store i32 %280, ptr %281, align 4, !dbg !714
  %282 = add nuw nsw i64 %161, 1, !dbg !715
    #dbg_value(i64 %282, !548, !DIExpression(), !550)
  %283 = icmp eq i64 %282, 7, !dbg !716
  br i1 %283, label %284, label %160, !dbg !717, !llvm.loop !718

284:                                              ; preds = %160
    #dbg_value(i32 0, !385, !DIExpression(), !721)
    #dbg_value(i32 0, !384, !DIExpression(), !721)
    #dbg_value(i32 110, !371, !DIExpression(), !723)
  %285 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !725
  %286 = zext i8 %285 to i32, !dbg !725
  %287 = lshr i32 %286, 6, !dbg !726
  %288 = and i32 %287, 1, !dbg !727
    #dbg_value(i32 %288, !384, !DIExpression(), !721)
    #dbg_value(i32 1, !385, !DIExpression(), !721)
    #dbg_value(i32 111, !371, !DIExpression(), !723)
  %289 = lshr i32 %286, 6, !dbg !728
  %290 = and i32 %289, 2, !dbg !728
  %291 = or disjoint i32 %290, %288, !dbg !729
    #dbg_value(i32 %291, !384, !DIExpression(), !721)
    #dbg_value(i32 2, !385, !DIExpression(), !721)
    #dbg_value(i32 112, !371, !DIExpression(), !723)
  %292 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !725
  %293 = zext i8 %292 to i32, !dbg !725
  %294 = shl nuw nsw i32 %293, 2, !dbg !728
  %295 = and i32 %294, 4, !dbg !728
  %296 = or disjoint i32 %295, %291, !dbg !730
    #dbg_value(i32 %296, !384, !DIExpression(), !721)
    #dbg_value(i32 3, !385, !DIExpression(), !721)
  %297 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !731
  store i32 %296, ptr %297, align 4, !dbg !732
    #dbg_value(i32 113, !382, !DIExpression(), !733)
    #dbg_value(i32 1, !383, !DIExpression(), !733)
    #dbg_value(i32 0, !385, !DIExpression(), !733)
    #dbg_value(i32 0, !384, !DIExpression(), !733)
    #dbg_value(i32 113, !371, !DIExpression(), !735)
  %298 = lshr i32 %293, 1, !dbg !737
  %299 = and i32 %298, 1, !dbg !738
    #dbg_value(i32 %299, !384, !DIExpression(), !733)
    #dbg_value(i32 1, !385, !DIExpression(), !733)
  %300 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !739
  store i32 %299, ptr %300, align 4, !dbg !740
    #dbg_value(i32 114, !382, !DIExpression(), !741)
    #dbg_value(i32 4, !383, !DIExpression(), !741)
    #dbg_value(i32 0, !385, !DIExpression(), !741)
    #dbg_value(i32 0, !384, !DIExpression(), !741)
    #dbg_value(i32 114, !371, !DIExpression(), !743)
  %301 = lshr i32 %293, 2, !dbg !745
  %302 = and i32 %301, 1, !dbg !746
    #dbg_value(i32 %302, !384, !DIExpression(), !741)
    #dbg_value(i32 1, !385, !DIExpression(), !741)
    #dbg_value(i32 115, !371, !DIExpression(), !743)
  %303 = lshr i32 %293, 2, !dbg !747
  %304 = and i32 %303, 2, !dbg !747
  %305 = or disjoint i32 %304, %302, !dbg !748
    #dbg_value(i32 %305, !384, !DIExpression(), !741)
    #dbg_value(i32 2, !385, !DIExpression(), !741)
    #dbg_value(i32 116, !371, !DIExpression(), !743)
  %306 = lshr i32 %293, 2, !dbg !747
  %307 = and i32 %306, 4, !dbg !747
  %308 = or disjoint i32 %307, %305, !dbg !749
    #dbg_value(i32 %308, !384, !DIExpression(), !741)
    #dbg_value(i32 3, !385, !DIExpression(), !741)
    #dbg_value(i32 117, !371, !DIExpression(), !743)
  %309 = lshr i32 %293, 2, !dbg !747
  %310 = and i32 %309, 8, !dbg !747
  %311 = or disjoint i32 %310, %308, !dbg !750
    #dbg_value(i32 %311, !384, !DIExpression(), !741)
    #dbg_value(i32 4, !385, !DIExpression(), !741)
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !751
  store i32 %311, ptr %312, align 4, !dbg !752
    #dbg_value(i32 118, !382, !DIExpression(), !753)
    #dbg_value(i32 1, !383, !DIExpression(), !753)
    #dbg_value(i32 0, !385, !DIExpression(), !753)
    #dbg_value(i32 0, !384, !DIExpression(), !753)
    #dbg_value(i32 118, !371, !DIExpression(), !755)
  %313 = lshr i32 %293, 6, !dbg !757
  %314 = and i32 %313, 1, !dbg !758
    #dbg_value(i32 %314, !384, !DIExpression(), !753)
    #dbg_value(i32 1, !385, !DIExpression(), !753)
  %315 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !759
  store i32 %314, ptr %315, align 4, !dbg !760
  br label %316, !dbg !761

316:                                              ; preds = %111, %117, %123, %129, %135, %141, %147, %152, %62, %2, %284
  %317 = phi i32 [ 1, %284 ], [ 0, %2 ], [ 0, %62 ], [ 0, %152 ], [ 0, %147 ], [ 0, %141 ], [ 0, %135 ], [ 0, %129 ], [ 0, %123 ], [ 0, %117 ], [ 0, %111 ], !dbg !550
  ret i32 %317, !dbg !762
}

; Function Attrs: noimplicitfloat
declare !dbg !763 dso_local i32 @strlen(ptr noundef) local_unnamed_addr #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @OldPass_DecodeShort(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #8 !dbg !768 {
  %3 = alloca [4 x i32], align 16, !DIAssignID !788
    #dbg_value(ptr %0, !783, !DIExpression(), !789)
    #dbg_value(ptr %1, !784, !DIExpression(), !789)
  %4 = tail call i32 @strlen(ptr noundef %1) #11, !dbg !790
  %5 = icmp eq i32 %4, 20, !dbg !792
  br i1 %5, label %6, label %195, !dbg !793

6:                                                ; preds = %2
  tail call void @OldPass_TextToBits(ptr noundef %1) #12, !dbg !794
    #dbg_value(i32 0, !382, !DIExpression(), !795)
    #dbg_value(i32 32, !383, !DIExpression(), !795)
    #dbg_value(i32 0, !384, !DIExpression(), !795)
    #dbg_value(i32 0, !385, !DIExpression(), !795)
  br label %7, !dbg !797

7:                                                ; preds = %7, %6
  %8 = phi i32 [ 0, %6 ], [ %27, %7 ]
  %9 = phi i32 [ 0, %6 ], [ %26, %7 ]
    #dbg_value(i32 %8, !385, !DIExpression(), !795)
    #dbg_value(i32 %9, !384, !DIExpression(), !795)
    #dbg_value(i32 %8, !371, !DIExpression(), !798)
  %10 = lshr i32 %8, 3, !dbg !800
  %11 = zext nneg i32 %10 to i64, !dbg !801
  %12 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %11, !dbg !801
  %13 = load i8, ptr %12, align 1, !dbg !801
  %14 = zext i8 %13 to i32, !dbg !801
  %15 = and i32 %8, 6, !dbg !802
  %16 = lshr i32 %14, %15, !dbg !802
  %17 = and i32 %16, 1, !dbg !803
  %18 = shl nuw i32 %17, %8, !dbg !804
  %19 = or i32 %18, %9, !dbg !805
    #dbg_value(i32 %19, !384, !DIExpression(), !795)
  %20 = or disjoint i32 %8, 1, !dbg !806
    #dbg_value(i32 %20, !385, !DIExpression(), !795)
    #dbg_value(i32 %20, !371, !DIExpression(), !798)
  %21 = zext i8 %13 to i32, !dbg !801
  %22 = and i32 %20, 7, !dbg !802
  %23 = lshr i32 %21, %22, !dbg !802
  %24 = and i32 %23, 1, !dbg !807
  %25 = shl nuw i32 %24, %20, !dbg !804
  %26 = or i32 %25, %19, !dbg !808
    #dbg_value(i32 %26, !384, !DIExpression(), !795)
  %27 = add nuw nsw i32 %8, 2, !dbg !809
    #dbg_value(i32 %27, !385, !DIExpression(), !795)
  %28 = icmp eq i32 %27, 32, !dbg !810
  br i1 %28, label %29, label %7, !dbg !811, !llvm.loop !812

29:                                               ; preds = %7
    #dbg_value(i32 %26, !787, !DIExpression(), !789)
    #dbg_assign(i1 poison, !576, !DIExpression(), !788, ptr %3, !DIExpression(), !815)
    #dbg_value(i32 %26, !579, !DIExpression(), !815)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !817
  store i32 %26, ptr %3, align 16, !dbg !818, !DIAssignID !819
    #dbg_assign(i32 %26, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !819, ptr %3, !DIExpression(), !815)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !820
  %31 = shl i32 %26, 1, !dbg !821
  store i32 %31, ptr %30, align 4, !dbg !818, !DIAssignID !822
    #dbg_assign(i32 %31, !576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !822, ptr %30, !DIExpression(), !815)
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !820
  %33 = mul i32 %26, 3, !dbg !823
  store i32 %33, ptr %32, align 8, !dbg !818, !DIAssignID !824
    #dbg_assign(i32 %33, !576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !824, ptr %32, !DIExpression(), !815)
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !820
  %35 = shl i32 %26, 2, !dbg !825
  store i32 %35, ptr %34, align 4, !dbg !818, !DIAssignID !826
    #dbg_assign(i32 %35, !576, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !826, ptr %34, !DIExpression(), !815)
  call void @OldPass_MtSeedByArray(ptr noundef nonnull %3, i32 noundef 4) #12, !dbg !827
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !828
    #dbg_value(i32 4, !785, !DIExpression(), !789)
  %36 = load i32, ptr @gOldPassMtIndex, align 4
  %37 = sext i32 %36 to i64, !dbg !829
  br label %40, !dbg !829

38:                                               ; preds = %40
  %39 = trunc nsw i64 %43 to i32, !dbg !830
  store i32 %39, ptr @gOldPassMtIndex, align 4, !dbg !830
    #dbg_value(i32 0, !786, !DIExpression(), !789)
    #dbg_value(i32 0, !785, !DIExpression(), !789)
  br label %91, !dbg !834

40:                                               ; preds = %29, %40
  %41 = phi i64 [ %37, %29 ], [ %43, %40 ]
  %42 = phi i64 [ 4, %29 ], [ %60, %40 ]
    #dbg_value(i64 %42, !785, !DIExpression(), !789)
  %43 = add nsw i64 %41, 1, !dbg !835
  %44 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %41, !dbg !836
  %45 = load i32, ptr %44, align 4, !dbg !837
    #dbg_value(i32 %45, !280, !DIExpression(), !838)
  %46 = lshr i32 %45, 11, !dbg !839
  %47 = xor i32 %46, %45, !dbg !840
    #dbg_value(i32 %47, !280, !DIExpression(), !838)
  %48 = shl i32 %47, 7, !dbg !841
  %49 = and i32 %48, -1658038656, !dbg !842
  %50 = xor i32 %49, %47, !dbg !843
    #dbg_value(i32 %50, !280, !DIExpression(), !838)
  %51 = shl i32 %50, 15, !dbg !844
  %52 = and i32 %51, 63176704, !dbg !845
  %53 = xor i32 %52, %50, !dbg !846
    #dbg_value(!DIArgList(i32 %51, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !838)
  %54 = lshr i32 %53, 18, !dbg !847
  %55 = xor i32 %54, %50, !dbg !848
    #dbg_value(!DIArgList(i32 %53, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !838)
  %56 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %42, !dbg !849
  %57 = load i8, ptr %56, align 1, !dbg !850
  %58 = trunc i32 %55 to i8, !dbg !851
  %59 = xor i8 %57, %58, !dbg !851
  store i8 %59, ptr %56, align 1, !dbg !852
  %60 = add nuw nsw i64 %42, 1, !dbg !853
    #dbg_value(i64 %60, !785, !DIExpression(), !789)
  %61 = icmp eq i64 %60, 15, !dbg !854
  br i1 %61, label %38, label %40, !dbg !855, !llvm.loop !856

62:                                               ; preds = %91
    #dbg_value(i32 0, !385, !DIExpression(), !859)
    #dbg_value(i32 0, !384, !DIExpression(), !859)
    #dbg_value(i32 68, !371, !DIExpression(), !862)
  %63 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !864
  %64 = zext i8 %63 to i32, !dbg !864
  %65 = lshr i32 %64, 4, !dbg !865
  %66 = and i32 %65, 1, !dbg !866
    #dbg_value(i32 %66, !384, !DIExpression(), !859)
    #dbg_value(i32 1, !385, !DIExpression(), !859)
    #dbg_value(i32 69, !371, !DIExpression(), !862)
  %67 = lshr i32 %64, 4, !dbg !867
  %68 = and i32 %67, 2, !dbg !867
  %69 = or disjoint i32 %68, %66, !dbg !868
    #dbg_value(i32 %69, !384, !DIExpression(), !859)
    #dbg_value(i32 2, !385, !DIExpression(), !859)
    #dbg_value(i32 70, !371, !DIExpression(), !862)
  %70 = lshr i32 %64, 4, !dbg !867
  %71 = and i32 %70, 4, !dbg !867
  %72 = or disjoint i32 %71, %69, !dbg !869
    #dbg_value(i32 %72, !384, !DIExpression(), !859)
    #dbg_value(i32 3, !385, !DIExpression(), !859)
    #dbg_value(i32 71, !371, !DIExpression(), !862)
  %73 = lshr i32 %64, 4, !dbg !867
  %74 = and i32 %73, 8, !dbg !867
  %75 = or disjoint i32 %74, %72, !dbg !870
    #dbg_value(i32 %75, !384, !DIExpression(), !859)
    #dbg_value(i32 4, !385, !DIExpression(), !859)
    #dbg_value(i32 72, !371, !DIExpression(), !862)
  %76 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !864
  %77 = zext i8 %76 to i32, !dbg !864
  %78 = shl nuw nsw i32 %77, 4, !dbg !867
  %79 = and i32 %78, 16, !dbg !867
  %80 = or disjoint i32 %79, %75, !dbg !871
    #dbg_value(i32 %80, !384, !DIExpression(), !859)
    #dbg_value(i32 5, !385, !DIExpression(), !859)
    #dbg_value(i32 73, !371, !DIExpression(), !862)
  %81 = shl nuw nsw i32 %77, 4, !dbg !867
  %82 = and i32 %81, 32, !dbg !867
  %83 = or disjoint i32 %82, %80, !dbg !872
    #dbg_value(i32 %83, !384, !DIExpression(), !859)
    #dbg_value(i32 6, !385, !DIExpression(), !859)
    #dbg_value(i32 74, !371, !DIExpression(), !862)
  %84 = shl nuw nsw i32 %77, 4, !dbg !867
  %85 = and i32 %84, 64, !dbg !867
  %86 = or i32 %85, %83, !dbg !873
    #dbg_value(i32 %86, !384, !DIExpression(), !859)
    #dbg_value(i32 7, !385, !DIExpression(), !859)
    #dbg_value(i32 75, !371, !DIExpression(), !862)
  %87 = shl nuw nsw i32 %77, 4, !dbg !867
  %88 = and i32 %87, 128, !dbg !867
  %89 = or i32 %88, %86, !dbg !874
    #dbg_value(i32 %89, !384, !DIExpression(), !859)
    #dbg_value(i32 8, !385, !DIExpression(), !859)
  %90 = icmp eq i32 %108, %89, !dbg !875
  br i1 %90, label %111, label %195, !dbg !876

91:                                               ; preds = %91, %38
  %92 = phi i32 [ 0, %38 ], [ %108, %91 ]
  %93 = phi i32 [ 0, %38 ], [ %109, %91 ]
    #dbg_value(i32 %92, !786, !DIExpression(), !789)
    #dbg_value(i32 %93, !785, !DIExpression(), !789)
    #dbg_value(i32 %93, !371, !DIExpression(), !877)
  %94 = lshr i32 %93, 3, !dbg !881
  %95 = zext nneg i32 %94 to i64, !dbg !882
  %96 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %95, !dbg !882
  %97 = load i8, ptr %96, align 1, !dbg !882
  %98 = zext i8 %97 to i32, !dbg !882
  %99 = and i32 %93, 6, !dbg !883
  %100 = lshr i32 %98, %99, !dbg !883
  %101 = and i32 %100, 1, !dbg !884
  %102 = add nuw nsw i32 %101, %92, !dbg !885
    #dbg_value(i32 %102, !786, !DIExpression(), !789)
    #dbg_value(i32 %93, !785, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !789)
    #dbg_value(i32 %93, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !877)
  %103 = zext i8 %97 to i32, !dbg !882
  %104 = and i32 %93, 6, !dbg !883
  %105 = or disjoint i32 %104, 1, !dbg !883
  %106 = lshr i32 %103, %105, !dbg !883
  %107 = and i32 %106, 1, !dbg !886
  %108 = add nuw nsw i32 %107, %102, !dbg !887
    #dbg_value(i32 %108, !786, !DIExpression(), !789)
  %109 = add nuw nsw i32 %93, 2, !dbg !888
    #dbg_value(i32 %109, !785, !DIExpression(), !789)
  %110 = icmp eq i32 %109, 68, !dbg !889
  br i1 %110, label %62, label %91, !dbg !890, !llvm.loop !891

111:                                              ; preds = %62
    #dbg_value(i64 0, !785, !DIExpression(), !789)
  %112 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !894
  %113 = load i8, ptr @gOldPassBits, align 16, !dbg !898
  %114 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !899
  %115 = xor i8 %114, %113, !dbg !900
  %116 = icmp eq i8 %112, %115, !dbg !901
    #dbg_value(i64 0, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !789)
  br i1 %116, label %117, label %195, !dbg !902

117:                                              ; preds = %111
    #dbg_value(i64 1, !785, !DIExpression(), !789)
  %118 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !894
  %119 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !898
  %120 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !899
  %121 = xor i8 %120, %119, !dbg !900
  %122 = icmp eq i8 %118, %121, !dbg !903
    #dbg_value(i64 1, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !789)
  br i1 %122, label %123, label %195, !dbg !904

123:                                              ; preds = %117
    #dbg_value(i64 2, !785, !DIExpression(), !789)
  %124 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !894
  %125 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !898
  %126 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !899
  %127 = xor i8 %126, %125, !dbg !900
  %128 = icmp eq i8 %124, %127, !dbg !905
    #dbg_value(i64 2, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !789)
  br i1 %128, label %129, label %195, !dbg !906

129:                                              ; preds = %123
    #dbg_value(i64 3, !785, !DIExpression(), !789)
  %130 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !894
  %131 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !898
  %132 = xor i8 %63, %131, !dbg !900
  %133 = icmp eq i8 %130, %132, !dbg !907
    #dbg_value(i64 3, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !789)
  br i1 %133, label %134, label %195, !dbg !908

134:                                              ; preds = %129
    #dbg_value(i64 4, !785, !DIExpression(), !789)
  %135 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !894
  %136 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !898
  %137 = xor i8 %76, %136, !dbg !900
  %138 = icmp eq i8 %135, %137, !dbg !909
    #dbg_value(i64 4, !785, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !789)
  br i1 %138, label %139, label %195, !dbg !910

139:                                              ; preds = %134
    #dbg_value(i64 5, !785, !DIExpression(), !789)
    #dbg_value(i32 0, !385, !DIExpression(), !911)
    #dbg_value(i32 0, !384, !DIExpression(), !911)
    #dbg_value(i32 0, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !913)
  %140 = zext i8 %136 to i32, !dbg !915
    #dbg_value(i32 7, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !913)
    #dbg_value(i32 %140, !384, !DIExpression(), !911)
    #dbg_value(i32 8, !385, !DIExpression(), !911)
  store i32 %140, ptr %0, align 4, !dbg !916
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !917
  store i32 0, ptr %141, align 4, !dbg !918
    #dbg_value(i32 40, !382, !DIExpression(), !919)
    #dbg_value(i32 20, !383, !DIExpression(), !919)
    #dbg_value(i32 0, !384, !DIExpression(), !919)
    #dbg_value(i32 0, !385, !DIExpression(), !919)
  br label %142, !dbg !921

142:                                              ; preds = %142, %139
  %143 = phi i32 [ 0, %139 ], [ %163, %142 ]
  %144 = phi i32 [ 0, %139 ], [ %162, %142 ]
    #dbg_value(i32 %143, !385, !DIExpression(), !919)
    #dbg_value(i32 %144, !384, !DIExpression(), !919)
  %145 = add nuw nsw i32 %143, 40, !dbg !922
    #dbg_value(i32 %143, !371, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !923)
  %146 = lshr i32 %145, 3, !dbg !925
  %147 = zext nneg i32 %146 to i64, !dbg !926
  %148 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %147, !dbg !926
  %149 = load i8, ptr %148, align 1, !dbg !926
  %150 = zext i8 %149 to i32, !dbg !926
  %151 = and i32 %143, 6, !dbg !927
  %152 = lshr i32 %150, %151, !dbg !927
  %153 = and i32 %152, 1, !dbg !928
  %154 = shl nuw i32 %153, %143, !dbg !929
  %155 = or i32 %154, %144, !dbg !930
    #dbg_value(i32 %155, !384, !DIExpression(), !919)
  %156 = or disjoint i32 %143, 1, !dbg !931
    #dbg_value(i32 %156, !385, !DIExpression(), !919)
    #dbg_value(i32 %156, !371, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !923)
  %157 = zext i8 %149 to i32, !dbg !926
  %158 = and i32 %156, 7, !dbg !927
  %159 = lshr i32 %157, %158, !dbg !927
  %160 = and i32 %159, 1, !dbg !932
  %161 = shl nuw i32 %160, %156, !dbg !929
  %162 = or i32 %161, %155, !dbg !933
    #dbg_value(i32 %162, !384, !DIExpression(), !919)
  %163 = add nuw nsw i32 %143, 2, !dbg !934
    #dbg_value(i32 %163, !385, !DIExpression(), !919)
  %164 = icmp eq i32 %163, 20, !dbg !935
  br i1 %164, label %165, label %142, !dbg !936, !llvm.loop !937

165:                                              ; preds = %142
  %166 = mul i32 %162, 100, !dbg !940
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !941
  store i32 %166, ptr %167, align 4, !dbg !942
    #dbg_value(i32 60, !382, !DIExpression(), !943)
    #dbg_value(i32 2, !383, !DIExpression(), !943)
    #dbg_value(i32 0, !385, !DIExpression(), !943)
    #dbg_value(i32 0, !384, !DIExpression(), !943)
    #dbg_value(i32 60, !371, !DIExpression(), !945)
  %168 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !947
  %169 = zext i8 %168 to i32, !dbg !947
  %170 = lshr i32 %169, 4, !dbg !948
  %171 = and i32 %170, 1, !dbg !949
    #dbg_value(i32 %171, !384, !DIExpression(), !943)
    #dbg_value(i32 1, !385, !DIExpression(), !943)
    #dbg_value(i32 61, !371, !DIExpression(), !945)
  %172 = lshr i32 %169, 4, !dbg !950
  %173 = and i32 %172, 2, !dbg !950
  %174 = or disjoint i32 %173, %171, !dbg !951
    #dbg_value(i32 %174, !384, !DIExpression(), !943)
    #dbg_value(i32 2, !385, !DIExpression(), !943)
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !952
  store i32 %174, ptr %175, align 4, !dbg !953
    #dbg_value(i32 62, !382, !DIExpression(), !954)
    #dbg_value(i32 1, !383, !DIExpression(), !954)
    #dbg_value(i32 0, !385, !DIExpression(), !954)
    #dbg_value(i32 0, !384, !DIExpression(), !954)
    #dbg_value(i32 62, !371, !DIExpression(), !956)
  %176 = lshr i32 %169, 6, !dbg !958
  %177 = and i32 %176, 1, !dbg !959
    #dbg_value(i32 %177, !384, !DIExpression(), !954)
    #dbg_value(i32 1, !385, !DIExpression(), !954)
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !960
  store i32 %177, ptr %178, align 4, !dbg !961
    #dbg_value(i32 63, !382, !DIExpression(), !962)
    #dbg_value(i32 4, !383, !DIExpression(), !962)
    #dbg_value(i32 0, !385, !DIExpression(), !962)
    #dbg_value(i32 0, !384, !DIExpression(), !962)
    #dbg_value(i32 63, !371, !DIExpression(), !964)
  %179 = lshr i32 %169, 7, !dbg !966
    #dbg_value(i32 %179, !384, !DIExpression(), !962)
    #dbg_value(i32 1, !385, !DIExpression(), !962)
    #dbg_value(i32 64, !371, !DIExpression(), !964)
  %180 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !967
  %181 = zext i8 %180 to i32, !dbg !967
  %182 = shl nuw nsw i32 %181, 1, !dbg !968
  %183 = and i32 %182, 2, !dbg !968
  %184 = or disjoint i32 %183, %179, !dbg !969
    #dbg_value(i32 %184, !384, !DIExpression(), !962)
    #dbg_value(i32 2, !385, !DIExpression(), !962)
    #dbg_value(i32 65, !371, !DIExpression(), !964)
  %185 = shl nuw nsw i32 %181, 1, !dbg !968
  %186 = and i32 %185, 4, !dbg !968
  %187 = or disjoint i32 %186, %184, !dbg !970
    #dbg_value(i32 %187, !384, !DIExpression(), !962)
    #dbg_value(i32 3, !385, !DIExpression(), !962)
    #dbg_value(i32 66, !371, !DIExpression(), !964)
  %188 = shl nuw nsw i32 %181, 1, !dbg !968
  %189 = and i32 %188, 8, !dbg !968
  %190 = or disjoint i32 %189, %187, !dbg !971
    #dbg_value(i32 %190, !384, !DIExpression(), !962)
    #dbg_value(i32 4, !385, !DIExpression(), !962)
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !972
  store i32 %190, ptr %191, align 4, !dbg !973
    #dbg_value(i32 67, !382, !DIExpression(), !974)
    #dbg_value(i32 1, !383, !DIExpression(), !974)
    #dbg_value(i32 0, !385, !DIExpression(), !974)
    #dbg_value(i32 0, !384, !DIExpression(), !974)
    #dbg_value(i32 67, !371, !DIExpression(), !976)
  %192 = lshr i32 %181, 3, !dbg !978
  %193 = and i32 %192, 1, !dbg !979
    #dbg_value(i32 %193, !384, !DIExpression(), !974)
    #dbg_value(i32 1, !385, !DIExpression(), !974)
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !980
  store i32 %193, ptr %194, align 4, !dbg !981
  br label %195, !dbg !982

195:                                              ; preds = %111, %117, %123, %129, %134, %62, %2, %165
  %196 = phi i32 [ 1, %165 ], [ 0, %2 ], [ 0, %62 ], [ 0, %134 ], [ 0, %129 ], [ 0, %123 ], [ 0, %117 ], [ 0, %111 ], !dbg !789
  ret i32 %196, !dbg !983
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @OldPass_EncodeChar(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !984 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !995
    #dbg_value(ptr %0, !988, !DIExpression(), !996)
  %3 = tail call i32 @Port_Rand() #11, !dbg !997
    #dbg_value(i32 %3, !992, !DIExpression(), !996)
  %4 = tail call i32 @Port_Rand() #11, !dbg !998
    #dbg_value(i32 %4, !993, !DIExpression(), !996)
  %5 = shl i32 %3, 16, !dbg !999
  %6 = and i32 %4, 65535, !dbg !1000
  %7 = or disjoint i32 %6, %5, !dbg !1001
    #dbg_value(i32 %7, !991, !DIExpression(), !996)
    #dbg_assign(i1 poison, !576, !DIExpression(), !995, ptr %2, !DIExpression(), !1002)
    #dbg_value(i32 %7, !579, !DIExpression(), !1002)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1004
  store i32 %7, ptr %2, align 16, !dbg !1005, !DIAssignID !1006
    #dbg_assign(i32 %7, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1006, ptr %2, !DIExpression(), !1002)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1007
  %9 = shl i32 %7, 1, !dbg !1008
  store i32 %9, ptr %8, align 4, !dbg !1005, !DIAssignID !1009
    #dbg_assign(i32 %9, !576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1009, ptr %8, !DIExpression(), !1002)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1007
  %11 = mul i32 %7, 3, !dbg !1010
  store i32 %11, ptr %10, align 8, !dbg !1005, !DIAssignID !1011
    #dbg_assign(i32 %11, !576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1011, ptr %10, !DIExpression(), !1002)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1007
  %13 = shl i32 %7, 2, !dbg !1012
  store i32 %13, ptr %12, align 4, !dbg !1005, !DIAssignID !1013
    #dbg_assign(i32 %13, !576, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1013, ptr %12, !DIExpression(), !1002)
  call void @OldPass_MtSeedByArray(ptr noundef nonnull %2, i32 noundef 4) #12, !dbg !1014
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1015
    #dbg_value(i64 0, !302, !DIExpression(), !1016)
  store i8 0, ptr @gOldPassBits, align 16, !dbg !1018
    #dbg_value(i64 1, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !1019
    #dbg_value(i64 2, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !1020
    #dbg_value(i64 3, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !1021
    #dbg_value(i64 4, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1022
    #dbg_value(i64 5, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !1023
    #dbg_value(i64 6, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !1024
    #dbg_value(i64 7, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !1025
    #dbg_value(i64 8, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1026
    #dbg_value(i64 9, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !1027
    #dbg_value(i64 10, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !1028
    #dbg_value(i64 11, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !1029
    #dbg_value(i64 12, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !1030
    #dbg_value(i64 13, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !1031
    #dbg_value(i64 14, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1032
    #dbg_value(i64 15, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !1033
    #dbg_value(i64 16, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 16), align 16, !dbg !1034
    #dbg_value(i64 17, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 17), align 1, !dbg !1035
    #dbg_value(i64 18, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 18), align 2, !dbg !1036
    #dbg_value(i64 19, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 19), align 1, !dbg !1037
    #dbg_value(i64 20, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 20), align 4, !dbg !1038
    #dbg_value(i64 21, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 21), align 1, !dbg !1039
    #dbg_value(i64 22, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 22), align 2, !dbg !1040
    #dbg_value(i64 23, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 23), align 1, !dbg !1041
    #dbg_value(i64 24, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 24), align 8, !dbg !1042
    #dbg_value(i64 25, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 25), align 1, !dbg !1043
    #dbg_value(i64 26, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 26), align 2, !dbg !1044
    #dbg_value(i64 27, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 27), align 1, !dbg !1045
    #dbg_value(i64 28, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 28), align 4, !dbg !1046
    #dbg_value(i64 29, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 29), align 1, !dbg !1047
    #dbg_value(i64 30, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 30), align 2, !dbg !1048
    #dbg_value(i64 31, !302, !DIExpression(), !1016)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 31), align 1, !dbg !1049
    #dbg_value(i64 32, !302, !DIExpression(), !1016)
    #dbg_value(i32 %7, !343, !DIExpression(), !1050)
    #dbg_value(i32 0, !344, !DIExpression(), !1050)
    #dbg_value(i32 32, !345, !DIExpression(), !1050)
    #dbg_value(i32 0, !346, !DIExpression(), !1050)
  br label %14, !dbg !1052

14:                                               ; preds = %14, %1
  %15 = phi i32 [ %30, %14 ], [ 0, %1 ]
    #dbg_value(i32 %15, !346, !DIExpression(), !1050)
    #dbg_value(!DIArgList(i32 %7, i32 %15), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1053)
    #dbg_value(i32 %15, !350, !DIExpression(), !1053)
  %16 = shl nuw i32 1, %15, !dbg !1054
  %17 = and i32 %16, %7, !dbg !1054
  %18 = icmp eq i32 %17, 0, !dbg !1054
  %19 = and i32 %15, 7, !dbg !1055
  %20 = shl nuw nsw i32 1, %19, !dbg !1055
  %21 = lshr i32 %15, 3, !dbg !1055
  %22 = zext nneg i32 %21 to i64, !dbg !1055
  %23 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %22, !dbg !1055
  %24 = load i8, ptr %23, align 1, !dbg !1055
  %25 = trunc nuw i32 %20 to i8, !dbg !1055
  %26 = xor i8 %25, -1, !dbg !1056
  %27 = and i8 %24, %26, !dbg !1056
  %28 = or i8 %24, %25, !dbg !1056
  %29 = select i1 %18, i8 %27, i8 %28, !dbg !1056
  store i8 %29, ptr %23, align 1, !dbg !1055
  %30 = add nuw nsw i32 %15, 1, !dbg !1057
    #dbg_value(i32 %30, !346, !DIExpression(), !1050)
  %31 = icmp eq i32 %30, 32, !dbg !1058
  br i1 %31, label %32, label %14, !dbg !1059, !llvm.loop !1060

32:                                               ; preds = %14
  %33 = load i32, ptr %0, align 4, !dbg !1063
    #dbg_value(i32 %33, !343, !DIExpression(), !1064)
    #dbg_value(i32 32, !344, !DIExpression(), !1064)
    #dbg_value(i32 8, !345, !DIExpression(), !1064)
    #dbg_value(i32 0, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 0, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %34 = trunc i32 %33 to i8, !dbg !1067
  %35 = and i8 %34, 1, !dbg !1067
    #dbg_value(i32 1, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 1, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %36 = trunc i32 %33 to i8, !dbg !1068
  %37 = and i8 %36, 2, !dbg !1068
  %38 = or disjoint i8 %35, %37, !dbg !1068
    #dbg_value(i32 2, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 2, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %39 = trunc i32 %33 to i8, !dbg !1069
  %40 = and i8 %39, 4, !dbg !1069
  %41 = or disjoint i8 %38, %40, !dbg !1069
    #dbg_value(i32 3, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 3, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %42 = trunc i32 %33 to i8, !dbg !1070
  %43 = and i8 %42, 8, !dbg !1070
  %44 = or disjoint i8 %41, %43, !dbg !1070
    #dbg_value(i32 4, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 4, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %45 = trunc i32 %33 to i8, !dbg !1071
  %46 = and i8 %45, 16, !dbg !1071
    #dbg_value(i32 5, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 5, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %47 = trunc i32 %33 to i8, !dbg !1072
  %48 = and i8 %47, 32, !dbg !1072
    #dbg_value(i32 6, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 6, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %49 = trunc i32 %33 to i8, !dbg !1073
  %50 = and i8 %49, 64, !dbg !1073
    #dbg_value(i32 7, !346, !DIExpression(), !1064)
    #dbg_value(!DIArgList(i32 %33, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1066)
    #dbg_value(i32 7, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1066)
  %51 = or disjoint i8 %44, %46, !dbg !1074
  %52 = or disjoint i8 %51, %48, !dbg !1074
  %53 = or i8 %52, %50, !dbg !1074
  %54 = trunc i32 %33 to i8, !dbg !1074
  %55 = and i8 %54, -128, !dbg !1074
  %56 = or disjoint i8 %53, %55, !dbg !1074
  store i8 %56, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1075
    #dbg_value(i32 8, !346, !DIExpression(), !1064)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 0, !994, !DIExpression(), !996)
  br label %58, !dbg !1076

58:                                               ; preds = %32, %58
  %59 = phi i64 [ 0, %32 ], [ %211, %58 ]
    #dbg_value(i64 %59, !994, !DIExpression(), !996)
  %60 = getelementptr inbounds nuw i32, ptr %57, i64 %59, !dbg !1077
  %61 = load i32, ptr %60, align 4, !dbg !1077
  %62 = mul nuw nsw i64 %59, 10, !dbg !1080
    #dbg_value(i32 %61, !343, !DIExpression(), !1081)
    #dbg_value(i64 %62, !344, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !1081)
    #dbg_value(i32 10, !345, !DIExpression(), !1081)
    #dbg_value(i32 0, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !1083)
  %63 = and i32 %61, 1, !dbg !1084
  %64 = icmp eq i32 %63, 0, !dbg !1084
  %65 = trunc i64 %62 to i8, !dbg !1085
  %66 = add nuw i64 %62, 40, !dbg !1085
  %67 = and i8 %65, 6, !dbg !1085
  %68 = shl nuw nsw i8 1, %67, !dbg !1085
  %69 = lshr i64 %66, 3, !dbg !1085
  %70 = and i64 %69, 536870911, !dbg !1085
  %71 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %70, !dbg !1085
  %72 = load i8, ptr %71, align 1, !dbg !1085
  %73 = xor i8 %68, -1, !dbg !1086
  %74 = and i8 %72, %73, !dbg !1086
  %75 = or i8 %72, %68, !dbg !1086
  %76 = select i1 %64, i8 %74, i8 %75, !dbg !1086
  store i8 %76, ptr %71, align 1, !dbg !1085
    #dbg_value(i32 1, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 41, DW_OP_stack_value), !1083)
  %77 = and i32 %61, 2, !dbg !1087
  %78 = icmp eq i32 %77, 0, !dbg !1087
  %79 = trunc i64 %62 to i32, !dbg !1085
  %80 = add i32 %79, 41, !dbg !1085
  %81 = and i32 %80, 7, !dbg !1085
  %82 = shl nuw nsw i32 1, %81, !dbg !1085
  %83 = lshr i32 %80, 3, !dbg !1085
  %84 = zext nneg i32 %83 to i64, !dbg !1085
  %85 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %84, !dbg !1085
  %86 = load i8, ptr %85, align 1, !dbg !1085
  %87 = trunc nuw i32 %82 to i8, !dbg !1085
  %88 = xor i8 %87, -1, !dbg !1088
  %89 = and i8 %86, %88, !dbg !1088
  %90 = or i8 %86, %87, !dbg !1088
  %91 = select i1 %78, i8 %89, i8 %90, !dbg !1088
  store i8 %91, ptr %85, align 1, !dbg !1085
    #dbg_value(i32 2, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 42, DW_OP_stack_value), !1083)
  %92 = and i32 %61, 4, !dbg !1089
  %93 = icmp eq i32 %92, 0, !dbg !1089
  %94 = trunc i64 %62 to i32, !dbg !1085
  %95 = add i32 %94, 42, !dbg !1085
  %96 = and i32 %95, 6, !dbg !1085
  %97 = shl nuw nsw i32 1, %96, !dbg !1085
  %98 = lshr i32 %95, 3, !dbg !1085
  %99 = zext nneg i32 %98 to i64, !dbg !1085
  %100 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %99, !dbg !1085
  %101 = load i8, ptr %100, align 1, !dbg !1085
  %102 = trunc nuw nsw i32 %97 to i8, !dbg !1085
  %103 = xor i8 %102, -1, !dbg !1090
  %104 = and i8 %101, %103, !dbg !1090
  %105 = or i8 %101, %102, !dbg !1090
  %106 = select i1 %93, i8 %104, i8 %105, !dbg !1090
  store i8 %106, ptr %100, align 1, !dbg !1085
    #dbg_value(i32 3, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 43, DW_OP_stack_value), !1083)
  %107 = and i32 %61, 8, !dbg !1091
  %108 = icmp eq i32 %107, 0, !dbg !1091
  %109 = trunc i64 %62 to i32, !dbg !1085
  %110 = add i32 %109, 43, !dbg !1085
  %111 = and i32 %110, 7, !dbg !1085
  %112 = shl nuw nsw i32 1, %111, !dbg !1085
  %113 = lshr i32 %110, 3, !dbg !1085
  %114 = zext nneg i32 %113 to i64, !dbg !1085
  %115 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %114, !dbg !1085
  %116 = load i8, ptr %115, align 1, !dbg !1085
  %117 = trunc nuw i32 %112 to i8, !dbg !1085
  %118 = xor i8 %117, -1, !dbg !1092
  %119 = and i8 %116, %118, !dbg !1092
  %120 = or i8 %116, %117, !dbg !1092
  %121 = select i1 %108, i8 %119, i8 %120, !dbg !1092
  store i8 %121, ptr %115, align 1, !dbg !1085
    #dbg_value(i32 4, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 44, DW_OP_stack_value), !1083)
  %122 = and i32 %61, 16, !dbg !1093
  %123 = icmp eq i32 %122, 0, !dbg !1093
  %124 = trunc i64 %62 to i32, !dbg !1085
  %125 = add i32 %124, 44, !dbg !1085
  %126 = and i32 %125, 6, !dbg !1085
  %127 = shl nuw nsw i32 1, %126, !dbg !1085
  %128 = lshr i32 %125, 3, !dbg !1085
  %129 = zext nneg i32 %128 to i64, !dbg !1085
  %130 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %129, !dbg !1085
  %131 = load i8, ptr %130, align 1, !dbg !1085
  %132 = trunc nuw nsw i32 %127 to i8, !dbg !1085
  %133 = xor i8 %132, -1, !dbg !1094
  %134 = and i8 %131, %133, !dbg !1094
  %135 = or i8 %131, %132, !dbg !1094
  %136 = select i1 %123, i8 %134, i8 %135, !dbg !1094
  store i8 %136, ptr %130, align 1, !dbg !1085
    #dbg_value(i32 5, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 45, DW_OP_stack_value), !1083)
  %137 = and i32 %61, 32, !dbg !1095
  %138 = icmp eq i32 %137, 0, !dbg !1095
  %139 = trunc i64 %62 to i32, !dbg !1085
  %140 = add i32 %139, 45, !dbg !1085
  %141 = and i32 %140, 7, !dbg !1085
  %142 = shl nuw nsw i32 1, %141, !dbg !1085
  %143 = lshr i32 %140, 3, !dbg !1085
  %144 = zext nneg i32 %143 to i64, !dbg !1085
  %145 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %144, !dbg !1085
  %146 = load i8, ptr %145, align 1, !dbg !1085
  %147 = trunc nuw i32 %142 to i8, !dbg !1085
  %148 = xor i8 %147, -1, !dbg !1096
  %149 = and i8 %146, %148, !dbg !1096
  %150 = or i8 %146, %147, !dbg !1096
  %151 = select i1 %138, i8 %149, i8 %150, !dbg !1096
  store i8 %151, ptr %145, align 1, !dbg !1085
    #dbg_value(i32 6, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 46, DW_OP_stack_value), !1083)
  %152 = and i32 %61, 64, !dbg !1097
  %153 = icmp eq i32 %152, 0, !dbg !1097
  %154 = trunc i64 %62 to i32, !dbg !1085
  %155 = add i32 %154, 46, !dbg !1085
  %156 = and i32 %155, 6, !dbg !1085
  %157 = shl nuw nsw i32 1, %156, !dbg !1085
  %158 = lshr i32 %155, 3, !dbg !1085
  %159 = zext nneg i32 %158 to i64, !dbg !1085
  %160 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %159, !dbg !1085
  %161 = load i8, ptr %160, align 1, !dbg !1085
  %162 = trunc nuw nsw i32 %157 to i8, !dbg !1085
  %163 = xor i8 %162, -1, !dbg !1098
  %164 = and i8 %161, %163, !dbg !1098
  %165 = or i8 %161, %162, !dbg !1098
  %166 = select i1 %153, i8 %164, i8 %165, !dbg !1098
  store i8 %166, ptr %160, align 1, !dbg !1085
    #dbg_value(i32 7, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 47, DW_OP_stack_value), !1083)
  %167 = and i32 %61, 128, !dbg !1099
  %168 = icmp eq i32 %167, 0, !dbg !1099
  %169 = trunc i64 %62 to i32, !dbg !1085
  %170 = add i32 %169, 47, !dbg !1085
  %171 = and i32 %170, 7, !dbg !1085
  %172 = shl nuw nsw i32 1, %171, !dbg !1085
  %173 = lshr i32 %170, 3, !dbg !1085
  %174 = zext nneg i32 %173 to i64, !dbg !1085
  %175 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %174, !dbg !1085
  %176 = load i8, ptr %175, align 1, !dbg !1085
  %177 = trunc nuw i32 %172 to i8, !dbg !1085
  %178 = xor i8 %177, -1, !dbg !1100
  %179 = and i8 %176, %178, !dbg !1100
  %180 = or i8 %176, %177, !dbg !1100
  %181 = select i1 %168, i8 %179, i8 %180, !dbg !1100
  store i8 %181, ptr %175, align 1, !dbg !1085
    #dbg_value(i32 8, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 8), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !1083)
  %182 = and i32 %61, 256, !dbg !1101
  %183 = icmp eq i32 %182, 0, !dbg !1101
  %184 = trunc i64 %62 to i8, !dbg !1085
  %185 = add nuw i64 %62, 48, !dbg !1085
  %186 = and i8 %184, 6, !dbg !1085
  %187 = shl nuw nsw i8 1, %186, !dbg !1085
  %188 = lshr i64 %185, 3, !dbg !1085
  %189 = and i64 %188, 536870911, !dbg !1085
  %190 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %189, !dbg !1085
  %191 = load i8, ptr %190, align 1, !dbg !1085
  %192 = xor i8 %187, -1, !dbg !1102
  %193 = and i8 %191, %192, !dbg !1102
  %194 = or i8 %191, %187, !dbg !1102
  %195 = select i1 %183, i8 %193, i8 %194, !dbg !1102
  store i8 %195, ptr %190, align 1, !dbg !1085
    #dbg_value(i32 9, !346, !DIExpression(), !1081)
    #dbg_value(!DIArgList(i32 %61, i32 9), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1083)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 49, DW_OP_stack_value), !1083)
  %196 = and i32 %61, 512, !dbg !1103
  %197 = icmp eq i32 %196, 0, !dbg !1103
  %198 = trunc i64 %62 to i32, !dbg !1085
  %199 = add i32 %198, 49, !dbg !1085
  %200 = and i32 %199, 7, !dbg !1085
  %201 = shl nuw nsw i32 1, %200, !dbg !1085
  %202 = lshr i32 %199, 3, !dbg !1085
  %203 = zext nneg i32 %202 to i64, !dbg !1085
  %204 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %203, !dbg !1085
  %205 = load i8, ptr %204, align 1, !dbg !1085
  %206 = trunc nuw i32 %201 to i8, !dbg !1085
  %207 = xor i8 %206, -1, !dbg !1104
  %208 = and i8 %205, %207, !dbg !1104
  %209 = or i8 %205, %206, !dbg !1104
  %210 = select i1 %197, i8 %208, i8 %209, !dbg !1104
  store i8 %210, ptr %204, align 1, !dbg !1085
    #dbg_value(i32 10, !346, !DIExpression(), !1081)
  %211 = add nuw nsw i64 %59, 1, !dbg !1105
    #dbg_value(i64 %211, !994, !DIExpression(), !996)
  %212 = icmp eq i64 %211, 7, !dbg !1106
  br i1 %212, label %213, label %58, !dbg !1107, !llvm.loop !1108

213:                                              ; preds = %58
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1111
  %215 = load i32, ptr %214, align 4, !dbg !1111
    #dbg_value(i32 %215, !343, !DIExpression(), !1112)
    #dbg_value(i32 110, !344, !DIExpression(), !1112)
    #dbg_value(i32 3, !345, !DIExpression(), !1112)
    #dbg_value(i32 0, !346, !DIExpression(), !1112)
    #dbg_value(!DIArgList(i32 %215, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1114)
    #dbg_value(i32 110, !350, !DIExpression(), !1114)
  %216 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !1115
  %217 = and i8 %216, 63, !dbg !1116
  %218 = trunc i32 %215 to i8, !dbg !1116
  %219 = shl i8 %218, 6, !dbg !1116
    #dbg_value(i32 1, !346, !DIExpression(), !1112)
    #dbg_value(!DIArgList(i32 %215, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1114)
    #dbg_value(i32 111, !350, !DIExpression(), !1114)
  %220 = and i8 %219, 64, !dbg !1117
  %221 = or disjoint i8 %217, %220, !dbg !1117
  %222 = trunc i32 %215 to i8, !dbg !1117
  %223 = shl i8 %222, 6, !dbg !1117
  %224 = and i8 %223, -128, !dbg !1117
  %225 = or disjoint i8 %221, %224, !dbg !1117
  store i8 %225, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !1115
    #dbg_value(i32 2, !346, !DIExpression(), !1112)
    #dbg_value(!DIArgList(i32 %215, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1114)
    #dbg_value(i32 112, !350, !DIExpression(), !1114)
  %226 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1115
  %227 = and i8 %226, -128, !dbg !1118
  %228 = trunc i32 %215 to i8, !dbg !1118
  %229 = lshr i8 %228, 2, !dbg !1118
  %230 = and i8 %229, 1, !dbg !1118
  %231 = or disjoint i8 %227, %230, !dbg !1118
    #dbg_value(i32 3, !346, !DIExpression(), !1112)
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1119
  %233 = load i32, ptr %232, align 4, !dbg !1119
    #dbg_value(i32 %233, !343, !DIExpression(), !1120)
    #dbg_value(i32 113, !344, !DIExpression(), !1120)
    #dbg_value(i32 1, !345, !DIExpression(), !1120)
    #dbg_value(i32 0, !346, !DIExpression(), !1120)
    #dbg_value(!DIArgList(i32 %233, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1122)
    #dbg_value(i32 113, !350, !DIExpression(), !1122)
  %234 = trunc i32 %233 to i8, !dbg !1123
  %235 = shl i8 %234, 1, !dbg !1123
  %236 = and i8 %235, 2, !dbg !1123
  %237 = or disjoint i8 %231, %236, !dbg !1123
    #dbg_value(i32 1, !346, !DIExpression(), !1120)
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1124
  %239 = load i32, ptr %238, align 4, !dbg !1124
    #dbg_value(i32 %239, !343, !DIExpression(), !1125)
    #dbg_value(i32 114, !344, !DIExpression(), !1125)
    #dbg_value(i32 4, !345, !DIExpression(), !1125)
    #dbg_value(i32 0, !346, !DIExpression(), !1125)
    #dbg_value(!DIArgList(i32 %239, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1127)
    #dbg_value(i32 114, !350, !DIExpression(), !1127)
  %240 = trunc i32 %239 to i8, !dbg !1128
  %241 = shl i8 %240, 2, !dbg !1128
  %242 = and i8 %241, 4, !dbg !1128
  %243 = or disjoint i8 %237, %242, !dbg !1128
    #dbg_value(i32 1, !346, !DIExpression(), !1125)
    #dbg_value(!DIArgList(i32 %239, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1127)
    #dbg_value(i32 115, !350, !DIExpression(), !1127)
  %244 = trunc i32 %239 to i8, !dbg !1129
  %245 = shl i8 %244, 2, !dbg !1129
  %246 = and i8 %245, 8, !dbg !1129
  %247 = or disjoint i8 %243, %246, !dbg !1129
    #dbg_value(i32 2, !346, !DIExpression(), !1125)
    #dbg_value(!DIArgList(i32 %239, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1127)
    #dbg_value(i32 116, !350, !DIExpression(), !1127)
  %248 = trunc i32 %239 to i8, !dbg !1130
  %249 = shl i8 %248, 2, !dbg !1130
  %250 = and i8 %249, 16, !dbg !1130
    #dbg_value(i32 3, !346, !DIExpression(), !1125)
    #dbg_value(!DIArgList(i32 %239, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1127)
    #dbg_value(i32 117, !350, !DIExpression(), !1127)
  %251 = trunc i32 %239 to i8, !dbg !1131
  %252 = shl i8 %251, 2, !dbg !1131
  %253 = and i8 %252, 32, !dbg !1131
    #dbg_value(i32 4, !346, !DIExpression(), !1125)
  %254 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1132
  %255 = load i32, ptr %254, align 4, !dbg !1132
    #dbg_value(i32 %255, !343, !DIExpression(), !1133)
    #dbg_value(i32 118, !344, !DIExpression(), !1133)
    #dbg_value(i32 1, !345, !DIExpression(), !1133)
    #dbg_value(i32 0, !346, !DIExpression(), !1133)
    #dbg_value(!DIArgList(i32 %255, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1135)
    #dbg_value(i32 118, !350, !DIExpression(), !1135)
  %256 = or disjoint i8 %247, %250, !dbg !1136
  %257 = or i8 %256, %253, !dbg !1136
  %258 = trunc i32 %255 to i8, !dbg !1136
  %259 = shl i8 %258, 6, !dbg !1136
  %260 = and i8 %259, 64, !dbg !1136
  %261 = or disjoint i8 %257, %260, !dbg !1136
  store i8 %261, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1137
    #dbg_value(i32 1, !346, !DIExpression(), !1133)
  br label %320, !dbg !1138

262:                                              ; preds = %320
    #dbg_value(i32 0, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 119, !350, !DIExpression(), !1141)
  %263 = and i8 %261, 127, !dbg !1142
  %264 = trunc i32 %337 to i8, !dbg !1142
  %265 = shl i8 %264, 7, !dbg !1142
  %266 = or disjoint i8 %263, %265, !dbg !1142
  store i8 %266, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1143
    #dbg_value(i32 1, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 120, !350, !DIExpression(), !1141)
  %267 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !1143
  %268 = and i8 %267, -128, !dbg !1144
  %269 = trunc i32 %337 to i8, !dbg !1144
  %270 = lshr i8 %269, 1, !dbg !1144
  %271 = and i8 %270, 1, !dbg !1144
  %272 = or disjoint i8 %268, %271, !dbg !1144
    #dbg_value(i32 2, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 121, !350, !DIExpression(), !1141)
  %273 = trunc i32 %337 to i8, !dbg !1145
  %274 = lshr i8 %273, 1, !dbg !1145
  %275 = and i8 %274, 2, !dbg !1145
  %276 = or disjoint i8 %272, %275, !dbg !1145
    #dbg_value(i32 3, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 122, !350, !DIExpression(), !1141)
  %277 = trunc i32 %337 to i8, !dbg !1146
  %278 = lshr i8 %277, 1, !dbg !1146
  %279 = and i8 %278, 4, !dbg !1146
  %280 = or disjoint i8 %276, %279, !dbg !1146
    #dbg_value(i32 4, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 123, !350, !DIExpression(), !1141)
  %281 = trunc i32 %337 to i8, !dbg !1147
  %282 = lshr i8 %281, 1, !dbg !1147
  %283 = and i8 %282, 8, !dbg !1147
  %284 = or disjoint i8 %280, %283, !dbg !1147
    #dbg_value(i32 5, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 124, !350, !DIExpression(), !1141)
  %285 = trunc i32 %337 to i8, !dbg !1148
  %286 = lshr i8 %285, 1, !dbg !1148
  %287 = and i8 %286, 16, !dbg !1148
    #dbg_value(i32 6, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 125, !350, !DIExpression(), !1141)
  %288 = trunc i32 %337 to i8, !dbg !1149
  %289 = lshr i8 %288, 1, !dbg !1149
  %290 = and i8 %289, 32, !dbg !1149
    #dbg_value(i32 7, !346, !DIExpression(), !1139)
    #dbg_value(!DIArgList(i32 %337, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1141)
    #dbg_value(i32 126, !350, !DIExpression(), !1141)
  %291 = or disjoint i8 %284, %287, !dbg !1150
  %292 = or i8 %291, %290, !dbg !1150
  %293 = trunc i32 %337 to i8, !dbg !1150
  %294 = lshr i8 %293, 1, !dbg !1150
  %295 = and i8 %294, 64, !dbg !1150
  %296 = or disjoint i8 %292, %295, !dbg !1150
  store i8 %296, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !1143
    #dbg_value(i32 8, !346, !DIExpression(), !1139)
    #dbg_value(i64 0, !989, !DIExpression(), !996)
  %297 = load i8, ptr @gOldPassBits, align 16, !dbg !1151
  %298 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1154
  %299 = xor i8 %298, %297, !dbg !1155
  store i8 %299, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 16), align 16, !dbg !1156
    #dbg_value(i64 1, !989, !DIExpression(), !996)
  %300 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !1151
  %301 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !1154
  %302 = xor i8 %301, %300, !dbg !1157
  store i8 %302, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 17), align 1, !dbg !1158
    #dbg_value(i64 2, !989, !DIExpression(), !996)
  %303 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !1151
  %304 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !1154
  %305 = xor i8 %304, %303, !dbg !1159
  store i8 %305, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 18), align 2, !dbg !1160
    #dbg_value(i64 3, !989, !DIExpression(), !996)
  %306 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !1151
  %307 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !1154
  %308 = xor i8 %307, %306, !dbg !1161
  store i8 %308, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 19), align 1, !dbg !1162
    #dbg_value(i64 4, !989, !DIExpression(), !996)
  %309 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1151
  %310 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !1154
  %311 = xor i8 %310, %309, !dbg !1163
  store i8 %311, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 20), align 4, !dbg !1164
    #dbg_value(i64 5, !989, !DIExpression(), !996)
  %312 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !1151
  %313 = xor i8 %225, %312, !dbg !1165
  store i8 %313, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 21), align 1, !dbg !1166
    #dbg_value(i64 6, !989, !DIExpression(), !996)
  %314 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !1151
  %315 = xor i8 %266, %314, !dbg !1167
  store i8 %315, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 22), align 2, !dbg !1168
    #dbg_value(i64 7, !989, !DIExpression(), !996)
  %316 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !1151
  %317 = xor i8 %296, %316, !dbg !1169
  store i8 %317, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 23), align 1, !dbg !1170
    #dbg_value(i64 8, !989, !DIExpression(), !996)
  %318 = load i32, ptr @gOldPassMtIndex, align 4
    #dbg_value(i32 4, !989, !DIExpression(), !996)
  %319 = sext i32 %318 to i64, !dbg !1171
  br label %340, !dbg !1171

320:                                              ; preds = %320, %213
  %321 = phi i32 [ 0, %213 ], [ %338, %320 ]
  %322 = phi i32 [ 0, %213 ], [ %337, %320 ]
    #dbg_value(i32 %321, !989, !DIExpression(), !996)
    #dbg_value(i32 %322, !990, !DIExpression(), !996)
    #dbg_value(i32 %321, !371, !DIExpression(), !1172)
  %323 = lshr i32 %321, 3, !dbg !1176
  %324 = zext nneg i32 %323 to i64, !dbg !1177
  %325 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %324, !dbg !1177
  %326 = load i8, ptr %325, align 1, !dbg !1177
  %327 = zext i8 %326 to i32, !dbg !1177
  %328 = and i32 %321, 6, !dbg !1178
  %329 = lshr i32 %327, %328, !dbg !1178
  %330 = and i32 %329, 1, !dbg !1179
  %331 = add nuw nsw i32 %330, %322, !dbg !1180
    #dbg_value(i32 %331, !990, !DIExpression(), !996)
    #dbg_value(i32 %321, !989, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !996)
    #dbg_value(i32 %321, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1172)
  %332 = zext i8 %326 to i32, !dbg !1177
  %333 = and i32 %321, 6, !dbg !1178
  %334 = or disjoint i32 %333, 1, !dbg !1178
  %335 = lshr i32 %332, %334, !dbg !1178
  %336 = and i32 %335, 1, !dbg !1181
  %337 = add nuw nsw i32 %336, %331, !dbg !1182
    #dbg_value(i32 %337, !990, !DIExpression(), !996)
  %338 = add nuw nsw i32 %321, 2, !dbg !1183
    #dbg_value(i32 %338, !989, !DIExpression(), !996)
  %339 = icmp eq i32 %338, 128, !dbg !1184
  br i1 %339, label %262, label %320, !dbg !1185, !llvm.loop !1186

340:                                              ; preds = %262, %340
  %341 = phi i64 [ %319, %262 ], [ %343, %340 ]
  %342 = phi i64 [ 4, %262 ], [ %360, %340 ]
    #dbg_value(i64 %342, !989, !DIExpression(), !996)
  %343 = add nsw i64 %341, 1, !dbg !1188
  %344 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %341, !dbg !1192
  %345 = load i32, ptr %344, align 4, !dbg !1193
    #dbg_value(i32 %345, !280, !DIExpression(), !1194)
  %346 = lshr i32 %345, 11, !dbg !1195
  %347 = xor i32 %346, %345, !dbg !1196
    #dbg_value(i32 %347, !280, !DIExpression(), !1194)
  %348 = shl i32 %347, 7, !dbg !1197
  %349 = and i32 %348, -1658038656, !dbg !1198
  %350 = xor i32 %349, %347, !dbg !1199
    #dbg_value(i32 %350, !280, !DIExpression(), !1194)
  %351 = shl i32 %350, 15, !dbg !1200
  %352 = and i32 %351, 63176704, !dbg !1201
  %353 = xor i32 %352, %350, !dbg !1202
    #dbg_value(!DIArgList(i32 %351, i32 %350), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1194)
  %354 = lshr i32 %353, 18, !dbg !1203
  %355 = xor i32 %354, %350, !dbg !1204
    #dbg_value(!DIArgList(i32 %353, i32 %350), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1194)
  %356 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %342, !dbg !1205
  %357 = load i8, ptr %356, align 1, !dbg !1206
  %358 = trunc i32 %355 to i8, !dbg !1207
  %359 = xor i8 %357, %358, !dbg !1207
  store i8 %359, ptr %356, align 1, !dbg !1208
  %360 = add nuw nsw i64 %342, 1, !dbg !1209
    #dbg_value(i64 %360, !989, !DIExpression(), !996)
  %361 = icmp eq i64 %360, 24, !dbg !1210
  br i1 %361, label %362, label %340, !dbg !1211, !llvm.loop !1212

362:                                              ; preds = %340
  %363 = trunc nsw i64 %343 to i32, !dbg !1215
  store i32 %363, ptr @gOldPassMtIndex, align 4, !dbg !1215
  tail call void @OldPass_BitsToText(i32 noundef 192) #12, !dbg !1216
  ret i32 1, !dbg !1217
}

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local i32 @Port_Rand() local_unnamed_addr #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @OldPass_EncodeShort(ptr noundef captures(none) %0) local_unnamed_addr #8 !dbg !1221 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !1232
    #dbg_value(ptr %0, !1225, !DIExpression(), !1233)
  %3 = tail call i32 @Port_Rand() #11, !dbg !1234
    #dbg_value(i32 %3, !1229, !DIExpression(), !1233)
  %4 = tail call i32 @Port_Rand() #11, !dbg !1235
    #dbg_value(i32 %4, !1230, !DIExpression(), !1233)
  %5 = shl i32 %3, 16, !dbg !1236
  %6 = and i32 %4, 65535, !dbg !1237
  %7 = or disjoint i32 %6, %5, !dbg !1238
    #dbg_value(i32 %7, !1228, !DIExpression(), !1233)
    #dbg_assign(i1 poison, !576, !DIExpression(), !1232, ptr %2, !DIExpression(), !1239)
    #dbg_value(i32 %7, !579, !DIExpression(), !1239)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1241
  store i32 %7, ptr %2, align 16, !dbg !1242, !DIAssignID !1243
    #dbg_assign(i32 %7, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1243, ptr %2, !DIExpression(), !1239)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1244
  %9 = shl i32 %7, 1, !dbg !1245
  store i32 %9, ptr %8, align 4, !dbg !1242, !DIAssignID !1246
    #dbg_assign(i32 %9, !576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1246, ptr %8, !DIExpression(), !1239)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1244
  %11 = mul i32 %7, 3, !dbg !1247
  store i32 %11, ptr %10, align 8, !dbg !1242, !DIAssignID !1248
    #dbg_assign(i32 %11, !576, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1248, ptr %10, !DIExpression(), !1239)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1244
  %13 = shl i32 %7, 2, !dbg !1249
  store i32 %13, ptr %12, align 4, !dbg !1242, !DIAssignID !1250
    #dbg_assign(i32 %13, !576, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1250, ptr %12, !DIExpression(), !1239)
  call void @OldPass_MtSeedByArray(ptr noundef nonnull %2, i32 noundef 4) #12, !dbg !1251
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1252
    #dbg_value(i64 0, !302, !DIExpression(), !1253)
  store i8 0, ptr @gOldPassBits, align 16, !dbg !1255
    #dbg_value(i64 1, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !1256
    #dbg_value(i64 2, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !1257
    #dbg_value(i64 3, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !1258
    #dbg_value(i64 4, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1259
    #dbg_value(i64 5, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !1260
    #dbg_value(i64 6, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !1261
    #dbg_value(i64 7, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !1262
    #dbg_value(i64 8, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1263
    #dbg_value(i64 9, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !1264
    #dbg_value(i64 10, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !1265
    #dbg_value(i64 11, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !1266
    #dbg_value(i64 12, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !1267
    #dbg_value(i64 13, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !1268
    #dbg_value(i64 14, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1269
    #dbg_value(i64 15, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 15), align 1, !dbg !1270
    #dbg_value(i64 16, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 16), align 16, !dbg !1271
    #dbg_value(i64 17, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 17), align 1, !dbg !1272
    #dbg_value(i64 18, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 18), align 2, !dbg !1273
    #dbg_value(i64 19, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 19), align 1, !dbg !1274
    #dbg_value(i64 20, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 20), align 4, !dbg !1275
    #dbg_value(i64 21, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 21), align 1, !dbg !1276
    #dbg_value(i64 22, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 22), align 2, !dbg !1277
    #dbg_value(i64 23, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 23), align 1, !dbg !1278
    #dbg_value(i64 24, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 24), align 8, !dbg !1279
    #dbg_value(i64 25, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 25), align 1, !dbg !1280
    #dbg_value(i64 26, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 26), align 2, !dbg !1281
    #dbg_value(i64 27, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 27), align 1, !dbg !1282
    #dbg_value(i64 28, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 28), align 4, !dbg !1283
    #dbg_value(i64 29, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 29), align 1, !dbg !1284
    #dbg_value(i64 30, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 30), align 2, !dbg !1285
    #dbg_value(i64 31, !302, !DIExpression(), !1253)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 31), align 1, !dbg !1286
    #dbg_value(i64 32, !302, !DIExpression(), !1253)
    #dbg_value(i32 %7, !343, !DIExpression(), !1287)
    #dbg_value(i32 0, !344, !DIExpression(), !1287)
    #dbg_value(i32 32, !345, !DIExpression(), !1287)
    #dbg_value(i32 0, !346, !DIExpression(), !1287)
  br label %14, !dbg !1289

14:                                               ; preds = %14, %1
  %15 = phi i32 [ %30, %14 ], [ 0, %1 ]
    #dbg_value(i32 %15, !346, !DIExpression(), !1287)
    #dbg_value(!DIArgList(i32 %7, i32 %15), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1290)
    #dbg_value(i32 %15, !350, !DIExpression(), !1290)
  %16 = shl nuw i32 1, %15, !dbg !1291
  %17 = and i32 %16, %7, !dbg !1291
  %18 = icmp eq i32 %17, 0, !dbg !1291
  %19 = and i32 %15, 7, !dbg !1292
  %20 = shl nuw nsw i32 1, %19, !dbg !1292
  %21 = lshr i32 %15, 3, !dbg !1292
  %22 = zext nneg i32 %21 to i64, !dbg !1292
  %23 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %22, !dbg !1292
  %24 = load i8, ptr %23, align 1, !dbg !1292
  %25 = trunc nuw i32 %20 to i8, !dbg !1292
  %26 = xor i8 %25, -1, !dbg !1293
  %27 = and i8 %24, %26, !dbg !1293
  %28 = or i8 %24, %25, !dbg !1293
  %29 = select i1 %18, i8 %27, i8 %28, !dbg !1293
  store i8 %29, ptr %23, align 1, !dbg !1292
  %30 = add nuw nsw i32 %15, 1, !dbg !1294
    #dbg_value(i32 %30, !346, !DIExpression(), !1287)
  %31 = icmp eq i32 %30, 32, !dbg !1295
  br i1 %31, label %32, label %14, !dbg !1296, !llvm.loop !1297

32:                                               ; preds = %14
  %33 = load i32, ptr %0, align 4, !dbg !1300
    #dbg_value(i32 %33, !343, !DIExpression(), !1301)
    #dbg_value(i32 32, !344, !DIExpression(), !1301)
    #dbg_value(i32 8, !345, !DIExpression(), !1301)
    #dbg_value(i32 0, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 0, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %34 = trunc i32 %33 to i8, !dbg !1304
  %35 = and i8 %34, 1, !dbg !1304
    #dbg_value(i32 1, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 1, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %36 = trunc i32 %33 to i8, !dbg !1305
  %37 = and i8 %36, 2, !dbg !1305
  %38 = or disjoint i8 %35, %37, !dbg !1305
    #dbg_value(i32 2, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 2, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %39 = trunc i32 %33 to i8, !dbg !1306
  %40 = and i8 %39, 4, !dbg !1306
  %41 = or disjoint i8 %38, %40, !dbg !1306
    #dbg_value(i32 3, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 3, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %42 = trunc i32 %33 to i8, !dbg !1307
  %43 = and i8 %42, 8, !dbg !1307
  %44 = or disjoint i8 %41, %43, !dbg !1307
    #dbg_value(i32 4, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 4, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %45 = trunc i32 %33 to i8, !dbg !1308
  %46 = and i8 %45, 16, !dbg !1308
    #dbg_value(i32 5, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 5, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %47 = trunc i32 %33 to i8, !dbg !1309
  %48 = and i8 %47, 32, !dbg !1309
    #dbg_value(i32 6, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 6, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %49 = trunc i32 %33 to i8, !dbg !1310
  %50 = and i8 %49, 64, !dbg !1310
    #dbg_value(i32 7, !346, !DIExpression(), !1301)
    #dbg_value(!DIArgList(i32 %33, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1303)
    #dbg_value(i32 7, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1303)
  %51 = or disjoint i8 %44, %46, !dbg !1311
  %52 = or disjoint i8 %51, %48, !dbg !1311
  %53 = or i8 %52, %50, !dbg !1311
  %54 = trunc i32 %33 to i8, !dbg !1311
  %55 = and i8 %54, -128, !dbg !1311
  %56 = or disjoint i8 %53, %55, !dbg !1311
  store i8 %56, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1312
    #dbg_value(i32 8, !346, !DIExpression(), !1301)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1313
  %58 = load i32, ptr %57, align 4, !dbg !1313
  %59 = icmp sgt i32 %58, 104857500, !dbg !1315
  br i1 %59, label %60, label %61, !dbg !1316

60:                                               ; preds = %32
  store i32 104857500, ptr %57, align 4, !dbg !1317
  br label %61, !dbg !1319

61:                                               ; preds = %60, %32
  %62 = phi i32 [ 104857500, %60 ], [ %58, %32 ], !dbg !1320
  %63 = sdiv i32 %62, 100, !dbg !1321
    #dbg_value(i32 %63, !343, !DIExpression(), !1322)
    #dbg_value(i32 40, !344, !DIExpression(), !1322)
    #dbg_value(i32 20, !345, !DIExpression(), !1322)
    #dbg_value(i32 0, !346, !DIExpression(), !1322)
  br label %64, !dbg !1324

64:                                               ; preds = %64, %61
  %65 = phi i32 [ %81, %64 ], [ 0, %61 ]
    #dbg_value(i32 %65, !346, !DIExpression(), !1322)
    #dbg_value(!DIArgList(i32 %63, i32 %65), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1325)
  %66 = add nuw nsw i32 %65, 40, !dbg !1326
    #dbg_value(i32 %65, !350, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !1325)
  %67 = shl nuw i32 1, %65, !dbg !1327
  %68 = and i32 %67, %63, !dbg !1327
  %69 = icmp eq i32 %68, 0, !dbg !1327
  %70 = and i32 %65, 7, !dbg !1328
  %71 = shl nuw nsw i32 1, %70, !dbg !1328
  %72 = lshr i32 %66, 3, !dbg !1328
  %73 = zext nneg i32 %72 to i64, !dbg !1328
  %74 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %73, !dbg !1328
  %75 = load i8, ptr %74, align 1, !dbg !1328
  %76 = trunc nuw i32 %71 to i8, !dbg !1328
  %77 = xor i8 %76, -1, !dbg !1329
  %78 = and i8 %75, %77, !dbg !1329
  %79 = or i8 %75, %76, !dbg !1329
  %80 = select i1 %69, i8 %78, i8 %79, !dbg !1329
  store i8 %80, ptr %74, align 1, !dbg !1328
  %81 = add nuw nsw i32 %65, 1, !dbg !1330
    #dbg_value(i32 %81, !346, !DIExpression(), !1322)
  %82 = icmp eq i32 %81, 20, !dbg !1331
  br i1 %82, label %83, label %64, !dbg !1332, !llvm.loop !1333

83:                                               ; preds = %64
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1336
  %85 = load i32, ptr %84, align 4, !dbg !1336
    #dbg_value(i32 %85, !343, !DIExpression(), !1337)
    #dbg_value(i32 60, !344, !DIExpression(), !1337)
    #dbg_value(i32 2, !345, !DIExpression(), !1337)
    #dbg_value(i32 0, !346, !DIExpression(), !1337)
    #dbg_value(!DIArgList(i32 %85, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1339)
    #dbg_value(i32 60, !350, !DIExpression(), !1339)
  %86 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !1340
  %87 = and i8 %86, 15, !dbg !1341
  %88 = trunc i32 %85 to i8, !dbg !1341
  %89 = shl i8 %88, 4, !dbg !1341
  %90 = and i8 %89, 16, !dbg !1341
  %91 = or disjoint i8 %87, %90, !dbg !1341
    #dbg_value(i32 1, !346, !DIExpression(), !1337)
    #dbg_value(!DIArgList(i32 %85, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1339)
    #dbg_value(i32 61, !350, !DIExpression(), !1339)
  %92 = trunc i32 %85 to i8, !dbg !1342
  %93 = shl i8 %92, 4, !dbg !1342
  %94 = and i8 %93, 32, !dbg !1342
  %95 = or disjoint i8 %91, %94, !dbg !1342
    #dbg_value(i32 2, !346, !DIExpression(), !1337)
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1343
  %97 = load i32, ptr %96, align 4, !dbg !1343
    #dbg_value(i32 %97, !343, !DIExpression(), !1344)
    #dbg_value(i32 62, !344, !DIExpression(), !1344)
    #dbg_value(i32 1, !345, !DIExpression(), !1344)
    #dbg_value(i32 0, !346, !DIExpression(), !1344)
    #dbg_value(!DIArgList(i32 %97, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1346)
    #dbg_value(i32 62, !350, !DIExpression(), !1346)
  %98 = trunc i32 %97 to i8, !dbg !1347
  %99 = shl i8 %98, 6, !dbg !1347
    #dbg_value(i32 1, !346, !DIExpression(), !1344)
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1348
  %101 = load i32, ptr %100, align 4, !dbg !1348
    #dbg_value(i32 %101, !343, !DIExpression(), !1349)
    #dbg_value(i32 63, !344, !DIExpression(), !1349)
    #dbg_value(i32 4, !345, !DIExpression(), !1349)
    #dbg_value(i32 0, !346, !DIExpression(), !1349)
    #dbg_value(!DIArgList(i32 %101, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1351)
    #dbg_value(i32 63, !350, !DIExpression(), !1351)
  %102 = and i8 %99, 64, !dbg !1352
  %103 = or disjoint i8 %95, %102, !dbg !1352
  %104 = trunc i32 %101 to i8, !dbg !1352
  %105 = shl i8 %104, 7, !dbg !1352
  %106 = or disjoint i8 %103, %105, !dbg !1352
  store i8 %106, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 7), align 1, !dbg !1353
    #dbg_value(i32 1, !346, !DIExpression(), !1349)
    #dbg_value(!DIArgList(i32 %101, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1351)
    #dbg_value(i32 64, !350, !DIExpression(), !1351)
  %107 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1353
  %108 = and i8 %107, -16, !dbg !1354
  %109 = trunc i32 %101 to i8, !dbg !1354
  %110 = lshr i8 %109, 1, !dbg !1354
  %111 = and i8 %110, 1, !dbg !1354
  %112 = or disjoint i8 %108, %111, !dbg !1354
    #dbg_value(i32 2, !346, !DIExpression(), !1349)
    #dbg_value(!DIArgList(i32 %101, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1351)
    #dbg_value(i32 65, !350, !DIExpression(), !1351)
  %113 = trunc i32 %101 to i8, !dbg !1355
  %114 = lshr i8 %113, 1, !dbg !1355
  %115 = and i8 %114, 2, !dbg !1355
  %116 = or disjoint i8 %112, %115, !dbg !1355
    #dbg_value(i32 3, !346, !DIExpression(), !1349)
    #dbg_value(!DIArgList(i32 %101, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1351)
    #dbg_value(i32 66, !350, !DIExpression(), !1351)
  %117 = trunc i32 %101 to i8, !dbg !1356
  %118 = lshr i8 %117, 1, !dbg !1356
  %119 = and i8 %118, 4, !dbg !1356
  %120 = or disjoint i8 %116, %119, !dbg !1356
    #dbg_value(i32 4, !346, !DIExpression(), !1349)
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1357
  %122 = load i32, ptr %121, align 4, !dbg !1357
    #dbg_value(i32 %122, !343, !DIExpression(), !1358)
    #dbg_value(i32 67, !344, !DIExpression(), !1358)
    #dbg_value(i32 1, !345, !DIExpression(), !1358)
    #dbg_value(i32 0, !346, !DIExpression(), !1358)
    #dbg_value(!DIArgList(i32 %122, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1360)
    #dbg_value(i32 67, !350, !DIExpression(), !1360)
  %123 = trunc i32 %122 to i8, !dbg !1361
  %124 = shl i8 %123, 3, !dbg !1361
  %125 = and i8 %124, 8, !dbg !1361
  %126 = or disjoint i8 %120, %125, !dbg !1361
  store i8 %126, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1362
    #dbg_value(i32 1, !346, !DIExpression(), !1358)
  br label %177, !dbg !1363

127:                                              ; preds = %177
    #dbg_value(i32 0, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 68, !350, !DIExpression(), !1366)
  %128 = and i8 %126, 15, !dbg !1367
  %129 = trunc i32 %194 to i8, !dbg !1367
  %130 = shl i8 %129, 4, !dbg !1367
  %131 = and i8 %130, 16, !dbg !1367
  %132 = or disjoint i8 %128, %131, !dbg !1367
    #dbg_value(i32 1, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 69, !350, !DIExpression(), !1366)
  %133 = trunc i32 %194 to i8, !dbg !1368
  %134 = shl i8 %133, 4, !dbg !1368
  %135 = and i8 %134, 32, !dbg !1368
  %136 = or disjoint i8 %132, %135, !dbg !1368
    #dbg_value(i32 2, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 70, !350, !DIExpression(), !1366)
  %137 = trunc i32 %194 to i8, !dbg !1369
  %138 = shl i8 %137, 4, !dbg !1369
  %139 = and i8 %138, 64, !dbg !1369
  %140 = or disjoint i8 %136, %139, !dbg !1369
    #dbg_value(i32 3, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 71, !350, !DIExpression(), !1366)
  %141 = trunc i32 %194 to i8, !dbg !1370
  %142 = shl i8 %141, 4, !dbg !1370
  %143 = and i8 %142, -128, !dbg !1370
  %144 = or disjoint i8 %140, %143, !dbg !1370
  store i8 %144, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 8), align 8, !dbg !1371
    #dbg_value(i32 4, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 72, !350, !DIExpression(), !1366)
  %145 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !1371
  %146 = and i8 %145, -16, !dbg !1372
  %147 = trunc i32 %194 to i8, !dbg !1372
  %148 = lshr i8 %147, 4, !dbg !1372
  %149 = and i8 %148, 1, !dbg !1372
  %150 = or disjoint i8 %146, %149, !dbg !1372
    #dbg_value(i32 5, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 73, !350, !DIExpression(), !1366)
  %151 = trunc i32 %194 to i8, !dbg !1373
  %152 = lshr i8 %151, 4, !dbg !1373
  %153 = and i8 %152, 2, !dbg !1373
  %154 = or disjoint i8 %150, %153, !dbg !1373
    #dbg_value(i32 6, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 74, !350, !DIExpression(), !1366)
  %155 = trunc i32 %194 to i8, !dbg !1374
  %156 = lshr i8 %155, 4, !dbg !1374
  %157 = and i8 %156, 4, !dbg !1374
  %158 = or disjoint i8 %154, %157, !dbg !1374
    #dbg_value(i32 7, !346, !DIExpression(), !1364)
    #dbg_value(!DIArgList(i32 %194, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1366)
    #dbg_value(i32 75, !350, !DIExpression(), !1366)
  %159 = trunc i32 %194 to i8, !dbg !1375
  %160 = lshr i8 %159, 4, !dbg !1375
  %161 = and i8 %160, 8, !dbg !1375
  %162 = or disjoint i8 %158, %161, !dbg !1375
  store i8 %162, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 9), align 1, !dbg !1371
    #dbg_value(i32 8, !346, !DIExpression(), !1364)
    #dbg_value(i64 0, !1226, !DIExpression(), !1233)
  %163 = load i8, ptr @gOldPassBits, align 16, !dbg !1376
  %164 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 5), align 1, !dbg !1379
  %165 = xor i8 %164, %163, !dbg !1380
  store i8 %165, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 10), align 2, !dbg !1381
    #dbg_value(i64 1, !1226, !DIExpression(), !1233)
  %166 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 1), align 1, !dbg !1376
  %167 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 6), align 2, !dbg !1379
  %168 = xor i8 %167, %166, !dbg !1382
  store i8 %168, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 11), align 1, !dbg !1383
    #dbg_value(i64 2, !1226, !DIExpression(), !1233)
  %169 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 2), align 2, !dbg !1376
  %170 = xor i8 %106, %169, !dbg !1384
  store i8 %170, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 12), align 4, !dbg !1385
    #dbg_value(i64 3, !1226, !DIExpression(), !1233)
  %171 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 3), align 1, !dbg !1376
  %172 = xor i8 %144, %171, !dbg !1386
  store i8 %172, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 13), align 1, !dbg !1387
    #dbg_value(i64 4, !1226, !DIExpression(), !1233)
  %173 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 4), align 4, !dbg !1376
  %174 = xor i8 %162, %173, !dbg !1388
  store i8 %174, ptr getelementptr inbounds nuw (i8, ptr @gOldPassBits, i64 14), align 2, !dbg !1389
    #dbg_value(i64 5, !1226, !DIExpression(), !1233)
  %175 = load i32, ptr @gOldPassMtIndex, align 4
    #dbg_value(i32 4, !1226, !DIExpression(), !1233)
  %176 = sext i32 %175 to i64, !dbg !1390
  br label %197, !dbg !1390

177:                                              ; preds = %177, %83
  %178 = phi i32 [ 0, %83 ], [ %195, %177 ]
  %179 = phi i32 [ 0, %83 ], [ %194, %177 ]
    #dbg_value(i32 %178, !1226, !DIExpression(), !1233)
    #dbg_value(i32 %179, !1227, !DIExpression(), !1233)
    #dbg_value(i32 %178, !371, !DIExpression(), !1391)
  %180 = lshr i32 %178, 3, !dbg !1395
  %181 = zext nneg i32 %180 to i64, !dbg !1396
  %182 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %181, !dbg !1396
  %183 = load i8, ptr %182, align 1, !dbg !1396
  %184 = zext i8 %183 to i32, !dbg !1396
  %185 = and i32 %178, 6, !dbg !1397
  %186 = lshr i32 %184, %185, !dbg !1397
  %187 = and i32 %186, 1, !dbg !1398
  %188 = add nuw nsw i32 %187, %179, !dbg !1399
    #dbg_value(i32 %188, !1227, !DIExpression(), !1233)
    #dbg_value(i32 %178, !1226, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1233)
    #dbg_value(i32 %178, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1391)
  %189 = zext i8 %183 to i32, !dbg !1396
  %190 = and i32 %178, 6, !dbg !1397
  %191 = or disjoint i32 %190, 1, !dbg !1397
  %192 = lshr i32 %189, %191, !dbg !1397
  %193 = and i32 %192, 1, !dbg !1400
  %194 = add nuw nsw i32 %193, %188, !dbg !1401
    #dbg_value(i32 %194, !1227, !DIExpression(), !1233)
  %195 = add nuw nsw i32 %178, 2, !dbg !1402
    #dbg_value(i32 %195, !1226, !DIExpression(), !1233)
  %196 = icmp eq i32 %195, 68, !dbg !1403
  br i1 %196, label %127, label %177, !dbg !1404, !llvm.loop !1405

197:                                              ; preds = %127, %197
  %198 = phi i64 [ %176, %127 ], [ %200, %197 ]
  %199 = phi i64 [ 4, %127 ], [ %217, %197 ]
    #dbg_value(i64 %199, !1226, !DIExpression(), !1233)
  %200 = add nsw i64 %198, 1, !dbg !1407
  %201 = getelementptr inbounds i32, ptr @gOldPassMtState, i64 %198, !dbg !1411
  %202 = load i32, ptr %201, align 4, !dbg !1412
    #dbg_value(i32 %202, !280, !DIExpression(), !1413)
  %203 = lshr i32 %202, 11, !dbg !1414
  %204 = xor i32 %203, %202, !dbg !1415
    #dbg_value(i32 %204, !280, !DIExpression(), !1413)
  %205 = shl i32 %204, 7, !dbg !1416
  %206 = and i32 %205, -1658038656, !dbg !1417
  %207 = xor i32 %206, %204, !dbg !1418
    #dbg_value(i32 %207, !280, !DIExpression(), !1413)
  %208 = shl i32 %207, 15, !dbg !1419
  %209 = and i32 %208, 63176704, !dbg !1420
  %210 = xor i32 %209, %207, !dbg !1421
    #dbg_value(!DIArgList(i32 %208, i32 %207), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1413)
  %211 = lshr i32 %210, 18, !dbg !1422
  %212 = xor i32 %211, %207, !dbg !1423
    #dbg_value(!DIArgList(i32 %210, i32 %207), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1413)
  %213 = getelementptr inbounds nuw i8, ptr @gOldPassBits, i64 %199, !dbg !1424
  %214 = load i8, ptr %213, align 1, !dbg !1425
  %215 = trunc i32 %212 to i8, !dbg !1426
  %216 = xor i8 %214, %215, !dbg !1426
  store i8 %216, ptr %213, align 1, !dbg !1427
  %217 = add nuw nsw i64 %199, 1, !dbg !1428
    #dbg_value(i64 %217, !1226, !DIExpression(), !1233)
  %218 = icmp eq i64 %217, 15, !dbg !1429
  br i1 %218, label %219, label %197, !dbg !1430, !llvm.loop !1431

219:                                              ; preds = %197
  %220 = trunc nsw i64 %200 to i32, !dbg !1434
  store i32 %220, ptr @gOldPassMtIndex, align 4, !dbg !1434
  tail call void @OldPass_BitsToText(i32 noundef 120) #12, !dbg !1435
  ret i32 1, !dbg !1436
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @OldPass_GetText() local_unnamed_addr #7 !dbg !1437 {
  ret ptr @gOldPassText, !dbg !1440
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OldPass_RandomChar(ptr noundef writeonly captures(none) initializes((0, 44)) %0) local_unnamed_addr #8 !dbg !1441 {
    #dbg_value(ptr %0, !1445, !DIExpression(), !1447)
  %2 = tail call i32 @Port_Rand() #11, !dbg !1448
  %3 = srem i32 %2, 129, !dbg !1449
  store i32 %3, ptr %0, align 4, !dbg !1450
    #dbg_value(i32 0, !1446, !DIExpression(), !1447)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i64 0, !1446, !DIExpression(), !1447)
  %5 = tail call i32 @Port_Rand() #11, !dbg !1451
  %6 = srem i32 %5, 566, !dbg !1454
  store i32 %6, ptr %4, align 4, !dbg !1455
    #dbg_value(i64 1, !1446, !DIExpression(), !1447)
  %7 = tail call i32 @Port_Rand() #11, !dbg !1451
  %8 = srem i32 %7, 566, !dbg !1456
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1457
  store i32 %8, ptr %9, align 4, !dbg !1458
    #dbg_value(i64 2, !1446, !DIExpression(), !1447)
  %10 = tail call i32 @Port_Rand() #11, !dbg !1451
  %11 = srem i32 %10, 566, !dbg !1459
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1457
  store i32 %11, ptr %12, align 4, !dbg !1460
    #dbg_value(i64 3, !1446, !DIExpression(), !1447)
  %13 = tail call i32 @Port_Rand() #11, !dbg !1451
  %14 = srem i32 %13, 566, !dbg !1461
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1457
  store i32 %14, ptr %15, align 4, !dbg !1462
    #dbg_value(i64 4, !1446, !DIExpression(), !1447)
  %16 = tail call i32 @Port_Rand() #11, !dbg !1451
  %17 = srem i32 %16, 566, !dbg !1463
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1457
  store i32 %17, ptr %18, align 4, !dbg !1464
    #dbg_value(i64 5, !1446, !DIExpression(), !1447)
  %19 = tail call i32 @Port_Rand() #11, !dbg !1451
  %20 = srem i32 %19, 566, !dbg !1465
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1457
  store i32 %20, ptr %21, align 4, !dbg !1466
    #dbg_value(i64 6, !1446, !DIExpression(), !1447)
  %22 = tail call i32 @Port_Rand() #11, !dbg !1451
  %23 = srem i32 %22, 566, !dbg !1467
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1457
  store i32 %23, ptr %24, align 4, !dbg !1468
    #dbg_value(i64 7, !1446, !DIExpression(), !1447)
  %25 = tail call i32 @Port_Rand() #11, !dbg !1469
  %26 = srem i32 %25, 3, !dbg !1470
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1471
  store i32 %26, ptr %27, align 4, !dbg !1472
  %28 = tail call i32 @Port_Rand() #11, !dbg !1473
  %29 = srem i32 %28, 7, !dbg !1474
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1475
  store i32 %29, ptr %30, align 4, !dbg !1476
  %31 = tail call i32 @Port_Rand() #11, !dbg !1477
  %32 = srem i32 %31, 2, !dbg !1478
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1479
  store i32 %32, ptr %33, align 4, !dbg !1480
  ret void, !dbg !1481
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @OldPass_RandomShort(ptr noundef writeonly captures(none) initializes((0, 24)) %0) local_unnamed_addr #8 !dbg !1482 {
    #dbg_value(ptr %0, !1486, !DIExpression(), !1487)
  %2 = tail call i32 @Port_Rand() #11, !dbg !1488
  %3 = srem i32 %2, 129, !dbg !1489
  store i32 %3, ptr %0, align 4, !dbg !1490
  %4 = tail call i32 @Port_Rand() #11, !dbg !1491
  %5 = srem i32 %4, 129, !dbg !1492
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1493
  store i32 %5, ptr %6, align 4, !dbg !1494
  %7 = tail call i32 @Port_Rand() #11, !dbg !1495
  %8 = srem i32 %7, 3, !dbg !1496
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1497
  store i32 %8, ptr %9, align 4, !dbg !1498
  %10 = tail call i32 @Port_Rand() #11, !dbg !1499
  %11 = srem i32 %10, 1048575, !dbg !1500
  %12 = mul nsw i32 %11, 100, !dbg !1501
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1502
  store i32 %12, ptr %13, align 4, !dbg !1503
  %14 = tail call i32 @Port_Rand() #11, !dbg !1504
  %15 = srem i32 %14, 7, !dbg !1505
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1506
  store i32 %15, ptr %16, align 4, !dbg !1507
  %17 = tail call i32 @Port_Rand() #11, !dbg !1508
  %18 = srem i32 %17, 2, !dbg !1509
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1510
  store i32 %18, ptr %19, align 4, !dbg !1511
  ret void, !dbg !1512
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @OldPass_GetDebugTextA() local_unnamed_addr #7 !dbg !1513 {
  ret ptr @.str.64, !dbg !1514
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @OldPass_GetDebugTextB() local_unnamed_addr #7 !dbg !1515 {
  ret ptr @.str.64, !dbg !1516
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #13 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!146, !147, !148, !149, !150, !151, !152}
!llvm.ident = !{!153}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gOldPassMtIndex", scope: !2, file: !7, line: 14, type: !143, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/misc_a.c", directory: "/src")
!4 = !{!0, !5, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48, !50, !52, !54, !56, !58, !60, !62, !64, !66, !68, !70, !72, !74, !76, !78, !80, !82, !84, !86, !88, !90, !92, !94, !96, !98, !100, !102, !104, !106, !108, !110, !112, !114, !116, !118, !120, !122, !124, !126, !128, !130, !132, !134, !136, !138}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "src/sys/misc_a.c", directory: "/src")
!8 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 16, elements: !10)
!9 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!10 = !{!11}
!11 = !DISubrange(count: 2)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !7, line: 353, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 80, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 10)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !144, line: 17, baseType: !145)
!144 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!145 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!146 = !{i32 7, !"Dwarf Version", i32 4}
!147 = !{i32 2, !"Debug Info Version", i32 3}
!148 = !{i32 1, !"wchar_size", i32 2}
!149 = !{i32 8, !"PIC Level", i32 2}
!150 = !{i32 7, !"uwtable", i32 2}
!151 = !{i32 1, !"MaxTLSAlign", i32 65536}
!152 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!153 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!154 = distinct !DISubprogram(name: "OldPass_MtSeed", scope: !7, file: !7, line: 23, type: !155, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !159, keyInstructions: true)
!155 = !DISubroutineType(types: !156)
!156 = !{null, !157}
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !144, line: 18, baseType: !158)
!158 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "seed", arg: 1, scope: !154, file: !7, line: 23, type: !157)
!161 = !DILocalVariable(name: "i", scope: !154, file: !7, line: 24, type: !143)
!162 = !DILocation(line: 0, scope: !154)
!163 = !DILocation(line: 26, column: 24, scope: !154, atomGroup: 1, atomRank: 1)
!164 = !DILocation(line: 27, column: 5, scope: !154, atomGroup: 40, atomRank: 1)
!165 = !DILocation(line: 28, column: 44, scope: !166)
!166 = distinct !DILexicalBlock(scope: !167, file: !7, line: 27, column: 31)
!167 = distinct !DILexicalBlock(scope: !154, file: !7, line: 27, column: 5)
!168 = !DILocation(line: 28, column: 93, scope: !166)
!169 = !DILocation(line: 28, column: 67, scope: !166)
!170 = !DILocation(line: 28, column: 41, scope: !166)
!171 = !DILocation(line: 28, column: 101, scope: !166, atomGroup: 5, atomRank: 2)
!172 = !DILocation(line: 28, column: 28, scope: !166, atomGroup: 5, atomRank: 1)
!173 = !DILocation(line: 27, column: 27, scope: !167, atomGroup: 6, atomRank: 2)
!174 = !DILocation(line: 27, column: 19, scope: !167, atomGroup: 3, atomRank: 1)
!175 = !DILocation(line: 27, column: 5, scope: !154, atomGroup: 4, atomRank: 1)
!176 = distinct !{!176, !177, !178}
!177 = !DILocation(line: 27, column: 5, scope: !154)
!178 = !DILocation(line: 29, column: 5, scope: !154)
!179 = !DILocation(line: 28, column: 101, scope: !166, atomGroup: 835, atomRank: 2)
!180 = !DILocation(line: 28, column: 28, scope: !166, atomGroup: 835, atomRank: 1)
!181 = !DILocation(line: 27, column: 27, scope: !167, atomGroup: 836, atomRank: 2)
!182 = !DILocation(line: 27, column: 5, scope: !154, atomGroup: 838, atomRank: 1)
!183 = !DILocation(line: 30, column: 21, scope: !154, atomGroup: 8, atomRank: 1)
!184 = !DILocation(line: 31, column: 1, scope: !154, atomGroup: 9, atomRank: 1)
!185 = distinct !DISubprogram(name: "OldPass_MtSeedByArray", scope: !7, file: !7, line: 34, type: !186, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !189, keyInstructions: true)
!186 = !DISubroutineType(types: !187)
!187 = !{null, !188, !143}
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!189 = !{!190, !191, !192, !193, !194}
!190 = !DILocalVariable(name: "key", arg: 1, scope: !185, file: !7, line: 34, type: !188)
!191 = !DILocalVariable(name: "keyLen", arg: 2, scope: !185, file: !7, line: 34, type: !143)
!192 = !DILocalVariable(name: "i", scope: !185, file: !7, line: 35, type: !143)
!193 = !DILocalVariable(name: "j", scope: !185, file: !7, line: 36, type: !143)
!194 = !DILocalVariable(name: "k", scope: !185, file: !7, line: 37, type: !143)
!195 = !DILocation(line: 0, scope: !185)
!196 = !DILocation(line: 0, scope: !154, inlinedAt: !197)
!197 = distinct !DILocation(line: 39, column: 5, scope: !185)
!198 = !DILocation(line: 26, column: 24, scope: !154, inlinedAt: !197, atomGroup: 1, atomRank: 1)
!199 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197, atomGroup: 40, atomRank: 1)
!200 = !DILocation(line: 28, column: 44, scope: !166, inlinedAt: !197)
!201 = !DILocation(line: 28, column: 93, scope: !166, inlinedAt: !197)
!202 = !DILocation(line: 28, column: 67, scope: !166, inlinedAt: !197)
!203 = !DILocation(line: 28, column: 41, scope: !166, inlinedAt: !197)
!204 = !DILocation(line: 28, column: 101, scope: !166, inlinedAt: !197, atomGroup: 5, atomRank: 2)
!205 = !DILocation(line: 28, column: 28, scope: !166, inlinedAt: !197, atomGroup: 5, atomRank: 1)
!206 = !DILocation(line: 27, column: 27, scope: !167, inlinedAt: !197, atomGroup: 6, atomRank: 2)
!207 = !DILocation(line: 27, column: 19, scope: !167, inlinedAt: !197, atomGroup: 3, atomRank: 1)
!208 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197, atomGroup: 4, atomRank: 1)
!209 = distinct !{!209, !210, !211}
!210 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197)
!211 = !DILocation(line: 29, column: 5, scope: !154, inlinedAt: !197)
!212 = !DILocation(line: 28, column: 101, scope: !166, inlinedAt: !197, atomGroup: 839, atomRank: 2)
!213 = !DILocation(line: 28, column: 28, scope: !166, inlinedAt: !197, atomGroup: 839, atomRank: 1)
!214 = !DILocation(line: 27, column: 27, scope: !167, inlinedAt: !197, atomGroup: 840, atomRank: 2)
!215 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197, atomGroup: 842, atomRank: 1)
!216 = !DILocation(line: 37, column: 13, scope: !185, atomGroup: 4, atomRank: 1)
!217 = !DILocation(line: 30, column: 21, scope: !154, inlinedAt: !197, atomGroup: 8, atomRank: 1)
!218 = !DILocation(line: 40, column: 5, scope: !185, atomGroup: 42, atomRank: 1)
!219 = !DILocation(line: 42, column: 14, scope: !220)
!220 = distinct !DILexicalBlock(scope: !221, file: !7, line: 40, column: 20)
!221 = distinct !DILexicalBlock(scope: !185, file: !7, line: 40, column: 5)
!222 = !DILocation(line: 42, column: 37, scope: !220)
!223 = !DILocation(line: 42, column: 86, scope: !220)
!224 = !DILocation(line: 42, column: 60, scope: !220)
!225 = !DILocation(line: 42, column: 94, scope: !220)
!226 = !DILocation(line: 42, column: 33, scope: !220)
!227 = !DILocation(line: 42, column: 108, scope: !220)
!228 = !DILocation(line: 42, column: 106, scope: !220)
!229 = !DILocation(line: 42, column: 115, scope: !220, atomGroup: 7, atomRank: 2)
!230 = !DILocation(line: 41, column: 28, scope: !220, atomGroup: 7, atomRank: 1)
!231 = !DILocation(line: 43, column: 10, scope: !220, atomGroup: 8, atomRank: 2)
!232 = !DILocation(line: 44, column: 10, scope: !220, atomGroup: 9, atomRank: 2)
!233 = !DILocation(line: 45, column: 15, scope: !234, atomGroup: 10, atomRank: 2)
!234 = distinct !DILexicalBlock(scope: !220, file: !7, line: 45, column: 13)
!235 = !DILocation(line: 45, column: 15, scope: !234, atomGroup: 10, atomRank: 1)
!236 = !DILocation(line: 46, column: 34, scope: !237, atomGroup: 11, atomRank: 2)
!237 = distinct !DILexicalBlock(scope: !234, file: !7, line: 45, column: 23)
!238 = !DILocation(line: 46, column: 32, scope: !237, atomGroup: 11, atomRank: 1)
!239 = !DILocation(line: 48, column: 9, scope: !237)
!240 = !DILocation(line: 0, scope: !220)
!241 = !DILocation(line: 49, column: 15, scope: !242, atomGroup: 13, atomRank: 2)
!242 = distinct !DILexicalBlock(scope: !220, file: !7, line: 49, column: 13)
!243 = !DILocation(line: 49, column: 15, scope: !242, atomGroup: 13, atomRank: 1)
!244 = !DILocation(line: 40, column: 16, scope: !221, atomGroup: 15, atomRank: 2)
!245 = !DILocation(line: 40, column: 5, scope: !185, atomGroup: 5, atomRank: 1)
!246 = !DILocation(line: 40, column: 5, scope: !185, atomGroup: 6, atomRank: 1)
!247 = distinct !{!247, !248, !249}
!248 = !DILocation(line: 40, column: 5, scope: !185)
!249 = !DILocation(line: 52, column: 5, scope: !185)
!250 = !DILocation(line: 55, column: 14, scope: !251)
!251 = distinct !DILexicalBlock(scope: !252, file: !7, line: 53, column: 31)
!252 = distinct !DILexicalBlock(scope: !185, file: !7, line: 53, column: 5)
!253 = !DILocation(line: 55, column: 37, scope: !251)
!254 = !DILocation(line: 55, column: 86, scope: !251)
!255 = !DILocation(line: 55, column: 60, scope: !251)
!256 = !DILocation(line: 55, column: 94, scope: !251)
!257 = !DILocation(line: 55, column: 33, scope: !251)
!258 = !DILocation(line: 55, column: 112, scope: !251, atomGroup: 20, atomRank: 3)
!259 = !DILocation(line: 54, column: 28, scope: !251, atomGroup: 20, atomRank: 1)
!260 = !DILocation(line: 56, column: 10, scope: !251, atomGroup: 21, atomRank: 2)
!261 = !DILocation(line: 57, column: 15, scope: !262, atomGroup: 22, atomRank: 2)
!262 = distinct !DILexicalBlock(scope: !251, file: !7, line: 57, column: 13)
!263 = !DILocation(line: 57, column: 15, scope: !262, atomGroup: 22, atomRank: 1)
!264 = !DILocation(line: 58, column: 34, scope: !265, atomGroup: 23, atomRank: 2)
!265 = distinct !DILexicalBlock(scope: !262, file: !7, line: 57, column: 23)
!266 = !DILocation(line: 58, column: 32, scope: !265, atomGroup: 23, atomRank: 1)
!267 = !DILocation(line: 60, column: 9, scope: !265)
!268 = !DILocation(line: 0, scope: !251)
!269 = !DILocation(line: 53, column: 27, scope: !252, atomGroup: 25, atomRank: 2)
!270 = !DILocation(line: 53, column: 5, scope: !185, atomGroup: 18, atomRank: 1)
!271 = !DILocation(line: 53, column: 5, scope: !185, atomGroup: 19, atomRank: 1)
!272 = distinct !{!272, !273, !274}
!273 = !DILocation(line: 53, column: 5, scope: !185)
!274 = !DILocation(line: 61, column: 5, scope: !185)
!275 = !DILocation(line: 62, column: 1, scope: !185, atomGroup: 27, atomRank: 1)
!276 = distinct !DISubprogram(name: "OldPass_MtNext", scope: !7, file: !7, line: 65, type: !277, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !279, keyInstructions: true)
!277 = !DISubroutineType(types: !278)
!278 = !{!157}
!279 = !{!280}
!280 = !DILocalVariable(name: "y", scope: !276, file: !7, line: 66, type: !157)
!281 = !DILocation(line: 68, column: 40, scope: !276)
!282 = !DILocation(line: 68, column: 40, scope: !276, atomGroup: 2, atomRank: 2)
!283 = !DILocation(line: 68, column: 40, scope: !276, atomGroup: 2, atomRank: 1)
!284 = !DILocation(line: 68, column: 9, scope: !276)
!285 = !DILocation(line: 68, column: 9, scope: !276, atomGroup: 1, atomRank: 2)
!286 = !DILocation(line: 0, scope: !276)
!287 = !DILocation(line: 69, column: 12, scope: !276)
!288 = !DILocation(line: 69, column: 7, scope: !276, atomGroup: 3, atomRank: 2)
!289 = !DILocation(line: 70, column: 13, scope: !276)
!290 = !DILocation(line: 70, column: 19, scope: !276)
!291 = !DILocation(line: 70, column: 7, scope: !276, atomGroup: 4, atomRank: 2)
!292 = !DILocation(line: 71, column: 13, scope: !276)
!293 = !DILocation(line: 71, column: 20, scope: !276)
!294 = !DILocation(line: 71, column: 7, scope: !276, atomGroup: 5, atomRank: 2)
!295 = !DILocation(line: 72, column: 12, scope: !276)
!296 = !DILocation(line: 72, column: 7, scope: !276, atomGroup: 6, atomRank: 2)
!297 = !DILocation(line: 73, column: 5, scope: !276, atomGroup: 8, atomRank: 1)
!298 = distinct !DISubprogram(name: "OldPass_ClearBits", scope: !7, file: !7, line: 77, type: !299, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !301, keyInstructions: true)
!299 = !DISubroutineType(types: !300)
!300 = !{null}
!301 = !{!302}
!302 = !DILocalVariable(name: "i", scope: !298, file: !7, line: 78, type: !143)
!303 = !DILocation(line: 0, scope: !298)
!304 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 4, atomRank: 1)
!305 = distinct !DILexicalBlock(scope: !306, file: !7, line: 80, column: 30)
!306 = distinct !DILexicalBlock(scope: !298, file: !7, line: 80, column: 5)
!307 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 47, atomRank: 1)
!308 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 51, atomRank: 1)
!309 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 55, atomRank: 1)
!310 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 59, atomRank: 1)
!311 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 63, atomRank: 1)
!312 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 67, atomRank: 1)
!313 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 71, atomRank: 1)
!314 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 75, atomRank: 1)
!315 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 79, atomRank: 1)
!316 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 83, atomRank: 1)
!317 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 87, atomRank: 1)
!318 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 91, atomRank: 1)
!319 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 95, atomRank: 1)
!320 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 99, atomRank: 1)
!321 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 103, atomRank: 1)
!322 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 107, atomRank: 1)
!323 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 111, atomRank: 1)
!324 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 115, atomRank: 1)
!325 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 119, atomRank: 1)
!326 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 123, atomRank: 1)
!327 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 127, atomRank: 1)
!328 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 131, atomRank: 1)
!329 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 135, atomRank: 1)
!330 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 139, atomRank: 1)
!331 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 143, atomRank: 1)
!332 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 147, atomRank: 1)
!333 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 151, atomRank: 1)
!334 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 155, atomRank: 1)
!335 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 159, atomRank: 1)
!336 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 163, atomRank: 1)
!337 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 167, atomRank: 1)
!338 = !DILocation(line: 83, column: 1, scope: !298, atomGroup: 7, atomRank: 1)
!339 = distinct !DISubprogram(name: "OldPass_PutBits", scope: !7, file: !7, line: 86, type: !340, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !342, keyInstructions: true)
!340 = !DISubroutineType(types: !341)
!341 = !{null, !157, !143, !143}
!342 = !{!343, !344, !345, !346, !347, !350}
!343 = !DILocalVariable(name: "value", arg: 1, scope: !339, file: !7, line: 86, type: !157)
!344 = !DILocalVariable(name: "pos", arg: 2, scope: !339, file: !7, line: 86, type: !143)
!345 = !DILocalVariable(name: "count", arg: 3, scope: !339, file: !7, line: 86, type: !143)
!346 = !DILocalVariable(name: "i", scope: !339, file: !7, line: 87, type: !143)
!347 = !DILocalVariable(name: "bit", scope: !348, file: !7, line: 90, type: !143)
!348 = distinct !DILexicalBlock(scope: !349, file: !7, line: 89, column: 33)
!349 = distinct !DILexicalBlock(scope: !339, file: !7, line: 89, column: 5)
!350 = !DILocalVariable(name: "p", scope: !348, file: !7, line: 91, type: !143)
!351 = !DILocation(line: 0, scope: !339)
!352 = !DILocation(line: 89, column: 19, scope: !349, atomGroup: 171, atomRank: 1)
!353 = !DILocation(line: 89, column: 5, scope: !339, atomGroup: 172, atomRank: 1)
!354 = !DILocation(line: 0, scope: !348)
!355 = !DILocation(line: 91, column: 19, scope: !348, atomGroup: 5, atomRank: 2)
!356 = !DILocation(line: 93, column: 13, scope: !357, atomGroup: 6, atomRank: 2)
!357 = distinct !DILexicalBlock(scope: !348, file: !7, line: 93, column: 13)
!358 = !DILocation(line: 0, scope: !357)
!359 = !DILocation(line: 93, column: 13, scope: !357, atomGroup: 6, atomRank: 1)
!360 = !DILocation(line: 89, column: 29, scope: !349, atomGroup: 9, atomRank: 2)
!361 = !DILocation(line: 89, column: 19, scope: !349, atomGroup: 2, atomRank: 1)
!362 = !DILocation(line: 89, column: 5, scope: !339, atomGroup: 3, atomRank: 1)
!363 = distinct !{!363, !364, !365}
!364 = !DILocation(line: 89, column: 5, scope: !339)
!365 = !DILocation(line: 98, column: 5, scope: !339)
!366 = !DILocation(line: 99, column: 1, scope: !339, atomGroup: 11, atomRank: 1)
!367 = distinct !DISubprogram(name: "OldPass_GetBit", scope: !7, file: !7, line: 102, type: !368, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !370, keyInstructions: true)
!368 = !DISubroutineType(types: !369)
!369 = !{!143, !143}
!370 = !{!371}
!371 = !DILocalVariable(name: "pos", arg: 1, scope: !367, file: !7, line: 102, type: !143)
!372 = !DILocation(line: 0, scope: !367)
!373 = !DILocation(line: 103, column: 30, scope: !367)
!374 = !DILocation(line: 103, column: 13, scope: !367)
!375 = !DILocation(line: 103, column: 35, scope: !367)
!376 = !DILocation(line: 103, column: 49, scope: !367, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 103, column: 5, scope: !367, atomGroup: 1, atomRank: 1)
!378 = distinct !DISubprogram(name: "OldPass_GetBits", scope: !7, file: !7, line: 107, type: !379, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !381, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{!157, !143, !143}
!381 = !{!382, !383, !384, !385}
!382 = !DILocalVariable(name: "pos", arg: 1, scope: !378, file: !7, line: 107, type: !143)
!383 = !DILocalVariable(name: "count", arg: 2, scope: !378, file: !7, line: 107, type: !143)
!384 = !DILocalVariable(name: "value", scope: !378, file: !7, line: 108, type: !157)
!385 = !DILocalVariable(name: "i", scope: !378, file: !7, line: 109, type: !143)
!386 = !DILocation(line: 0, scope: !378)
!387 = !DILocation(line: 112, column: 19, scope: !388, atomGroup: 173, atomRank: 1)
!388 = distinct !DILexicalBlock(scope: !378, file: !7, line: 112, column: 5)
!389 = !DILocation(line: 112, column: 5, scope: !378, atomGroup: 174, atomRank: 1)
!390 = !DILocation(line: 113, column: 35, scope: !391)
!391 = distinct !DILexicalBlock(scope: !388, file: !7, line: 112, column: 33)
!392 = !DILocation(line: 0, scope: !367, inlinedAt: !393)
!393 = distinct !DILocation(line: 113, column: 18, scope: !391)
!394 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !393)
!395 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !393)
!396 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !393)
!397 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !393, atomGroup: 1, atomRank: 2)
!398 = !DILocation(line: 113, column: 42, scope: !391)
!399 = !DILocation(line: 113, column: 15, scope: !391, atomGroup: 5, atomRank: 2)
!400 = !DILocation(line: 112, column: 29, scope: !388, atomGroup: 6, atomRank: 2)
!401 = !DILocation(line: 112, column: 19, scope: !388, atomGroup: 3, atomRank: 1)
!402 = !DILocation(line: 112, column: 5, scope: !378, atomGroup: 4, atomRank: 1)
!403 = distinct !{!403, !404, !405}
!404 = !DILocation(line: 112, column: 5, scope: !378)
!405 = !DILocation(line: 114, column: 5, scope: !378)
!406 = !DILocation(line: 115, column: 5, scope: !378, atomGroup: 9, atomRank: 1)
!407 = distinct !DISubprogram(name: "OldPass_BitsToText", scope: !7, file: !7, line: 124, type: !408, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !410, keyInstructions: true)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !143}
!410 = !{!411, !412, !417, !418, !419}
!411 = !DILocalVariable(name: "bitCount", arg: 1, scope: !407, file: !7, line: 124, type: !143)
!412 = !DILocalVariable(name: "charset", scope: !407, file: !7, line: 125, type: !413)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !414, size: 2048, elements: !415)
!414 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!415 = !{!416}
!416 = !DISubrange(count: 64)
!417 = !DILocalVariable(name: "n", scope: !407, file: !7, line: 126, type: !143)
!418 = !DILocalVariable(name: "i", scope: !407, file: !7, line: 127, type: !143)
!419 = !DILocalVariable(name: "value", scope: !407, file: !7, line: 128, type: !157)
!420 = !DILocation(line: 0, scope: !407)
!421 = !DILocation(line: 130, column: 19, scope: !422, atomGroup: 177, atomRank: 1)
!422 = distinct !DILexicalBlock(scope: !407, file: !7, line: 130, column: 5)
!423 = !DILocation(line: 130, column: 5, scope: !407, atomGroup: 178, atomRank: 1)
!424 = !DILocation(line: 130, column: 19, scope: !422, atomGroup: 3, atomRank: 1)
!425 = !DILocation(line: 130, column: 5, scope: !407)
!426 = !DILocation(line: 0, scope: !367, inlinedAt: !427)
!427 = distinct !DILocation(line: 133, column: 22, scope: !428)
!428 = distinct !DILexicalBlock(scope: !429, file: !7, line: 132, column: 33)
!429 = distinct !DILexicalBlock(scope: !430, file: !7, line: 132, column: 9)
!430 = distinct !DILexicalBlock(scope: !422, file: !7, line: 130, column: 52)
!431 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !427)
!432 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !427)
!433 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !427)
!434 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !427, atomGroup: 1, atomRank: 2)
!435 = !DILocation(line: 133, column: 48, scope: !428)
!436 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 180, atomRank: 2)
!437 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 185, atomRank: 2)
!438 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 190, atomRank: 2)
!439 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 195, atomRank: 2)
!440 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 200, atomRank: 2)
!441 = !DILocation(line: 135, column: 28, scope: !430)
!442 = !DILocation(line: 135, column: 27, scope: !430, atomGroup: 12, atomRank: 2)
!443 = !DILocation(line: 135, column: 9, scope: !430)
!444 = !DILocation(line: 135, column: 25, scope: !430, atomGroup: 12, atomRank: 1)
!445 = !DILocation(line: 136, column: 24, scope: !430)
!446 = !DILocation(line: 136, column: 9, scope: !430)
!447 = !DILocation(line: 136, column: 29, scope: !430, atomGroup: 13, atomRank: 1)
!448 = !DILocation(line: 130, column: 5, scope: !407, atomGroup: 4, atomRank: 1)
!449 = distinct !{!449, !425, !450}
!450 = !DILocation(line: 137, column: 5, scope: !407)
!451 = !DILocation(line: 138, column: 1, scope: !407, atomGroup: 16, atomRank: 1)
!452 = distinct !DISubprogram(name: "OldPass_TextToBits", scope: !7, file: !7, line: 141, type: !453, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !456, keyInstructions: true)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !455}
!455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!456 = !{!457, !458, !459, !460, !461}
!457 = !DILocalVariable(name: "text", arg: 1, scope: !452, file: !7, line: 141, type: !455)
!458 = !DILocalVariable(name: "charset", scope: !452, file: !7, line: 142, type: !413)
!459 = !DILocalVariable(name: "p", scope: !452, file: !7, line: 143, type: !414)
!460 = !DILocalVariable(name: "pos", scope: !452, file: !7, line: 144, type: !143)
!461 = !DILocalVariable(name: "i", scope: !452, file: !7, line: 145, type: !143)
!462 = !DILocation(line: 0, scope: !452)
!463 = !DILocation(line: 143, column: 31, scope: !452, atomGroup: 2, atomRank: 2)
!464 = !DILocation(line: 147, column: 12, scope: !452)
!465 = !DILocation(line: 147, column: 15, scope: !452, atomGroup: 206, atomRank: 1)
!466 = !DILocation(line: 147, column: 5, scope: !452, atomGroup: 207, atomRank: 1)
!467 = !DILocation(line: 148, column: 9, scope: !468, atomGroup: 205, atomRank: 1)
!468 = distinct !DILexicalBlock(scope: !452, file: !7, line: 147, column: 21)
!469 = !DILocation(line: 149, column: 24, scope: !470)
!470 = distinct !DILexicalBlock(scope: !471, file: !7, line: 149, column: 17)
!471 = distinct !DILexicalBlock(scope: !472, file: !7, line: 148, column: 34)
!472 = distinct !DILexicalBlock(scope: !468, file: !7, line: 148, column: 9)
!473 = !DILocation(line: 149, column: 23, scope: !470)
!474 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 9, atomRank: 2)
!475 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 9, atomRank: 1)
!476 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !477)
!477 = distinct !DILocation(line: 150, column: 17, scope: !478)
!478 = distinct !DILexicalBlock(scope: !470, file: !7, line: 149, column: 36)
!479 = !DILocation(line: 0, scope: !339, inlinedAt: !477)
!480 = !DILocation(line: 0, scope: !348, inlinedAt: !477)
!481 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 6, atomRank: 2)
!482 = !DILocation(line: 0, scope: !357, inlinedAt: !477)
!483 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 6, atomRank: 1)
!484 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 208, atomRank: 2)
!485 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 209, atomRank: 2)
!486 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 209, atomRank: 1)
!487 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 213, atomRank: 2)
!488 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 214, atomRank: 2)
!489 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 214, atomRank: 1)
!490 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 218, atomRank: 2)
!491 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 219, atomRank: 2)
!492 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 219, atomRank: 1)
!493 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 223, atomRank: 2)
!494 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 224, atomRank: 2)
!495 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 224, atomRank: 1)
!496 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 228, atomRank: 2)
!497 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 229, atomRank: 2)
!498 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 229, atomRank: 1)
!499 = !DILocation(line: 151, column: 21, scope: !478, atomGroup: 10, atomRank: 2)
!500 = !DILocation(line: 152, column: 17, scope: !478, atomGroup: 11, atomRank: 1)
!501 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 12, atomRank: 2)
!502 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 843, atomRank: 2)
!503 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 843, atomRank: 1)
!504 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 844, atomRank: 2)
!505 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 847, atomRank: 2)
!506 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 847, atomRank: 1)
!507 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 848, atomRank: 2)
!508 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 851, atomRank: 2)
!509 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 851, atomRank: 1)
!510 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 852, atomRank: 2)
!511 = !DILocation(line: 148, column: 23, scope: !472, atomGroup: 853, atomRank: 1)
!512 = !DILocation(line: 148, column: 9, scope: !468, atomGroup: 854, atomRank: 1)
!513 = distinct !{!513, !514, !515}
!514 = !DILocation(line: 148, column: 9, scope: !468)
!515 = !DILocation(line: 154, column: 9, scope: !468)
!516 = !DILocation(line: 155, column: 10, scope: !468, atomGroup: 14, atomRank: 2)
!517 = !DILocation(line: 147, column: 15, scope: !452, atomGroup: 4, atomRank: 1)
!518 = !DILocation(line: 147, column: 5, scope: !452, atomGroup: 5, atomRank: 1)
!519 = distinct !{!519, !520, !521}
!520 = !DILocation(line: 147, column: 5, scope: !452)
!521 = !DILocation(line: 156, column: 5, scope: !452)
!522 = !DILocation(line: 157, column: 1, scope: !452, atomGroup: 15, atomRank: 1)
!523 = distinct !DISubprogram(name: "OldPass_Nop", scope: !7, file: !7, line: 160, type: !299, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!524 = !DILocation(line: 161, column: 1, scope: !523, atomGroup: 1, atomRank: 1)
!525 = distinct !DISubprogram(name: "OldPass_DecodeChar", scope: !7, file: !7, line: 171, type: !526, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !542, keyInstructions: true)
!526 = !DISubroutineType(types: !527)
!527 = !{!143, !528, !455}
!528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !529, size: 64)
!529 = !DIDerivedType(tag: DW_TAG_typedef, name: "OldPassChar", file: !530, line: 29, baseType: !531)
!530 = !DIFile(filename: "include/sys/misc_a.h", directory: "/src")
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OldPassChar", file: !530, line: 22, size: 384, elements: !532)
!532 = !{!533, !534, !538, !539, !540, !541}
!533 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !531, file: !530, line: 23, baseType: !143, size: 32)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !531, file: !530, line: 24, baseType: !535, size: 224, offset: 32)
!535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !143, size: 224, elements: !536)
!536 = !{!537}
!537 = !DISubrange(count: 7)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !531, file: !530, line: 25, baseType: !143, size: 32, offset: 256)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !531, file: !530, line: 26, baseType: !143, size: 32, offset: 288)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !531, file: !530, line: 27, baseType: !143, size: 32, offset: 320)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !531, file: !530, line: 28, baseType: !143, size: 32, offset: 352)
!542 = !{!543, !544, !545, !546, !547, !548}
!543 = !DILocalVariable(name: "out", arg: 1, scope: !525, file: !7, line: 171, type: !528)
!544 = !DILocalVariable(name: "text", arg: 2, scope: !525, file: !7, line: 171, type: !455)
!545 = !DILocalVariable(name: "i", scope: !525, file: !7, line: 172, type: !143)
!546 = !DILocalVariable(name: "sum", scope: !525, file: !7, line: 173, type: !143)
!547 = !DILocalVariable(name: "seed", scope: !525, file: !7, line: 174, type: !157)
!548 = !DILocalVariable(name: "n", scope: !525, file: !7, line: 175, type: !143)
!549 = distinct !DIAssignID()
!550 = !DILocation(line: 0, scope: !525)
!551 = !DILocation(line: 177, column: 9, scope: !552)
!552 = distinct !DILexicalBlock(scope: !525, file: !7, line: 177, column: 9)
!553 = !DILocation(line: 177, column: 22, scope: !552, atomGroup: 1, atomRank: 2)
!554 = !DILocation(line: 177, column: 22, scope: !552, atomGroup: 1, atomRank: 1)
!555 = !DILocation(line: 180, column: 5, scope: !525)
!556 = !DILocation(line: 0, scope: !378, inlinedAt: !557)
!557 = distinct !DILocation(line: 181, column: 12, scope: !525)
!558 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !557, atomGroup: 174, atomRank: 1)
!559 = !DILocation(line: 0, scope: !367, inlinedAt: !560)
!560 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !557)
!561 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !560)
!562 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !560)
!563 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !560)
!564 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !560, atomGroup: 1, atomRank: 2)
!565 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !557)
!566 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !557, atomGroup: 5, atomRank: 2)
!567 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !557, atomGroup: 6, atomRank: 2)
!568 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !560, atomGroup: 855, atomRank: 2)
!569 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !557, atomGroup: 856, atomRank: 2)
!570 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !557, atomGroup: 857, atomRank: 2)
!571 = !DILocation(line: 112, column: 19, scope: !388, inlinedAt: !557, atomGroup: 858, atomRank: 1)
!572 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !557, atomGroup: 859, atomRank: 1)
!573 = distinct !{!573, !574, !575}
!574 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !557)
!575 = !DILocation(line: 114, column: 5, scope: !378, inlinedAt: !557)
!576 = !DILocalVariable(name: "key", scope: !577, file: !7, line: 165, type: !580)
!577 = distinct !DISubprogram(name: "OldPass_SetKey", scope: !7, file: !7, line: 164, type: !155, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !578, keyInstructions: true)
!578 = !{!579, !576}
!579 = !DILocalVariable(name: "seed", arg: 1, scope: !577, file: !7, line: 164, type: !157)
!580 = !DICompositeType(tag: DW_TAG_array_type, baseType: !157, size: 128, elements: !581)
!581 = !{!582}
!582 = !DISubrange(count: 4)
!583 = !DILocation(line: 0, scope: !577, inlinedAt: !584)
!584 = distinct !DILocation(line: 182, column: 5, scope: !525)
!585 = !DILocation(line: 165, column: 5, scope: !577, inlinedAt: !584)
!586 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !584, atomGroup: 1, atomRank: 1)
!587 = distinct !DIAssignID()
!588 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !584)
!589 = !DILocation(line: 165, column: 31, scope: !577, inlinedAt: !584, atomGroup: 1, atomRank: 2)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 165, column: 41, scope: !577, inlinedAt: !584, atomGroup: 1, atomRank: 2)
!592 = distinct !DIAssignID()
!593 = !DILocation(line: 165, column: 51, scope: !577, inlinedAt: !584, atomGroup: 1, atomRank: 2)
!594 = distinct !DIAssignID()
!595 = !DILocation(line: 167, column: 5, scope: !577, inlinedAt: !584)
!596 = !DILocation(line: 168, column: 1, scope: !577, inlinedAt: !584)
!597 = !DILocation(line: 183, column: 5, scope: !525, atomGroup: 234, atomRank: 1)
!598 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !599, atomGroup: 2, atomRank: 1)
!599 = distinct !DILocation(line: 184, column: 28, scope: !600)
!600 = distinct !DILexicalBlock(scope: !601, file: !7, line: 183, column: 30)
!601 = distinct !DILexicalBlock(scope: !525, file: !7, line: 183, column: 5)
!602 = !DILocation(line: 187, column: 5, scope: !525, atomGroup: 236, atomRank: 1)
!603 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !599, atomGroup: 2, atomRank: 2)
!604 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !599)
!605 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !599, atomGroup: 1, atomRank: 2)
!606 = !DILocation(line: 0, scope: !276, inlinedAt: !599)
!607 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !599)
!608 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !599, atomGroup: 3, atomRank: 2)
!609 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !599)
!610 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !599)
!611 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !599, atomGroup: 4, atomRank: 2)
!612 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !599)
!613 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !599)
!614 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !599, atomGroup: 5, atomRank: 2)
!615 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !599)
!616 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !599, atomGroup: 6, atomRank: 2)
!617 = !DILocation(line: 184, column: 9, scope: !600)
!618 = !DILocation(line: 184, column: 25, scope: !600)
!619 = !DILocation(line: 184, column: 25, scope: !600, atomGroup: 7, atomRank: 2)
!620 = !DILocation(line: 184, column: 25, scope: !600, atomGroup: 7, atomRank: 1)
!621 = !DILocation(line: 183, column: 26, scope: !601, atomGroup: 8, atomRank: 2)
!622 = !DILocation(line: 183, column: 19, scope: !601, atomGroup: 5, atomRank: 1)
!623 = !DILocation(line: 183, column: 5, scope: !525, atomGroup: 6, atomRank: 1)
!624 = distinct !{!624, !625, !626}
!625 = !DILocation(line: 183, column: 5, scope: !525)
!626 = !DILocation(line: 185, column: 5, scope: !525)
!627 = !DILocation(line: 0, scope: !378, inlinedAt: !628)
!628 = distinct !DILocation(line: 190, column: 16, scope: !629)
!629 = distinct !DILexicalBlock(scope: !525, file: !7, line: 190, column: 9)
!630 = !DILocation(line: 0, scope: !367, inlinedAt: !631)
!631 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !628)
!632 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !631)
!633 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !631)
!634 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !628)
!635 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 242, atomRank: 2)
!636 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 247, atomRank: 2)
!637 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 252, atomRank: 2)
!638 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 257, atomRank: 2)
!639 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 262, atomRank: 2)
!640 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 267, atomRank: 2)
!641 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !628, atomGroup: 272, atomRank: 2)
!642 = !DILocation(line: 190, column: 13, scope: !629, atomGroup: 17, atomRank: 2)
!643 = !DILocation(line: 190, column: 13, scope: !629, atomGroup: 17, atomRank: 1)
!644 = !DILocation(line: 0, scope: !367, inlinedAt: !645)
!645 = distinct !DILocation(line: 188, column: 16, scope: !646)
!646 = distinct !DILexicalBlock(scope: !647, file: !7, line: 187, column: 32)
!647 = distinct !DILexicalBlock(scope: !525, file: !7, line: 187, column: 5)
!648 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !645)
!649 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !645)
!650 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !645)
!651 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !645, atomGroup: 1, atomRank: 2)
!652 = !DILocation(line: 188, column: 13, scope: !646, atomGroup: 14, atomRank: 2)
!653 = !DILocation(line: 187, column: 19, scope: !647, atomGroup: 12, atomRank: 1)
!654 = !DILocation(line: 187, column: 5, scope: !525, atomGroup: 13, atomRank: 1)
!655 = distinct !{!655, !656, !657}
!656 = !DILocation(line: 187, column: 5, scope: !525)
!657 = !DILocation(line: 189, column: 5, scope: !525)
!658 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !645, atomGroup: 860, atomRank: 2)
!659 = !DILocation(line: 188, column: 13, scope: !646, atomGroup: 861, atomRank: 2)
!660 = !DILocation(line: 187, column: 28, scope: !647, atomGroup: 862, atomRank: 2)
!661 = !DILocation(line: 187, column: 5, scope: !525, atomGroup: 864, atomRank: 1)
!662 = !DILocation(line: 194, column: 13, scope: !663)
!663 = distinct !DILexicalBlock(scope: !664, file: !7, line: 194, column: 13)
!664 = distinct !DILexicalBlock(scope: !665, file: !7, line: 193, column: 29)
!665 = distinct !DILexicalBlock(scope: !525, file: !7, line: 193, column: 5)
!666 = !DILocation(line: 194, column: 38, scope: !663)
!667 = !DILocation(line: 194, column: 56, scope: !663)
!668 = !DILocation(line: 194, column: 54, scope: !663)
!669 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 22, atomRank: 2)
!670 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 22, atomRank: 1)
!671 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 276, atomRank: 2)
!672 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 276, atomRank: 1)
!673 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 280, atomRank: 2)
!674 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 280, atomRank: 1)
!675 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 284, atomRank: 2)
!676 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 284, atomRank: 1)
!677 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 288, atomRank: 2)
!678 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 288, atomRank: 1)
!679 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 292, atomRank: 2)
!680 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 292, atomRank: 1)
!681 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 296, atomRank: 2)
!682 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 296, atomRank: 1)
!683 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 300, atomRank: 2)
!684 = !DILocation(line: 194, column: 34, scope: !663, atomGroup: 300, atomRank: 1)
!685 = !DILocation(line: 0, scope: !378, inlinedAt: !686)
!686 = distinct !DILocation(line: 198, column: 19, scope: !525)
!687 = !DILocation(line: 0, scope: !367, inlinedAt: !688)
!688 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !686)
!689 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !688)
!690 = !DILocation(line: 198, column: 17, scope: !525, atomGroup: 26, atomRank: 1)
!691 = !DILocation(line: 199, column: 5, scope: !525, atomGroup: 240, atomRank: 1)
!692 = !DILocation(line: 200, column: 49, scope: !693)
!693 = distinct !DILexicalBlock(scope: !694, file: !7, line: 199, column: 29)
!694 = distinct !DILexicalBlock(scope: !525, file: !7, line: 199, column: 5)
!695 = !DILocation(line: 0, scope: !378, inlinedAt: !696)
!696 = distinct !DILocation(line: 200, column: 24, scope: !693)
!697 = !DILocation(line: 0, scope: !367, inlinedAt: !698)
!698 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !696)
!699 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !698)
!700 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !698)
!701 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !698)
!702 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !698, atomGroup: 1, atomRank: 2)
!703 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !696)
!704 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 340, atomRank: 2)
!705 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 345, atomRank: 2)
!706 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 350, atomRank: 2)
!707 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 355, atomRank: 2)
!708 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 360, atomRank: 2)
!709 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 365, atomRank: 2)
!710 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 370, atomRank: 2)
!711 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 375, atomRank: 2)
!712 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !696, atomGroup: 380, atomRank: 2)
!713 = !DILocation(line: 200, column: 9, scope: !693)
!714 = !DILocation(line: 200, column: 22, scope: !693, atomGroup: 30, atomRank: 1)
!715 = !DILocation(line: 199, column: 25, scope: !694, atomGroup: 31, atomRank: 2)
!716 = !DILocation(line: 199, column: 19, scope: !694, atomGroup: 28, atomRank: 1)
!717 = !DILocation(line: 199, column: 5, scope: !525, atomGroup: 29, atomRank: 1)
!718 = distinct !{!718, !719, !720}
!719 = !DILocation(line: 199, column: 5, scope: !525)
!720 = !DILocation(line: 201, column: 5, scope: !525)
!721 = !DILocation(line: 0, scope: !378, inlinedAt: !722)
!722 = distinct !DILocation(line: 202, column: 18, scope: !525)
!723 = !DILocation(line: 0, scope: !367, inlinedAt: !724)
!724 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !722)
!725 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !724)
!726 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !724)
!727 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !724, atomGroup: 1, atomRank: 2)
!728 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !722)
!729 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !722, atomGroup: 385, atomRank: 2)
!730 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !722, atomGroup: 390, atomRank: 2)
!731 = !DILocation(line: 202, column: 10, scope: !525)
!732 = !DILocation(line: 202, column: 16, scope: !525, atomGroup: 33, atomRank: 1)
!733 = !DILocation(line: 0, scope: !378, inlinedAt: !734)
!734 = distinct !DILocation(line: 203, column: 18, scope: !525)
!735 = !DILocation(line: 0, scope: !367, inlinedAt: !736)
!736 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !734)
!737 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !736)
!738 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !736, atomGroup: 1, atomRank: 2)
!739 = !DILocation(line: 203, column: 10, scope: !525)
!740 = !DILocation(line: 203, column: 16, scope: !525, atomGroup: 34, atomRank: 1)
!741 = !DILocation(line: 0, scope: !378, inlinedAt: !742)
!742 = distinct !DILocation(line: 204, column: 18, scope: !525)
!743 = !DILocation(line: 0, scope: !367, inlinedAt: !744)
!744 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !742)
!745 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !744)
!746 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !744, atomGroup: 1, atomRank: 2)
!747 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !742)
!748 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !742, atomGroup: 395, atomRank: 2)
!749 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !742, atomGroup: 400, atomRank: 2)
!750 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !742, atomGroup: 405, atomRank: 2)
!751 = !DILocation(line: 204, column: 10, scope: !525)
!752 = !DILocation(line: 204, column: 16, scope: !525, atomGroup: 35, atomRank: 1)
!753 = !DILocation(line: 0, scope: !378, inlinedAt: !754)
!754 = distinct !DILocation(line: 205, column: 18, scope: !525)
!755 = !DILocation(line: 0, scope: !367, inlinedAt: !756)
!756 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !754)
!757 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !756)
!758 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !756, atomGroup: 1, atomRank: 2)
!759 = !DILocation(line: 205, column: 10, scope: !525)
!760 = !DILocation(line: 205, column: 16, scope: !525, atomGroup: 36, atomRank: 1)
!761 = !DILocation(line: 206, column: 5, scope: !525, atomGroup: 37, atomRank: 1)
!762 = !DILocation(line: 207, column: 1, scope: !525, atomGroup: 38, atomRank: 1)
!763 = !DISubprogram(name: "strlen", scope: !7, file: !7, line: 7, type: !764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!764 = !DISubroutineType(types: !765)
!765 = !{!157, !766}
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !767, size: 64)
!767 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!768 = distinct !DISubprogram(name: "OldPass_DecodeShort", scope: !7, file: !7, line: 210, type: !769, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !782, keyInstructions: true)
!769 = !DISubroutineType(types: !770)
!770 = !{!143, !771, !455}
!771 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !772, size: 64)
!772 = !DIDerivedType(tag: DW_TAG_typedef, name: "OldPassShort", file: !530, line: 40, baseType: !773)
!773 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OldPassShort", file: !530, line: 32, size: 224, elements: !774)
!774 = !{!775, !776, !777, !778, !779, !780, !781}
!775 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !773, file: !530, line: 33, baseType: !143, size: 32)
!776 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !773, file: !530, line: 34, baseType: !143, size: 32, offset: 32)
!777 = !DIDerivedType(tag: DW_TAG_member, name: "amount", scope: !773, file: !530, line: 35, baseType: !143, size: 32, offset: 64)
!778 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !773, file: !530, line: 36, baseType: !143, size: 32, offset: 96)
!779 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !773, file: !530, line: 37, baseType: !143, size: 32, offset: 128)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !773, file: !530, line: 38, baseType: !143, size: 32, offset: 160)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !773, file: !530, line: 39, baseType: !143, size: 32, offset: 192)
!782 = !{!783, !784, !785, !786, !787}
!783 = !DILocalVariable(name: "out", arg: 1, scope: !768, file: !7, line: 210, type: !771)
!784 = !DILocalVariable(name: "text", arg: 2, scope: !768, file: !7, line: 210, type: !455)
!785 = !DILocalVariable(name: "i", scope: !768, file: !7, line: 211, type: !143)
!786 = !DILocalVariable(name: "sum", scope: !768, file: !7, line: 212, type: !143)
!787 = !DILocalVariable(name: "seed", scope: !768, file: !7, line: 213, type: !157)
!788 = distinct !DIAssignID()
!789 = !DILocation(line: 0, scope: !768)
!790 = !DILocation(line: 215, column: 9, scope: !791)
!791 = distinct !DILexicalBlock(scope: !768, file: !7, line: 215, column: 9)
!792 = !DILocation(line: 215, column: 22, scope: !791, atomGroup: 1, atomRank: 2)
!793 = !DILocation(line: 215, column: 22, scope: !791, atomGroup: 1, atomRank: 1)
!794 = !DILocation(line: 218, column: 5, scope: !768)
!795 = !DILocation(line: 0, scope: !378, inlinedAt: !796)
!796 = distinct !DILocation(line: 219, column: 12, scope: !768)
!797 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !796, atomGroup: 174, atomRank: 1)
!798 = !DILocation(line: 0, scope: !367, inlinedAt: !799)
!799 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !796)
!800 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !799)
!801 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !799)
!802 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !799)
!803 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !799, atomGroup: 1, atomRank: 2)
!804 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !796)
!805 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !796, atomGroup: 5, atomRank: 2)
!806 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !796, atomGroup: 6, atomRank: 2)
!807 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !799, atomGroup: 865, atomRank: 2)
!808 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !796, atomGroup: 866, atomRank: 2)
!809 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !796, atomGroup: 867, atomRank: 2)
!810 = !DILocation(line: 112, column: 19, scope: !388, inlinedAt: !796, atomGroup: 868, atomRank: 1)
!811 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !796, atomGroup: 869, atomRank: 1)
!812 = distinct !{!812, !813, !814}
!813 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !796)
!814 = !DILocation(line: 114, column: 5, scope: !378, inlinedAt: !796)
!815 = !DILocation(line: 0, scope: !577, inlinedAt: !816)
!816 = distinct !DILocation(line: 220, column: 5, scope: !768)
!817 = !DILocation(line: 165, column: 5, scope: !577, inlinedAt: !816)
!818 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !816, atomGroup: 1, atomRank: 1)
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !816)
!821 = !DILocation(line: 165, column: 31, scope: !577, inlinedAt: !816, atomGroup: 1, atomRank: 2)
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 165, column: 41, scope: !577, inlinedAt: !816, atomGroup: 1, atomRank: 2)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 165, column: 51, scope: !577, inlinedAt: !816, atomGroup: 1, atomRank: 2)
!826 = distinct !DIAssignID()
!827 = !DILocation(line: 167, column: 5, scope: !577, inlinedAt: !816)
!828 = !DILocation(line: 168, column: 1, scope: !577, inlinedAt: !816)
!829 = !DILocation(line: 221, column: 5, scope: !768, atomGroup: 410, atomRank: 1)
!830 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !831, atomGroup: 2, atomRank: 1)
!831 = distinct !DILocation(line: 222, column: 28, scope: !832)
!832 = distinct !DILexicalBlock(scope: !833, file: !7, line: 221, column: 30)
!833 = distinct !DILexicalBlock(scope: !768, file: !7, line: 221, column: 5)
!834 = !DILocation(line: 225, column: 5, scope: !768, atomGroup: 412, atomRank: 1)
!835 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !831, atomGroup: 2, atomRank: 2)
!836 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !831)
!837 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !831, atomGroup: 1, atomRank: 2)
!838 = !DILocation(line: 0, scope: !276, inlinedAt: !831)
!839 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !831)
!840 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !831, atomGroup: 3, atomRank: 2)
!841 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !831)
!842 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !831)
!843 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !831, atomGroup: 4, atomRank: 2)
!844 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !831)
!845 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !831)
!846 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !831, atomGroup: 5, atomRank: 2)
!847 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !831)
!848 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !831, atomGroup: 6, atomRank: 2)
!849 = !DILocation(line: 222, column: 9, scope: !832)
!850 = !DILocation(line: 222, column: 25, scope: !832)
!851 = !DILocation(line: 222, column: 25, scope: !832, atomGroup: 7, atomRank: 2)
!852 = !DILocation(line: 222, column: 25, scope: !832, atomGroup: 7, atomRank: 1)
!853 = !DILocation(line: 221, column: 26, scope: !833, atomGroup: 8, atomRank: 2)
!854 = !DILocation(line: 221, column: 19, scope: !833, atomGroup: 5, atomRank: 1)
!855 = !DILocation(line: 221, column: 5, scope: !768, atomGroup: 6, atomRank: 1)
!856 = distinct !{!856, !857, !858}
!857 = !DILocation(line: 221, column: 5, scope: !768)
!858 = !DILocation(line: 223, column: 5, scope: !768)
!859 = !DILocation(line: 0, scope: !378, inlinedAt: !860)
!860 = distinct !DILocation(line: 228, column: 16, scope: !861)
!861 = distinct !DILexicalBlock(scope: !768, file: !7, line: 228, column: 9)
!862 = !DILocation(line: 0, scope: !367, inlinedAt: !863)
!863 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !860)
!864 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !863)
!865 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !863)
!866 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !863, atomGroup: 1, atomRank: 2)
!867 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !860)
!868 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 416, atomRank: 2)
!869 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 421, atomRank: 2)
!870 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 426, atomRank: 2)
!871 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 431, atomRank: 2)
!872 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 436, atomRank: 2)
!873 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 441, atomRank: 2)
!874 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !860, atomGroup: 446, atomRank: 2)
!875 = !DILocation(line: 228, column: 13, scope: !861, atomGroup: 17, atomRank: 2)
!876 = !DILocation(line: 228, column: 13, scope: !861, atomGroup: 17, atomRank: 1)
!877 = !DILocation(line: 0, scope: !367, inlinedAt: !878)
!878 = distinct !DILocation(line: 226, column: 16, scope: !879)
!879 = distinct !DILexicalBlock(scope: !880, file: !7, line: 225, column: 32)
!880 = distinct !DILexicalBlock(scope: !768, file: !7, line: 225, column: 5)
!881 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !878)
!882 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !878)
!883 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !878)
!884 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !878, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 226, column: 13, scope: !879, atomGroup: 14, atomRank: 2)
!886 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !878, atomGroup: 870, atomRank: 2)
!887 = !DILocation(line: 226, column: 13, scope: !879, atomGroup: 871, atomRank: 2)
!888 = !DILocation(line: 225, column: 28, scope: !880, atomGroup: 872, atomRank: 2)
!889 = !DILocation(line: 225, column: 19, scope: !880, atomGroup: 873, atomRank: 1)
!890 = !DILocation(line: 225, column: 5, scope: !768, atomGroup: 874, atomRank: 1)
!891 = distinct !{!891, !892, !893}
!892 = !DILocation(line: 225, column: 5, scope: !768)
!893 = !DILocation(line: 227, column: 5, scope: !768)
!894 = !DILocation(line: 232, column: 13, scope: !895)
!895 = distinct !DILexicalBlock(scope: !896, file: !7, line: 232, column: 13)
!896 = distinct !DILexicalBlock(scope: !897, file: !7, line: 231, column: 29)
!897 = distinct !DILexicalBlock(scope: !768, file: !7, line: 231, column: 5)
!898 = !DILocation(line: 232, column: 38, scope: !895)
!899 = !DILocation(line: 232, column: 56, scope: !895)
!900 = !DILocation(line: 232, column: 54, scope: !895)
!901 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 22, atomRank: 2)
!902 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 22, atomRank: 1)
!903 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 450, atomRank: 2)
!904 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 450, atomRank: 1)
!905 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 454, atomRank: 2)
!906 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 454, atomRank: 1)
!907 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 458, atomRank: 2)
!908 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 458, atomRank: 1)
!909 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 462, atomRank: 2)
!910 = !DILocation(line: 232, column: 34, scope: !895, atomGroup: 462, atomRank: 1)
!911 = !DILocation(line: 0, scope: !378, inlinedAt: !912)
!912 = distinct !DILocation(line: 236, column: 19, scope: !768)
!913 = !DILocation(line: 0, scope: !367, inlinedAt: !914)
!914 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !912)
!915 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !914)
!916 = !DILocation(line: 236, column: 17, scope: !768, atomGroup: 26, atomRank: 1)
!917 = !DILocation(line: 237, column: 10, scope: !768)
!918 = !DILocation(line: 237, column: 16, scope: !768, atomGroup: 27, atomRank: 1)
!919 = !DILocation(line: 0, scope: !378, inlinedAt: !920)
!920 = distinct !DILocation(line: 238, column: 19, scope: !768)
!921 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !920, atomGroup: 174, atomRank: 1)
!922 = !DILocation(line: 113, column: 35, scope: !391, inlinedAt: !920)
!923 = !DILocation(line: 0, scope: !367, inlinedAt: !924)
!924 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !920)
!925 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !924)
!926 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !924)
!927 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !924)
!928 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !924, atomGroup: 1, atomRank: 2)
!929 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !920)
!930 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !920, atomGroup: 5, atomRank: 2)
!931 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !920, atomGroup: 6, atomRank: 2)
!932 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !924, atomGroup: 875, atomRank: 2)
!933 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !920, atomGroup: 876, atomRank: 2)
!934 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !920, atomGroup: 877, atomRank: 2)
!935 = !DILocation(line: 112, column: 19, scope: !388, inlinedAt: !920, atomGroup: 878, atomRank: 1)
!936 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !920, atomGroup: 879, atomRank: 1)
!937 = distinct !{!937, !938, !939}
!938 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !920)
!939 = !DILocation(line: 114, column: 5, scope: !378, inlinedAt: !920)
!940 = !DILocation(line: 238, column: 45, scope: !768, atomGroup: 28, atomRank: 2)
!941 = !DILocation(line: 238, column: 10, scope: !768)
!942 = !DILocation(line: 238, column: 17, scope: !768, atomGroup: 28, atomRank: 1)
!943 = !DILocation(line: 0, scope: !378, inlinedAt: !944)
!944 = distinct !DILocation(line: 239, column: 18, scope: !768)
!945 = !DILocation(line: 0, scope: !367, inlinedAt: !946)
!946 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !944)
!947 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !946)
!948 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !946)
!949 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !946, atomGroup: 1, atomRank: 2)
!950 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !944)
!951 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !944, atomGroup: 502, atomRank: 2)
!952 = !DILocation(line: 239, column: 10, scope: !768)
!953 = !DILocation(line: 239, column: 16, scope: !768, atomGroup: 29, atomRank: 1)
!954 = !DILocation(line: 0, scope: !378, inlinedAt: !955)
!955 = distinct !DILocation(line: 240, column: 18, scope: !768)
!956 = !DILocation(line: 0, scope: !367, inlinedAt: !957)
!957 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !955)
!958 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !957)
!959 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !957, atomGroup: 1, atomRank: 2)
!960 = !DILocation(line: 240, column: 10, scope: !768)
!961 = !DILocation(line: 240, column: 16, scope: !768, atomGroup: 30, atomRank: 1)
!962 = !DILocation(line: 0, scope: !378, inlinedAt: !963)
!963 = distinct !DILocation(line: 241, column: 18, scope: !768)
!964 = !DILocation(line: 0, scope: !367, inlinedAt: !965)
!965 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !963)
!966 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !965)
!967 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !965)
!968 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !963)
!969 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !963, atomGroup: 507, atomRank: 2)
!970 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !963, atomGroup: 512, atomRank: 2)
!971 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !963, atomGroup: 517, atomRank: 2)
!972 = !DILocation(line: 241, column: 10, scope: !768)
!973 = !DILocation(line: 241, column: 16, scope: !768, atomGroup: 31, atomRank: 1)
!974 = !DILocation(line: 0, scope: !378, inlinedAt: !975)
!975 = distinct !DILocation(line: 242, column: 18, scope: !768)
!976 = !DILocation(line: 0, scope: !367, inlinedAt: !977)
!977 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !975)
!978 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !977)
!979 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !977, atomGroup: 1, atomRank: 2)
!980 = !DILocation(line: 242, column: 10, scope: !768)
!981 = !DILocation(line: 242, column: 16, scope: !768, atomGroup: 32, atomRank: 1)
!982 = !DILocation(line: 243, column: 5, scope: !768, atomGroup: 33, atomRank: 1)
!983 = !DILocation(line: 244, column: 1, scope: !768, atomGroup: 34, atomRank: 1)
!984 = distinct !DISubprogram(name: "OldPass_EncodeChar", scope: !7, file: !7, line: 247, type: !985, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !987, keyInstructions: true)
!985 = !DISubroutineType(types: !986)
!986 = !{!143, !528}
!987 = !{!988, !989, !990, !991, !992, !993, !994}
!988 = !DILocalVariable(name: "in", arg: 1, scope: !984, file: !7, line: 247, type: !528)
!989 = !DILocalVariable(name: "i", scope: !984, file: !7, line: 248, type: !143)
!990 = !DILocalVariable(name: "sum", scope: !984, file: !7, line: 249, type: !143)
!991 = !DILocalVariable(name: "seed", scope: !984, file: !7, line: 250, type: !157)
!992 = !DILocalVariable(name: "hi", scope: !984, file: !7, line: 251, type: !143)
!993 = !DILocalVariable(name: "lo", scope: !984, file: !7, line: 252, type: !143)
!994 = !DILocalVariable(name: "n", scope: !984, file: !7, line: 253, type: !143)
!995 = distinct !DIAssignID()
!996 = !DILocation(line: 0, scope: !984)
!997 = !DILocation(line: 255, column: 10, scope: !984, atomGroup: 1, atomRank: 2)
!998 = !DILocation(line: 256, column: 10, scope: !984, atomGroup: 2, atomRank: 2)
!999 = !DILocation(line: 257, column: 16, scope: !984)
!1000 = !DILocation(line: 257, column: 29, scope: !984)
!1001 = !DILocation(line: 257, column: 23, scope: !984, atomGroup: 3, atomRank: 2)
!1002 = !DILocation(line: 0, scope: !577, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 258, column: 5, scope: !984)
!1004 = !DILocation(line: 165, column: 5, scope: !577, inlinedAt: !1003)
!1005 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !1003, atomGroup: 1, atomRank: 1)
!1006 = distinct !DIAssignID()
!1007 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !1003)
!1008 = !DILocation(line: 165, column: 31, scope: !577, inlinedAt: !1003, atomGroup: 1, atomRank: 2)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 165, column: 41, scope: !577, inlinedAt: !1003, atomGroup: 1, atomRank: 2)
!1011 = distinct !DIAssignID()
!1012 = !DILocation(line: 165, column: 51, scope: !577, inlinedAt: !1003, atomGroup: 1, atomRank: 2)
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 167, column: 5, scope: !577, inlinedAt: !1003)
!1015 = !DILocation(line: 168, column: 1, scope: !577, inlinedAt: !1003)
!1016 = !DILocation(line: 0, scope: !298, inlinedAt: !1017)
!1017 = distinct !DILocation(line: 259, column: 5, scope: !984)
!1018 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 4, atomRank: 1)
!1019 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 47, atomRank: 1)
!1020 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 51, atomRank: 1)
!1021 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 55, atomRank: 1)
!1022 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 59, atomRank: 1)
!1023 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 63, atomRank: 1)
!1024 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 67, atomRank: 1)
!1025 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 71, atomRank: 1)
!1026 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 75, atomRank: 1)
!1027 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 79, atomRank: 1)
!1028 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 83, atomRank: 1)
!1029 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 87, atomRank: 1)
!1030 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 91, atomRank: 1)
!1031 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 95, atomRank: 1)
!1032 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 99, atomRank: 1)
!1033 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 103, atomRank: 1)
!1034 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 107, atomRank: 1)
!1035 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 111, atomRank: 1)
!1036 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 115, atomRank: 1)
!1037 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 119, atomRank: 1)
!1038 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 123, atomRank: 1)
!1039 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 127, atomRank: 1)
!1040 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 131, atomRank: 1)
!1041 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 135, atomRank: 1)
!1042 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 139, atomRank: 1)
!1043 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 143, atomRank: 1)
!1044 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 147, atomRank: 1)
!1045 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 151, atomRank: 1)
!1046 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 155, atomRank: 1)
!1047 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 159, atomRank: 1)
!1048 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 163, atomRank: 1)
!1049 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1017, atomGroup: 167, atomRank: 1)
!1050 = !DILocation(line: 0, scope: !339, inlinedAt: !1051)
!1051 = distinct !DILocation(line: 260, column: 5, scope: !984)
!1052 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1051, atomGroup: 172, atomRank: 1)
!1053 = !DILocation(line: 0, scope: !348, inlinedAt: !1051)
!1054 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1051, atomGroup: 6, atomRank: 2)
!1055 = !DILocation(line: 0, scope: !357, inlinedAt: !1051)
!1056 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1051, atomGroup: 6, atomRank: 1)
!1057 = !DILocation(line: 89, column: 29, scope: !349, inlinedAt: !1051, atomGroup: 9, atomRank: 2)
!1058 = !DILocation(line: 89, column: 19, scope: !349, inlinedAt: !1051, atomGroup: 2, atomRank: 1)
!1059 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1051, atomGroup: 3, atomRank: 1)
!1060 = distinct !{!1060, !1061, !1062}
!1061 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1051)
!1062 = !DILocation(line: 98, column: 5, scope: !339, inlinedAt: !1051)
!1063 = !DILocation(line: 261, column: 25, scope: !984)
!1064 = !DILocation(line: 0, scope: !339, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 261, column: 5, scope: !984)
!1066 = !DILocation(line: 0, scope: !348, inlinedAt: !1065)
!1067 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 6, atomRank: 1)
!1068 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 530, atomRank: 1)
!1069 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 535, atomRank: 1)
!1070 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 540, atomRank: 1)
!1071 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 545, atomRank: 1)
!1072 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 550, atomRank: 1)
!1073 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 555, atomRank: 1)
!1074 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1065, atomGroup: 560, atomRank: 1)
!1075 = !DILocation(line: 0, scope: !357, inlinedAt: !1065)
!1076 = !DILocation(line: 262, column: 5, scope: !984, atomGroup: 522, atomRank: 1)
!1077 = !DILocation(line: 263, column: 25, scope: !1078)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !7, line: 262, column: 29)
!1079 = distinct !DILexicalBlock(scope: !984, file: !7, line: 262, column: 5)
!1080 = !DILocation(line: 263, column: 47, scope: !1078)
!1081 = !DILocation(line: 0, scope: !339, inlinedAt: !1082)
!1082 = distinct !DILocation(line: 263, column: 9, scope: !1078)
!1083 = !DILocation(line: 0, scope: !348, inlinedAt: !1082)
!1084 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 6, atomRank: 2)
!1085 = !DILocation(line: 0, scope: !357, inlinedAt: !1082)
!1086 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 6, atomRank: 1)
!1087 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 565, atomRank: 2)
!1088 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 565, atomRank: 1)
!1089 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 570, atomRank: 2)
!1090 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 570, atomRank: 1)
!1091 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 575, atomRank: 2)
!1092 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 575, atomRank: 1)
!1093 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 580, atomRank: 2)
!1094 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 580, atomRank: 1)
!1095 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 585, atomRank: 2)
!1096 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 585, atomRank: 1)
!1097 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 590, atomRank: 2)
!1098 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 590, atomRank: 1)
!1099 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 595, atomRank: 2)
!1100 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 595, atomRank: 1)
!1101 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 600, atomRank: 2)
!1102 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 600, atomRank: 1)
!1103 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 605, atomRank: 2)
!1104 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1082, atomGroup: 605, atomRank: 1)
!1105 = !DILocation(line: 262, column: 25, scope: !1079, atomGroup: 7, atomRank: 2)
!1106 = !DILocation(line: 262, column: 19, scope: !1079, atomGroup: 5, atomRank: 1)
!1107 = !DILocation(line: 262, column: 5, scope: !984, atomGroup: 6, atomRank: 1)
!1108 = distinct !{!1108, !1109, !1110}
!1109 = !DILocation(line: 262, column: 5, scope: !984)
!1110 = !DILocation(line: 264, column: 5, scope: !984)
!1111 = !DILocation(line: 265, column: 25, scope: !984)
!1112 = !DILocation(line: 0, scope: !339, inlinedAt: !1113)
!1113 = distinct !DILocation(line: 265, column: 5, scope: !984)
!1114 = !DILocation(line: 0, scope: !348, inlinedAt: !1113)
!1115 = !DILocation(line: 0, scope: !357, inlinedAt: !1113)
!1116 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1113, atomGroup: 6, atomRank: 1)
!1117 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1113, atomGroup: 610, atomRank: 1)
!1118 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1113, atomGroup: 615, atomRank: 1)
!1119 = !DILocation(line: 266, column: 25, scope: !984)
!1120 = !DILocation(line: 0, scope: !339, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 266, column: 5, scope: !984)
!1122 = !DILocation(line: 0, scope: !348, inlinedAt: !1121)
!1123 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1121, atomGroup: 6, atomRank: 1)
!1124 = !DILocation(line: 267, column: 25, scope: !984)
!1125 = !DILocation(line: 0, scope: !339, inlinedAt: !1126)
!1126 = distinct !DILocation(line: 267, column: 5, scope: !984)
!1127 = !DILocation(line: 0, scope: !348, inlinedAt: !1126)
!1128 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1126, atomGroup: 6, atomRank: 1)
!1129 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1126, atomGroup: 620, atomRank: 1)
!1130 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1126, atomGroup: 625, atomRank: 1)
!1131 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1126, atomGroup: 630, atomRank: 1)
!1132 = !DILocation(line: 268, column: 25, scope: !984)
!1133 = !DILocation(line: 0, scope: !339, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 268, column: 5, scope: !984)
!1135 = !DILocation(line: 0, scope: !348, inlinedAt: !1134)
!1136 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1134, atomGroup: 6, atomRank: 1)
!1137 = !DILocation(line: 0, scope: !357, inlinedAt: !1134)
!1138 = !DILocation(line: 270, column: 5, scope: !984)
!1139 = !DILocation(line: 0, scope: !339, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 273, column: 5, scope: !984)
!1141 = !DILocation(line: 0, scope: !348, inlinedAt: !1140)
!1142 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 6, atomRank: 1)
!1143 = !DILocation(line: 0, scope: !357, inlinedAt: !1140)
!1144 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 635, atomRank: 1)
!1145 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 640, atomRank: 1)
!1146 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 645, atomRank: 1)
!1147 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 650, atomRank: 1)
!1148 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 655, atomRank: 1)
!1149 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 660, atomRank: 1)
!1150 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1140, atomGroup: 665, atomRank: 1)
!1151 = !DILocation(line: 275, column: 32, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !7, line: 274, column: 29)
!1153 = distinct !DILexicalBlock(scope: !984, file: !7, line: 274, column: 5)
!1154 = !DILocation(line: 275, column: 50, scope: !1152)
!1155 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 19, atomRank: 3)
!1156 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 19, atomRank: 1)
!1157 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 669, atomRank: 3)
!1158 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 669, atomRank: 1)
!1159 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 673, atomRank: 3)
!1160 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 673, atomRank: 1)
!1161 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 677, atomRank: 3)
!1162 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 677, atomRank: 1)
!1163 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 681, atomRank: 3)
!1164 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 681, atomRank: 1)
!1165 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 685, atomRank: 3)
!1166 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 685, atomRank: 1)
!1167 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 689, atomRank: 3)
!1168 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 689, atomRank: 1)
!1169 = !DILocation(line: 275, column: 48, scope: !1152, atomGroup: 693, atomRank: 3)
!1170 = !DILocation(line: 275, column: 30, scope: !1152, atomGroup: 693, atomRank: 1)
!1171 = !DILocation(line: 277, column: 5, scope: !984, atomGroup: 528, atomRank: 1)
!1172 = !DILocation(line: 0, scope: !367, inlinedAt: !1173)
!1173 = distinct !DILocation(line: 271, column: 16, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1175, file: !7, line: 270, column: 32)
!1175 = distinct !DILexicalBlock(scope: !984, file: !7, line: 270, column: 5)
!1176 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !1173)
!1177 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !1173)
!1178 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !1173)
!1179 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1173, atomGroup: 1, atomRank: 2)
!1180 = !DILocation(line: 271, column: 13, scope: !1174, atomGroup: 13, atomRank: 2)
!1181 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1173, atomGroup: 880, atomRank: 2)
!1182 = !DILocation(line: 271, column: 13, scope: !1174, atomGroup: 881, atomRank: 2)
!1183 = !DILocation(line: 270, column: 28, scope: !1175, atomGroup: 882, atomRank: 2)
!1184 = !DILocation(line: 270, column: 19, scope: !1175, atomGroup: 883, atomRank: 1)
!1185 = !DILocation(line: 270, column: 5, scope: !984, atomGroup: 884, atomRank: 1)
!1186 = distinct !{!1186, !1138, !1187}
!1187 = !DILocation(line: 272, column: 5, scope: !984)
!1188 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1189, atomGroup: 2, atomRank: 2)
!1189 = distinct !DILocation(line: 278, column: 28, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !7, line: 277, column: 30)
!1191 = distinct !DILexicalBlock(scope: !984, file: !7, line: 277, column: 5)
!1192 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1189)
!1193 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1189, atomGroup: 1, atomRank: 2)
!1194 = !DILocation(line: 0, scope: !276, inlinedAt: !1189)
!1195 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !1189)
!1196 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !1189, atomGroup: 3, atomRank: 2)
!1197 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !1189)
!1198 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !1189)
!1199 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !1189, atomGroup: 4, atomRank: 2)
!1200 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !1189)
!1201 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !1189)
!1202 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !1189, atomGroup: 5, atomRank: 2)
!1203 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !1189)
!1204 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !1189, atomGroup: 6, atomRank: 2)
!1205 = !DILocation(line: 278, column: 9, scope: !1190)
!1206 = !DILocation(line: 278, column: 25, scope: !1190)
!1207 = !DILocation(line: 278, column: 25, scope: !1190, atomGroup: 25, atomRank: 2)
!1208 = !DILocation(line: 278, column: 25, scope: !1190, atomGroup: 25, atomRank: 1)
!1209 = !DILocation(line: 277, column: 26, scope: !1191, atomGroup: 26, atomRank: 2)
!1210 = !DILocation(line: 277, column: 19, scope: !1191, atomGroup: 23, atomRank: 1)
!1211 = !DILocation(line: 277, column: 5, scope: !984, atomGroup: 24, atomRank: 1)
!1212 = distinct !{!1212, !1213, !1214}
!1213 = !DILocation(line: 277, column: 5, scope: !984)
!1214 = !DILocation(line: 279, column: 5, scope: !984)
!1215 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1189, atomGroup: 2, atomRank: 1)
!1216 = !DILocation(line: 280, column: 5, scope: !984)
!1217 = !DILocation(line: 281, column: 5, scope: !984, atomGroup: 29, atomRank: 1)
!1218 = !DISubprogram(name: "Port_Rand", scope: !7, file: !7, line: 8, type: !1219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{!143}
!1221 = distinct !DISubprogram(name: "OldPass_EncodeShort", scope: !7, file: !7, line: 285, type: !1222, scopeLine: 285, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1224, keyInstructions: true)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{!143, !771}
!1224 = !{!1225, !1226, !1227, !1228, !1229, !1230, !1231}
!1225 = !DILocalVariable(name: "in", arg: 1, scope: !1221, file: !7, line: 285, type: !771)
!1226 = !DILocalVariable(name: "i", scope: !1221, file: !7, line: 286, type: !143)
!1227 = !DILocalVariable(name: "sum", scope: !1221, file: !7, line: 287, type: !143)
!1228 = !DILocalVariable(name: "seed", scope: !1221, file: !7, line: 288, type: !157)
!1229 = !DILocalVariable(name: "hi", scope: !1221, file: !7, line: 289, type: !143)
!1230 = !DILocalVariable(name: "lo", scope: !1221, file: !7, line: 290, type: !143)
!1231 = !DILocalVariable(name: "n", scope: !1221, file: !7, line: 291, type: !143)
!1232 = distinct !DIAssignID()
!1233 = !DILocation(line: 0, scope: !1221)
!1234 = !DILocation(line: 293, column: 10, scope: !1221, atomGroup: 1, atomRank: 2)
!1235 = !DILocation(line: 294, column: 10, scope: !1221, atomGroup: 2, atomRank: 2)
!1236 = !DILocation(line: 295, column: 16, scope: !1221)
!1237 = !DILocation(line: 295, column: 29, scope: !1221)
!1238 = !DILocation(line: 295, column: 23, scope: !1221, atomGroup: 3, atomRank: 2)
!1239 = !DILocation(line: 0, scope: !577, inlinedAt: !1240)
!1240 = distinct !DILocation(line: 296, column: 5, scope: !1221)
!1241 = !DILocation(line: 165, column: 5, scope: !577, inlinedAt: !1240)
!1242 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !1240, atomGroup: 1, atomRank: 1)
!1243 = distinct !DIAssignID()
!1244 = !DILocation(line: 165, column: 18, scope: !577, inlinedAt: !1240)
!1245 = !DILocation(line: 165, column: 31, scope: !577, inlinedAt: !1240, atomGroup: 1, atomRank: 2)
!1246 = distinct !DIAssignID()
!1247 = !DILocation(line: 165, column: 41, scope: !577, inlinedAt: !1240, atomGroup: 1, atomRank: 2)
!1248 = distinct !DIAssignID()
!1249 = !DILocation(line: 165, column: 51, scope: !577, inlinedAt: !1240, atomGroup: 1, atomRank: 2)
!1250 = distinct !DIAssignID()
!1251 = !DILocation(line: 167, column: 5, scope: !577, inlinedAt: !1240)
!1252 = !DILocation(line: 168, column: 1, scope: !577, inlinedAt: !1240)
!1253 = !DILocation(line: 0, scope: !298, inlinedAt: !1254)
!1254 = distinct !DILocation(line: 297, column: 5, scope: !1221)
!1255 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 4, atomRank: 1)
!1256 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 47, atomRank: 1)
!1257 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 51, atomRank: 1)
!1258 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 55, atomRank: 1)
!1259 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 59, atomRank: 1)
!1260 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 63, atomRank: 1)
!1261 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 67, atomRank: 1)
!1262 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 71, atomRank: 1)
!1263 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 75, atomRank: 1)
!1264 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 79, atomRank: 1)
!1265 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 83, atomRank: 1)
!1266 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 87, atomRank: 1)
!1267 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 91, atomRank: 1)
!1268 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 95, atomRank: 1)
!1269 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 99, atomRank: 1)
!1270 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 103, atomRank: 1)
!1271 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 107, atomRank: 1)
!1272 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 111, atomRank: 1)
!1273 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 115, atomRank: 1)
!1274 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 119, atomRank: 1)
!1275 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 123, atomRank: 1)
!1276 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 127, atomRank: 1)
!1277 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 131, atomRank: 1)
!1278 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 135, atomRank: 1)
!1279 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 139, atomRank: 1)
!1280 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 143, atomRank: 1)
!1281 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 147, atomRank: 1)
!1282 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 151, atomRank: 1)
!1283 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 155, atomRank: 1)
!1284 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 159, atomRank: 1)
!1285 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 163, atomRank: 1)
!1286 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !1254, atomGroup: 167, atomRank: 1)
!1287 = !DILocation(line: 0, scope: !339, inlinedAt: !1288)
!1288 = distinct !DILocation(line: 298, column: 5, scope: !1221)
!1289 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1288, atomGroup: 172, atomRank: 1)
!1290 = !DILocation(line: 0, scope: !348, inlinedAt: !1288)
!1291 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1288, atomGroup: 6, atomRank: 2)
!1292 = !DILocation(line: 0, scope: !357, inlinedAt: !1288)
!1293 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1288, atomGroup: 6, atomRank: 1)
!1294 = !DILocation(line: 89, column: 29, scope: !349, inlinedAt: !1288, atomGroup: 9, atomRank: 2)
!1295 = !DILocation(line: 89, column: 19, scope: !349, inlinedAt: !1288, atomGroup: 2, atomRank: 1)
!1296 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1288, atomGroup: 3, atomRank: 1)
!1297 = distinct !{!1297, !1298, !1299}
!1298 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1288)
!1299 = !DILocation(line: 98, column: 5, scope: !339, inlinedAt: !1288)
!1300 = !DILocation(line: 299, column: 25, scope: !1221)
!1301 = !DILocation(line: 0, scope: !339, inlinedAt: !1302)
!1302 = distinct !DILocation(line: 299, column: 5, scope: !1221)
!1303 = !DILocation(line: 0, scope: !348, inlinedAt: !1302)
!1304 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 6, atomRank: 1)
!1305 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 704, atomRank: 1)
!1306 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 709, atomRank: 1)
!1307 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 714, atomRank: 1)
!1308 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 719, atomRank: 1)
!1309 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 724, atomRank: 1)
!1310 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 729, atomRank: 1)
!1311 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1302, atomGroup: 734, atomRank: 1)
!1312 = !DILocation(line: 0, scope: !357, inlinedAt: !1302)
!1313 = !DILocation(line: 300, column: 13, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !1221, file: !7, line: 300, column: 9)
!1315 = !DILocation(line: 300, column: 20, scope: !1314, atomGroup: 4, atomRank: 2)
!1316 = !DILocation(line: 300, column: 20, scope: !1314, atomGroup: 4, atomRank: 1)
!1317 = !DILocation(line: 301, column: 20, scope: !1318, atomGroup: 5, atomRank: 1)
!1318 = distinct !DILexicalBlock(scope: !1314, file: !7, line: 300, column: 33)
!1319 = !DILocation(line: 302, column: 5, scope: !1318)
!1320 = !DILocation(line: 303, column: 25, scope: !1221)
!1321 = !DILocation(line: 303, column: 32, scope: !1221)
!1322 = !DILocation(line: 0, scope: !339, inlinedAt: !1323)
!1323 = distinct !DILocation(line: 303, column: 5, scope: !1221)
!1324 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1323, atomGroup: 172, atomRank: 1)
!1325 = !DILocation(line: 0, scope: !348, inlinedAt: !1323)
!1326 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !1323, atomGroup: 5, atomRank: 2)
!1327 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1323, atomGroup: 6, atomRank: 2)
!1328 = !DILocation(line: 0, scope: !357, inlinedAt: !1323)
!1329 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1323, atomGroup: 6, atomRank: 1)
!1330 = !DILocation(line: 89, column: 29, scope: !349, inlinedAt: !1323, atomGroup: 9, atomRank: 2)
!1331 = !DILocation(line: 89, column: 19, scope: !349, inlinedAt: !1323, atomGroup: 2, atomRank: 1)
!1332 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1323, atomGroup: 3, atomRank: 1)
!1333 = distinct !{!1333, !1334, !1335}
!1334 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !1323)
!1335 = !DILocation(line: 98, column: 5, scope: !339, inlinedAt: !1323)
!1336 = !DILocation(line: 304, column: 25, scope: !1221)
!1337 = !DILocation(line: 0, scope: !339, inlinedAt: !1338)
!1338 = distinct !DILocation(line: 304, column: 5, scope: !1221)
!1339 = !DILocation(line: 0, scope: !348, inlinedAt: !1338)
!1340 = !DILocation(line: 0, scope: !357, inlinedAt: !1338)
!1341 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1338, atomGroup: 6, atomRank: 1)
!1342 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1338, atomGroup: 739, atomRank: 1)
!1343 = !DILocation(line: 305, column: 25, scope: !1221)
!1344 = !DILocation(line: 0, scope: !339, inlinedAt: !1345)
!1345 = distinct !DILocation(line: 305, column: 5, scope: !1221)
!1346 = !DILocation(line: 0, scope: !348, inlinedAt: !1345)
!1347 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1345, atomGroup: 6, atomRank: 1)
!1348 = !DILocation(line: 306, column: 25, scope: !1221)
!1349 = !DILocation(line: 0, scope: !339, inlinedAt: !1350)
!1350 = distinct !DILocation(line: 306, column: 5, scope: !1221)
!1351 = !DILocation(line: 0, scope: !348, inlinedAt: !1350)
!1352 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1350, atomGroup: 6, atomRank: 1)
!1353 = !DILocation(line: 0, scope: !357, inlinedAt: !1350)
!1354 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1350, atomGroup: 744, atomRank: 1)
!1355 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1350, atomGroup: 749, atomRank: 1)
!1356 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1350, atomGroup: 754, atomRank: 1)
!1357 = !DILocation(line: 307, column: 25, scope: !1221)
!1358 = !DILocation(line: 0, scope: !339, inlinedAt: !1359)
!1359 = distinct !DILocation(line: 307, column: 5, scope: !1221)
!1360 = !DILocation(line: 0, scope: !348, inlinedAt: !1359)
!1361 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1359, atomGroup: 6, atomRank: 1)
!1362 = !DILocation(line: 0, scope: !357, inlinedAt: !1359)
!1363 = !DILocation(line: 309, column: 5, scope: !1221)
!1364 = !DILocation(line: 0, scope: !339, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 312, column: 5, scope: !1221)
!1366 = !DILocation(line: 0, scope: !348, inlinedAt: !1365)
!1367 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 6, atomRank: 1)
!1368 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 759, atomRank: 1)
!1369 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 764, atomRank: 1)
!1370 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 769, atomRank: 1)
!1371 = !DILocation(line: 0, scope: !357, inlinedAt: !1365)
!1372 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 774, atomRank: 1)
!1373 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 779, atomRank: 1)
!1374 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 784, atomRank: 1)
!1375 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1365, atomGroup: 789, atomRank: 1)
!1376 = !DILocation(line: 314, column: 32, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1378, file: !7, line: 313, column: 29)
!1378 = distinct !DILexicalBlock(scope: !1221, file: !7, line: 313, column: 5)
!1379 = !DILocation(line: 314, column: 50, scope: !1377)
!1380 = !DILocation(line: 314, column: 48, scope: !1377, atomGroup: 16, atomRank: 3)
!1381 = !DILocation(line: 314, column: 30, scope: !1377, atomGroup: 16, atomRank: 1)
!1382 = !DILocation(line: 314, column: 48, scope: !1377, atomGroup: 793, atomRank: 3)
!1383 = !DILocation(line: 314, column: 30, scope: !1377, atomGroup: 793, atomRank: 1)
!1384 = !DILocation(line: 314, column: 48, scope: !1377, atomGroup: 797, atomRank: 3)
!1385 = !DILocation(line: 314, column: 30, scope: !1377, atomGroup: 797, atomRank: 1)
!1386 = !DILocation(line: 314, column: 48, scope: !1377, atomGroup: 801, atomRank: 3)
!1387 = !DILocation(line: 314, column: 30, scope: !1377, atomGroup: 801, atomRank: 1)
!1388 = !DILocation(line: 314, column: 48, scope: !1377, atomGroup: 805, atomRank: 3)
!1389 = !DILocation(line: 314, column: 30, scope: !1377, atomGroup: 805, atomRank: 1)
!1390 = !DILocation(line: 316, column: 5, scope: !1221, atomGroup: 702, atomRank: 1)
!1391 = !DILocation(line: 0, scope: !367, inlinedAt: !1392)
!1392 = distinct !DILocation(line: 310, column: 16, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1394, file: !7, line: 309, column: 32)
!1394 = distinct !DILexicalBlock(scope: !1221, file: !7, line: 309, column: 5)
!1395 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !1392)
!1396 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !1392)
!1397 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !1392)
!1398 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1392, atomGroup: 1, atomRank: 2)
!1399 = !DILocation(line: 310, column: 13, scope: !1393, atomGroup: 10, atomRank: 2)
!1400 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1392, atomGroup: 885, atomRank: 2)
!1401 = !DILocation(line: 310, column: 13, scope: !1393, atomGroup: 886, atomRank: 2)
!1402 = !DILocation(line: 309, column: 28, scope: !1394, atomGroup: 887, atomRank: 2)
!1403 = !DILocation(line: 309, column: 19, scope: !1394, atomGroup: 888, atomRank: 1)
!1404 = !DILocation(line: 309, column: 5, scope: !1221, atomGroup: 889, atomRank: 1)
!1405 = distinct !{!1405, !1363, !1406}
!1406 = !DILocation(line: 311, column: 5, scope: !1221)
!1407 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1408, atomGroup: 2, atomRank: 2)
!1408 = distinct !DILocation(line: 317, column: 28, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1410, file: !7, line: 316, column: 30)
!1410 = distinct !DILexicalBlock(scope: !1221, file: !7, line: 316, column: 5)
!1411 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1408)
!1412 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1408, atomGroup: 1, atomRank: 2)
!1413 = !DILocation(line: 0, scope: !276, inlinedAt: !1408)
!1414 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !1408)
!1415 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !1408, atomGroup: 3, atomRank: 2)
!1416 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !1408)
!1417 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !1408)
!1418 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !1408, atomGroup: 4, atomRank: 2)
!1419 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !1408)
!1420 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !1408)
!1421 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !1408, atomGroup: 5, atomRank: 2)
!1422 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !1408)
!1423 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !1408, atomGroup: 6, atomRank: 2)
!1424 = !DILocation(line: 317, column: 9, scope: !1409)
!1425 = !DILocation(line: 317, column: 25, scope: !1409)
!1426 = !DILocation(line: 317, column: 25, scope: !1409, atomGroup: 22, atomRank: 2)
!1427 = !DILocation(line: 317, column: 25, scope: !1409, atomGroup: 22, atomRank: 1)
!1428 = !DILocation(line: 316, column: 26, scope: !1410, atomGroup: 23, atomRank: 2)
!1429 = !DILocation(line: 316, column: 19, scope: !1410, atomGroup: 20, atomRank: 1)
!1430 = !DILocation(line: 316, column: 5, scope: !1221, atomGroup: 21, atomRank: 1)
!1431 = distinct !{!1431, !1432, !1433}
!1432 = !DILocation(line: 316, column: 5, scope: !1221)
!1433 = !DILocation(line: 318, column: 5, scope: !1221)
!1434 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1408, atomGroup: 2, atomRank: 1)
!1435 = !DILocation(line: 319, column: 5, scope: !1221)
!1436 = !DILocation(line: 320, column: 5, scope: !1221, atomGroup: 26, atomRank: 1)
!1437 = distinct !DISubprogram(name: "OldPass_GetText", scope: !7, file: !7, line: 324, type: !1438, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1438 = !DISubroutineType(types: !1439)
!1439 = !{!455}
!1440 = !DILocation(line: 325, column: 5, scope: !1437, atomGroup: 1, atomRank: 1)
!1441 = distinct !DISubprogram(name: "OldPass_RandomChar", scope: !7, file: !7, line: 329, type: !1442, scopeLine: 329, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1444, keyInstructions: true)
!1442 = !DISubroutineType(types: !1443)
!1443 = !{null, !528}
!1444 = !{!1445, !1446}
!1445 = !DILocalVariable(name: "out", arg: 1, scope: !1441, file: !7, line: 329, type: !528)
!1446 = !DILocalVariable(name: "i", scope: !1441, file: !7, line: 330, type: !143)
!1447 = !DILocation(line: 0, scope: !1441)
!1448 = !DILocation(line: 332, column: 19, scope: !1441)
!1449 = !DILocation(line: 332, column: 31, scope: !1441, atomGroup: 1, atomRank: 2)
!1450 = !DILocation(line: 332, column: 17, scope: !1441, atomGroup: 1, atomRank: 1)
!1451 = !DILocation(line: 334, column: 24, scope: !1452)
!1452 = distinct !DILexicalBlock(scope: !1453, file: !7, line: 333, column: 29)
!1453 = distinct !DILexicalBlock(scope: !1441, file: !7, line: 333, column: 5)
!1454 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 5, atomRank: 2)
!1455 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 5, atomRank: 1)
!1456 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 811, atomRank: 2)
!1457 = !DILocation(line: 334, column: 9, scope: !1452)
!1458 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 811, atomRank: 1)
!1459 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 815, atomRank: 2)
!1460 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 815, atomRank: 1)
!1461 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 819, atomRank: 2)
!1462 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 819, atomRank: 1)
!1463 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 823, atomRank: 2)
!1464 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 823, atomRank: 1)
!1465 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 827, atomRank: 2)
!1466 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 827, atomRank: 1)
!1467 = !DILocation(line: 334, column: 36, scope: !1452, atomGroup: 831, atomRank: 2)
!1468 = !DILocation(line: 334, column: 22, scope: !1452, atomGroup: 831, atomRank: 1)
!1469 = !DILocation(line: 336, column: 18, scope: !1441)
!1470 = !DILocation(line: 336, column: 30, scope: !1441, atomGroup: 8, atomRank: 2)
!1471 = !DILocation(line: 336, column: 10, scope: !1441)
!1472 = !DILocation(line: 336, column: 16, scope: !1441, atomGroup: 8, atomRank: 1)
!1473 = !DILocation(line: 337, column: 18, scope: !1441)
!1474 = !DILocation(line: 337, column: 30, scope: !1441, atomGroup: 9, atomRank: 2)
!1475 = !DILocation(line: 337, column: 10, scope: !1441)
!1476 = !DILocation(line: 337, column: 16, scope: !1441, atomGroup: 9, atomRank: 1)
!1477 = !DILocation(line: 338, column: 18, scope: !1441)
!1478 = !DILocation(line: 338, column: 30, scope: !1441, atomGroup: 10, atomRank: 2)
!1479 = !DILocation(line: 338, column: 10, scope: !1441)
!1480 = !DILocation(line: 338, column: 16, scope: !1441, atomGroup: 10, atomRank: 1)
!1481 = !DILocation(line: 339, column: 1, scope: !1441, atomGroup: 11, atomRank: 1)
!1482 = distinct !DISubprogram(name: "OldPass_RandomShort", scope: !7, file: !7, line: 342, type: !1483, scopeLine: 342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1485, keyInstructions: true)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{null, !771}
!1485 = !{!1486}
!1486 = !DILocalVariable(name: "out", arg: 1, scope: !1482, file: !7, line: 342, type: !771)
!1487 = !DILocation(line: 0, scope: !1482)
!1488 = !DILocation(line: 343, column: 19, scope: !1482)
!1489 = !DILocation(line: 343, column: 31, scope: !1482, atomGroup: 1, atomRank: 2)
!1490 = !DILocation(line: 343, column: 17, scope: !1482, atomGroup: 1, atomRank: 1)
!1491 = !DILocation(line: 344, column: 18, scope: !1482)
!1492 = !DILocation(line: 344, column: 30, scope: !1482, atomGroup: 2, atomRank: 2)
!1493 = !DILocation(line: 344, column: 10, scope: !1482)
!1494 = !DILocation(line: 344, column: 16, scope: !1482, atomGroup: 2, atomRank: 1)
!1495 = !DILocation(line: 345, column: 18, scope: !1482)
!1496 = !DILocation(line: 345, column: 30, scope: !1482, atomGroup: 3, atomRank: 2)
!1497 = !DILocation(line: 345, column: 10, scope: !1482)
!1498 = !DILocation(line: 345, column: 16, scope: !1482, atomGroup: 3, atomRank: 1)
!1499 = !DILocation(line: 346, column: 20, scope: !1482)
!1500 = !DILocation(line: 346, column: 32, scope: !1482)
!1501 = !DILocation(line: 346, column: 43, scope: !1482, atomGroup: 4, atomRank: 2)
!1502 = !DILocation(line: 346, column: 10, scope: !1482)
!1503 = !DILocation(line: 346, column: 17, scope: !1482, atomGroup: 4, atomRank: 1)
!1504 = !DILocation(line: 347, column: 18, scope: !1482)
!1505 = !DILocation(line: 347, column: 30, scope: !1482, atomGroup: 5, atomRank: 2)
!1506 = !DILocation(line: 347, column: 10, scope: !1482)
!1507 = !DILocation(line: 347, column: 16, scope: !1482, atomGroup: 5, atomRank: 1)
!1508 = !DILocation(line: 348, column: 18, scope: !1482)
!1509 = !DILocation(line: 348, column: 30, scope: !1482, atomGroup: 6, atomRank: 2)
!1510 = !DILocation(line: 348, column: 10, scope: !1482)
!1511 = !DILocation(line: 348, column: 16, scope: !1482, atomGroup: 6, atomRank: 1)
!1512 = !DILocation(line: 349, column: 1, scope: !1482, atomGroup: 7, atomRank: 1)
!1513 = distinct !DISubprogram(name: "OldPass_GetDebugTextA", scope: !7, file: !7, line: 352, type: !1438, scopeLine: 352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1514 = !DILocation(line: 353, column: 5, scope: !1513, atomGroup: 1, atomRank: 1)
!1515 = distinct !DISubprogram(name: "OldPass_GetDebugTextB", scope: !7, file: !7, line: 357, type: !1438, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1516 = !DILocation(line: 358, column: 5, scope: !1515, atomGroup: 1, atomRank: 1)
