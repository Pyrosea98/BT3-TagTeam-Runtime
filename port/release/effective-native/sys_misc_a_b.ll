; ModuleID = '/src/src/sys/misc_a_b.c'
source_filename = "/src/src/sys/misc_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gChrPassMtIndex = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gChrPassMtState = external local_unnamed_addr global [624 x i32], align 16
@gChrPassBits = external local_unnamed_addr global [32 x i8], align 16
@.str = private unnamed_addr constant [2 x i8] c"Q\00", align 1, !dbg !5
@.str.1 = private unnamed_addr constant [2 x i8] c"R\00", align 1, !dbg !12
@.str.2 = private unnamed_addr constant [2 x i8] c"S\00", align 1, !dbg !14
@.str.3 = private unnamed_addr constant [2 x i8] c"T\00", align 1, !dbg !16
@.str.4 = private unnamed_addr constant [2 x i8] c"2\00", align 1, !dbg !18
@.str.5 = private unnamed_addr constant [2 x i8] c"V\00", align 1, !dbg !20
@.str.6 = private unnamed_addr constant [2 x i8] c"W\00", align 1, !dbg !22
@.str.7 = private unnamed_addr constant [2 x i8] c"X\00", align 1, !dbg !24
@.str.8 = private unnamed_addr constant [2 x i8] c"1\00", align 1, !dbg !26
@.str.9 = private unnamed_addr constant [2 x i8] c"J\00", align 1, !dbg !28
@.str.10 = private unnamed_addr constant [2 x i8] c"K\00", align 1, !dbg !30
@.str.11 = private unnamed_addr constant [2 x i8] c"L\00", align 1, !dbg !32
@.str.12 = private unnamed_addr constant [2 x i8] c"M\00", align 1, !dbg !34
@.str.13 = private unnamed_addr constant [2 x i8] c"N\00", align 1, !dbg !36
@.str.14 = private unnamed_addr constant [2 x i8] c"5\00", align 1, !dbg !38
@.str.15 = private unnamed_addr constant [2 x i8] c"P\00", align 1, !dbg !40
@.str.16 = private unnamed_addr constant [2 x i8] c"0\00", align 1, !dbg !42
@.str.17 = private unnamed_addr constant [2 x i8] c"B\00", align 1, !dbg !44
@.str.18 = private unnamed_addr constant [2 x i8] c"C\00", align 1, !dbg !46
@.str.19 = private unnamed_addr constant [2 x i8] c"D\00", align 1, !dbg !48
@.str.20 = private unnamed_addr constant [2 x i8] c"3\00", align 1, !dbg !50
@.str.21 = private unnamed_addr constant [2 x i8] c"F\00", align 1, !dbg !52
@.str.22 = private unnamed_addr constant [2 x i8] c"G\00", align 1, !dbg !54
@.str.23 = private unnamed_addr constant [2 x i8] c"H\00", align 1, !dbg !56
@.str.24 = private unnamed_addr constant [2 x i8] c"Y\00", align 1, !dbg !58
@.str.25 = private unnamed_addr constant [2 x i8] c"Z\00", align 1, !dbg !60
@.str.26 = private unnamed_addr constant [2 x i8] c"4\00", align 1, !dbg !62
@.str.27 = private unnamed_addr constant [2 x i8] c"b\00", align 1, !dbg !64
@.str.28 = private unnamed_addr constant [2 x i8] c"c\00", align 1, !dbg !66
@.str.29 = private unnamed_addr constant [2 x i8] c"d\00", align 1, !dbg !68
@.str.30 = private unnamed_addr constant [2 x i8] c"9\00", align 1, !dbg !70
@.str.31 = private unnamed_addr constant [2 x i8] c"f\00", align 1, !dbg !72
@.str.32 = private unnamed_addr constant [2 x i8] c"w\00", align 1, !dbg !74
@.str.33 = private unnamed_addr constant [2 x i8] c"x\00", align 1, !dbg !76
@.str.34 = private unnamed_addr constant [2 x i8] c"y\00", align 1, !dbg !78
@.str.35 = private unnamed_addr constant [2 x i8] c"z\00", align 1, !dbg !80
@.str.36 = private unnamed_addr constant [2 x i8] c"!\00", align 1, !dbg !82
@.str.37 = private unnamed_addr constant [2 x i8] c"#\00", align 1, !dbg !84
@.str.38 = private unnamed_addr constant [2 x i8] c"$\00", align 1, !dbg !86
@.str.39 = private unnamed_addr constant [2 x i8] c"%\00", align 1, !dbg !88
@.str.40 = private unnamed_addr constant [2 x i8] c"6\00", align 1, !dbg !90
@.str.41 = private unnamed_addr constant [2 x i8] c"p\00", align 1, !dbg !92
@.str.42 = private unnamed_addr constant [2 x i8] c"q\00", align 1, !dbg !94
@.str.43 = private unnamed_addr constant [2 x i8] c"r\00", align 1, !dbg !96
@.str.44 = private unnamed_addr constant [2 x i8] c"s\00", align 1, !dbg !98
@.str.45 = private unnamed_addr constant [2 x i8] c"t\00", align 1, !dbg !100
@.str.46 = private unnamed_addr constant [2 x i8] c"8\00", align 1, !dbg !102
@.str.47 = private unnamed_addr constant [2 x i8] c"v\00", align 1, !dbg !104
@.str.48 = private unnamed_addr constant [2 x i8] c"g\00", align 1, !dbg !106
@.str.49 = private unnamed_addr constant [2 x i8] c"h\00", align 1, !dbg !108
@.str.50 = private unnamed_addr constant [2 x i8] c"7\00", align 1, !dbg !110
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
@gChrPassText = external global [48 x i8], align 16
@__const.ChrPass_TextToBits.charset = private unnamed_addr constant [64 x i32] [i32 ptrtoint (ptr @.str to i32), i32 ptrtoint (ptr @.str.1 to i32), i32 ptrtoint (ptr @.str.2 to i32), i32 ptrtoint (ptr @.str.3 to i32), i32 ptrtoint (ptr @.str.4 to i32), i32 ptrtoint (ptr @.str.5 to i32), i32 ptrtoint (ptr @.str.6 to i32), i32 ptrtoint (ptr @.str.7 to i32), i32 ptrtoint (ptr @.str.8 to i32), i32 ptrtoint (ptr @.str.9 to i32), i32 ptrtoint (ptr @.str.10 to i32), i32 ptrtoint (ptr @.str.11 to i32), i32 ptrtoint (ptr @.str.12 to i32), i32 ptrtoint (ptr @.str.13 to i32), i32 ptrtoint (ptr @.str.14 to i32), i32 ptrtoint (ptr @.str.15 to i32), i32 ptrtoint (ptr @.str.16 to i32), i32 ptrtoint (ptr @.str.17 to i32), i32 ptrtoint (ptr @.str.18 to i32), i32 ptrtoint (ptr @.str.19 to i32), i32 ptrtoint (ptr @.str.20 to i32), i32 ptrtoint (ptr @.str.21 to i32), i32 ptrtoint (ptr @.str.22 to i32), i32 ptrtoint (ptr @.str.23 to i32), i32 ptrtoint (ptr @.str.24 to i32), i32 ptrtoint (ptr @.str.25 to i32), i32 ptrtoint (ptr @.str.26 to i32), i32 ptrtoint (ptr @.str.27 to i32), i32 ptrtoint (ptr @.str.28 to i32), i32 ptrtoint (ptr @.str.29 to i32), i32 ptrtoint (ptr @.str.30 to i32), i32 ptrtoint (ptr @.str.31 to i32), i32 ptrtoint (ptr @.str.32 to i32), i32 ptrtoint (ptr @.str.33 to i32), i32 ptrtoint (ptr @.str.34 to i32), i32 ptrtoint (ptr @.str.35 to i32), i32 ptrtoint (ptr @.str.36 to i32), i32 ptrtoint (ptr @.str.37 to i32), i32 ptrtoint (ptr @.str.38 to i32), i32 ptrtoint (ptr @.str.39 to i32), i32 ptrtoint (ptr @.str.40 to i32), i32 ptrtoint (ptr @.str.41 to i32), i32 ptrtoint (ptr @.str.42 to i32), i32 ptrtoint (ptr @.str.43 to i32), i32 ptrtoint (ptr @.str.44 to i32), i32 ptrtoint (ptr @.str.45 to i32), i32 ptrtoint (ptr @.str.46 to i32), i32 ptrtoint (ptr @.str.47 to i32), i32 ptrtoint (ptr @.str.48 to i32), i32 ptrtoint (ptr @.str.49 to i32), i32 ptrtoint (ptr @.str.50 to i32), i32 ptrtoint (ptr @.str.51 to i32), i32 ptrtoint (ptr @.str.52 to i32), i32 ptrtoint (ptr @.str.53 to i32), i32 ptrtoint (ptr @.str.54 to i32), i32 ptrtoint (ptr @.str.55 to i32), i32 ptrtoint (ptr @.str.56 to i32), i32 ptrtoint (ptr @.str.57 to i32), i32 ptrtoint (ptr @.str.58 to i32), i32 ptrtoint (ptr @.str.59 to i32), i32 ptrtoint (ptr @.str.60 to i32), i32 ptrtoint (ptr @.str.61 to i32), i32 ptrtoint (ptr @.str.62 to i32), i32 ptrtoint (ptr @.str.63 to i32)], align 16
@.str.64 = private unnamed_addr constant [10 x i8] c"No Debug\0A\00", align 1, !dbg !138

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrPass_MtSeed(i32 noundef %0) local_unnamed_addr #0 !dbg !154 {
    #dbg_value(i32 %0, !160, !DIExpression(), !162)
  store i32 %0, ptr @gChrPassMtState, align 16, !dbg !163
    #dbg_value(i32 1, !161, !DIExpression(), !162)
  br label %2, !dbg !164

2:                                                ; preds = %13, %1
  %3 = phi i32 [ %0, %1 ], [ %19, %13 ], !dbg !165
  %4 = phi i64 [ 1, %1 ], [ %20, %13 ]
    #dbg_value(i64 %4, !161, !DIExpression(), !162)
  %5 = getelementptr i32, ptr @gChrPassMtState, i64 %4, !dbg !165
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
  %14 = getelementptr i32, ptr @gChrPassMtState, i64 %11, !dbg !165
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
  store i32 1, ptr @gChrPassMtIndex, align 4, !dbg !183
  ret void, !dbg !184
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrPass_MtSeedByArray(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !185 {
    #dbg_value(ptr %0, !190, !DIExpression(), !195)
    #dbg_value(i32 %1, !191, !DIExpression(), !195)
    #dbg_value(i32 1, !192, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
    #dbg_value(i32 %23, !194, !DIExpression(), !195)
    #dbg_value(i32 19650218, !160, !DIExpression(), !196)
  store i32 19650218, ptr @gChrPassMtState, align 16, !dbg !198
    #dbg_value(i32 1, !161, !DIExpression(), !196)
  br label %3, !dbg !199

3:                                                ; preds = %14, %2
  %4 = phi i32 [ 19650218, %2 ], [ %20, %14 ], !dbg !200
  %5 = phi i64 [ 1, %2 ], [ %21, %14 ]
    #dbg_value(i64 %5, !161, !DIExpression(), !196)
  %6 = getelementptr i32, ptr @gChrPassMtState, i64 %5, !dbg !200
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
  %15 = getelementptr i32, ptr @gChrPassMtState, i64 %12, !dbg !200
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
  store i32 1, ptr @gChrPassMtIndex, align 4, !dbg !217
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
  %29 = getelementptr inbounds i32, ptr @gChrPassMtState, i64 %28, !dbg !219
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
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gChrPassMtState, i64 2492), align 4, !dbg !236
  store i32 %46, ptr @gChrPassMtState, align 16, !dbg !238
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
  %57 = getelementptr inbounds i32, ptr @gChrPassMtState, i64 %56, !dbg !250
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
  %69 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gChrPassMtState, i64 2492), align 4, !dbg !264
  store i32 %69, ptr @gChrPassMtState, align 16, !dbg !266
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
define dso_local i32 @ChrPass_MtNext() local_unnamed_addr #3 !dbg !276 {
  %1 = load i32, ptr @gChrPassMtIndex, align 4, !dbg !281
  %2 = add nsw i32 %1, 1, !dbg !282
  store i32 %2, ptr @gChrPassMtIndex, align 4, !dbg !283
  %3 = sext i32 %1 to i64, !dbg !284
  %4 = getelementptr inbounds i32, ptr @gChrPassMtState, i64 %3, !dbg !284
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
define dso_local void @ChrPass_ClearBits() local_unnamed_addr #4 !dbg !298 {
    #dbg_value(i32 0, !302, !DIExpression(), !303)
    #dbg_value(i64 0, !302, !DIExpression(), !303)
  store i8 0, ptr @gChrPassBits, align 16, !dbg !304
    #dbg_value(i64 1, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 1), align 1, !dbg !307
    #dbg_value(i64 2, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 2), align 2, !dbg !308
    #dbg_value(i64 3, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 3), align 1, !dbg !309
    #dbg_value(i64 4, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !310
    #dbg_value(i64 5, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 5), align 1, !dbg !311
    #dbg_value(i64 6, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 6), align 2, !dbg !312
    #dbg_value(i64 7, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 7), align 1, !dbg !313
    #dbg_value(i64 8, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 8), align 8, !dbg !314
    #dbg_value(i64 9, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 9), align 1, !dbg !315
    #dbg_value(i64 10, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 10), align 2, !dbg !316
    #dbg_value(i64 11, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 11), align 1, !dbg !317
    #dbg_value(i64 12, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 12), align 4, !dbg !318
    #dbg_value(i64 13, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 13), align 1, !dbg !319
    #dbg_value(i64 14, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !320
    #dbg_value(i64 15, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !321
    #dbg_value(i64 16, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 16), align 16, !dbg !322
    #dbg_value(i64 17, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 17), align 1, !dbg !323
    #dbg_value(i64 18, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 18), align 2, !dbg !324
    #dbg_value(i64 19, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 19), align 1, !dbg !325
    #dbg_value(i64 20, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 20), align 4, !dbg !326
    #dbg_value(i64 21, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 21), align 1, !dbg !327
    #dbg_value(i64 22, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 22), align 2, !dbg !328
    #dbg_value(i64 23, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 23), align 1, !dbg !329
    #dbg_value(i64 24, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !330
    #dbg_value(i64 25, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 25), align 1, !dbg !331
    #dbg_value(i64 26, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 26), align 2, !dbg !332
    #dbg_value(i64 27, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 27), align 1, !dbg !333
    #dbg_value(i64 28, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 28), align 4, !dbg !334
    #dbg_value(i64 29, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 29), align 1, !dbg !335
    #dbg_value(i64 30, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 30), align 2, !dbg !336
    #dbg_value(i64 31, !302, !DIExpression(), !303)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 31), align 1, !dbg !337
    #dbg_value(i64 32, !302, !DIExpression(), !303)
  ret void, !dbg !338
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrPass_PutBits(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !339 {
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
  %15 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %14, !dbg !358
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
define dso_local range(i32 0, 2) i32 @ChrPass_GetBit(i32 noundef %0) local_unnamed_addr #5 !dbg !367 {
    #dbg_value(i32 %0, !371, !DIExpression(), !372)
  %2 = sdiv i32 %0, 8, !dbg !373
  %3 = sext i32 %2 to i64, !dbg !374
  %4 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %3, !dbg !374
  %5 = load i8, ptr %4, align 1, !dbg !374
  %6 = zext i8 %5 to i32, !dbg !374
  %7 = and i32 %0, 7, !dbg !375
  %8 = lshr i32 %6, %7, !dbg !375
  %9 = and i32 %8, 1, !dbg !376
  ret i32 %9, !dbg !377
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ChrPass_GetBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !378 {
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
  %10 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %9, !dbg !395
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
define dso_local void @ChrPass_BitsToText(i32 noundef %0) local_unnamed_addr #2 !dbg !407 {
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
  %12 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %11, !dbg !432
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
  %21 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %20, !dbg !432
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
  %34 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %33, !dbg !432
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
  %46 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %45, !dbg !432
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
  %58 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %57, !dbg !432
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
  %70 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %69, !dbg !432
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
  %79 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.ChrPass_TextToBits.charset, i64 %78, !dbg !441
  %80 = load ptr addrspace(271), ptr %79, align 4, !dbg !441
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !442
  %82 = getelementptr inbounds nuw i8, ptr @gChrPassText, i64 %7, !dbg !443
  store i8 %81, ptr %82, align 1, !dbg !444
  %83 = add nuw nsw i64 %7, 1, !dbg !445
  %84 = getelementptr inbounds nuw i8, ptr @gChrPassText, i64 %83, !dbg !446
  store i8 0, ptr %84, align 1, !dbg !447
    #dbg_value(i64 %83, !417, !DIExpression(), !420)
  %85 = icmp eq i64 %83, %5, !dbg !424
  br i1 %85, label %86, label %6, !dbg !448, !llvm.loop !449

86:                                               ; preds = %6, %1
  ret void, !dbg !451
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ChrPass_TextToBits(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !452 {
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
  %11 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.ChrPass_TextToBits.charset, i64 %10, !dbg !469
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
  %24 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %23, !dbg !482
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
  %38 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %37, !dbg !482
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
  %52 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %51, !dbg !482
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
  %66 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %65, !dbg !482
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
  %80 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %79, !dbg !482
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
  %94 = getelementptr inbounds i8, ptr @gChrPassBits, i64 %93, !dbg !482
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
  %104 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.ChrPass_TextToBits.charset, i64 %103, !dbg !469
  %105 = load ptr addrspace(271), ptr %104, align 4, !dbg !469
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !473
  %107 = icmp eq i8 %6, %106, !dbg !502
  br i1 %107, label %15, label %108, !dbg !503

108:                                              ; preds = %102
  %109 = or disjoint i64 %10, 2, !dbg !504
    #dbg_value(i64 %109, !461, !DIExpression(), !462)
  %110 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.ChrPass_TextToBits.charset, i64 %109, !dbg !469
  %111 = load ptr addrspace(271), ptr %110, align 8, !dbg !469
  %112 = load i8, ptr addrspace(271) %111, align 1, !dbg !473
  %113 = icmp eq i8 %6, %112, !dbg !505
  br i1 %113, label %15, label %114, !dbg !506

114:                                              ; preds = %108
  %115 = or disjoint i64 %10, 3, !dbg !507
    #dbg_value(i64 %115, !461, !DIExpression(), !462)
  %116 = getelementptr inbounds nuw ptr addrspace(271), ptr @__const.ChrPass_TextToBits.charset, i64 %115, !dbg !469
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
define dso_local void @ChrPass_Nop() local_unnamed_addr #7 !dbg !523 {
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ChrPass_Decode(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #8 !dbg !525 {
  %3 = alloca [4 x i32], align 16, !DIAssignID !547
    #dbg_value(ptr %0, !541, !DIExpression(), !548)
    #dbg_value(ptr %1, !542, !DIExpression(), !548)
  %4 = tail call i32 @strlen(ptr noundef %1) #11, !dbg !549
  %5 = icmp eq i32 %4, 34, !dbg !551
  br i1 %5, label %6, label %332, !dbg !552

6:                                                ; preds = %2
    #dbg_value(i64 0, !302, !DIExpression(), !553)
  store i8 0, ptr @gChrPassBits, align 16, !dbg !555
    #dbg_value(i64 1, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 1), align 1, !dbg !556
    #dbg_value(i64 2, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 2), align 2, !dbg !557
    #dbg_value(i64 3, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 3), align 1, !dbg !558
    #dbg_value(i64 4, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !559
    #dbg_value(i64 5, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 5), align 1, !dbg !560
    #dbg_value(i64 6, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 6), align 2, !dbg !561
    #dbg_value(i64 7, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 7), align 1, !dbg !562
    #dbg_value(i64 8, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 8), align 8, !dbg !563
    #dbg_value(i64 9, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 9), align 1, !dbg !564
    #dbg_value(i64 10, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 10), align 2, !dbg !565
    #dbg_value(i64 11, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 11), align 1, !dbg !566
    #dbg_value(i64 12, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 12), align 4, !dbg !567
    #dbg_value(i64 13, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 13), align 1, !dbg !568
    #dbg_value(i64 14, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !569
    #dbg_value(i64 15, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !570
    #dbg_value(i64 16, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 16), align 16, !dbg !571
    #dbg_value(i64 17, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 17), align 1, !dbg !572
    #dbg_value(i64 18, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 18), align 2, !dbg !573
    #dbg_value(i64 19, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 19), align 1, !dbg !574
    #dbg_value(i64 20, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 20), align 4, !dbg !575
    #dbg_value(i64 21, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 21), align 1, !dbg !576
    #dbg_value(i64 22, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 22), align 2, !dbg !577
    #dbg_value(i64 23, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 23), align 1, !dbg !578
    #dbg_value(i64 24, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !579
    #dbg_value(i64 25, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 25), align 1, !dbg !580
    #dbg_value(i64 26, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 26), align 2, !dbg !581
    #dbg_value(i64 27, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 27), align 1, !dbg !582
    #dbg_value(i64 28, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 28), align 4, !dbg !583
    #dbg_value(i64 29, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 29), align 1, !dbg !584
    #dbg_value(i64 30, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 30), align 2, !dbg !585
    #dbg_value(i64 31, !302, !DIExpression(), !553)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 31), align 1, !dbg !586
    #dbg_value(i64 32, !302, !DIExpression(), !553)
  tail call void @ChrPass_TextToBits(ptr noundef %1) #12, !dbg !587
    #dbg_value(i32 0, !382, !DIExpression(), !588)
    #dbg_value(i32 32, !383, !DIExpression(), !588)
    #dbg_value(i32 0, !384, !DIExpression(), !588)
    #dbg_value(i32 0, !385, !DIExpression(), !588)
  br label %7, !dbg !590

7:                                                ; preds = %7, %6
  %8 = phi i32 [ 0, %6 ], [ %27, %7 ]
  %9 = phi i32 [ 0, %6 ], [ %26, %7 ]
    #dbg_value(i32 %8, !385, !DIExpression(), !588)
    #dbg_value(i32 %9, !384, !DIExpression(), !588)
    #dbg_value(i32 %8, !371, !DIExpression(), !591)
  %10 = lshr i32 %8, 3, !dbg !593
  %11 = zext nneg i32 %10 to i64, !dbg !594
  %12 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %11, !dbg !594
  %13 = load i8, ptr %12, align 1, !dbg !594
  %14 = zext i8 %13 to i32, !dbg !594
  %15 = and i32 %8, 6, !dbg !595
  %16 = lshr i32 %14, %15, !dbg !595
  %17 = and i32 %16, 1, !dbg !596
  %18 = shl nuw i32 %17, %8, !dbg !597
  %19 = or i32 %18, %9, !dbg !598
    #dbg_value(i32 %19, !384, !DIExpression(), !588)
  %20 = or disjoint i32 %8, 1, !dbg !599
    #dbg_value(i32 %20, !385, !DIExpression(), !588)
    #dbg_value(i32 %20, !371, !DIExpression(), !591)
  %21 = zext i8 %13 to i32, !dbg !594
  %22 = and i32 %20, 7, !dbg !595
  %23 = lshr i32 %21, %22, !dbg !595
  %24 = and i32 %23, 1, !dbg !600
  %25 = shl nuw i32 %24, %20, !dbg !597
  %26 = or i32 %25, %19, !dbg !601
    #dbg_value(i32 %26, !384, !DIExpression(), !588)
  %27 = add nuw nsw i32 %8, 2, !dbg !602
    #dbg_value(i32 %27, !385, !DIExpression(), !588)
  %28 = icmp eq i32 %27, 32, !dbg !603
  br i1 %28, label %29, label %7, !dbg !604, !llvm.loop !605

29:                                               ; preds = %7
    #dbg_value(i32 %26, !545, !DIExpression(), !548)
    #dbg_assign(i1 poison, !608, !DIExpression(), !547, ptr %3, !DIExpression(), !615)
    #dbg_value(i32 %26, !611, !DIExpression(), !615)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !617
  store i32 %26, ptr %3, align 16, !dbg !618, !DIAssignID !619
    #dbg_assign(i32 %26, !608, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !619, ptr %3, !DIExpression(), !615)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !620
  %31 = shl i32 %26, 1, !dbg !621
  store i32 %31, ptr %30, align 4, !dbg !618, !DIAssignID !622
    #dbg_assign(i32 %31, !608, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !622, ptr %30, !DIExpression(), !615)
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !620
  %33 = mul i32 %26, 3, !dbg !623
  store i32 %33, ptr %32, align 8, !dbg !618, !DIAssignID !624
    #dbg_assign(i32 %33, !608, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !624, ptr %32, !DIExpression(), !615)
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !620
  %35 = shl i32 %26, 2, !dbg !625
  store i32 %35, ptr %34, align 4, !dbg !618, !DIAssignID !626
    #dbg_assign(i32 %35, !608, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !626, ptr %34, !DIExpression(), !615)
  call void @ChrPass_MtSeedByArray(ptr noundef nonnull %3, i32 noundef 4) #12, !dbg !627
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !628
    #dbg_value(i32 4, !543, !DIExpression(), !548)
  %36 = load i32, ptr @gChrPassMtIndex, align 4
  %37 = sext i32 %36 to i64, !dbg !629
  br label %40, !dbg !629

38:                                               ; preds = %40
  %39 = trunc nsw i64 %43 to i32, !dbg !630
  store i32 %39, ptr @gChrPassMtIndex, align 4, !dbg !630
    #dbg_value(i32 0, !544, !DIExpression(), !548)
    #dbg_value(i32 0, !543, !DIExpression(), !548)
  br label %90, !dbg !634

40:                                               ; preds = %29, %40
  %41 = phi i64 [ %37, %29 ], [ %43, %40 ]
  %42 = phi i64 [ 4, %29 ], [ %60, %40 ]
    #dbg_value(i64 %42, !543, !DIExpression(), !548)
  %43 = add nsw i64 %41, 1, !dbg !635
  %44 = getelementptr inbounds i32, ptr @gChrPassMtState, i64 %41, !dbg !636
  %45 = load i32, ptr %44, align 4, !dbg !637
    #dbg_value(i32 %45, !280, !DIExpression(), !638)
  %46 = lshr i32 %45, 11, !dbg !639
  %47 = xor i32 %46, %45, !dbg !640
    #dbg_value(i32 %47, !280, !DIExpression(), !638)
  %48 = shl i32 %47, 7, !dbg !641
  %49 = and i32 %48, -1658038656, !dbg !642
  %50 = xor i32 %49, %47, !dbg !643
    #dbg_value(i32 %50, !280, !DIExpression(), !638)
  %51 = shl i32 %50, 15, !dbg !644
  %52 = and i32 %51, 63176704, !dbg !645
  %53 = xor i32 %52, %50, !dbg !646
    #dbg_value(!DIArgList(i32 %51, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !638)
  %54 = lshr i32 %53, 18, !dbg !647
  %55 = xor i32 %54, %50, !dbg !648
    #dbg_value(!DIArgList(i32 %53, i32 %50), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !638)
  %56 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %42, !dbg !649
  %57 = load i8, ptr %56, align 1, !dbg !650
  %58 = trunc i32 %55 to i8, !dbg !651
  %59 = xor i8 %57, %58, !dbg !651
  store i8 %59, ptr %56, align 1, !dbg !652
  %60 = add nuw nsw i64 %42, 1, !dbg !653
    #dbg_value(i64 %60, !543, !DIExpression(), !548)
  %61 = icmp eq i64 %60, 26, !dbg !654
  br i1 %61, label %38, label %40, !dbg !655, !llvm.loop !656

62:                                               ; preds = %90
    #dbg_value(i32 0, !385, !DIExpression(), !659)
    #dbg_value(i32 0, !384, !DIExpression(), !659)
    #dbg_value(i32 119, !371, !DIExpression(), !662)
  %63 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !664
  %64 = lshr i8 %63, 7, !dbg !665
  %65 = zext nneg i8 %64 to i32, !dbg !665
    #dbg_value(i32 %65, !384, !DIExpression(), !659)
    #dbg_value(i32 1, !385, !DIExpression(), !659)
    #dbg_value(i32 120, !371, !DIExpression(), !662)
  %66 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !664
  %67 = zext i8 %66 to i32, !dbg !664
  %68 = shl nuw nsw i32 %67, 1, !dbg !666
  %69 = and i32 %68, 2, !dbg !666
  %70 = or disjoint i32 %69, %65, !dbg !667
    #dbg_value(i32 %70, !384, !DIExpression(), !659)
    #dbg_value(i32 2, !385, !DIExpression(), !659)
    #dbg_value(i32 121, !371, !DIExpression(), !662)
  %71 = shl nuw nsw i32 %67, 1, !dbg !666
  %72 = and i32 %71, 4, !dbg !666
  %73 = or disjoint i32 %72, %70, !dbg !668
    #dbg_value(i32 %73, !384, !DIExpression(), !659)
    #dbg_value(i32 3, !385, !DIExpression(), !659)
    #dbg_value(i32 122, !371, !DIExpression(), !662)
  %74 = shl nuw nsw i32 %67, 1, !dbg !666
  %75 = and i32 %74, 8, !dbg !666
  %76 = or disjoint i32 %75, %73, !dbg !669
    #dbg_value(i32 %76, !384, !DIExpression(), !659)
    #dbg_value(i32 4, !385, !DIExpression(), !659)
    #dbg_value(i32 123, !371, !DIExpression(), !662)
  %77 = shl nuw nsw i32 %67, 1, !dbg !666
  %78 = and i32 %77, 16, !dbg !666
  %79 = or disjoint i32 %78, %76, !dbg !670
    #dbg_value(i32 %79, !384, !DIExpression(), !659)
    #dbg_value(i32 5, !385, !DIExpression(), !659)
    #dbg_value(i32 124, !371, !DIExpression(), !662)
  %80 = shl nuw nsw i32 %67, 1, !dbg !666
  %81 = and i32 %80, 32, !dbg !666
  %82 = or i32 %81, %79, !dbg !671
    #dbg_value(i32 %82, !384, !DIExpression(), !659)
    #dbg_value(i32 6, !385, !DIExpression(), !659)
    #dbg_value(i32 125, !371, !DIExpression(), !662)
  %83 = shl nuw nsw i32 %67, 1, !dbg !666
  %84 = and i32 %83, 64, !dbg !666
  %85 = or i32 %84, %82, !dbg !672
    #dbg_value(i32 %85, !384, !DIExpression(), !659)
    #dbg_value(i32 7, !385, !DIExpression(), !659)
    #dbg_value(i32 126, !371, !DIExpression(), !662)
  %86 = shl nuw nsw i32 %67, 1, !dbg !666
  %87 = and i32 %86, 128, !dbg !666
  %88 = or i32 %87, %85, !dbg !673
    #dbg_value(i32 %88, !384, !DIExpression(), !659)
    #dbg_value(i32 8, !385, !DIExpression(), !659)
  %89 = icmp eq i32 %101, %88, !dbg !674
  br i1 %89, label %143, label %332, !dbg !675

90:                                               ; preds = %103, %38
  %91 = phi i32 [ 0, %38 ], [ %109, %103 ]
  %92 = phi i32 [ 0, %38 ], [ %110, %103 ]
    #dbg_value(i32 %91, !544, !DIExpression(), !548)
    #dbg_value(i32 %92, !543, !DIExpression(), !548)
    #dbg_value(i32 %92, !371, !DIExpression(), !676)
  %93 = lshr i32 %92, 3, !dbg !680
  %94 = zext nneg i32 %93 to i64, !dbg !681
  %95 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %94, !dbg !681
  %96 = load i8, ptr %95, align 1, !dbg !681
  %97 = zext i8 %96 to i32, !dbg !681
  %98 = and i32 %92, 6, !dbg !682
  %99 = lshr i32 %97, %98, !dbg !682
  %100 = and i32 %99, 1, !dbg !683
  %101 = add nuw nsw i32 %100, %91, !dbg !684
    #dbg_value(i32 %101, !544, !DIExpression(), !548)
    #dbg_value(i32 %92, !543, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !548)
  %102 = icmp eq i32 %92, 118, !dbg !685
  br i1 %102, label %62, label %103, !dbg !686, !llvm.loop !687

103:                                              ; preds = %90
    #dbg_value(i32 %92, !543, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !548)
    #dbg_value(i32 %101, !544, !DIExpression(), !548)
    #dbg_value(i32 %92, !543, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !548)
    #dbg_value(i32 %92, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !676)
  %104 = zext i8 %96 to i32, !dbg !681
  %105 = and i32 %92, 6, !dbg !682
  %106 = or disjoint i32 %105, 1, !dbg !682
  %107 = lshr i32 %104, %106, !dbg !682
  %108 = and i32 %107, 1, !dbg !690
  %109 = add nuw nsw i32 %108, %101, !dbg !691
    #dbg_value(i32 %109, !544, !DIExpression(), !548)
  %110 = add nuw nsw i32 %92, 2, !dbg !692
    #dbg_value(i32 %110, !543, !DIExpression(), !548)
  br label %90, !dbg !693

111:                                              ; preds = %143
    #dbg_value(i32 0, !385, !DIExpression(), !694)
    #dbg_value(i32 0, !384, !DIExpression(), !694)
    #dbg_value(i32 196, !371, !DIExpression(), !697)
  %112 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !699
  %113 = zext i8 %112 to i32, !dbg !699
  %114 = lshr i32 %113, 4, !dbg !700
  %115 = and i32 %114, 1, !dbg !701
    #dbg_value(i32 %115, !384, !DIExpression(), !694)
    #dbg_value(i32 1, !385, !DIExpression(), !694)
    #dbg_value(i32 197, !371, !DIExpression(), !697)
  %116 = lshr i32 %113, 4, !dbg !702
  %117 = and i32 %116, 2, !dbg !702
  %118 = or disjoint i32 %117, %115, !dbg !703
    #dbg_value(i32 %118, !384, !DIExpression(), !694)
    #dbg_value(i32 2, !385, !DIExpression(), !694)
    #dbg_value(i32 198, !371, !DIExpression(), !697)
  %119 = lshr i32 %113, 4, !dbg !702
  %120 = and i32 %119, 4, !dbg !702
  %121 = or disjoint i32 %120, %118, !dbg !704
    #dbg_value(i32 %121, !384, !DIExpression(), !694)
    #dbg_value(i32 3, !385, !DIExpression(), !694)
    #dbg_value(i32 199, !371, !DIExpression(), !697)
  %122 = lshr i32 %113, 4, !dbg !702
  %123 = and i32 %122, 8, !dbg !702
  %124 = or disjoint i32 %123, %121, !dbg !705
    #dbg_value(i32 %124, !384, !DIExpression(), !694)
    #dbg_value(i32 4, !385, !DIExpression(), !694)
    #dbg_value(i32 200, !371, !DIExpression(), !697)
  %125 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 25), align 1, !dbg !699
  %126 = zext i8 %125 to i32, !dbg !699
  %127 = shl nuw nsw i32 %126, 4, !dbg !702
  %128 = and i32 %127, 16, !dbg !702
    #dbg_value(!DIArgList(i32 %128, i32 %124), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !694)
    #dbg_value(i32 5, !385, !DIExpression(), !694)
    #dbg_value(i32 201, !371, !DIExpression(), !697)
  %129 = shl nuw nsw i32 %126, 4, !dbg !702
  %130 = and i32 %129, 32, !dbg !702
  %131 = or disjoint i32 %128, %130, !dbg !706
    #dbg_value(!DIArgList(i32 %131, i32 %124), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !694)
    #dbg_value(i32 6, !385, !DIExpression(), !694)
    #dbg_value(i32 202, !371, !DIExpression(), !697)
  %132 = shl nuw nsw i32 %126, 4, !dbg !702
  %133 = and i32 %132, 64, !dbg !702
  %134 = or disjoint i32 %131, %133, !dbg !707
    #dbg_value(!DIArgList(i32 %134, i32 %124), !384, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !694)
    #dbg_value(i32 7, !385, !DIExpression(), !694)
    #dbg_value(i32 203, !371, !DIExpression(), !697)
  %135 = shl nuw nsw i32 %126, 4, !dbg !702
  %136 = and i32 %135, 128, !dbg !702
  %137 = or disjoint i32 %134, %136, !dbg !708
  %138 = or disjoint i32 %137, %124, !dbg !708
    #dbg_value(i32 %138, !384, !DIExpression(), !694)
    #dbg_value(i32 8, !385, !DIExpression(), !694)
  %139 = icmp eq i32 %160, %138, !dbg !709
    #dbg_value(i32 196, !382, !DIExpression(), !710)
    #dbg_value(i32 4, !383, !DIExpression(), !710)
    #dbg_value(i32 199, !371, !DIExpression(), !713)
    #dbg_value(i32 %124, !384, !DIExpression(), !710)
    #dbg_value(i32 4, !385, !DIExpression(), !710)
  %140 = and i32 %160, 15
  %141 = icmp eq i32 %140, %124
  %142 = and i1 %139, %141, !dbg !715
  br i1 %142, label %163, label %332, !dbg !715

143:                                              ; preds = %62, %143
  %144 = phi i32 [ %160, %143 ], [ 0, %62 ]
  %145 = phi i32 [ %161, %143 ], [ 0, %62 ]
    #dbg_value(i32 %144, !544, !DIExpression(), !548)
    #dbg_value(i32 %145, !543, !DIExpression(), !548)
    #dbg_value(i32 %145, !371, !DIExpression(), !716)
  %146 = lshr i32 %145, 3, !dbg !720
  %147 = zext nneg i32 %146 to i64, !dbg !721
  %148 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %147, !dbg !721
  %149 = load i8, ptr %148, align 1, !dbg !721
  %150 = zext i8 %149 to i32, !dbg !721
  %151 = and i32 %145, 6, !dbg !722
  %152 = lshr i32 %150, %151, !dbg !722
  %153 = and i32 %152, 1, !dbg !723
  %154 = add nuw nsw i32 %153, %144, !dbg !724
    #dbg_value(i32 %154, !544, !DIExpression(), !548)
    #dbg_value(i32 %145, !543, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !548)
    #dbg_value(i32 %145, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !716)
  %155 = zext i8 %149 to i32, !dbg !721
  %156 = and i32 %145, 6, !dbg !722
  %157 = or disjoint i32 %156, 1, !dbg !722
  %158 = lshr i32 %155, %157, !dbg !722
  %159 = and i32 %158, 1, !dbg !725
  %160 = add nuw nsw i32 %159, %154, !dbg !726
    #dbg_value(i32 %160, !544, !DIExpression(), !548)
  %161 = add nuw nsw i32 %145, 2, !dbg !727
    #dbg_value(i32 %161, !543, !DIExpression(), !548)
  %162 = icmp eq i32 %161, 196, !dbg !728
  br i1 %162, label %111, label %143, !dbg !729, !llvm.loop !730

163:                                              ; preds = %111
    #dbg_value(i64 0, !543, !DIExpression(), !548)
  %164 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 16), align 16, !dbg !733
  %165 = load i8, ptr @gChrPassBits, align 16, !dbg !737
  %166 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 8), align 8, !dbg !738
  %167 = xor i8 %166, %165, !dbg !739
  %168 = icmp eq i8 %164, %167, !dbg !740
    #dbg_value(i64 0, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %168, label %169, label %332, !dbg !741

169:                                              ; preds = %163
    #dbg_value(i64 1, !543, !DIExpression(), !548)
  %170 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 17), align 1, !dbg !733
  %171 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 1), align 1, !dbg !737
  %172 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 9), align 1, !dbg !738
  %173 = xor i8 %172, %171, !dbg !739
  %174 = icmp eq i8 %170, %173, !dbg !742
    #dbg_value(i64 1, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %174, label %175, label %332, !dbg !743

175:                                              ; preds = %169
    #dbg_value(i64 2, !543, !DIExpression(), !548)
  %176 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 18), align 2, !dbg !733
  %177 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 2), align 2, !dbg !737
  %178 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 10), align 2, !dbg !738
  %179 = xor i8 %178, %177, !dbg !739
  %180 = icmp eq i8 %176, %179, !dbg !744
    #dbg_value(i64 2, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %180, label %181, label %332, !dbg !745

181:                                              ; preds = %175
    #dbg_value(i64 3, !543, !DIExpression(), !548)
  %182 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 19), align 1, !dbg !733
  %183 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 3), align 1, !dbg !737
  %184 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 11), align 1, !dbg !738
  %185 = xor i8 %184, %183, !dbg !739
  %186 = icmp eq i8 %182, %185, !dbg !746
    #dbg_value(i64 3, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %186, label %187, label %332, !dbg !747

187:                                              ; preds = %181
    #dbg_value(i64 4, !543, !DIExpression(), !548)
  %188 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 20), align 4, !dbg !733
  %189 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !737
  %190 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 12), align 4, !dbg !738
  %191 = xor i8 %190, %189, !dbg !739
  %192 = icmp eq i8 %188, %191, !dbg !748
    #dbg_value(i64 4, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %192, label %193, label %332, !dbg !749

193:                                              ; preds = %187
    #dbg_value(i64 5, !543, !DIExpression(), !548)
  %194 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 21), align 1, !dbg !733
  %195 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 5), align 1, !dbg !737
  %196 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 13), align 1, !dbg !738
  %197 = xor i8 %196, %195, !dbg !739
  %198 = icmp eq i8 %194, %197, !dbg !750
    #dbg_value(i64 5, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %198, label %199, label %332, !dbg !751

199:                                              ; preds = %193
    #dbg_value(i64 6, !543, !DIExpression(), !548)
  %200 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 22), align 2, !dbg !733
  %201 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 6), align 2, !dbg !737
  %202 = xor i8 %63, %201, !dbg !739
  %203 = icmp eq i8 %200, %202, !dbg !752
    #dbg_value(i64 6, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %203, label %204, label %332, !dbg !753

204:                                              ; preds = %199
    #dbg_value(i64 7, !543, !DIExpression(), !548)
  %205 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 23), align 1, !dbg !733
  %206 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 7), align 1, !dbg !737
  %207 = xor i8 %66, %206, !dbg !739
  %208 = icmp eq i8 %205, %207, !dbg !754
    #dbg_value(i64 7, !543, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !548)
  br i1 %208, label %209, label %332, !dbg !755

209:                                              ; preds = %204
    #dbg_value(i64 8, !543, !DIExpression(), !548)
    #dbg_value(i32 0, !385, !DIExpression(), !756)
    #dbg_value(i32 0, !384, !DIExpression(), !756)
    #dbg_value(i32 0, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !758)
  %210 = zext i8 %189 to i32, !dbg !760
    #dbg_value(i32 7, !371, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !758)
    #dbg_value(i32 %210, !384, !DIExpression(), !756)
    #dbg_value(i32 8, !385, !DIExpression(), !756)
  store i32 %210, ptr %0, align 4, !dbg !761
    #dbg_value(i32 0, !546, !DIExpression(), !548)
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %212, !dbg !762

212:                                              ; preds = %209, %212
  %213 = phi i64 [ 0, %209 ], [ %322, %212 ]
    #dbg_value(i64 %213, !546, !DIExpression(), !548)
  %214 = mul nuw nsw i64 %213, 9, !dbg !763
  %215 = add nuw nsw i64 %214, 40, !dbg !766
    #dbg_value(i64 %214, !382, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !767)
    #dbg_value(i32 9, !383, !DIExpression(), !767)
    #dbg_value(i32 0, !385, !DIExpression(), !767)
    #dbg_value(i32 0, !384, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !769)
  %216 = lshr i64 %215, 3, !dbg !771
  %217 = and i64 %216, 536870911, !dbg !772
  %218 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %217, !dbg !772
  %219 = load i8, ptr %218, align 1, !dbg !772
  %220 = zext i8 %219 to i32, !dbg !772
  %221 = trunc i64 %214 to i32, !dbg !773
  %222 = and i32 %221, 7, !dbg !773
  %223 = lshr i32 %220, %222, !dbg !773
  %224 = and i32 %223, 1, !dbg !774
    #dbg_value(i32 %224, !384, !DIExpression(), !767)
    #dbg_value(i32 1, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 41, DW_OP_stack_value), !769)
  %225 = trunc i64 %214 to i32, !dbg !771
  %226 = add i32 %225, 41, !dbg !771
  %227 = lshr i32 %226, 3, !dbg !771
  %228 = zext nneg i32 %227 to i64, !dbg !772
  %229 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %228, !dbg !772
  %230 = load i8, ptr %229, align 1, !dbg !772
  %231 = zext i8 %230 to i32, !dbg !772
  %232 = and i32 %226, 7, !dbg !773
  %233 = lshr i32 %231, %232, !dbg !773
  %234 = shl nuw nsw i32 %233, 1, !dbg !775
  %235 = and i32 %234, 2, !dbg !775
  %236 = or disjoint i32 %235, %224, !dbg !776
    #dbg_value(i32 %236, !384, !DIExpression(), !767)
    #dbg_value(i32 2, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 42, DW_OP_stack_value), !769)
  %237 = trunc i64 %214 to i32, !dbg !771
  %238 = add i32 %237, 42, !dbg !771
  %239 = lshr i32 %238, 3, !dbg !771
  %240 = zext nneg i32 %239 to i64, !dbg !772
  %241 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %240, !dbg !772
  %242 = load i8, ptr %241, align 1, !dbg !772
  %243 = zext i8 %242 to i32, !dbg !772
  %244 = and i32 %238, 7, !dbg !773
  %245 = lshr i32 %243, %244, !dbg !773
  %246 = shl nuw nsw i32 %245, 2, !dbg !775
  %247 = and i32 %246, 4, !dbg !775
  %248 = or disjoint i32 %247, %236, !dbg !777
    #dbg_value(i32 %248, !384, !DIExpression(), !767)
    #dbg_value(i32 3, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 43, DW_OP_stack_value), !769)
  %249 = trunc i64 %214 to i32, !dbg !771
  %250 = add i32 %249, 43, !dbg !771
  %251 = lshr i32 %250, 3, !dbg !771
  %252 = zext nneg i32 %251 to i64, !dbg !772
  %253 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %252, !dbg !772
  %254 = load i8, ptr %253, align 1, !dbg !772
  %255 = zext i8 %254 to i32, !dbg !772
  %256 = and i32 %250, 7, !dbg !773
  %257 = lshr i32 %255, %256, !dbg !773
  %258 = shl nuw nsw i32 %257, 3, !dbg !775
  %259 = and i32 %258, 8, !dbg !775
  %260 = or disjoint i32 %259, %248, !dbg !778
    #dbg_value(i32 %260, !384, !DIExpression(), !767)
    #dbg_value(i32 4, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 44, DW_OP_stack_value), !769)
  %261 = trunc i64 %214 to i32, !dbg !771
  %262 = add i32 %261, 44, !dbg !771
  %263 = lshr i32 %262, 3, !dbg !771
  %264 = zext nneg i32 %263 to i64, !dbg !772
  %265 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %264, !dbg !772
  %266 = load i8, ptr %265, align 1, !dbg !772
  %267 = zext i8 %266 to i32, !dbg !772
  %268 = and i32 %262, 7, !dbg !773
  %269 = lshr i32 %267, %268, !dbg !773
  %270 = shl nuw nsw i32 %269, 4, !dbg !775
  %271 = and i32 %270, 16, !dbg !775
  %272 = or disjoint i32 %271, %260, !dbg !779
    #dbg_value(i32 %272, !384, !DIExpression(), !767)
    #dbg_value(i32 5, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 45, DW_OP_stack_value), !769)
  %273 = trunc i64 %214 to i32, !dbg !771
  %274 = add i32 %273, 45, !dbg !771
  %275 = lshr i32 %274, 3, !dbg !771
  %276 = zext nneg i32 %275 to i64, !dbg !772
  %277 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %276, !dbg !772
  %278 = load i8, ptr %277, align 1, !dbg !772
  %279 = zext i8 %278 to i32, !dbg !772
  %280 = and i32 %274, 7, !dbg !773
  %281 = lshr i32 %279, %280, !dbg !773
  %282 = shl nuw nsw i32 %281, 5, !dbg !775
  %283 = and i32 %282, 32, !dbg !775
  %284 = or disjoint i32 %283, %272, !dbg !780
    #dbg_value(i32 %284, !384, !DIExpression(), !767)
    #dbg_value(i32 6, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 46, DW_OP_stack_value), !769)
  %285 = trunc i64 %214 to i32, !dbg !771
  %286 = add i32 %285, 46, !dbg !771
  %287 = lshr i32 %286, 3, !dbg !771
  %288 = zext nneg i32 %287 to i64, !dbg !772
  %289 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %288, !dbg !772
  %290 = load i8, ptr %289, align 1, !dbg !772
  %291 = zext i8 %290 to i32, !dbg !772
  %292 = and i32 %286, 7, !dbg !773
  %293 = lshr i32 %291, %292, !dbg !773
  %294 = shl nuw nsw i32 %293, 6, !dbg !775
  %295 = and i32 %294, 64, !dbg !775
  %296 = or i32 %295, %284, !dbg !781
    #dbg_value(i32 %296, !384, !DIExpression(), !767)
    #dbg_value(i32 7, !385, !DIExpression(), !767)
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 47, DW_OP_stack_value), !769)
  %297 = trunc i64 %214 to i32, !dbg !771
  %298 = add i32 %297, 47, !dbg !771
  %299 = lshr i32 %298, 3, !dbg !771
  %300 = zext nneg i32 %299 to i64, !dbg !772
  %301 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %300, !dbg !772
  %302 = load i8, ptr %301, align 1, !dbg !772
  %303 = zext i8 %302 to i32, !dbg !772
  %304 = and i32 %298, 7, !dbg !773
  %305 = lshr i32 %303, %304, !dbg !773
  %306 = shl nuw nsw i32 %305, 7, !dbg !775
  %307 = and i32 %306, 128, !dbg !775
  %308 = or i32 %307, %296, !dbg !782
    #dbg_value(i32 %308, !384, !DIExpression(), !767)
    #dbg_value(i32 8, !385, !DIExpression(), !767)
  %309 = add nuw nsw i64 %214, 48, !dbg !783
    #dbg_value(i64 %214, !371, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !769)
  %310 = lshr i64 %309, 3, !dbg !771
  %311 = and i64 %310, 536870911, !dbg !772
  %312 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %311, !dbg !772
  %313 = load i8, ptr %312, align 1, !dbg !772
  %314 = zext i8 %313 to i32, !dbg !772
  %315 = trunc i64 %214 to i32, !dbg !773
  %316 = and i32 %315, 7, !dbg !773
  %317 = lshr i32 %314, %316, !dbg !773
  %318 = shl nuw nsw i32 %317, 8, !dbg !775
  %319 = and i32 %318, 256, !dbg !775
  %320 = or i32 %319, %308, !dbg !784
    #dbg_value(i32 %320, !384, !DIExpression(), !767)
    #dbg_value(i32 9, !385, !DIExpression(), !767)
  %321 = getelementptr inbounds nuw i32, ptr %211, i64 %213, !dbg !785
  store i32 %320, ptr %321, align 4, !dbg !786
  %322 = add nuw nsw i64 %213, 1, !dbg !787
    #dbg_value(i64 %322, !546, !DIExpression(), !548)
  %323 = icmp eq i64 %322, 8, !dbg !788
  br i1 %323, label %324, label %212, !dbg !789, !llvm.loop !790

324:                                              ; preds = %212
    #dbg_value(i32 0, !385, !DIExpression(), !793)
    #dbg_value(i32 0, !384, !DIExpression(), !793)
    #dbg_value(i32 0, !371, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !795)
  %325 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !797
  %326 = zext i8 %325 to i32, !dbg !797
    #dbg_value(i32 %326, !384, !DIExpression(DW_OP_constu, 7, DW_OP_and, DW_OP_stack_value), !793)
    #dbg_value(i32 3, !385, !DIExpression(), !793)
    #dbg_value(i32 3, !371, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !795)
  %327 = and i32 %326, 15, !dbg !798
    #dbg_value(i32 %327, !384, !DIExpression(), !793)
    #dbg_value(i32 4, !385, !DIExpression(), !793)
  %328 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !799
  store i32 %327, ptr %328, align 4, !dbg !800
    #dbg_value(i32 116, !382, !DIExpression(), !801)
    #dbg_value(i32 1, !383, !DIExpression(), !801)
    #dbg_value(i32 0, !385, !DIExpression(), !801)
    #dbg_value(i32 0, !384, !DIExpression(), !801)
    #dbg_value(i32 116, !371, !DIExpression(), !803)
  %329 = lshr i32 %326, 4, !dbg !805
  %330 = and i32 %329, 1, !dbg !806
    #dbg_value(i32 %330, !384, !DIExpression(), !801)
    #dbg_value(i32 1, !385, !DIExpression(), !801)
  %331 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !807
  store i32 %330, ptr %331, align 4, !dbg !808
  br label %332, !dbg !809

332:                                              ; preds = %163, %169, %175, %181, %187, %193, %199, %204, %111, %62, %2, %324
  %333 = phi i32 [ 1, %324 ], [ 0, %2 ], [ 0, %62 ], [ 0, %111 ], [ 0, %163 ], [ 0, %204 ], [ 0, %199 ], [ 0, %193 ], [ 0, %187 ], [ 0, %181 ], [ 0, %175 ], [ 0, %169 ], !dbg !548
  ret i32 %333, !dbg !810
}

; Function Attrs: noimplicitfloat
declare !dbg !811 dso_local i32 @strlen(ptr noundef) local_unnamed_addr #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @ChrPass_Encode(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !816 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !827
    #dbg_value(ptr %0, !820, !DIExpression(), !828)
  %3 = tail call i32 @Port_Rand() #11, !dbg !829
    #dbg_value(i32 %3, !824, !DIExpression(), !828)
  %4 = tail call i32 @Port_Rand() #11, !dbg !830
    #dbg_value(i32 %4, !825, !DIExpression(), !828)
  %5 = shl i32 %3, 16, !dbg !831
  %6 = and i32 %4, 65535, !dbg !832
  %7 = or disjoint i32 %6, %5, !dbg !833
    #dbg_value(i32 %7, !823, !DIExpression(), !828)
    #dbg_assign(i1 poison, !608, !DIExpression(), !827, ptr %2, !DIExpression(), !834)
    #dbg_value(i32 %7, !611, !DIExpression(), !834)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !836
  store i32 %7, ptr %2, align 16, !dbg !837, !DIAssignID !838
    #dbg_assign(i32 %7, !608, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !838, ptr %2, !DIExpression(), !834)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !839
  %9 = shl i32 %7, 1, !dbg !840
  store i32 %9, ptr %8, align 4, !dbg !837, !DIAssignID !841
    #dbg_assign(i32 %9, !608, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !841, ptr %8, !DIExpression(), !834)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !839
  %11 = mul i32 %7, 3, !dbg !842
  store i32 %11, ptr %10, align 8, !dbg !837, !DIAssignID !843
    #dbg_assign(i32 %11, !608, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !843, ptr %10, !DIExpression(), !834)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !839
  %13 = shl i32 %7, 2, !dbg !844
  store i32 %13, ptr %12, align 4, !dbg !837, !DIAssignID !845
    #dbg_assign(i32 %13, !608, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !845, ptr %12, !DIExpression(), !834)
  call void @ChrPass_MtSeedByArray(ptr noundef nonnull %2, i32 noundef 4) #12, !dbg !846
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !847
    #dbg_value(i64 0, !302, !DIExpression(), !848)
  store i8 0, ptr @gChrPassBits, align 16, !dbg !850
    #dbg_value(i64 1, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 1), align 1, !dbg !851
    #dbg_value(i64 2, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 2), align 2, !dbg !852
    #dbg_value(i64 3, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 3), align 1, !dbg !853
    #dbg_value(i64 4, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !854
    #dbg_value(i64 5, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 5), align 1, !dbg !855
    #dbg_value(i64 6, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 6), align 2, !dbg !856
    #dbg_value(i64 7, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 7), align 1, !dbg !857
    #dbg_value(i64 8, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 8), align 8, !dbg !858
    #dbg_value(i64 9, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 9), align 1, !dbg !859
    #dbg_value(i64 10, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 10), align 2, !dbg !860
    #dbg_value(i64 11, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 11), align 1, !dbg !861
    #dbg_value(i64 12, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 12), align 4, !dbg !862
    #dbg_value(i64 13, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 13), align 1, !dbg !863
    #dbg_value(i64 14, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !864
    #dbg_value(i64 15, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !865
    #dbg_value(i64 16, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 16), align 16, !dbg !866
    #dbg_value(i64 17, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 17), align 1, !dbg !867
    #dbg_value(i64 18, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 18), align 2, !dbg !868
    #dbg_value(i64 19, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 19), align 1, !dbg !869
    #dbg_value(i64 20, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 20), align 4, !dbg !870
    #dbg_value(i64 21, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 21), align 1, !dbg !871
    #dbg_value(i64 22, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 22), align 2, !dbg !872
    #dbg_value(i64 23, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 23), align 1, !dbg !873
    #dbg_value(i64 24, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !874
    #dbg_value(i64 25, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 25), align 1, !dbg !875
    #dbg_value(i64 26, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 26), align 2, !dbg !876
    #dbg_value(i64 27, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 27), align 1, !dbg !877
    #dbg_value(i64 28, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 28), align 4, !dbg !878
    #dbg_value(i64 29, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 29), align 1, !dbg !879
    #dbg_value(i64 30, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 30), align 2, !dbg !880
    #dbg_value(i64 31, !302, !DIExpression(), !848)
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 31), align 1, !dbg !881
    #dbg_value(i64 32, !302, !DIExpression(), !848)
    #dbg_value(i32 %7, !343, !DIExpression(), !882)
    #dbg_value(i32 0, !344, !DIExpression(), !882)
    #dbg_value(i32 32, !345, !DIExpression(), !882)
    #dbg_value(i32 0, !346, !DIExpression(), !882)
  br label %14, !dbg !884

14:                                               ; preds = %14, %1
  %15 = phi i32 [ %30, %14 ], [ 0, %1 ]
    #dbg_value(i32 %15, !346, !DIExpression(), !882)
    #dbg_value(!DIArgList(i32 %7, i32 %15), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !885)
    #dbg_value(i32 %15, !350, !DIExpression(), !885)
  %16 = shl nuw i32 1, %15, !dbg !886
  %17 = and i32 %16, %7, !dbg !886
  %18 = icmp eq i32 %17, 0, !dbg !886
  %19 = and i32 %15, 7, !dbg !887
  %20 = shl nuw nsw i32 1, %19, !dbg !887
  %21 = lshr i32 %15, 3, !dbg !887
  %22 = zext nneg i32 %21 to i64, !dbg !887
  %23 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %22, !dbg !887
  %24 = load i8, ptr %23, align 1, !dbg !887
  %25 = trunc nuw i32 %20 to i8, !dbg !887
  %26 = xor i8 %25, -1, !dbg !888
  %27 = and i8 %24, %26, !dbg !888
  %28 = or i8 %24, %25, !dbg !888
  %29 = select i1 %18, i8 %27, i8 %28, !dbg !888
  store i8 %29, ptr %23, align 1, !dbg !887
  %30 = add nuw nsw i32 %15, 1, !dbg !889
    #dbg_value(i32 %30, !346, !DIExpression(), !882)
  %31 = icmp eq i32 %30, 32, !dbg !890
  br i1 %31, label %32, label %14, !dbg !891, !llvm.loop !892

32:                                               ; preds = %14
  %33 = load i32, ptr %0, align 4, !dbg !895
    #dbg_value(i32 %33, !343, !DIExpression(), !896)
    #dbg_value(i32 32, !344, !DIExpression(), !896)
    #dbg_value(i32 8, !345, !DIExpression(), !896)
    #dbg_value(i32 0, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 0, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %34 = trunc i32 %33 to i8, !dbg !899
  %35 = and i8 %34, 1, !dbg !899
    #dbg_value(i32 1, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 1, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %36 = trunc i32 %33 to i8, !dbg !900
  %37 = and i8 %36, 2, !dbg !900
  %38 = or disjoint i8 %35, %37, !dbg !900
    #dbg_value(i32 2, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 2, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %39 = trunc i32 %33 to i8, !dbg !901
  %40 = and i8 %39, 4, !dbg !901
  %41 = or disjoint i8 %38, %40, !dbg !901
    #dbg_value(i32 3, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 3, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %42 = trunc i32 %33 to i8, !dbg !902
  %43 = and i8 %42, 8, !dbg !902
  %44 = or disjoint i8 %41, %43, !dbg !902
    #dbg_value(i32 4, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 4, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %45 = trunc i32 %33 to i8, !dbg !903
  %46 = and i8 %45, 16, !dbg !903
    #dbg_value(i32 5, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 5, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %47 = trunc i32 %33 to i8, !dbg !904
  %48 = and i8 %47, 32, !dbg !904
    #dbg_value(i32 6, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 6, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %49 = trunc i32 %33 to i8, !dbg !905
  %50 = and i8 %49, 64, !dbg !905
    #dbg_value(i32 7, !346, !DIExpression(), !896)
    #dbg_value(!DIArgList(i32 %33, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !898)
    #dbg_value(i32 7, !350, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !898)
  %51 = or disjoint i8 %44, %46, !dbg !906
  %52 = or disjoint i8 %51, %48, !dbg !906
  %53 = or i8 %52, %50, !dbg !906
  %54 = trunc i32 %33 to i8, !dbg !906
  %55 = and i8 %54, -128, !dbg !906
  %56 = or disjoint i8 %53, %55, !dbg !906
  store i8 %56, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !907
    #dbg_value(i32 8, !346, !DIExpression(), !896)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 0, !826, !DIExpression(), !828)
  br label %58, !dbg !908

58:                                               ; preds = %32, %58
  %59 = phi i64 [ 0, %32 ], [ %196, %58 ]
    #dbg_value(i64 %59, !826, !DIExpression(), !828)
  %60 = getelementptr inbounds nuw i32, ptr %57, i64 %59, !dbg !909
  %61 = load i32, ptr %60, align 4, !dbg !909
  %62 = mul nuw nsw i64 %59, 9, !dbg !912
    #dbg_value(i32 %61, !343, !DIExpression(), !913)
    #dbg_value(i64 %62, !344, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !913)
    #dbg_value(i32 9, !345, !DIExpression(), !913)
    #dbg_value(i32 0, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !915)
  %63 = and i32 %61, 1, !dbg !916
  %64 = icmp eq i32 %63, 0, !dbg !916
  %65 = trunc i64 %62 to i8, !dbg !917
  %66 = and i8 %65, 7, !dbg !917
  %67 = shl nuw i8 1, %66, !dbg !917
  %68 = add nuw i64 %62, 40, !dbg !917
  %69 = lshr i64 %68, 3, !dbg !917
  %70 = and i64 %69, 536870911, !dbg !917
  %71 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %70, !dbg !917
  %72 = load i8, ptr %71, align 1, !dbg !917
  %73 = xor i8 %67, -1, !dbg !918
  %74 = and i8 %72, %73, !dbg !918
  %75 = or i8 %72, %67, !dbg !918
  %76 = select i1 %64, i8 %74, i8 %75, !dbg !918
  store i8 %76, ptr %71, align 1, !dbg !917
    #dbg_value(i32 1, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 41, DW_OP_stack_value), !915)
  %77 = and i32 %61, 2, !dbg !919
  %78 = icmp eq i32 %77, 0, !dbg !919
  %79 = trunc i64 %62 to i32, !dbg !917
  %80 = add i32 %79, 41, !dbg !917
  %81 = and i32 %80, 7, !dbg !917
  %82 = shl nuw nsw i32 1, %81, !dbg !917
  %83 = lshr i32 %80, 3, !dbg !917
  %84 = zext nneg i32 %83 to i64, !dbg !917
  %85 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %84, !dbg !917
  %86 = load i8, ptr %85, align 1, !dbg !917
  %87 = trunc nuw i32 %82 to i8, !dbg !917
  %88 = xor i8 %87, -1, !dbg !920
  %89 = and i8 %86, %88, !dbg !920
  %90 = or i8 %86, %87, !dbg !920
  %91 = select i1 %78, i8 %89, i8 %90, !dbg !920
  store i8 %91, ptr %85, align 1, !dbg !917
    #dbg_value(i32 2, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 42, DW_OP_stack_value), !915)
  %92 = and i32 %61, 4, !dbg !921
  %93 = icmp eq i32 %92, 0, !dbg !921
  %94 = trunc i64 %62 to i32, !dbg !917
  %95 = add i32 %94, 42, !dbg !917
  %96 = and i32 %95, 7, !dbg !917
  %97 = shl nuw nsw i32 1, %96, !dbg !917
  %98 = lshr i32 %95, 3, !dbg !917
  %99 = zext nneg i32 %98 to i64, !dbg !917
  %100 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %99, !dbg !917
  %101 = load i8, ptr %100, align 1, !dbg !917
  %102 = trunc nuw i32 %97 to i8, !dbg !917
  %103 = xor i8 %102, -1, !dbg !922
  %104 = and i8 %101, %103, !dbg !922
  %105 = or i8 %101, %102, !dbg !922
  %106 = select i1 %93, i8 %104, i8 %105, !dbg !922
  store i8 %106, ptr %100, align 1, !dbg !917
    #dbg_value(i32 3, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 43, DW_OP_stack_value), !915)
  %107 = and i32 %61, 8, !dbg !923
  %108 = icmp eq i32 %107, 0, !dbg !923
  %109 = trunc i64 %62 to i32, !dbg !917
  %110 = add i32 %109, 43, !dbg !917
  %111 = and i32 %110, 7, !dbg !917
  %112 = shl nuw nsw i32 1, %111, !dbg !917
  %113 = lshr i32 %110, 3, !dbg !917
  %114 = zext nneg i32 %113 to i64, !dbg !917
  %115 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %114, !dbg !917
  %116 = load i8, ptr %115, align 1, !dbg !917
  %117 = trunc nuw i32 %112 to i8, !dbg !917
  %118 = xor i8 %117, -1, !dbg !924
  %119 = and i8 %116, %118, !dbg !924
  %120 = or i8 %116, %117, !dbg !924
  %121 = select i1 %108, i8 %119, i8 %120, !dbg !924
  store i8 %121, ptr %115, align 1, !dbg !917
    #dbg_value(i32 4, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 44, DW_OP_stack_value), !915)
  %122 = and i32 %61, 16, !dbg !925
  %123 = icmp eq i32 %122, 0, !dbg !925
  %124 = trunc i64 %62 to i32, !dbg !917
  %125 = add i32 %124, 44, !dbg !917
  %126 = and i32 %125, 7, !dbg !917
  %127 = shl nuw nsw i32 1, %126, !dbg !917
  %128 = lshr i32 %125, 3, !dbg !917
  %129 = zext nneg i32 %128 to i64, !dbg !917
  %130 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %129, !dbg !917
  %131 = load i8, ptr %130, align 1, !dbg !917
  %132 = trunc nuw i32 %127 to i8, !dbg !917
  %133 = xor i8 %132, -1, !dbg !926
  %134 = and i8 %131, %133, !dbg !926
  %135 = or i8 %131, %132, !dbg !926
  %136 = select i1 %123, i8 %134, i8 %135, !dbg !926
  store i8 %136, ptr %130, align 1, !dbg !917
    #dbg_value(i32 5, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 45, DW_OP_stack_value), !915)
  %137 = and i32 %61, 32, !dbg !927
  %138 = icmp eq i32 %137, 0, !dbg !927
  %139 = trunc i64 %62 to i32, !dbg !917
  %140 = add i32 %139, 45, !dbg !917
  %141 = and i32 %140, 7, !dbg !917
  %142 = shl nuw nsw i32 1, %141, !dbg !917
  %143 = lshr i32 %140, 3, !dbg !917
  %144 = zext nneg i32 %143 to i64, !dbg !917
  %145 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %144, !dbg !917
  %146 = load i8, ptr %145, align 1, !dbg !917
  %147 = trunc nuw i32 %142 to i8, !dbg !917
  %148 = xor i8 %147, -1, !dbg !928
  %149 = and i8 %146, %148, !dbg !928
  %150 = or i8 %146, %147, !dbg !928
  %151 = select i1 %138, i8 %149, i8 %150, !dbg !928
  store i8 %151, ptr %145, align 1, !dbg !917
    #dbg_value(i32 6, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 46, DW_OP_stack_value), !915)
  %152 = and i32 %61, 64, !dbg !929
  %153 = icmp eq i32 %152, 0, !dbg !929
  %154 = trunc i64 %62 to i32, !dbg !917
  %155 = add i32 %154, 46, !dbg !917
  %156 = and i32 %155, 7, !dbg !917
  %157 = shl nuw nsw i32 1, %156, !dbg !917
  %158 = lshr i32 %155, 3, !dbg !917
  %159 = zext nneg i32 %158 to i64, !dbg !917
  %160 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %159, !dbg !917
  %161 = load i8, ptr %160, align 1, !dbg !917
  %162 = trunc nuw i32 %157 to i8, !dbg !917
  %163 = xor i8 %162, -1, !dbg !930
  %164 = and i8 %161, %163, !dbg !930
  %165 = or i8 %161, %162, !dbg !930
  %166 = select i1 %153, i8 %164, i8 %165, !dbg !930
  store i8 %166, ptr %160, align 1, !dbg !917
    #dbg_value(i32 7, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 47, DW_OP_stack_value), !915)
  %167 = and i32 %61, 128, !dbg !931
  %168 = icmp eq i32 %167, 0, !dbg !931
  %169 = trunc i64 %62 to i32, !dbg !917
  %170 = add i32 %169, 47, !dbg !917
  %171 = and i32 %170, 7, !dbg !917
  %172 = shl nuw nsw i32 1, %171, !dbg !917
  %173 = lshr i32 %170, 3, !dbg !917
  %174 = zext nneg i32 %173 to i64, !dbg !917
  %175 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %174, !dbg !917
  %176 = load i8, ptr %175, align 1, !dbg !917
  %177 = trunc nuw i32 %172 to i8, !dbg !917
  %178 = xor i8 %177, -1, !dbg !932
  %179 = and i8 %176, %178, !dbg !932
  %180 = or i8 %176, %177, !dbg !932
  %181 = select i1 %168, i8 %179, i8 %180, !dbg !932
  store i8 %181, ptr %175, align 1, !dbg !917
    #dbg_value(i32 8, !346, !DIExpression(), !913)
    #dbg_value(!DIArgList(i32 %61, i32 8), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !915)
    #dbg_value(i64 %62, !350, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !915)
  %182 = and i32 %61, 256, !dbg !933
  %183 = icmp eq i32 %182, 0, !dbg !933
  %184 = trunc i64 %62 to i8, !dbg !917
  %185 = and i8 %184, 7, !dbg !917
  %186 = shl nuw i8 1, %185, !dbg !917
  %187 = add nuw i64 %62, 48, !dbg !917
  %188 = lshr i64 %187, 3, !dbg !917
  %189 = and i64 %188, 536870911, !dbg !917
  %190 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %189, !dbg !917
  %191 = load i8, ptr %190, align 1, !dbg !917
  %192 = xor i8 %186, -1, !dbg !934
  %193 = and i8 %191, %192, !dbg !934
  %194 = or i8 %191, %186, !dbg !934
  %195 = select i1 %183, i8 %193, i8 %194, !dbg !934
  store i8 %195, ptr %190, align 1, !dbg !917
    #dbg_value(i32 9, !346, !DIExpression(), !913)
  %196 = add nuw nsw i64 %59, 1, !dbg !935
    #dbg_value(i64 %196, !826, !DIExpression(), !828)
  %197 = icmp eq i64 %196, 8, !dbg !936
  br i1 %197, label %198, label %58, !dbg !937, !llvm.loop !938

198:                                              ; preds = %58
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !941
  %200 = load i32, ptr %199, align 4, !dbg !941
    #dbg_value(i32 %200, !343, !DIExpression(), !942)
    #dbg_value(i32 112, !344, !DIExpression(), !942)
    #dbg_value(i32 4, !345, !DIExpression(), !942)
    #dbg_value(i32 0, !346, !DIExpression(), !942)
    #dbg_value(!DIArgList(i32 %200, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !944)
    #dbg_value(i32 0, !350, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !944)
  %201 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !945
  %202 = and i8 %201, -32, !dbg !946
  %203 = trunc i32 %200 to i8, !dbg !946
  %204 = and i8 %203, 1, !dbg !946
  %205 = or disjoint i8 %202, %204, !dbg !946
    #dbg_value(i32 1, !346, !DIExpression(), !942)
    #dbg_value(!DIArgList(i32 %200, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !944)
    #dbg_value(i32 1, !350, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !944)
  %206 = trunc i32 %200 to i8, !dbg !947
  %207 = and i8 %206, 2, !dbg !947
  %208 = or disjoint i8 %205, %207, !dbg !947
    #dbg_value(i32 2, !346, !DIExpression(), !942)
    #dbg_value(!DIArgList(i32 %200, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !944)
    #dbg_value(i32 2, !350, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !944)
  %209 = trunc i32 %200 to i8, !dbg !948
  %210 = and i8 %209, 4, !dbg !948
  %211 = or disjoint i8 %208, %210, !dbg !948
    #dbg_value(i32 3, !346, !DIExpression(), !942)
    #dbg_value(!DIArgList(i32 %200, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !944)
    #dbg_value(i32 3, !350, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !944)
  %212 = trunc i32 %200 to i8, !dbg !949
  %213 = and i8 %212, 8, !dbg !949
  %214 = or disjoint i8 %211, %213, !dbg !949
    #dbg_value(i32 4, !346, !DIExpression(), !942)
  %215 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !950
  %216 = load i32, ptr %215, align 4, !dbg !950
    #dbg_value(i32 %216, !343, !DIExpression(), !951)
    #dbg_value(i32 116, !344, !DIExpression(), !951)
    #dbg_value(i32 1, !345, !DIExpression(), !951)
    #dbg_value(i32 0, !346, !DIExpression(), !951)
    #dbg_value(!DIArgList(i32 %216, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !953)
    #dbg_value(i32 116, !350, !DIExpression(), !953)
  %217 = trunc i32 %216 to i8, !dbg !954
  %218 = shl i8 %217, 4, !dbg !954
  %219 = and i8 %218, 16, !dbg !954
  %220 = or disjoint i8 %214, %219, !dbg !954
  store i8 %220, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !955
    #dbg_value(i32 1, !346, !DIExpression(), !951)
  br label %278, !dbg !956

221:                                              ; preds = %278
    #dbg_value(i32 0, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 119, !350, !DIExpression(), !959)
  %222 = and i8 %220, 127, !dbg !960
  %223 = trunc i32 %295 to i8, !dbg !960
  %224 = shl i8 %223, 7, !dbg !960
  %225 = or disjoint i8 %222, %224, !dbg !960
  store i8 %225, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 14), align 2, !dbg !961
    #dbg_value(i32 1, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 120, !350, !DIExpression(), !959)
  %226 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !961
  %227 = and i8 %226, -128, !dbg !962
  %228 = trunc i32 %295 to i8, !dbg !962
  %229 = lshr i8 %228, 1, !dbg !962
  %230 = and i8 %229, 1, !dbg !962
  %231 = or disjoint i8 %227, %230, !dbg !962
    #dbg_value(i32 2, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 121, !350, !DIExpression(), !959)
  %232 = trunc i32 %295 to i8, !dbg !963
  %233 = lshr i8 %232, 1, !dbg !963
  %234 = and i8 %233, 2, !dbg !963
  %235 = or disjoint i8 %231, %234, !dbg !963
    #dbg_value(i32 3, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 122, !350, !DIExpression(), !959)
  %236 = trunc i32 %295 to i8, !dbg !964
  %237 = lshr i8 %236, 1, !dbg !964
  %238 = and i8 %237, 4, !dbg !964
  %239 = or disjoint i8 %235, %238, !dbg !964
    #dbg_value(i32 4, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 123, !350, !DIExpression(), !959)
  %240 = trunc i32 %295 to i8, !dbg !965
  %241 = lshr i8 %240, 1, !dbg !965
  %242 = and i8 %241, 8, !dbg !965
  %243 = or disjoint i8 %239, %242, !dbg !965
    #dbg_value(i32 5, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 124, !350, !DIExpression(), !959)
  %244 = trunc i32 %295 to i8, !dbg !966
  %245 = lshr i8 %244, 1, !dbg !966
  %246 = and i8 %245, 16, !dbg !966
    #dbg_value(i32 6, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 125, !350, !DIExpression(), !959)
  %247 = trunc i32 %295 to i8, !dbg !967
  %248 = lshr i8 %247, 1, !dbg !967
  %249 = and i8 %248, 32, !dbg !967
    #dbg_value(i32 7, !346, !DIExpression(), !957)
    #dbg_value(!DIArgList(i32 %295, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !959)
    #dbg_value(i32 126, !350, !DIExpression(), !959)
  %250 = or disjoint i8 %243, %246, !dbg !968
  %251 = or i8 %250, %249, !dbg !968
  %252 = trunc i32 %295 to i8, !dbg !968
  %253 = lshr i8 %252, 1, !dbg !968
  %254 = and i8 %253, 64, !dbg !968
  %255 = or disjoint i8 %251, %254, !dbg !968
  store i8 %255, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 15), align 1, !dbg !961
    #dbg_value(i32 8, !346, !DIExpression(), !957)
    #dbg_value(i64 0, !821, !DIExpression(), !828)
  %256 = load i8, ptr @gChrPassBits, align 16, !dbg !969
  %257 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 8), align 8, !dbg !972
  %258 = xor i8 %257, %256, !dbg !973
  store i8 %258, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 16), align 16, !dbg !974
    #dbg_value(i64 1, !821, !DIExpression(), !828)
  %259 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 1), align 1, !dbg !969
  %260 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 9), align 1, !dbg !972
  %261 = xor i8 %260, %259, !dbg !975
  store i8 %261, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 17), align 1, !dbg !976
    #dbg_value(i64 2, !821, !DIExpression(), !828)
  %262 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 2), align 2, !dbg !969
  %263 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 10), align 2, !dbg !972
  %264 = xor i8 %263, %262, !dbg !977
  store i8 %264, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 18), align 2, !dbg !978
    #dbg_value(i64 3, !821, !DIExpression(), !828)
  %265 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 3), align 1, !dbg !969
  %266 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 11), align 1, !dbg !972
  %267 = xor i8 %266, %265, !dbg !979
  store i8 %267, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 19), align 1, !dbg !980
    #dbg_value(i64 4, !821, !DIExpression(), !828)
  %268 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 4), align 4, !dbg !969
  %269 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 12), align 4, !dbg !972
  %270 = xor i8 %269, %268, !dbg !981
  store i8 %270, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 20), align 4, !dbg !982
    #dbg_value(i64 5, !821, !DIExpression(), !828)
  %271 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 5), align 1, !dbg !969
  %272 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 13), align 1, !dbg !972
  %273 = xor i8 %272, %271, !dbg !983
  store i8 %273, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 21), align 1, !dbg !984
    #dbg_value(i64 6, !821, !DIExpression(), !828)
  %274 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 6), align 2, !dbg !969
  %275 = xor i8 %225, %274, !dbg !985
  store i8 %275, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 22), align 2, !dbg !986
    #dbg_value(i64 7, !821, !DIExpression(), !828)
  %276 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 7), align 1, !dbg !969
  %277 = xor i8 %255, %276, !dbg !987
  store i8 %277, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 23), align 1, !dbg !988
    #dbg_value(i64 8, !821, !DIExpression(), !828)
  br label %342, !dbg !989

278:                                              ; preds = %278, %198
  %279 = phi i32 [ 0, %198 ], [ %296, %278 ]
  %280 = phi i32 [ 0, %198 ], [ %295, %278 ]
    #dbg_value(i32 %279, !821, !DIExpression(), !828)
    #dbg_value(i32 %280, !822, !DIExpression(), !828)
    #dbg_value(i32 %279, !371, !DIExpression(), !990)
  %281 = lshr i32 %279, 3, !dbg !994
  %282 = zext nneg i32 %281 to i64, !dbg !995
  %283 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %282, !dbg !995
  %284 = load i8, ptr %283, align 1, !dbg !995
  %285 = zext i8 %284 to i32, !dbg !995
  %286 = and i32 %279, 6, !dbg !996
  %287 = lshr i32 %285, %286, !dbg !996
  %288 = and i32 %287, 1, !dbg !997
  %289 = add nuw nsw i32 %288, %280, !dbg !998
    #dbg_value(i32 %289, !822, !DIExpression(), !828)
    #dbg_value(i32 %279, !821, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !828)
    #dbg_value(i32 %279, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !990)
  %290 = zext i8 %284 to i32, !dbg !995
  %291 = and i32 %279, 6, !dbg !996
  %292 = or disjoint i32 %291, 1, !dbg !996
  %293 = lshr i32 %290, %292, !dbg !996
  %294 = and i32 %293, 1, !dbg !999
  %295 = add nuw nsw i32 %294, %289, !dbg !1000
    #dbg_value(i32 %295, !822, !DIExpression(), !828)
  %296 = add nuw nsw i32 %279, 2, !dbg !1001
    #dbg_value(i32 %296, !821, !DIExpression(), !828)
  %297 = icmp eq i32 %296, 128, !dbg !1002
  br i1 %297, label %221, label %278, !dbg !1003, !llvm.loop !1004

298:                                              ; preds = %342
    #dbg_value(i32 0, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 196, !350, !DIExpression(), !1008)
  %299 = and i32 %359, 1, !dbg !1009
  %300 = icmp eq i32 %299, 0, !dbg !1009
  %301 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !1010
  %302 = and i8 %301, 15, !dbg !1011
  %303 = select i1 %300, i8 0, i8 16, !dbg !1011
  %304 = or disjoint i8 %302, %303, !dbg !1011
    #dbg_value(i32 1, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 197, !350, !DIExpression(), !1008)
  %305 = and i32 %359, 2, !dbg !1012
  %306 = icmp eq i32 %305, 0, !dbg !1012
  %307 = select i1 %306, i8 0, i8 32, !dbg !1013
  %308 = or disjoint i8 %304, %307, !dbg !1013
    #dbg_value(i32 2, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 198, !350, !DIExpression(), !1008)
  %309 = and i32 %359, 4, !dbg !1014
  %310 = icmp eq i32 %309, 0, !dbg !1014
  %311 = select i1 %310, i8 0, i8 64, !dbg !1015
  %312 = or disjoint i8 %308, %311, !dbg !1015
    #dbg_value(i32 3, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 199, !350, !DIExpression(), !1008)
  %313 = and i32 %359, 8, !dbg !1016
  %314 = icmp eq i32 %313, 0, !dbg !1016
  %315 = select i1 %314, i8 0, i8 -128, !dbg !1017
  %316 = or disjoint i8 %312, %315, !dbg !1017
  store i8 %316, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 24), align 8, !dbg !1010
    #dbg_value(i32 4, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 4), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 200, !350, !DIExpression(), !1008)
  %317 = trunc i32 %359 to i8, !dbg !1018
  %318 = lshr i8 %317, 4, !dbg !1018
  %319 = and i8 %318, 1, !dbg !1018
    #dbg_value(i32 5, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 5), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 201, !350, !DIExpression(), !1008)
  %320 = trunc i32 %359 to i8, !dbg !1019
  %321 = lshr i8 %320, 4, !dbg !1019
  %322 = and i8 %321, 2, !dbg !1019
  %323 = or disjoint i8 %319, %322, !dbg !1019
    #dbg_value(i32 6, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 6), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 202, !350, !DIExpression(), !1008)
  %324 = trunc i32 %359 to i8, !dbg !1020
  %325 = lshr i8 %324, 4, !dbg !1020
  %326 = and i8 %325, 4, !dbg !1020
  %327 = or disjoint i8 %323, %326, !dbg !1020
    #dbg_value(i32 7, !346, !DIExpression(), !1006)
    #dbg_value(!DIArgList(i32 %359, i32 7), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1008)
    #dbg_value(i32 203, !350, !DIExpression(), !1008)
  %328 = trunc i32 %359 to i8, !dbg !1021
  %329 = lshr i8 %328, 4, !dbg !1021
  %330 = and i8 %329, 8, !dbg !1021
  %331 = or disjoint i8 %327, %330, !dbg !1021
    #dbg_value(i32 8, !346, !DIExpression(), !1006)
    #dbg_value(i32 0, !346, !DIExpression(), !1022)
    #dbg_value(!DIArgList(i32 %359, i32 0), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1024)
    #dbg_value(i32 204, !350, !DIExpression(), !1024)
  %332 = select i1 %300, i8 0, i8 16, !dbg !1025
    #dbg_value(i32 1, !346, !DIExpression(), !1022)
    #dbg_value(!DIArgList(i32 %359, i32 1), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1024)
    #dbg_value(i32 205, !350, !DIExpression(), !1024)
  %333 = select i1 %306, i8 0, i8 32, !dbg !1026
    #dbg_value(i32 2, !346, !DIExpression(), !1022)
    #dbg_value(!DIArgList(i32 %359, i32 2), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1024)
    #dbg_value(i32 206, !350, !DIExpression(), !1024)
  %334 = select i1 %310, i8 0, i8 64, !dbg !1027
    #dbg_value(i32 3, !346, !DIExpression(), !1022)
    #dbg_value(!DIArgList(i32 %359, i32 3), !347, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1024)
    #dbg_value(i32 207, !350, !DIExpression(), !1024)
  %335 = or disjoint i8 %331, %332, !dbg !1028
  %336 = or disjoint i8 %335, %333, !dbg !1028
  %337 = or i8 %336, %334, !dbg !1028
  %338 = select i1 %314, i8 0, i8 -128, !dbg !1028
  %339 = or disjoint i8 %337, %338, !dbg !1028
  store i8 %339, ptr getelementptr inbounds nuw (i8, ptr @gChrPassBits, i64 25), align 1, !dbg !1029
    #dbg_value(i32 4, !346, !DIExpression(), !1022)
  %340 = load i32, ptr @gChrPassMtIndex, align 4
    #dbg_value(i32 4, !821, !DIExpression(), !828)
  %341 = sext i32 %340 to i64, !dbg !1030
  br label %362, !dbg !1030

342:                                              ; preds = %342, %221
  %343 = phi i32 [ 0, %221 ], [ %360, %342 ]
  %344 = phi i32 [ 0, %221 ], [ %359, %342 ]
    #dbg_value(i32 %343, !821, !DIExpression(), !828)
    #dbg_value(i32 %344, !822, !DIExpression(), !828)
    #dbg_value(i32 %343, !371, !DIExpression(), !1031)
  %345 = lshr i32 %343, 3, !dbg !1035
  %346 = zext nneg i32 %345 to i64, !dbg !1036
  %347 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %346, !dbg !1036
  %348 = load i8, ptr %347, align 1, !dbg !1036
  %349 = zext i8 %348 to i32, !dbg !1036
  %350 = and i32 %343, 6, !dbg !1037
  %351 = lshr i32 %349, %350, !dbg !1037
  %352 = and i32 %351, 1, !dbg !1038
  %353 = add nuw nsw i32 %352, %344, !dbg !1039
    #dbg_value(i32 %353, !822, !DIExpression(), !828)
    #dbg_value(i32 %343, !821, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !828)
    #dbg_value(i32 %343, !371, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1031)
  %354 = zext i8 %348 to i32, !dbg !1036
  %355 = and i32 %343, 6, !dbg !1037
  %356 = or disjoint i32 %355, 1, !dbg !1037
  %357 = lshr i32 %354, %356, !dbg !1037
  %358 = and i32 %357, 1, !dbg !1040
  %359 = add nuw nsw i32 %358, %353, !dbg !1041
    #dbg_value(i32 %359, !822, !DIExpression(), !828)
  %360 = add nuw nsw i32 %343, 2, !dbg !1042
    #dbg_value(i32 %360, !821, !DIExpression(), !828)
  %361 = icmp eq i32 %360, 196, !dbg !1043
  br i1 %361, label %298, label %342, !dbg !1044, !llvm.loop !1045

362:                                              ; preds = %298, %362
  %363 = phi i64 [ %341, %298 ], [ %365, %362 ]
  %364 = phi i64 [ 4, %298 ], [ %382, %362 ]
    #dbg_value(i64 %364, !821, !DIExpression(), !828)
  %365 = add nsw i64 %363, 1, !dbg !1047
  %366 = getelementptr inbounds i32, ptr @gChrPassMtState, i64 %363, !dbg !1051
  %367 = load i32, ptr %366, align 4, !dbg !1052
    #dbg_value(i32 %367, !280, !DIExpression(), !1053)
  %368 = lshr i32 %367, 11, !dbg !1054
  %369 = xor i32 %368, %367, !dbg !1055
    #dbg_value(i32 %369, !280, !DIExpression(), !1053)
  %370 = shl i32 %369, 7, !dbg !1056
  %371 = and i32 %370, -1658038656, !dbg !1057
  %372 = xor i32 %371, %369, !dbg !1058
    #dbg_value(i32 %372, !280, !DIExpression(), !1053)
  %373 = shl i32 %372, 15, !dbg !1059
  %374 = and i32 %373, 63176704, !dbg !1060
  %375 = xor i32 %374, %372, !dbg !1061
    #dbg_value(!DIArgList(i32 %373, i32 %372), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744073437184000, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1053)
  %376 = lshr i32 %375, 18, !dbg !1062
  %377 = xor i32 %376, %372, !dbg !1063
    #dbg_value(!DIArgList(i32 %375, i32 %372), !280, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18, DW_OP_shr, DW_OP_LLVM_arg, 1, DW_OP_xor, DW_OP_stack_value), !1053)
  %378 = getelementptr inbounds nuw i8, ptr @gChrPassBits, i64 %364, !dbg !1064
  %379 = load i8, ptr %378, align 1, !dbg !1065
  %380 = trunc i32 %377 to i8, !dbg !1066
  %381 = xor i8 %379, %380, !dbg !1066
  store i8 %381, ptr %378, align 1, !dbg !1067
  %382 = add nuw nsw i64 %364, 1, !dbg !1068
    #dbg_value(i64 %382, !821, !DIExpression(), !828)
  %383 = icmp eq i64 %382, 26, !dbg !1069
  br i1 %383, label %384, label %362, !dbg !1070, !llvm.loop !1071

384:                                              ; preds = %362
  %385 = trunc nsw i64 %365 to i32, !dbg !1074
  store i32 %385, ptr @gChrPassMtIndex, align 4, !dbg !1074
  tail call void @ChrPass_BitsToText(i32 noundef 208) #12, !dbg !1075
  ret i32 1, !dbg !1076
}

; Function Attrs: noimplicitfloat
declare !dbg !1077 dso_local i32 @Port_Rand() local_unnamed_addr #9

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @ChrPass_GetText() local_unnamed_addr #7 !dbg !1080 {
  ret ptr @gChrPassText, !dbg !1083
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ChrPass_Nop2() local_unnamed_addr #7 !dbg !1084 {
  ret void, !dbg !1085
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ChrPass_Random(ptr noundef writeonly captures(none) initializes((0, 40)) %0) local_unnamed_addr #8 !dbg !1086 {
    #dbg_value(ptr %0, !1090, !DIExpression(), !1092)
  %2 = tail call i32 @Port_Rand() #11, !dbg !1093
  %3 = srem i32 %2, 129, !dbg !1094
  store i32 %3, ptr %0, align 4, !dbg !1095
    #dbg_value(i32 0, !1091, !DIExpression(), !1092)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i64 0, !1091, !DIExpression(), !1092)
  %5 = tail call i32 @Port_Rand() #11, !dbg !1096
  %6 = srem i32 %5, 200, !dbg !1099
  store i32 %6, ptr %4, align 4, !dbg !1100
    #dbg_value(i64 1, !1091, !DIExpression(), !1092)
  %7 = tail call i32 @Port_Rand() #11, !dbg !1096
  %8 = srem i32 %7, 200, !dbg !1101
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1102
  store i32 %8, ptr %9, align 4, !dbg !1103
    #dbg_value(i64 2, !1091, !DIExpression(), !1092)
  %10 = tail call i32 @Port_Rand() #11, !dbg !1096
  %11 = srem i32 %10, 200, !dbg !1104
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1102
  store i32 %11, ptr %12, align 4, !dbg !1105
    #dbg_value(i64 3, !1091, !DIExpression(), !1092)
  %13 = tail call i32 @Port_Rand() #11, !dbg !1096
  %14 = srem i32 %13, 200, !dbg !1106
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1102
  store i32 %14, ptr %15, align 4, !dbg !1107
    #dbg_value(i64 4, !1091, !DIExpression(), !1092)
  %16 = tail call i32 @Port_Rand() #11, !dbg !1096
  %17 = srem i32 %16, 200, !dbg !1108
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1102
  store i32 %17, ptr %18, align 4, !dbg !1109
    #dbg_value(i64 5, !1091, !DIExpression(), !1092)
  %19 = tail call i32 @Port_Rand() #11, !dbg !1096
  %20 = srem i32 %19, 200, !dbg !1110
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1102
  store i32 %20, ptr %21, align 4, !dbg !1111
    #dbg_value(i64 6, !1091, !DIExpression(), !1092)
  %22 = tail call i32 @Port_Rand() #11, !dbg !1096
  %23 = srem i32 %22, 200, !dbg !1112
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1102
  store i32 %23, ptr %24, align 4, !dbg !1113
    #dbg_value(i64 7, !1091, !DIExpression(), !1092)
  %25 = tail call i32 @Port_Rand() #11, !dbg !1096
  %26 = srem i32 %25, 200, !dbg !1114
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1102
  store i32 %26, ptr %27, align 4, !dbg !1115
    #dbg_value(i64 8, !1091, !DIExpression(), !1092)
  %28 = tail call i32 @Port_Rand() #11, !dbg !1116
  %29 = srem i32 %28, 16, !dbg !1117
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1118
  store i32 %29, ptr %30, align 4, !dbg !1119
  ret void, !dbg !1120
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @ChrPass_GetDebugText() local_unnamed_addr #7 !dbg !1121 {
  ret ptr @.str.64, !dbg !1122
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
!1 = distinct !DIGlobalVariable(name: "gChrPassMtIndex", scope: !2, file: !7, line: 14, type: !143, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/misc_a_b.c", directory: "/src")
!4 = !{!0, !5, !12, !14, !16, !18, !20, !22, !24, !26, !28, !30, !32, !34, !36, !38, !40, !42, !44, !46, !48, !50, !52, !54, !56, !58, !60, !62, !64, !66, !68, !70, !72, !74, !76, !78, !80, !82, !84, !86, !88, !90, !92, !94, !96, !98, !100, !102, !104, !106, !108, !110, !112, !114, !116, !118, !120, !122, !124, !126, !128, !130, !132, !134, !136, !138}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !7, line: 125, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "src/sys/misc_a_b.c", directory: "/src")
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
!139 = distinct !DIGlobalVariable(scope: null, file: !7, line: 284, type: !140, isLocal: true, isDefinition: true)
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
!154 = distinct !DISubprogram(name: "ChrPass_MtSeed", scope: !7, file: !7, line: 23, type: !155, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !159, keyInstructions: true)
!155 = !DISubroutineType(types: !156)
!156 = !{null, !157}
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !144, line: 18, baseType: !158)
!158 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "seed", arg: 1, scope: !154, file: !7, line: 23, type: !157)
!161 = !DILocalVariable(name: "i", scope: !154, file: !7, line: 24, type: !143)
!162 = !DILocation(line: 0, scope: !154)
!163 = !DILocation(line: 26, column: 24, scope: !154, atomGroup: 1, atomRank: 1)
!164 = !DILocation(line: 27, column: 5, scope: !154, atomGroup: 49, atomRank: 1)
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
!179 = !DILocation(line: 28, column: 101, scope: !166, atomGroup: 698, atomRank: 2)
!180 = !DILocation(line: 28, column: 28, scope: !166, atomGroup: 698, atomRank: 1)
!181 = !DILocation(line: 27, column: 27, scope: !167, atomGroup: 699, atomRank: 2)
!182 = !DILocation(line: 27, column: 5, scope: !154, atomGroup: 701, atomRank: 1)
!183 = !DILocation(line: 30, column: 21, scope: !154, atomGroup: 8, atomRank: 1)
!184 = !DILocation(line: 31, column: 1, scope: !154, atomGroup: 9, atomRank: 1)
!185 = distinct !DISubprogram(name: "ChrPass_MtSeedByArray", scope: !7, file: !7, line: 34, type: !186, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !189, keyInstructions: true)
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
!199 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197, atomGroup: 49, atomRank: 1)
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
!212 = !DILocation(line: 28, column: 101, scope: !166, inlinedAt: !197, atomGroup: 702, atomRank: 2)
!213 = !DILocation(line: 28, column: 28, scope: !166, inlinedAt: !197, atomGroup: 702, atomRank: 1)
!214 = !DILocation(line: 27, column: 27, scope: !167, inlinedAt: !197, atomGroup: 703, atomRank: 2)
!215 = !DILocation(line: 27, column: 5, scope: !154, inlinedAt: !197, atomGroup: 705, atomRank: 1)
!216 = !DILocation(line: 37, column: 13, scope: !185, atomGroup: 4, atomRank: 1)
!217 = !DILocation(line: 30, column: 21, scope: !154, inlinedAt: !197, atomGroup: 8, atomRank: 1)
!218 = !DILocation(line: 40, column: 5, scope: !185, atomGroup: 51, atomRank: 1)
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
!276 = distinct !DISubprogram(name: "ChrPass_MtNext", scope: !7, file: !7, line: 65, type: !277, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !279, keyInstructions: true)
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
!298 = distinct !DISubprogram(name: "ChrPass_ClearBits", scope: !7, file: !7, line: 77, type: !299, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !301, keyInstructions: true)
!299 = !DISubroutineType(types: !300)
!300 = !{null}
!301 = !{!302}
!302 = !DILocalVariable(name: "i", scope: !298, file: !7, line: 78, type: !143)
!303 = !DILocation(line: 0, scope: !298)
!304 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 4, atomRank: 1)
!305 = distinct !DILexicalBlock(scope: !306, file: !7, line: 80, column: 30)
!306 = distinct !DILexicalBlock(scope: !298, file: !7, line: 80, column: 5)
!307 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 56, atomRank: 1)
!308 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 60, atomRank: 1)
!309 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 64, atomRank: 1)
!310 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 68, atomRank: 1)
!311 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 72, atomRank: 1)
!312 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 76, atomRank: 1)
!313 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 80, atomRank: 1)
!314 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 84, atomRank: 1)
!315 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 88, atomRank: 1)
!316 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 92, atomRank: 1)
!317 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 96, atomRank: 1)
!318 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 100, atomRank: 1)
!319 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 104, atomRank: 1)
!320 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 108, atomRank: 1)
!321 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 112, atomRank: 1)
!322 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 116, atomRank: 1)
!323 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 120, atomRank: 1)
!324 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 124, atomRank: 1)
!325 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 128, atomRank: 1)
!326 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 132, atomRank: 1)
!327 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 136, atomRank: 1)
!328 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 140, atomRank: 1)
!329 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 144, atomRank: 1)
!330 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 148, atomRank: 1)
!331 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 152, atomRank: 1)
!332 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 156, atomRank: 1)
!333 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 160, atomRank: 1)
!334 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 164, atomRank: 1)
!335 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 168, atomRank: 1)
!336 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 172, atomRank: 1)
!337 = !DILocation(line: 81, column: 25, scope: !305, atomGroup: 176, atomRank: 1)
!338 = !DILocation(line: 83, column: 1, scope: !298, atomGroup: 7, atomRank: 1)
!339 = distinct !DISubprogram(name: "ChrPass_PutBits", scope: !7, file: !7, line: 86, type: !340, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !342, keyInstructions: true)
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
!352 = !DILocation(line: 89, column: 19, scope: !349, atomGroup: 180, atomRank: 1)
!353 = !DILocation(line: 89, column: 5, scope: !339, atomGroup: 181, atomRank: 1)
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
!367 = distinct !DISubprogram(name: "ChrPass_GetBit", scope: !7, file: !7, line: 102, type: !368, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !370, keyInstructions: true)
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
!378 = distinct !DISubprogram(name: "ChrPass_GetBits", scope: !7, file: !7, line: 107, type: !379, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !381, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{!157, !143, !143}
!381 = !{!382, !383, !384, !385}
!382 = !DILocalVariable(name: "pos", arg: 1, scope: !378, file: !7, line: 107, type: !143)
!383 = !DILocalVariable(name: "count", arg: 2, scope: !378, file: !7, line: 107, type: !143)
!384 = !DILocalVariable(name: "value", scope: !378, file: !7, line: 108, type: !157)
!385 = !DILocalVariable(name: "i", scope: !378, file: !7, line: 109, type: !143)
!386 = !DILocation(line: 0, scope: !378)
!387 = !DILocation(line: 112, column: 19, scope: !388, atomGroup: 182, atomRank: 1)
!388 = distinct !DILexicalBlock(scope: !378, file: !7, line: 112, column: 5)
!389 = !DILocation(line: 112, column: 5, scope: !378, atomGroup: 183, atomRank: 1)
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
!407 = distinct !DISubprogram(name: "ChrPass_BitsToText", scope: !7, file: !7, line: 124, type: !408, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !410, keyInstructions: true)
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
!421 = !DILocation(line: 130, column: 19, scope: !422, atomGroup: 186, atomRank: 1)
!422 = distinct !DILexicalBlock(scope: !407, file: !7, line: 130, column: 5)
!423 = !DILocation(line: 130, column: 5, scope: !407, atomGroup: 187, atomRank: 1)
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
!436 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 189, atomRank: 2)
!437 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 194, atomRank: 2)
!438 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 199, atomRank: 2)
!439 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 204, atomRank: 2)
!440 = !DILocation(line: 133, column: 19, scope: !428, atomGroup: 209, atomRank: 2)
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
!452 = distinct !DISubprogram(name: "ChrPass_TextToBits", scope: !7, file: !7, line: 141, type: !453, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !456, keyInstructions: true)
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
!465 = !DILocation(line: 147, column: 15, scope: !452, atomGroup: 215, atomRank: 1)
!466 = !DILocation(line: 147, column: 5, scope: !452, atomGroup: 216, atomRank: 1)
!467 = !DILocation(line: 148, column: 9, scope: !468, atomGroup: 214, atomRank: 1)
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
!484 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 217, atomRank: 2)
!485 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 218, atomRank: 2)
!486 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 218, atomRank: 1)
!487 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 222, atomRank: 2)
!488 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 223, atomRank: 2)
!489 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 223, atomRank: 1)
!490 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 227, atomRank: 2)
!491 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 228, atomRank: 2)
!492 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 228, atomRank: 1)
!493 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 232, atomRank: 2)
!494 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 233, atomRank: 2)
!495 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 233, atomRank: 1)
!496 = !DILocation(line: 91, column: 19, scope: !348, inlinedAt: !477, atomGroup: 237, atomRank: 2)
!497 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 238, atomRank: 2)
!498 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !477, atomGroup: 238, atomRank: 1)
!499 = !DILocation(line: 151, column: 21, scope: !478, atomGroup: 10, atomRank: 2)
!500 = !DILocation(line: 152, column: 17, scope: !478, atomGroup: 11, atomRank: 1)
!501 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 12, atomRank: 2)
!502 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 706, atomRank: 2)
!503 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 706, atomRank: 1)
!504 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 707, atomRank: 2)
!505 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 710, atomRank: 2)
!506 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 710, atomRank: 1)
!507 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 711, atomRank: 2)
!508 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 714, atomRank: 2)
!509 = !DILocation(line: 149, column: 20, scope: !470, atomGroup: 714, atomRank: 1)
!510 = !DILocation(line: 148, column: 30, scope: !472, atomGroup: 715, atomRank: 2)
!511 = !DILocation(line: 148, column: 23, scope: !472, atomGroup: 716, atomRank: 1)
!512 = !DILocation(line: 148, column: 9, scope: !468, atomGroup: 717, atomRank: 1)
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
!523 = distinct !DISubprogram(name: "ChrPass_Nop", scope: !7, file: !7, line: 160, type: !299, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!524 = !DILocation(line: 161, column: 1, scope: !523, atomGroup: 1, atomRank: 1)
!525 = distinct !DISubprogram(name: "ChrPass_Decode", scope: !7, file: !7, line: 171, type: !526, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !540, keyInstructions: true)
!526 = !DISubroutineType(types: !527)
!527 = !{!143, !528, !455}
!528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !529, size: 64)
!529 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrPassData", file: !530, line: 70, baseType: !531)
!530 = !DIFile(filename: "include/sys/misc_a.h", directory: "/src")
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrPassData", file: !530, line: 65, size: 352, elements: !532)
!532 = !{!533, !534, !538, !539}
!533 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !531, file: !530, line: 66, baseType: !143, size: 32)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !531, file: !530, line: 67, baseType: !535, size: 256, offset: 32)
!535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !143, size: 256, elements: !536)
!536 = !{!537}
!537 = !DISubrange(count: 8)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "extraSlots", scope: !531, file: !530, line: 68, baseType: !143, size: 32, offset: 288)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !531, file: !530, line: 69, baseType: !143, size: 32, offset: 320)
!540 = !{!541, !542, !543, !544, !545, !546}
!541 = !DILocalVariable(name: "out", arg: 1, scope: !525, file: !7, line: 171, type: !528)
!542 = !DILocalVariable(name: "text", arg: 2, scope: !525, file: !7, line: 171, type: !455)
!543 = !DILocalVariable(name: "i", scope: !525, file: !7, line: 172, type: !143)
!544 = !DILocalVariable(name: "sum", scope: !525, file: !7, line: 173, type: !143)
!545 = !DILocalVariable(name: "seed", scope: !525, file: !7, line: 174, type: !157)
!546 = !DILocalVariable(name: "n", scope: !525, file: !7, line: 175, type: !143)
!547 = distinct !DIAssignID()
!548 = !DILocation(line: 0, scope: !525)
!549 = !DILocation(line: 177, column: 9, scope: !550)
!550 = distinct !DILexicalBlock(scope: !525, file: !7, line: 177, column: 9)
!551 = !DILocation(line: 177, column: 22, scope: !550, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 177, column: 22, scope: !550, atomGroup: 1, atomRank: 1)
!553 = !DILocation(line: 0, scope: !298, inlinedAt: !554)
!554 = distinct !DILocation(line: 180, column: 5, scope: !525)
!555 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 4, atomRank: 1)
!556 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 56, atomRank: 1)
!557 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 60, atomRank: 1)
!558 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 64, atomRank: 1)
!559 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 68, atomRank: 1)
!560 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 72, atomRank: 1)
!561 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 76, atomRank: 1)
!562 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 80, atomRank: 1)
!563 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 84, atomRank: 1)
!564 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 88, atomRank: 1)
!565 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 92, atomRank: 1)
!566 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 96, atomRank: 1)
!567 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 100, atomRank: 1)
!568 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 104, atomRank: 1)
!569 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 108, atomRank: 1)
!570 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 112, atomRank: 1)
!571 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 116, atomRank: 1)
!572 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 120, atomRank: 1)
!573 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 124, atomRank: 1)
!574 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 128, atomRank: 1)
!575 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 132, atomRank: 1)
!576 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 136, atomRank: 1)
!577 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 140, atomRank: 1)
!578 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 144, atomRank: 1)
!579 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 148, atomRank: 1)
!580 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 152, atomRank: 1)
!581 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 156, atomRank: 1)
!582 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 160, atomRank: 1)
!583 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 164, atomRank: 1)
!584 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 168, atomRank: 1)
!585 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 172, atomRank: 1)
!586 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !554, atomGroup: 176, atomRank: 1)
!587 = !DILocation(line: 181, column: 5, scope: !525)
!588 = !DILocation(line: 0, scope: !378, inlinedAt: !589)
!589 = distinct !DILocation(line: 182, column: 12, scope: !525)
!590 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !589, atomGroup: 183, atomRank: 1)
!591 = !DILocation(line: 0, scope: !367, inlinedAt: !592)
!592 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !589)
!593 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !592)
!594 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !592)
!595 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !592)
!596 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !592, atomGroup: 1, atomRank: 2)
!597 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !589)
!598 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !589, atomGroup: 5, atomRank: 2)
!599 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !589, atomGroup: 6, atomRank: 2)
!600 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !592, atomGroup: 718, atomRank: 2)
!601 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !589, atomGroup: 719, atomRank: 2)
!602 = !DILocation(line: 112, column: 29, scope: !388, inlinedAt: !589, atomGroup: 720, atomRank: 2)
!603 = !DILocation(line: 112, column: 19, scope: !388, inlinedAt: !589, atomGroup: 721, atomRank: 1)
!604 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !589, atomGroup: 722, atomRank: 1)
!605 = distinct !{!605, !606, !607}
!606 = !DILocation(line: 112, column: 5, scope: !378, inlinedAt: !589)
!607 = !DILocation(line: 114, column: 5, scope: !378, inlinedAt: !589)
!608 = !DILocalVariable(name: "key", scope: !609, file: !7, line: 165, type: !612)
!609 = distinct !DISubprogram(name: "ChrPass_SetKey", scope: !7, file: !7, line: 164, type: !155, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !610, keyInstructions: true)
!610 = !{!611, !608}
!611 = !DILocalVariable(name: "seed", arg: 1, scope: !609, file: !7, line: 164, type: !157)
!612 = !DICompositeType(tag: DW_TAG_array_type, baseType: !157, size: 128, elements: !613)
!613 = !{!614}
!614 = !DISubrange(count: 4)
!615 = !DILocation(line: 0, scope: !609, inlinedAt: !616)
!616 = distinct !DILocation(line: 183, column: 5, scope: !525)
!617 = !DILocation(line: 165, column: 5, scope: !609, inlinedAt: !616)
!618 = !DILocation(line: 165, column: 18, scope: !609, inlinedAt: !616, atomGroup: 1, atomRank: 1)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 165, column: 18, scope: !609, inlinedAt: !616)
!621 = !DILocation(line: 165, column: 31, scope: !609, inlinedAt: !616, atomGroup: 1, atomRank: 2)
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 165, column: 41, scope: !609, inlinedAt: !616, atomGroup: 1, atomRank: 2)
!624 = distinct !DIAssignID()
!625 = !DILocation(line: 165, column: 51, scope: !609, inlinedAt: !616, atomGroup: 1, atomRank: 2)
!626 = distinct !DIAssignID()
!627 = !DILocation(line: 167, column: 5, scope: !609, inlinedAt: !616)
!628 = !DILocation(line: 168, column: 1, scope: !609, inlinedAt: !616)
!629 = !DILocation(line: 184, column: 5, scope: !525, atomGroup: 243, atomRank: 1)
!630 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !631, atomGroup: 2, atomRank: 1)
!631 = distinct !DILocation(line: 185, column: 28, scope: !632)
!632 = distinct !DILexicalBlock(scope: !633, file: !7, line: 184, column: 30)
!633 = distinct !DILexicalBlock(scope: !525, file: !7, line: 184, column: 5)
!634 = !DILocation(line: 188, column: 5, scope: !525, atomGroup: 245, atomRank: 1)
!635 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !631, atomGroup: 2, atomRank: 2)
!636 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !631)
!637 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !631, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 0, scope: !276, inlinedAt: !631)
!639 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !631)
!640 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !631, atomGroup: 3, atomRank: 2)
!641 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !631)
!642 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !631)
!643 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !631, atomGroup: 4, atomRank: 2)
!644 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !631)
!645 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !631)
!646 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !631, atomGroup: 5, atomRank: 2)
!647 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !631)
!648 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !631, atomGroup: 6, atomRank: 2)
!649 = !DILocation(line: 185, column: 9, scope: !632)
!650 = !DILocation(line: 185, column: 25, scope: !632)
!651 = !DILocation(line: 185, column: 25, scope: !632, atomGroup: 7, atomRank: 2)
!652 = !DILocation(line: 185, column: 25, scope: !632, atomGroup: 7, atomRank: 1)
!653 = !DILocation(line: 184, column: 26, scope: !633, atomGroup: 8, atomRank: 2)
!654 = !DILocation(line: 184, column: 19, scope: !633, atomGroup: 5, atomRank: 1)
!655 = !DILocation(line: 184, column: 5, scope: !525, atomGroup: 6, atomRank: 1)
!656 = distinct !{!656, !657, !658}
!657 = !DILocation(line: 184, column: 5, scope: !525)
!658 = !DILocation(line: 186, column: 5, scope: !525)
!659 = !DILocation(line: 0, scope: !378, inlinedAt: !660)
!660 = distinct !DILocation(line: 191, column: 16, scope: !661)
!661 = distinct !DILexicalBlock(scope: !525, file: !7, line: 191, column: 9)
!662 = !DILocation(line: 0, scope: !367, inlinedAt: !663)
!663 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !660)
!664 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !663)
!665 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !663)
!666 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !660)
!667 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 253, atomRank: 2)
!668 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 258, atomRank: 2)
!669 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 263, atomRank: 2)
!670 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 268, atomRank: 2)
!671 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 273, atomRank: 2)
!672 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 278, atomRank: 2)
!673 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !660, atomGroup: 283, atomRank: 2)
!674 = !DILocation(line: 191, column: 13, scope: !661, atomGroup: 17, atomRank: 2)
!675 = !DILocation(line: 191, column: 13, scope: !661, atomGroup: 17, atomRank: 1)
!676 = !DILocation(line: 0, scope: !367, inlinedAt: !677)
!677 = distinct !DILocation(line: 189, column: 16, scope: !678)
!678 = distinct !DILexicalBlock(scope: !679, file: !7, line: 188, column: 32)
!679 = distinct !DILexicalBlock(scope: !525, file: !7, line: 188, column: 5)
!680 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !677)
!681 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !677)
!682 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !677)
!683 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !677, atomGroup: 1, atomRank: 2)
!684 = !DILocation(line: 189, column: 13, scope: !678, atomGroup: 14, atomRank: 2)
!685 = !DILocation(line: 188, column: 19, scope: !679, atomGroup: 12, atomRank: 1)
!686 = !DILocation(line: 188, column: 5, scope: !525, atomGroup: 13, atomRank: 1)
!687 = distinct !{!687, !688, !689}
!688 = !DILocation(line: 188, column: 5, scope: !525)
!689 = !DILocation(line: 190, column: 5, scope: !525)
!690 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !677, atomGroup: 723, atomRank: 2)
!691 = !DILocation(line: 189, column: 13, scope: !678, atomGroup: 724, atomRank: 2)
!692 = !DILocation(line: 188, column: 28, scope: !679, atomGroup: 725, atomRank: 2)
!693 = !DILocation(line: 188, column: 5, scope: !525, atomGroup: 727, atomRank: 1)
!694 = !DILocation(line: 0, scope: !378, inlinedAt: !695)
!695 = distinct !DILocation(line: 198, column: 16, scope: !696)
!696 = distinct !DILexicalBlock(scope: !525, file: !7, line: 198, column: 9)
!697 = !DILocation(line: 0, scope: !367, inlinedAt: !698)
!698 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !695)
!699 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !698)
!700 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !698)
!701 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !698, atomGroup: 1, atomRank: 2)
!702 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !695)
!703 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 288, atomRank: 2)
!704 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 293, atomRank: 2)
!705 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 298, atomRank: 2)
!706 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 308, atomRank: 2)
!707 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 313, atomRank: 2)
!708 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !695, atomGroup: 318, atomRank: 2)
!709 = !DILocation(line: 198, column: 13, scope: !696, atomGroup: 26, atomRank: 2)
!710 = !DILocation(line: 0, scope: !378, inlinedAt: !711)
!711 = distinct !DILocation(line: 203, column: 24, scope: !712)
!712 = distinct !DILexicalBlock(scope: !525, file: !7, line: 203, column: 9)
!713 = !DILocation(line: 0, scope: !367, inlinedAt: !714)
!714 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !711)
!715 = !DILocation(line: 198, column: 13, scope: !696, atomGroup: 26, atomRank: 1)
!716 = !DILocation(line: 0, scope: !367, inlinedAt: !717)
!717 = distinct !DILocation(line: 196, column: 16, scope: !718)
!718 = distinct !DILexicalBlock(scope: !719, file: !7, line: 195, column: 32)
!719 = distinct !DILexicalBlock(scope: !525, file: !7, line: 195, column: 5)
!720 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !717)
!721 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !717)
!722 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !717)
!723 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !717, atomGroup: 1, atomRank: 2)
!724 = !DILocation(line: 196, column: 13, scope: !718, atomGroup: 23, atomRank: 2)
!725 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !717, atomGroup: 728, atomRank: 2)
!726 = !DILocation(line: 196, column: 13, scope: !718, atomGroup: 729, atomRank: 2)
!727 = !DILocation(line: 195, column: 28, scope: !719, atomGroup: 730, atomRank: 2)
!728 = !DILocation(line: 195, column: 19, scope: !719, atomGroup: 731, atomRank: 1)
!729 = !DILocation(line: 195, column: 5, scope: !525, atomGroup: 732, atomRank: 1)
!730 = distinct !{!730, !731, !732}
!731 = !DILocation(line: 195, column: 5, scope: !525)
!732 = !DILocation(line: 197, column: 5, scope: !525)
!733 = !DILocation(line: 207, column: 13, scope: !734)
!734 = distinct !DILexicalBlock(scope: !735, file: !7, line: 207, column: 13)
!735 = distinct !DILexicalBlock(scope: !736, file: !7, line: 206, column: 29)
!736 = distinct !DILexicalBlock(scope: !525, file: !7, line: 206, column: 5)
!737 = !DILocation(line: 207, column: 38, scope: !734)
!738 = !DILocation(line: 207, column: 56, scope: !734)
!739 = !DILocation(line: 207, column: 54, scope: !734)
!740 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 33, atomRank: 2)
!741 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 33, atomRank: 1)
!742 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 337, atomRank: 2)
!743 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 337, atomRank: 1)
!744 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 341, atomRank: 2)
!745 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 341, atomRank: 1)
!746 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 345, atomRank: 2)
!747 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 345, atomRank: 1)
!748 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 349, atomRank: 2)
!749 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 349, atomRank: 1)
!750 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 353, atomRank: 2)
!751 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 353, atomRank: 1)
!752 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 357, atomRank: 2)
!753 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 357, atomRank: 1)
!754 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 361, atomRank: 2)
!755 = !DILocation(line: 207, column: 34, scope: !734, atomGroup: 361, atomRank: 1)
!756 = !DILocation(line: 0, scope: !378, inlinedAt: !757)
!757 = distinct !DILocation(line: 211, column: 19, scope: !525)
!758 = !DILocation(line: 0, scope: !367, inlinedAt: !759)
!759 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !757)
!760 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !759)
!761 = !DILocation(line: 211, column: 17, scope: !525, atomGroup: 37, atomRank: 1)
!762 = !DILocation(line: 212, column: 5, scope: !525, atomGroup: 251, atomRank: 1)
!763 = !DILocation(line: 213, column: 49, scope: !764)
!764 = distinct !DILexicalBlock(scope: !765, file: !7, line: 212, column: 29)
!765 = distinct !DILexicalBlock(scope: !525, file: !7, line: 212, column: 5)
!766 = !DILocation(line: 213, column: 45, scope: !764)
!767 = !DILocation(line: 0, scope: !378, inlinedAt: !768)
!768 = distinct !DILocation(line: 213, column: 24, scope: !764)
!769 = !DILocation(line: 0, scope: !367, inlinedAt: !770)
!770 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !768)
!771 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !770)
!772 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !770)
!773 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !770)
!774 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !770, atomGroup: 1, atomRank: 2)
!775 = !DILocation(line: 113, column: 42, scope: !391, inlinedAt: !768)
!776 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 401, atomRank: 2)
!777 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 406, atomRank: 2)
!778 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 411, atomRank: 2)
!779 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 416, atomRank: 2)
!780 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 421, atomRank: 2)
!781 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 426, atomRank: 2)
!782 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 431, atomRank: 2)
!783 = !DILocation(line: 113, column: 35, scope: !391, inlinedAt: !768)
!784 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !768, atomGroup: 436, atomRank: 2)
!785 = !DILocation(line: 213, column: 9, scope: !764)
!786 = !DILocation(line: 213, column: 22, scope: !764, atomGroup: 41, atomRank: 1)
!787 = !DILocation(line: 212, column: 25, scope: !765, atomGroup: 42, atomRank: 2)
!788 = !DILocation(line: 212, column: 19, scope: !765, atomGroup: 39, atomRank: 1)
!789 = !DILocation(line: 212, column: 5, scope: !525, atomGroup: 40, atomRank: 1)
!790 = distinct !{!790, !791, !792}
!791 = !DILocation(line: 212, column: 5, scope: !525)
!792 = !DILocation(line: 214, column: 5, scope: !525)
!793 = !DILocation(line: 0, scope: !378, inlinedAt: !794)
!794 = distinct !DILocation(line: 215, column: 23, scope: !525)
!795 = !DILocation(line: 0, scope: !367, inlinedAt: !796)
!796 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !794)
!797 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !796)
!798 = !DILocation(line: 113, column: 15, scope: !391, inlinedAt: !794, atomGroup: 451, atomRank: 2)
!799 = !DILocation(line: 215, column: 10, scope: !525)
!800 = !DILocation(line: 215, column: 21, scope: !525, atomGroup: 44, atomRank: 1)
!801 = !DILocation(line: 0, scope: !378, inlinedAt: !802)
!802 = distinct !DILocation(line: 216, column: 18, scope: !525)
!803 = !DILocation(line: 0, scope: !367, inlinedAt: !804)
!804 = distinct !DILocation(line: 113, column: 18, scope: !391, inlinedAt: !802)
!805 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !804)
!806 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !804, atomGroup: 1, atomRank: 2)
!807 = !DILocation(line: 216, column: 10, scope: !525)
!808 = !DILocation(line: 216, column: 16, scope: !525, atomGroup: 45, atomRank: 1)
!809 = !DILocation(line: 217, column: 5, scope: !525, atomGroup: 46, atomRank: 1)
!810 = !DILocation(line: 218, column: 1, scope: !525, atomGroup: 47, atomRank: 1)
!811 = !DISubprogram(name: "strlen", scope: !7, file: !7, line: 7, type: !812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!812 = !DISubroutineType(types: !813)
!813 = !{!157, !814}
!814 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !815, size: 64)
!815 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!816 = distinct !DISubprogram(name: "ChrPass_Encode", scope: !7, file: !7, line: 221, type: !817, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !819, keyInstructions: true)
!817 = !DISubroutineType(types: !818)
!818 = !{!143, !528}
!819 = !{!820, !821, !822, !823, !824, !825, !826}
!820 = !DILocalVariable(name: "in", arg: 1, scope: !816, file: !7, line: 221, type: !528)
!821 = !DILocalVariable(name: "i", scope: !816, file: !7, line: 222, type: !143)
!822 = !DILocalVariable(name: "sum", scope: !816, file: !7, line: 223, type: !143)
!823 = !DILocalVariable(name: "seed", scope: !816, file: !7, line: 224, type: !157)
!824 = !DILocalVariable(name: "hi", scope: !816, file: !7, line: 225, type: !143)
!825 = !DILocalVariable(name: "lo", scope: !816, file: !7, line: 226, type: !143)
!826 = !DILocalVariable(name: "n", scope: !816, file: !7, line: 227, type: !143)
!827 = distinct !DIAssignID()
!828 = !DILocation(line: 0, scope: !816)
!829 = !DILocation(line: 229, column: 10, scope: !816, atomGroup: 1, atomRank: 2)
!830 = !DILocation(line: 230, column: 10, scope: !816, atomGroup: 2, atomRank: 2)
!831 = !DILocation(line: 231, column: 16, scope: !816)
!832 = !DILocation(line: 231, column: 29, scope: !816)
!833 = !DILocation(line: 231, column: 23, scope: !816, atomGroup: 3, atomRank: 2)
!834 = !DILocation(line: 0, scope: !609, inlinedAt: !835)
!835 = distinct !DILocation(line: 232, column: 5, scope: !816)
!836 = !DILocation(line: 165, column: 5, scope: !609, inlinedAt: !835)
!837 = !DILocation(line: 165, column: 18, scope: !609, inlinedAt: !835, atomGroup: 1, atomRank: 1)
!838 = distinct !DIAssignID()
!839 = !DILocation(line: 165, column: 18, scope: !609, inlinedAt: !835)
!840 = !DILocation(line: 165, column: 31, scope: !609, inlinedAt: !835, atomGroup: 1, atomRank: 2)
!841 = distinct !DIAssignID()
!842 = !DILocation(line: 165, column: 41, scope: !609, inlinedAt: !835, atomGroup: 1, atomRank: 2)
!843 = distinct !DIAssignID()
!844 = !DILocation(line: 165, column: 51, scope: !609, inlinedAt: !835, atomGroup: 1, atomRank: 2)
!845 = distinct !DIAssignID()
!846 = !DILocation(line: 167, column: 5, scope: !609, inlinedAt: !835)
!847 = !DILocation(line: 168, column: 1, scope: !609, inlinedAt: !835)
!848 = !DILocation(line: 0, scope: !298, inlinedAt: !849)
!849 = distinct !DILocation(line: 233, column: 5, scope: !816)
!850 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 4, atomRank: 1)
!851 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 56, atomRank: 1)
!852 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 60, atomRank: 1)
!853 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 64, atomRank: 1)
!854 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 68, atomRank: 1)
!855 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 72, atomRank: 1)
!856 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 76, atomRank: 1)
!857 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 80, atomRank: 1)
!858 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 84, atomRank: 1)
!859 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 88, atomRank: 1)
!860 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 92, atomRank: 1)
!861 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 96, atomRank: 1)
!862 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 100, atomRank: 1)
!863 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 104, atomRank: 1)
!864 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 108, atomRank: 1)
!865 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 112, atomRank: 1)
!866 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 116, atomRank: 1)
!867 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 120, atomRank: 1)
!868 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 124, atomRank: 1)
!869 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 128, atomRank: 1)
!870 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 132, atomRank: 1)
!871 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 136, atomRank: 1)
!872 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 140, atomRank: 1)
!873 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 144, atomRank: 1)
!874 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 148, atomRank: 1)
!875 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 152, atomRank: 1)
!876 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 156, atomRank: 1)
!877 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 160, atomRank: 1)
!878 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 164, atomRank: 1)
!879 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 168, atomRank: 1)
!880 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 172, atomRank: 1)
!881 = !DILocation(line: 81, column: 25, scope: !305, inlinedAt: !849, atomGroup: 176, atomRank: 1)
!882 = !DILocation(line: 0, scope: !339, inlinedAt: !883)
!883 = distinct !DILocation(line: 234, column: 5, scope: !816)
!884 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !883, atomGroup: 181, atomRank: 1)
!885 = !DILocation(line: 0, scope: !348, inlinedAt: !883)
!886 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !883, atomGroup: 6, atomRank: 2)
!887 = !DILocation(line: 0, scope: !357, inlinedAt: !883)
!888 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !883, atomGroup: 6, atomRank: 1)
!889 = !DILocation(line: 89, column: 29, scope: !349, inlinedAt: !883, atomGroup: 9, atomRank: 2)
!890 = !DILocation(line: 89, column: 19, scope: !349, inlinedAt: !883, atomGroup: 2, atomRank: 1)
!891 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !883, atomGroup: 3, atomRank: 1)
!892 = distinct !{!892, !893, !894}
!893 = !DILocation(line: 89, column: 5, scope: !339, inlinedAt: !883)
!894 = !DILocation(line: 98, column: 5, scope: !339, inlinedAt: !883)
!895 = !DILocation(line: 235, column: 25, scope: !816)
!896 = !DILocation(line: 0, scope: !339, inlinedAt: !897)
!897 = distinct !DILocation(line: 235, column: 5, scope: !816)
!898 = !DILocation(line: 0, scope: !348, inlinedAt: !897)
!899 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 6, atomRank: 1)
!900 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 466, atomRank: 1)
!901 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 471, atomRank: 1)
!902 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 476, atomRank: 1)
!903 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 481, atomRank: 1)
!904 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 486, atomRank: 1)
!905 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 491, atomRank: 1)
!906 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !897, atomGroup: 496, atomRank: 1)
!907 = !DILocation(line: 0, scope: !357, inlinedAt: !897)
!908 = !DILocation(line: 236, column: 5, scope: !816, atomGroup: 456, atomRank: 1)
!909 = !DILocation(line: 237, column: 25, scope: !910)
!910 = distinct !DILexicalBlock(scope: !911, file: !7, line: 236, column: 29)
!911 = distinct !DILexicalBlock(scope: !816, file: !7, line: 236, column: 5)
!912 = !DILocation(line: 237, column: 47, scope: !910)
!913 = !DILocation(line: 0, scope: !339, inlinedAt: !914)
!914 = distinct !DILocation(line: 237, column: 9, scope: !910)
!915 = !DILocation(line: 0, scope: !348, inlinedAt: !914)
!916 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 6, atomRank: 2)
!917 = !DILocation(line: 0, scope: !357, inlinedAt: !914)
!918 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 6, atomRank: 1)
!919 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 501, atomRank: 2)
!920 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 501, atomRank: 1)
!921 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 506, atomRank: 2)
!922 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 506, atomRank: 1)
!923 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 511, atomRank: 2)
!924 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 511, atomRank: 1)
!925 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 516, atomRank: 2)
!926 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 516, atomRank: 1)
!927 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 521, atomRank: 2)
!928 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 521, atomRank: 1)
!929 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 526, atomRank: 2)
!930 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 526, atomRank: 1)
!931 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 531, atomRank: 2)
!932 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 531, atomRank: 1)
!933 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 536, atomRank: 2)
!934 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !914, atomGroup: 536, atomRank: 1)
!935 = !DILocation(line: 236, column: 25, scope: !911, atomGroup: 7, atomRank: 2)
!936 = !DILocation(line: 236, column: 19, scope: !911, atomGroup: 5, atomRank: 1)
!937 = !DILocation(line: 236, column: 5, scope: !816, atomGroup: 6, atomRank: 1)
!938 = distinct !{!938, !939, !940}
!939 = !DILocation(line: 236, column: 5, scope: !816)
!940 = !DILocation(line: 238, column: 5, scope: !816)
!941 = !DILocation(line: 239, column: 25, scope: !816)
!942 = !DILocation(line: 0, scope: !339, inlinedAt: !943)
!943 = distinct !DILocation(line: 239, column: 5, scope: !816)
!944 = !DILocation(line: 0, scope: !348, inlinedAt: !943)
!945 = !DILocation(line: 0, scope: !357, inlinedAt: !943)
!946 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !943, atomGroup: 6, atomRank: 1)
!947 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !943, atomGroup: 541, atomRank: 1)
!948 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !943, atomGroup: 546, atomRank: 1)
!949 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !943, atomGroup: 551, atomRank: 1)
!950 = !DILocation(line: 240, column: 25, scope: !816)
!951 = !DILocation(line: 0, scope: !339, inlinedAt: !952)
!952 = distinct !DILocation(line: 240, column: 5, scope: !816)
!953 = !DILocation(line: 0, scope: !348, inlinedAt: !952)
!954 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !952, atomGroup: 6, atomRank: 1)
!955 = !DILocation(line: 0, scope: !357, inlinedAt: !952)
!956 = !DILocation(line: 242, column: 5, scope: !816)
!957 = !DILocation(line: 0, scope: !339, inlinedAt: !958)
!958 = distinct !DILocation(line: 245, column: 5, scope: !816)
!959 = !DILocation(line: 0, scope: !348, inlinedAt: !958)
!960 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 6, atomRank: 1)
!961 = !DILocation(line: 0, scope: !357, inlinedAt: !958)
!962 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 556, atomRank: 1)
!963 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 561, atomRank: 1)
!964 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 566, atomRank: 1)
!965 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 571, atomRank: 1)
!966 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 576, atomRank: 1)
!967 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 581, atomRank: 1)
!968 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !958, atomGroup: 586, atomRank: 1)
!969 = !DILocation(line: 247, column: 32, scope: !970)
!970 = distinct !DILexicalBlock(scope: !971, file: !7, line: 246, column: 29)
!971 = distinct !DILexicalBlock(scope: !816, file: !7, line: 246, column: 5)
!972 = !DILocation(line: 247, column: 50, scope: !970)
!973 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 19, atomRank: 3)
!974 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 19, atomRank: 1)
!975 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 590, atomRank: 3)
!976 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 590, atomRank: 1)
!977 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 594, atomRank: 3)
!978 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 594, atomRank: 1)
!979 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 598, atomRank: 3)
!980 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 598, atomRank: 1)
!981 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 602, atomRank: 3)
!982 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 602, atomRank: 1)
!983 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 606, atomRank: 3)
!984 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 606, atomRank: 1)
!985 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 610, atomRank: 3)
!986 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 610, atomRank: 1)
!987 = !DILocation(line: 247, column: 48, scope: !970, atomGroup: 614, atomRank: 3)
!988 = !DILocation(line: 247, column: 30, scope: !970, atomGroup: 614, atomRank: 1)
!989 = !DILocation(line: 250, column: 5, scope: !816)
!990 = !DILocation(line: 0, scope: !367, inlinedAt: !991)
!991 = distinct !DILocation(line: 243, column: 16, scope: !992)
!992 = distinct !DILexicalBlock(scope: !993, file: !7, line: 242, column: 32)
!993 = distinct !DILexicalBlock(scope: !816, file: !7, line: 242, column: 5)
!994 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !991)
!995 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !991)
!996 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !991)
!997 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !991, atomGroup: 1, atomRank: 2)
!998 = !DILocation(line: 243, column: 13, scope: !992, atomGroup: 13, atomRank: 2)
!999 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !991, atomGroup: 733, atomRank: 2)
!1000 = !DILocation(line: 243, column: 13, scope: !992, atomGroup: 734, atomRank: 2)
!1001 = !DILocation(line: 242, column: 28, scope: !993, atomGroup: 735, atomRank: 2)
!1002 = !DILocation(line: 242, column: 19, scope: !993, atomGroup: 736, atomRank: 1)
!1003 = !DILocation(line: 242, column: 5, scope: !816, atomGroup: 737, atomRank: 1)
!1004 = distinct !{!1004, !956, !1005}
!1005 = !DILocation(line: 244, column: 5, scope: !816)
!1006 = !DILocation(line: 0, scope: !339, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 253, column: 5, scope: !816)
!1008 = !DILocation(line: 0, scope: !348, inlinedAt: !1007)
!1009 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 6, atomRank: 2)
!1010 = !DILocation(line: 0, scope: !357, inlinedAt: !1007)
!1011 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 6, atomRank: 1)
!1012 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 619, atomRank: 2)
!1013 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 619, atomRank: 1)
!1014 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 624, atomRank: 2)
!1015 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 624, atomRank: 1)
!1016 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 629, atomRank: 2)
!1017 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 629, atomRank: 1)
!1018 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 634, atomRank: 1)
!1019 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 639, atomRank: 1)
!1020 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 644, atomRank: 1)
!1021 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1007, atomGroup: 649, atomRank: 1)
!1022 = !DILocation(line: 0, scope: !339, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 254, column: 5, scope: !816)
!1024 = !DILocation(line: 0, scope: !348, inlinedAt: !1023)
!1025 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1023, atomGroup: 6, atomRank: 1)
!1026 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1023, atomGroup: 654, atomRank: 1)
!1027 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1023, atomGroup: 659, atomRank: 1)
!1028 = !DILocation(line: 93, column: 13, scope: !357, inlinedAt: !1023, atomGroup: 664, atomRank: 1)
!1029 = !DILocation(line: 0, scope: !357, inlinedAt: !1023)
!1030 = !DILocation(line: 255, column: 5, scope: !816, atomGroup: 464, atomRank: 1)
!1031 = !DILocation(line: 0, scope: !367, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 251, column: 16, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !7, line: 250, column: 32)
!1034 = distinct !DILexicalBlock(scope: !816, file: !7, line: 250, column: 5)
!1035 = !DILocation(line: 103, column: 30, scope: !367, inlinedAt: !1032)
!1036 = !DILocation(line: 103, column: 13, scope: !367, inlinedAt: !1032)
!1037 = !DILocation(line: 103, column: 35, scope: !367, inlinedAt: !1032)
!1038 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1032, atomGroup: 1, atomRank: 2)
!1039 = !DILocation(line: 251, column: 13, scope: !1033, atomGroup: 26, atomRank: 2)
!1040 = !DILocation(line: 103, column: 49, scope: !367, inlinedAt: !1032, atomGroup: 738, atomRank: 2)
!1041 = !DILocation(line: 251, column: 13, scope: !1033, atomGroup: 739, atomRank: 2)
!1042 = !DILocation(line: 250, column: 28, scope: !1034, atomGroup: 740, atomRank: 2)
!1043 = !DILocation(line: 250, column: 19, scope: !1034, atomGroup: 741, atomRank: 1)
!1044 = !DILocation(line: 250, column: 5, scope: !816, atomGroup: 742, atomRank: 1)
!1045 = distinct !{!1045, !989, !1046}
!1046 = !DILocation(line: 252, column: 5, scope: !816)
!1047 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1048, atomGroup: 2, atomRank: 2)
!1048 = distinct !DILocation(line: 256, column: 28, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1050, file: !7, line: 255, column: 30)
!1050 = distinct !DILexicalBlock(scope: !816, file: !7, line: 255, column: 5)
!1051 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1048)
!1052 = !DILocation(line: 68, column: 9, scope: !276, inlinedAt: !1048, atomGroup: 1, atomRank: 2)
!1053 = !DILocation(line: 0, scope: !276, inlinedAt: !1048)
!1054 = !DILocation(line: 69, column: 12, scope: !276, inlinedAt: !1048)
!1055 = !DILocation(line: 69, column: 7, scope: !276, inlinedAt: !1048, atomGroup: 3, atomRank: 2)
!1056 = !DILocation(line: 70, column: 13, scope: !276, inlinedAt: !1048)
!1057 = !DILocation(line: 70, column: 19, scope: !276, inlinedAt: !1048)
!1058 = !DILocation(line: 70, column: 7, scope: !276, inlinedAt: !1048, atomGroup: 4, atomRank: 2)
!1059 = !DILocation(line: 71, column: 13, scope: !276, inlinedAt: !1048)
!1060 = !DILocation(line: 71, column: 20, scope: !276, inlinedAt: !1048)
!1061 = !DILocation(line: 71, column: 7, scope: !276, inlinedAt: !1048, atomGroup: 5, atomRank: 2)
!1062 = !DILocation(line: 72, column: 12, scope: !276, inlinedAt: !1048)
!1063 = !DILocation(line: 72, column: 7, scope: !276, inlinedAt: !1048, atomGroup: 6, atomRank: 2)
!1064 = !DILocation(line: 256, column: 9, scope: !1049)
!1065 = !DILocation(line: 256, column: 25, scope: !1049)
!1066 = !DILocation(line: 256, column: 25, scope: !1049, atomGroup: 32, atomRank: 2)
!1067 = !DILocation(line: 256, column: 25, scope: !1049, atomGroup: 32, atomRank: 1)
!1068 = !DILocation(line: 255, column: 26, scope: !1050, atomGroup: 33, atomRank: 2)
!1069 = !DILocation(line: 255, column: 19, scope: !1050, atomGroup: 30, atomRank: 1)
!1070 = !DILocation(line: 255, column: 5, scope: !816, atomGroup: 31, atomRank: 1)
!1071 = distinct !{!1071, !1072, !1073}
!1072 = !DILocation(line: 255, column: 5, scope: !816)
!1073 = !DILocation(line: 257, column: 5, scope: !816)
!1074 = !DILocation(line: 68, column: 40, scope: !276, inlinedAt: !1048, atomGroup: 2, atomRank: 1)
!1075 = !DILocation(line: 258, column: 5, scope: !816)
!1076 = !DILocation(line: 259, column: 5, scope: !816, atomGroup: 36, atomRank: 1)
!1077 = !DISubprogram(name: "Port_Rand", scope: !7, file: !7, line: 8, type: !1078, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = !DISubroutineType(types: !1079)
!1079 = !{!143}
!1080 = distinct !DISubprogram(name: "ChrPass_GetText", scope: !7, file: !7, line: 263, type: !1081, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{!455}
!1083 = !DILocation(line: 264, column: 5, scope: !1080, atomGroup: 1, atomRank: 1)
!1084 = distinct !DISubprogram(name: "ChrPass_Nop2", scope: !7, file: !7, line: 268, type: !299, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1085 = !DILocation(line: 269, column: 1, scope: !1084, atomGroup: 1, atomRank: 1)
!1086 = distinct !DISubprogram(name: "ChrPass_Random", scope: !7, file: !7, line: 272, type: !1087, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1089, keyInstructions: true)
!1087 = !DISubroutineType(types: !1088)
!1088 = !{null, !528}
!1089 = !{!1090, !1091}
!1090 = !DILocalVariable(name: "out", arg: 1, scope: !1086, file: !7, line: 272, type: !528)
!1091 = !DILocalVariable(name: "i", scope: !1086, file: !7, line: 273, type: !143)
!1092 = !DILocation(line: 0, scope: !1086)
!1093 = !DILocation(line: 275, column: 19, scope: !1086)
!1094 = !DILocation(line: 275, column: 31, scope: !1086, atomGroup: 1, atomRank: 2)
!1095 = !DILocation(line: 275, column: 17, scope: !1086, atomGroup: 1, atomRank: 1)
!1096 = !DILocation(line: 277, column: 24, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1098, file: !7, line: 276, column: 29)
!1098 = distinct !DILexicalBlock(scope: !1086, file: !7, line: 276, column: 5)
!1099 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 5, atomRank: 2)
!1100 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 5, atomRank: 1)
!1101 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 670, atomRank: 2)
!1102 = !DILocation(line: 277, column: 9, scope: !1097)
!1103 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 670, atomRank: 1)
!1104 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 674, atomRank: 2)
!1105 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 674, atomRank: 1)
!1106 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 678, atomRank: 2)
!1107 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 678, atomRank: 1)
!1108 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 682, atomRank: 2)
!1109 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 682, atomRank: 1)
!1110 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 686, atomRank: 2)
!1111 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 686, atomRank: 1)
!1112 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 690, atomRank: 2)
!1113 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 690, atomRank: 1)
!1114 = !DILocation(line: 277, column: 36, scope: !1097, atomGroup: 694, atomRank: 2)
!1115 = !DILocation(line: 277, column: 22, scope: !1097, atomGroup: 694, atomRank: 1)
!1116 = !DILocation(line: 279, column: 23, scope: !1086)
!1117 = !DILocation(line: 279, column: 35, scope: !1086, atomGroup: 8, atomRank: 2)
!1118 = !DILocation(line: 279, column: 10, scope: !1086)
!1119 = !DILocation(line: 279, column: 21, scope: !1086, atomGroup: 8, atomRank: 1)
!1120 = !DILocation(line: 280, column: 1, scope: !1086, atomGroup: 9, atomRank: 1)
!1121 = distinct !DISubprogram(name: "ChrPass_GetDebugText", scope: !7, file: !7, line: 283, type: !1081, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1122 = !DILocation(line: 284, column: 5, scope: !1121, atomGroup: 1, atomRank: 1)
