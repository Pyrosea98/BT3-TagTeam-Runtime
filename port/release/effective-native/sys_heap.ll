; ModuleID = '/src/src/sys/heap.c'
source_filename = "/src/src/sys/heap.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHeapStart = external local_unnamed_addr global [2 x i32], align 4
@gHeapEnd = external local_unnamed_addr global [2 x i32], align 4
@D_3BE71C = external global [0 x i8], align 1
@gHeapSize = external local_unnamed_addr global [2 x i32], align 4
@gHeapDebugValue = external local_unnamed_addr global i32, align 4
@gHeapDebugFlag = external local_unnamed_addr global i8, align 1
@gHeapDebugUnused = external local_unnamed_addr global i32, align 4
@gHeapUnk70 = external local_unnamed_addr global [2 x i32], align 4
@gHeapUnk78 = external local_unnamed_addr global [2 x i32], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Heap_BlockData(ptr noundef %0) local_unnamed_addr #0 !dbg !34 {
    #dbg_value(ptr %0, !40, !DIExpression(), !41)
  %2 = ptrtoint ptr %0 to i64, !dbg !42
  %3 = trunc i64 %2 to i32, !dbg !43
  %4 = add i32 %3, 32, !dbg !43
  ret i32 %4, !dbg !44
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Heap_InitFreeBlock(ptr noundef writeonly captures(none) initializes((0, 28)) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !45 {
    #dbg_value(ptr %0, !49, !DIExpression(), !51)
    #dbg_value(i32 %1, !50, !DIExpression(), !51)
  store i32 1397244500, ptr %0, align 4, !dbg !52
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !53
  store i32 32, ptr %3, align 4, !dbg !54
  %4 = add nsw i32 %1, -32, !dbg !55
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !56
  store i32 %4, ptr %5, align 4, !dbg !57
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !58
  store i32 0, ptr %6, align 4, !dbg !59
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !60
  store i32 0, ptr %7, align 4, !dbg !61
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !62
  store i32 %1, ptr %8, align 4, !dbg !63
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !64
  store i32 0, ptr %9, align 4, !dbg !65
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !66
  %11 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %1, !dbg !66
  %12 = getelementptr inbounds i8, ptr addrspace(271) %11, i32 -4, !dbg !66
  store i32 %1, ptr addrspace(271) %12, align 4, !dbg !67
  ret void, !dbg !68
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Heap_InitUsedBlock(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !69 {
    #dbg_value(ptr %0, !73, !DIExpression(), !79)
    #dbg_value(i32 %1, !74, !DIExpression(), !79)
    #dbg_value(i32 %2, !75, !DIExpression(), !79)
    #dbg_value(i32 %3, !76, !DIExpression(), !79)
    #dbg_value(i32 %4, !77, !DIExpression(), !79)
    #dbg_value(ptr %0, !40, !DIExpression(), !80)
  %6 = ptrtoint ptr %0 to i64, !dbg !82
  %7 = trunc i64 %6 to i32, !dbg !83
  %8 = add i32 %7, 32, !dbg !83
    #dbg_value(i32 %8, !78, !DIExpression(), !79)
  store i32 1397244500, ptr %0, align 4, !dbg !84
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !85
  store i32 1, ptr %9, align 4, !dbg !86
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !87
  store i32 %4, ptr %10, align 4, !dbg !88
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !89
  store i32 %3, ptr %11, align 4, !dbg !90
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !91
  store i32 %1, ptr %12, align 4, !dbg !92
  %13 = urem i32 %8, %3, !dbg !93
  %14 = sub i32 %3, %13, !dbg !94
  %15 = urem i32 %14, %3, !dbg !95
  %16 = add i32 %15, %8, !dbg !96
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !97
  store i32 %16, ptr %17, align 4, !dbg !98
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !99
  store i32 %2, ptr %18, align 4, !dbg !100
  %19 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !101
  %20 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %1, !dbg !101
  %21 = getelementptr inbounds i8, ptr addrspace(271) %20, i32 -4, !dbg !101
  store i32 %1, ptr addrspace(271) %21, align 4, !dbg !102
  ret void, !dbg !103
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_PrevBlock(ptr noundef readonly captures(address, ret: address, provenance) %0) local_unnamed_addr #2 !dbg !104 {
    #dbg_value(ptr %0, !108, !DIExpression(), !110)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !110)
  %2 = icmp eq ptr %0, null, !dbg !111
  br i1 %2, label %17, label %3, !dbg !113

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !114
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !114
  %6 = icmp eq ptr %0, %5, !dbg !117
  br i1 %6, label %17, label %7, !dbg !118

7:                                                ; preds = %3
  %8 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !119
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !119
  %10 = icmp eq ptr %0, %9, !dbg !120
  br i1 %10, label %17, label %11, !dbg !121

11:                                               ; preds = %7
  %12 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !122
  %13 = getelementptr inbounds i8, ptr addrspace(271) %12, i32 -4, !dbg !124
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !124
  %15 = sub i32 0, %14, !dbg !125
  %16 = getelementptr inbounds i8, ptr addrspace(271) %12, i32 %15, !dbg !126
    #dbg_value(ptr addrspace(271) %16, !109, !DIExpression(), !110)
  br label %17, !dbg !127

17:                                               ; preds = %3, %7, %11, %1
  %18 = phi ptr addrspace(271) [ %16, %11 ], [ null, %7 ], [ null, %3 ], [ null, %1 ], !dbg !110
    #dbg_value(ptr addrspace(271) %18, !109, !DIExpression(), !110)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !128
  ret ptr %19, !dbg !129
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_NextBlock(ptr noundef readonly captures(address, ret: address, provenance) %0) local_unnamed_addr #2 !dbg !130 {
    #dbg_value(ptr %0, !132, !DIExpression(), !134)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !134)
  %2 = icmp eq ptr %0, null, !dbg !135
  br i1 %2, label %17, label %3, !dbg !137

3:                                                ; preds = %1
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !138
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !140
  %6 = load i32, ptr %5, align 4, !dbg !140
  %7 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %6, !dbg !141
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !142
    #dbg_value(ptr %8, !132, !DIExpression(), !134)
  %9 = load ptr addrspace(271), ptr @gHeapEnd, align 4, !dbg !143
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !143
  %11 = icmp eq ptr %8, %10, !dbg !145
  br i1 %11, label %17, label %12, !dbg !146

12:                                               ; preds = %3
  %13 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4, !dbg !147
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !147
  %15 = icmp eq ptr %8, %14, !dbg !148
  %16 = select i1 %15, ptr addrspace(271) null, ptr addrspace(271) %7, !dbg !149
  br label %17, !dbg !149

17:                                               ; preds = %12, %3, %1
  %18 = phi ptr addrspace(271) [ null, %1 ], [ %16, %12 ], [ null, %3 ], !dbg !134
    #dbg_value(ptr addrspace(271) %18, !133, !DIExpression(), !134)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !150
  ret ptr %19, !dbg !151
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Heap_Create() local_unnamed_addr #3 !dbg !152 {
    #dbg_value(i32 sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), !156, !DIExpression(), !158)
  %1 = tail call i32 @Mem_Align4Pad(i32 noundef sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32))) #10, !dbg !159
  %2 = add nsw i32 %1, sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), !dbg !160
    #dbg_value(i32 %2, !156, !DIExpression(), !158)
  %3 = tail call ptr @Port_Malloc(i32 noundef %2) #10, !dbg !161
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !162
    #dbg_value(ptr addrspace(271) %4, !157, !DIExpression(), !158)
  store i32 %2, ptr @gHeapSize, align 4, !dbg !163
  %5 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %2, !dbg !164
  store ptr addrspace(271) %5, ptr @gHeapEnd, align 4, !dbg !165
  store ptr addrspace(271) %4, ptr @gHeapStart, align 4, !dbg !166
    #dbg_value(ptr %3, !49, !DIExpression(), !167)
    #dbg_value(i32 %2, !50, !DIExpression(), !167)
  store i32 1397244500, ptr %3, align 4, !dbg !169
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !170
  store i32 32, ptr %6, align 4, !dbg !171
  %7 = add i32 %1, add (i32 sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), i32 -32), !dbg !172
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !173
  store i32 %7, ptr %8, align 4, !dbg !174
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !175
  store i32 0, ptr %9, align 4, !dbg !176
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !177
  store i32 0, ptr %10, align 4, !dbg !178
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !179
  store i32 %2, ptr %11, align 4, !dbg !180
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !181
  store i32 0, ptr %12, align 4, !dbg !182
  %13 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 -4, !dbg !183
  store i32 %2, ptr addrspace(271) %13, align 4, !dbg !184
  ret void, !dbg !185
}

; Function Attrs: noimplicitfloat
declare !dbg !186 dso_local i32 @Mem_Align4Pad(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !189 dso_local ptr @Port_Malloc(i32 noundef) local_unnamed_addr #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_FindBlock(i32 noundef %0) local_unnamed_addr #5 !dbg !193 {
    #dbg_value(i32 %0, !197, !DIExpression(), !201)
    #dbg_value(ptr addrspace(271) null, !198, !DIExpression(), !201)
    #dbg_value(i32 0, !200, !DIExpression(), !201)
  %2 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %3 = addrspacecast ptr addrspace(271) %2 to ptr
  %4 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %5 = addrspacecast ptr addrspace(271) %4 to ptr
    #dbg_value(i64 0, !200, !DIExpression(), !201)
  %6 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !202
    #dbg_value(ptr addrspace(271) %6, !199, !DIExpression(), !201)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !205
  br i1 %7, label %30, label %8, !dbg !207

8:                                                ; preds = %1, %20
  %9 = phi ptr addrspace(271) [ %23, %20 ], [ %6, %1 ]
    #dbg_value(ptr addrspace(271) %9, !199, !DIExpression(), !201)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !208
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !208
  %12 = icmp eq i32 %11, 1, !dbg !211
  br i1 %12, label %13, label %17, !dbg !212

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !213
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !213
  %16 = icmp eq i32 %15, %0, !dbg !214
  br i1 %16, label %30, label %17, !dbg !215

17:                                               ; preds = %8, %13
  %18 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !216
    #dbg_value(ptr %18, !132, !DIExpression(), !217)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !217)
  %19 = icmp eq ptr %18, null, !dbg !219
  br i1 %19, label %30, label %20, !dbg !220

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !221
  %22 = load i32, ptr %21, align 4, !dbg !221
  %23 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 %22, !dbg !222
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !223
    #dbg_value(ptr %24, !132, !DIExpression(), !217)
  %25 = icmp eq ptr %24, %3, !dbg !224
  %26 = icmp eq ptr %24, %5
  %27 = select i1 %25, i1 true, i1 %26, !dbg !225
    #dbg_value(ptr addrspace(271) %23, !133, !DIExpression(), !217)
    #dbg_value(ptr addrspace(271) %23, !199, !DIExpression(), !201)
  %28 = icmp eq ptr addrspace(271) %23, null
  %29 = or i1 %27, %28, !dbg !225
  br i1 %29, label %30, label %8, !dbg !225, !llvm.loop !226

30:                                               ; preds = %20, %17, %13, %1
  %31 = phi ptr addrspace(271) [ null, %1 ], [ %9, %13 ], [ null, %20 ], [ null, %17 ], !dbg !201
    #dbg_value(ptr addrspace(271) %31, !198, !DIExpression(), !201)
    #dbg_value(i64 1, !200, !DIExpression(), !201)
  %32 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !229
    #dbg_value(ptr addrspace(271) %32, !199, !DIExpression(), !201)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !230
  br i1 %33, label %56, label %34, !dbg !231

34:                                               ; preds = %30, %46
  %35 = phi ptr addrspace(271) [ %49, %46 ], [ %32, %30 ]
    #dbg_value(ptr addrspace(271) %35, !199, !DIExpression(), !201)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !208
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !208
  %38 = icmp eq i32 %37, 1, !dbg !232
  br i1 %38, label %39, label %43, !dbg !233

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 20, !dbg !213
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !213
  %42 = icmp eq i32 %41, %0, !dbg !234
  br i1 %42, label %56, label %43, !dbg !235

43:                                               ; preds = %39, %34
  %44 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !216
    #dbg_value(ptr %44, !132, !DIExpression(), !217)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !217)
  %45 = icmp eq ptr %44, null, !dbg !236
  br i1 %45, label %56, label %46, !dbg !237

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %44, i64 16, !dbg !221
  %48 = load i32, ptr %47, align 4, !dbg !221
  %49 = getelementptr inbounds i8, ptr addrspace(271) %35, i32 %48, !dbg !238
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !239
    #dbg_value(ptr %50, !132, !DIExpression(), !217)
  %51 = icmp eq ptr %50, %3, !dbg !240
  %52 = icmp eq ptr %50, %5
  %53 = select i1 %51, i1 true, i1 %52, !dbg !241
    #dbg_value(ptr addrspace(271) %49, !133, !DIExpression(), !217)
    #dbg_value(ptr addrspace(271) %49, !199, !DIExpression(), !201)
  %54 = icmp eq ptr addrspace(271) %49, null
  %55 = or i1 %53, %54, !dbg !241
  br i1 %55, label %56, label %34, !dbg !241, !llvm.loop !226

56:                                               ; preds = %46, %43, %39, %30
  %57 = phi ptr addrspace(271) [ %31, %30 ], [ %35, %39 ], [ %31, %46 ], [ %31, %43 ], !dbg !201
    #dbg_value(ptr addrspace(271) %57, !198, !DIExpression(), !201)
    #dbg_value(i64 2, !200, !DIExpression(), !201)
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !242
  ret ptr %58, !dbg !243
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_SearchFromHead(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !244 {
    #dbg_value(i32 %0, !248, !DIExpression(), !252)
    #dbg_value(i32 %1, !249, !DIExpression(), !252)
    #dbg_value(ptr addrspace(271) null, !250, !DIExpression(), !252)
  %3 = icmp eq i32 %1, 2, !dbg !253
  br i1 %3, label %4, label %11, !dbg !255

4:                                                ; preds = %2
    #dbg_value(i32 0, !251, !DIExpression(), !252)
    #dbg_value(ptr addrspace(271) null, !250, !DIExpression(), !252)
  %5 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %6 = addrspacecast ptr addrspace(271) %5 to ptr
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
    #dbg_value(i64 0, !251, !DIExpression(), !252)
    #dbg_value(i64 0, !256, !DIExpression(), !262)
    #dbg_value(i32 %0, !259, !DIExpression(), !262)
    #dbg_value(ptr addrspace(271) null, !260, !DIExpression(), !262)
  %9 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !267
    #dbg_value(ptr addrspace(271) %9, !261, !DIExpression(), !262)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !268
  br i1 %10, label %65, label %43, !dbg !270

11:                                               ; preds = %2
    #dbg_value(i32 %1, !256, !DIExpression(), !271)
    #dbg_value(i32 %0, !259, !DIExpression(), !271)
    #dbg_value(ptr addrspace(271) null, !260, !DIExpression(), !271)
  %12 = sext i32 %1 to i64, !dbg !274
  %13 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %12, !dbg !274
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !275
    #dbg_value(ptr addrspace(271) %14, !261, !DIExpression(), !271)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !276
  br i1 %15, label %90, label %16, !dbg !277

16:                                               ; preds = %11
  %17 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %18 = addrspacecast ptr addrspace(271) %17 to ptr
  %19 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %20 = addrspacecast ptr addrspace(271) %19 to ptr
  br label %21, !dbg !277

21:                                               ; preds = %33, %16
  %22 = phi ptr addrspace(271) [ %14, %16 ], [ %36, %33 ]
    #dbg_value(ptr addrspace(271) %22, !261, !DIExpression(), !271)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !278
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !278
  %25 = icmp eq i32 %24, 0, !dbg !281
  br i1 %25, label %26, label %30, !dbg !282

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !283
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !283
  %29 = icmp slt i32 %28, %0, !dbg !284
  br i1 %29, label %30, label %90, !dbg !285

30:                                               ; preds = %26, %21
  %31 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !286
    #dbg_value(ptr %31, !132, !DIExpression(), !287)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !287)
  %32 = icmp eq ptr %31, null, !dbg !289
  br i1 %32, label %90, label %33, !dbg !290

33:                                               ; preds = %30
  %34 = getelementptr inbounds nuw i8, ptr %31, i64 16, !dbg !291
  %35 = load i32, ptr %34, align 4, !dbg !291
  %36 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %35, !dbg !292
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !293
    #dbg_value(ptr %37, !132, !DIExpression(), !287)
  %38 = icmp eq ptr %37, %18, !dbg !294
  %39 = icmp eq ptr %37, %20
  %40 = select i1 %38, i1 true, i1 %39, !dbg !295
    #dbg_value(ptr addrspace(271) %36, !133, !DIExpression(), !287)
    #dbg_value(ptr addrspace(271) %36, !261, !DIExpression(), !271)
  %41 = icmp eq ptr addrspace(271) %36, null
  %42 = or i1 %41, %40, !dbg !295
  br i1 %42, label %90, label %21, !dbg !295, !llvm.loop !296

43:                                               ; preds = %4, %55
  %44 = phi ptr addrspace(271) [ %58, %55 ], [ %9, %4 ]
    #dbg_value(ptr addrspace(271) %44, !261, !DIExpression(), !262)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !299
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !299
  %47 = icmp eq i32 %46, 0, !dbg !300
  br i1 %47, label %48, label %52, !dbg !301

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !302
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !302
  %51 = icmp slt i32 %50, %0, !dbg !303
  br i1 %51, label %52, label %90, !dbg !304

52:                                               ; preds = %48, %43
  %53 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !305
    #dbg_value(ptr %53, !132, !DIExpression(), !306)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !306)
  %54 = icmp eq ptr %53, null, !dbg !308
  br i1 %54, label %65, label %55, !dbg !309

55:                                               ; preds = %52
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 16, !dbg !310
  %57 = load i32, ptr %56, align 4, !dbg !310
  %58 = getelementptr inbounds i8, ptr addrspace(271) %44, i32 %57, !dbg !311
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !312
    #dbg_value(ptr %59, !132, !DIExpression(), !306)
  %60 = icmp eq ptr %59, %6, !dbg !313
  %61 = icmp eq ptr %59, %8
  %62 = select i1 %60, i1 true, i1 %61, !dbg !314
    #dbg_value(ptr addrspace(271) %58, !133, !DIExpression(), !306)
    #dbg_value(ptr addrspace(271) %58, !261, !DIExpression(), !262)
  %63 = icmp eq ptr addrspace(271) %58, null
  %64 = or i1 %63, %62, !dbg !314
  br i1 %64, label %65, label %43, !dbg !314, !llvm.loop !315

65:                                               ; preds = %55, %52, %4
    #dbg_value(ptr addrspace(271) null, !260, !DIExpression(), !262)
    #dbg_value(ptr addrspace(271) null, !250, !DIExpression(), !252)
    #dbg_value(i64 1, !251, !DIExpression(), !252)
    #dbg_value(i64 1, !256, !DIExpression(), !262)
    #dbg_value(i32 %0, !259, !DIExpression(), !262)
  %66 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !318
    #dbg_value(ptr addrspace(271) %66, !261, !DIExpression(), !262)
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !319
  br i1 %67, label %90, label %68, !dbg !320

68:                                               ; preds = %65, %80
  %69 = phi ptr addrspace(271) [ %83, %80 ], [ %66, %65 ]
    #dbg_value(ptr addrspace(271) %69, !261, !DIExpression(), !262)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !299
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !299
  %72 = icmp eq i32 %71, 0, !dbg !321
  br i1 %72, label %73, label %77, !dbg !322

73:                                               ; preds = %68
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !302
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !302
  %76 = icmp slt i32 %75, %0, !dbg !323
  br i1 %76, label %77, label %90, !dbg !324

77:                                               ; preds = %73, %68
  %78 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !305
    #dbg_value(ptr %78, !132, !DIExpression(), !306)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !306)
  %79 = icmp eq ptr %78, null, !dbg !325
  br i1 %79, label %90, label %80, !dbg !326

80:                                               ; preds = %77
  %81 = getelementptr inbounds nuw i8, ptr %78, i64 16, !dbg !310
  %82 = load i32, ptr %81, align 4, !dbg !310
  %83 = getelementptr inbounds i8, ptr addrspace(271) %69, i32 %82, !dbg !327
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !328
    #dbg_value(ptr %84, !132, !DIExpression(), !306)
  %85 = icmp eq ptr %84, %6, !dbg !329
  %86 = icmp eq ptr %84, %8
  %87 = select i1 %85, i1 true, i1 %86, !dbg !330
    #dbg_value(ptr addrspace(271) %83, !133, !DIExpression(), !306)
    #dbg_value(ptr addrspace(271) %83, !261, !DIExpression(), !262)
  %88 = icmp eq ptr addrspace(271) %83, null
  %89 = or i1 %88, %87, !dbg !330
  br i1 %89, label %90, label %68, !dbg !330, !llvm.loop !315

90:                                               ; preds = %33, %30, %26, %48, %73, %80, %77, %65, %11
  %91 = phi ptr addrspace(271) [ null, %65 ], [ %69, %73 ], [ null, %11 ], [ %44, %48 ], [ null, %80 ], [ null, %77 ], [ null, %30 ], [ null, %33 ], [ %22, %26 ], !dbg !252
    #dbg_value(ptr addrspace(271) %91, !250, !DIExpression(), !252)
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !331
  ret ptr %92, !dbg !332
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_FindFreeFromHead(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !257 {
    #dbg_value(i32 %0, !256, !DIExpression(), !333)
    #dbg_value(i32 %1, !259, !DIExpression(), !333)
    #dbg_value(ptr addrspace(271) null, !260, !DIExpression(), !333)
  %3 = sext i32 %0 to i64, !dbg !334
  %4 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %3, !dbg !334
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !335
    #dbg_value(ptr addrspace(271) %5, !261, !DIExpression(), !333)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !336
  br i1 %6, label %34, label %7, !dbg !337

7:                                                ; preds = %2
  %8 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %9 = addrspacecast ptr addrspace(271) %8 to ptr
  %10 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  br label %12, !dbg !337

12:                                               ; preds = %24, %7
  %13 = phi ptr addrspace(271) [ %5, %7 ], [ %27, %24 ]
    #dbg_value(ptr addrspace(271) %13, !261, !DIExpression(), !333)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !338
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !338
  %16 = icmp eq i32 %15, 0, !dbg !339
  br i1 %16, label %17, label %21, !dbg !340

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !341
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !341
  %20 = icmp slt i32 %19, %1, !dbg !342
  br i1 %20, label %21, label %34, !dbg !343

21:                                               ; preds = %12, %17
  %22 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !344
    #dbg_value(ptr %22, !132, !DIExpression(), !345)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !345)
  %23 = icmp eq ptr %22, null, !dbg !347
  br i1 %23, label %34, label %24, !dbg !348

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %22, i64 16, !dbg !349
  %26 = load i32, ptr %25, align 4, !dbg !349
  %27 = getelementptr inbounds i8, ptr addrspace(271) %13, i32 %26, !dbg !350
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !351
    #dbg_value(ptr %28, !132, !DIExpression(), !345)
  %29 = icmp eq ptr %28, %9, !dbg !352
  %30 = icmp eq ptr %28, %11
  %31 = select i1 %29, i1 true, i1 %30, !dbg !353
    #dbg_value(ptr addrspace(271) %27, !133, !DIExpression(), !345)
    #dbg_value(ptr addrspace(271) %27, !261, !DIExpression(), !333)
  %32 = icmp eq ptr addrspace(271) %27, null
  %33 = or i1 %31, %32, !dbg !353
  br i1 %33, label %34, label %12, !dbg !353, !llvm.loop !354

34:                                               ; preds = %24, %21, %17, %2
  %35 = phi ptr addrspace(271) [ null, %2 ], [ %13, %17 ], [ null, %24 ], [ null, %21 ], !dbg !357
    #dbg_value(ptr addrspace(271) %35, !260, !DIExpression(), !333)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !358
  ret ptr %36, !dbg !359
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_SearchFromTail(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !360 {
    #dbg_value(i32 %0, !362, !DIExpression(), !366)
    #dbg_value(i32 %1, !363, !DIExpression(), !366)
    #dbg_value(ptr addrspace(271) null, !364, !DIExpression(), !366)
  %3 = icmp eq i32 %1, 2, !dbg !367
  br i1 %3, label %4, label %16, !dbg !369

4:                                                ; preds = %2
    #dbg_value(i32 1, !365, !DIExpression(), !366)
    #dbg_value(ptr addrspace(271) null, !364, !DIExpression(), !366)
  %5 = load ptr addrspace(271), ptr @gHeapStart, align 4
  %6 = addrspacecast ptr addrspace(271) %5 to ptr
  %7 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
    #dbg_value(i64 1, !365, !DIExpression(), !366)
    #dbg_value(i64 1, !370, !DIExpression(), !376)
    #dbg_value(i32 %0, !373, !DIExpression(), !376)
    #dbg_value(ptr addrspace(271) null, !374, !DIExpression(), !376)
  %9 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4, !dbg !381
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !381
    #dbg_value(ptr %10, !108, !DIExpression(), !382)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !382)
  %11 = icmp eq ptr %10, null, !dbg !384
  %12 = icmp eq ptr %10, %6
  %13 = select i1 %11, i1 true, i1 %12, !dbg !385
  %14 = icmp eq ptr %10, %8
  %15 = select i1 %13, i1 true, i1 %14, !dbg !385
  br i1 %15, label %86, label %58, !dbg !385

16:                                               ; preds = %2
    #dbg_value(i32 %1, !370, !DIExpression(), !386)
    #dbg_value(i32 %0, !373, !DIExpression(), !386)
    #dbg_value(ptr addrspace(271) null, !374, !DIExpression(), !386)
  %17 = sext i32 %1 to i64, !dbg !389
  %18 = getelementptr inbounds ptr addrspace(271), ptr @gHeapEnd, i64 %17, !dbg !389
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !389
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !389
    #dbg_value(ptr %20, !108, !DIExpression(), !390)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !390)
  %21 = icmp eq ptr %20, null, !dbg !392
  br i1 %21, label %122, label %22, !dbg !393

22:                                               ; preds = %16
  %23 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !394
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !394
  %25 = icmp eq ptr %20, %24, !dbg !395
  br i1 %25, label %122, label %26, !dbg !396

26:                                               ; preds = %22
  %27 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !397
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !397
  %29 = icmp eq ptr %20, %28, !dbg !398
  br i1 %29, label %122, label %30, !dbg !399

30:                                               ; preds = %26
  %31 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 -4, !dbg !400
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !400
  %33 = sub i32 0, %32, !dbg !401
  %34 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %33, !dbg !402
    #dbg_value(ptr addrspace(271) %34, !109, !DIExpression(), !390)
    #dbg_value(ptr addrspace(271) poison, !375, !DIExpression(), !386)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !403
  br i1 %35, label %122, label %36, !dbg !405

36:                                               ; preds = %30, %52
  %37 = phi ptr addrspace(271) [ %56, %52 ], [ %34, %30 ]
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !406
    #dbg_value(ptr addrspace(271) %37, !375, !DIExpression(), !386)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !408
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !408
  %41 = icmp eq i32 %40, 0, !dbg !411
  br i1 %41, label %42, label %46, !dbg !412

42:                                               ; preds = %36
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !413
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !413
  %45 = icmp slt i32 %44, %0, !dbg !414
  br i1 %45, label %46, label %122, !dbg !415

46:                                               ; preds = %42, %36
    #dbg_value(ptr %38, !108, !DIExpression(), !416)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !416)
  %47 = icmp eq ptr %38, null, !dbg !418
  %48 = icmp eq ptr %38, %24
  %49 = or i1 %47, %48, !dbg !419
  %50 = icmp eq ptr %38, %28
  %51 = or i1 %50, %49, !dbg !419
  br i1 %51, label %122, label %52, !dbg !419

52:                                               ; preds = %46
  %53 = getelementptr inbounds i8, ptr addrspace(271) %37, i32 -4, !dbg !420
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !420
  %55 = sub i32 0, %54, !dbg !421
  %56 = getelementptr inbounds i8, ptr addrspace(271) %37, i32 %55, !dbg !422
    #dbg_value(ptr addrspace(271) %56, !109, !DIExpression(), !416)
    #dbg_value(ptr addrspace(271) %56, !375, !DIExpression(), !386)
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !423
  br i1 %57, label %122, label %36, !dbg !424, !llvm.loop !425

58:                                               ; preds = %4
  %59 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 -4, !dbg !428
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !428
  %61 = sub i32 0, %60, !dbg !429
  %62 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 %61, !dbg !430
    #dbg_value(ptr addrspace(271) %62, !109, !DIExpression(), !382)
    #dbg_value(ptr addrspace(271) poison, !375, !DIExpression(), !376)
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !431
  br i1 %63, label %86, label %64, !dbg !432

64:                                               ; preds = %58, %80
  %65 = phi ptr addrspace(271) [ %84, %80 ], [ %62, %58 ]
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !433
    #dbg_value(ptr addrspace(271) %65, !375, !DIExpression(), !376)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !435
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !435
  %69 = icmp eq i32 %68, 0, !dbg !436
  br i1 %69, label %70, label %74, !dbg !437

70:                                               ; preds = %64
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !438
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !438
  %73 = icmp slt i32 %72, %0, !dbg !439
  br i1 %73, label %74, label %122, !dbg !440

74:                                               ; preds = %70, %64
    #dbg_value(ptr %66, !108, !DIExpression(), !441)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !441)
  %75 = icmp eq ptr %66, null, !dbg !443
  %76 = icmp eq ptr %66, %6
  %77 = or i1 %75, %76, !dbg !444
  %78 = icmp eq ptr %66, %8
  %79 = or i1 %78, %77, !dbg !444
  br i1 %79, label %86, label %80, !dbg !444

80:                                               ; preds = %74
  %81 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 -4, !dbg !445
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !445
  %83 = sub i32 0, %82, !dbg !446
  %84 = getelementptr inbounds i8, ptr addrspace(271) %65, i32 %83, !dbg !447
    #dbg_value(ptr addrspace(271) %84, !109, !DIExpression(), !441)
    #dbg_value(ptr addrspace(271) %84, !375, !DIExpression(), !376)
  %85 = icmp eq ptr addrspace(271) %84, null, !dbg !448
  br i1 %85, label %86, label %64, !dbg !449, !llvm.loop !450

86:                                               ; preds = %74, %80, %58, %4
    #dbg_value(ptr addrspace(271) null, !374, !DIExpression(), !376)
    #dbg_value(ptr addrspace(271) null, !364, !DIExpression(), !366)
    #dbg_value(i64 0, !365, !DIExpression(), !366)
    #dbg_value(i64 0, !370, !DIExpression(), !376)
    #dbg_value(i32 %0, !373, !DIExpression(), !376)
  %87 = load ptr addrspace(271), ptr @gHeapEnd, align 4, !dbg !381
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !381
    #dbg_value(ptr %88, !108, !DIExpression(), !382)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !382)
  %89 = icmp eq ptr %88, null, !dbg !453
  %90 = icmp eq ptr %88, %6
  %91 = select i1 %89, i1 true, i1 %90, !dbg !454
  %92 = icmp eq ptr %88, %8
  %93 = select i1 %91, i1 true, i1 %92, !dbg !454
  br i1 %93, label %122, label %94, !dbg !454

94:                                               ; preds = %86
  %95 = getelementptr inbounds i8, ptr addrspace(271) %87, i32 -4, !dbg !428
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !428
  %97 = sub i32 0, %96, !dbg !429
  %98 = getelementptr inbounds i8, ptr addrspace(271) %87, i32 %97, !dbg !455
    #dbg_value(ptr addrspace(271) %98, !109, !DIExpression(), !382)
    #dbg_value(ptr addrspace(271) poison, !375, !DIExpression(), !376)
  %99 = icmp eq ptr addrspace(271) %98, null, !dbg !456
  br i1 %99, label %122, label %100, !dbg !457

100:                                              ; preds = %94, %116
  %101 = phi ptr addrspace(271) [ %120, %116 ], [ %98, %94 ]
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !458
    #dbg_value(ptr addrspace(271) %101, !375, !DIExpression(), !376)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 4, !dbg !435
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !435
  %105 = icmp eq i32 %104, 0, !dbg !459
  br i1 %105, label %106, label %110, !dbg !460

106:                                              ; preds = %100
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !438
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !438
  %109 = icmp slt i32 %108, %0, !dbg !461
  br i1 %109, label %110, label %122, !dbg !462

110:                                              ; preds = %106, %100
    #dbg_value(ptr %102, !108, !DIExpression(), !441)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !441)
  %111 = icmp eq ptr %102, null, !dbg !463
  %112 = icmp eq ptr %102, %6
  %113 = or i1 %111, %112, !dbg !464
  %114 = icmp eq ptr %102, %8
  %115 = or i1 %114, %113, !dbg !464
  br i1 %115, label %122, label %116, !dbg !464

116:                                              ; preds = %110
  %117 = getelementptr inbounds i8, ptr addrspace(271) %101, i32 -4, !dbg !445
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !445
  %119 = sub i32 0, %118, !dbg !446
  %120 = getelementptr inbounds i8, ptr addrspace(271) %101, i32 %119, !dbg !465
    #dbg_value(ptr addrspace(271) %120, !109, !DIExpression(), !441)
    #dbg_value(ptr addrspace(271) %120, !375, !DIExpression(), !376)
  %121 = icmp eq ptr addrspace(271) %120, null, !dbg !466
  br i1 %121, label %122, label %100, !dbg !467, !llvm.loop !450

122:                                              ; preds = %52, %46, %42, %70, %106, %116, %110, %86, %94, %30, %26, %22, %16
  %123 = phi ptr addrspace(271) [ null, %86 ], [ null, %94 ], [ null, %30 ], [ null, %16 ], [ null, %26 ], [ null, %22 ], [ %65, %70 ], [ %101, %106 ], [ null, %116 ], [ null, %110 ], [ null, %52 ], [ %37, %42 ], [ null, %46 ], !dbg !366
    #dbg_value(ptr addrspace(271) %123, !364, !DIExpression(), !366)
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !468
  ret ptr %124, !dbg !469
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_FindFreeFromTail(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !371 {
    #dbg_value(i32 %0, !370, !DIExpression(), !470)
    #dbg_value(i32 %1, !373, !DIExpression(), !470)
    #dbg_value(ptr addrspace(271) null, !374, !DIExpression(), !470)
  %3 = sext i32 %0 to i64, !dbg !471
  %4 = getelementptr inbounds ptr addrspace(271), ptr @gHeapEnd, i64 %3, !dbg !471
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !471
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !471
    #dbg_value(ptr %6, !108, !DIExpression(), !472)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !472)
  %7 = icmp eq ptr %6, null, !dbg !474
  br i1 %7, label %49, label %8, !dbg !475

8:                                                ; preds = %2
  %9 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !476
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !476
  %11 = icmp eq ptr %6, %10, !dbg !477
  br i1 %11, label %49, label %12, !dbg !478

12:                                               ; preds = %8
  %13 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !479
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !479
  %15 = icmp eq ptr %6, %14, !dbg !480
  br i1 %15, label %49, label %16, !dbg !481

16:                                               ; preds = %12
  %17 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 -4, !dbg !482
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !482
  %19 = sub i32 0, %18, !dbg !483
  %20 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 %19, !dbg !484
    #dbg_value(ptr addrspace(271) %20, !109, !DIExpression(), !472)
    #dbg_value(ptr addrspace(271) poison, !375, !DIExpression(), !470)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !485
  br i1 %21, label %49, label %22, !dbg !486

22:                                               ; preds = %16
  %23 = load ptr addrspace(271), ptr @gHeapStart, align 4
  %24 = addrspacecast ptr addrspace(271) %23 to ptr
  %25 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4
  %26 = addrspacecast ptr addrspace(271) %25 to ptr
  br label %27, !dbg !486

27:                                               ; preds = %22, %43
  %28 = phi ptr addrspace(271) [ %20, %22 ], [ %47, %43 ]
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !487
    #dbg_value(ptr addrspace(271) %28, !375, !DIExpression(), !470)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !489
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !489
  %32 = icmp eq i32 %31, 0, !dbg !490
  br i1 %32, label %33, label %37, !dbg !491

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !492
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !492
  %36 = icmp slt i32 %35, %1, !dbg !493
  br i1 %36, label %37, label %49, !dbg !494

37:                                               ; preds = %27, %33
    #dbg_value(ptr %29, !108, !DIExpression(), !495)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !495)
  %38 = icmp eq ptr %29, null, !dbg !497
  %39 = icmp eq ptr %29, %24
  %40 = select i1 %38, i1 true, i1 %39, !dbg !498
  %41 = icmp eq ptr %29, %26
  %42 = select i1 %40, i1 true, i1 %41, !dbg !498
  br i1 %42, label %49, label %43, !dbg !498

43:                                               ; preds = %37
  %44 = getelementptr inbounds i8, ptr addrspace(271) %28, i32 -4, !dbg !499
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !499
  %46 = sub i32 0, %45, !dbg !500
  %47 = getelementptr inbounds i8, ptr addrspace(271) %28, i32 %46, !dbg !501
    #dbg_value(ptr addrspace(271) %47, !109, !DIExpression(), !495)
    #dbg_value(ptr addrspace(271) %47, !375, !DIExpression(), !470)
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !502
  br i1 %48, label %49, label %27, !dbg !503, !llvm.loop !504

49:                                               ; preds = %37, %43, %33, %2, %8, %12, %16
  %50 = phi ptr addrspace(271) [ null, %16 ], [ null, %2 ], [ null, %12 ], [ null, %8 ], [ null, %37 ], [ %28, %33 ], [ null, %43 ]
    #dbg_value(ptr addrspace(271) %50, !374, !DIExpression(), !470)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !507
  ret ptr %51, !dbg !508
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @Heap_AllocBlock(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 !dbg !509 {
    #dbg_value(i32 %0, !513, !DIExpression(), !520)
    #dbg_value(i32 %1, !514, !DIExpression(), !520)
    #dbg_value(i32 %2, !515, !DIExpression(), !520)
    #dbg_value(i32 %3, !516, !DIExpression(), !520)
  %5 = icmp slt i32 %0, 1, !dbg !521
  br i1 %5, label %79, label %6, !dbg !523

6:                                                ; preds = %4
  %7 = add nuw i32 %0, 36, !dbg !524
  %8 = add i32 %7, %1, !dbg !525
    #dbg_value(i32 %8, !519, !DIExpression(), !520)
  %9 = icmp eq i32 %2, 0, !dbg !526
    #dbg_value(ptr addrspace(271) poison, !517, !DIExpression(), !520)
    #dbg_value(ptr addrspace(271) poison, !517, !DIExpression(), !520)
  br i1 %9, label %10, label %12, !dbg !528

10:                                               ; preds = %6
  %11 = tail call ptr @Heap_SearchFromHead(i32 noundef %8, i32 noundef %3) #11, !dbg !529
  br label %14, !dbg !531

12:                                               ; preds = %6
  %13 = tail call ptr @Heap_SearchFromTail(i32 noundef %8, i32 noundef %3) #11, !dbg !532
  br label %14

14:                                               ; preds = %12, %10
  %15 = phi ptr [ %11, %10 ], [ %13, %12 ]
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !534
    #dbg_value(ptr addrspace(271) %16, !517, !DIExpression(), !520)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !535
  br i1 %17, label %79, label %18, !dbg !537

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !538
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !538
  %21 = sub nsw i32 %20, %8, !dbg !540
  %22 = icmp sgt i32 %21, 128, !dbg !541
  br i1 %22, label %23, label %57, !dbg !542

23:                                               ; preds = %18
  %24 = ptrtoint ptr addrspace(271) %16 to i32, !dbg !543
  br i1 %9, label %25, label %43, !dbg !546

25:                                               ; preds = %23
  %26 = add i32 %8, %24, !dbg !547
  %27 = tail call i32 @Mem_Align4Pad(i32 noundef %26) #10, !dbg !549
  %28 = add nsw i32 %27, %8, !dbg !550
    #dbg_value(i32 %28, !519, !DIExpression(), !520)
  %29 = getelementptr inbounds i8, ptr addrspace(271) %16, i32 %28, !dbg !551
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !552
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !553
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !553
  %33 = sub nsw i32 %32, %28, !dbg !554
    #dbg_value(ptr %30, !49, !DIExpression(), !555)
    #dbg_value(i32 %33, !50, !DIExpression(), !555)
  store i32 1397244500, ptr %30, align 4, !dbg !557
  %34 = getelementptr inbounds nuw i8, ptr %30, i64 12, !dbg !558
  store i32 32, ptr %34, align 4, !dbg !559
  %35 = add nsw i32 %33, -32, !dbg !560
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 24, !dbg !561
  store i32 %35, ptr %36, align 4, !dbg !562
  %37 = getelementptr inbounds nuw i8, ptr %30, i64 4, !dbg !563
  store i32 0, ptr %37, align 4, !dbg !564
  %38 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !565
  store i32 0, ptr %38, align 4, !dbg !566
  %39 = getelementptr inbounds nuw i8, ptr %30, i64 16, !dbg !567
  store i32 %33, ptr %39, align 4, !dbg !568
  %40 = getelementptr inbounds nuw i8, ptr %30, i64 20, !dbg !569
  store i32 0, ptr %40, align 4, !dbg !570
  %41 = getelementptr inbounds i8, ptr addrspace(271) %16, i32 %32, !dbg !571
  %42 = getelementptr inbounds i8, ptr addrspace(271) %41, i32 -4, !dbg !571
  store i32 %33, ptr addrspace(271) %42, align 4, !dbg !572
  br label %60, !dbg !573

43:                                               ; preds = %23
    #dbg_value(ptr addrspace(271) %16, !518, !DIExpression(), !520)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !574
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !574
  %46 = sub i32 %24, %8, !dbg !576
  %47 = add i32 %46, %45, !dbg !577
  %48 = tail call i32 @Mem_Align4Rem(i32 noundef %47) #10, !dbg !578
  %49 = add nsw i32 %48, %8, !dbg !579
    #dbg_value(i32 %49, !519, !DIExpression(), !520)
  %50 = load i32, ptr addrspace(271) %44, align 4, !dbg !580
  %51 = sub nsw i32 %50, %49, !dbg !581
  %52 = getelementptr inbounds i8, ptr addrspace(271) %16, i32 %51, !dbg !582
    #dbg_value(ptr addrspace(271) %52, !517, !DIExpression(), !520)
  %53 = load i32, ptr addrspace(271) %19, align 4, !dbg !583
  %54 = sub nsw i32 %53, %49, !dbg !584
  store i32 %54, ptr addrspace(271) %19, align 4, !dbg !585
  store i32 %51, ptr addrspace(271) %44, align 4, !dbg !586
  %55 = getelementptr inbounds i8, ptr addrspace(271) %52, i32 -4, !dbg !587
  store i32 %51, ptr addrspace(271) %55, align 4, !dbg !588
  %56 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !589
  br label %60

57:                                               ; preds = %18
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !590
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !592
    #dbg_value(i32 %59, !519, !DIExpression(), !520)
  br label %60

60:                                               ; preds = %25, %43, %57
  %61 = phi ptr addrspace(271) [ %16, %25 ], [ %52, %43 ], [ %16, %57 ], !dbg !593
  %62 = phi ptr [ %15, %25 ], [ %56, %43 ], [ %15, %57 ], !dbg !520
  %63 = phi i32 [ %28, %25 ], [ %49, %43 ], [ %59, %57 ], !dbg !595
    #dbg_value(i32 %63, !519, !DIExpression(), !520)
    #dbg_value(ptr addrspace(271) poison, !517, !DIExpression(), !520)
    #dbg_value(ptr %62, !73, !DIExpression(), !596)
    #dbg_value(i32 %63, !74, !DIExpression(), !596)
    #dbg_value(i32 %0, !75, !DIExpression(), !596)
    #dbg_value(i32 %1, !76, !DIExpression(), !596)
    #dbg_value(i32 %2, !77, !DIExpression(), !596)
    #dbg_value(ptr %62, !40, !DIExpression(), !597)
  %64 = ptrtoint ptr %62 to i64, !dbg !599
  %65 = trunc i64 %64 to i32, !dbg !600
  %66 = add i32 %65, 32, !dbg !600
    #dbg_value(i32 %66, !78, !DIExpression(), !596)
  store i32 1397244500, ptr %62, align 4, !dbg !601
  %67 = getelementptr inbounds nuw i8, ptr %62, i64 4, !dbg !602
  store i32 1, ptr %67, align 4, !dbg !603
  %68 = getelementptr inbounds nuw i8, ptr %62, i64 8, !dbg !604
  store i32 %2, ptr %68, align 4, !dbg !605
  %69 = getelementptr inbounds nuw i8, ptr %62, i64 12, !dbg !606
  store i32 %1, ptr %69, align 4, !dbg !607
  %70 = getelementptr inbounds nuw i8, ptr %62, i64 16, !dbg !608
  store i32 %63, ptr %70, align 4, !dbg !609
  %71 = urem i32 %66, %1, !dbg !610
  %72 = sub i32 %1, %71, !dbg !611
  %73 = urem i32 %72, %1, !dbg !612
  %74 = add i32 %73, %66, !dbg !613
  %75 = getelementptr inbounds nuw i8, ptr %62, i64 20, !dbg !614
  store i32 %74, ptr %75, align 4, !dbg !615
  %76 = getelementptr inbounds nuw i8, ptr %62, i64 24, !dbg !616
  store i32 %0, ptr %76, align 4, !dbg !617
  %77 = getelementptr inbounds i8, ptr addrspace(271) %61, i32 %63, !dbg !593
  %78 = getelementptr inbounds i8, ptr addrspace(271) %77, i32 -4, !dbg !593
  store i32 %63, ptr addrspace(271) %78, align 4, !dbg !618
  br label %79, !dbg !619

79:                                               ; preds = %14, %4, %60
  %80 = phi ptr [ %62, %60 ], [ null, %4 ], [ null, %14 ], !dbg !520
  ret ptr %80, !dbg !620
}

; Function Attrs: noimplicitfloat
declare !dbg !621 dso_local i32 @Mem_Align4Rem(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Heap_FreeBlock(ptr noundef captures(address) initializes((0, 16), (20, 28)) %0) local_unnamed_addr #6 !dbg !622 {
    #dbg_value(ptr %0, !626, !DIExpression(), !630)
    #dbg_value(i32 0, !629, !DIExpression(), !630)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !631
  %3 = load i32, ptr %2, align 4, !dbg !631
    #dbg_value(ptr %0, !49, !DIExpression(), !632)
    #dbg_value(i32 %3, !50, !DIExpression(), !632)
  store i32 1397244500, ptr %0, align 4, !dbg !634
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !635
  store i32 32, ptr %4, align 4, !dbg !636
  %5 = add nsw i32 %3, -32, !dbg !637
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !638
  store i32 %5, ptr %6, align 4, !dbg !639
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !640
  store i32 0, ptr %7, align 4, !dbg !641
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !642
  store i32 0, ptr %8, align 4, !dbg !643
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !644
  store i32 0, ptr %9, align 4, !dbg !645
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !646
  %11 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %3, !dbg !646
  %12 = getelementptr inbounds i8, ptr addrspace(271) %11, i32 -4, !dbg !646
  store i32 %3, ptr addrspace(271) %12, align 4, !dbg !647
    #dbg_value(ptr %0, !108, !DIExpression(), !648)
    #dbg_value(ptr addrspace(271) null, !109, !DIExpression(), !648)
  %13 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !650
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !650
  %15 = icmp eq ptr %0, %14, !dbg !651
  br i1 %15, label %25, label %16, !dbg !652

16:                                               ; preds = %1
  %17 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !653
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !653
  %19 = icmp eq ptr %0, %18, !dbg !654
  br i1 %19, label %25, label %20, !dbg !655

20:                                               ; preds = %16
  %21 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 -4, !dbg !656
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !656
  %23 = sub i32 0, %22, !dbg !657
  %24 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %23, !dbg !658
    #dbg_value(ptr addrspace(271) %24, !109, !DIExpression(), !648)
  br label %25, !dbg !659

25:                                               ; preds = %20, %16, %1
  %26 = phi ptr addrspace(271) [ %24, %20 ], [ null, %16 ], [ null, %1 ], !dbg !648
    #dbg_value(ptr addrspace(271) %26, !109, !DIExpression(), !648)
    #dbg_value(ptr addrspace(271) %26, !627, !DIExpression(), !630)
    #dbg_value(ptr %0, !132, !DIExpression(), !660)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !660)
  %27 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !662
    #dbg_value(ptr %27, !132, !DIExpression(), !660)
  %28 = load ptr addrspace(271), ptr @gHeapEnd, align 4, !dbg !663
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !663
  %30 = icmp eq ptr %27, %29, !dbg !664
  %31 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4, !dbg !665
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !665
  %33 = icmp eq ptr %27, %32, !dbg !665
  %34 = select i1 %30, i1 true, i1 %33, !dbg !665
  %35 = select i1 %34, ptr addrspace(271) null, ptr addrspace(271) %11, !dbg !665
    #dbg_value(ptr addrspace(271) %35, !133, !DIExpression(), !660)
    #dbg_value(ptr addrspace(271) %35, !628, !DIExpression(), !630)
  %36 = icmp eq ptr addrspace(271) %26, null, !dbg !666
  br i1 %36, label %42, label %37, !dbg !668

37:                                               ; preds = %25
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !669
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !669
  %40 = icmp eq i32 %39, 0, !dbg !671
  %41 = zext i1 %40 to i32, !dbg !672
    #dbg_value(i32 %41, !629, !DIExpression(), !630)
  br label %42, !dbg !673

42:                                               ; preds = %37, %25
  %43 = phi i32 [ %41, %37 ], [ 0, %25 ], !dbg !630
    #dbg_value(i32 %43, !629, !DIExpression(), !630)
  %44 = icmp eq ptr addrspace(271) %35, null, !dbg !674
  br i1 %44, label %51, label %45, !dbg !676

45:                                               ; preds = %42
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !677
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !677
  %48 = icmp eq i32 %47, 0, !dbg !678
  %49 = or disjoint i32 %43, 2
  %50 = select i1 %48, i32 %49, i32 %43, !dbg !679
  br label %51, !dbg !679

51:                                               ; preds = %45, %42
  %52 = phi i32 [ %43, %42 ], [ %50, %45 ], !dbg !630
    #dbg_value(i32 %52, !629, !DIExpression(), !630)
  switch i32 %52, label %88 [
    i32 3, label %70
    i32 1, label %53
    i32 2, label %62
  ], !dbg !680

53:                                               ; preds = %51
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !681
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !683
  %56 = add nsw i32 %55, %3, !dbg !684
  store i32 %56, ptr addrspace(271) %54, align 4, !dbg !685
  %57 = load i32, ptr %2, align 4, !dbg !686
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !687
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !688
  %60 = add nsw i32 %59, %57, !dbg !689
  store i32 %60, ptr addrspace(271) %58, align 4, !dbg !690
  %61 = getelementptr inbounds i8, ptr addrspace(271) %26, i32 %56, !dbg !691
  br label %84, !dbg !692

62:                                               ; preds = %51
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !693
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !693
  %65 = add nsw i32 %3, %64, !dbg !694
  store i32 %65, ptr %2, align 4, !dbg !695
  %66 = load i32, ptr addrspace(271) %63, align 4, !dbg !696
  %67 = load i32, ptr %6, align 4, !dbg !697
  %68 = add nsw i32 %67, %66, !dbg !698
  store i32 %68, ptr %6, align 4, !dbg !699
  %69 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %65, !dbg !700
  br label %84, !dbg !701

70:                                               ; preds = %51
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !702
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !702
  %73 = add nsw i32 %72, %3, !dbg !703
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !704
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !705
  %76 = add nsw i32 %73, %75, !dbg !706
  store i32 %76, ptr addrspace(271) %74, align 4, !dbg !707
  %77 = load i32, ptr %2, align 4, !dbg !708
  %78 = load i32, ptr addrspace(271) %71, align 4, !dbg !709
  %79 = add nsw i32 %78, %77, !dbg !710
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !711
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !712
  %82 = add nsw i32 %79, %81, !dbg !713
  store i32 %82, ptr addrspace(271) %80, align 4, !dbg !714
  %83 = getelementptr inbounds i8, ptr addrspace(271) %26, i32 %76, !dbg !715
  br label %84, !dbg !716

84:                                               ; preds = %53, %62, %70
  %85 = phi ptr addrspace(271) [ %83, %70 ], [ %69, %62 ], [ %61, %53 ]
  %86 = phi i32 [ %76, %70 ], [ %65, %62 ], [ %56, %53 ]
  %87 = getelementptr inbounds i8, ptr addrspace(271) %85, i32 -4, !dbg !717
  store i32 %86, ptr addrspace(271) %87, align 4, !dbg !717
  br label %88, !dbg !718

88:                                               ; preds = %84, %51
  ret void, !dbg !718
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Heap_Init() local_unnamed_addr #3 !dbg !719 {
  store i32 0, ptr @gHeapDebugValue, align 4, !dbg !720
  store i8 0, ptr @gHeapDebugFlag, align 1, !dbg !721
  store i32 0, ptr @gHeapDebugUnused, align 4, !dbg !722
    #dbg_value(i32 sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), !156, !DIExpression(), !723)
  %1 = tail call i32 @Mem_Align4Pad(i32 noundef sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32))) #10, !dbg !725
  %2 = add nsw i32 %1, sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), !dbg !726
    #dbg_value(i32 %2, !156, !DIExpression(), !723)
  %3 = tail call ptr @Port_Malloc(i32 noundef %2) #10, !dbg !727
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !728
    #dbg_value(ptr addrspace(271) %4, !157, !DIExpression(), !723)
  store i32 %2, ptr @gHeapSize, align 4, !dbg !729
  %5 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %2, !dbg !730
  store ptr addrspace(271) %5, ptr @gHeapEnd, align 4, !dbg !731
  store ptr addrspace(271) %4, ptr @gHeapStart, align 4, !dbg !732
    #dbg_value(ptr %3, !49, !DIExpression(), !733)
    #dbg_value(i32 %2, !50, !DIExpression(), !733)
  store i32 1397244500, ptr %3, align 4, !dbg !735
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !736
  store i32 32, ptr %6, align 4, !dbg !737
  %7 = add i32 %1, add (i32 sub (i32 32485376, i32 ptrtoint (ptr @D_3BE71C to i32)), i32 -32), !dbg !738
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !739
  store i32 %7, ptr %8, align 4, !dbg !740
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !741
  store i32 0, ptr %9, align 4, !dbg !742
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !743
  store i32 0, ptr %10, align 4, !dbg !744
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !745
  store i32 %2, ptr %11, align 4, !dbg !746
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !747
  store i32 0, ptr %12, align 4, !dbg !748
  %13 = getelementptr inbounds i8, ptr addrspace(271) %5, i32 -4, !dbg !749
  store i32 %2, ptr addrspace(271) %13, align 4, !dbg !750
  ret void, !dbg !751
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Heap_Alloc(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #3 !dbg !752 {
    #dbg_value(i32 %0, !756, !DIExpression(), !762)
    #dbg_value(i32 %1, !757, !DIExpression(), !762)
    #dbg_value(i32 %2, !758, !DIExpression(), !762)
    #dbg_value(i32 %3, !759, !DIExpression(), !762)
  %5 = tail call ptr @Heap_AllocBlock(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #11, !dbg !763
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !764
    #dbg_value(ptr addrspace(271) %6, !760, !DIExpression(), !762)
    #dbg_value(ptr addrspace(271) null, !761, !DIExpression(), !762)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !765
  br i1 %7, label %12, label %8, !dbg !767

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !768
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !770
  %11 = inttoptr i32 %10 to ptr addrspace(271), !dbg !771
    #dbg_value(ptr addrspace(271) %11, !761, !DIExpression(), !762)
  br label %12, !dbg !772

12:                                               ; preds = %8, %4
  %13 = phi ptr addrspace(271) [ %11, %8 ], [ null, %4 ], !dbg !762
    #dbg_value(ptr addrspace(271) %13, !761, !DIExpression(), !762)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !773
  ret ptr %14, !dbg !774
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Heap_Free(ptr noundef %0) local_unnamed_addr #3 !dbg !775 {
    #dbg_value(ptr %0, !779, !DIExpression(), !781)
  %2 = ptrtoint ptr %0 to i64, !dbg !782
  %3 = trunc i64 %2 to i32, !dbg !782
  %4 = tail call i32 @Port_GameBigFree(i32 noundef %3) #10, !dbg !785
  %5 = icmp eq i32 %4, 0, !dbg !786
  br i1 %5, label %6, label %64, !dbg !787

6:                                                ; preds = %1
    #dbg_value(i32 %3, !197, !DIExpression(), !788)
    #dbg_value(ptr addrspace(271) null, !198, !DIExpression(), !788)
    #dbg_value(i32 0, !200, !DIExpression(), !788)
  %7 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
    #dbg_value(i64 0, !200, !DIExpression(), !788)
  %11 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !790
    #dbg_value(ptr addrspace(271) %11, !199, !DIExpression(), !788)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !791
  br i1 %12, label %35, label %13, !dbg !792

13:                                               ; preds = %6, %25
  %14 = phi ptr addrspace(271) [ %28, %25 ], [ %11, %6 ]
    #dbg_value(ptr addrspace(271) %14, !199, !DIExpression(), !788)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !793
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !793
  %17 = icmp eq i32 %16, 1, !dbg !794
  br i1 %17, label %18, label %22, !dbg !795

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !796
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !796
  %21 = icmp eq i32 %20, %3, !dbg !797
  br i1 %21, label %35, label %22, !dbg !798

22:                                               ; preds = %18, %13
  %23 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !799
    #dbg_value(ptr %23, !132, !DIExpression(), !800)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !800)
  %24 = icmp eq ptr %23, null, !dbg !802
  br i1 %24, label %35, label %25, !dbg !803

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 16, !dbg !804
  %27 = load i32, ptr %26, align 4, !dbg !804
  %28 = getelementptr inbounds i8, ptr addrspace(271) %14, i32 %27, !dbg !805
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !806
    #dbg_value(ptr %29, !132, !DIExpression(), !800)
  %30 = icmp eq ptr %29, %8, !dbg !807
  %31 = icmp eq ptr %29, %10
  %32 = select i1 %30, i1 true, i1 %31, !dbg !808
    #dbg_value(ptr addrspace(271) %28, !133, !DIExpression(), !800)
    #dbg_value(ptr addrspace(271) %28, !199, !DIExpression(), !788)
  %33 = icmp eq ptr addrspace(271) %28, null
  %34 = or i1 %33, %32, !dbg !808
  br i1 %34, label %35, label %13, !dbg !808, !llvm.loop !809

35:                                               ; preds = %25, %22, %18, %6
  %36 = phi ptr addrspace(271) [ null, %6 ], [ null, %22 ], [ null, %25 ], [ %14, %18 ], !dbg !788
    #dbg_value(ptr addrspace(271) %36, !198, !DIExpression(), !788)
    #dbg_value(i64 1, !200, !DIExpression(), !788)
  %37 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !812
    #dbg_value(ptr addrspace(271) %37, !199, !DIExpression(), !788)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !813
  br i1 %38, label %61, label %39, !dbg !814

39:                                               ; preds = %35, %51
  %40 = phi ptr addrspace(271) [ %54, %51 ], [ %37, %35 ]
    #dbg_value(ptr addrspace(271) %40, !199, !DIExpression(), !788)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !793
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !793
  %43 = icmp eq i32 %42, 1, !dbg !815
  br i1 %43, label %44, label %48, !dbg !816

44:                                               ; preds = %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 20, !dbg !796
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !796
  %47 = icmp eq i32 %46, %3, !dbg !817
  br i1 %47, label %61, label %48, !dbg !818

48:                                               ; preds = %44, %39
  %49 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !799
    #dbg_value(ptr %49, !132, !DIExpression(), !800)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !800)
  %50 = icmp eq ptr %49, null, !dbg !819
  br i1 %50, label %61, label %51, !dbg !820

51:                                               ; preds = %48
  %52 = getelementptr inbounds nuw i8, ptr %49, i64 16, !dbg !804
  %53 = load i32, ptr %52, align 4, !dbg !804
  %54 = getelementptr inbounds i8, ptr addrspace(271) %40, i32 %53, !dbg !821
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !822
    #dbg_value(ptr %55, !132, !DIExpression(), !800)
  %56 = icmp eq ptr %55, %8, !dbg !823
  %57 = icmp eq ptr %55, %10
  %58 = select i1 %56, i1 true, i1 %57, !dbg !824
    #dbg_value(ptr addrspace(271) %54, !133, !DIExpression(), !800)
    #dbg_value(ptr addrspace(271) %54, !199, !DIExpression(), !788)
  %59 = icmp eq ptr addrspace(271) %54, null
  %60 = or i1 %59, %58, !dbg !824
  br i1 %60, label %61, label %39, !dbg !824, !llvm.loop !825

61:                                               ; preds = %51, %48, %44, %35
  %62 = phi ptr addrspace(271) [ %36, %35 ], [ %36, %51 ], [ %36, %48 ], [ %40, %44 ]
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !826
  tail call void @Heap_FreeBlock(ptr noundef %63) #11, !dbg !827
  br label %64, !dbg !828

64:                                               ; preds = %1, %61
  ret void, !dbg !829
}

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local i32 @Port_GameBigFree(i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Heap_ReportBadFree() local_unnamed_addr #0 !dbg !833 {
  ret void, !dbg !834
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Heap_SetDebug(i32 noundef %0, i8 noundef %1) local_unnamed_addr #7 !dbg !835 {
    #dbg_value(i32 %0, !839, !DIExpression(), !841)
    #dbg_value(i8 %1, !840, !DIExpression(), !841)
    #dbg_value(i32 %0, !842, !DIExpression(), !847)
  store i32 %0, ptr @gHeapDebugValue, align 4, !dbg !849
    #dbg_value(i8 %1, !850, !DIExpression(), !855)
  store i8 %1, ptr @gHeapDebugFlag, align 1, !dbg !857
  ret void, !dbg !858
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Heap_SetDebugValue(i32 noundef %0) local_unnamed_addr #7 !dbg !843 {
    #dbg_value(i32 %0, !842, !DIExpression(), !859)
  store i32 %0, ptr @gHeapDebugValue, align 4, !dbg !860
  ret void, !dbg !861
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Heap_SetDebugFlag(i8 noundef %0) local_unnamed_addr #7 !dbg !851 {
    #dbg_value(i8 %0, !850, !DIExpression(), !862)
  store i8 %0, ptr @gHeapDebugFlag, align 1, !dbg !863
  ret void, !dbg !864
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetFreeSize() local_unnamed_addr #5 !dbg !865 {
    #dbg_value(i32 0, !869, !DIExpression(), !872)
    #dbg_value(i32 0, !871, !DIExpression(), !872)
  %1 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %2 = addrspacecast ptr addrspace(271) %1 to ptr
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %4 = addrspacecast ptr addrspace(271) %3 to ptr
    #dbg_value(i64 0, !871, !DIExpression(), !872)
  %5 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !873
    #dbg_value(ptr addrspace(271) %5, !870, !DIExpression(), !872)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !876
  br i1 %6, label %31, label %7, !dbg !878

7:                                                ; preds = %0, %21
  %8 = phi ptr addrspace(271) [ %24, %21 ], [ %5, %0 ]
  %9 = phi i32 [ %18, %21 ], [ 0, %0 ]
    #dbg_value(ptr addrspace(271) %8, !870, !DIExpression(), !872)
    #dbg_value(i32 %9, !869, !DIExpression(), !872)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !879
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !879
  %12 = icmp eq i32 %11, 0, !dbg !882
  br i1 %12, label %13, label %17, !dbg !883

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !884
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !884
  %16 = add nsw i32 %15, %9, !dbg !886
    #dbg_value(i32 %16, !869, !DIExpression(), !872)
  br label %17, !dbg !887

17:                                               ; preds = %7, %13
  %18 = phi i32 [ %16, %13 ], [ %9, %7 ], !dbg !872
    #dbg_value(i32 %18, !869, !DIExpression(), !872)
  %19 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !888
    #dbg_value(ptr %19, !132, !DIExpression(), !889)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !889)
  %20 = icmp eq ptr %19, null, !dbg !891
  br i1 %20, label %31, label %21, !dbg !892

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !893
  %23 = load i32, ptr %22, align 4, !dbg !893
  %24 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %23, !dbg !894
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !895
    #dbg_value(ptr %25, !132, !DIExpression(), !889)
  %26 = icmp eq ptr %25, %2, !dbg !896
  %27 = icmp eq ptr %25, %4
  %28 = select i1 %26, i1 true, i1 %27, !dbg !897
    #dbg_value(ptr addrspace(271) %24, !133, !DIExpression(), !889)
    #dbg_value(ptr addrspace(271) %24, !870, !DIExpression(), !872)
    #dbg_value(i32 %18, !869, !DIExpression(), !872)
  %29 = icmp eq ptr addrspace(271) %24, null
  %30 = or i1 %28, %29, !dbg !897
  br i1 %30, label %31, label %7, !dbg !897, !llvm.loop !898

31:                                               ; preds = %21, %17, %0
  %32 = phi i32 [ 0, %0 ], [ %18, %17 ], [ %18, %21 ], !dbg !872
    #dbg_value(i64 1, !871, !DIExpression(), !872)
    #dbg_value(i32 %32, !869, !DIExpression(), !872)
  %33 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !901
    #dbg_value(ptr addrspace(271) %33, !870, !DIExpression(), !872)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !902
  br i1 %34, label %59, label %35, !dbg !903

35:                                               ; preds = %31, %49
  %36 = phi ptr addrspace(271) [ %52, %49 ], [ %33, %31 ]
  %37 = phi i32 [ %46, %49 ], [ %32, %31 ]
    #dbg_value(ptr addrspace(271) %36, !870, !DIExpression(), !872)
    #dbg_value(i32 %37, !869, !DIExpression(), !872)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !879
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !879
  %40 = icmp eq i32 %39, 0, !dbg !904
  br i1 %40, label %41, label %45, !dbg !905

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 24, !dbg !884
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !884
  %44 = add nsw i32 %43, %37, !dbg !906
    #dbg_value(i32 %44, !869, !DIExpression(), !872)
  br label %45, !dbg !887

45:                                               ; preds = %41, %35
  %46 = phi i32 [ %44, %41 ], [ %37, %35 ], !dbg !872
    #dbg_value(i32 %46, !869, !DIExpression(), !872)
  %47 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !888
    #dbg_value(ptr %47, !132, !DIExpression(), !889)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !889)
  %48 = icmp eq ptr %47, null, !dbg !907
  br i1 %48, label %59, label %49, !dbg !908

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 16, !dbg !893
  %51 = load i32, ptr %50, align 4, !dbg !893
  %52 = getelementptr inbounds i8, ptr addrspace(271) %36, i32 %51, !dbg !909
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !910
    #dbg_value(ptr %53, !132, !DIExpression(), !889)
  %54 = icmp eq ptr %53, %2, !dbg !911
  %55 = icmp eq ptr %53, %4
  %56 = select i1 %54, i1 true, i1 %55, !dbg !912
    #dbg_value(ptr addrspace(271) %52, !133, !DIExpression(), !889)
    #dbg_value(ptr addrspace(271) %52, !870, !DIExpression(), !872)
    #dbg_value(i32 %46, !869, !DIExpression(), !872)
  %57 = icmp eq ptr addrspace(271) %52, null
  %58 = or i1 %56, %57, !dbg !912
  br i1 %58, label %59, label %35, !dbg !912, !llvm.loop !898

59:                                               ; preds = %49, %45, %31
  %60 = phi i32 [ %32, %31 ], [ %46, %45 ], [ %46, %49 ], !dbg !872
    #dbg_value(i64 2, !871, !DIExpression(), !872)
    #dbg_value(i32 %60, !869, !DIExpression(), !872)
  ret i32 %60, !dbg !913
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetUsedSize() local_unnamed_addr #5 !dbg !914 {
    #dbg_value(i32 0, !916, !DIExpression(), !919)
    #dbg_value(i32 0, !918, !DIExpression(), !919)
  %1 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %2 = addrspacecast ptr addrspace(271) %1 to ptr
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %4 = addrspacecast ptr addrspace(271) %3 to ptr
    #dbg_value(i64 0, !918, !DIExpression(), !919)
  %5 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !920
    #dbg_value(ptr addrspace(271) %5, !917, !DIExpression(), !919)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !923
  br i1 %6, label %31, label %7, !dbg !925

7:                                                ; preds = %0, %21
  %8 = phi ptr addrspace(271) [ %24, %21 ], [ %5, %0 ]
  %9 = phi i32 [ %18, %21 ], [ 0, %0 ]
    #dbg_value(ptr addrspace(271) %8, !917, !DIExpression(), !919)
    #dbg_value(i32 %9, !916, !DIExpression(), !919)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !926
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !926
  %12 = icmp eq i32 %11, 1, !dbg !929
  br i1 %12, label %13, label %17, !dbg !930

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !931
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !931
  %16 = add nsw i32 %15, %9, !dbg !933
    #dbg_value(i32 %16, !916, !DIExpression(), !919)
  br label %17, !dbg !934

17:                                               ; preds = %7, %13
  %18 = phi i32 [ %16, %13 ], [ %9, %7 ], !dbg !919
    #dbg_value(i32 %18, !916, !DIExpression(), !919)
  %19 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !935
    #dbg_value(ptr %19, !132, !DIExpression(), !936)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !936)
  %20 = icmp eq ptr %19, null, !dbg !938
  br i1 %20, label %31, label %21, !dbg !939

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !940
  %23 = load i32, ptr %22, align 4, !dbg !940
  %24 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %23, !dbg !941
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !942
    #dbg_value(ptr %25, !132, !DIExpression(), !936)
  %26 = icmp eq ptr %25, %2, !dbg !943
  %27 = icmp eq ptr %25, %4
  %28 = select i1 %26, i1 true, i1 %27, !dbg !944
    #dbg_value(ptr addrspace(271) %24, !133, !DIExpression(), !936)
    #dbg_value(ptr addrspace(271) %24, !917, !DIExpression(), !919)
    #dbg_value(i32 %18, !916, !DIExpression(), !919)
  %29 = icmp eq ptr addrspace(271) %24, null
  %30 = or i1 %28, %29, !dbg !944
  br i1 %30, label %31, label %7, !dbg !944, !llvm.loop !945

31:                                               ; preds = %21, %17, %0
  %32 = phi i32 [ 0, %0 ], [ %18, %17 ], [ %18, %21 ], !dbg !919
    #dbg_value(i64 1, !918, !DIExpression(), !919)
    #dbg_value(i32 %32, !916, !DIExpression(), !919)
  %33 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !948
    #dbg_value(ptr addrspace(271) %33, !917, !DIExpression(), !919)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !949
  br i1 %34, label %59, label %35, !dbg !950

35:                                               ; preds = %31, %49
  %36 = phi ptr addrspace(271) [ %52, %49 ], [ %33, %31 ]
  %37 = phi i32 [ %46, %49 ], [ %32, %31 ]
    #dbg_value(ptr addrspace(271) %36, !917, !DIExpression(), !919)
    #dbg_value(i32 %37, !916, !DIExpression(), !919)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !926
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !926
  %40 = icmp eq i32 %39, 1, !dbg !951
  br i1 %40, label %41, label %45, !dbg !952

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 24, !dbg !931
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !931
  %44 = add nsw i32 %43, %37, !dbg !953
    #dbg_value(i32 %44, !916, !DIExpression(), !919)
  br label %45, !dbg !934

45:                                               ; preds = %41, %35
  %46 = phi i32 [ %44, %41 ], [ %37, %35 ], !dbg !919
    #dbg_value(i32 %46, !916, !DIExpression(), !919)
  %47 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !935
    #dbg_value(ptr %47, !132, !DIExpression(), !936)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !936)
  %48 = icmp eq ptr %47, null, !dbg !954
  br i1 %48, label %59, label %49, !dbg !955

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 16, !dbg !940
  %51 = load i32, ptr %50, align 4, !dbg !940
  %52 = getelementptr inbounds i8, ptr addrspace(271) %36, i32 %51, !dbg !956
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !957
    #dbg_value(ptr %53, !132, !DIExpression(), !936)
  %54 = icmp eq ptr %53, %2, !dbg !958
  %55 = icmp eq ptr %53, %4
  %56 = select i1 %54, i1 true, i1 %55, !dbg !959
    #dbg_value(ptr addrspace(271) %52, !133, !DIExpression(), !936)
    #dbg_value(ptr addrspace(271) %52, !917, !DIExpression(), !919)
    #dbg_value(i32 %46, !916, !DIExpression(), !919)
  %57 = icmp eq ptr addrspace(271) %52, null
  %58 = or i1 %56, %57, !dbg !959
  br i1 %58, label %59, label %35, !dbg !959, !llvm.loop !945

59:                                               ; preds = %49, %45, %31
  %60 = phi i32 [ %32, %31 ], [ %46, %45 ], [ %46, %49 ], !dbg !919
    #dbg_value(i64 2, !918, !DIExpression(), !919)
    #dbg_value(i32 %60, !916, !DIExpression(), !919)
  ret i32 %60, !dbg !960
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetLargestFree() local_unnamed_addr #5 !dbg !961 {
    #dbg_value(i32 0, !965, !DIExpression(), !968)
    #dbg_value(i32 0, !967, !DIExpression(), !968)
  %1 = load ptr addrspace(271), ptr @gHeapEnd, align 4
  %2 = addrspacecast ptr addrspace(271) %1 to ptr
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %4 = addrspacecast ptr addrspace(271) %3 to ptr
    #dbg_value(i64 0, !967, !DIExpression(), !968)
  %5 = load ptr addrspace(271), ptr @gHeapStart, align 4, !dbg !969
    #dbg_value(ptr addrspace(271) %5, !966, !DIExpression(), !968)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !972
  br i1 %6, label %31, label %7, !dbg !974

7:                                                ; preds = %0, %21
  %8 = phi ptr addrspace(271) [ %24, %21 ], [ %5, %0 ]
  %9 = phi i32 [ %18, %21 ], [ 0, %0 ]
    #dbg_value(ptr addrspace(271) %8, !966, !DIExpression(), !968)
    #dbg_value(i32 %9, !965, !DIExpression(), !968)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !975
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !975
  %12 = icmp eq i32 %11, 0, !dbg !978
  br i1 %12, label %13, label %17, !dbg !979

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !980
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !980
  %16 = tail call i32 @llvm.umax.i32(i32 %9, i32 %15), !dbg !983
  br label %17, !dbg !983

17:                                               ; preds = %13, %7
  %18 = phi i32 [ %9, %7 ], [ %16, %13 ], !dbg !968
    #dbg_value(i32 %18, !965, !DIExpression(), !968)
  %19 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !984
    #dbg_value(ptr %19, !132, !DIExpression(), !985)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !985)
  %20 = icmp eq ptr %19, null, !dbg !987
  br i1 %20, label %31, label %21, !dbg !988

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !989
  %23 = load i32, ptr %22, align 4, !dbg !989
  %24 = getelementptr inbounds i8, ptr addrspace(271) %8, i32 %23, !dbg !990
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !991
    #dbg_value(ptr %25, !132, !DIExpression(), !985)
  %26 = icmp eq ptr %25, %2, !dbg !992
  %27 = icmp eq ptr %25, %4
  %28 = select i1 %26, i1 true, i1 %27, !dbg !993
    #dbg_value(ptr addrspace(271) %24, !133, !DIExpression(), !985)
    #dbg_value(ptr addrspace(271) %24, !966, !DIExpression(), !968)
    #dbg_value(i32 %18, !965, !DIExpression(), !968)
  %29 = icmp eq ptr addrspace(271) %24, null
  %30 = or i1 %28, %29, !dbg !993
  br i1 %30, label %31, label %7, !dbg !993, !llvm.loop !994

31:                                               ; preds = %21, %17, %0
  %32 = phi i32 [ 0, %0 ], [ %18, %17 ], [ %18, %21 ], !dbg !968
    #dbg_value(i64 1, !967, !DIExpression(), !968)
    #dbg_value(i32 %32, !965, !DIExpression(), !968)
  %33 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !997
    #dbg_value(ptr addrspace(271) %33, !966, !DIExpression(), !968)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !998
  br i1 %34, label %59, label %35, !dbg !999

35:                                               ; preds = %31, %49
  %36 = phi ptr addrspace(271) [ %52, %49 ], [ %33, %31 ]
  %37 = phi i32 [ %46, %49 ], [ %32, %31 ]
    #dbg_value(ptr addrspace(271) %36, !966, !DIExpression(), !968)
    #dbg_value(i32 %37, !965, !DIExpression(), !968)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !975
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !975
  %40 = icmp eq i32 %39, 0, !dbg !1000
  br i1 %40, label %41, label %45, !dbg !1001

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 24, !dbg !980
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !980
  %44 = tail call i32 @llvm.umax.i32(i32 %37, i32 %43), !dbg !1002
  br label %45, !dbg !1002

45:                                               ; preds = %41, %35
  %46 = phi i32 [ %37, %35 ], [ %44, %41 ], !dbg !968
    #dbg_value(i32 %46, !965, !DIExpression(), !968)
  %47 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !984
    #dbg_value(ptr %47, !132, !DIExpression(), !985)
    #dbg_value(ptr addrspace(271) null, !133, !DIExpression(), !985)
  %48 = icmp eq ptr %47, null, !dbg !1003
  br i1 %48, label %59, label %49, !dbg !1004

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr %47, i64 16, !dbg !989
  %51 = load i32, ptr %50, align 4, !dbg !989
  %52 = getelementptr inbounds i8, ptr addrspace(271) %36, i32 %51, !dbg !1005
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1006
    #dbg_value(ptr %53, !132, !DIExpression(), !985)
  %54 = icmp eq ptr %53, %2, !dbg !1007
  %55 = icmp eq ptr %53, %4
  %56 = select i1 %54, i1 true, i1 %55, !dbg !1008
    #dbg_value(ptr addrspace(271) %52, !133, !DIExpression(), !985)
    #dbg_value(ptr addrspace(271) %52, !966, !DIExpression(), !968)
    #dbg_value(i32 %46, !965, !DIExpression(), !968)
  %57 = icmp eq ptr addrspace(271) %52, null
  %58 = or i1 %56, %57, !dbg !1008
  br i1 %58, label %59, label %35, !dbg !1008, !llvm.loop !994

59:                                               ; preds = %49, %45, %31
  %60 = phi i32 [ %32, %31 ], [ %46, %45 ], [ %46, %49 ], !dbg !968
    #dbg_value(i64 2, !967, !DIExpression(), !968)
    #dbg_value(i32 %60, !965, !DIExpression(), !968)
  ret i32 %60, !dbg !1009
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetTotalSize() local_unnamed_addr #8 !dbg !1010 {
  %1 = load i32, ptr @gHeapSize, align 4, !dbg !1011
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gHeapSize, i64 4), align 4, !dbg !1012
  %3 = add nsw i32 %2, %1, !dbg !1013
  ret i32 %3, !dbg !1014
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_GetStart(i32 noundef %0) local_unnamed_addr #8 !dbg !1015 {
    #dbg_value(i32 %0, !1019, !DIExpression(), !1020)
  %2 = sext i32 %0 to i64, !dbg !1021
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gHeapStart, i64 %2, !dbg !1021
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1022
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1023
  ret ptr %5, !dbg !1024
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Heap_GetEnd(i32 noundef %0) local_unnamed_addr #8 !dbg !1025 {
    #dbg_value(i32 %0, !1027, !DIExpression(), !1028)
  %2 = sext i32 %0 to i64, !dbg !1029
  %3 = getelementptr inbounds ptr addrspace(271), ptr @gHeapEnd, i64 %2, !dbg !1029
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1030
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1031
  ret ptr %5, !dbg !1032
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetSize(i32 noundef %0) local_unnamed_addr #8 !dbg !1033 {
    #dbg_value(i32 %0, !1037, !DIExpression(), !1038)
  %2 = sext i32 %0 to i64, !dbg !1039
  %3 = getelementptr inbounds i32, ptr @gHeapSize, i64 %2, !dbg !1039
  %4 = load i32, ptr %3, align 4, !dbg !1040
  ret i32 %4, !dbg !1041
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetUnk70(i32 noundef %0) local_unnamed_addr #8 !dbg !1042 {
    #dbg_value(i32 %0, !1044, !DIExpression(), !1045)
  %2 = sext i32 %0 to i64, !dbg !1046
  %3 = getelementptr inbounds i32, ptr @gHeapUnk70, i64 %2, !dbg !1046
  %4 = load i32, ptr %3, align 4, !dbg !1047
  ret i32 %4, !dbg !1048
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Heap_GetUnk78(i32 noundef %0) local_unnamed_addr #8 !dbg !1049 {
    #dbg_value(i32 %0, !1051, !DIExpression(), !1052)
  %2 = sext i32 %0 to i64, !dbg !1053
  %3 = getelementptr inbounds i32, ptr @gHeapUnk78, i64 %2, !dbg !1053
  %4 = load i32, ptr %3, align 4, !dbg !1054
  ret i32 %4, !dbg !1055
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #9

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!26, !27, !28, !29, !30, !31, !32}
!llvm.ident = !{!33}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/heap.c", directory: "/src")
!2 = !{!3, !6, !9, !12, !25}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !8)
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "HeapBlock", file: !14, line: 20, baseType: !15)
!14 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HeapBlock", file: !14, line: 11, size: 256, elements: !16)
!16 = !{!17, !18, !19, !20, !21, !22, !23, !24}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !15, file: !14, line: 12, baseType: !3, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !15, file: !14, line: 13, baseType: !7, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "fromTail", scope: !15, file: !14, line: 14, baseType: !7, size: 32, offset: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !15, file: !14, line: 15, baseType: !3, size: 32, offset: 96)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !15, file: !14, line: 16, baseType: !7, size: 32, offset: 128)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !15, file: !14, line: 17, baseType: !3, size: 32, offset: 160)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !15, file: !14, line: 18, baseType: !7, size: 32, offset: 192)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !15, file: !14, line: 19, baseType: !7, size: 32, offset: 224)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!26 = !{i32 7, !"Dwarf Version", i32 4}
!27 = !{i32 2, !"Debug Info Version", i32 3}
!28 = !{i32 1, !"wchar_size", i32 2}
!29 = !{i32 8, !"PIC Level", i32 2}
!30 = !{i32 7, !"uwtable", i32 2}
!31 = !{i32 1, !"MaxTLSAlign", i32 65536}
!32 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!33 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!34 = distinct !DISubprogram(name: "Heap_BlockData", scope: !35, file: !35, line: 21, type: !36, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !39, keyInstructions: true)
!35 = !DIFile(filename: "src/sys/heap.c", directory: "/src")
!36 = !DISubroutineType(types: !37)
!37 = !{!3, !38}
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!39 = !{!40}
!40 = !DILocalVariable(name: "block", arg: 1, scope: !34, file: !35, line: 21, type: !38)
!41 = !DILocation(line: 0, scope: !34)
!42 = !DILocation(line: 22, column: 12, scope: !34)
!43 = !DILocation(line: 22, column: 12, scope: !34, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 22, column: 5, scope: !34, atomGroup: 1, atomRank: 1)
!45 = distinct !DISubprogram(name: "Heap_InitFreeBlock", scope: !35, file: !35, line: 25, type: !46, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !48, keyInstructions: true)
!46 = !DISubroutineType(types: !47)
!47 = !{null, !38, !7}
!48 = !{!49, !50}
!49 = !DILocalVariable(name: "block", arg: 1, scope: !45, file: !35, line: 25, type: !38)
!50 = !DILocalVariable(name: "size", arg: 2, scope: !45, file: !35, line: 25, type: !7)
!51 = !DILocation(line: 0, scope: !45)
!52 = !DILocation(line: 26, column: 18, scope: !45, atomGroup: 1, atomRank: 1)
!53 = !DILocation(line: 27, column: 12, scope: !45)
!54 = !DILocation(line: 27, column: 18, scope: !45, atomGroup: 2, atomRank: 1)
!55 = !DILocation(line: 28, column: 28, scope: !45, atomGroup: 3, atomRank: 2)
!56 = !DILocation(line: 28, column: 12, scope: !45)
!57 = !DILocation(line: 28, column: 21, scope: !45, atomGroup: 3, atomRank: 1)
!58 = !DILocation(line: 29, column: 12, scope: !45)
!59 = !DILocation(line: 29, column: 17, scope: !45, atomGroup: 4, atomRank: 1)
!60 = !DILocation(line: 30, column: 12, scope: !45)
!61 = !DILocation(line: 30, column: 21, scope: !45, atomGroup: 5, atomRank: 1)
!62 = !DILocation(line: 31, column: 12, scope: !45)
!63 = !DILocation(line: 31, column: 17, scope: !45, atomGroup: 6, atomRank: 1)
!64 = !DILocation(line: 32, column: 12, scope: !45)
!65 = !DILocation(line: 32, column: 17, scope: !45, atomGroup: 7, atomRank: 1)
!66 = !DILocation(line: 33, column: 5, scope: !45)
!67 = !DILocation(line: 33, column: 70, scope: !45, atomGroup: 8, atomRank: 1)
!68 = !DILocation(line: 34, column: 1, scope: !45, atomGroup: 9, atomRank: 1)
!69 = distinct !DISubprogram(name: "Heap_InitUsedBlock", scope: !35, file: !35, line: 36, type: !70, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !72, keyInstructions: true)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !38, !7, !7, !3, !7}
!72 = !{!73, !74, !75, !76, !77, !78}
!73 = !DILocalVariable(name: "block", arg: 1, scope: !69, file: !35, line: 36, type: !38)
!74 = !DILocalVariable(name: "size", arg: 2, scope: !69, file: !35, line: 36, type: !7)
!75 = !DILocalVariable(name: "dataSize", arg: 3, scope: !69, file: !35, line: 36, type: !7)
!76 = !DILocalVariable(name: "align", arg: 4, scope: !69, file: !35, line: 36, type: !3)
!77 = !DILocalVariable(name: "fromTail", arg: 5, scope: !69, file: !35, line: 36, type: !7)
!78 = !DILocalVariable(name: "data", scope: !69, file: !35, line: 37, type: !3)
!79 = !DILocation(line: 0, scope: !69)
!80 = !DILocation(line: 0, scope: !34, inlinedAt: !81)
!81 = distinct !DILocation(line: 37, column: 16, scope: !69)
!82 = !DILocation(line: 22, column: 12, scope: !34, inlinedAt: !81)
!83 = !DILocation(line: 22, column: 12, scope: !34, inlinedAt: !81, atomGroup: 1, atomRank: 2)
!84 = !DILocation(line: 39, column: 18, scope: !69, atomGroup: 2, atomRank: 1)
!85 = !DILocation(line: 40, column: 12, scope: !69)
!86 = !DILocation(line: 40, column: 17, scope: !69, atomGroup: 3, atomRank: 1)
!87 = !DILocation(line: 41, column: 12, scope: !69)
!88 = !DILocation(line: 41, column: 21, scope: !69, atomGroup: 4, atomRank: 1)
!89 = !DILocation(line: 42, column: 12, scope: !69)
!90 = !DILocation(line: 42, column: 18, scope: !69, atomGroup: 5, atomRank: 1)
!91 = !DILocation(line: 43, column: 12, scope: !69)
!92 = !DILocation(line: 43, column: 17, scope: !69, atomGroup: 6, atomRank: 1)
!93 = !DILocation(line: 44, column: 40, scope: !69)
!94 = !DILocation(line: 44, column: 33, scope: !69)
!95 = !DILocation(line: 44, column: 49, scope: !69)
!96 = !DILocation(line: 44, column: 24, scope: !69, atomGroup: 7, atomRank: 2)
!97 = !DILocation(line: 44, column: 12, scope: !69)
!98 = !DILocation(line: 44, column: 17, scope: !69, atomGroup: 7, atomRank: 1)
!99 = !DILocation(line: 45, column: 12, scope: !69)
!100 = !DILocation(line: 45, column: 21, scope: !69, atomGroup: 8, atomRank: 1)
!101 = !DILocation(line: 46, column: 5, scope: !69)
!102 = !DILocation(line: 46, column: 70, scope: !69, atomGroup: 9, atomRank: 1)
!103 = !DILocation(line: 47, column: 1, scope: !69, atomGroup: 10, atomRank: 1)
!104 = distinct !DISubprogram(name: "Heap_PrevBlock", scope: !35, file: !35, line: 49, type: !105, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !107, keyInstructions: true)
!105 = !DISubroutineType(types: !106)
!106 = !{!38, !38}
!107 = !{!108, !109}
!108 = !DILocalVariable(name: "block", arg: 1, scope: !104, file: !35, line: 49, type: !38)
!109 = !DILocalVariable(name: "prev", scope: !104, file: !35, line: 50, type: !12)
!110 = !DILocation(line: 0, scope: !104)
!111 = !DILocation(line: 52, column: 15, scope: !112, atomGroup: 2, atomRank: 2)
!112 = distinct !DILexicalBlock(scope: !104, file: !35, line: 52, column: 9)
!113 = !DILocation(line: 52, column: 15, scope: !112, atomGroup: 2, atomRank: 1)
!114 = !DILocation(line: 53, column: 22, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !35, line: 53, column: 13)
!116 = distinct !DILexicalBlock(scope: !112, file: !35, line: 52, column: 21)
!117 = !DILocation(line: 53, column: 19, scope: !115, atomGroup: 3, atomRank: 2)
!118 = !DILocation(line: 53, column: 36, scope: !115, atomGroup: 3, atomRank: 1)
!119 = !DILocation(line: 53, column: 48, scope: !115)
!120 = !DILocation(line: 53, column: 45, scope: !115, atomGroup: 4, atomRank: 2)
!121 = !DILocation(line: 53, column: 36, scope: !115, atomGroup: 4, atomRank: 1)
!122 = !DILocation(line: 54, column: 50, scope: !123)
!123 = distinct !DILexicalBlock(scope: !115, file: !35, line: 53, column: 63)
!124 = !DILocation(line: 54, column: 80, scope: !123)
!125 = !DILocation(line: 54, column: 78, scope: !123)
!126 = !DILocation(line: 54, column: 78, scope: !123, atomGroup: 5, atomRank: 2)
!127 = !DILocation(line: 55, column: 9, scope: !123)
!128 = !DILocation(line: 57, column: 12, scope: !104, atomGroup: 7, atomRank: 2)
!129 = !DILocation(line: 57, column: 5, scope: !104, atomGroup: 7, atomRank: 1)
!130 = distinct !DISubprogram(name: "Heap_NextBlock", scope: !35, file: !35, line: 60, type: !105, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !131, keyInstructions: true)
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "block", arg: 1, scope: !130, file: !35, line: 60, type: !38)
!133 = !DILocalVariable(name: "next", scope: !130, file: !35, line: 61, type: !12)
!134 = !DILocation(line: 0, scope: !130)
!135 = !DILocation(line: 63, column: 15, scope: !136, atomGroup: 2, atomRank: 2)
!136 = distinct !DILexicalBlock(scope: !130, file: !35, line: 63, column: 9)
!137 = !DILocation(line: 63, column: 15, scope: !136, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 64, column: 47, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !35, line: 63, column: 21)
!140 = !DILocation(line: 64, column: 84, scope: !139)
!141 = !DILocation(line: 64, column: 75, scope: !139, atomGroup: 3, atomRank: 3)
!142 = !DILocation(line: 64, column: 17, scope: !139, atomGroup: 3, atomRank: 2)
!143 = !DILocation(line: 65, column: 22, scope: !144)
!144 = distinct !DILexicalBlock(scope: !139, file: !35, line: 65, column: 13)
!145 = !DILocation(line: 65, column: 19, scope: !144, atomGroup: 4, atomRank: 2)
!146 = !DILocation(line: 65, column: 34, scope: !144, atomGroup: 4, atomRank: 1)
!147 = !DILocation(line: 65, column: 46, scope: !144)
!148 = !DILocation(line: 65, column: 43, scope: !144, atomGroup: 5, atomRank: 2)
!149 = !DILocation(line: 65, column: 34, scope: !144, atomGroup: 5, atomRank: 1)
!150 = !DILocation(line: 69, column: 12, scope: !130, atomGroup: 8, atomRank: 2)
!151 = !DILocation(line: 69, column: 5, scope: !130, atomGroup: 8, atomRank: 1)
!152 = distinct !DISubprogram(name: "Heap_Create", scope: !35, file: !35, line: 72, type: !153, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !155, keyInstructions: true)
!153 = !DISubroutineType(types: !154)
!154 = !{null}
!155 = !{!156, !157}
!156 = !DILocalVariable(name: "size", scope: !152, file: !35, line: 73, type: !7)
!157 = !DILocalVariable(name: "start", scope: !152, file: !35, line: 74, type: !12)
!158 = !DILocation(line: 0, scope: !152)
!159 = !DILocation(line: 76, column: 13, scope: !152)
!160 = !DILocation(line: 76, column: 10, scope: !152, atomGroup: 2, atomRank: 2)
!161 = !DILocation(line: 77, column: 13, scope: !152, atomGroup: 3, atomRank: 3)
!162 = !DILocation(line: 77, column: 13, scope: !152, atomGroup: 3, atomRank: 2)
!163 = !DILocation(line: 78, column: 18, scope: !152, atomGroup: 4, atomRank: 1)
!164 = !DILocation(line: 79, column: 77, scope: !152, atomGroup: 5, atomRank: 2)
!165 = !DILocation(line: 79, column: 17, scope: !152, atomGroup: 5, atomRank: 1)
!166 = !DILocation(line: 80, column: 19, scope: !152, atomGroup: 6, atomRank: 1)
!167 = !DILocation(line: 0, scope: !45, inlinedAt: !168)
!168 = distinct !DILocation(line: 81, column: 5, scope: !152)
!169 = !DILocation(line: 26, column: 18, scope: !45, inlinedAt: !168, atomGroup: 1, atomRank: 1)
!170 = !DILocation(line: 27, column: 12, scope: !45, inlinedAt: !168)
!171 = !DILocation(line: 27, column: 18, scope: !45, inlinedAt: !168, atomGroup: 2, atomRank: 1)
!172 = !DILocation(line: 28, column: 28, scope: !45, inlinedAt: !168, atomGroup: 3, atomRank: 2)
!173 = !DILocation(line: 28, column: 12, scope: !45, inlinedAt: !168)
!174 = !DILocation(line: 28, column: 21, scope: !45, inlinedAt: !168, atomGroup: 3, atomRank: 1)
!175 = !DILocation(line: 29, column: 12, scope: !45, inlinedAt: !168)
!176 = !DILocation(line: 29, column: 17, scope: !45, inlinedAt: !168, atomGroup: 4, atomRank: 1)
!177 = !DILocation(line: 30, column: 12, scope: !45, inlinedAt: !168)
!178 = !DILocation(line: 30, column: 21, scope: !45, inlinedAt: !168, atomGroup: 5, atomRank: 1)
!179 = !DILocation(line: 31, column: 12, scope: !45, inlinedAt: !168)
!180 = !DILocation(line: 31, column: 17, scope: !45, inlinedAt: !168, atomGroup: 6, atomRank: 1)
!181 = !DILocation(line: 32, column: 12, scope: !45, inlinedAt: !168)
!182 = !DILocation(line: 32, column: 17, scope: !45, inlinedAt: !168, atomGroup: 7, atomRank: 1)
!183 = !DILocation(line: 33, column: 5, scope: !45, inlinedAt: !168)
!184 = !DILocation(line: 33, column: 70, scope: !45, inlinedAt: !168, atomGroup: 8, atomRank: 1)
!185 = !DILocation(line: 82, column: 1, scope: !152, atomGroup: 7, atomRank: 1)
!186 = !DISubprogram(name: "Mem_Align4Pad", scope: !35, file: !35, line: 5, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!187 = !DISubroutineType(types: !188)
!188 = !{!7, !3}
!189 = !DISubprogram(name: "Port_Malloc", scope: !35, file: !35, line: 4, type: !190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!190 = !DISubroutineType(types: !191)
!191 = !{!192, !3}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!193 = distinct !DISubprogram(name: "Heap_FindBlock", scope: !35, file: !35, line: 84, type: !194, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !196, keyInstructions: true)
!194 = !DISubroutineType(types: !195)
!195 = !{!38, !3}
!196 = !{!197, !198, !199, !200}
!197 = !DILocalVariable(name: "data", arg: 1, scope: !193, file: !35, line: 84, type: !3)
!198 = !DILocalVariable(name: "found", scope: !193, file: !35, line: 85, type: !12)
!199 = !DILocalVariable(name: "block", scope: !193, file: !35, line: 86, type: !12)
!200 = !DILocalVariable(name: "i", scope: !193, file: !35, line: 87, type: !7)
!201 = !DILocation(line: 0, scope: !193)
!202 = !DILocation(line: 90, column: 22, scope: !203, atomGroup: 5, atomRank: 2)
!203 = distinct !DILexicalBlock(scope: !204, file: !35, line: 89, column: 29)
!204 = distinct !DILexicalBlock(scope: !193, file: !35, line: 89, column: 5)
!205 = !DILocation(line: 90, column: 43, scope: !206, atomGroup: 23, atomRank: 1)
!206 = distinct !DILexicalBlock(scope: !203, file: !35, line: 90, column: 9)
!207 = !DILocation(line: 90, column: 9, scope: !203, atomGroup: 24, atomRank: 1)
!208 = !DILocation(line: 91, column: 24, scope: !209)
!209 = distinct !DILexicalBlock(scope: !210, file: !35, line: 91, column: 17)
!210 = distinct !DILexicalBlock(scope: !206, file: !35, line: 90, column: 80)
!211 = !DILocation(line: 91, column: 29, scope: !209, atomGroup: 8, atomRank: 2)
!212 = !DILocation(line: 91, column: 34, scope: !209, atomGroup: 8, atomRank: 1)
!213 = !DILocation(line: 91, column: 44, scope: !209)
!214 = !DILocation(line: 91, column: 49, scope: !209, atomGroup: 9, atomRank: 2)
!215 = !DILocation(line: 91, column: 34, scope: !209, atomGroup: 9, atomRank: 1)
!216 = !DILocation(line: 90, column: 72, scope: !206)
!217 = !DILocation(line: 0, scope: !130, inlinedAt: !218)
!218 = distinct !DILocation(line: 90, column: 57, scope: !206)
!219 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !218, atomGroup: 2, atomRank: 2)
!220 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !218, atomGroup: 2, atomRank: 1)
!221 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !218)
!222 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !218, atomGroup: 3, atomRank: 3)
!223 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !218, atomGroup: 3, atomRank: 2)
!224 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !218, atomGroup: 4, atomRank: 2)
!225 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !218, atomGroup: 4, atomRank: 1)
!226 = distinct !{!226, !227, !228}
!227 = !DILocation(line: 90, column: 9, scope: !203)
!228 = !DILocation(line: 95, column: 9, scope: !203)
!229 = !DILocation(line: 90, column: 22, scope: !203, atomGroup: 27, atomRank: 2)
!230 = !DILocation(line: 90, column: 43, scope: !206, atomGroup: 28, atomRank: 1)
!231 = !DILocation(line: 90, column: 9, scope: !203, atomGroup: 29, atomRank: 1)
!232 = !DILocation(line: 91, column: 29, scope: !209, atomGroup: 30, atomRank: 2)
!233 = !DILocation(line: 91, column: 34, scope: !209, atomGroup: 30, atomRank: 1)
!234 = !DILocation(line: 91, column: 49, scope: !209, atomGroup: 31, atomRank: 2)
!235 = !DILocation(line: 91, column: 34, scope: !209, atomGroup: 31, atomRank: 1)
!236 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !218, atomGroup: 32, atomRank: 2)
!237 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !218, atomGroup: 32, atomRank: 1)
!238 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !218, atomGroup: 33, atomRank: 3)
!239 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !218, atomGroup: 33, atomRank: 2)
!240 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !218, atomGroup: 34, atomRank: 2)
!241 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !218, atomGroup: 34, atomRank: 1)
!242 = !DILocation(line: 97, column: 12, scope: !193, atomGroup: 17, atomRank: 2)
!243 = !DILocation(line: 97, column: 5, scope: !193, atomGroup: 17, atomRank: 1)
!244 = distinct !DISubprogram(name: "Heap_SearchFromHead", scope: !35, file: !35, line: 102, type: !245, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !247, keyInstructions: true)
!245 = !DISubroutineType(types: !246)
!246 = !{!38, !7, !7}
!247 = !{!248, !249, !250, !251}
!248 = !DILocalVariable(name: "size", arg: 1, scope: !244, file: !35, line: 102, type: !7)
!249 = !DILocalVariable(name: "heap", arg: 2, scope: !244, file: !35, line: 102, type: !7)
!250 = !DILocalVariable(name: "block", scope: !244, file: !35, line: 103, type: !12)
!251 = !DILocalVariable(name: "i", scope: !244, file: !35, line: 104, type: !7)
!252 = !DILocation(line: 0, scope: !244)
!253 = !DILocation(line: 106, column: 14, scope: !254, atomGroup: 2, atomRank: 2)
!254 = distinct !DILexicalBlock(scope: !244, file: !35, line: 106, column: 9)
!255 = !DILocation(line: 106, column: 14, scope: !254, atomGroup: 2, atomRank: 1)
!256 = !DILocalVariable(name: "heap", arg: 1, scope: !257, file: !35, line: 119, type: !7)
!257 = distinct !DISubprogram(name: "Heap_FindFreeFromHead", scope: !35, file: !35, line: 119, type: !245, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !258, keyInstructions: true)
!258 = !{!256, !259, !260, !261}
!259 = !DILocalVariable(name: "size", arg: 2, scope: !257, file: !35, line: 119, type: !7)
!260 = !DILocalVariable(name: "found", scope: !257, file: !35, line: 120, type: !12)
!261 = !DILocalVariable(name: "block", scope: !257, file: !35, line: 121, type: !12)
!262 = !DILocation(line: 0, scope: !257, inlinedAt: !263)
!263 = distinct !DILocation(line: 110, column: 21, scope: !264)
!264 = distinct !DILexicalBlock(scope: !265, file: !35, line: 109, column: 33)
!265 = distinct !DILexicalBlock(scope: !266, file: !35, line: 109, column: 9)
!266 = distinct !DILexicalBlock(scope: !254, file: !35, line: 108, column: 12)
!267 = !DILocation(line: 123, column: 18, scope: !257, inlinedAt: !263, atomGroup: 2, atomRank: 2)
!268 = !DILocation(line: 123, column: 42, scope: !269, inlinedAt: !263, atomGroup: 44, atomRank: 1)
!269 = distinct !DILexicalBlock(scope: !257, file: !35, line: 123, column: 5)
!270 = !DILocation(line: 123, column: 5, scope: !257, inlinedAt: !263, atomGroup: 45, atomRank: 1)
!271 = !DILocation(line: 0, scope: !257, inlinedAt: !272)
!272 = distinct !DILocation(line: 107, column: 17, scope: !273)
!273 = distinct !DILexicalBlock(scope: !254, file: !35, line: 106, column: 20)
!274 = !DILocation(line: 123, column: 18, scope: !257, inlinedAt: !272)
!275 = !DILocation(line: 123, column: 18, scope: !257, inlinedAt: !272, atomGroup: 2, atomRank: 2)
!276 = !DILocation(line: 123, column: 42, scope: !269, inlinedAt: !272, atomGroup: 44, atomRank: 1)
!277 = !DILocation(line: 123, column: 5, scope: !257, inlinedAt: !272, atomGroup: 45, atomRank: 1)
!278 = !DILocation(line: 124, column: 20, scope: !279, inlinedAt: !272)
!279 = distinct !DILexicalBlock(scope: !280, file: !35, line: 124, column: 13)
!280 = distinct !DILexicalBlock(scope: !269, file: !35, line: 123, column: 79)
!281 = !DILocation(line: 124, column: 25, scope: !279, inlinedAt: !272, atomGroup: 5, atomRank: 2)
!282 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !272, atomGroup: 5, atomRank: 1)
!283 = !DILocation(line: 124, column: 40, scope: !279, inlinedAt: !272)
!284 = !DILocation(line: 124, column: 45, scope: !279, inlinedAt: !272, atomGroup: 6, atomRank: 2)
!285 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !272, atomGroup: 6, atomRank: 1)
!286 = !DILocation(line: 123, column: 71, scope: !269, inlinedAt: !272)
!287 = !DILocation(line: 0, scope: !130, inlinedAt: !288)
!288 = distinct !DILocation(line: 123, column: 56, scope: !269, inlinedAt: !272)
!289 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !288, atomGroup: 2, atomRank: 2)
!290 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !288, atomGroup: 2, atomRank: 1)
!291 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !288)
!292 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !288, atomGroup: 3, atomRank: 3)
!293 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !288, atomGroup: 3, atomRank: 2)
!294 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !288, atomGroup: 4, atomRank: 2)
!295 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !288, atomGroup: 4, atomRank: 1)
!296 = distinct !{!296, !297, !298}
!297 = !DILocation(line: 123, column: 5, scope: !257, inlinedAt: !272)
!298 = !DILocation(line: 128, column: 5, scope: !257, inlinedAt: !272)
!299 = !DILocation(line: 124, column: 20, scope: !279, inlinedAt: !263)
!300 = !DILocation(line: 124, column: 25, scope: !279, inlinedAt: !263, atomGroup: 5, atomRank: 2)
!301 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !263, atomGroup: 5, atomRank: 1)
!302 = !DILocation(line: 124, column: 40, scope: !279, inlinedAt: !263)
!303 = !DILocation(line: 124, column: 45, scope: !279, inlinedAt: !263, atomGroup: 6, atomRank: 2)
!304 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !263, atomGroup: 6, atomRank: 1)
!305 = !DILocation(line: 123, column: 71, scope: !269, inlinedAt: !263)
!306 = !DILocation(line: 0, scope: !130, inlinedAt: !307)
!307 = distinct !DILocation(line: 123, column: 56, scope: !269, inlinedAt: !263)
!308 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !307, atomGroup: 2, atomRank: 2)
!309 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !307, atomGroup: 2, atomRank: 1)
!310 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !307)
!311 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !307, atomGroup: 3, atomRank: 3)
!312 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !307, atomGroup: 3, atomRank: 2)
!313 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !307, atomGroup: 4, atomRank: 2)
!314 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !307, atomGroup: 4, atomRank: 1)
!315 = distinct !{!315, !316, !317}
!316 = !DILocation(line: 123, column: 5, scope: !257, inlinedAt: !263)
!317 = !DILocation(line: 128, column: 5, scope: !257, inlinedAt: !263)
!318 = !DILocation(line: 123, column: 18, scope: !257, inlinedAt: !263, atomGroup: 52, atomRank: 2)
!319 = !DILocation(line: 123, column: 42, scope: !269, inlinedAt: !263, atomGroup: 53, atomRank: 1)
!320 = !DILocation(line: 123, column: 5, scope: !257, inlinedAt: !263, atomGroup: 54, atomRank: 1)
!321 = !DILocation(line: 124, column: 25, scope: !279, inlinedAt: !263, atomGroup: 55, atomRank: 2)
!322 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !263, atomGroup: 55, atomRank: 1)
!323 = !DILocation(line: 124, column: 45, scope: !279, inlinedAt: !263, atomGroup: 56, atomRank: 2)
!324 = !DILocation(line: 124, column: 30, scope: !279, inlinedAt: !263, atomGroup: 56, atomRank: 1)
!325 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !307, atomGroup: 57, atomRank: 2)
!326 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !307, atomGroup: 57, atomRank: 1)
!327 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !307, atomGroup: 58, atomRank: 3)
!328 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !307, atomGroup: 58, atomRank: 2)
!329 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !307, atomGroup: 59, atomRank: 2)
!330 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !307, atomGroup: 59, atomRank: 1)
!331 = !DILocation(line: 116, column: 12, scope: !244, atomGroup: 13, atomRank: 2)
!332 = !DILocation(line: 116, column: 5, scope: !244, atomGroup: 13, atomRank: 1)
!333 = !DILocation(line: 0, scope: !257)
!334 = !DILocation(line: 123, column: 18, scope: !257)
!335 = !DILocation(line: 123, column: 18, scope: !257, atomGroup: 2, atomRank: 2)
!336 = !DILocation(line: 123, column: 42, scope: !269, atomGroup: 44, atomRank: 1)
!337 = !DILocation(line: 123, column: 5, scope: !257, atomGroup: 45, atomRank: 1)
!338 = !DILocation(line: 124, column: 20, scope: !279)
!339 = !DILocation(line: 124, column: 25, scope: !279, atomGroup: 5, atomRank: 2)
!340 = !DILocation(line: 124, column: 30, scope: !279, atomGroup: 5, atomRank: 1)
!341 = !DILocation(line: 124, column: 40, scope: !279)
!342 = !DILocation(line: 124, column: 45, scope: !279, atomGroup: 6, atomRank: 2)
!343 = !DILocation(line: 124, column: 30, scope: !279, atomGroup: 6, atomRank: 1)
!344 = !DILocation(line: 123, column: 71, scope: !269)
!345 = !DILocation(line: 0, scope: !130, inlinedAt: !346)
!346 = distinct !DILocation(line: 123, column: 56, scope: !269)
!347 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !346, atomGroup: 2, atomRank: 2)
!348 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !346, atomGroup: 2, atomRank: 1)
!349 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !346)
!350 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !346, atomGroup: 3, atomRank: 3)
!351 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !346, atomGroup: 3, atomRank: 2)
!352 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !346, atomGroup: 4, atomRank: 2)
!353 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !346, atomGroup: 4, atomRank: 1)
!354 = distinct !{!354, !355, !356}
!355 = !DILocation(line: 123, column: 5, scope: !257)
!356 = !DILocation(line: 128, column: 5, scope: !257)
!357 = !DILocation(line: 123, scope: !257, atomGroup: 2, atomRank: 1)
!358 = !DILocation(line: 129, column: 12, scope: !257, atomGroup: 12, atomRank: 2)
!359 = !DILocation(line: 129, column: 5, scope: !257, atomGroup: 12, atomRank: 1)
!360 = distinct !DISubprogram(name: "Heap_SearchFromTail", scope: !35, file: !35, line: 134, type: !245, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !361, keyInstructions: true)
!361 = !{!362, !363, !364, !365}
!362 = !DILocalVariable(name: "size", arg: 1, scope: !360, file: !35, line: 134, type: !7)
!363 = !DILocalVariable(name: "heap", arg: 2, scope: !360, file: !35, line: 134, type: !7)
!364 = !DILocalVariable(name: "block", scope: !360, file: !35, line: 135, type: !12)
!365 = !DILocalVariable(name: "i", scope: !360, file: !35, line: 136, type: !7)
!366 = !DILocation(line: 0, scope: !360)
!367 = !DILocation(line: 138, column: 14, scope: !368, atomGroup: 2, atomRank: 2)
!368 = distinct !DILexicalBlock(scope: !360, file: !35, line: 138, column: 9)
!369 = !DILocation(line: 138, column: 14, scope: !368, atomGroup: 2, atomRank: 1)
!370 = !DILocalVariable(name: "heap", arg: 1, scope: !371, file: !35, line: 151, type: !7)
!371 = distinct !DISubprogram(name: "Heap_FindFreeFromTail", scope: !35, file: !35, line: 151, type: !245, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !372, keyInstructions: true)
!372 = !{!370, !373, !374, !375}
!373 = !DILocalVariable(name: "size", arg: 2, scope: !371, file: !35, line: 151, type: !7)
!374 = !DILocalVariable(name: "found", scope: !371, file: !35, line: 152, type: !12)
!375 = !DILocalVariable(name: "block", scope: !371, file: !35, line: 153, type: !12)
!376 = !DILocation(line: 0, scope: !371, inlinedAt: !377)
!377 = distinct !DILocation(line: 142, column: 21, scope: !378)
!378 = distinct !DILexicalBlock(scope: !379, file: !35, line: 141, column: 38)
!379 = distinct !DILexicalBlock(scope: !380, file: !35, line: 141, column: 9)
!380 = distinct !DILexicalBlock(scope: !368, file: !35, line: 140, column: 12)
!381 = !DILocation(line: 155, column: 33, scope: !371, inlinedAt: !377)
!382 = !DILocation(line: 0, scope: !104, inlinedAt: !383)
!383 = distinct !DILocation(line: 155, column: 18, scope: !371, inlinedAt: !377)
!384 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !383, atomGroup: 2, atomRank: 2)
!385 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !383, atomGroup: 2, atomRank: 1)
!386 = !DILocation(line: 0, scope: !371, inlinedAt: !387)
!387 = distinct !DILocation(line: 139, column: 17, scope: !388)
!388 = distinct !DILexicalBlock(scope: !368, file: !35, line: 138, column: 20)
!389 = !DILocation(line: 155, column: 33, scope: !371, inlinedAt: !387)
!390 = !DILocation(line: 0, scope: !104, inlinedAt: !391)
!391 = distinct !DILocation(line: 155, column: 18, scope: !371, inlinedAt: !387)
!392 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !391, atomGroup: 2, atomRank: 2)
!393 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !391, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 53, column: 22, scope: !115, inlinedAt: !391)
!395 = !DILocation(line: 53, column: 19, scope: !115, inlinedAt: !391, atomGroup: 3, atomRank: 2)
!396 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !391, atomGroup: 3, atomRank: 1)
!397 = !DILocation(line: 53, column: 48, scope: !115, inlinedAt: !391)
!398 = !DILocation(line: 53, column: 45, scope: !115, inlinedAt: !391, atomGroup: 4, atomRank: 2)
!399 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !391, atomGroup: 4, atomRank: 1)
!400 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !391)
!401 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !391)
!402 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !391, atomGroup: 5, atomRank: 2)
!403 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !387, atomGroup: 66, atomRank: 1)
!404 = distinct !DILexicalBlock(scope: !371, file: !35, line: 155, column: 5)
!405 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !387, atomGroup: 67, atomRank: 1)
!406 = !DILocation(line: 57, column: 12, scope: !104, inlinedAt: !407, atomGroup: 64, atomRank: 1)
!407 = distinct !DILocation(line: 155, scope: !371, inlinedAt: !387)
!408 = !DILocation(line: 156, column: 20, scope: !409, inlinedAt: !387)
!409 = distinct !DILexicalBlock(scope: !410, file: !35, line: 156, column: 13)
!410 = distinct !DILexicalBlock(scope: !404, file: !35, line: 155, column: 93)
!411 = !DILocation(line: 156, column: 25, scope: !409, inlinedAt: !387, atomGroup: 5, atomRank: 2)
!412 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !387, atomGroup: 5, atomRank: 1)
!413 = !DILocation(line: 156, column: 40, scope: !409, inlinedAt: !387)
!414 = !DILocation(line: 156, column: 45, scope: !409, inlinedAt: !387, atomGroup: 6, atomRank: 2)
!415 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !387, atomGroup: 6, atomRank: 1)
!416 = !DILocation(line: 0, scope: !104, inlinedAt: !417)
!417 = distinct !DILocation(line: 155, column: 70, scope: !404, inlinedAt: !387)
!418 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !417, atomGroup: 2, atomRank: 2)
!419 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !417, atomGroup: 2, atomRank: 1)
!420 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !417)
!421 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !417)
!422 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !417, atomGroup: 5, atomRank: 2)
!423 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !387, atomGroup: 3, atomRank: 1)
!424 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !387, atomGroup: 4, atomRank: 1)
!425 = distinct !{!425, !426, !427}
!426 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !387)
!427 = !DILocation(line: 160, column: 5, scope: !371, inlinedAt: !387)
!428 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !383)
!429 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !383)
!430 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !383, atomGroup: 5, atomRank: 2)
!431 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !377, atomGroup: 66, atomRank: 1)
!432 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !377, atomGroup: 67, atomRank: 1)
!433 = !DILocation(line: 57, column: 12, scope: !104, inlinedAt: !434, atomGroup: 64, atomRank: 1)
!434 = distinct !DILocation(line: 155, scope: !371, inlinedAt: !377)
!435 = !DILocation(line: 156, column: 20, scope: !409, inlinedAt: !377)
!436 = !DILocation(line: 156, column: 25, scope: !409, inlinedAt: !377, atomGroup: 5, atomRank: 2)
!437 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !377, atomGroup: 5, atomRank: 1)
!438 = !DILocation(line: 156, column: 40, scope: !409, inlinedAt: !377)
!439 = !DILocation(line: 156, column: 45, scope: !409, inlinedAt: !377, atomGroup: 6, atomRank: 2)
!440 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !377, atomGroup: 6, atomRank: 1)
!441 = !DILocation(line: 0, scope: !104, inlinedAt: !442)
!442 = distinct !DILocation(line: 155, column: 70, scope: !404, inlinedAt: !377)
!443 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !442, atomGroup: 2, atomRank: 2)
!444 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !442, atomGroup: 2, atomRank: 1)
!445 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !442)
!446 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !442)
!447 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !442, atomGroup: 5, atomRank: 2)
!448 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !377, atomGroup: 3, atomRank: 1)
!449 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !377, atomGroup: 4, atomRank: 1)
!450 = distinct !{!450, !451, !452}
!451 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !377)
!452 = !DILocation(line: 160, column: 5, scope: !371, inlinedAt: !377)
!453 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !383, atomGroup: 74, atomRank: 2)
!454 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !383, atomGroup: 74, atomRank: 1)
!455 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !383, atomGroup: 75, atomRank: 2)
!456 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !377, atomGroup: 76, atomRank: 1)
!457 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !377, atomGroup: 77, atomRank: 1)
!458 = !DILocation(line: 57, column: 12, scope: !104, inlinedAt: !434, atomGroup: 78, atomRank: 1)
!459 = !DILocation(line: 156, column: 25, scope: !409, inlinedAt: !377, atomGroup: 79, atomRank: 2)
!460 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !377, atomGroup: 79, atomRank: 1)
!461 = !DILocation(line: 156, column: 45, scope: !409, inlinedAt: !377, atomGroup: 80, atomRank: 2)
!462 = !DILocation(line: 156, column: 30, scope: !409, inlinedAt: !377, atomGroup: 80, atomRank: 1)
!463 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !442, atomGroup: 81, atomRank: 2)
!464 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !442, atomGroup: 81, atomRank: 1)
!465 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !442, atomGroup: 82, atomRank: 2)
!466 = !DILocation(line: 155, column: 56, scope: !404, inlinedAt: !377, atomGroup: 83, atomRank: 1)
!467 = !DILocation(line: 155, column: 5, scope: !371, inlinedAt: !377, atomGroup: 84, atomRank: 1)
!468 = !DILocation(line: 148, column: 12, scope: !360, atomGroup: 13, atomRank: 2)
!469 = !DILocation(line: 148, column: 5, scope: !360, atomGroup: 13, atomRank: 1)
!470 = !DILocation(line: 0, scope: !371)
!471 = !DILocation(line: 155, column: 33, scope: !371)
!472 = !DILocation(line: 0, scope: !104, inlinedAt: !473)
!473 = distinct !DILocation(line: 155, column: 18, scope: !371)
!474 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !473, atomGroup: 2, atomRank: 2)
!475 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !473, atomGroup: 2, atomRank: 1)
!476 = !DILocation(line: 53, column: 22, scope: !115, inlinedAt: !473)
!477 = !DILocation(line: 53, column: 19, scope: !115, inlinedAt: !473, atomGroup: 3, atomRank: 2)
!478 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !473, atomGroup: 3, atomRank: 1)
!479 = !DILocation(line: 53, column: 48, scope: !115, inlinedAt: !473)
!480 = !DILocation(line: 53, column: 45, scope: !115, inlinedAt: !473, atomGroup: 4, atomRank: 2)
!481 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !473, atomGroup: 4, atomRank: 1)
!482 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !473)
!483 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !473)
!484 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !473, atomGroup: 5, atomRank: 2)
!485 = !DILocation(line: 155, column: 56, scope: !404, atomGroup: 66, atomRank: 1)
!486 = !DILocation(line: 155, column: 5, scope: !371, atomGroup: 67, atomRank: 1)
!487 = !DILocation(line: 57, column: 12, scope: !104, inlinedAt: !488, atomGroup: 64, atomRank: 1)
!488 = !DILocation(line: 155, scope: !371)
!489 = !DILocation(line: 156, column: 20, scope: !409)
!490 = !DILocation(line: 156, column: 25, scope: !409, atomGroup: 5, atomRank: 2)
!491 = !DILocation(line: 156, column: 30, scope: !409, atomGroup: 5, atomRank: 1)
!492 = !DILocation(line: 156, column: 40, scope: !409)
!493 = !DILocation(line: 156, column: 45, scope: !409, atomGroup: 6, atomRank: 2)
!494 = !DILocation(line: 156, column: 30, scope: !409, atomGroup: 6, atomRank: 1)
!495 = !DILocation(line: 0, scope: !104, inlinedAt: !496)
!496 = distinct !DILocation(line: 155, column: 70, scope: !404)
!497 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !496, atomGroup: 2, atomRank: 2)
!498 = !DILocation(line: 52, column: 15, scope: !112, inlinedAt: !496, atomGroup: 2, atomRank: 1)
!499 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !496)
!500 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !496)
!501 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !496, atomGroup: 5, atomRank: 2)
!502 = !DILocation(line: 155, column: 56, scope: !404, atomGroup: 3, atomRank: 1)
!503 = !DILocation(line: 155, column: 5, scope: !371, atomGroup: 4, atomRank: 1)
!504 = distinct !{!504, !505, !506}
!505 = !DILocation(line: 155, column: 5, scope: !371)
!506 = !DILocation(line: 160, column: 5, scope: !371)
!507 = !DILocation(line: 161, column: 12, scope: !371, atomGroup: 12, atomRank: 2)
!508 = !DILocation(line: 161, column: 5, scope: !371, atomGroup: 12, atomRank: 1)
!509 = distinct !DISubprogram(name: "Heap_AllocBlock", scope: !35, file: !35, line: 164, type: !510, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !512, keyInstructions: true)
!510 = !DISubroutineType(types: !511)
!511 = !{!38, !7, !3, !7, !7}
!512 = !{!513, !514, !515, !516, !517, !518, !519}
!513 = !DILocalVariable(name: "size", arg: 1, scope: !509, file: !35, line: 164, type: !7)
!514 = !DILocalVariable(name: "align", arg: 2, scope: !509, file: !35, line: 164, type: !3)
!515 = !DILocalVariable(name: "fromTail", arg: 3, scope: !509, file: !35, line: 164, type: !7)
!516 = !DILocalVariable(name: "heap", arg: 4, scope: !509, file: !35, line: 164, type: !7)
!517 = !DILocalVariable(name: "block", scope: !509, file: !35, line: 165, type: !12)
!518 = !DILocalVariable(name: "free", scope: !509, file: !35, line: 166, type: !12)
!519 = !DILocalVariable(name: "need", scope: !509, file: !35, line: 167, type: !7)
!520 = !DILocation(line: 0, scope: !509)
!521 = !DILocation(line: 169, column: 14, scope: !522, atomGroup: 1, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !509, file: !35, line: 169, column: 9)
!523 = !DILocation(line: 169, column: 14, scope: !522, atomGroup: 1, atomRank: 1)
!524 = !DILocation(line: 172, column: 17, scope: !509)
!525 = !DILocation(line: 172, column: 25, scope: !509, atomGroup: 3, atomRank: 2)
!526 = !DILocation(line: 173, column: 18, scope: !527, atomGroup: 4, atomRank: 2)
!527 = distinct !DILexicalBlock(scope: !509, file: !35, line: 173, column: 9)
!528 = !DILocation(line: 173, column: 18, scope: !527, atomGroup: 4, atomRank: 1)
!529 = !DILocation(line: 174, column: 17, scope: !530, atomGroup: 5, atomRank: 3)
!530 = distinct !DILexicalBlock(scope: !527, file: !35, line: 173, column: 24)
!531 = !DILocation(line: 175, column: 5, scope: !530)
!532 = !DILocation(line: 176, column: 17, scope: !533, atomGroup: 6, atomRank: 3)
!533 = distinct !DILexicalBlock(scope: !527, file: !35, line: 175, column: 12)
!534 = !DILocation(line: 0, scope: !527)
!535 = !DILocation(line: 178, column: 15, scope: !536, atomGroup: 7, atomRank: 2)
!536 = distinct !DILexicalBlock(scope: !509, file: !35, line: 178, column: 9)
!537 = !DILocation(line: 178, column: 15, scope: !536, atomGroup: 7, atomRank: 1)
!538 = !DILocation(line: 181, column: 16, scope: !539)
!539 = distinct !DILexicalBlock(scope: !509, file: !35, line: 181, column: 9)
!540 = !DILocation(line: 181, column: 25, scope: !539)
!541 = !DILocation(line: 181, column: 32, scope: !539, atomGroup: 9, atomRank: 2)
!542 = !DILocation(line: 181, column: 32, scope: !539, atomGroup: 9, atomRank: 1)
!543 = !DILocation(line: 0, scope: !544)
!544 = distinct !DILexicalBlock(scope: !545, file: !35, line: 182, column: 13)
!545 = distinct !DILexicalBlock(scope: !539, file: !35, line: 181, column: 40)
!546 = !DILocation(line: 182, column: 22, scope: !544, atomGroup: 10, atomRank: 1)
!547 = !DILocation(line: 183, column: 46, scope: !548)
!548 = distinct !DILexicalBlock(scope: !544, file: !35, line: 182, column: 28)
!549 = !DILocation(line: 183, column: 21, scope: !548)
!550 = !DILocation(line: 183, column: 18, scope: !548, atomGroup: 11, atomRank: 2)
!551 = !DILocation(line: 184, column: 90, scope: !548)
!552 = !DILocation(line: 184, column: 32, scope: !548)
!553 = !DILocation(line: 184, column: 106, scope: !548)
!554 = !DILocation(line: 184, column: 111, scope: !548)
!555 = !DILocation(line: 0, scope: !45, inlinedAt: !556)
!556 = distinct !DILocation(line: 184, column: 13, scope: !548)
!557 = !DILocation(line: 26, column: 18, scope: !45, inlinedAt: !556, atomGroup: 1, atomRank: 1)
!558 = !DILocation(line: 27, column: 12, scope: !45, inlinedAt: !556)
!559 = !DILocation(line: 27, column: 18, scope: !45, inlinedAt: !556, atomGroup: 2, atomRank: 1)
!560 = !DILocation(line: 28, column: 28, scope: !45, inlinedAt: !556, atomGroup: 3, atomRank: 2)
!561 = !DILocation(line: 28, column: 12, scope: !45, inlinedAt: !556)
!562 = !DILocation(line: 28, column: 21, scope: !45, inlinedAt: !556, atomGroup: 3, atomRank: 1)
!563 = !DILocation(line: 29, column: 12, scope: !45, inlinedAt: !556)
!564 = !DILocation(line: 29, column: 17, scope: !45, inlinedAt: !556, atomGroup: 4, atomRank: 1)
!565 = !DILocation(line: 30, column: 12, scope: !45, inlinedAt: !556)
!566 = !DILocation(line: 30, column: 21, scope: !45, inlinedAt: !556, atomGroup: 5, atomRank: 1)
!567 = !DILocation(line: 31, column: 12, scope: !45, inlinedAt: !556)
!568 = !DILocation(line: 31, column: 17, scope: !45, inlinedAt: !556, atomGroup: 6, atomRank: 1)
!569 = !DILocation(line: 32, column: 12, scope: !45, inlinedAt: !556)
!570 = !DILocation(line: 32, column: 17, scope: !45, inlinedAt: !556, atomGroup: 7, atomRank: 1)
!571 = !DILocation(line: 33, column: 5, scope: !45, inlinedAt: !556)
!572 = !DILocation(line: 33, column: 70, scope: !45, inlinedAt: !556, atomGroup: 8, atomRank: 1)
!573 = !DILocation(line: 185, column: 9, scope: !548)
!574 = !DILocation(line: 187, column: 56, scope: !575)
!575 = distinct !DILexicalBlock(scope: !544, file: !35, line: 185, column: 16)
!576 = !DILocation(line: 187, column: 61, scope: !575)
!577 = !DILocation(line: 187, column: 46, scope: !575)
!578 = !DILocation(line: 187, column: 21, scope: !575)
!579 = !DILocation(line: 187, column: 18, scope: !575, atomGroup: 13, atomRank: 2)
!580 = !DILocation(line: 188, column: 88, scope: !575)
!581 = !DILocation(line: 188, column: 93, scope: !575)
!582 = !DILocation(line: 188, column: 79, scope: !575, atomGroup: 14, atomRank: 2)
!583 = !DILocation(line: 189, column: 28, scope: !575)
!584 = !DILocation(line: 189, column: 28, scope: !575, atomGroup: 15, atomRank: 2)
!585 = !DILocation(line: 189, column: 28, scope: !575, atomGroup: 15, atomRank: 1)
!586 = !DILocation(line: 190, column: 24, scope: !575, atomGroup: 16, atomRank: 1)
!587 = !DILocation(line: 191, column: 13, scope: !575)
!588 = !DILocation(line: 191, column: 83, scope: !575, atomGroup: 17, atomRank: 1)
!589 = !DILocation(line: 196, column: 24, scope: !509)
!590 = !DILocation(line: 194, column: 23, scope: !591)
!591 = distinct !DILexicalBlock(scope: !539, file: !35, line: 193, column: 12)
!592 = !DILocation(line: 194, column: 23, scope: !591, atomGroup: 18, atomRank: 2)
!593 = !DILocation(line: 46, column: 5, scope: !69, inlinedAt: !594)
!594 = distinct !DILocation(line: 196, column: 5, scope: !509)
!595 = !DILocation(line: 0, scope: !539)
!596 = !DILocation(line: 0, scope: !69, inlinedAt: !594)
!597 = !DILocation(line: 0, scope: !34, inlinedAt: !598)
!598 = distinct !DILocation(line: 37, column: 16, scope: !69, inlinedAt: !594)
!599 = !DILocation(line: 22, column: 12, scope: !34, inlinedAt: !598)
!600 = !DILocation(line: 22, column: 12, scope: !34, inlinedAt: !598, atomGroup: 1, atomRank: 2)
!601 = !DILocation(line: 39, column: 18, scope: !69, inlinedAt: !594, atomGroup: 2, atomRank: 1)
!602 = !DILocation(line: 40, column: 12, scope: !69, inlinedAt: !594)
!603 = !DILocation(line: 40, column: 17, scope: !69, inlinedAt: !594, atomGroup: 3, atomRank: 1)
!604 = !DILocation(line: 41, column: 12, scope: !69, inlinedAt: !594)
!605 = !DILocation(line: 41, column: 21, scope: !69, inlinedAt: !594, atomGroup: 4, atomRank: 1)
!606 = !DILocation(line: 42, column: 12, scope: !69, inlinedAt: !594)
!607 = !DILocation(line: 42, column: 18, scope: !69, inlinedAt: !594, atomGroup: 5, atomRank: 1)
!608 = !DILocation(line: 43, column: 12, scope: !69, inlinedAt: !594)
!609 = !DILocation(line: 43, column: 17, scope: !69, inlinedAt: !594, atomGroup: 6, atomRank: 1)
!610 = !DILocation(line: 44, column: 40, scope: !69, inlinedAt: !594)
!611 = !DILocation(line: 44, column: 33, scope: !69, inlinedAt: !594)
!612 = !DILocation(line: 44, column: 49, scope: !69, inlinedAt: !594)
!613 = !DILocation(line: 44, column: 24, scope: !69, inlinedAt: !594, atomGroup: 7, atomRank: 2)
!614 = !DILocation(line: 44, column: 12, scope: !69, inlinedAt: !594)
!615 = !DILocation(line: 44, column: 17, scope: !69, inlinedAt: !594, atomGroup: 7, atomRank: 1)
!616 = !DILocation(line: 45, column: 12, scope: !69, inlinedAt: !594)
!617 = !DILocation(line: 45, column: 21, scope: !69, inlinedAt: !594, atomGroup: 8, atomRank: 1)
!618 = !DILocation(line: 46, column: 70, scope: !69, inlinedAt: !594, atomGroup: 9, atomRank: 1)
!619 = !DILocation(line: 197, column: 5, scope: !509, atomGroup: 19, atomRank: 1)
!620 = !DILocation(line: 198, column: 1, scope: !509, atomGroup: 20, atomRank: 1)
!621 = !DISubprogram(name: "Mem_Align4Rem", scope: !35, file: !35, line: 6, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!622 = distinct !DISubprogram(name: "Heap_FreeBlock", scope: !35, file: !35, line: 200, type: !623, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !625, keyInstructions: true)
!623 = !DISubroutineType(types: !624)
!624 = !{null, !38}
!625 = !{!626, !627, !628, !629}
!626 = !DILocalVariable(name: "block", arg: 1, scope: !622, file: !35, line: 200, type: !38)
!627 = !DILocalVariable(name: "prev", scope: !622, file: !35, line: 201, type: !12)
!628 = !DILocalVariable(name: "next", scope: !622, file: !35, line: 202, type: !12)
!629 = !DILocalVariable(name: "merge", scope: !622, file: !35, line: 203, type: !7)
!630 = !DILocation(line: 0, scope: !622)
!631 = !DILocation(line: 205, column: 38, scope: !622)
!632 = !DILocation(line: 0, scope: !45, inlinedAt: !633)
!633 = distinct !DILocation(line: 205, column: 5, scope: !622)
!634 = !DILocation(line: 26, column: 18, scope: !45, inlinedAt: !633, atomGroup: 1, atomRank: 1)
!635 = !DILocation(line: 27, column: 12, scope: !45, inlinedAt: !633)
!636 = !DILocation(line: 27, column: 18, scope: !45, inlinedAt: !633, atomGroup: 2, atomRank: 1)
!637 = !DILocation(line: 28, column: 28, scope: !45, inlinedAt: !633, atomGroup: 3, atomRank: 2)
!638 = !DILocation(line: 28, column: 12, scope: !45, inlinedAt: !633)
!639 = !DILocation(line: 28, column: 21, scope: !45, inlinedAt: !633, atomGroup: 3, atomRank: 1)
!640 = !DILocation(line: 29, column: 12, scope: !45, inlinedAt: !633)
!641 = !DILocation(line: 29, column: 17, scope: !45, inlinedAt: !633, atomGroup: 4, atomRank: 1)
!642 = !DILocation(line: 30, column: 12, scope: !45, inlinedAt: !633)
!643 = !DILocation(line: 30, column: 21, scope: !45, inlinedAt: !633, atomGroup: 5, atomRank: 1)
!644 = !DILocation(line: 32, column: 12, scope: !45, inlinedAt: !633)
!645 = !DILocation(line: 32, column: 17, scope: !45, inlinedAt: !633, atomGroup: 7, atomRank: 1)
!646 = !DILocation(line: 33, column: 5, scope: !45, inlinedAt: !633)
!647 = !DILocation(line: 33, column: 70, scope: !45, inlinedAt: !633, atomGroup: 8, atomRank: 1)
!648 = !DILocation(line: 0, scope: !104, inlinedAt: !649)
!649 = distinct !DILocation(line: 206, column: 12, scope: !622)
!650 = !DILocation(line: 53, column: 22, scope: !115, inlinedAt: !649)
!651 = !DILocation(line: 53, column: 19, scope: !115, inlinedAt: !649, atomGroup: 3, atomRank: 2)
!652 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !649, atomGroup: 3, atomRank: 1)
!653 = !DILocation(line: 53, column: 48, scope: !115, inlinedAt: !649)
!654 = !DILocation(line: 53, column: 45, scope: !115, inlinedAt: !649, atomGroup: 4, atomRank: 2)
!655 = !DILocation(line: 53, column: 36, scope: !115, inlinedAt: !649, atomGroup: 4, atomRank: 1)
!656 = !DILocation(line: 54, column: 80, scope: !123, inlinedAt: !649)
!657 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !649)
!658 = !DILocation(line: 54, column: 78, scope: !123, inlinedAt: !649, atomGroup: 5, atomRank: 2)
!659 = !DILocation(line: 55, column: 9, scope: !123, inlinedAt: !649)
!660 = !DILocation(line: 0, scope: !130, inlinedAt: !661)
!661 = distinct !DILocation(line: 207, column: 12, scope: !622)
!662 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !661, atomGroup: 3, atomRank: 2)
!663 = !DILocation(line: 65, column: 22, scope: !144, inlinedAt: !661)
!664 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !661, atomGroup: 4, atomRank: 2)
!665 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !661, atomGroup: 4, atomRank: 1)
!666 = !DILocation(line: 208, column: 14, scope: !667, atomGroup: 4, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !622, file: !35, line: 208, column: 9)
!668 = !DILocation(line: 208, column: 14, scope: !667, atomGroup: 4, atomRank: 1)
!669 = !DILocation(line: 209, column: 23, scope: !670)
!670 = distinct !DILexicalBlock(scope: !667, file: !35, line: 208, column: 20)
!671 = !DILocation(line: 209, column: 28, scope: !670, atomGroup: 5, atomRank: 3)
!672 = !DILocation(line: 209, column: 28, scope: !670, atomGroup: 5, atomRank: 2)
!673 = !DILocation(line: 210, column: 5, scope: !670)
!674 = !DILocation(line: 211, column: 14, scope: !675, atomGroup: 6, atomRank: 2)
!675 = distinct !DILexicalBlock(scope: !622, file: !35, line: 211, column: 9)
!676 = !DILocation(line: 211, column: 19, scope: !675, atomGroup: 6, atomRank: 1)
!677 = !DILocation(line: 211, column: 28, scope: !675)
!678 = !DILocation(line: 211, column: 33, scope: !675, atomGroup: 7, atomRank: 2)
!679 = !DILocation(line: 211, column: 19, scope: !675, atomGroup: 7, atomRank: 1)
!680 = !DILocation(line: 214, column: 5, scope: !622, atomGroup: 9, atomRank: 1)
!681 = !DILocation(line: 218, column: 15, scope: !682)
!682 = distinct !DILexicalBlock(scope: !622, file: !35, line: 214, column: 20)
!683 = !DILocation(line: 218, column: 20, scope: !682)
!684 = !DILocation(line: 218, column: 20, scope: !682, atomGroup: 10, atomRank: 2)
!685 = !DILocation(line: 218, column: 20, scope: !682, atomGroup: 10, atomRank: 1)
!686 = !DILocation(line: 219, column: 34, scope: !682)
!687 = !DILocation(line: 219, column: 15, scope: !682)
!688 = !DILocation(line: 219, column: 24, scope: !682)
!689 = !DILocation(line: 219, column: 24, scope: !682, atomGroup: 11, atomRank: 2)
!690 = !DILocation(line: 219, column: 24, scope: !682, atomGroup: 11, atomRank: 1)
!691 = !DILocation(line: 220, column: 9, scope: !682)
!692 = !DILocation(line: 221, column: 9, scope: !682, atomGroup: 13, atomRank: 1)
!693 = !DILocation(line: 223, column: 30, scope: !682)
!694 = !DILocation(line: 223, column: 21, scope: !682, atomGroup: 14, atomRank: 2)
!695 = !DILocation(line: 223, column: 21, scope: !682, atomGroup: 14, atomRank: 1)
!696 = !DILocation(line: 224, column: 34, scope: !682)
!697 = !DILocation(line: 224, column: 25, scope: !682)
!698 = !DILocation(line: 224, column: 25, scope: !682, atomGroup: 15, atomRank: 2)
!699 = !DILocation(line: 224, column: 25, scope: !682, atomGroup: 15, atomRank: 1)
!700 = !DILocation(line: 225, column: 9, scope: !682)
!701 = !DILocation(line: 226, column: 9, scope: !682, atomGroup: 17, atomRank: 1)
!702 = !DILocation(line: 228, column: 43, scope: !682)
!703 = !DILocation(line: 228, column: 35, scope: !682)
!704 = !DILocation(line: 228, column: 15, scope: !682)
!705 = !DILocation(line: 228, column: 20, scope: !682)
!706 = !DILocation(line: 228, column: 20, scope: !682, atomGroup: 18, atomRank: 2)
!707 = !DILocation(line: 228, column: 20, scope: !682, atomGroup: 18, atomRank: 1)
!708 = !DILocation(line: 229, column: 34, scope: !682)
!709 = !DILocation(line: 229, column: 47, scope: !682)
!710 = !DILocation(line: 229, column: 39, scope: !682)
!711 = !DILocation(line: 229, column: 15, scope: !682)
!712 = !DILocation(line: 229, column: 24, scope: !682)
!713 = !DILocation(line: 229, column: 24, scope: !682, atomGroup: 19, atomRank: 2)
!714 = !DILocation(line: 229, column: 24, scope: !682, atomGroup: 19, atomRank: 1)
!715 = !DILocation(line: 230, column: 9, scope: !682)
!716 = !DILocation(line: 231, column: 9, scope: !682, atomGroup: 21, atomRank: 1)
!717 = !DILocation(line: 0, scope: !682)
!718 = !DILocation(line: 233, column: 1, scope: !622, atomGroup: 22, atomRank: 1)
!719 = distinct !DISubprogram(name: "Heap_Init", scope: !35, file: !35, line: 235, type: !153, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!720 = !DILocation(line: 236, column: 21, scope: !719, atomGroup: 1, atomRank: 1)
!721 = !DILocation(line: 237, column: 20, scope: !719, atomGroup: 2, atomRank: 1)
!722 = !DILocation(line: 238, column: 22, scope: !719, atomGroup: 3, atomRank: 1)
!723 = !DILocation(line: 0, scope: !152, inlinedAt: !724)
!724 = distinct !DILocation(line: 239, column: 5, scope: !719)
!725 = !DILocation(line: 76, column: 13, scope: !152, inlinedAt: !724)
!726 = !DILocation(line: 76, column: 10, scope: !152, inlinedAt: !724, atomGroup: 2, atomRank: 2)
!727 = !DILocation(line: 77, column: 13, scope: !152, inlinedAt: !724, atomGroup: 3, atomRank: 3)
!728 = !DILocation(line: 77, column: 13, scope: !152, inlinedAt: !724, atomGroup: 3, atomRank: 2)
!729 = !DILocation(line: 78, column: 18, scope: !152, inlinedAt: !724, atomGroup: 4, atomRank: 1)
!730 = !DILocation(line: 79, column: 77, scope: !152, inlinedAt: !724, atomGroup: 5, atomRank: 2)
!731 = !DILocation(line: 79, column: 17, scope: !152, inlinedAt: !724, atomGroup: 5, atomRank: 1)
!732 = !DILocation(line: 80, column: 19, scope: !152, inlinedAt: !724, atomGroup: 6, atomRank: 1)
!733 = !DILocation(line: 0, scope: !45, inlinedAt: !734)
!734 = distinct !DILocation(line: 81, column: 5, scope: !152, inlinedAt: !724)
!735 = !DILocation(line: 26, column: 18, scope: !45, inlinedAt: !734, atomGroup: 1, atomRank: 1)
!736 = !DILocation(line: 27, column: 12, scope: !45, inlinedAt: !734)
!737 = !DILocation(line: 27, column: 18, scope: !45, inlinedAt: !734, atomGroup: 2, atomRank: 1)
!738 = !DILocation(line: 28, column: 28, scope: !45, inlinedAt: !734, atomGroup: 3, atomRank: 2)
!739 = !DILocation(line: 28, column: 12, scope: !45, inlinedAt: !734)
!740 = !DILocation(line: 28, column: 21, scope: !45, inlinedAt: !734, atomGroup: 3, atomRank: 1)
!741 = !DILocation(line: 29, column: 12, scope: !45, inlinedAt: !734)
!742 = !DILocation(line: 29, column: 17, scope: !45, inlinedAt: !734, atomGroup: 4, atomRank: 1)
!743 = !DILocation(line: 30, column: 12, scope: !45, inlinedAt: !734)
!744 = !DILocation(line: 30, column: 21, scope: !45, inlinedAt: !734, atomGroup: 5, atomRank: 1)
!745 = !DILocation(line: 31, column: 12, scope: !45, inlinedAt: !734)
!746 = !DILocation(line: 31, column: 17, scope: !45, inlinedAt: !734, atomGroup: 6, atomRank: 1)
!747 = !DILocation(line: 32, column: 12, scope: !45, inlinedAt: !734)
!748 = !DILocation(line: 32, column: 17, scope: !45, inlinedAt: !734, atomGroup: 7, atomRank: 1)
!749 = !DILocation(line: 33, column: 5, scope: !45, inlinedAt: !734)
!750 = !DILocation(line: 33, column: 70, scope: !45, inlinedAt: !734, atomGroup: 8, atomRank: 1)
!751 = !DILocation(line: 240, column: 1, scope: !719, atomGroup: 4, atomRank: 1)
!752 = distinct !DISubprogram(name: "Heap_Alloc", scope: !35, file: !35, line: 242, type: !753, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !755, keyInstructions: true)
!753 = !DISubroutineType(types: !754)
!754 = !{!192, !7, !3, !7, !7}
!755 = !{!756, !757, !758, !759, !760, !761}
!756 = !DILocalVariable(name: "size", arg: 1, scope: !752, file: !35, line: 242, type: !7)
!757 = !DILocalVariable(name: "align", arg: 2, scope: !752, file: !35, line: 242, type: !3)
!758 = !DILocalVariable(name: "fromTail", arg: 3, scope: !752, file: !35, line: 242, type: !7)
!759 = !DILocalVariable(name: "heap", arg: 4, scope: !752, file: !35, line: 242, type: !7)
!760 = !DILocalVariable(name: "block", scope: !752, file: !35, line: 243, type: !12)
!761 = !DILocalVariable(name: "data", scope: !752, file: !35, line: 244, type: !25)
!762 = !DILocation(line: 0, scope: !752)
!763 = !DILocation(line: 243, column: 40, scope: !752, atomGroup: 1, atomRank: 3)
!764 = !DILocation(line: 243, column: 40, scope: !752, atomGroup: 1, atomRank: 2)
!765 = !DILocation(line: 246, column: 15, scope: !766, atomGroup: 3, atomRank: 2)
!766 = distinct !DILexicalBlock(scope: !752, file: !35, line: 246, column: 9)
!767 = !DILocation(line: 246, column: 15, scope: !766, atomGroup: 3, atomRank: 1)
!768 = !DILocation(line: 247, column: 47, scope: !769)
!769 = distinct !DILexicalBlock(scope: !766, file: !35, line: 246, column: 21)
!770 = !DILocation(line: 247, column: 47, scope: !769, atomGroup: 4, atomRank: 3)
!771 = !DILocation(line: 247, column: 16, scope: !769, atomGroup: 4, atomRank: 2)
!772 = !DILocation(line: 248, column: 5, scope: !769)
!773 = !DILocation(line: 249, column: 12, scope: !752, atomGroup: 6, atomRank: 2)
!774 = !DILocation(line: 249, column: 5, scope: !752, atomGroup: 6, atomRank: 1)
!775 = distinct !DISubprogram(name: "Heap_Free", scope: !35, file: !35, line: 252, type: !776, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !778, keyInstructions: true)
!776 = !DISubroutineType(types: !777)
!777 = !{null, !192}
!778 = !{!779, !780}
!779 = !DILocalVariable(name: "ptr", arg: 1, scope: !775, file: !35, line: 252, type: !192)
!780 = !DILocalVariable(name: "block", scope: !775, file: !35, line: 253, type: !12)
!781 = !DILocation(line: 0, scope: !775)
!782 = !DILocation(line: 259, column: 30, scope: !783)
!783 = distinct !DILexicalBlock(scope: !784, file: !35, line: 259, column: 13)
!784 = distinct !DILexicalBlock(scope: !775, file: !35, line: 256, column: 5)
!785 = !DILocation(line: 259, column: 13, scope: !783)
!786 = !DILocation(line: 259, column: 13, scope: !783, atomGroup: 1, atomRank: 2)
!787 = !DILocation(line: 259, column: 13, scope: !783, atomGroup: 1, atomRank: 1)
!788 = !DILocation(line: 0, scope: !193, inlinedAt: !789)
!789 = distinct !DILocation(line: 264, column: 13, scope: !775)
!790 = !DILocation(line: 90, column: 22, scope: !203, inlinedAt: !789, atomGroup: 5, atomRank: 2)
!791 = !DILocation(line: 90, column: 43, scope: !206, inlinedAt: !789, atomGroup: 23, atomRank: 1)
!792 = !DILocation(line: 90, column: 9, scope: !203, inlinedAt: !789, atomGroup: 24, atomRank: 1)
!793 = !DILocation(line: 91, column: 24, scope: !209, inlinedAt: !789)
!794 = !DILocation(line: 91, column: 29, scope: !209, inlinedAt: !789, atomGroup: 8, atomRank: 2)
!795 = !DILocation(line: 91, column: 34, scope: !209, inlinedAt: !789, atomGroup: 8, atomRank: 1)
!796 = !DILocation(line: 91, column: 44, scope: !209, inlinedAt: !789)
!797 = !DILocation(line: 91, column: 49, scope: !209, inlinedAt: !789, atomGroup: 9, atomRank: 2)
!798 = !DILocation(line: 91, column: 34, scope: !209, inlinedAt: !789, atomGroup: 9, atomRank: 1)
!799 = !DILocation(line: 90, column: 72, scope: !206, inlinedAt: !789)
!800 = !DILocation(line: 0, scope: !130, inlinedAt: !801)
!801 = distinct !DILocation(line: 90, column: 57, scope: !206, inlinedAt: !789)
!802 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !801, atomGroup: 2, atomRank: 2)
!803 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !801, atomGroup: 2, atomRank: 1)
!804 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !801)
!805 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !801, atomGroup: 3, atomRank: 3)
!806 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !801, atomGroup: 3, atomRank: 2)
!807 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !801, atomGroup: 4, atomRank: 2)
!808 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !801, atomGroup: 4, atomRank: 1)
!809 = distinct !{!809, !810, !811}
!810 = !DILocation(line: 90, column: 9, scope: !203, inlinedAt: !789)
!811 = !DILocation(line: 95, column: 9, scope: !203, inlinedAt: !789)
!812 = !DILocation(line: 90, column: 22, scope: !203, inlinedAt: !789, atomGroup: 27, atomRank: 2)
!813 = !DILocation(line: 90, column: 43, scope: !206, inlinedAt: !789, atomGroup: 28, atomRank: 1)
!814 = !DILocation(line: 90, column: 9, scope: !203, inlinedAt: !789, atomGroup: 29, atomRank: 1)
!815 = !DILocation(line: 91, column: 29, scope: !209, inlinedAt: !789, atomGroup: 30, atomRank: 2)
!816 = !DILocation(line: 91, column: 34, scope: !209, inlinedAt: !789, atomGroup: 30, atomRank: 1)
!817 = !DILocation(line: 91, column: 49, scope: !209, inlinedAt: !789, atomGroup: 31, atomRank: 2)
!818 = !DILocation(line: 91, column: 34, scope: !209, inlinedAt: !789, atomGroup: 31, atomRank: 1)
!819 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !801, atomGroup: 32, atomRank: 2)
!820 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !801, atomGroup: 32, atomRank: 1)
!821 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !801, atomGroup: 33, atomRank: 3)
!822 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !801, atomGroup: 33, atomRank: 2)
!823 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !801, atomGroup: 34, atomRank: 2)
!824 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !801, atomGroup: 34, atomRank: 1)
!825 = distinct !{!825, !810, !811}
!826 = !DILocation(line: 97, column: 12, scope: !193, inlinedAt: !789, atomGroup: 17, atomRank: 2)
!827 = !DILocation(line: 269, column: 5, scope: !775)
!828 = !DILocation(line: 270, column: 1, scope: !775)
!829 = !DILocation(line: 270, column: 1, scope: !775, atomGroup: 5, atomRank: 1)
!830 = !DISubprogram(name: "Port_GameBigFree", scope: !35, file: !35, line: 258, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{!8, !5}
!833 = distinct !DISubprogram(name: "Heap_ReportBadFree", scope: !35, file: !35, line: 343, type: !153, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!834 = !DILocation(line: 344, column: 1, scope: !833, atomGroup: 1, atomRank: 1)
!835 = distinct !DISubprogram(name: "Heap_SetDebug", scope: !35, file: !35, line: 275, type: !836, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !838, keyInstructions: true)
!836 = !DISubroutineType(types: !837)
!837 = !{null, !7, !10}
!838 = !{!839, !840}
!839 = !DILocalVariable(name: "value", arg: 1, scope: !835, file: !35, line: 275, type: !7)
!840 = !DILocalVariable(name: "flag", arg: 2, scope: !835, file: !35, line: 275, type: !10)
!841 = !DILocation(line: 0, scope: !835)
!842 = !DILocalVariable(name: "value", arg: 1, scope: !843, file: !35, line: 280, type: !7)
!843 = distinct !DISubprogram(name: "Heap_SetDebugValue", scope: !35, file: !35, line: 280, type: !844, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !846, keyInstructions: true)
!844 = !DISubroutineType(types: !845)
!845 = !{null, !7}
!846 = !{!842}
!847 = !DILocation(line: 0, scope: !843, inlinedAt: !848)
!848 = distinct !DILocation(line: 276, column: 5, scope: !835)
!849 = !DILocation(line: 281, column: 21, scope: !843, inlinedAt: !848, atomGroup: 1, atomRank: 1)
!850 = !DILocalVariable(name: "flag", arg: 1, scope: !851, file: !35, line: 284, type: !10)
!851 = distinct !DISubprogram(name: "Heap_SetDebugFlag", scope: !35, file: !35, line: 284, type: !852, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !854, keyInstructions: true)
!852 = !DISubroutineType(types: !853)
!853 = !{null, !10}
!854 = !{!850}
!855 = !DILocation(line: 0, scope: !851, inlinedAt: !856)
!856 = distinct !DILocation(line: 277, column: 5, scope: !835)
!857 = !DILocation(line: 285, column: 20, scope: !851, inlinedAt: !856, atomGroup: 1, atomRank: 1)
!858 = !DILocation(line: 278, column: 1, scope: !835, atomGroup: 1, atomRank: 1)
!859 = !DILocation(line: 0, scope: !843)
!860 = !DILocation(line: 281, column: 21, scope: !843, atomGroup: 1, atomRank: 1)
!861 = !DILocation(line: 282, column: 1, scope: !843, atomGroup: 2, atomRank: 1)
!862 = !DILocation(line: 0, scope: !851)
!863 = !DILocation(line: 285, column: 20, scope: !851, atomGroup: 1, atomRank: 1)
!864 = !DILocation(line: 286, column: 1, scope: !851, atomGroup: 2, atomRank: 1)
!865 = distinct !DISubprogram(name: "Heap_GetFreeSize", scope: !35, file: !35, line: 289, type: !866, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !868, keyInstructions: true)
!866 = !DISubroutineType(types: !867)
!867 = !{!7}
!868 = !{!869, !870, !871}
!869 = !DILocalVariable(name: "total", scope: !865, file: !35, line: 290, type: !7)
!870 = !DILocalVariable(name: "block", scope: !865, file: !35, line: 291, type: !12)
!871 = !DILocalVariable(name: "i", scope: !865, file: !35, line: 292, type: !7)
!872 = !DILocation(line: 0, scope: !865)
!873 = !DILocation(line: 295, column: 22, scope: !874, atomGroup: 5, atomRank: 2)
!874 = distinct !DILexicalBlock(scope: !875, file: !35, line: 294, column: 29)
!875 = distinct !DILexicalBlock(scope: !865, file: !35, line: 294, column: 5)
!876 = !DILocation(line: 295, column: 43, scope: !877, atomGroup: 91, atomRank: 1)
!877 = distinct !DILexicalBlock(scope: !874, file: !35, line: 295, column: 9)
!878 = !DILocation(line: 295, column: 9, scope: !874, atomGroup: 92, atomRank: 1)
!879 = !DILocation(line: 296, column: 24, scope: !880)
!880 = distinct !DILexicalBlock(scope: !881, file: !35, line: 296, column: 17)
!881 = distinct !DILexicalBlock(scope: !877, file: !35, line: 295, column: 80)
!882 = !DILocation(line: 296, column: 29, scope: !880, atomGroup: 8, atomRank: 2)
!883 = !DILocation(line: 296, column: 29, scope: !880, atomGroup: 8, atomRank: 1)
!884 = !DILocation(line: 297, column: 33, scope: !885)
!885 = distinct !DILexicalBlock(scope: !880, file: !35, line: 296, column: 35)
!886 = !DILocation(line: 297, column: 23, scope: !885, atomGroup: 9, atomRank: 2)
!887 = !DILocation(line: 298, column: 13, scope: !885)
!888 = !DILocation(line: 295, column: 72, scope: !877)
!889 = !DILocation(line: 0, scope: !130, inlinedAt: !890)
!890 = distinct !DILocation(line: 295, column: 57, scope: !877)
!891 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !890, atomGroup: 2, atomRank: 2)
!892 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !890, atomGroup: 2, atomRank: 1)
!893 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !890)
!894 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !890, atomGroup: 3, atomRank: 3)
!895 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !890, atomGroup: 3, atomRank: 2)
!896 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !890, atomGroup: 4, atomRank: 2)
!897 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !890, atomGroup: 4, atomRank: 1)
!898 = distinct !{!898, !899, !900}
!899 = !DILocation(line: 295, column: 9, scope: !874)
!900 = !DILocation(line: 299, column: 9, scope: !874)
!901 = !DILocation(line: 295, column: 22, scope: !874, atomGroup: 95, atomRank: 2)
!902 = !DILocation(line: 295, column: 43, scope: !877, atomGroup: 96, atomRank: 1)
!903 = !DILocation(line: 295, column: 9, scope: !874, atomGroup: 97, atomRank: 1)
!904 = !DILocation(line: 296, column: 29, scope: !880, atomGroup: 98, atomRank: 2)
!905 = !DILocation(line: 296, column: 29, scope: !880, atomGroup: 98, atomRank: 1)
!906 = !DILocation(line: 297, column: 23, scope: !885, atomGroup: 99, atomRank: 2)
!907 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !890, atomGroup: 100, atomRank: 2)
!908 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !890, atomGroup: 100, atomRank: 1)
!909 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !890, atomGroup: 101, atomRank: 3)
!910 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !890, atomGroup: 101, atomRank: 2)
!911 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !890, atomGroup: 102, atomRank: 2)
!912 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !890, atomGroup: 102, atomRank: 1)
!913 = !DILocation(line: 301, column: 5, scope: !865, atomGroup: 15, atomRank: 1)
!914 = distinct !DISubprogram(name: "Heap_GetUsedSize", scope: !35, file: !35, line: 305, type: !866, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !915, keyInstructions: true)
!915 = !{!916, !917, !918}
!916 = !DILocalVariable(name: "total", scope: !914, file: !35, line: 306, type: !7)
!917 = !DILocalVariable(name: "block", scope: !914, file: !35, line: 307, type: !12)
!918 = !DILocalVariable(name: "i", scope: !914, file: !35, line: 308, type: !7)
!919 = !DILocation(line: 0, scope: !914)
!920 = !DILocation(line: 311, column: 22, scope: !921, atomGroup: 5, atomRank: 2)
!921 = distinct !DILexicalBlock(scope: !922, file: !35, line: 310, column: 29)
!922 = distinct !DILexicalBlock(scope: !914, file: !35, line: 310, column: 5)
!923 = !DILocation(line: 311, column: 43, scope: !924, atomGroup: 112, atomRank: 1)
!924 = distinct !DILexicalBlock(scope: !921, file: !35, line: 311, column: 9)
!925 = !DILocation(line: 311, column: 9, scope: !921, atomGroup: 113, atomRank: 1)
!926 = !DILocation(line: 312, column: 24, scope: !927)
!927 = distinct !DILexicalBlock(scope: !928, file: !35, line: 312, column: 17)
!928 = distinct !DILexicalBlock(scope: !924, file: !35, line: 311, column: 80)
!929 = !DILocation(line: 312, column: 29, scope: !927, atomGroup: 8, atomRank: 2)
!930 = !DILocation(line: 312, column: 29, scope: !927, atomGroup: 8, atomRank: 1)
!931 = !DILocation(line: 313, column: 33, scope: !932)
!932 = distinct !DILexicalBlock(scope: !927, file: !35, line: 312, column: 35)
!933 = !DILocation(line: 313, column: 23, scope: !932, atomGroup: 9, atomRank: 2)
!934 = !DILocation(line: 314, column: 13, scope: !932)
!935 = !DILocation(line: 311, column: 72, scope: !924)
!936 = !DILocation(line: 0, scope: !130, inlinedAt: !937)
!937 = distinct !DILocation(line: 311, column: 57, scope: !924)
!938 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !937, atomGroup: 2, atomRank: 2)
!939 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !937, atomGroup: 2, atomRank: 1)
!940 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !937)
!941 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !937, atomGroup: 3, atomRank: 3)
!942 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !937, atomGroup: 3, atomRank: 2)
!943 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !937, atomGroup: 4, atomRank: 2)
!944 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !937, atomGroup: 4, atomRank: 1)
!945 = distinct !{!945, !946, !947}
!946 = !DILocation(line: 311, column: 9, scope: !921)
!947 = !DILocation(line: 315, column: 9, scope: !921)
!948 = !DILocation(line: 311, column: 22, scope: !921, atomGroup: 116, atomRank: 2)
!949 = !DILocation(line: 311, column: 43, scope: !924, atomGroup: 117, atomRank: 1)
!950 = !DILocation(line: 311, column: 9, scope: !921, atomGroup: 118, atomRank: 1)
!951 = !DILocation(line: 312, column: 29, scope: !927, atomGroup: 119, atomRank: 2)
!952 = !DILocation(line: 312, column: 29, scope: !927, atomGroup: 119, atomRank: 1)
!953 = !DILocation(line: 313, column: 23, scope: !932, atomGroup: 120, atomRank: 2)
!954 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !937, atomGroup: 121, atomRank: 2)
!955 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !937, atomGroup: 121, atomRank: 1)
!956 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !937, atomGroup: 122, atomRank: 3)
!957 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !937, atomGroup: 122, atomRank: 2)
!958 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !937, atomGroup: 123, atomRank: 2)
!959 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !937, atomGroup: 123, atomRank: 1)
!960 = !DILocation(line: 317, column: 5, scope: !914, atomGroup: 15, atomRank: 1)
!961 = distinct !DISubprogram(name: "Heap_GetLargestFree", scope: !35, file: !35, line: 321, type: !962, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !964, keyInstructions: true)
!962 = !DISubroutineType(types: !963)
!963 = !{!3}
!964 = !{!965, !966, !967}
!965 = !DILocalVariable(name: "largest", scope: !961, file: !35, line: 322, type: !3)
!966 = !DILocalVariable(name: "block", scope: !961, file: !35, line: 323, type: !12)
!967 = !DILocalVariable(name: "i", scope: !961, file: !35, line: 324, type: !7)
!968 = !DILocation(line: 0, scope: !961)
!969 = !DILocation(line: 327, column: 22, scope: !970, atomGroup: 5, atomRank: 2)
!970 = distinct !DILexicalBlock(scope: !971, file: !35, line: 326, column: 29)
!971 = distinct !DILexicalBlock(scope: !961, file: !35, line: 326, column: 5)
!972 = !DILocation(line: 327, column: 43, scope: !973, atomGroup: 133, atomRank: 1)
!973 = distinct !DILexicalBlock(scope: !970, file: !35, line: 327, column: 9)
!974 = !DILocation(line: 327, column: 9, scope: !970, atomGroup: 134, atomRank: 1)
!975 = !DILocation(line: 328, column: 24, scope: !976)
!976 = distinct !DILexicalBlock(scope: !977, file: !35, line: 328, column: 17)
!977 = distinct !DILexicalBlock(scope: !973, file: !35, line: 327, column: 80)
!978 = !DILocation(line: 328, column: 29, scope: !976, atomGroup: 8, atomRank: 2)
!979 = !DILocation(line: 328, column: 29, scope: !976, atomGroup: 8, atomRank: 1)
!980 = !DILocation(line: 329, column: 43, scope: !981)
!981 = distinct !DILexicalBlock(scope: !982, file: !35, line: 329, column: 21)
!982 = distinct !DILexicalBlock(scope: !976, file: !35, line: 328, column: 35)
!983 = !DILocation(line: 329, column: 29, scope: !981, atomGroup: 9, atomRank: 1)
!984 = !DILocation(line: 327, column: 72, scope: !973)
!985 = !DILocation(line: 0, scope: !130, inlinedAt: !986)
!986 = distinct !DILocation(line: 327, column: 57, scope: !973)
!987 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !986, atomGroup: 2, atomRank: 2)
!988 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !986, atomGroup: 2, atomRank: 1)
!989 = !DILocation(line: 64, column: 84, scope: !139, inlinedAt: !986)
!990 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !986, atomGroup: 3, atomRank: 3)
!991 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !986, atomGroup: 3, atomRank: 2)
!992 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !986, atomGroup: 4, atomRank: 2)
!993 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !986, atomGroup: 4, atomRank: 1)
!994 = distinct !{!994, !995, !996}
!995 = !DILocation(line: 327, column: 9, scope: !970)
!996 = !DILocation(line: 333, column: 9, scope: !970)
!997 = !DILocation(line: 327, column: 22, scope: !970, atomGroup: 137, atomRank: 2)
!998 = !DILocation(line: 327, column: 43, scope: !973, atomGroup: 138, atomRank: 1)
!999 = !DILocation(line: 327, column: 9, scope: !970, atomGroup: 139, atomRank: 1)
!1000 = !DILocation(line: 328, column: 29, scope: !976, atomGroup: 140, atomRank: 2)
!1001 = !DILocation(line: 328, column: 29, scope: !976, atomGroup: 140, atomRank: 1)
!1002 = !DILocation(line: 329, column: 29, scope: !981, atomGroup: 141, atomRank: 1)
!1003 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !986, atomGroup: 142, atomRank: 2)
!1004 = !DILocation(line: 63, column: 15, scope: !136, inlinedAt: !986, atomGroup: 142, atomRank: 1)
!1005 = !DILocation(line: 64, column: 75, scope: !139, inlinedAt: !986, atomGroup: 143, atomRank: 3)
!1006 = !DILocation(line: 64, column: 17, scope: !139, inlinedAt: !986, atomGroup: 143, atomRank: 2)
!1007 = !DILocation(line: 65, column: 19, scope: !144, inlinedAt: !986, atomGroup: 144, atomRank: 2)
!1008 = !DILocation(line: 65, column: 34, scope: !144, inlinedAt: !986, atomGroup: 144, atomRank: 1)
!1009 = !DILocation(line: 335, column: 5, scope: !961, atomGroup: 16, atomRank: 1)
!1010 = distinct !DISubprogram(name: "Heap_GetTotalSize", scope: !35, file: !35, line: 338, type: !866, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1011 = !DILocation(line: 339, column: 12, scope: !1010)
!1012 = !DILocation(line: 339, column: 27, scope: !1010)
!1013 = !DILocation(line: 339, column: 25, scope: !1010, atomGroup: 1, atomRank: 2)
!1014 = !DILocation(line: 339, column: 5, scope: !1010, atomGroup: 1, atomRank: 1)
!1015 = distinct !DISubprogram(name: "Heap_GetStart", scope: !35, file: !35, line: 346, type: !1016, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1018, keyInstructions: true)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{!38, !7}
!1018 = !{!1019}
!1019 = !DILocalVariable(name: "heap", arg: 1, scope: !1015, file: !35, line: 346, type: !7)
!1020 = !DILocation(line: 0, scope: !1015)
!1021 = !DILocation(line: 347, column: 12, scope: !1015)
!1022 = !DILocation(line: 347, column: 12, scope: !1015, atomGroup: 1, atomRank: 3)
!1023 = !DILocation(line: 347, column: 12, scope: !1015, atomGroup: 1, atomRank: 2)
!1024 = !DILocation(line: 347, column: 5, scope: !1015, atomGroup: 1, atomRank: 1)
!1025 = distinct !DISubprogram(name: "Heap_GetEnd", scope: !35, file: !35, line: 350, type: !1016, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1026, keyInstructions: true)
!1026 = !{!1027}
!1027 = !DILocalVariable(name: "heap", arg: 1, scope: !1025, file: !35, line: 350, type: !7)
!1028 = !DILocation(line: 0, scope: !1025)
!1029 = !DILocation(line: 351, column: 12, scope: !1025)
!1030 = !DILocation(line: 351, column: 12, scope: !1025, atomGroup: 1, atomRank: 3)
!1031 = !DILocation(line: 351, column: 12, scope: !1025, atomGroup: 1, atomRank: 2)
!1032 = !DILocation(line: 351, column: 5, scope: !1025, atomGroup: 1, atomRank: 1)
!1033 = distinct !DISubprogram(name: "Heap_GetSize", scope: !35, file: !35, line: 354, type: !1034, scopeLine: 354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1036, keyInstructions: true)
!1034 = !DISubroutineType(types: !1035)
!1035 = !{!7, !7}
!1036 = !{!1037}
!1037 = !DILocalVariable(name: "heap", arg: 1, scope: !1033, file: !35, line: 354, type: !7)
!1038 = !DILocation(line: 0, scope: !1033)
!1039 = !DILocation(line: 355, column: 12, scope: !1033)
!1040 = !DILocation(line: 355, column: 12, scope: !1033, atomGroup: 1, atomRank: 2)
!1041 = !DILocation(line: 355, column: 5, scope: !1033, atomGroup: 1, atomRank: 1)
!1042 = distinct !DISubprogram(name: "Heap_GetUnk70", scope: !35, file: !35, line: 358, type: !1034, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1043, keyInstructions: true)
!1043 = !{!1044}
!1044 = !DILocalVariable(name: "heap", arg: 1, scope: !1042, file: !35, line: 358, type: !7)
!1045 = !DILocation(line: 0, scope: !1042)
!1046 = !DILocation(line: 359, column: 12, scope: !1042)
!1047 = !DILocation(line: 359, column: 12, scope: !1042, atomGroup: 1, atomRank: 2)
!1048 = !DILocation(line: 359, column: 5, scope: !1042, atomGroup: 1, atomRank: 1)
!1049 = distinct !DISubprogram(name: "Heap_GetUnk78", scope: !35, file: !35, line: 362, type: !1034, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1050, keyInstructions: true)
!1050 = !{!1051}
!1051 = !DILocalVariable(name: "heap", arg: 1, scope: !1049, file: !35, line: 362, type: !7)
!1052 = !DILocation(line: 0, scope: !1049)
!1053 = !DILocation(line: 363, column: 12, scope: !1049)
!1054 = !DILocation(line: 363, column: 12, scope: !1049, atomGroup: 1, atomRank: 2)
!1055 = !DILocation(line: 363, column: 5, scope: !1049, atomGroup: 1, atomRank: 1)
