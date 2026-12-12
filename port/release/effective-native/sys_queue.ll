; ModuleID = '/src/src/sys/queue.c'
source_filename = "/src/src/sys/queue.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.QueueNode = type { i32, i32 }

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Queue_AllocNode(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !37, !DIExpression(), !39)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !40
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !40
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !42
  br i1 %4, label %7, label %5, !dbg !43

5:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %3, !38, !DIExpression(), !39)
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !44
  store ptr addrspace(271) %6, ptr %2, align 4, !dbg !46
  br label %18, !dbg !47

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !48
  %9 = load i32, ptr %8, align 4, !dbg !48
  %10 = load i32, ptr %0, align 4, !dbg !50
  %11 = add nsw i32 %10, -1, !dbg !51
  %12 = icmp slt i32 %9, %11, !dbg !52
  br i1 %12, label %13, label %21, !dbg !53

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !54
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !54
  %16 = add nsw i32 %9, 1, !dbg !56
  store i32 %16, ptr %8, align 4, !dbg !57
  %17 = getelementptr inbounds %struct.QueueNode, ptr addrspace(271) %15, i32 %9, !dbg !58
    #dbg_value(ptr addrspace(271) %17, !38, !DIExpression(), !39)
  br label %18

18:                                               ; preds = %13, %5
  %19 = phi ptr addrspace(271) [ %3, %5 ], [ %17, %13 ], !dbg !59
    #dbg_value(ptr addrspace(271) %19, !38, !DIExpression(), !39)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !60
  br label %21, !dbg !61

21:                                               ; preds = %7, %18
  %22 = phi ptr [ %20, %18 ], [ null, %7 ], !dbg !39
  ret ptr %22, !dbg !62
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Queue_GetTail(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !63 {
    #dbg_value(ptr %0, !65, !DIExpression(), !68)
    #dbg_value(ptr addrspace(271) null, !66, !DIExpression(), !68)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !69
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !70
    #dbg_value(ptr addrspace(271) %3, !67, !DIExpression(), !68)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !71
  br i1 %4, label %9, label %5, !dbg !72

5:                                                ; preds = %1, %5
  %6 = phi ptr addrspace(271) [ %7, %5 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %6, !67, !DIExpression(), !68)
    #dbg_value(ptr addrspace(271) %6, !66, !DIExpression(), !68)
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !73
    #dbg_value(ptr addrspace(271) %7, !67, !DIExpression(), !68)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !75
  br i1 %8, label %9, label %5, !dbg !76, !llvm.loop !77

9:                                                ; preds = %5, %1
  %10 = phi ptr addrspace(271) [ null, %1 ], [ %6, %5 ], !dbg !68
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !80
  ret ptr %11, !dbg !81
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Queue_Init(ptr noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !82 {
    #dbg_value(ptr %0, !86, !DIExpression(), !88)
    #dbg_value(i32 %1, !87, !DIExpression(), !88)
  %3 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 20) #8, !dbg !89
  store i32 %1, ptr %0, align 4, !dbg !90
  %4 = shl i32 %1, 3, !dbg !91
  %5 = tail call ptr @Heap_Alloc(i32 noundef %4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !92
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !93
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !94
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !95
  %8 = load i32, ptr %0, align 4, !dbg !96
  %9 = shl i32 %8, 3, !dbg !97
  %10 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef %9) #8, !dbg !98
  ret void, !dbg !99
}

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !106 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Queue_Destroy(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !110 {
    #dbg_value(ptr %0, !114, !DIExpression(), !115)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !116
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !116
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !118
  br i1 %4, label %7, label %5, !dbg !119

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !120
  tail call void @Heap_Free(ptr noundef %6) #8, !dbg !122
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !123
  br label %7, !dbg !124

7:                                                ; preds = %5, %1
  ret void, !dbg !125
}

; Function Attrs: noimplicitfloat
declare !dbg !126 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Queue_Clear(ptr noundef writeonly captures(none) initializes((8, 20)) %0) local_unnamed_addr #4 !dbg !129 {
    #dbg_value(ptr %0, !131, !DIExpression(), !132)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !133
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !134
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !135
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !136
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !137
  store i32 0, ptr %4, align 4, !dbg !138
  ret void, !dbg !139
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Queue_Push(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #5 !dbg !140 {
    #dbg_value(ptr %0, !144, !DIExpression(), !148)
    #dbg_value(ptr %1, !145, !DIExpression(), !148)
    #dbg_value(ptr %0, !37, !DIExpression(), !149)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !151
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !151
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !152
  br i1 %5, label %8, label %6, !dbg !153

6:                                                ; preds = %2
    #dbg_value(ptr addrspace(271) %4, !38, !DIExpression(), !149)
  %7 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !154
  store ptr addrspace(271) %7, ptr %3, align 4, !dbg !155
  br label %19, !dbg !156

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !157
  %10 = load i32, ptr %9, align 4, !dbg !157
  %11 = load i32, ptr %0, align 4, !dbg !158
  %12 = add nsw i32 %11, -1, !dbg !159
  %13 = icmp slt i32 %10, %12, !dbg !160
  br i1 %13, label %14, label %22, !dbg !161

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !162
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !162
  %17 = add nsw i32 %10, 1, !dbg !163
  store i32 %17, ptr %9, align 4, !dbg !164
  %18 = getelementptr inbounds %struct.QueueNode, ptr addrspace(271) %16, i32 %10, !dbg !165
    #dbg_value(ptr addrspace(271) %18, !38, !DIExpression(), !149)
  br label %19

19:                                               ; preds = %14, %6
  %20 = phi ptr addrspace(271) [ %4, %6 ], [ %18, %14 ], !dbg !166
    #dbg_value(ptr addrspace(271) %20, !38, !DIExpression(), !149)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !167
  br label %22, !dbg !168

22:                                               ; preds = %8, %19
  %23 = phi ptr [ %21, %19 ], [ null, %8 ], !dbg !149
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !169
    #dbg_value(ptr addrspace(271) %24, !146, !DIExpression(), !148)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !170
  br i1 %25, label %45, label %26, !dbg !172

26:                                               ; preds = %22
  %27 = icmp eq ptr %1, null, !dbg !173
  br i1 %27, label %31, label %28, !dbg !175

28:                                               ; preds = %26
  %29 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !176
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !178
  store ptr addrspace(271) %29, ptr addrspace(271) %30, align 4, !dbg !179
  br label %31, !dbg !180

31:                                               ; preds = %28, %26
    #dbg_value(ptr %0, !65, !DIExpression(), !181)
    #dbg_value(ptr addrspace(271) null, !66, !DIExpression(), !181)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !183
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !184
    #dbg_value(ptr addrspace(271) %33, !67, !DIExpression(), !181)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !185
  br i1 %34, label %39, label %35, !dbg !186

35:                                               ; preds = %31, %35
  %36 = phi ptr addrspace(271) [ %37, %35 ], [ %33, %31 ]
    #dbg_value(ptr addrspace(271) %36, !67, !DIExpression(), !181)
    #dbg_value(ptr addrspace(271) %36, !66, !DIExpression(), !181)
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !187
    #dbg_value(ptr addrspace(271) %37, !67, !DIExpression(), !181)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !188
  br i1 %38, label %40, label %35, !dbg !189, !llvm.loop !190

39:                                               ; preds = %31
    #dbg_value(ptr addrspace(271) null, !147, !DIExpression(), !148)
  store ptr addrspace(271) %24, ptr %32, align 4, !dbg !193
  br label %41, !dbg !196

40:                                               ; preds = %35
    #dbg_value(ptr addrspace(271) %36, !147, !DIExpression(), !148)
  store ptr addrspace(271) %24, ptr addrspace(271) %36, align 4, !dbg !197
  br label %41

41:                                               ; preds = %40, %39
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 4, !dbg !199
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !200
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !201
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !202
  br label %45, !dbg !203

45:                                               ; preds = %22, %41
  %46 = phi ptr [ %44, %41 ], [ null, %22 ], !dbg !148
  ret ptr %46, !dbg !204
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Queue_Peek(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !205 {
    #dbg_value(ptr %0, !209, !DIExpression(), !212)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !213
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !214
    #dbg_value(ptr addrspace(271) %3, !210, !DIExpression(), !212)
    #dbg_value(ptr addrspace(271) null, !211, !DIExpression(), !212)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !215
  br i1 %4, label %8, label %5, !dbg !217

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !218
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !220
    #dbg_value(ptr addrspace(271) %7, !211, !DIExpression(), !212)
  br label %8, !dbg !221

8:                                                ; preds = %5, %1
  %9 = phi ptr addrspace(271) [ %7, %5 ], [ null, %1 ], !dbg !212
    #dbg_value(ptr addrspace(271) %9, !211, !DIExpression(), !212)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !222
  ret ptr %10, !dbg !223
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Queue_Pop(ptr noundef captures(none) %0) local_unnamed_addr #7 !dbg !224 {
    #dbg_value(ptr %0, !226, !DIExpression(), !229)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !230
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !231
    #dbg_value(ptr addrspace(271) %3, !227, !DIExpression(), !229)
    #dbg_value(ptr addrspace(271) null, !228, !DIExpression(), !229)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !232
  br i1 %4, label %11, label %5, !dbg !234

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !235
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !238
  store ptr addrspace(271) %6, ptr %2, align 4, !dbg !238
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !238
  store ptr addrspace(271) %8, ptr addrspace(271) %3, align 4, !dbg !238
  store ptr addrspace(271) %3, ptr %7, align 4, !dbg !238
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !239
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !240
    #dbg_value(ptr addrspace(271) %10, !228, !DIExpression(), !229)
  br label %11, !dbg !241

11:                                               ; preds = %5, %1
  %12 = phi ptr addrspace(271) [ %10, %5 ], [ null, %1 ], !dbg !229
    #dbg_value(ptr addrspace(271) %12, !228, !DIExpression(), !229)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !242
  ret ptr %13, !dbg !243
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483647, -2147483648) i32 @Queue_Count(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !244 {
    #dbg_value(ptr %0, !248, !DIExpression(), !252)
    #dbg_value(i32 0, !249, !DIExpression(), !252)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !253
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !254
    #dbg_value(ptr addrspace(271) %3, !250, !DIExpression(), !252)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !255
  br i1 %4, label %11, label %5, !dbg !257

5:                                                ; preds = %1, %5
  %6 = phi ptr addrspace(271) [ %8, %5 ], [ %3, %1 ], !dbg !252
  %7 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !252
    #dbg_value(i32 %7, !249, !DIExpression(), !252)
    #dbg_value(ptr addrspace(271) %6, !250, !DIExpression(), !252)
  %8 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !258
    #dbg_value(ptr addrspace(271) %8, !251, !DIExpression(), !252)
  %9 = add nuw nsw i32 %7, 1, !dbg !261
    #dbg_value(i32 %9, !249, !DIExpression(), !252)
    #dbg_value(ptr addrspace(271) %8, !250, !DIExpression(), !252)
  %10 = icmp eq ptr addrspace(271) %8, null, !dbg !262
  br i1 %10, label %11, label %5, !dbg !263, !llvm.loop !264

11:                                               ; preds = %5, %1
  %12 = phi i32 [ 0, %1 ], [ %9, %5 ], !dbg !252
    #dbg_value(i32 %12, !249, !DIExpression(), !252)
  ret i32 %12, !dbg !267
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/queue.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "Queue_AllocNode", scope: !11, file: !11, line: 8, type: !12, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !36, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/queue.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{!14, !23}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "QueueNode", file: !16, line: 10, baseType: !17)
!16 = !DIFile(filename: "include/sys/queue.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "QueueNode", file: !16, line: 7, size: 64, elements: !18)
!18 = !{!19, !21}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !17, file: !16, line: 8, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !17, file: !16, line: 9, baseType: !22, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "Queue", file: !16, line: 19, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Queue", file: !16, line: 13, size: 160, elements: !26)
!26 = !{!27, !31, !33, !34, !35}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "capacity", scope: !25, file: !16, line: 14, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !29, line: 17, baseType: !30)
!29 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !25, file: !16, line: 15, baseType: !32, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "freeList", scope: !25, file: !16, line: 16, baseType: !32, size: 32, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !25, file: !16, line: 17, baseType: !32, size: 32, offset: 96)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !25, file: !16, line: 18, baseType: !28, size: 32, offset: 128)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "queue", arg: 1, scope: !10, file: !11, line: 8, type: !23)
!38 = !DILocalVariable(name: "node", scope: !10, file: !11, line: 9, type: !32)
!39 = !DILocation(line: 0, scope: !10)
!40 = !DILocation(line: 11, column: 16, scope: !41)
!41 = distinct !DILexicalBlock(scope: !10, file: !11, line: 11, column: 9)
!42 = !DILocation(line: 11, column: 25, scope: !41, atomGroup: 1, atomRank: 2)
!43 = !DILocation(line: 11, column: 25, scope: !41, atomGroup: 1, atomRank: 1)
!44 = !DILocation(line: 13, column: 33, scope: !45, atomGroup: 3, atomRank: 2)
!45 = distinct !DILexicalBlock(scope: !41, file: !11, line: 11, column: 31)
!46 = !DILocation(line: 13, column: 25, scope: !45, atomGroup: 3, atomRank: 1)
!47 = !DILocation(line: 14, column: 5, scope: !45)
!48 = !DILocation(line: 14, column: 23, scope: !49)
!49 = distinct !DILexicalBlock(scope: !41, file: !11, line: 14, column: 16)
!50 = !DILocation(line: 14, column: 37, scope: !49)
!51 = !DILocation(line: 14, column: 46, scope: !49)
!52 = !DILocation(line: 14, column: 28, scope: !49, atomGroup: 4, atomRank: 2)
!53 = !DILocation(line: 14, column: 28, scope: !49, atomGroup: 4, atomRank: 1)
!54 = !DILocation(line: 15, column: 24, scope: !55)
!55 = distinct !DILexicalBlock(scope: !49, file: !11, line: 14, column: 51)
!56 = !DILocation(line: 15, column: 41, scope: !55, atomGroup: 6, atomRank: 2)
!57 = !DILocation(line: 15, column: 41, scope: !55, atomGroup: 6, atomRank: 1)
!58 = !DILocation(line: 15, column: 17, scope: !55, atomGroup: 5, atomRank: 2)
!59 = !DILocation(line: 0, scope: !41)
!60 = !DILocation(line: 19, column: 12, scope: !10, atomGroup: 8, atomRank: 2)
!61 = !DILocation(line: 19, column: 5, scope: !10, atomGroup: 8, atomRank: 1)
!62 = !DILocation(line: 20, column: 1, scope: !10, atomGroup: 9, atomRank: 1)
!63 = distinct !DISubprogram(name: "Queue_GetTail", scope: !11, file: !11, line: 23, type: !12, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !64, keyInstructions: true)
!64 = !{!65, !66, !67}
!65 = !DILocalVariable(name: "queue", arg: 1, scope: !63, file: !11, line: 23, type: !23)
!66 = !DILocalVariable(name: "tail", scope: !63, file: !11, line: 24, type: !32)
!67 = !DILocalVariable(name: "node", scope: !63, file: !11, line: 25, type: !32)
!68 = !DILocation(line: 0, scope: !63)
!69 = !DILocation(line: 25, column: 46, scope: !63)
!70 = !DILocation(line: 25, column: 46, scope: !63, atomGroup: 2, atomRank: 2)
!71 = !DILocation(line: 27, column: 17, scope: !63, atomGroup: 14, atomRank: 1)
!72 = !DILocation(line: 27, column: 5, scope: !63, atomGroup: 15, atomRank: 1)
!73 = !DILocation(line: 29, column: 22, scope: !74, atomGroup: 6, atomRank: 2)
!74 = distinct !DILexicalBlock(scope: !63, file: !11, line: 27, column: 23)
!75 = !DILocation(line: 27, column: 17, scope: !63, atomGroup: 3, atomRank: 1)
!76 = !DILocation(line: 27, column: 5, scope: !63, atomGroup: 4, atomRank: 1)
!77 = distinct !{!77, !78, !79}
!78 = !DILocation(line: 27, column: 5, scope: !63)
!79 = !DILocation(line: 30, column: 5, scope: !63)
!80 = !DILocation(line: 31, column: 12, scope: !63, atomGroup: 8, atomRank: 2)
!81 = !DILocation(line: 31, column: 5, scope: !63, atomGroup: 8, atomRank: 1)
!82 = distinct !DISubprogram(name: "Queue_Init", scope: !11, file: !11, line: 35, type: !83, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !85, keyInstructions: true)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !23, !28}
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "queue", arg: 1, scope: !82, file: !11, line: 35, type: !23)
!87 = !DILocalVariable(name: "capacity", arg: 2, scope: !82, file: !11, line: 35, type: !28)
!88 = !DILocation(line: 0, scope: !82)
!89 = !DILocation(line: 36, column: 5, scope: !82)
!90 = !DILocation(line: 37, column: 21, scope: !82, atomGroup: 1, atomRank: 1)
!91 = !DILocation(line: 38, column: 40, scope: !82)
!92 = !DILocation(line: 38, column: 20, scope: !82, atomGroup: 2, atomRank: 3)
!93 = !DILocation(line: 38, column: 20, scope: !82, atomGroup: 2, atomRank: 2)
!94 = !DILocation(line: 38, column: 12, scope: !82)
!95 = !DILocation(line: 38, column: 18, scope: !82, atomGroup: 2, atomRank: 1)
!96 = !DILocation(line: 39, column: 36, scope: !82)
!97 = !DILocation(line: 39, column: 45, scope: !82)
!98 = !DILocation(line: 39, column: 5, scope: !82)
!99 = !DILocation(line: 40, column: 1, scope: !82, atomGroup: 3, atomRank: 1)
!100 = !DISubprogram(name: "memset", scope: !11, file: !11, line: 5, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{!103, !103, !28, !104}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !29, line: 18, baseType: !105)
!105 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!106 = !DISubprogram(name: "Heap_Alloc", scope: !107, file: !107, line: 23, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!107 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!108 = !DISubroutineType(types: !109)
!109 = !{!103, !28, !104, !28, !28}
!110 = distinct !DISubprogram(name: "Queue_Destroy", scope: !11, file: !11, line: 43, type: !111, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !113, keyInstructions: true)
!111 = !DISubroutineType(types: !112)
!112 = !{null, !23}
!113 = !{!114}
!114 = !DILocalVariable(name: "queue", arg: 1, scope: !110, file: !11, line: 43, type: !23)
!115 = !DILocation(line: 0, scope: !110)
!116 = !DILocation(line: 44, column: 16, scope: !117)
!117 = distinct !DILexicalBlock(scope: !110, file: !11, line: 44, column: 9)
!118 = !DILocation(line: 44, column: 22, scope: !117, atomGroup: 1, atomRank: 2)
!119 = !DILocation(line: 44, column: 22, scope: !117, atomGroup: 1, atomRank: 1)
!120 = !DILocation(line: 45, column: 19, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !11, line: 44, column: 28)
!122 = !DILocation(line: 45, column: 9, scope: !121)
!123 = !DILocation(line: 46, column: 22, scope: !121, atomGroup: 2, atomRank: 1)
!124 = !DILocation(line: 47, column: 5, scope: !121)
!125 = !DILocation(line: 48, column: 1, scope: !110, atomGroup: 3, atomRank: 1)
!126 = !DISubprogram(name: "Heap_Free", scope: !107, file: !107, line: 24, type: !127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !103}
!129 = distinct !DISubprogram(name: "Queue_Clear", scope: !11, file: !11, line: 51, type: !111, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !130, keyInstructions: true)
!130 = !{!131}
!131 = !DILocalVariable(name: "queue", arg: 1, scope: !129, file: !11, line: 51, type: !23)
!132 = !DILocation(line: 0, scope: !129)
!133 = !DILocation(line: 52, column: 12, scope: !129)
!134 = !DILocation(line: 52, column: 21, scope: !129, atomGroup: 1, atomRank: 1)
!135 = !DILocation(line: 53, column: 12, scope: !129)
!136 = !DILocation(line: 53, column: 17, scope: !129, atomGroup: 2, atomRank: 1)
!137 = !DILocation(line: 54, column: 12, scope: !129)
!138 = !DILocation(line: 54, column: 17, scope: !129, atomGroup: 3, atomRank: 1)
!139 = !DILocation(line: 55, column: 1, scope: !129, atomGroup: 4, atomRank: 1)
!140 = distinct !DISubprogram(name: "Queue_Push", scope: !11, file: !11, line: 58, type: !141, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !143, keyInstructions: true)
!141 = !DISubroutineType(types: !142)
!142 = !{!103, !23, !103}
!143 = !{!144, !145, !146, !147}
!144 = !DILocalVariable(name: "queue", arg: 1, scope: !140, file: !11, line: 58, type: !23)
!145 = !DILocalVariable(name: "value", arg: 2, scope: !140, file: !11, line: 58, type: !103)
!146 = !DILocalVariable(name: "node", scope: !140, file: !11, line: 59, type: !32)
!147 = !DILocalVariable(name: "tail", scope: !140, file: !11, line: 60, type: !32)
!148 = !DILocation(line: 0, scope: !140)
!149 = !DILocation(line: 0, scope: !10, inlinedAt: !150)
!150 = distinct !DILocation(line: 59, column: 39, scope: !140)
!151 = !DILocation(line: 11, column: 16, scope: !41, inlinedAt: !150)
!152 = !DILocation(line: 11, column: 25, scope: !41, inlinedAt: !150, atomGroup: 1, atomRank: 2)
!153 = !DILocation(line: 11, column: 25, scope: !41, inlinedAt: !150, atomGroup: 1, atomRank: 1)
!154 = !DILocation(line: 13, column: 33, scope: !45, inlinedAt: !150, atomGroup: 3, atomRank: 2)
!155 = !DILocation(line: 13, column: 25, scope: !45, inlinedAt: !150, atomGroup: 3, atomRank: 1)
!156 = !DILocation(line: 14, column: 5, scope: !45, inlinedAt: !150)
!157 = !DILocation(line: 14, column: 23, scope: !49, inlinedAt: !150)
!158 = !DILocation(line: 14, column: 37, scope: !49, inlinedAt: !150)
!159 = !DILocation(line: 14, column: 46, scope: !49, inlinedAt: !150)
!160 = !DILocation(line: 14, column: 28, scope: !49, inlinedAt: !150, atomGroup: 4, atomRank: 2)
!161 = !DILocation(line: 14, column: 28, scope: !49, inlinedAt: !150, atomGroup: 4, atomRank: 1)
!162 = !DILocation(line: 15, column: 24, scope: !55, inlinedAt: !150)
!163 = !DILocation(line: 15, column: 41, scope: !55, inlinedAt: !150, atomGroup: 6, atomRank: 2)
!164 = !DILocation(line: 15, column: 41, scope: !55, inlinedAt: !150, atomGroup: 6, atomRank: 1)
!165 = !DILocation(line: 15, column: 17, scope: !55, inlinedAt: !150, atomGroup: 5, atomRank: 2)
!166 = !DILocation(line: 0, scope: !41, inlinedAt: !150)
!167 = !DILocation(line: 19, column: 12, scope: !10, inlinedAt: !150, atomGroup: 8, atomRank: 2)
!168 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !150, atomGroup: 8, atomRank: 1)
!169 = !DILocation(line: 59, column: 39, scope: !140, atomGroup: 1, atomRank: 2)
!170 = !DILocation(line: 62, column: 14, scope: !171, atomGroup: 2, atomRank: 2)
!171 = distinct !DILexicalBlock(scope: !140, file: !11, line: 62, column: 9)
!172 = !DILocation(line: 62, column: 14, scope: !171, atomGroup: 2, atomRank: 1)
!173 = !DILocation(line: 65, column: 15, scope: !174, atomGroup: 4, atomRank: 2)
!174 = distinct !DILexicalBlock(scope: !140, file: !11, line: 65, column: 9)
!175 = !DILocation(line: 65, column: 15, scope: !174, atomGroup: 4, atomRank: 1)
!176 = !DILocation(line: 66, column: 23, scope: !177, atomGroup: 5, atomRank: 2)
!177 = distinct !DILexicalBlock(scope: !174, file: !11, line: 65, column: 21)
!178 = !DILocation(line: 66, column: 15, scope: !177)
!179 = !DILocation(line: 66, column: 21, scope: !177, atomGroup: 5, atomRank: 1)
!180 = !DILocation(line: 67, column: 5, scope: !177)
!181 = !DILocation(line: 0, scope: !63, inlinedAt: !182)
!182 = distinct !DILocation(line: 68, column: 12, scope: !140)
!183 = !DILocation(line: 25, column: 46, scope: !63, inlinedAt: !182)
!184 = !DILocation(line: 25, column: 46, scope: !63, inlinedAt: !182, atomGroup: 2, atomRank: 2)
!185 = !DILocation(line: 27, column: 17, scope: !63, inlinedAt: !182, atomGroup: 14, atomRank: 1)
!186 = !DILocation(line: 27, column: 5, scope: !63, inlinedAt: !182, atomGroup: 15, atomRank: 1)
!187 = !DILocation(line: 29, column: 22, scope: !74, inlinedAt: !182, atomGroup: 6, atomRank: 2)
!188 = !DILocation(line: 27, column: 17, scope: !63, inlinedAt: !182, atomGroup: 3, atomRank: 1)
!189 = !DILocation(line: 27, column: 5, scope: !63, inlinedAt: !182, atomGroup: 4, atomRank: 1)
!190 = distinct !{!190, !191, !192}
!191 = !DILocation(line: 27, column: 5, scope: !63, inlinedAt: !182)
!192 = !DILocation(line: 30, column: 5, scope: !63, inlinedAt: !182)
!193 = !DILocation(line: 70, column: 21, scope: !194, atomGroup: 8, atomRank: 1)
!194 = distinct !DILexicalBlock(scope: !195, file: !11, line: 69, column: 20)
!195 = distinct !DILexicalBlock(scope: !140, file: !11, line: 69, column: 9)
!196 = !DILocation(line: 71, column: 5, scope: !194)
!197 = !DILocation(line: 72, column: 20, scope: !198, atomGroup: 9, atomRank: 1)
!198 = distinct !DILexicalBlock(scope: !195, file: !11, line: 71, column: 12)
!199 = !DILocation(line: 74, column: 16, scope: !140, atomGroup: 10, atomRank: 1)
!200 = !DILocation(line: 75, column: 18, scope: !140)
!201 = !DILocation(line: 75, column: 18, scope: !140, atomGroup: 11, atomRank: 3)
!202 = !DILocation(line: 75, column: 12, scope: !140, atomGroup: 11, atomRank: 2)
!203 = !DILocation(line: 75, column: 5, scope: !140, atomGroup: 11, atomRank: 1)
!204 = !DILocation(line: 76, column: 1, scope: !140, atomGroup: 12, atomRank: 1)
!205 = distinct !DISubprogram(name: "Queue_Peek", scope: !11, file: !11, line: 79, type: !206, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !208, keyInstructions: true)
!206 = !DISubroutineType(types: !207)
!207 = !{!103, !23}
!208 = !{!209, !210, !211}
!209 = !DILocalVariable(name: "queue", arg: 1, scope: !205, file: !11, line: 79, type: !23)
!210 = !DILocalVariable(name: "node", scope: !205, file: !11, line: 80, type: !32)
!211 = !DILocalVariable(name: "value", scope: !205, file: !11, line: 81, type: !22)
!212 = !DILocation(line: 0, scope: !205)
!213 = !DILocation(line: 80, column: 46, scope: !205)
!214 = !DILocation(line: 80, column: 46, scope: !205, atomGroup: 1, atomRank: 2)
!215 = !DILocation(line: 83, column: 14, scope: !216, atomGroup: 3, atomRank: 2)
!216 = distinct !DILexicalBlock(scope: !205, file: !11, line: 83, column: 9)
!217 = !DILocation(line: 83, column: 14, scope: !216, atomGroup: 3, atomRank: 1)
!218 = !DILocation(line: 84, column: 23, scope: !219)
!219 = distinct !DILexicalBlock(scope: !216, file: !11, line: 83, column: 20)
!220 = !DILocation(line: 84, column: 23, scope: !219, atomGroup: 4, atomRank: 2)
!221 = !DILocation(line: 85, column: 5, scope: !219)
!222 = !DILocation(line: 86, column: 12, scope: !205, atomGroup: 6, atomRank: 2)
!223 = !DILocation(line: 86, column: 5, scope: !205, atomGroup: 6, atomRank: 1)
!224 = distinct !DISubprogram(name: "Queue_Pop", scope: !11, file: !11, line: 90, type: !206, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !225, keyInstructions: true)
!225 = !{!226, !227, !228}
!226 = !DILocalVariable(name: "queue", arg: 1, scope: !224, file: !11, line: 90, type: !23)
!227 = !DILocalVariable(name: "node", scope: !224, file: !11, line: 91, type: !32)
!228 = !DILocalVariable(name: "value", scope: !224, file: !11, line: 92, type: !22)
!229 = !DILocation(line: 0, scope: !224)
!230 = !DILocation(line: 91, column: 46, scope: !224)
!231 = !DILocation(line: 91, column: 46, scope: !224, atomGroup: 1, atomRank: 2)
!232 = !DILocation(line: 94, column: 14, scope: !233, atomGroup: 3, atomRank: 2)
!233 = distinct !DILexicalBlock(scope: !224, file: !11, line: 94, column: 9)
!234 = !DILocation(line: 94, column: 14, scope: !233, atomGroup: 3, atomRank: 1)
!235 = !DILocation(line: 95, column: 19, scope: !236)
!236 = distinct !DILexicalBlock(scope: !237, file: !11, line: 95, column: 13)
!237 = distinct !DILexicalBlock(scope: !233, file: !11, line: 94, column: 20)
!238 = !DILocation(line: 0, scope: !236)
!239 = !DILocation(line: 104, column: 23, scope: !237)
!240 = !DILocation(line: 104, column: 23, scope: !237, atomGroup: 11, atomRank: 2)
!241 = !DILocation(line: 105, column: 5, scope: !237)
!242 = !DILocation(line: 106, column: 12, scope: !224, atomGroup: 13, atomRank: 2)
!243 = !DILocation(line: 106, column: 5, scope: !224, atomGroup: 13, atomRank: 1)
!244 = distinct !DISubprogram(name: "Queue_Count", scope: !11, file: !11, line: 110, type: !245, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !247, keyInstructions: true)
!245 = !DISubroutineType(types: !246)
!246 = !{!28, !23}
!247 = !{!248, !249, !250, !251}
!248 = !DILocalVariable(name: "queue", arg: 1, scope: !244, file: !11, line: 110, type: !23)
!249 = !DILocalVariable(name: "count", scope: !244, file: !11, line: 111, type: !28)
!250 = !DILocalVariable(name: "node", scope: !244, file: !11, line: 112, type: !32)
!251 = !DILocalVariable(name: "next", scope: !244, file: !11, line: 113, type: !32)
!252 = !DILocation(line: 0, scope: !244)
!253 = !DILocation(line: 112, column: 46, scope: !244)
!254 = !DILocation(line: 112, column: 46, scope: !244, atomGroup: 2, atomRank: 2)
!255 = !DILocation(line: 115, column: 14, scope: !256, atomGroup: 3, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !244, file: !11, line: 115, column: 9)
!257 = !DILocation(line: 115, column: 14, scope: !256, atomGroup: 3, atomRank: 1)
!258 = !DILocation(line: 117, column: 26, scope: !259, atomGroup: 4, atomRank: 2)
!259 = distinct !DILexicalBlock(scope: !260, file: !11, line: 116, column: 12)
!260 = distinct !DILexicalBlock(scope: !256, file: !11, line: 115, column: 20)
!261 = !DILocation(line: 118, column: 18, scope: !259, atomGroup: 5, atomRank: 2)
!262 = !DILocation(line: 120, column: 23, scope: !260, atomGroup: 7, atomRank: 1)
!263 = !DILocation(line: 120, column: 9, scope: !259, atomGroup: 8, atomRank: 1)
!264 = distinct !{!264, !265, !266}
!265 = !DILocation(line: 116, column: 9, scope: !260)
!266 = !DILocation(line: 120, column: 27, scope: !260)
!267 = !DILocation(line: 122, column: 5, scope: !244, atomGroup: 10, atomRank: 1)
