; ModuleID = '/src/src/sys/rand.c'
source_filename = "/src/src/sys/rand.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gRandState = external local_unnamed_addr global [624 x i32], align 16
@gRandIndex = external local_unnamed_addr global i32, align 4
@gRandMag01 = external local_unnamed_addr global [2 x i32], align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Rand_Seed(i32 noundef %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !18, !DIExpression(), !19)
  store i32 %0, ptr @gRandState, align 16, !dbg !20
  br label %2, !dbg !21

2:                                                ; preds = %13, %1
  %3 = phi i32 [ %0, %1 ], [ %19, %13 ], !dbg !22
  %4 = phi i64 [ 1, %1 ], [ %20, %13 ]
  %5 = getelementptr i32, ptr @gRandState, i64 %4, !dbg !22
  %6 = lshr i32 %3, 30, !dbg !25
  %7 = xor i32 %6, %3, !dbg !26
  %8 = mul i32 %7, 1812433253, !dbg !27
  %9 = trunc nuw nsw i64 %4 to i32, !dbg !28
  %10 = add i32 %8, %9, !dbg !28
  store i32 %10, ptr %5, align 4, !dbg !29
  %11 = add nuw nsw i64 %4, 1, !dbg !30
  %12 = icmp eq i64 %11, 624, !dbg !31
  br i1 %12, label %21, label %13, !dbg !32, !llvm.loop !33

13:                                               ; preds = %2
  %14 = getelementptr i32, ptr @gRandState, i64 %11, !dbg !22
  %15 = lshr i32 %10, 30, !dbg !25
  %16 = xor i32 %15, %10, !dbg !26
  %17 = mul i32 %16, 1812433253, !dbg !27
  %18 = trunc nuw nsw i64 %11 to i32, !dbg !36
  %19 = add i32 %17, %18, !dbg !36
  store i32 %19, ptr %14, align 4, !dbg !37
  %20 = add nuw nsw i64 %4, 2, !dbg !38
  br label %2, !dbg !39

21:                                               ; preds = %2
  store i32 624, ptr @gRandIndex, align 4, !dbg !40
  ret void, !dbg !41
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Rand_SeedByArray(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !42 {
    #dbg_value(ptr %0, !49, !DIExpression(), !54)
    #dbg_value(i32 %1, !50, !DIExpression(), !54)
    #dbg_value(i32 19650218, !18, !DIExpression(), !55)
  store i32 19650218, ptr @gRandState, align 16, !dbg !57
  br label %3, !dbg !58

3:                                                ; preds = %14, %2
  %4 = phi i32 [ 19650218, %2 ], [ %20, %14 ], !dbg !59
  %5 = phi i64 [ 1, %2 ], [ %21, %14 ]
  %6 = getelementptr i32, ptr @gRandState, i64 %5, !dbg !59
  %7 = lshr i32 %4, 30, !dbg !60
  %8 = xor i32 %7, %4, !dbg !61
  %9 = mul i32 %8, 1812433253, !dbg !62
  %10 = trunc nuw nsw i64 %5 to i32, !dbg !63
  %11 = add i32 %9, %10, !dbg !63
  store i32 %11, ptr %6, align 4, !dbg !64
  %12 = add nuw nsw i64 %5, 1, !dbg !65
  %13 = icmp eq i64 %12, 624, !dbg !66
  br i1 %13, label %22, label %14, !dbg !67, !llvm.loop !68

14:                                               ; preds = %3
  %15 = getelementptr i32, ptr @gRandState, i64 %12, !dbg !59
  %16 = lshr i32 %11, 30, !dbg !60
  %17 = xor i32 %16, %11, !dbg !61
  %18 = mul i32 %17, 1812433253, !dbg !62
  %19 = trunc nuw nsw i64 %12 to i32, !dbg !71
  %20 = add i32 %18, %19, !dbg !71
  store i32 %20, ptr %15, align 4, !dbg !72
  %21 = add nuw nsw i64 %5, 2, !dbg !73
  br label %3, !dbg !74

22:                                               ; preds = %3
  store i32 624, ptr @gRandIndex, align 4, !dbg !75
    #dbg_value(i32 1, !51, !DIExpression(), !54)
    #dbg_value(i32 0, !52, !DIExpression(), !54)
  %23 = tail call i32 @llvm.smax.i32(i32 %1, i32 624), !dbg !76
    #dbg_value(i32 %23, !53, !DIExpression(), !54)
    #dbg_value(i32 0, !52, !DIExpression(), !54)
    #dbg_value(i32 1, !51, !DIExpression(), !54)
  br label %24, !dbg !77

24:                                               ; preds = %22, %47
  %25 = phi i32 [ %23, %22 ], [ %51, %47 ]
  %26 = phi i32 [ 0, %22 ], [ %50, %47 ]
  %27 = phi i32 [ 1, %22 ], [ %48, %47 ]
    #dbg_value(i32 %25, !53, !DIExpression(), !54)
    #dbg_value(i32 %26, !52, !DIExpression(), !54)
    #dbg_value(i32 %27, !51, !DIExpression(), !54)
  %28 = sext i32 %27 to i64, !dbg !78
  %29 = getelementptr inbounds i32, ptr @gRandState, i64 %28, !dbg !78
  %30 = load i32, ptr %29, align 4, !dbg !78
  %31 = getelementptr i8, ptr %29, i64 -4, !dbg !81
  %32 = load i32, ptr %31, align 4, !dbg !81
  %33 = lshr i32 %32, 30, !dbg !82
  %34 = xor i32 %33, %32, !dbg !83
  %35 = mul i32 %34, 1664525, !dbg !84
  %36 = xor i32 %35, %30, !dbg !85
  %37 = sext i32 %26 to i64, !dbg !86
  %38 = getelementptr inbounds i32, ptr %0, i64 %37, !dbg !86
  %39 = load i32, ptr %38, align 4, !dbg !86
  %40 = add i32 %39, %26, !dbg !87
  %41 = add i32 %40, %36, !dbg !88
  store i32 %41, ptr %29, align 4, !dbg !89
  %42 = add nsw i32 %27, 1, !dbg !90
    #dbg_value(i32 %42, !51, !DIExpression(), !54)
  %43 = add nsw i32 %26, 1, !dbg !91
    #dbg_value(i32 %43, !52, !DIExpression(), !54)
  %44 = icmp sgt i32 %27, 622, !dbg !92
  br i1 %44, label %45, label %47, !dbg !94

45:                                               ; preds = %24
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gRandState, i64 2492), align 4, !dbg !95
  store i32 %46, ptr @gRandState, align 16, !dbg !97
    #dbg_value(i32 1, !51, !DIExpression(), !54)
  br label %47, !dbg !98

47:                                               ; preds = %45, %24
  %48 = phi i32 [ 1, %45 ], [ %42, %24 ], !dbg !99
    #dbg_value(i32 %48, !51, !DIExpression(), !54)
  %49 = icmp slt i32 %43, %1, !dbg !100
  %50 = select i1 %49, i32 %43, i32 0, !dbg !102
    #dbg_value(i32 %50, !52, !DIExpression(), !54)
  %51 = add nsw i32 %25, -1, !dbg !103
    #dbg_value(i32 %51, !53, !DIExpression(), !54)
  %52 = icmp eq i32 %51, 0, !dbg !104
  br i1 %52, label %53, label %24, !dbg !105, !llvm.loop !106

53:                                               ; preds = %47, %70
  %54 = phi i32 [ %72, %70 ], [ 623, %47 ]
  %55 = phi i32 [ %71, %70 ], [ %48, %47 ]
    #dbg_value(i32 %54, !53, !DIExpression(), !54)
    #dbg_value(i32 %55, !51, !DIExpression(), !54)
  %56 = sext i32 %55 to i64, !dbg !109
  %57 = getelementptr inbounds i32, ptr @gRandState, i64 %56, !dbg !109
  %58 = load i32, ptr %57, align 4, !dbg !109
  %59 = getelementptr i8, ptr %57, i64 -4, !dbg !112
  %60 = load i32, ptr %59, align 4, !dbg !112
  %61 = lshr i32 %60, 30, !dbg !113
  %62 = xor i32 %61, %60, !dbg !114
  %63 = mul i32 %62, 1566083941, !dbg !115
  %64 = xor i32 %63, %58, !dbg !116
  %65 = sub i32 %64, %55, !dbg !117
  store i32 %65, ptr %57, align 4, !dbg !118
  %66 = add nsw i32 %55, 1, !dbg !119
    #dbg_value(i32 %66, !51, !DIExpression(), !54)
  %67 = icmp sgt i32 %55, 622, !dbg !120
  br i1 %67, label %68, label %70, !dbg !122

68:                                               ; preds = %53
  %69 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gRandState, i64 2492), align 4, !dbg !123
  store i32 %69, ptr @gRandState, align 16, !dbg !125
    #dbg_value(i32 1, !51, !DIExpression(), !54)
  br label %70, !dbg !126

70:                                               ; preds = %53, %68
  %71 = phi i32 [ 1, %68 ], [ %66, %53 ], !dbg !127
    #dbg_value(i32 %71, !51, !DIExpression(), !54)
  %72 = add nsw i32 %54, -1, !dbg !128
    #dbg_value(i32 %72, !53, !DIExpression(), !54)
  %73 = icmp eq i32 %72, 0, !dbg !129
  br i1 %73, label %74, label %53, !dbg !130, !llvm.loop !131

74:                                               ; preds = %70
  store i32 -2147483648, ptr @gRandState, align 16, !dbg !134
  ret void, !dbg !135
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Rand_Next() local_unnamed_addr #0 !dbg !136 {
  %1 = load i32, ptr @gRandIndex, align 4, !dbg !144
  %2 = icmp sgt i32 %1, 623, !dbg !145
  br i1 %2, label %8, label %3, !dbg !146

3:                                                ; preds = %0
  %4 = sext i32 %1 to i64
  %5 = getelementptr inbounds i32, ptr @gRandState, i64 %4
  %6 = load i32, ptr %5, align 4, !dbg !147
  %7 = add nsw i32 %1, 1, !dbg !148
  br label %66, !dbg !146

8:                                                ; preds = %0
  %9 = icmp eq i32 %1, 625, !dbg !149
  br i1 %9, label %10, label %30, !dbg !151

10:                                               ; preds = %8
    #dbg_value(i32 5489, !18, !DIExpression(), !152)
  store i32 5489, ptr @gRandState, align 16, !dbg !155
  br label %11, !dbg !156

11:                                               ; preds = %22, %10
  %12 = phi i32 [ 5489, %10 ], [ %28, %22 ], !dbg !157
  %13 = phi i64 [ 1, %10 ], [ %29, %22 ]
  %14 = getelementptr i32, ptr @gRandState, i64 %13, !dbg !157
  %15 = lshr i32 %12, 30, !dbg !158
  %16 = xor i32 %15, %12, !dbg !159
  %17 = mul i32 %16, 1812433253, !dbg !160
  %18 = trunc nuw nsw i64 %13 to i32, !dbg !161
  %19 = add i32 %17, %18, !dbg !161
  store i32 %19, ptr %14, align 4, !dbg !162
  %20 = add nuw nsw i64 %13, 1, !dbg !163
  %21 = icmp eq i64 %20, 624, !dbg !164
  br i1 %21, label %30, label %22, !dbg !165, !llvm.loop !166

22:                                               ; preds = %11
  %23 = getelementptr i32, ptr @gRandState, i64 %20, !dbg !157
  %24 = lshr i32 %19, 30, !dbg !158
  %25 = xor i32 %24, %19, !dbg !159
  %26 = mul i32 %25, 1812433253, !dbg !160
  %27 = trunc nuw nsw i64 %20 to i32, !dbg !169
  %28 = add i32 %26, %27, !dbg !169
  store i32 %28, ptr %23, align 4, !dbg !170
  %29 = add nuw nsw i64 %13, 2, !dbg !171
  br label %11, !dbg !172

30:                                               ; preds = %11, %8
    #dbg_value(i32 0, !141, !DIExpression(), !173)
  %31 = load i32, ptr @gRandState, align 16, !dbg !174
  br label %32, !dbg !177

32:                                               ; preds = %30, %32
  %33 = phi i32 [ %31, %30 ], [ %39, %32 ], !dbg !174
  %34 = phi i64 [ 0, %30 ], [ %37, %32 ]
    #dbg_value(i64 %34, !141, !DIExpression(), !173)
  %35 = getelementptr inbounds nuw i32, ptr @gRandState, i64 %34, !dbg !174
  %36 = and i32 %33, -2147483648, !dbg !178
  %37 = add nuw nsw i64 %34, 1, !dbg !179
  %38 = getelementptr inbounds nuw i32, ptr @gRandState, i64 %37, !dbg !180
  %39 = load i32, ptr %38, align 4, !dbg !180
  %40 = and i32 %39, 2147483646, !dbg !181
  %41 = or disjoint i32 %40, %36, !dbg !182
    #dbg_value(!DIArgList(i32 %36, i32 %39), !140, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2147483646, DW_OP_and, DW_OP_or, DW_OP_stack_value), !183)
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 1588, !dbg !184
  %43 = load i32, ptr %42, align 4, !dbg !184
  %44 = lshr exact i32 %41, 1, !dbg !185
  %45 = and i32 %39, 1, !dbg !186
  %46 = zext nneg i32 %45 to i64, !dbg !187
  %47 = getelementptr inbounds nuw i32, ptr @gRandMag01, i64 %46, !dbg !187
  %48 = load i32, ptr %47, align 4, !dbg !187
  %49 = xor i32 %48, %43, !dbg !188
  %50 = xor i32 %49, %44, !dbg !189
  store i32 %50, ptr %35, align 4, !dbg !190
    #dbg_value(i64 %37, !141, !DIExpression(), !173)
  %51 = icmp eq i64 %37, 227, !dbg !191
  br i1 %51, label %52, label %32, !dbg !192, !llvm.loop !193

52:                                               ; preds = %32
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gRandState, i64 2492), align 4, !dbg !196
  %54 = and i32 %53, -2147483648, !dbg !197
  %55 = load i32, ptr @gRandState, align 16, !dbg !198
  %56 = and i32 %55, 2147483646, !dbg !199
  %57 = or disjoint i32 %56, %54, !dbg !200
    #dbg_value(!DIArgList(i32 %54, i32 %55), !140, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2147483646, DW_OP_and, DW_OP_or, DW_OP_stack_value), !183)
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gRandState, i64 1584), align 16, !dbg !201
  %59 = lshr exact i32 %57, 1, !dbg !202
  %60 = and i32 %55, 1, !dbg !203
  %61 = zext nneg i32 %60 to i64, !dbg !204
  %62 = getelementptr inbounds nuw i32, ptr @gRandMag01, i64 %61, !dbg !204
  %63 = load i32, ptr %62, align 4, !dbg !204
  %64 = xor i32 %63, %58, !dbg !205
  %65 = xor i32 %64, %59, !dbg !206
  store i32 %65, ptr getelementptr inbounds nuw (i8, ptr @gRandState, i64 2492), align 4, !dbg !207
  br label %66, !dbg !208

66:                                               ; preds = %3, %52
  %67 = phi i32 [ %55, %52 ], [ %6, %3 ], !dbg !147
  %68 = phi i32 [ 1, %52 ], [ %7, %3 ], !dbg !209
  store i32 %68, ptr @gRandIndex, align 4, !dbg !210
    #dbg_value(i32 %67, !140, !DIExpression(), !183)
  %69 = lshr i32 %67, 11, !dbg !211
  %70 = xor i32 %69, %67, !dbg !212
    #dbg_value(i32 %70, !140, !DIExpression(), !183)
  %71 = shl i32 %70, 7, !dbg !213
  %72 = and i32 %71, -1658038656, !dbg !214
  %73 = xor i32 %72, %70, !dbg !215
    #dbg_value(i32 %73, !140, !DIExpression(), !183)
  %74 = shl i32 %73, 15, !dbg !216
  %75 = and i32 %74, -272236544, !dbg !217
  %76 = xor i32 %75, %73, !dbg !218
    #dbg_value(i32 %76, !140, !DIExpression(), !183)
  %77 = lshr i32 %76, 18, !dbg !219
  %78 = xor i32 %77, %76, !dbg !220
    #dbg_value(i32 %78, !140, !DIExpression(), !183)
  ret i32 %78, !dbg !221
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rand_Init() local_unnamed_addr #3 !dbg !222 {
  %1 = alloca [4 x i32], align 16, !DIAssignID !231
    #dbg_assign(i1 poison, !226, !DIExpression(), !231, ptr %1, !DIExpression(), !232)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #7, !dbg !233
  %2 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #8, !dbg !234
  %3 = call i32 @func_002BB390() #8, !dbg !235
  call void @Port_Srand(i32 noundef %3) #8, !dbg !236
    #dbg_value(i32 0, !230, !DIExpression(), !232)
    #dbg_value(i64 0, !230, !DIExpression(), !232)
  %4 = call i32 @Port_Rand() #8, !dbg !237
  store i32 %4, ptr %1, align 16, !dbg !240
    #dbg_value(i64 1, !230, !DIExpression(), !232)
  %5 = call i32 @Port_Rand() #8, !dbg !241
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !242
  store i32 %5, ptr %6, align 4, !dbg !243
    #dbg_value(i64 2, !230, !DIExpression(), !232)
  %7 = call i32 @Port_Rand() #8, !dbg !244
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !242
  store i32 %7, ptr %8, align 8, !dbg !245
    #dbg_value(i64 3, !230, !DIExpression(), !232)
  %9 = call i32 @Port_Rand() #8, !dbg !246
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !242
  store i32 %9, ptr %10, align 4, !dbg !247
    #dbg_value(i64 4, !230, !DIExpression(), !232)
  call void @Rand_SeedByArray(ptr noundef nonnull %1, i32 noundef 4) #9, !dbg !248
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #7, !dbg !249
  ret void, !dbg !250
}

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local void @Port_Srand(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local i32 @func_002BB390() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local i32 @Port_Rand() local_unnamed_addr #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, -1) i32 @Rand_Range(i32 noundef %0) local_unnamed_addr #5 !dbg !263 {
    #dbg_value(i32 %0, !267, !DIExpression(), !268)
  %2 = icmp eq i32 %0, 0, !dbg !269
  br i1 %2, label %6, label %3, !dbg !271

3:                                                ; preds = %1
  %4 = tail call i32 @Rand_Next() #9, !dbg !272
  %5 = urem i32 %4, %0, !dbg !273
  br label %6, !dbg !274

6:                                                ; preds = %1, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %1 ], !dbg !268
  ret i32 %7, !dbg !275
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/rand.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Rand_Seed", scope: !11, file: !11, line: 14, type: !12, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !17, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/rand.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{!18}
!18 = !DILocalVariable(name: "seed", arg: 1, scope: !10, file: !11, line: 14, type: !14)
!19 = !DILocation(line: 0, scope: !10)
!20 = !DILocation(line: 15, column: 19, scope: !10, atomGroup: 1, atomRank: 1)
!21 = !DILocation(line: 16, column: 5, scope: !10, atomGroup: 30, atomRank: 1)
!22 = !DILocation(line: 18, column: 30, scope: !23)
!23 = distinct !DILexicalBlock(scope: !24, file: !11, line: 16, column: 58)
!24 = distinct !DILexicalBlock(scope: !10, file: !11, line: 16, column: 5)
!25 = !DILocation(line: 18, column: 87, scope: !23)
!26 = !DILocation(line: 18, column: 57, scope: !23)
!27 = !DILocation(line: 18, column: 27, scope: !23)
!28 = !DILocation(line: 18, column: 95, scope: !23, atomGroup: 5, atomRank: 3)
!29 = !DILocation(line: 17, column: 32, scope: !23, atomGroup: 5, atomRank: 1)
!30 = !DILocation(line: 16, column: 54, scope: !24, atomGroup: 6, atomRank: 2)
!31 = !DILocation(line: 16, column: 37, scope: !24, atomGroup: 3, atomRank: 1)
!32 = !DILocation(line: 16, column: 5, scope: !10, atomGroup: 4, atomRank: 1)
!33 = distinct !{!33, !34, !35}
!34 = !DILocation(line: 16, column: 5, scope: !10)
!35 = !DILocation(line: 19, column: 5, scope: !10)
!36 = !DILocation(line: 18, column: 95, scope: !23, atomGroup: 51, atomRank: 3)
!37 = !DILocation(line: 17, column: 32, scope: !23, atomGroup: 51, atomRank: 1)
!38 = !DILocation(line: 16, column: 54, scope: !24, atomGroup: 52, atomRank: 2)
!39 = !DILocation(line: 16, column: 5, scope: !10, atomGroup: 54, atomRank: 1)
!40 = !DILocation(line: 16, scope: !10, atomGroup: 2, atomRank: 1)
!41 = !DILocation(line: 20, column: 1, scope: !10, atomGroup: 8, atomRank: 1)
!42 = distinct !DISubprogram(name: "Rand_SeedByArray", scope: !11, file: !11, line: 23, type: !43, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !48, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !45, !46}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !47)
!47 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!48 = !{!49, !50, !51, !52, !53}
!49 = !DILocalVariable(name: "key", arg: 1, scope: !42, file: !11, line: 23, type: !45)
!50 = !DILocalVariable(name: "keyLen", arg: 2, scope: !42, file: !11, line: 23, type: !46)
!51 = !DILocalVariable(name: "i", scope: !42, file: !11, line: 24, type: !46)
!52 = !DILocalVariable(name: "j", scope: !42, file: !11, line: 25, type: !46)
!53 = !DILocalVariable(name: "k", scope: !42, file: !11, line: 26, type: !46)
!54 = !DILocation(line: 0, scope: !42)
!55 = !DILocation(line: 0, scope: !10, inlinedAt: !56)
!56 = distinct !DILocation(line: 28, column: 5, scope: !42)
!57 = !DILocation(line: 15, column: 19, scope: !10, inlinedAt: !56, atomGroup: 1, atomRank: 1)
!58 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !56, atomGroup: 30, atomRank: 1)
!59 = !DILocation(line: 18, column: 30, scope: !23, inlinedAt: !56)
!60 = !DILocation(line: 18, column: 87, scope: !23, inlinedAt: !56)
!61 = !DILocation(line: 18, column: 57, scope: !23, inlinedAt: !56)
!62 = !DILocation(line: 18, column: 27, scope: !23, inlinedAt: !56)
!63 = !DILocation(line: 18, column: 95, scope: !23, inlinedAt: !56, atomGroup: 5, atomRank: 3)
!64 = !DILocation(line: 17, column: 32, scope: !23, inlinedAt: !56, atomGroup: 5, atomRank: 1)
!65 = !DILocation(line: 16, column: 54, scope: !24, inlinedAt: !56, atomGroup: 6, atomRank: 2)
!66 = !DILocation(line: 16, column: 37, scope: !24, inlinedAt: !56, atomGroup: 3, atomRank: 1)
!67 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !56, atomGroup: 4, atomRank: 1)
!68 = distinct !{!68, !69, !70}
!69 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !56)
!70 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !56)
!71 = !DILocation(line: 18, column: 95, scope: !23, inlinedAt: !56, atomGroup: 55, atomRank: 3)
!72 = !DILocation(line: 17, column: 32, scope: !23, inlinedAt: !56, atomGroup: 55, atomRank: 1)
!73 = !DILocation(line: 16, column: 54, scope: !24, inlinedAt: !56, atomGroup: 56, atomRank: 2)
!74 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !56, atomGroup: 58, atomRank: 1)
!75 = !DILocation(line: 16, scope: !10, inlinedAt: !56, atomGroup: 2, atomRank: 1)
!76 = !DILocation(line: 31, column: 9, scope: !42, atomGroup: 4, atomRank: 1)
!77 = !DILocation(line: 32, column: 5, scope: !42, atomGroup: 32, atomRank: 1)
!78 = !DILocation(line: 33, column: 26, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !11, line: 32, column: 20)
!80 = distinct !DILexicalBlock(scope: !42, file: !11, line: 32, column: 5)
!81 = !DILocation(line: 33, column: 44, scope: !79)
!82 = !DILocation(line: 33, column: 83, scope: !79)
!83 = !DILocation(line: 33, column: 62, scope: !79)
!84 = !DILocation(line: 33, column: 91, scope: !79)
!85 = !DILocation(line: 33, column: 40, scope: !79)
!86 = !DILocation(line: 33, column: 108, scope: !79)
!87 = !DILocation(line: 33, column: 106, scope: !79)
!88 = !DILocation(line: 33, column: 115, scope: !79, atomGroup: 7, atomRank: 3)
!89 = !DILocation(line: 33, column: 23, scope: !79, atomGroup: 7, atomRank: 1)
!90 = !DILocation(line: 34, column: 10, scope: !79, atomGroup: 8, atomRank: 2)
!91 = !DILocation(line: 35, column: 10, scope: !79, atomGroup: 9, atomRank: 2)
!92 = !DILocation(line: 36, column: 15, scope: !93, atomGroup: 10, atomRank: 2)
!93 = distinct !DILexicalBlock(scope: !79, file: !11, line: 36, column: 13)
!94 = !DILocation(line: 36, column: 15, scope: !93, atomGroup: 10, atomRank: 1)
!95 = !DILocation(line: 37, column: 29, scope: !96, atomGroup: 11, atomRank: 2)
!96 = distinct !DILexicalBlock(scope: !93, file: !11, line: 36, column: 23)
!97 = !DILocation(line: 37, column: 27, scope: !96, atomGroup: 11, atomRank: 1)
!98 = !DILocation(line: 39, column: 9, scope: !96)
!99 = !DILocation(line: 0, scope: !79)
!100 = !DILocation(line: 40, column: 15, scope: !101, atomGroup: 13, atomRank: 2)
!101 = distinct !DILexicalBlock(scope: !79, file: !11, line: 40, column: 13)
!102 = !DILocation(line: 40, column: 15, scope: !101, atomGroup: 13, atomRank: 1)
!103 = !DILocation(line: 32, column: 16, scope: !80, atomGroup: 15, atomRank: 2)
!104 = !DILocation(line: 32, column: 5, scope: !42, atomGroup: 5, atomRank: 1)
!105 = !DILocation(line: 32, column: 5, scope: !42, atomGroup: 6, atomRank: 1)
!106 = distinct !{!106, !107, !108}
!107 = !DILocation(line: 32, column: 5, scope: !42)
!108 = !DILocation(line: 43, column: 5, scope: !42)
!109 = !DILocation(line: 45, column: 26, scope: !110)
!110 = distinct !DILexicalBlock(scope: !111, file: !11, line: 44, column: 31)
!111 = distinct !DILexicalBlock(scope: !42, file: !11, line: 44, column: 5)
!112 = !DILocation(line: 45, column: 44, scope: !110)
!113 = !DILocation(line: 45, column: 83, scope: !110)
!114 = !DILocation(line: 45, column: 62, scope: !110)
!115 = !DILocation(line: 45, column: 91, scope: !110)
!116 = !DILocation(line: 45, column: 40, scope: !110)
!117 = !DILocation(line: 45, column: 109, scope: !110, atomGroup: 20, atomRank: 3)
!118 = !DILocation(line: 45, column: 23, scope: !110, atomGroup: 20, atomRank: 1)
!119 = !DILocation(line: 46, column: 10, scope: !110, atomGroup: 21, atomRank: 2)
!120 = !DILocation(line: 47, column: 15, scope: !121, atomGroup: 22, atomRank: 2)
!121 = distinct !DILexicalBlock(scope: !110, file: !11, line: 47, column: 13)
!122 = !DILocation(line: 47, column: 15, scope: !121, atomGroup: 22, atomRank: 1)
!123 = !DILocation(line: 48, column: 29, scope: !124, atomGroup: 23, atomRank: 2)
!124 = distinct !DILexicalBlock(scope: !121, file: !11, line: 47, column: 23)
!125 = !DILocation(line: 48, column: 27, scope: !124, atomGroup: 23, atomRank: 1)
!126 = !DILocation(line: 50, column: 9, scope: !124)
!127 = !DILocation(line: 0, scope: !110)
!128 = !DILocation(line: 44, column: 27, scope: !111, atomGroup: 25, atomRank: 2)
!129 = !DILocation(line: 44, column: 5, scope: !42, atomGroup: 18, atomRank: 1)
!130 = !DILocation(line: 44, column: 5, scope: !42, atomGroup: 19, atomRank: 1)
!131 = distinct !{!131, !132, !133}
!132 = !DILocation(line: 44, column: 5, scope: !42)
!133 = !DILocation(line: 51, column: 5, scope: !42)
!134 = !DILocation(line: 52, column: 19, scope: !42, atomGroup: 27, atomRank: 1)
!135 = !DILocation(line: 53, column: 1, scope: !42, atomGroup: 28, atomRank: 1)
!136 = distinct !DISubprogram(name: "Rand_Next", scope: !11, file: !11, line: 58, type: !137, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !139, keyInstructions: true)
!137 = !DISubroutineType(types: !138)
!138 = !{!14}
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "y", scope: !136, file: !11, line: 59, type: !14)
!141 = !DILocalVariable(name: "kk", scope: !142, file: !11, line: 62, type: !46)
!142 = distinct !DILexicalBlock(scope: !143, file: !11, line: 61, column: 28)
!143 = distinct !DILexicalBlock(scope: !136, file: !11, line: 61, column: 9)
!144 = !DILocation(line: 61, column: 9, scope: !143)
!145 = !DILocation(line: 61, column: 20, scope: !143, atomGroup: 1, atomRank: 2)
!146 = !DILocation(line: 61, column: 20, scope: !143, atomGroup: 1, atomRank: 1)
!147 = !DILocation(line: 75, column: 9, scope: !136, atomGroup: 13, atomRank: 2)
!148 = !DILocation(line: 75, column: 30, scope: !136, atomGroup: 14, atomRank: 2)
!149 = !DILocation(line: 64, column: 24, scope: !150, atomGroup: 2, atomRank: 2)
!150 = distinct !DILexicalBlock(scope: !142, file: !11, line: 64, column: 13)
!151 = !DILocation(line: 64, column: 24, scope: !150, atomGroup: 2, atomRank: 1)
!152 = !DILocation(line: 0, scope: !10, inlinedAt: !153)
!153 = distinct !DILocation(line: 65, column: 13, scope: !154)
!154 = distinct !DILexicalBlock(scope: !150, file: !11, line: 64, column: 36)
!155 = !DILocation(line: 15, column: 19, scope: !10, inlinedAt: !153, atomGroup: 1, atomRank: 1)
!156 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !153, atomGroup: 30, atomRank: 1)
!157 = !DILocation(line: 18, column: 30, scope: !23, inlinedAt: !153)
!158 = !DILocation(line: 18, column: 87, scope: !23, inlinedAt: !153)
!159 = !DILocation(line: 18, column: 57, scope: !23, inlinedAt: !153)
!160 = !DILocation(line: 18, column: 27, scope: !23, inlinedAt: !153)
!161 = !DILocation(line: 18, column: 95, scope: !23, inlinedAt: !153, atomGroup: 5, atomRank: 3)
!162 = !DILocation(line: 17, column: 32, scope: !23, inlinedAt: !153, atomGroup: 5, atomRank: 1)
!163 = !DILocation(line: 16, column: 54, scope: !24, inlinedAt: !153, atomGroup: 6, atomRank: 2)
!164 = !DILocation(line: 16, column: 37, scope: !24, inlinedAt: !153, atomGroup: 3, atomRank: 1)
!165 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !153, atomGroup: 4, atomRank: 1)
!166 = distinct !{!166, !167, !168}
!167 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !153)
!168 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !153)
!169 = !DILocation(line: 18, column: 95, scope: !23, inlinedAt: !153, atomGroup: 59, atomRank: 3)
!170 = !DILocation(line: 17, column: 32, scope: !23, inlinedAt: !153, atomGroup: 59, atomRank: 1)
!171 = !DILocation(line: 16, column: 54, scope: !24, inlinedAt: !153, atomGroup: 60, atomRank: 2)
!172 = !DILocation(line: 16, column: 5, scope: !10, inlinedAt: !153, atomGroup: 62, atomRank: 1)
!173 = !DILocation(line: 0, scope: !142)
!174 = !DILocation(line: 68, column: 18, scope: !175)
!175 = distinct !DILexicalBlock(scope: !176, file: !11, line: 67, column: 44)
!176 = distinct !DILexicalBlock(scope: !142, file: !11, line: 67, column: 9)
!177 = !DILocation(line: 67, column: 9, scope: !142, atomGroup: 36, atomRank: 1)
!178 = !DILocation(line: 68, column: 33, scope: !175)
!179 = !DILocation(line: 68, column: 67, scope: !175)
!180 = !DILocation(line: 68, column: 53, scope: !175)
!181 = !DILocation(line: 68, column: 72, scope: !175)
!182 = !DILocation(line: 68, column: 50, scope: !175, atomGroup: 6, atomRank: 3)
!183 = !DILocation(line: 0, scope: !136)
!184 = !DILocation(line: 69, column: 30, scope: !175)
!185 = !DILocation(line: 69, column: 56, scope: !175)
!186 = !DILocation(line: 69, column: 77, scope: !175)
!187 = !DILocation(line: 69, column: 64, scope: !175)
!188 = !DILocation(line: 69, column: 51, scope: !175)
!189 = !DILocation(line: 69, column: 62, scope: !175, atomGroup: 7, atomRank: 2)
!190 = !DILocation(line: 69, column: 28, scope: !175, atomGroup: 7, atomRank: 1)
!191 = !DILocation(line: 67, column: 25, scope: !176, atomGroup: 4, atomRank: 1)
!192 = !DILocation(line: 67, column: 9, scope: !142, atomGroup: 5, atomRank: 1)
!193 = distinct !{!193, !194, !195}
!194 = !DILocation(line: 67, column: 9, scope: !142)
!195 = !DILocation(line: 70, column: 9, scope: !142)
!196 = !DILocation(line: 71, column: 14, scope: !142)
!197 = !DILocation(line: 71, column: 34, scope: !142)
!198 = !DILocation(line: 71, column: 54, scope: !142)
!199 = !DILocation(line: 71, column: 68, scope: !142)
!200 = !DILocation(line: 71, column: 51, scope: !142, atomGroup: 10, atomRank: 3)
!201 = !DILocation(line: 72, column: 31, scope: !142)
!202 = !DILocation(line: 72, column: 56, scope: !142)
!203 = !DILocation(line: 72, column: 77, scope: !142)
!204 = !DILocation(line: 72, column: 64, scope: !142)
!205 = !DILocation(line: 72, column: 51, scope: !142)
!206 = !DILocation(line: 72, column: 62, scope: !142, atomGroup: 11, atomRank: 2)
!207 = !DILocation(line: 72, column: 29, scope: !142, atomGroup: 11, atomRank: 1)
!208 = !DILocation(line: 74, column: 5, scope: !142)
!209 = !DILocation(line: 75, column: 30, scope: !136)
!210 = !DILocation(line: 75, column: 30, scope: !136, atomGroup: 14, atomRank: 1)
!211 = !DILocation(line: 76, column: 12, scope: !136)
!212 = !DILocation(line: 76, column: 7, scope: !136, atomGroup: 15, atomRank: 2)
!213 = !DILocation(line: 77, column: 13, scope: !136)
!214 = !DILocation(line: 77, column: 19, scope: !136)
!215 = !DILocation(line: 77, column: 7, scope: !136, atomGroup: 16, atomRank: 2)
!216 = !DILocation(line: 78, column: 13, scope: !136)
!217 = !DILocation(line: 78, column: 20, scope: !136)
!218 = !DILocation(line: 78, column: 7, scope: !136, atomGroup: 17, atomRank: 2)
!219 = !DILocation(line: 79, column: 12, scope: !136)
!220 = !DILocation(line: 79, column: 7, scope: !136, atomGroup: 18, atomRank: 2)
!221 = !DILocation(line: 80, column: 5, scope: !136, atomGroup: 20, atomRank: 1)
!222 = distinct !DISubprogram(name: "Rand_Init", scope: !11, file: !11, line: 84, type: !223, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !225, keyInstructions: true)
!223 = !DISubroutineType(types: !224)
!224 = !{null}
!225 = !{!226, !230}
!226 = !DILocalVariable(name: "key", scope: !222, file: !11, line: 85, type: !227)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 4)
!230 = !DILocalVariable(name: "i", scope: !222, file: !11, line: 86, type: !46)
!231 = distinct !DIAssignID()
!232 = !DILocation(line: 0, scope: !222)
!233 = !DILocation(line: 85, column: 5, scope: !222)
!234 = !DILocation(line: 88, column: 5, scope: !222)
!235 = !DILocation(line: 89, column: 16, scope: !222)
!236 = !DILocation(line: 89, column: 5, scope: !222)
!237 = !DILocation(line: 91, column: 18, scope: !238, atomGroup: 4, atomRank: 2)
!238 = distinct !DILexicalBlock(scope: !239, file: !11, line: 90, column: 29)
!239 = distinct !DILexicalBlock(scope: !222, file: !11, line: 90, column: 5)
!240 = !DILocation(line: 91, column: 16, scope: !238, atomGroup: 4, atomRank: 1)
!241 = !DILocation(line: 91, column: 18, scope: !238, atomGroup: 39, atomRank: 2)
!242 = !DILocation(line: 91, column: 9, scope: !238)
!243 = !DILocation(line: 91, column: 16, scope: !238, atomGroup: 39, atomRank: 1)
!244 = !DILocation(line: 91, column: 18, scope: !238, atomGroup: 43, atomRank: 2)
!245 = !DILocation(line: 91, column: 16, scope: !238, atomGroup: 43, atomRank: 1)
!246 = !DILocation(line: 91, column: 18, scope: !238, atomGroup: 47, atomRank: 2)
!247 = !DILocation(line: 91, column: 16, scope: !238, atomGroup: 47, atomRank: 1)
!248 = !DILocation(line: 93, column: 5, scope: !222)
!249 = !DILocation(line: 94, column: 1, scope: !222)
!250 = !DILocation(line: 94, column: 1, scope: !222, atomGroup: 7, atomRank: 1)
!251 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 4, type: !252, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DISubroutineType(types: !253)
!253 = !{!254, !254, !46, !14}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!255 = !DISubprogram(name: "Port_Srand", scope: !11, file: !11, line: 5, type: !12, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubprogram(name: "func_002BB390", scope: !11, file: !11, line: 7, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DISubroutineType(types: !258)
!258 = !{!259}
!259 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!260 = !DISubprogram(name: "Port_Rand", scope: !11, file: !11, line: 6, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubroutineType(types: !262)
!262 = !{!46}
!263 = distinct !DISubprogram(name: "Rand_Range", scope: !11, file: !11, line: 97, type: !264, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !266, keyInstructions: true)
!264 = !DISubroutineType(types: !265)
!265 = !{!14, !14}
!266 = !{!267}
!267 = !DILocalVariable(name: "n", arg: 1, scope: !263, file: !11, line: 97, type: !14)
!268 = !DILocation(line: 0, scope: !263)
!269 = !DILocation(line: 98, column: 11, scope: !270, atomGroup: 1, atomRank: 2)
!270 = distinct !DILexicalBlock(scope: !263, file: !11, line: 98, column: 9)
!271 = !DILocation(line: 98, column: 11, scope: !270, atomGroup: 1, atomRank: 1)
!272 = !DILocation(line: 101, column: 12, scope: !263)
!273 = !DILocation(line: 101, column: 24, scope: !263, atomGroup: 3, atomRank: 2)
!274 = !DILocation(line: 101, column: 5, scope: !263, atomGroup: 3, atomRank: 1)
!275 = !DILocation(line: 102, column: 1, scope: !263, atomGroup: 4, atomRank: 1)
