; ModuleID = '/src/port/src/plat_movie.c'
source_filename = "/src/port/src/plat_movie.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@sStarted = internal unnamed_addr global i1 false, align 4, !dbg !0
@sEnd = internal unnamed_addr global i32 0, align 4, !dbg !17
@sMovie = internal unnamed_addr global ptr null, align 8, !dbg !10
@sFrame = internal global [917504 x i8] zeroinitializer, align 16, !dbg !20
@.str = private unnamed_addr constant [13 x i8] c"BT3_PAD_PLAY\00", align 1, !dbg !28
@gPortMoviePath = external global [512 x i8], align 16
@.str.1 = private unnamed_addr constant [12 x i8] c"BT3_NOMOVIE\00", align 1, !dbg !34

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceMpegInit() local_unnamed_addr #0 !dbg !47 {
  ret i32 0, !dbg !50
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceMpegCreate(ptr noundef readnone captures(none) %0, ptr noundef readnone captures(none) %1, i32 noundef %2) local_unnamed_addr #1 !dbg !51 {
    #dbg_value(ptr %0, !55, !DIExpression(), !58)
    #dbg_value(ptr %1, !56, !DIExpression(), !58)
    #dbg_value(i32 %2, !57, !DIExpression(), !58)
  %4 = load ptr, ptr @sMovie, align 8, !dbg !59
  %5 = icmp eq ptr %4, null, !dbg !65
  br i1 %5, label %7, label %6, !dbg !66

6:                                                ; preds = %3
  tail call void @Mpeg2_Close(ptr noundef nonnull %4) #3, !dbg !67
  store ptr null, ptr @sMovie, align 8, !dbg !69
  br label %7, !dbg !70

7:                                                ; preds = %3, %6
  store i1 false, ptr @sStarted, align 4, !dbg !71
  store i32 0, ptr @sEnd, align 4, !dbg !72
  ret i32 0, !dbg !73
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceMpegDelete(ptr noundef readnone captures(none) %0) local_unnamed_addr #1 !dbg !74 {
    #dbg_value(ptr %0, !78, !DIExpression(), !79)
  %2 = load ptr, ptr @sMovie, align 8, !dbg !80
  %3 = icmp eq ptr %2, null, !dbg !82
  br i1 %3, label %5, label %4, !dbg !83

4:                                                ; preds = %1
  tail call void @Mpeg2_Close(ptr noundef nonnull %2) #3, !dbg !84
  store ptr null, ptr @sMovie, align 8, !dbg !85
  br label %5, !dbg !86

5:                                                ; preds = %1, %4
  store i1 false, ptr @sStarted, align 4, !dbg !87
  store i32 0, ptr @sEnd, align 4, !dbg !88
  ret i32 0, !dbg !89
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceMpegReset(ptr noundef readnone captures(none) %0) local_unnamed_addr #1 !dbg !90 {
    #dbg_value(ptr %0, !92, !DIExpression(), !93)
  %2 = load ptr, ptr @sMovie, align 8, !dbg !94
  %3 = icmp eq ptr %2, null, !dbg !96
  br i1 %3, label %5, label %4, !dbg !97

4:                                                ; preds = %1
  tail call void @Mpeg2_Close(ptr noundef nonnull %2) #3, !dbg !98
  store ptr null, ptr @sMovie, align 8, !dbg !99
  br label %5, !dbg !100

5:                                                ; preds = %1, %4
  store i1 false, ptr @sStarted, align 4, !dbg !101
  store i32 0, ptr @sEnd, align 4, !dbg !102
  ret i32 0, !dbg !103
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noalias noundef ptr @sceMpegAddCallback(ptr noundef readnone captures(none) %0, i32 noundef %1, ptr noundef readnone captures(none) %2, ptr noundef readnone captures(none) %3) local_unnamed_addr #0 !dbg !104 {
    #dbg_value(ptr %0, !108, !DIExpression(), !112)
    #dbg_value(i32 %1, !109, !DIExpression(), !112)
    #dbg_value(ptr %2, !110, !DIExpression(), !112)
    #dbg_value(ptr %3, !111, !DIExpression(), !112)
  ret ptr null, !dbg !113
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noalias noundef ptr @sceMpegAddStrCallback(ptr noundef readnone captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readnone captures(none) %3, ptr noundef readnone captures(none) %4) local_unnamed_addr #0 !dbg !114 {
    #dbg_value(ptr %0, !118, !DIExpression(), !123)
    #dbg_value(i32 %1, !119, !DIExpression(), !123)
    #dbg_value(i32 %2, !120, !DIExpression(), !123)
    #dbg_value(ptr %3, !121, !DIExpression(), !123)
    #dbg_value(ptr %4, !122, !DIExpression(), !123)
  ret ptr null, !dbg !124
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceMpegDemuxPss(ptr noundef readnone captures(none) %0, ptr noundef readnone captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !125 {
    #dbg_value(ptr %0, !127, !DIExpression(), !130)
    #dbg_value(ptr %1, !128, !DIExpression(), !130)
    #dbg_value(i32 %2, !129, !DIExpression(), !130)
  ret i32 0, !dbg !131
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @sceMpegIsEnd(ptr noundef readnone captures(none) %0) local_unnamed_addr #1 !dbg !132 {
    #dbg_value(ptr %0, !134, !DIExpression(), !135)
  %2 = load i1, ptr @sStarted, align 4, !dbg !136
  br i1 %2, label %4, label %3, !dbg !138

3:                                                ; preds = %1
  tail call fastcc void @movie_start() #4, !dbg !139
  br label %4, !dbg !141

4:                                                ; preds = %3, %1
  %5 = load i32, ptr @sEnd, align 4, !dbg !142
  ret i32 %5, !dbg !143
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @movie_start() unnamed_addr #1 !dbg !144 {
  store i1 true, ptr @sStarted, align 4, !dbg !145
  store i32 1, ptr @sEnd, align 4, !dbg !146
  %1 = tail call i32 @GsGpu_Enabled() #3, !dbg !147
  %2 = icmp eq i32 %1, 0, !dbg !149
  br i1 %2, label %3, label %9, !dbg !150

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str) #3, !dbg !151
  %5 = icmp eq ptr %4, null, !dbg !152
  %6 = load i8, ptr @gPortMoviePath, align 16
  %7 = icmp eq i8 %6, 0
  %8 = select i1 %5, i1 true, i1 %7, !dbg !153
  br i1 %8, label %22, label %12, !dbg !153

9:                                                ; preds = %0
  %10 = load i8, ptr @gPortMoviePath, align 16, !dbg !154
  %11 = icmp eq i8 %10, 0, !dbg !155
  br i1 %11, label %22, label %12, !dbg !156

12:                                               ; preds = %3, %9
  %13 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #3, !dbg !157
  %14 = icmp eq ptr %13, null, !dbg !158
  br i1 %14, label %15, label %22, !dbg !159

15:                                               ; preds = %12
  %16 = tail call i32 @Port_NetSession() #3, !dbg !160
  %17 = icmp eq i32 %16, 0, !dbg !161
  br i1 %17, label %18, label %22, !dbg !162

18:                                               ; preds = %15
  %19 = tail call ptr @Mpeg2_Open(ptr noundef nonnull @gPortMoviePath) #3, !dbg !163
  store ptr %19, ptr @sMovie, align 8, !dbg !164
  %20 = icmp eq ptr %19, null, !dbg !165
  %21 = zext i1 %20 to i32, !dbg !166
  store i32 %21, ptr @sEnd, align 4, !dbg !167
  br label %22, !dbg !168

22:                                               ; preds = %3, %9, %12, %15, %18
  ret void, !dbg !169
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 1) i32 @sceMpegGetPicture(ptr noundef readnone captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 !dbg !170 {
    #dbg_value(ptr %0, !172, !DIExpression(), !196)
    #dbg_value(ptr %1, !173, !DIExpression(), !196)
    #dbg_value(i32 %2, !174, !DIExpression(), !196)
    #dbg_value(ptr %1, !175, !DIExpression(), !196)
    #dbg_value(i32 32, !177, !DIExpression(), !196)
    #dbg_value(i32 28, !178, !DIExpression(), !196)
  %4 = load i1, ptr @sStarted, align 4, !dbg !197
  br i1 %4, label %6, label %5, !dbg !199

5:                                                ; preds = %3
  tail call fastcc void @movie_start() #4, !dbg !200
  br label %6, !dbg !202

6:                                                ; preds = %5, %3
  %7 = load ptr, ptr @sMovie, align 8, !dbg !203
  %8 = icmp eq ptr %7, null, !dbg !205
  br i1 %8, label %22, label %9, !dbg !206

9:                                                ; preds = %6
  %10 = tail call i32 @Mpeg2_Next(ptr noundef nonnull %7, ptr noundef nonnull @sFrame) #3, !dbg !207
  %11 = icmp eq i32 %10, 0, !dbg !208
  br i1 %11, label %22, label %12, !dbg !209

12:                                               ; preds = %9
  %13 = load ptr, ptr @sMovie, align 8, !dbg !210
  %14 = tail call i32 @Mpeg2_Width(ptr noundef %13) #3, !dbg !211
  %15 = icmp eq i32 %14, 512, !dbg !212
  br i1 %15, label %16, label %22, !dbg !213

16:                                               ; preds = %12
  %17 = load ptr, ptr @sMovie, align 8, !dbg !214
  %18 = tail call i32 @Mpeg2_Height(ptr noundef %17) #3, !dbg !215
  %19 = icmp eq i32 %18, 448, !dbg !216
  br i1 %19, label %20, label %22, !dbg !217

20:                                               ; preds = %16
  %21 = sext i32 %2 to i64, !dbg !218
  br label %23, !dbg !218

22:                                               ; preds = %16, %12, %9, %6
  store i32 1, ptr @sEnd, align 4, !dbg !219
  br label %79, !dbg !221

23:                                               ; preds = %20, %76
  %24 = phi i64 [ 0, %20 ], [ %77, %76 ]
    #dbg_value(i64 %24, !179, !DIExpression(), !196)
  %25 = mul nuw nsw i64 %24, 28, !dbg !222
    #dbg_value(i32 0, !180, !DIExpression(), !196)
  %26 = shl nuw nsw i64 %24, 6
  %27 = getelementptr inbounds nuw i8, ptr @sFrame, i64 %26, !dbg !223
  br label %28, !dbg !223

28:                                               ; preds = %23, %73
  %29 = phi i64 [ 0, %23 ], [ %74, %73 ]
    #dbg_value(i64 %29, !180, !DIExpression(), !196)
  %30 = add nuw nsw i64 %29, %25, !dbg !224
  %31 = icmp slt i64 %30, %21, !dbg !225
  br i1 %31, label %32, label %76, !dbg !226

32:                                               ; preds = %28
  %33 = shl nuw nsw i64 %30, 10, !dbg !227
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 %33, !dbg !228
    #dbg_value(ptr %34, !183, !DIExpression(), !229)
    #dbg_value(i32 0, !181, !DIExpression(), !196)
  %35 = shl nuw nsw i64 %29, 15
  %36 = getelementptr inbounds nuw i8, ptr %27, i64 %35, !dbg !230
  br label %37, !dbg !230

37:                                               ; preds = %32, %70
  %38 = phi i64 [ 0, %32 ], [ %71, %70 ]
    #dbg_value(i64 %38, !181, !DIExpression(), !196)
  %39 = shl nuw nsw i64 %38, 11, !dbg !231
  %40 = getelementptr inbounds nuw i8, ptr %36, i64 %39, !dbg !232
    #dbg_value(ptr %40, !190, !DIExpression(), !233)
    #dbg_value(i32 0, !182, !DIExpression(), !196)
  %41 = shl nuw nsw i64 %38, 6
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 %41, !dbg !234
  br label %43, !dbg !234

43:                                               ; preds = %43, %37
  %44 = phi i64 [ 0, %37 ], [ %68, %43 ]
    #dbg_value(i64 %44, !182, !DIExpression(), !196)
  %45 = shl nuw nsw i64 %44, 2, !dbg !236
  %46 = getelementptr inbounds nuw i8, ptr %40, i64 %45, !dbg !239
  %47 = load i8, ptr %46, align 8, !dbg !240
  %48 = getelementptr inbounds nuw i8, ptr %42, i64 %45, !dbg !241
  store i8 %47, ptr %48, align 1, !dbg !242
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 1, !dbg !243
  %50 = load i8, ptr %49, align 1, !dbg !244
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 1, !dbg !245
  store i8 %50, ptr %51, align 1, !dbg !246
  %52 = getelementptr inbounds nuw i8, ptr %46, i64 2, !dbg !247
  %53 = load i8, ptr %52, align 2, !dbg !248
  %54 = getelementptr inbounds nuw i8, ptr %48, i64 2, !dbg !249
  store i8 %53, ptr %54, align 1, !dbg !250
  %55 = getelementptr inbounds nuw i8, ptr %48, i64 3, !dbg !251
  store i8 -128, ptr %55, align 1, !dbg !252
    #dbg_value(i64 %44, !182, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !196)
  %56 = shl i64 %44, 2, !dbg !236
  %57 = or disjoint i64 %56, 4, !dbg !236
  %58 = getelementptr inbounds nuw i8, ptr %40, i64 %57, !dbg !239
  %59 = load i8, ptr %58, align 4, !dbg !253
  %60 = getelementptr inbounds nuw i8, ptr %42, i64 %57, !dbg !241
  store i8 %59, ptr %60, align 1, !dbg !254
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 1, !dbg !243
  %62 = load i8, ptr %61, align 1, !dbg !255
  %63 = getelementptr inbounds nuw i8, ptr %60, i64 1, !dbg !245
  store i8 %62, ptr %63, align 1, !dbg !256
  %64 = getelementptr inbounds nuw i8, ptr %58, i64 2, !dbg !247
  %65 = load i8, ptr %64, align 2, !dbg !257
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 2, !dbg !249
  store i8 %65, ptr %66, align 1, !dbg !258
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 3, !dbg !251
  store i8 -128, ptr %67, align 1, !dbg !259
  %68 = add nuw nsw i64 %44, 2, !dbg !260
    #dbg_value(i64 %68, !182, !DIExpression(), !196)
  %69 = icmp eq i64 %68, 16, !dbg !261
  br i1 %69, label %70, label %43, !dbg !262, !llvm.loop !263

70:                                               ; preds = %43
  %71 = add nuw nsw i64 %38, 1, !dbg !266
    #dbg_value(i64 %71, !181, !DIExpression(), !196)
  %72 = icmp eq i64 %71, 16, !dbg !267
  br i1 %72, label %73, label %37, !dbg !268, !llvm.loop !269

73:                                               ; preds = %70
  %74 = add nuw nsw i64 %29, 1, !dbg !272
    #dbg_value(i64 %74, !180, !DIExpression(), !196)
  %75 = icmp eq i64 %74, 28, !dbg !273
  br i1 %75, label %76, label %28, !dbg !274, !llvm.loop !275

76:                                               ; preds = %28, %73
  %77 = add nuw nsw i64 %24, 1, !dbg !278
    #dbg_value(i64 %77, !179, !DIExpression(), !196)
  %78 = icmp eq i64 %77, 32, !dbg !279
  br i1 %78, label %79, label %23, !dbg !280, !llvm.loop !281

79:                                               ; preds = %76, %22
  %80 = phi i32 [ -1, %22 ], [ 0, %76 ], !dbg !196
  ret i32 %80, !dbg !283
}

; Function Attrs: noimplicitfloat
declare !dbg !284 dso_local i32 @Mpeg2_Next(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !287 dso_local i32 @Mpeg2_Width(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !292 dso_local i32 @Mpeg2_Height(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !293 dso_local void @Mpeg2_Close(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !296 dso_local i32 @GsGpu_Enabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !297 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !304 dso_local i32 @Port_NetSession() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !305 dso_local ptr @Mpeg2_Open(ptr noundef) local_unnamed_addr #2

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!39, !40, !41, !42, !43, !44, !45}
!llvm.ident = !{!46}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!1 = distinct !DIGlobalVariable(name: "sStarted", scope: !2, file: !12, line: 33, type: !19, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_movie.c", directory: "/src")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !7, line: 40, baseType: !8)
!7 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!8 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!10, !16, !17, !20, !28, !34}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression())
!11 = distinct !DIGlobalVariable(name: "sMovie", scope: !2, file: !12, line: 32, type: !13, isLocal: true, isDefinition: true)
!12 = !DIFile(filename: "port/src/plat_movie.c", directory: "/src")
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mpeg2", file: !12, line: 25, baseType: !15)
!15 = !DICompositeType(tag: DW_TAG_structure_type, name: "Mpeg2", file: !12, line: 25, flags: DIFlagFwdDecl)
!16 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "sEnd", scope: !2, file: !12, line: 33, type: !19, isLocal: true, isDefinition: true)
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(name: "sFrame", scope: !2, file: !12, line: 34, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 7340032, elements: !26)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !24, line: 36, baseType: !25)
!24 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 917504)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !12, line: 49, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 104, elements: !32)
!31 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!32 = !{!33}
!33 = !DISubrange(count: 13)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !12, line: 49, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 96, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 12)
!39 = !{i32 7, !"Dwarf Version", i32 4}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 2}
!42 = !{i32 8, !"PIC Level", i32 2}
!43 = !{i32 7, !"uwtable", i32 2}
!44 = !{i32 1, !"MaxTLSAlign", i32 65536}
!45 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!46 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!47 = distinct !DISubprogram(name: "sceMpegInit", scope: !12, file: !12, line: 56, type: !48, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!48 = !DISubroutineType(types: !49)
!49 = !{!19}
!50 = !DILocation(line: 56, column: 25, scope: !47, atomGroup: 1, atomRank: 1)
!51 = distinct !DISubprogram(name: "sceMpegCreate", scope: !12, file: !12, line: 57, type: !52, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !54, keyInstructions: true)
!52 = !DISubroutineType(types: !53)
!53 = !{!19, !5, !5, !19}
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "mp", arg: 1, scope: !51, file: !12, line: 57, type: !5)
!56 = !DILocalVariable(name: "work", arg: 2, scope: !51, file: !12, line: 57, type: !5)
!57 = !DILocalVariable(name: "size", arg: 3, scope: !51, file: !12, line: 57, type: !19)
!58 = !DILocation(line: 0, scope: !51)
!59 = !DILocation(line: 37, column: 9, scope: !60, inlinedAt: !64)
!60 = distinct !DILexicalBlock(scope: !61, file: !12, line: 37, column: 9)
!61 = distinct !DISubprogram(name: "movie_close", scope: !12, file: !12, line: 36, type: !62, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = distinct !DILocation(line: 57, column: 87, scope: !51)
!65 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !64, atomGroup: 1, atomRank: 2)
!66 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !64, atomGroup: 1, atomRank: 1)
!67 = !DILocation(line: 38, column: 9, scope: !68, inlinedAt: !64)
!68 = distinct !DILexicalBlock(scope: !60, file: !12, line: 37, column: 32)
!69 = !DILocation(line: 39, column: 16, scope: !68, inlinedAt: !64, atomGroup: 2, atomRank: 1)
!70 = !DILocation(line: 40, column: 5, scope: !68, inlinedAt: !64)
!71 = !DILocation(line: 41, column: 14, scope: !61, inlinedAt: !64, atomGroup: 3, atomRank: 1)
!72 = !DILocation(line: 42, column: 10, scope: !61, inlinedAt: !64, atomGroup: 4, atomRank: 1)
!73 = !DILocation(line: 57, column: 102, scope: !51, atomGroup: 1, atomRank: 1)
!74 = distinct !DISubprogram(name: "sceMpegDelete", scope: !12, file: !12, line: 58, type: !75, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !77, keyInstructions: true)
!75 = !DISubroutineType(types: !76)
!76 = !{!19, !5}
!77 = !{!78}
!78 = !DILocalVariable(name: "mp", arg: 1, scope: !74, file: !12, line: 58, type: !5)
!79 = !DILocation(line: 0, scope: !74)
!80 = !DILocation(line: 37, column: 9, scope: !60, inlinedAt: !81)
!81 = distinct !DILocation(line: 58, column: 41, scope: !74)
!82 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !81, atomGroup: 1, atomRank: 2)
!83 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !81, atomGroup: 1, atomRank: 1)
!84 = !DILocation(line: 38, column: 9, scope: !68, inlinedAt: !81)
!85 = !DILocation(line: 39, column: 16, scope: !68, inlinedAt: !81, atomGroup: 2, atomRank: 1)
!86 = !DILocation(line: 40, column: 5, scope: !68, inlinedAt: !81)
!87 = !DILocation(line: 41, column: 14, scope: !61, inlinedAt: !81, atomGroup: 3, atomRank: 1)
!88 = !DILocation(line: 42, column: 10, scope: !61, inlinedAt: !81, atomGroup: 4, atomRank: 1)
!89 = !DILocation(line: 58, column: 56, scope: !74, atomGroup: 1, atomRank: 1)
!90 = distinct !DISubprogram(name: "sceMpegReset", scope: !12, file: !12, line: 59, type: !75, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !91, keyInstructions: true)
!91 = !{!92}
!92 = !DILocalVariable(name: "mp", arg: 1, scope: !90, file: !12, line: 59, type: !5)
!93 = !DILocation(line: 0, scope: !90)
!94 = !DILocation(line: 37, column: 9, scope: !60, inlinedAt: !95)
!95 = distinct !DILocation(line: 59, column: 40, scope: !90)
!96 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !95, atomGroup: 1, atomRank: 2)
!97 = !DILocation(line: 37, column: 16, scope: !60, inlinedAt: !95, atomGroup: 1, atomRank: 1)
!98 = !DILocation(line: 38, column: 9, scope: !68, inlinedAt: !95)
!99 = !DILocation(line: 39, column: 16, scope: !68, inlinedAt: !95, atomGroup: 2, atomRank: 1)
!100 = !DILocation(line: 40, column: 5, scope: !68, inlinedAt: !95)
!101 = !DILocation(line: 41, column: 14, scope: !61, inlinedAt: !95, atomGroup: 3, atomRank: 1)
!102 = !DILocation(line: 42, column: 10, scope: !61, inlinedAt: !95, atomGroup: 4, atomRank: 1)
!103 = !DILocation(line: 59, column: 55, scope: !90, atomGroup: 1, atomRank: 1)
!104 = distinct !DISubprogram(name: "sceMpegAddCallback", scope: !12, file: !12, line: 60, type: !105, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !107, keyInstructions: true)
!105 = !DISubroutineType(types: !106)
!106 = !{!5, !5, !19, !5, !5}
!107 = !{!108, !109, !110, !111}
!108 = !DILocalVariable(name: "mp", arg: 1, scope: !104, file: !12, line: 60, type: !5)
!109 = !DILocalVariable(name: "type", arg: 2, scope: !104, file: !12, line: 60, type: !19)
!110 = !DILocalVariable(name: "cb", arg: 3, scope: !104, file: !12, line: 60, type: !5)
!111 = !DILocalVariable(name: "data", arg: 4, scope: !104, file: !12, line: 60, type: !5)
!112 = !DILocation(line: 0, scope: !104)
!113 = !DILocation(line: 60, column: 114, scope: !104, atomGroup: 1, atomRank: 1)
!114 = distinct !DISubprogram(name: "sceMpegAddStrCallback", scope: !12, file: !12, line: 61, type: !115, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !117, keyInstructions: true)
!115 = !DISubroutineType(types: !116)
!116 = !{!5, !5, !19, !19, !5, !5}
!117 = !{!118, !119, !120, !121, !122}
!118 = !DILocalVariable(name: "mp", arg: 1, scope: !114, file: !12, line: 61, type: !5)
!119 = !DILocalVariable(name: "type", arg: 2, scope: !114, file: !12, line: 61, type: !19)
!120 = !DILocalVariable(name: "ch", arg: 3, scope: !114, file: !12, line: 61, type: !19)
!121 = !DILocalVariable(name: "cb", arg: 4, scope: !114, file: !12, line: 61, type: !5)
!122 = !DILocalVariable(name: "data", arg: 5, scope: !114, file: !12, line: 61, type: !5)
!123 = !DILocation(line: 0, scope: !114)
!124 = !DILocation(line: 61, column: 135, scope: !114, atomGroup: 1, atomRank: 1)
!125 = distinct !DISubprogram(name: "sceMpegDemuxPss", scope: !12, file: !12, line: 62, type: !52, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !126, keyInstructions: true)
!126 = !{!127, !128, !129}
!127 = !DILocalVariable(name: "mp", arg: 1, scope: !125, file: !12, line: 62, type: !5)
!128 = !DILocalVariable(name: "data", arg: 2, scope: !125, file: !12, line: 62, type: !5)
!129 = !DILocalVariable(name: "size", arg: 3, scope: !125, file: !12, line: 62, type: !19)
!130 = !DILocation(line: 0, scope: !125)
!131 = !DILocation(line: 62, column: 89, scope: !125, atomGroup: 1, atomRank: 1)
!132 = distinct !DISubprogram(name: "sceMpegIsEnd", scope: !12, file: !12, line: 64, type: !75, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !133, keyInstructions: true)
!133 = !{!134}
!134 = !DILocalVariable(name: "mp", arg: 1, scope: !132, file: !12, line: 64, type: !5)
!135 = !DILocation(line: 0, scope: !132)
!136 = !DILocation(line: 66, column: 10, scope: !137)
!137 = distinct !DILexicalBlock(scope: !132, file: !12, line: 66, column: 9)
!138 = !DILocation(line: 66, column: 9, scope: !137, atomGroup: 1, atomRank: 1)
!139 = !DILocation(line: 67, column: 9, scope: !140)
!140 = distinct !DILexicalBlock(scope: !137, file: !12, line: 66, column: 20)
!141 = !DILocation(line: 68, column: 5, scope: !140)
!142 = !DILocation(line: 69, column: 12, scope: !132, atomGroup: 2, atomRank: 2)
!143 = !DILocation(line: 69, column: 5, scope: !132, atomGroup: 2, atomRank: 1)
!144 = distinct !DISubprogram(name: "movie_start", scope: !12, file: !12, line: 45, type: !62, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!145 = !DILocation(line: 46, column: 14, scope: !144, atomGroup: 1, atomRank: 1)
!146 = !DILocation(line: 47, column: 10, scope: !144, atomGroup: 2, atomRank: 1)
!147 = !DILocation(line: 49, column: 11, scope: !148)
!148 = distinct !DILexicalBlock(scope: !144, file: !12, line: 49, column: 9)
!149 = !DILocation(line: 49, column: 11, scope: !148, atomGroup: 3, atomRank: 2)
!150 = !DILocation(line: 49, column: 27, scope: !148, atomGroup: 3, atomRank: 1)
!151 = !DILocation(line: 49, column: 30, scope: !148)
!152 = !DILocation(line: 49, column: 53, scope: !148, atomGroup: 4, atomRank: 2)
!153 = !DILocation(line: 49, column: 69, scope: !148, atomGroup: 4, atomRank: 1)
!154 = !DILocation(line: 49, column: 72, scope: !148)
!155 = !DILocation(line: 49, column: 90, scope: !148, atomGroup: 5, atomRank: 2)
!156 = !DILocation(line: 49, column: 98, scope: !148, atomGroup: 5, atomRank: 1)
!157 = !DILocation(line: 49, column: 101, scope: !148)
!158 = !DILocation(line: 49, column: 123, scope: !148, atomGroup: 6, atomRank: 2)
!159 = !DILocation(line: 49, column: 138, scope: !148, atomGroup: 6, atomRank: 1)
!160 = !DILocation(line: 49, column: 141, scope: !148)
!161 = !DILocation(line: 49, column: 141, scope: !148, atomGroup: 7, atomRank: 2)
!162 = !DILocation(line: 49, column: 138, scope: !148, atomGroup: 7, atomRank: 1)
!163 = !DILocation(line: 52, column: 14, scope: !144, atomGroup: 9, atomRank: 2)
!164 = !DILocation(line: 52, column: 12, scope: !144, atomGroup: 9, atomRank: 1)
!165 = !DILocation(line: 53, column: 19, scope: !144, atomGroup: 10, atomRank: 3)
!166 = !DILocation(line: 53, column: 19, scope: !144, atomGroup: 10, atomRank: 2)
!167 = !DILocation(line: 53, column: 10, scope: !144, atomGroup: 10, atomRank: 1)
!168 = !DILocation(line: 54, column: 1, scope: !144)
!169 = !DILocation(line: 54, column: 1, scope: !144, atomGroup: 11, atomRank: 1)
!170 = distinct !DISubprogram(name: "sceMpegGetPicture", scope: !12, file: !12, line: 74, type: !52, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !171, keyInstructions: true)
!171 = !{!172, !173, !174, !175, !177, !178, !179, !180, !181, !182, !183, !190}
!172 = !DILocalVariable(name: "mp", arg: 1, scope: !170, file: !12, line: 74, type: !5)
!173 = !DILocalVariable(name: "rgb", arg: 2, scope: !170, file: !12, line: 74, type: !5)
!174 = !DILocalVariable(name: "blocks", arg: 3, scope: !170, file: !12, line: 74, type: !19)
!175 = !DILocalVariable(name: "out", scope: !170, file: !12, line: 75, type: !176)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!177 = !DILocalVariable(name: "cols", scope: !170, file: !12, line: 76, type: !19)
!178 = !DILocalVariable(name: "rows", scope: !170, file: !12, line: 76, type: !19)
!179 = !DILocalVariable(name: "i", scope: !170, file: !12, line: 76, type: !19)
!180 = !DILocalVariable(name: "j", scope: !170, file: !12, line: 76, type: !19)
!181 = !DILocalVariable(name: "y", scope: !170, file: !12, line: 76, type: !19)
!182 = !DILocalVariable(name: "x", scope: !170, file: !12, line: 76, type: !19)
!183 = !DILocalVariable(name: "b", scope: !184, file: !12, line: 88, type: !176)
!184 = distinct !DILexicalBlock(scope: !185, file: !12, line: 87, column: 61)
!185 = distinct !DILexicalBlock(scope: !186, file: !12, line: 87, column: 9)
!186 = distinct !DILexicalBlock(scope: !187, file: !12, line: 87, column: 9)
!187 = distinct !DILexicalBlock(scope: !188, file: !12, line: 86, column: 32)
!188 = distinct !DILexicalBlock(scope: !189, file: !12, line: 86, column: 5)
!189 = distinct !DILexicalBlock(scope: !170, file: !12, line: 86, column: 5)
!190 = !DILocalVariable(name: "s", scope: !191, file: !12, line: 90, type: !194)
!191 = distinct !DILexicalBlock(scope: !192, file: !12, line: 89, column: 38)
!192 = distinct !DILexicalBlock(scope: !193, file: !12, line: 89, column: 13)
!193 = distinct !DILexicalBlock(scope: !184, file: !12, line: 89, column: 13)
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 64)
!195 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!196 = !DILocation(line: 0, scope: !170)
!197 = !DILocation(line: 79, column: 10, scope: !198)
!198 = distinct !DILexicalBlock(scope: !170, file: !12, line: 79, column: 9)
!199 = !DILocation(line: 79, column: 9, scope: !198, atomGroup: 4, atomRank: 1)
!200 = !DILocation(line: 80, column: 9, scope: !201)
!201 = distinct !DILexicalBlock(scope: !198, file: !12, line: 79, column: 20)
!202 = !DILocation(line: 81, column: 5, scope: !201)
!203 = !DILocation(line: 82, column: 9, scope: !204)
!204 = distinct !DILexicalBlock(scope: !170, file: !12, line: 82, column: 9)
!205 = !DILocation(line: 82, column: 16, scope: !204, atomGroup: 5, atomRank: 2)
!206 = !DILocation(line: 82, column: 31, scope: !204, atomGroup: 5, atomRank: 1)
!207 = !DILocation(line: 82, column: 35, scope: !204)
!208 = !DILocation(line: 82, column: 35, scope: !204, atomGroup: 6, atomRank: 2)
!209 = !DILocation(line: 82, column: 62, scope: !204, atomGroup: 6, atomRank: 1)
!210 = !DILocation(line: 82, column: 77, scope: !204)
!211 = !DILocation(line: 82, column: 65, scope: !204)
!212 = !DILocation(line: 82, column: 85, scope: !204, atomGroup: 7, atomRank: 2)
!213 = !DILocation(line: 82, column: 92, scope: !204, atomGroup: 7, atomRank: 1)
!214 = !DILocation(line: 82, column: 108, scope: !204)
!215 = !DILocation(line: 82, column: 95, scope: !204)
!216 = !DILocation(line: 82, column: 116, scope: !204, atomGroup: 8, atomRank: 2)
!217 = !DILocation(line: 82, column: 92, scope: !204, atomGroup: 8, atomRank: 1)
!218 = !DILocation(line: 86, column: 5, scope: !189)
!219 = !DILocation(line: 83, column: 14, scope: !220, atomGroup: 9, atomRank: 1)
!220 = distinct !DILexicalBlock(scope: !204, file: !12, line: 82, column: 124)
!221 = !DILocation(line: 84, column: 9, scope: !220, atomGroup: 10, atomRank: 1)
!222 = !DILocation(line: 87, column: 35, scope: !185)
!223 = !DILocation(line: 87, column: 30, scope: !185, atomGroup: 43, atomRank: 1)
!224 = !DILocation(line: 87, column: 42, scope: !185)
!225 = !DILocation(line: 87, column: 46, scope: !185)
!226 = !DILocation(line: 87, column: 9, scope: !186, atomGroup: 16, atomRank: 1)
!227 = !DILocation(line: 88, column: 55, scope: !184)
!228 = !DILocation(line: 88, column: 30, scope: !184, atomGroup: 17, atomRank: 2)
!229 = !DILocation(line: 0, scope: !184)
!230 = !DILocation(line: 89, column: 13, scope: !193, atomGroup: 42, atomRank: 1)
!231 = !DILocation(line: 90, column: 58, scope: !191)
!232 = !DILocation(line: 90, column: 37, scope: !191, atomGroup: 21, atomRank: 2)
!233 = !DILocation(line: 0, scope: !191)
!234 = !DILocation(line: 91, column: 17, scope: !235, atomGroup: 40, atomRank: 1)
!235 = distinct !DILexicalBlock(scope: !191, file: !12, line: 91, column: 17)
!236 = !DILocation(line: 92, column: 51, scope: !237)
!237 = distinct !DILexicalBlock(scope: !238, file: !12, line: 91, column: 42)
!238 = distinct !DILexicalBlock(scope: !235, file: !12, line: 91, column: 17)
!239 = !DILocation(line: 92, column: 47, scope: !237)
!240 = !DILocation(line: 92, column: 47, scope: !237, atomGroup: 25, atomRank: 2)
!241 = !DILocation(line: 92, column: 21, scope: !237)
!242 = !DILocation(line: 92, column: 45, scope: !237, atomGroup: 25, atomRank: 1)
!243 = !DILocation(line: 93, column: 47, scope: !237)
!244 = !DILocation(line: 93, column: 47, scope: !237, atomGroup: 26, atomRank: 2)
!245 = !DILocation(line: 93, column: 21, scope: !237)
!246 = !DILocation(line: 93, column: 45, scope: !237, atomGroup: 26, atomRank: 1)
!247 = !DILocation(line: 94, column: 47, scope: !237)
!248 = !DILocation(line: 94, column: 47, scope: !237, atomGroup: 27, atomRank: 2)
!249 = !DILocation(line: 94, column: 21, scope: !237)
!250 = !DILocation(line: 94, column: 45, scope: !237, atomGroup: 27, atomRank: 1)
!251 = !DILocation(line: 95, column: 21, scope: !237)
!252 = !DILocation(line: 95, column: 45, scope: !237, atomGroup: 28, atomRank: 1)
!253 = !DILocation(line: 92, column: 47, scope: !237, atomGroup: 46, atomRank: 2)
!254 = !DILocation(line: 92, column: 45, scope: !237, atomGroup: 46, atomRank: 1)
!255 = !DILocation(line: 93, column: 47, scope: !237, atomGroup: 47, atomRank: 2)
!256 = !DILocation(line: 93, column: 45, scope: !237, atomGroup: 47, atomRank: 1)
!257 = !DILocation(line: 94, column: 47, scope: !237, atomGroup: 48, atomRank: 2)
!258 = !DILocation(line: 94, column: 45, scope: !237, atomGroup: 48, atomRank: 1)
!259 = !DILocation(line: 95, column: 45, scope: !237, atomGroup: 49, atomRank: 1)
!260 = !DILocation(line: 91, column: 38, scope: !238, atomGroup: 50, atomRank: 2)
!261 = !DILocation(line: 91, column: 31, scope: !238, atomGroup: 51, atomRank: 1)
!262 = !DILocation(line: 91, column: 17, scope: !235, atomGroup: 52, atomRank: 1)
!263 = distinct !{!263, !264, !265}
!264 = !DILocation(line: 91, column: 17, scope: !235)
!265 = !DILocation(line: 96, column: 17, scope: !235)
!266 = !DILocation(line: 89, column: 34, scope: !192, atomGroup: 31, atomRank: 2)
!267 = !DILocation(line: 89, column: 27, scope: !192, atomGroup: 19, atomRank: 1)
!268 = !DILocation(line: 89, column: 13, scope: !193, atomGroup: 20, atomRank: 1)
!269 = distinct !{!269, !270, !271}
!270 = !DILocation(line: 89, column: 13, scope: !193)
!271 = !DILocation(line: 97, column: 13, scope: !193)
!272 = !DILocation(line: 87, column: 57, scope: !185, atomGroup: 33, atomRank: 2)
!273 = !DILocation(line: 87, column: 23, scope: !185, atomGroup: 15, atomRank: 2)
!274 = !DILocation(line: 87, column: 30, scope: !185, atomGroup: 15, atomRank: 1)
!275 = distinct !{!275, !276, !277}
!276 = !DILocation(line: 87, column: 9, scope: !186)
!277 = !DILocation(line: 98, column: 9, scope: !186)
!278 = !DILocation(line: 86, column: 28, scope: !188, atomGroup: 35, atomRank: 2)
!279 = !DILocation(line: 86, column: 19, scope: !188, atomGroup: 12, atomRank: 1)
!280 = !DILocation(line: 86, column: 5, scope: !189, atomGroup: 13, atomRank: 1)
!281 = distinct !{!281, !218, !282}
!282 = !DILocation(line: 99, column: 5, scope: !189)
!283 = !DILocation(line: 101, column: 1, scope: !170, atomGroup: 38, atomRank: 1)
!284 = !DISubprogram(name: "Mpeg2_Next", scope: !12, file: !12, line: 27, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!285 = !DISubroutineType(types: !286)
!286 = !{!19, !13, !176}
!287 = !DISubprogram(name: "Mpeg2_Width", scope: !12, file: !12, line: 28, type: !288, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!288 = !DISubroutineType(types: !289)
!289 = !{!19, !290}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 64)
!291 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!292 = !DISubprogram(name: "Mpeg2_Height", scope: !12, file: !12, line: 29, type: !288, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!293 = !DISubprogram(name: "Mpeg2_Close", scope: !12, file: !12, line: 30, type: !294, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!294 = !DISubroutineType(types: !295)
!295 = !{null, !13}
!296 = !DISubprogram(name: "GsGpu_Enabled", scope: !12, file: !12, line: 23, type: !48, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!297 = !DISubprogram(name: "getenv", scope: !298, file: !298, line: 441, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!298 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!299 = !DISubroutineType(types: !300)
!300 = !{!301, !302}
!301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !303, size: 64)
!303 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !31)
!304 = !DISubprogram(name: "Port_NetSession", scope: !12, file: !12, line: 13, type: !48, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!305 = !DISubprogram(name: "Mpeg2_Open", scope: !12, file: !12, line: 26, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!306 = !DISubroutineType(types: !307)
!307 = !{!13, !302}
