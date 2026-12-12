; ModuleID = '/src/src/sys/list.c'
source_filename = "/src/src/sys/list.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @List_Copy(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !37, !DIExpression(), !39)
    #dbg_value(ptr %1, !38, !DIExpression(), !39)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !40
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !41
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !42
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !43
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !44
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !45
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !46
  %8 = load i32, ptr %7, align 4, !dbg !47
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !48
  store i32 %8, ptr %9, align 4, !dbg !49
  ret void, !dbg !50
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @SList_Copy(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !51 {
    #dbg_value(ptr %0, !72, !DIExpression(), !74)
    #dbg_value(ptr %1, !73, !DIExpression(), !74)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !75
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !76
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !77
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !78
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !79
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !80
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !81
  %8 = load i32, ptr %7, align 4, !dbg !82
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !83
  store i32 %8, ptr %9, align 4, !dbg !84
  ret void, !dbg !85
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @List_Init(ptr noundef writeonly captures(none) initializes((0, 12)) %0) local_unnamed_addr #1 !dbg !86 {
    #dbg_value(ptr %0, !90, !DIExpression(), !91)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !92
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !93
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !94
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !95
  store i32 0, ptr %3, align 4, !dbg !96
  ret void, !dbg !97
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @List_GetHead(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !98 {
    #dbg_value(ptr %0, !103, !DIExpression(), !105)
    #dbg_value(ptr addrspace(271) null, !104, !DIExpression(), !105)
  %2 = icmp eq ptr %0, null, !dbg !106
  br i1 %2, label %5, label %3, !dbg !108

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !109
    #dbg_value(ptr addrspace(271) %4, !104, !DIExpression(), !105)
  br label %5, !dbg !111

5:                                                ; preds = %3, %1
  %6 = phi ptr addrspace(271) [ %4, %3 ], [ null, %1 ], !dbg !105
    #dbg_value(ptr addrspace(271) %6, !104, !DIExpression(), !105)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !112
  ret ptr %7, !dbg !113
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @List_GetTail(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !114 {
    #dbg_value(ptr %0, !116, !DIExpression(), !118)
    #dbg_value(ptr addrspace(271) null, !117, !DIExpression(), !118)
  %2 = icmp eq ptr %0, null, !dbg !119
  br i1 %2, label %6, label %3, !dbg !121

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !122
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !124
    #dbg_value(ptr addrspace(271) %5, !117, !DIExpression(), !118)
  br label %6, !dbg !125

6:                                                ; preds = %3, %1
  %7 = phi ptr addrspace(271) [ %5, %3 ], [ null, %1 ], !dbg !118
    #dbg_value(ptr addrspace(271) %7, !117, !DIExpression(), !118)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !126
  ret ptr %8, !dbg !127
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @List_GetCount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !128 {
    #dbg_value(ptr %0, !132, !DIExpression(), !134)
    #dbg_value(i32 0, !133, !DIExpression(), !134)
  %2 = icmp eq ptr %0, null, !dbg !135
  br i1 %2, label %6, label %3, !dbg !137

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !138
  %5 = load i32, ptr %4, align 4, !dbg !140
    #dbg_value(i32 %5, !133, !DIExpression(), !134)
  br label %6, !dbg !141

6:                                                ; preds = %3, %1
  %7 = phi i32 [ %5, %3 ], [ 0, %1 ], !dbg !134
    #dbg_value(i32 %7, !133, !DIExpression(), !134)
  ret i32 %7, !dbg !142
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @List_PushFront(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #3 !dbg !143 {
    #dbg_value(ptr %0, !147, !DIExpression(), !149)
    #dbg_value(ptr %1, !148, !DIExpression(), !149)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !150
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !152
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !153
  br i1 %4, label %9, label %6, !dbg !154

6:                                                ; preds = %2
  store ptr addrspace(271) %5, ptr addrspace(271) %3, align 4, !dbg !155
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !157
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !158
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !159
  store ptr addrspace(271) %7, ptr %8, align 4, !dbg !160
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !161
  br label %12, !dbg !162

9:                                                ; preds = %2
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !163
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !165
  store ptr addrspace(271) %5, ptr %10, align 4, !dbg !166
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !167
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !168
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !169
  br label %12

12:                                               ; preds = %9, %6
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !170
  %14 = load i32, ptr %13, align 4, !dbg !171
  %15 = add nsw i32 %14, 1, !dbg !172
  store i32 %15, ptr %13, align 4, !dbg !173
  ret void, !dbg !174
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @List_PushBack(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #3 !dbg !175 {
    #dbg_value(ptr %0, !177, !DIExpression(), !179)
    #dbg_value(ptr %1, !178, !DIExpression(), !179)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !180
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !182
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !183
  br i1 %4, label %12, label %6, !dbg !184

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !185
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !185
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !187
  store ptr addrspace(271) %5, ptr addrspace(271) %9, align 4, !dbg !188
  %10 = load ptr addrspace(271), ptr %7, align 4, !dbg !189
  store ptr addrspace(271) %10, ptr %1, align 4, !dbg !190
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !191
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !192
  store ptr addrspace(271) %5, ptr %7, align 4, !dbg !193
  br label %15, !dbg !194

12:                                               ; preds = %2
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !195
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !197
  store ptr addrspace(271) %5, ptr %13, align 4, !dbg !198
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !199
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !200
  store ptr addrspace(271) null, ptr %14, align 4, !dbg !201
  br label %15

15:                                               ; preds = %12, %6
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !202
  %17 = load i32, ptr %16, align 4, !dbg !203
  %18 = add nsw i32 %17, 1, !dbg !204
  store i32 %18, ptr %16, align 4, !dbg !205
  ret void, !dbg !206
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @List_PrependList(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 !dbg !207 {
    #dbg_value(ptr %0, !209, !DIExpression(), !214)
    #dbg_value(ptr %1, !210, !DIExpression(), !214)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !215
    #dbg_value(ptr addrspace(271) %3, !211, !DIExpression(), !214)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !216
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !217
    #dbg_value(ptr addrspace(271) %5, !212, !DIExpression(), !214)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !218
  %7 = load i32, ptr %6, align 4, !dbg !219
    #dbg_value(i32 %7, !213, !DIExpression(), !214)
  %8 = icmp eq i32 %7, 0, !dbg !220
  br i1 %8, label %24, label %9, !dbg !222

9:                                                ; preds = %2
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !223
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !226
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !227
  br i1 %11, label %18, label %13, !dbg !228

13:                                               ; preds = %9
  store ptr addrspace(271) %5, ptr addrspace(271) %10, align 4, !dbg !229
  %14 = load ptr addrspace(271), ptr %0, align 4, !dbg !231
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !232
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !233
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !234
  %16 = load i32, ptr %12, align 4, !dbg !235
  %17 = add nsw i32 %16, %7, !dbg !236
  br label %22, !dbg !237

18:                                               ; preds = %9
    #dbg_value(ptr %0, !37, !DIExpression(), !238)
    #dbg_value(ptr %1, !38, !DIExpression(), !238)
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !241
  %19 = load ptr addrspace(271), ptr %4, align 4, !dbg !242
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !243
  store ptr addrspace(271) %19, ptr %20, align 4, !dbg !244
  %21 = load i32, ptr %6, align 4, !dbg !245
  br label %22

22:                                               ; preds = %18, %13
  %23 = phi i32 [ %21, %18 ], [ %17, %13 ]
  store i32 %23, ptr %12, align 4, !dbg !227
    #dbg_value(ptr %1, !90, !DIExpression(), !246)
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !248
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !249
  store i32 0, ptr %6, align 4, !dbg !250
  br label %24, !dbg !251

24:                                               ; preds = %22, %2
  ret void, !dbg !252
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @List_AppendList(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 !dbg !253 {
    #dbg_value(ptr %0, !255, !DIExpression(), !260)
    #dbg_value(ptr %1, !256, !DIExpression(), !260)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !261
    #dbg_value(ptr addrspace(271) %3, !257, !DIExpression(), !260)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !262
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !263
    #dbg_value(ptr addrspace(271) %5, !258, !DIExpression(), !260)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !264
  %7 = load i32, ptr %6, align 4, !dbg !265
    #dbg_value(i32 %7, !259, !DIExpression(), !260)
  %8 = icmp eq i32 %7, 0, !dbg !266
  br i1 %8, label %26, label %9, !dbg !268

9:                                                ; preds = %2
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !269
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !272
  br i1 %11, label %20, label %12, !dbg !273

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !274
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !274
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !276
  store ptr addrspace(271) %3, ptr addrspace(271) %15, align 4, !dbg !277
  %16 = load ptr addrspace(271), ptr %13, align 4, !dbg !278
  store ptr addrspace(271) %16, ptr addrspace(271) %3, align 4, !dbg !279
  store ptr addrspace(271) %5, ptr %13, align 4, !dbg !280
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !281
  %18 = load i32, ptr %17, align 4, !dbg !282
  %19 = add nsw i32 %18, %7, !dbg !283
  store i32 %19, ptr %17, align 4, !dbg !284
  br label %25, !dbg !285

20:                                               ; preds = %9
    #dbg_value(ptr %0, !37, !DIExpression(), !286)
    #dbg_value(ptr %1, !38, !DIExpression(), !286)
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !289
  %21 = load ptr addrspace(271), ptr %4, align 4, !dbg !290
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !291
  store ptr addrspace(271) %21, ptr %22, align 4, !dbg !292
  %23 = load i32, ptr %6, align 4, !dbg !293
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !294
  store i32 %23, ptr %24, align 4, !dbg !295
  br label %25

25:                                               ; preds = %20, %12
    #dbg_value(ptr %1, !90, !DIExpression(), !296)
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !298
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !299
  store i32 0, ptr %6, align 4, !dbg !300
  br label %26, !dbg !301

26:                                               ; preds = %25, %2
  ret void, !dbg !302
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @List_InsertBefore(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3 !dbg !303 {
    #dbg_value(ptr %0, !307, !DIExpression(), !310)
    #dbg_value(ptr %1, !308, !DIExpression(), !310)
    #dbg_value(ptr %2, !309, !DIExpression(), !310)
  %4 = icmp eq ptr %1, null, !dbg !311
  br i1 %4, label %32, label %5, !dbg !313

5:                                                ; preds = %3
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !314
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !317
  %8 = icmp eq ptr addrspace(271) %6, %7, !dbg !318
  br i1 %8, label %9, label %18, !dbg !319

9:                                                ; preds = %5
    #dbg_value(ptr %0, !147, !DIExpression(), !320)
    #dbg_value(ptr %2, !148, !DIExpression(), !320)
  %10 = icmp eq ptr addrspace(271) %6, null, !dbg !323
  %11 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !324
  br i1 %10, label %15, label %12, !dbg !325

12:                                               ; preds = %9
  store ptr addrspace(271) %11, ptr addrspace(271) %6, align 4, !dbg !326
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !327
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !328
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !329
  store ptr addrspace(271) %13, ptr %14, align 4, !dbg !330
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !331
  br label %28, !dbg !332

15:                                               ; preds = %9
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !333
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !334
  store ptr addrspace(271) %11, ptr %16, align 4, !dbg !335
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !336
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !337
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !338
  br label %28

18:                                               ; preds = %5
  %19 = load ptr addrspace(271), ptr %1, align 4, !dbg !339
  store ptr addrspace(271) %19, ptr %2, align 4, !dbg !341
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !342
  store ptr addrspace(271) %7, ptr %20, align 4, !dbg !343
  %21 = load ptr addrspace(271), ptr %1, align 4, !dbg !344
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !346
  br i1 %22, label %26, label %23, !dbg !347

23:                                               ; preds = %18
  %24 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !348
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !350
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !351
  br label %26, !dbg !352

26:                                               ; preds = %18, %23
  %27 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !353
  store ptr addrspace(271) %27, ptr %1, align 4, !dbg !354
  br label %28

28:                                               ; preds = %15, %12, %26
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !355
  %30 = load i32, ptr %29, align 4, !dbg !355
  %31 = add nsw i32 %30, 1, !dbg !355
  store i32 %31, ptr %29, align 4, !dbg !355
  br label %32, !dbg !356

32:                                               ; preds = %28, %3
  ret i32 undef, !dbg !356
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @List_InsertAfter(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #3 !dbg !357 {
    #dbg_value(ptr %0, !359, !DIExpression(), !362)
    #dbg_value(ptr %1, !360, !DIExpression(), !362)
    #dbg_value(ptr %2, !361, !DIExpression(), !362)
  %4 = icmp eq ptr %1, null, !dbg !363
  br i1 %4, label %33, label %5, !dbg !365

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !366
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !366
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !369
  %9 = icmp eq ptr addrspace(271) %7, %8, !dbg !370
  br i1 %9, label %10, label %20, !dbg !371

10:                                               ; preds = %5
    #dbg_value(ptr %0, !177, !DIExpression(), !372)
    #dbg_value(ptr %2, !178, !DIExpression(), !372)
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !375
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !376
  %13 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !377
  br i1 %12, label %18, label %14, !dbg !378

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !379
  store ptr addrspace(271) %13, ptr addrspace(271) %15, align 4, !dbg !380
  %16 = load ptr addrspace(271), ptr %6, align 4, !dbg !381
  store ptr addrspace(271) %16, ptr %2, align 4, !dbg !382
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !383
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !384
  store ptr addrspace(271) %13, ptr %6, align 4, !dbg !385
  br label %29, !dbg !386

18:                                               ; preds = %10
  store ptr addrspace(271) %13, ptr %0, align 4, !dbg !387
  store ptr addrspace(271) %13, ptr %6, align 4, !dbg !388
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !389
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !390
  store ptr addrspace(271) null, ptr %19, align 4, !dbg !391
  br label %29

20:                                               ; preds = %5
  store ptr addrspace(271) %8, ptr %2, align 4, !dbg !392
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !394
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !395
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !396
  store ptr addrspace(271) %22, ptr %23, align 4, !dbg !397
  %24 = icmp eq ptr addrspace(271) %22, null, !dbg !398
  br i1 %24, label %27, label %25, !dbg !400

25:                                               ; preds = %20
  %26 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !401
  store ptr addrspace(271) %26, ptr addrspace(271) %22, align 4, !dbg !403
  br label %27, !dbg !404

27:                                               ; preds = %20, %25
  %28 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !405
  store ptr addrspace(271) %28, ptr %21, align 4, !dbg !406
  br label %29

29:                                               ; preds = %18, %14, %27
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !407
  %31 = load i32, ptr %30, align 4, !dbg !407
  %32 = add nsw i32 %31, 1, !dbg !407
  store i32 %32, ptr %30, align 4, !dbg !407
  br label %33, !dbg !408

33:                                               ; preds = %29, %3
  ret i32 undef, !dbg !408
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef ptr @List_Remove(ptr noundef captures(none) %0, ptr noundef returned captures(address_is_null, ret: address, provenance) %1) local_unnamed_addr #3 !dbg !409 {
    #dbg_value(ptr %0, !413, !DIExpression(), !419)
    #dbg_value(ptr %1, !414, !DIExpression(), !419)
  %3 = icmp eq ptr %1, null, !dbg !420
  br i1 %3, label %21, label %4, !dbg !421

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr %1, align 4, !dbg !422
    #dbg_value(ptr addrspace(271) %5, !415, !DIExpression(), !423)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !424
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !425
    #dbg_value(ptr addrspace(271) %7, !418, !DIExpression(), !423)
  %8 = icmp eq ptr addrspace(271) %5, null, !dbg !426
  br i1 %8, label %9, label %10, !dbg !428

9:                                                ; preds = %4
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !429
  br label %12, !dbg !431

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !432
  store ptr addrspace(271) %7, ptr addrspace(271) %11, align 4, !dbg !434
  br label %12

12:                                               ; preds = %10, %9
  %13 = icmp eq ptr addrspace(271) %7, null, !dbg !435
  br i1 %13, label %14, label %16, !dbg !437

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !438
  store ptr addrspace(271) %5, ptr %15, align 4, !dbg !440
  br label %17, !dbg !441

16:                                               ; preds = %12
  store ptr addrspace(271) %5, ptr addrspace(271) %7, align 4, !dbg !442
  br label %17

17:                                               ; preds = %16, %14
  store ptr addrspace(271) null, ptr %6, align 4, !dbg !444
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !445
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !446
  %19 = load i32, ptr %18, align 4, !dbg !447
  %20 = add nsw i32 %19, -1, !dbg !448
  store i32 %20, ptr %18, align 4, !dbg !449
  br label %21, !dbg !450

21:                                               ; preds = %17, %2
  ret ptr %1, !dbg !451
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @List_PopFront(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !452 {
    #dbg_value(ptr %0, !454, !DIExpression(), !455)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !456
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !457
    #dbg_value(ptr %0, !413, !DIExpression(), !458)
    #dbg_value(ptr %3, !414, !DIExpression(), !458)
  %4 = icmp eq ptr %3, null, !dbg !460
  br i1 %4, label %22, label %5, !dbg !461

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr %3, align 4, !dbg !462
    #dbg_value(ptr addrspace(271) %6, !415, !DIExpression(), !463)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !464
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !465
    #dbg_value(ptr addrspace(271) %8, !418, !DIExpression(), !463)
  %9 = icmp eq ptr addrspace(271) %6, null, !dbg !466
  br i1 %9, label %10, label %11, !dbg !467

10:                                               ; preds = %5
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !468
  br label %13, !dbg !469

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !470
  store ptr addrspace(271) %8, ptr addrspace(271) %12, align 4, !dbg !471
  br label %13

13:                                               ; preds = %11, %10
  %14 = icmp eq ptr addrspace(271) %8, null, !dbg !472
  br i1 %14, label %15, label %17, !dbg !473

15:                                               ; preds = %13
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !474
  store ptr addrspace(271) %6, ptr %16, align 4, !dbg !475
  br label %18, !dbg !476

17:                                               ; preds = %13
  store ptr addrspace(271) %6, ptr addrspace(271) %8, align 4, !dbg !477
  br label %18

18:                                               ; preds = %17, %15
  store ptr addrspace(271) null, ptr %7, align 4, !dbg !478
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !479
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !480
  %20 = load i32, ptr %19, align 4, !dbg !481
  %21 = add nsw i32 %20, -1, !dbg !482
  store i32 %21, ptr %19, align 4, !dbg !483
  br label %22, !dbg !484

22:                                               ; preds = %1, %18
  ret ptr %3, !dbg !485
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @List_PopBack(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !486 {
    #dbg_value(ptr %0, !488, !DIExpression(), !489)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !490
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !490
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !491
    #dbg_value(ptr %0, !413, !DIExpression(), !492)
    #dbg_value(ptr %4, !414, !DIExpression(), !492)
  %5 = icmp eq ptr %4, null, !dbg !494
  br i1 %5, label %22, label %6, !dbg !495

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr %4, align 4, !dbg !496
    #dbg_value(ptr addrspace(271) %7, !415, !DIExpression(), !497)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !498
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !499
    #dbg_value(ptr addrspace(271) %9, !418, !DIExpression(), !497)
  %10 = icmp eq ptr addrspace(271) %7, null, !dbg !500
  br i1 %10, label %11, label %12, !dbg !501

11:                                               ; preds = %6
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !502
  br label %14, !dbg !503

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !504
  store ptr addrspace(271) %9, ptr addrspace(271) %13, align 4, !dbg !505
  br label %14

14:                                               ; preds = %12, %11
  %15 = icmp eq ptr addrspace(271) %9, null, !dbg !506
  br i1 %15, label %16, label %17, !dbg !507

16:                                               ; preds = %14
  store ptr addrspace(271) %7, ptr %2, align 4, !dbg !508
  br label %18, !dbg !509

17:                                               ; preds = %14
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !510
  br label %18

18:                                               ; preds = %17, %16
  store ptr addrspace(271) null, ptr %8, align 4, !dbg !511
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !512
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !513
  %20 = load i32, ptr %19, align 4, !dbg !514
  %21 = add nsw i32 %20, -1, !dbg !515
  store i32 %21, ptr %19, align 4, !dbg !516
  br label %22, !dbg !517

22:                                               ; preds = %1, %18
  ret ptr %4, !dbg !518
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @List_GetPrev(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !519 {
    #dbg_value(ptr %0, !523, !DIExpression(), !525)
    #dbg_value(ptr addrspace(271) null, !524, !DIExpression(), !525)
  %2 = icmp eq ptr %0, null, !dbg !526
  br i1 %2, label %5, label %3, !dbg !528

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !529
    #dbg_value(ptr addrspace(271) %4, !524, !DIExpression(), !525)
  br label %5, !dbg !531

5:                                                ; preds = %3, %1
  %6 = phi ptr addrspace(271) [ %4, %3 ], [ null, %1 ], !dbg !525
    #dbg_value(ptr addrspace(271) %6, !524, !DIExpression(), !525)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !532
  ret ptr %7, !dbg !533
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @List_GetNext(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !534 {
    #dbg_value(ptr %0, !536, !DIExpression(), !538)
    #dbg_value(ptr addrspace(271) null, !537, !DIExpression(), !538)
  %2 = icmp eq ptr %0, null, !dbg !539
  br i1 %2, label %6, label %3, !dbg !541

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !542
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !544
    #dbg_value(ptr addrspace(271) %5, !537, !DIExpression(), !538)
  br label %6, !dbg !545

6:                                                ; preds = %3, %1
  %7 = phi ptr addrspace(271) [ %5, %3 ], [ null, %1 ], !dbg !538
    #dbg_value(ptr addrspace(271) %7, !537, !DIExpression(), !538)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !546
  ret ptr %8, !dbg !547
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @List_Contains(ptr noundef readonly captures(address_is_null) %0, ptr noundef readnone captures(address) %1) local_unnamed_addr #5 !dbg !548 {
    #dbg_value(ptr %0, !552, !DIExpression(), !556)
    #dbg_value(ptr %1, !553, !DIExpression(), !556)
    #dbg_value(i32 0, !554, !DIExpression(), !556)
    #dbg_value(ptr %0, !103, !DIExpression(), !557)
    #dbg_value(ptr addrspace(271) null, !104, !DIExpression(), !557)
  %3 = icmp eq ptr %0, null, !dbg !559
  br i1 %3, label %18, label %4, !dbg !560

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !561
    #dbg_value(ptr addrspace(271) %5, !104, !DIExpression(), !557)
    #dbg_value(ptr addrspace(271) poison, !555, !DIExpression(), !556)
  %6 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !562
  %7 = icmp eq ptr addrspace(271) %5, null, !dbg !566
  br i1 %7, label %18, label %8, !dbg !567

8:                                                ; preds = %4, %14
  %9 = phi ptr addrspace(271) [ %16, %14 ], [ %5, %4 ]
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !568
    #dbg_value(ptr addrspace(271) %9, !555, !DIExpression(), !556)
  %11 = icmp eq ptr addrspace(271) %9, %6, !dbg !569
  br i1 %11, label %18, label %12, !dbg !570

12:                                               ; preds = %8
    #dbg_value(ptr %10, !536, !DIExpression(), !571)
    #dbg_value(ptr addrspace(271) null, !537, !DIExpression(), !571)
  %13 = icmp eq ptr %10, null, !dbg !573
  br i1 %13, label %18, label %14, !dbg !574

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !575
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !576
    #dbg_value(ptr addrspace(271) %16, !537, !DIExpression(), !571)
    #dbg_value(ptr addrspace(271) %16, !555, !DIExpression(), !556)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !577
  br i1 %17, label %18, label %8, !dbg !578, !llvm.loop !579

18:                                               ; preds = %12, %14, %8, %2, %4
  %19 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 0, %12 ], [ 1, %8 ], [ 0, %14 ], !dbg !556
    #dbg_value(i32 %19, !554, !DIExpression(), !556)
  ret i32 %19, !dbg !582
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @SList_Init(ptr noundef writeonly captures(none) initializes((0, 12)) %0) local_unnamed_addr #1 !dbg !583 {
    #dbg_value(ptr %0, !587, !DIExpression(), !588)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !589
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !590
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !591
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !592
  store i32 0, ptr %3, align 4, !dbg !593
  ret void, !dbg !594
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @SList_GetHead(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !595 {
    #dbg_value(ptr %0, !600, !DIExpression(), !602)
    #dbg_value(ptr addrspace(271) null, !601, !DIExpression(), !602)
  %2 = icmp eq ptr %0, null, !dbg !603
  br i1 %2, label %5, label %3, !dbg !605

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !606
    #dbg_value(ptr addrspace(271) %4, !601, !DIExpression(), !602)
  br label %5, !dbg !608

5:                                                ; preds = %3, %1
  %6 = phi ptr addrspace(271) [ %4, %3 ], [ null, %1 ], !dbg !602
    #dbg_value(ptr addrspace(271) %6, !601, !DIExpression(), !602)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !609
  ret ptr %7, !dbg !610
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @SList_GetTail(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !611 {
    #dbg_value(ptr %0, !613, !DIExpression(), !615)
    #dbg_value(ptr addrspace(271) null, !614, !DIExpression(), !615)
  %2 = icmp eq ptr %0, null, !dbg !616
  br i1 %2, label %6, label %3, !dbg !618

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !619
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !621
    #dbg_value(ptr addrspace(271) %5, !614, !DIExpression(), !615)
  br label %6, !dbg !622

6:                                                ; preds = %3, %1
  %7 = phi ptr addrspace(271) [ %5, %3 ], [ null, %1 ], !dbg !615
    #dbg_value(ptr addrspace(271) %7, !614, !DIExpression(), !615)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !623
  ret ptr %8, !dbg !624
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @SList_GetCount(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !625 {
    #dbg_value(ptr %0, !629, !DIExpression(), !631)
    #dbg_value(i32 0, !630, !DIExpression(), !631)
  %2 = icmp eq ptr %0, null, !dbg !632
  br i1 %2, label %6, label %3, !dbg !634

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !635
  %5 = load i32, ptr %4, align 4, !dbg !637
    #dbg_value(i32 %5, !630, !DIExpression(), !631)
  br label %6, !dbg !638

6:                                                ; preds = %3, %1
  %7 = phi i32 [ %5, %3 ], [ 0, %1 ], !dbg !631
    #dbg_value(i32 %7, !630, !DIExpression(), !631)
  ret i32 %7, !dbg !639
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @SList_PushFront(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !640 {
    #dbg_value(ptr %0, !644, !DIExpression(), !646)
    #dbg_value(ptr %1, !645, !DIExpression(), !646)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !647
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !649
  br i1 %4, label %5, label %8, !dbg !650

5:                                                ; preds = %2
  %6 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !651
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !653
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !654
  br label %8

8:                                                ; preds = %2, %5
  %9 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !655
  store ptr addrspace(271) %3, ptr %1, align 4, !dbg !656
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !657
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !658
  %11 = load i32, ptr %10, align 4, !dbg !659
  %12 = add nsw i32 %11, 1, !dbg !660
  store i32 %12, ptr %10, align 4, !dbg !661
  ret void, !dbg !662
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SList_PushBack(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #3 !dbg !663 {
    #dbg_value(ptr %0, !665, !DIExpression(), !667)
    #dbg_value(ptr %1, !666, !DIExpression(), !667)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !668
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !668
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !670
  %6 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !671
  br i1 %5, label %8, label %7, !dbg !672

7:                                                ; preds = %2
  store ptr addrspace(271) %6, ptr addrspace(271) %4, align 4, !dbg !673
  br label %9, !dbg !675

8:                                                ; preds = %2
  store ptr addrspace(271) %6, ptr %0, align 4, !dbg !676
  br label %9

9:                                                ; preds = %8, %7
  %10 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !678
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !679
  store ptr addrspace(271) %10, ptr %3, align 4, !dbg !680
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !681
  %12 = load i32, ptr %11, align 4, !dbg !682
  %13 = add nsw i32 %12, 1, !dbg !683
  store i32 %13, ptr %11, align 4, !dbg !684
  ret void, !dbg !685
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SList_PrependList(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 !dbg !686 {
    #dbg_value(ptr %0, !688, !DIExpression(), !693)
    #dbg_value(ptr %1, !689, !DIExpression(), !693)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !694
    #dbg_value(ptr addrspace(271) %3, !690, !DIExpression(), !693)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !695
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !696
    #dbg_value(ptr addrspace(271) %5, !691, !DIExpression(), !693)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !697
  %7 = load i32, ptr %6, align 4, !dbg !698
    #dbg_value(i32 %7, !692, !DIExpression(), !693)
  %8 = icmp eq i32 %7, 0, !dbg !699
  br i1 %8, label %22, label %9, !dbg !701

9:                                                ; preds = %2
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !702
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !705
  br i1 %11, label %16, label %12, !dbg !706

12:                                               ; preds = %9
  store ptr addrspace(271) %10, ptr addrspace(271) %5, align 4, !dbg !707
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !709
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !710
  %14 = load i32, ptr %13, align 4, !dbg !711
  %15 = add nsw i32 %14, %7, !dbg !712
  store i32 %15, ptr %13, align 4, !dbg !713
  br label %21, !dbg !714

16:                                               ; preds = %9
    #dbg_value(ptr %0, !72, !DIExpression(), !715)
    #dbg_value(ptr %1, !73, !DIExpression(), !715)
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !718
  %17 = load ptr addrspace(271), ptr %4, align 4, !dbg !719
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !720
  store ptr addrspace(271) %17, ptr %18, align 4, !dbg !721
  %19 = load i32, ptr %6, align 4, !dbg !722
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !723
  store i32 %19, ptr %20, align 4, !dbg !724
  br label %21

21:                                               ; preds = %16, %12
    #dbg_value(ptr %1, !587, !DIExpression(), !725)
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !727
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !728
  store i32 0, ptr %6, align 4, !dbg !729
  br label %22, !dbg !730

22:                                               ; preds = %21, %2
  ret void, !dbg !731
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @SList_AppendList(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #3 !dbg !732 {
    #dbg_value(ptr %0, !734, !DIExpression(), !739)
    #dbg_value(ptr %1, !735, !DIExpression(), !739)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !740
    #dbg_value(ptr addrspace(271) %3, !736, !DIExpression(), !739)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !741
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !742
    #dbg_value(ptr addrspace(271) %5, !737, !DIExpression(), !739)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !743
  %7 = load i32, ptr %6, align 4, !dbg !744
    #dbg_value(i32 %7, !738, !DIExpression(), !739)
  %8 = icmp eq i32 %7, 0, !dbg !745
  br i1 %8, label %22, label %9, !dbg !747

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !748
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !748
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !751
  br i1 %12, label %17, label %13, !dbg !752

13:                                               ; preds = %9
  store ptr addrspace(271) %3, ptr addrspace(271) %11, align 4, !dbg !753
  store ptr addrspace(271) %5, ptr %10, align 4, !dbg !755
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !756
  %15 = load i32, ptr %14, align 4, !dbg !757
  %16 = add nsw i32 %15, %7, !dbg !758
  store i32 %16, ptr %14, align 4, !dbg !759
  br label %21, !dbg !760

17:                                               ; preds = %9
    #dbg_value(ptr %0, !72, !DIExpression(), !761)
    #dbg_value(ptr %1, !73, !DIExpression(), !761)
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !764
  %18 = load ptr addrspace(271), ptr %4, align 4, !dbg !765
  store ptr addrspace(271) %18, ptr %10, align 4, !dbg !766
  %19 = load i32, ptr %6, align 4, !dbg !767
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !768
  store i32 %19, ptr %20, align 4, !dbg !769
  br label %21

21:                                               ; preds = %17, %13
    #dbg_value(ptr %1, !587, !DIExpression(), !770)
  store ptr addrspace(271) null, ptr %1, align 4, !dbg !772
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !773
  store i32 0, ptr %6, align 4, !dbg !774
  br label %22, !dbg !775

22:                                               ; preds = %21, %2
  ret void, !dbg !776
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @SList_PopFront(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !777 {
    #dbg_value(ptr %0, !779, !DIExpression(), !781)
    #dbg_value(ptr addrspace(271) null, !780, !DIExpression(), !781)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !782
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !784
  br i1 %3, label %13, label %4, !dbg !785

4:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %2, !780, !DIExpression(), !781)
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !786
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !788
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !789
  br i1 %6, label %7, label %9, !dbg !791

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !792
  store ptr addrspace(271) null, ptr %8, align 4, !dbg !794
  br label %9, !dbg !795

9:                                                ; preds = %7, %4
  store ptr addrspace(271) null, ptr addrspace(271) %2, align 4, !dbg !796
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !797
  %11 = load i32, ptr %10, align 4, !dbg !798
  %12 = add nsw i32 %11, -1, !dbg !799
  store i32 %12, ptr %10, align 4, !dbg !800
  br label %13, !dbg !801

13:                                               ; preds = %9, %1
    #dbg_value(ptr addrspace(271) %2, !780, !DIExpression(), !781)
  %14 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !802
  ret ptr %14, !dbg !803
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @SList_GetNext(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !804 {
    #dbg_value(ptr %0, !808, !DIExpression(), !810)
    #dbg_value(ptr addrspace(271) null, !809, !DIExpression(), !810)
  %2 = icmp eq ptr %0, null, !dbg !811
  br i1 %2, label %5, label %3, !dbg !813

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !814
    #dbg_value(ptr addrspace(271) %4, !809, !DIExpression(), !810)
  br label %5, !dbg !816

5:                                                ; preds = %3, %1
  %6 = phi ptr addrspace(271) [ %4, %3 ], [ null, %1 ], !dbg !810
    #dbg_value(ptr addrspace(271) %6, !809, !DIExpression(), !810)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !817
  ret ptr %7, !dbg !818
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @SList_Contains(ptr noundef readonly captures(address_is_null) %0, ptr noundef readnone captures(address) %1) local_unnamed_addr #5 !dbg !819 {
    #dbg_value(ptr %0, !823, !DIExpression(), !827)
    #dbg_value(ptr %1, !824, !DIExpression(), !827)
    #dbg_value(i32 0, !825, !DIExpression(), !827)
    #dbg_value(ptr %0, !600, !DIExpression(), !828)
    #dbg_value(ptr addrspace(271) null, !601, !DIExpression(), !828)
  %3 = icmp eq ptr %0, null, !dbg !830
  br i1 %3, label %17, label %4, !dbg !831

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !832
    #dbg_value(ptr addrspace(271) %5, !601, !DIExpression(), !828)
    #dbg_value(ptr addrspace(271) poison, !826, !DIExpression(), !827)
  %6 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !833
  %7 = icmp eq ptr addrspace(271) %5, null, !dbg !837
  br i1 %7, label %17, label %8, !dbg !838

8:                                                ; preds = %4, %14
  %9 = phi ptr addrspace(271) [ %15, %14 ], [ %5, %4 ]
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !839
    #dbg_value(ptr addrspace(271) %9, !826, !DIExpression(), !827)
  %11 = icmp eq ptr addrspace(271) %9, %6, !dbg !840
  br i1 %11, label %17, label %12, !dbg !841

12:                                               ; preds = %8
    #dbg_value(ptr %10, !808, !DIExpression(), !842)
    #dbg_value(ptr addrspace(271) null, !809, !DIExpression(), !842)
  %13 = icmp eq ptr %10, null, !dbg !844
  br i1 %13, label %17, label %14, !dbg !845

14:                                               ; preds = %12
  %15 = load ptr addrspace(271), ptr %10, align 4, !dbg !846
    #dbg_value(ptr addrspace(271) %15, !809, !DIExpression(), !842)
    #dbg_value(ptr addrspace(271) %15, !826, !DIExpression(), !827)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !847
  br i1 %16, label %17, label %8, !dbg !848, !llvm.loop !849

17:                                               ; preds = %12, %14, %8, %2, %4
  %18 = phi i32 [ 0, %4 ], [ 0, %2 ], [ 0, %12 ], [ 1, %8 ], [ 0, %14 ], !dbg !827
    #dbg_value(i32 %18, !825, !DIExpression(), !827)
  ret i32 %18, !dbg !852
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/list.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "List_Copy", scope: !11, file: !11, line: 5, type: !12, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !36, keyInstructions: true)
!11 = !DIFile(filename: "src/sys/list.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !16, line: 20, baseType: !17)
!16 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !16, line: 16, size: 96, elements: !18)
!18 = !{!19, !27, !28}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !17, file: !16, line: 17, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !16, line: 10, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !16, line: 7, size: 64, elements: !23)
!23 = !{!24, !26}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !22, file: !16, line: 8, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !22, file: !16, line: 9, baseType: !25, size: 32, offset: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !17, file: !16, line: 18, baseType: !20, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, scope: !17, file: !16, line: 19, baseType: !29, size: 32, offset: 64)
!29 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !17, file: !16, line: 19, size: 32, elements: !30)
!30 = !{!31, !35}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !29, file: !16, line: 19, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !33, line: 17, baseType: !34)
!33 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!34 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !29, file: !16, line: 19, baseType: !20, size: 32)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "dst", arg: 1, scope: !10, file: !11, line: 5, type: !14)
!38 = !DILocalVariable(name: "src", arg: 2, scope: !10, file: !11, line: 5, type: !14)
!39 = !DILocation(line: 0, scope: !10)
!40 = !DILocation(line: 6, column: 22, scope: !10, atomGroup: 1, atomRank: 2)
!41 = !DILocation(line: 6, column: 15, scope: !10, atomGroup: 1, atomRank: 1)
!42 = !DILocation(line: 7, column: 22, scope: !10)
!43 = !DILocation(line: 7, column: 22, scope: !10, atomGroup: 2, atomRank: 2)
!44 = !DILocation(line: 7, column: 10, scope: !10)
!45 = !DILocation(line: 7, column: 15, scope: !10, atomGroup: 2, atomRank: 1)
!46 = !DILocation(line: 8, column: 23, scope: !10)
!47 = !DILocation(line: 8, column: 23, scope: !10, atomGroup: 3, atomRank: 2)
!48 = !DILocation(line: 8, column: 10, scope: !10)
!49 = !DILocation(line: 8, column: 16, scope: !10, atomGroup: 3, atomRank: 1)
!50 = !DILocation(line: 9, column: 1, scope: !10, atomGroup: 4, atomRank: 1)
!51 = distinct !DISubprogram(name: "SList_Copy", scope: !11, file: !11, line: 12, type: !52, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !71, keyInstructions: true)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !54, !54}
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "SList", file: !16, line: 32, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SList", file: !16, line: 28, size: 96, elements: !57)
!57 = !{!58, !65, !66}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !56, file: !16, line: 29, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "SListNode", file: !16, line: 25, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SListNode", file: !16, line: 23, size: 32, elements: !62)
!62 = !{!63}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !61, file: !16, line: 24, baseType: !64, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !56, file: !16, line: 30, baseType: !59, size: 32, offset: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, scope: !56, file: !16, line: 31, baseType: !67, size: 32, offset: 64)
!67 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !56, file: !16, line: 31, size: 32, elements: !68)
!68 = !{!69, !70}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !67, file: !16, line: 31, baseType: !32, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !67, file: !16, line: 31, baseType: !59, size: 32)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "dst", arg: 1, scope: !51, file: !11, line: 12, type: !54)
!73 = !DILocalVariable(name: "src", arg: 2, scope: !51, file: !11, line: 12, type: !54)
!74 = !DILocation(line: 0, scope: !51)
!75 = !DILocation(line: 13, column: 22, scope: !51, atomGroup: 1, atomRank: 2)
!76 = !DILocation(line: 13, column: 15, scope: !51, atomGroup: 1, atomRank: 1)
!77 = !DILocation(line: 14, column: 22, scope: !51)
!78 = !DILocation(line: 14, column: 22, scope: !51, atomGroup: 2, atomRank: 2)
!79 = !DILocation(line: 14, column: 10, scope: !51)
!80 = !DILocation(line: 14, column: 15, scope: !51, atomGroup: 2, atomRank: 1)
!81 = !DILocation(line: 15, column: 23, scope: !51)
!82 = !DILocation(line: 15, column: 23, scope: !51, atomGroup: 3, atomRank: 2)
!83 = !DILocation(line: 15, column: 10, scope: !51)
!84 = !DILocation(line: 15, column: 16, scope: !51, atomGroup: 3, atomRank: 1)
!85 = !DILocation(line: 16, column: 1, scope: !51, atomGroup: 4, atomRank: 1)
!86 = distinct !DISubprogram(name: "List_Init", scope: !11, file: !11, line: 19, type: !87, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !89, keyInstructions: true)
!87 = !DISubroutineType(types: !88)
!88 = !{null, !14}
!89 = !{!90}
!90 = !DILocalVariable(name: "list", arg: 1, scope: !86, file: !11, line: 19, type: !14)
!91 = !DILocation(line: 0, scope: !86)
!92 = !DILocation(line: 20, column: 16, scope: !86, atomGroup: 1, atomRank: 1)
!93 = !DILocation(line: 21, column: 11, scope: !86)
!94 = !DILocation(line: 21, column: 16, scope: !86, atomGroup: 2, atomRank: 1)
!95 = !DILocation(line: 22, column: 11, scope: !86)
!96 = !DILocation(line: 22, column: 17, scope: !86, atomGroup: 3, atomRank: 1)
!97 = !DILocation(line: 23, column: 1, scope: !86, atomGroup: 4, atomRank: 1)
!98 = distinct !DISubprogram(name: "List_GetHead", scope: !11, file: !11, line: 26, type: !99, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !102, keyInstructions: true)
!99 = !DISubroutineType(types: !100)
!100 = !{!101, !14}
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!102 = !{!103, !104}
!103 = !DILocalVariable(name: "list", arg: 1, scope: !98, file: !11, line: 26, type: !14)
!104 = !DILocalVariable(name: "node", scope: !98, file: !11, line: 27, type: !20)
!105 = !DILocation(line: 0, scope: !98)
!106 = !DILocation(line: 29, column: 14, scope: !107, atomGroup: 2, atomRank: 2)
!107 = distinct !DILexicalBlock(scope: !98, file: !11, line: 29, column: 9)
!108 = !DILocation(line: 29, column: 14, scope: !107, atomGroup: 2, atomRank: 1)
!109 = !DILocation(line: 30, column: 22, scope: !110, atomGroup: 3, atomRank: 2)
!110 = distinct !DILexicalBlock(scope: !107, file: !11, line: 29, column: 20)
!111 = !DILocation(line: 31, column: 5, scope: !110)
!112 = !DILocation(line: 32, column: 12, scope: !98, atomGroup: 5, atomRank: 2)
!113 = !DILocation(line: 32, column: 5, scope: !98, atomGroup: 5, atomRank: 1)
!114 = distinct !DISubprogram(name: "List_GetTail", scope: !11, file: !11, line: 36, type: !99, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !115, keyInstructions: true)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "list", arg: 1, scope: !114, file: !11, line: 36, type: !14)
!117 = !DILocalVariable(name: "node", scope: !114, file: !11, line: 37, type: !20)
!118 = !DILocation(line: 0, scope: !114)
!119 = !DILocation(line: 39, column: 14, scope: !120, atomGroup: 2, atomRank: 2)
!120 = distinct !DILexicalBlock(scope: !114, file: !11, line: 39, column: 9)
!121 = !DILocation(line: 39, column: 14, scope: !120, atomGroup: 2, atomRank: 1)
!122 = !DILocation(line: 40, column: 22, scope: !123)
!123 = distinct !DILexicalBlock(scope: !120, file: !11, line: 39, column: 20)
!124 = !DILocation(line: 40, column: 22, scope: !123, atomGroup: 3, atomRank: 2)
!125 = !DILocation(line: 41, column: 5, scope: !123)
!126 = !DILocation(line: 42, column: 12, scope: !114, atomGroup: 5, atomRank: 2)
!127 = !DILocation(line: 42, column: 5, scope: !114, atomGroup: 5, atomRank: 1)
!128 = distinct !DISubprogram(name: "List_GetCount", scope: !11, file: !11, line: 46, type: !129, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !131, keyInstructions: true)
!129 = !DISubroutineType(types: !130)
!130 = !{!32, !14}
!131 = !{!132, !133}
!132 = !DILocalVariable(name: "list", arg: 1, scope: !128, file: !11, line: 46, type: !14)
!133 = !DILocalVariable(name: "count", scope: !128, file: !11, line: 47, type: !32)
!134 = !DILocation(line: 0, scope: !128)
!135 = !DILocation(line: 49, column: 14, scope: !136, atomGroup: 2, atomRank: 2)
!136 = distinct !DILexicalBlock(scope: !128, file: !11, line: 49, column: 9)
!137 = !DILocation(line: 49, column: 14, scope: !136, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 50, column: 23, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !11, line: 49, column: 20)
!140 = !DILocation(line: 50, column: 23, scope: !139, atomGroup: 3, atomRank: 2)
!141 = !DILocation(line: 51, column: 5, scope: !139)
!142 = !DILocation(line: 52, column: 5, scope: !128, atomGroup: 5, atomRank: 1)
!143 = distinct !DISubprogram(name: "List_PushFront", scope: !11, file: !11, line: 56, type: !144, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !146, keyInstructions: true)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !14, !101}
!146 = !{!147, !148}
!147 = !DILocalVariable(name: "list", arg: 1, scope: !143, file: !11, line: 56, type: !14)
!148 = !DILocalVariable(name: "node", arg: 2, scope: !143, file: !11, line: 56, type: !101)
!149 = !DILocation(line: 0, scope: !143)
!150 = !DILocation(line: 57, column: 15, scope: !151)
!151 = distinct !DILexicalBlock(scope: !143, file: !11, line: 57, column: 9)
!152 = !DILocation(line: 57, column: 20, scope: !151, atomGroup: 1, atomRank: 2)
!153 = !DILocation(line: 0, scope: !151)
!154 = !DILocation(line: 57, column: 20, scope: !151, atomGroup: 1, atomRank: 1)
!155 = !DILocation(line: 58, column: 26, scope: !156, atomGroup: 2, atomRank: 1)
!156 = distinct !DILexicalBlock(scope: !151, file: !11, line: 57, column: 26)
!157 = !DILocation(line: 59, column: 20, scope: !156, atomGroup: 3, atomRank: 1)
!158 = !DILocation(line: 60, column: 28, scope: !156, atomGroup: 4, atomRank: 2)
!159 = !DILocation(line: 60, column: 15, scope: !156)
!160 = !DILocation(line: 60, column: 20, scope: !156, atomGroup: 4, atomRank: 1)
!161 = !DILocation(line: 61, column: 20, scope: !156, atomGroup: 5, atomRank: 1)
!162 = !DILocation(line: 62, column: 5, scope: !156)
!163 = !DILocation(line: 63, column: 20, scope: !164, atomGroup: 6, atomRank: 1)
!164 = distinct !DILexicalBlock(scope: !151, file: !11, line: 62, column: 12)
!165 = !DILocation(line: 64, column: 15, scope: !164)
!166 = !DILocation(line: 64, column: 20, scope: !164, atomGroup: 7, atomRank: 1)
!167 = !DILocation(line: 65, column: 20, scope: !164, atomGroup: 8, atomRank: 1)
!168 = !DILocation(line: 66, column: 15, scope: !164)
!169 = !DILocation(line: 66, column: 20, scope: !164, atomGroup: 9, atomRank: 1)
!170 = !DILocation(line: 68, column: 11, scope: !143)
!171 = !DILocation(line: 68, column: 16, scope: !143)
!172 = !DILocation(line: 68, column: 16, scope: !143, atomGroup: 10, atomRank: 2)
!173 = !DILocation(line: 68, column: 16, scope: !143, atomGroup: 10, atomRank: 1)
!174 = !DILocation(line: 69, column: 1, scope: !143, atomGroup: 11, atomRank: 1)
!175 = distinct !DISubprogram(name: "List_PushBack", scope: !11, file: !11, line: 72, type: !144, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !176, keyInstructions: true)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "list", arg: 1, scope: !175, file: !11, line: 72, type: !14)
!178 = !DILocalVariable(name: "node", arg: 2, scope: !175, file: !11, line: 72, type: !101)
!179 = !DILocation(line: 0, scope: !175)
!180 = !DILocation(line: 73, column: 15, scope: !181)
!181 = distinct !DILexicalBlock(scope: !175, file: !11, line: 73, column: 9)
!182 = !DILocation(line: 73, column: 20, scope: !181, atomGroup: 1, atomRank: 2)
!183 = !DILocation(line: 0, scope: !181)
!184 = !DILocation(line: 73, column: 20, scope: !181, atomGroup: 1, atomRank: 1)
!185 = !DILocation(line: 74, column: 15, scope: !186)
!186 = distinct !DILexicalBlock(scope: !181, file: !11, line: 73, column: 26)
!187 = !DILocation(line: 74, column: 21, scope: !186)
!188 = !DILocation(line: 74, column: 26, scope: !186, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 75, column: 28, scope: !186, atomGroup: 3, atomRank: 2)
!190 = !DILocation(line: 75, column: 20, scope: !186, atomGroup: 3, atomRank: 1)
!191 = !DILocation(line: 76, column: 15, scope: !186)
!192 = !DILocation(line: 76, column: 20, scope: !186, atomGroup: 4, atomRank: 1)
!193 = !DILocation(line: 77, column: 20, scope: !186, atomGroup: 5, atomRank: 1)
!194 = !DILocation(line: 78, column: 5, scope: !186)
!195 = !DILocation(line: 79, column: 20, scope: !196, atomGroup: 6, atomRank: 1)
!196 = distinct !DILexicalBlock(scope: !181, file: !11, line: 78, column: 12)
!197 = !DILocation(line: 80, column: 15, scope: !196)
!198 = !DILocation(line: 80, column: 20, scope: !196, atomGroup: 7, atomRank: 1)
!199 = !DILocation(line: 81, column: 20, scope: !196, atomGroup: 8, atomRank: 1)
!200 = !DILocation(line: 82, column: 15, scope: !196)
!201 = !DILocation(line: 82, column: 20, scope: !196, atomGroup: 9, atomRank: 1)
!202 = !DILocation(line: 84, column: 11, scope: !175)
!203 = !DILocation(line: 84, column: 16, scope: !175)
!204 = !DILocation(line: 84, column: 16, scope: !175, atomGroup: 10, atomRank: 2)
!205 = !DILocation(line: 84, column: 16, scope: !175, atomGroup: 10, atomRank: 1)
!206 = !DILocation(line: 85, column: 1, scope: !175, atomGroup: 11, atomRank: 1)
!207 = distinct !DISubprogram(name: "List_PrependList", scope: !11, file: !11, line: 88, type: !12, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !208, keyInstructions: true)
!208 = !{!209, !210, !211, !212, !213}
!209 = !DILocalVariable(name: "list", arg: 1, scope: !207, file: !11, line: 88, type: !14)
!210 = !DILocalVariable(name: "other", arg: 2, scope: !207, file: !11, line: 88, type: !14)
!211 = !DILocalVariable(name: "head", scope: !207, file: !11, line: 89, type: !20)
!212 = !DILocalVariable(name: "tail", scope: !207, file: !11, line: 90, type: !20)
!213 = !DILocalVariable(name: "count", scope: !207, file: !11, line: 91, type: !32)
!214 = !DILocation(line: 0, scope: !207)
!215 = !DILocation(line: 89, column: 45, scope: !207, atomGroup: 1, atomRank: 2)
!216 = !DILocation(line: 90, column: 45, scope: !207)
!217 = !DILocation(line: 90, column: 45, scope: !207, atomGroup: 2, atomRank: 2)
!218 = !DILocation(line: 91, column: 24, scope: !207)
!219 = !DILocation(line: 91, column: 24, scope: !207, atomGroup: 3, atomRank: 2)
!220 = !DILocation(line: 93, column: 15, scope: !221, atomGroup: 4, atomRank: 2)
!221 = distinct !DILexicalBlock(scope: !207, file: !11, line: 93, column: 9)
!222 = !DILocation(line: 93, column: 15, scope: !221, atomGroup: 4, atomRank: 1)
!223 = !DILocation(line: 94, column: 19, scope: !224)
!224 = distinct !DILexicalBlock(scope: !225, file: !11, line: 94, column: 13)
!225 = distinct !DILexicalBlock(scope: !221, file: !11, line: 93, column: 21)
!226 = !DILocation(line: 94, column: 24, scope: !224, atomGroup: 5, atomRank: 2)
!227 = !DILocation(line: 0, scope: !224)
!228 = !DILocation(line: 94, column: 24, scope: !224, atomGroup: 5, atomRank: 1)
!229 = !DILocation(line: 95, column: 30, scope: !230, atomGroup: 6, atomRank: 1)
!230 = distinct !DILexicalBlock(scope: !224, file: !11, line: 94, column: 30)
!231 = !DILocation(line: 96, column: 32, scope: !230, atomGroup: 7, atomRank: 2)
!232 = !DILocation(line: 96, column: 19, scope: !230)
!233 = !DILocation(line: 96, column: 24, scope: !230, atomGroup: 7, atomRank: 1)
!234 = !DILocation(line: 97, column: 24, scope: !230, atomGroup: 8, atomRank: 1)
!235 = !DILocation(line: 98, column: 25, scope: !230)
!236 = !DILocation(line: 98, column: 25, scope: !230, atomGroup: 9, atomRank: 2)
!237 = !DILocation(line: 99, column: 9, scope: !230)
!238 = !DILocation(line: 0, scope: !10, inlinedAt: !239)
!239 = distinct !DILocation(line: 100, column: 13, scope: !240)
!240 = distinct !DILexicalBlock(scope: !224, file: !11, line: 99, column: 16)
!241 = !DILocation(line: 6, column: 15, scope: !10, inlinedAt: !239, atomGroup: 1, atomRank: 1)
!242 = !DILocation(line: 7, column: 22, scope: !10, inlinedAt: !239, atomGroup: 2, atomRank: 2)
!243 = !DILocation(line: 7, column: 10, scope: !10, inlinedAt: !239)
!244 = !DILocation(line: 7, column: 15, scope: !10, inlinedAt: !239, atomGroup: 2, atomRank: 1)
!245 = !DILocation(line: 8, column: 23, scope: !10, inlinedAt: !239, atomGroup: 3, atomRank: 2)
!246 = !DILocation(line: 0, scope: !86, inlinedAt: !247)
!247 = distinct !DILocation(line: 102, column: 9, scope: !225)
!248 = !DILocation(line: 20, column: 16, scope: !86, inlinedAt: !247, atomGroup: 1, atomRank: 1)
!249 = !DILocation(line: 21, column: 16, scope: !86, inlinedAt: !247, atomGroup: 2, atomRank: 1)
!250 = !DILocation(line: 22, column: 17, scope: !86, inlinedAt: !247, atomGroup: 3, atomRank: 1)
!251 = !DILocation(line: 103, column: 5, scope: !225)
!252 = !DILocation(line: 104, column: 1, scope: !207, atomGroup: 10, atomRank: 1)
!253 = distinct !DISubprogram(name: "List_AppendList", scope: !11, file: !11, line: 107, type: !12, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !254, keyInstructions: true)
!254 = !{!255, !256, !257, !258, !259}
!255 = !DILocalVariable(name: "list", arg: 1, scope: !253, file: !11, line: 107, type: !14)
!256 = !DILocalVariable(name: "other", arg: 2, scope: !253, file: !11, line: 107, type: !14)
!257 = !DILocalVariable(name: "head", scope: !253, file: !11, line: 108, type: !20)
!258 = !DILocalVariable(name: "tail", scope: !253, file: !11, line: 109, type: !20)
!259 = !DILocalVariable(name: "count", scope: !253, file: !11, line: 110, type: !32)
!260 = !DILocation(line: 0, scope: !253)
!261 = !DILocation(line: 108, column: 45, scope: !253, atomGroup: 1, atomRank: 2)
!262 = !DILocation(line: 109, column: 45, scope: !253)
!263 = !DILocation(line: 109, column: 45, scope: !253, atomGroup: 2, atomRank: 2)
!264 = !DILocation(line: 110, column: 24, scope: !253)
!265 = !DILocation(line: 110, column: 24, scope: !253, atomGroup: 3, atomRank: 2)
!266 = !DILocation(line: 112, column: 15, scope: !267, atomGroup: 4, atomRank: 2)
!267 = distinct !DILexicalBlock(scope: !253, file: !11, line: 112, column: 9)
!268 = !DILocation(line: 112, column: 15, scope: !267, atomGroup: 4, atomRank: 1)
!269 = !DILocation(line: 113, column: 19, scope: !270)
!270 = distinct !DILexicalBlock(scope: !271, file: !11, line: 113, column: 13)
!271 = distinct !DILexicalBlock(scope: !267, file: !11, line: 112, column: 21)
!272 = !DILocation(line: 113, column: 24, scope: !270, atomGroup: 5, atomRank: 2)
!273 = !DILocation(line: 113, column: 24, scope: !270, atomGroup: 5, atomRank: 1)
!274 = !DILocation(line: 114, column: 19, scope: !275)
!275 = distinct !DILexicalBlock(scope: !270, file: !11, line: 113, column: 30)
!276 = !DILocation(line: 114, column: 25, scope: !275)
!277 = !DILocation(line: 114, column: 30, scope: !275, atomGroup: 6, atomRank: 1)
!278 = !DILocation(line: 115, column: 32, scope: !275, atomGroup: 7, atomRank: 2)
!279 = !DILocation(line: 115, column: 24, scope: !275, atomGroup: 7, atomRank: 1)
!280 = !DILocation(line: 116, column: 24, scope: !275, atomGroup: 8, atomRank: 1)
!281 = !DILocation(line: 117, column: 19, scope: !275)
!282 = !DILocation(line: 117, column: 25, scope: !275)
!283 = !DILocation(line: 117, column: 25, scope: !275, atomGroup: 9, atomRank: 2)
!284 = !DILocation(line: 117, column: 25, scope: !275, atomGroup: 9, atomRank: 1)
!285 = !DILocation(line: 118, column: 9, scope: !275)
!286 = !DILocation(line: 0, scope: !10, inlinedAt: !287)
!287 = distinct !DILocation(line: 119, column: 13, scope: !288)
!288 = distinct !DILexicalBlock(scope: !270, file: !11, line: 118, column: 16)
!289 = !DILocation(line: 6, column: 15, scope: !10, inlinedAt: !287, atomGroup: 1, atomRank: 1)
!290 = !DILocation(line: 7, column: 22, scope: !10, inlinedAt: !287, atomGroup: 2, atomRank: 2)
!291 = !DILocation(line: 7, column: 10, scope: !10, inlinedAt: !287)
!292 = !DILocation(line: 7, column: 15, scope: !10, inlinedAt: !287, atomGroup: 2, atomRank: 1)
!293 = !DILocation(line: 8, column: 23, scope: !10, inlinedAt: !287, atomGroup: 3, atomRank: 2)
!294 = !DILocation(line: 8, column: 10, scope: !10, inlinedAt: !287)
!295 = !DILocation(line: 8, column: 16, scope: !10, inlinedAt: !287, atomGroup: 3, atomRank: 1)
!296 = !DILocation(line: 0, scope: !86, inlinedAt: !297)
!297 = distinct !DILocation(line: 121, column: 9, scope: !271)
!298 = !DILocation(line: 20, column: 16, scope: !86, inlinedAt: !297, atomGroup: 1, atomRank: 1)
!299 = !DILocation(line: 21, column: 16, scope: !86, inlinedAt: !297, atomGroup: 2, atomRank: 1)
!300 = !DILocation(line: 22, column: 17, scope: !86, inlinedAt: !297, atomGroup: 3, atomRank: 1)
!301 = !DILocation(line: 122, column: 5, scope: !271)
!302 = !DILocation(line: 123, column: 1, scope: !253, atomGroup: 10, atomRank: 1)
!303 = distinct !DISubprogram(name: "List_InsertBefore", scope: !11, file: !11, line: 126, type: !304, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !306, keyInstructions: true)
!304 = !DISubroutineType(types: !305)
!305 = !{!32, !14, !101, !101}
!306 = !{!307, !308, !309}
!307 = !DILocalVariable(name: "list", arg: 1, scope: !303, file: !11, line: 126, type: !14)
!308 = !DILocalVariable(name: "pos", arg: 2, scope: !303, file: !11, line: 126, type: !101)
!309 = !DILocalVariable(name: "node", arg: 3, scope: !303, file: !11, line: 126, type: !101)
!310 = !DILocation(line: 0, scope: !303)
!311 = !DILocation(line: 127, column: 13, scope: !312, atomGroup: 1, atomRank: 2)
!312 = distinct !DILexicalBlock(scope: !303, file: !11, line: 127, column: 9)
!313 = !DILocation(line: 127, column: 13, scope: !312, atomGroup: 1, atomRank: 1)
!314 = !DILocation(line: 128, column: 19, scope: !315)
!315 = distinct !DILexicalBlock(scope: !316, file: !11, line: 128, column: 13)
!316 = distinct !DILexicalBlock(scope: !312, file: !11, line: 127, column: 19)
!317 = !DILocation(line: 128, column: 27, scope: !315)
!318 = !DILocation(line: 128, column: 24, scope: !315, atomGroup: 2, atomRank: 2)
!319 = !DILocation(line: 128, column: 24, scope: !315, atomGroup: 2, atomRank: 1)
!320 = !DILocation(line: 0, scope: !143, inlinedAt: !321)
!321 = distinct !DILocation(line: 129, column: 13, scope: !322)
!322 = distinct !DILexicalBlock(scope: !315, file: !11, line: 128, column: 32)
!323 = !DILocation(line: 57, column: 20, scope: !151, inlinedAt: !321, atomGroup: 1, atomRank: 2)
!324 = !DILocation(line: 0, scope: !151, inlinedAt: !321)
!325 = !DILocation(line: 57, column: 20, scope: !151, inlinedAt: !321, atomGroup: 1, atomRank: 1)
!326 = !DILocation(line: 58, column: 26, scope: !156, inlinedAt: !321, atomGroup: 2, atomRank: 1)
!327 = !DILocation(line: 59, column: 20, scope: !156, inlinedAt: !321, atomGroup: 3, atomRank: 1)
!328 = !DILocation(line: 60, column: 28, scope: !156, inlinedAt: !321, atomGroup: 4, atomRank: 2)
!329 = !DILocation(line: 60, column: 15, scope: !156, inlinedAt: !321)
!330 = !DILocation(line: 60, column: 20, scope: !156, inlinedAt: !321, atomGroup: 4, atomRank: 1)
!331 = !DILocation(line: 61, column: 20, scope: !156, inlinedAt: !321, atomGroup: 5, atomRank: 1)
!332 = !DILocation(line: 62, column: 5, scope: !156, inlinedAt: !321)
!333 = !DILocation(line: 63, column: 20, scope: !164, inlinedAt: !321, atomGroup: 6, atomRank: 1)
!334 = !DILocation(line: 64, column: 15, scope: !164, inlinedAt: !321)
!335 = !DILocation(line: 64, column: 20, scope: !164, inlinedAt: !321, atomGroup: 7, atomRank: 1)
!336 = !DILocation(line: 65, column: 20, scope: !164, inlinedAt: !321, atomGroup: 8, atomRank: 1)
!337 = !DILocation(line: 66, column: 15, scope: !164, inlinedAt: !321)
!338 = !DILocation(line: 66, column: 20, scope: !164, inlinedAt: !321, atomGroup: 9, atomRank: 1)
!339 = !DILocation(line: 131, column: 31, scope: !340, atomGroup: 3, atomRank: 2)
!340 = distinct !DILexicalBlock(scope: !315, file: !11, line: 130, column: 16)
!341 = !DILocation(line: 131, column: 24, scope: !340, atomGroup: 3, atomRank: 1)
!342 = !DILocation(line: 132, column: 19, scope: !340)
!343 = !DILocation(line: 132, column: 24, scope: !340, atomGroup: 4, atomRank: 1)
!344 = !DILocation(line: 133, column: 22, scope: !345)
!345 = distinct !DILexicalBlock(scope: !340, file: !11, line: 133, column: 17)
!346 = !DILocation(line: 133, column: 27, scope: !345, atomGroup: 5, atomRank: 2)
!347 = !DILocation(line: 133, column: 27, scope: !345, atomGroup: 5, atomRank: 1)
!348 = !DILocation(line: 134, column: 35, scope: !349, atomGroup: 6, atomRank: 2)
!349 = distinct !DILexicalBlock(scope: !345, file: !11, line: 133, column: 33)
!350 = !DILocation(line: 134, column: 28, scope: !349)
!351 = !DILocation(line: 134, column: 33, scope: !349, atomGroup: 6, atomRank: 1)
!352 = !DILocation(line: 135, column: 13, scope: !349)
!353 = !DILocation(line: 136, column: 25, scope: !340, atomGroup: 7, atomRank: 2)
!354 = !DILocation(line: 136, column: 23, scope: !340, atomGroup: 7, atomRank: 1)
!355 = !DILocation(line: 0, scope: !315)
!356 = !DILocation(line: 140, column: 1, scope: !303, atomGroup: 9, atomRank: 1)
!357 = distinct !DISubprogram(name: "List_InsertAfter", scope: !11, file: !11, line: 143, type: !304, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !358, keyInstructions: true)
!358 = !{!359, !360, !361}
!359 = !DILocalVariable(name: "list", arg: 1, scope: !357, file: !11, line: 143, type: !14)
!360 = !DILocalVariable(name: "pos", arg: 2, scope: !357, file: !11, line: 143, type: !101)
!361 = !DILocalVariable(name: "node", arg: 3, scope: !357, file: !11, line: 143, type: !101)
!362 = !DILocation(line: 0, scope: !357)
!363 = !DILocation(line: 144, column: 13, scope: !364, atomGroup: 1, atomRank: 2)
!364 = distinct !DILexicalBlock(scope: !357, file: !11, line: 144, column: 9)
!365 = !DILocation(line: 144, column: 13, scope: !364, atomGroup: 1, atomRank: 1)
!366 = !DILocation(line: 145, column: 19, scope: !367)
!367 = distinct !DILexicalBlock(scope: !368, file: !11, line: 145, column: 13)
!368 = distinct !DILexicalBlock(scope: !364, file: !11, line: 144, column: 19)
!369 = !DILocation(line: 145, column: 27, scope: !367)
!370 = !DILocation(line: 145, column: 24, scope: !367, atomGroup: 2, atomRank: 2)
!371 = !DILocation(line: 145, column: 24, scope: !367, atomGroup: 2, atomRank: 1)
!372 = !DILocation(line: 0, scope: !175, inlinedAt: !373)
!373 = distinct !DILocation(line: 146, column: 13, scope: !374)
!374 = distinct !DILexicalBlock(scope: !367, file: !11, line: 145, column: 32)
!375 = !DILocation(line: 73, column: 15, scope: !181, inlinedAt: !373)
!376 = !DILocation(line: 73, column: 20, scope: !181, inlinedAt: !373, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 0, scope: !181, inlinedAt: !373)
!378 = !DILocation(line: 73, column: 20, scope: !181, inlinedAt: !373, atomGroup: 1, atomRank: 1)
!379 = !DILocation(line: 74, column: 21, scope: !186, inlinedAt: !373)
!380 = !DILocation(line: 74, column: 26, scope: !186, inlinedAt: !373, atomGroup: 2, atomRank: 1)
!381 = !DILocation(line: 75, column: 28, scope: !186, inlinedAt: !373, atomGroup: 3, atomRank: 2)
!382 = !DILocation(line: 75, column: 20, scope: !186, inlinedAt: !373, atomGroup: 3, atomRank: 1)
!383 = !DILocation(line: 76, column: 15, scope: !186, inlinedAt: !373)
!384 = !DILocation(line: 76, column: 20, scope: !186, inlinedAt: !373, atomGroup: 4, atomRank: 1)
!385 = !DILocation(line: 77, column: 20, scope: !186, inlinedAt: !373, atomGroup: 5, atomRank: 1)
!386 = !DILocation(line: 78, column: 5, scope: !186, inlinedAt: !373)
!387 = !DILocation(line: 79, column: 20, scope: !196, inlinedAt: !373, atomGroup: 6, atomRank: 1)
!388 = !DILocation(line: 80, column: 20, scope: !196, inlinedAt: !373, atomGroup: 7, atomRank: 1)
!389 = !DILocation(line: 81, column: 20, scope: !196, inlinedAt: !373, atomGroup: 8, atomRank: 1)
!390 = !DILocation(line: 82, column: 15, scope: !196, inlinedAt: !373)
!391 = !DILocation(line: 82, column: 20, scope: !196, inlinedAt: !373, atomGroup: 9, atomRank: 1)
!392 = !DILocation(line: 148, column: 24, scope: !393, atomGroup: 3, atomRank: 1)
!393 = distinct !DILexicalBlock(scope: !367, file: !11, line: 147, column: 16)
!394 = !DILocation(line: 149, column: 31, scope: !393)
!395 = !DILocation(line: 149, column: 31, scope: !393, atomGroup: 4, atomRank: 2)
!396 = !DILocation(line: 149, column: 19, scope: !393)
!397 = !DILocation(line: 149, column: 24, scope: !393, atomGroup: 4, atomRank: 1)
!398 = !DILocation(line: 150, column: 27, scope: !399, atomGroup: 5, atomRank: 2)
!399 = distinct !DILexicalBlock(scope: !393, file: !11, line: 150, column: 17)
!400 = !DILocation(line: 150, column: 27, scope: !399, atomGroup: 5, atomRank: 1)
!401 = !DILocation(line: 151, column: 35, scope: !402, atomGroup: 6, atomRank: 2)
!402 = distinct !DILexicalBlock(scope: !399, file: !11, line: 150, column: 33)
!403 = !DILocation(line: 151, column: 33, scope: !402, atomGroup: 6, atomRank: 1)
!404 = !DILocation(line: 152, column: 13, scope: !402)
!405 = !DILocation(line: 153, column: 25, scope: !393, atomGroup: 7, atomRank: 2)
!406 = !DILocation(line: 153, column: 23, scope: !393, atomGroup: 7, atomRank: 1)
!407 = !DILocation(line: 0, scope: !367)
!408 = !DILocation(line: 157, column: 1, scope: !357, atomGroup: 9, atomRank: 1)
!409 = distinct !DISubprogram(name: "List_Remove", scope: !11, file: !11, line: 160, type: !410, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !412, keyInstructions: true)
!410 = !DISubroutineType(types: !411)
!411 = !{!101, !14, !101}
!412 = !{!413, !414, !415, !418}
!413 = !DILocalVariable(name: "list", arg: 1, scope: !409, file: !11, line: 160, type: !14)
!414 = !DILocalVariable(name: "node", arg: 2, scope: !409, file: !11, line: 160, type: !101)
!415 = !DILocalVariable(name: "prev", scope: !416, file: !11, line: 162, type: !20)
!416 = distinct !DILexicalBlock(scope: !417, file: !11, line: 161, column: 20)
!417 = distinct !DILexicalBlock(scope: !409, file: !11, line: 161, column: 9)
!418 = !DILocalVariable(name: "next", scope: !416, file: !11, line: 163, type: !20)
!419 = !DILocation(line: 0, scope: !409)
!420 = !DILocation(line: 161, column: 14, scope: !417, atomGroup: 1, atomRank: 2)
!421 = !DILocation(line: 161, column: 14, scope: !417, atomGroup: 1, atomRank: 1)
!422 = !DILocation(line: 162, column: 48, scope: !416, atomGroup: 2, atomRank: 2)
!423 = !DILocation(line: 0, scope: !416)
!424 = !DILocation(line: 163, column: 48, scope: !416)
!425 = !DILocation(line: 163, column: 48, scope: !416, atomGroup: 3, atomRank: 2)
!426 = !DILocation(line: 165, column: 18, scope: !427, atomGroup: 4, atomRank: 2)
!427 = distinct !DILexicalBlock(scope: !416, file: !11, line: 165, column: 13)
!428 = !DILocation(line: 165, column: 18, scope: !427, atomGroup: 4, atomRank: 1)
!429 = !DILocation(line: 166, column: 24, scope: !430, atomGroup: 5, atomRank: 1)
!430 = distinct !DILexicalBlock(scope: !427, file: !11, line: 165, column: 24)
!431 = !DILocation(line: 167, column: 9, scope: !430)
!432 = !DILocation(line: 168, column: 19, scope: !433)
!433 = distinct !DILexicalBlock(scope: !427, file: !11, line: 167, column: 16)
!434 = !DILocation(line: 168, column: 24, scope: !433, atomGroup: 6, atomRank: 1)
!435 = !DILocation(line: 170, column: 18, scope: !436, atomGroup: 7, atomRank: 2)
!436 = distinct !DILexicalBlock(scope: !416, file: !11, line: 170, column: 13)
!437 = !DILocation(line: 170, column: 18, scope: !436, atomGroup: 7, atomRank: 1)
!438 = !DILocation(line: 171, column: 19, scope: !439)
!439 = distinct !DILexicalBlock(scope: !436, file: !11, line: 170, column: 24)
!440 = !DILocation(line: 171, column: 24, scope: !439, atomGroup: 8, atomRank: 1)
!441 = !DILocation(line: 172, column: 9, scope: !439)
!442 = !DILocation(line: 173, column: 24, scope: !443, atomGroup: 9, atomRank: 1)
!443 = distinct !DILexicalBlock(scope: !436, file: !11, line: 172, column: 16)
!444 = !DILocation(line: 175, column: 20, scope: !416, atomGroup: 10, atomRank: 1)
!445 = !DILocation(line: 176, column: 20, scope: !416, atomGroup: 11, atomRank: 1)
!446 = !DILocation(line: 177, column: 15, scope: !416)
!447 = !DILocation(line: 177, column: 20, scope: !416)
!448 = !DILocation(line: 177, column: 20, scope: !416, atomGroup: 12, atomRank: 2)
!449 = !DILocation(line: 177, column: 20, scope: !416, atomGroup: 12, atomRank: 1)
!450 = !DILocation(line: 178, column: 5, scope: !416)
!451 = !DILocation(line: 179, column: 5, scope: !409, atomGroup: 13, atomRank: 1)
!452 = distinct !DISubprogram(name: "List_PopFront", scope: !11, file: !11, line: 183, type: !99, scopeLine: 183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !453, keyInstructions: true)
!453 = !{!454}
!454 = !DILocalVariable(name: "list", arg: 1, scope: !452, file: !11, line: 183, type: !14)
!455 = !DILocation(line: 0, scope: !452)
!456 = !DILocation(line: 184, column: 36, scope: !452)
!457 = !DILocation(line: 184, column: 30, scope: !452)
!458 = !DILocation(line: 0, scope: !409, inlinedAt: !459)
!459 = distinct !DILocation(line: 184, column: 12, scope: !452)
!460 = !DILocation(line: 161, column: 14, scope: !417, inlinedAt: !459, atomGroup: 1, atomRank: 2)
!461 = !DILocation(line: 161, column: 14, scope: !417, inlinedAt: !459, atomGroup: 1, atomRank: 1)
!462 = !DILocation(line: 162, column: 48, scope: !416, inlinedAt: !459, atomGroup: 2, atomRank: 2)
!463 = !DILocation(line: 0, scope: !416, inlinedAt: !459)
!464 = !DILocation(line: 163, column: 48, scope: !416, inlinedAt: !459)
!465 = !DILocation(line: 163, column: 48, scope: !416, inlinedAt: !459, atomGroup: 3, atomRank: 2)
!466 = !DILocation(line: 165, column: 18, scope: !427, inlinedAt: !459, atomGroup: 4, atomRank: 2)
!467 = !DILocation(line: 165, column: 18, scope: !427, inlinedAt: !459, atomGroup: 4, atomRank: 1)
!468 = !DILocation(line: 166, column: 24, scope: !430, inlinedAt: !459, atomGroup: 5, atomRank: 1)
!469 = !DILocation(line: 167, column: 9, scope: !430, inlinedAt: !459)
!470 = !DILocation(line: 168, column: 19, scope: !433, inlinedAt: !459)
!471 = !DILocation(line: 168, column: 24, scope: !433, inlinedAt: !459, atomGroup: 6, atomRank: 1)
!472 = !DILocation(line: 170, column: 18, scope: !436, inlinedAt: !459, atomGroup: 7, atomRank: 2)
!473 = !DILocation(line: 170, column: 18, scope: !436, inlinedAt: !459, atomGroup: 7, atomRank: 1)
!474 = !DILocation(line: 171, column: 19, scope: !439, inlinedAt: !459)
!475 = !DILocation(line: 171, column: 24, scope: !439, inlinedAt: !459, atomGroup: 8, atomRank: 1)
!476 = !DILocation(line: 172, column: 9, scope: !439, inlinedAt: !459)
!477 = !DILocation(line: 173, column: 24, scope: !443, inlinedAt: !459, atomGroup: 9, atomRank: 1)
!478 = !DILocation(line: 175, column: 20, scope: !416, inlinedAt: !459, atomGroup: 10, atomRank: 1)
!479 = !DILocation(line: 176, column: 20, scope: !416, inlinedAt: !459, atomGroup: 11, atomRank: 1)
!480 = !DILocation(line: 177, column: 15, scope: !416, inlinedAt: !459)
!481 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !459)
!482 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !459, atomGroup: 12, atomRank: 2)
!483 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !459, atomGroup: 12, atomRank: 1)
!484 = !DILocation(line: 178, column: 5, scope: !416, inlinedAt: !459)
!485 = !DILocation(line: 184, column: 5, scope: !452, atomGroup: 1, atomRank: 1)
!486 = distinct !DISubprogram(name: "List_PopBack", scope: !11, file: !11, line: 188, type: !99, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !487, keyInstructions: true)
!487 = !{!488}
!488 = !DILocalVariable(name: "list", arg: 1, scope: !486, file: !11, line: 188, type: !14)
!489 = !DILocation(line: 0, scope: !486)
!490 = !DILocation(line: 189, column: 36, scope: !486)
!491 = !DILocation(line: 189, column: 30, scope: !486)
!492 = !DILocation(line: 0, scope: !409, inlinedAt: !493)
!493 = distinct !DILocation(line: 189, column: 12, scope: !486)
!494 = !DILocation(line: 161, column: 14, scope: !417, inlinedAt: !493, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 161, column: 14, scope: !417, inlinedAt: !493, atomGroup: 1, atomRank: 1)
!496 = !DILocation(line: 162, column: 48, scope: !416, inlinedAt: !493, atomGroup: 2, atomRank: 2)
!497 = !DILocation(line: 0, scope: !416, inlinedAt: !493)
!498 = !DILocation(line: 163, column: 48, scope: !416, inlinedAt: !493)
!499 = !DILocation(line: 163, column: 48, scope: !416, inlinedAt: !493, atomGroup: 3, atomRank: 2)
!500 = !DILocation(line: 165, column: 18, scope: !427, inlinedAt: !493, atomGroup: 4, atomRank: 2)
!501 = !DILocation(line: 165, column: 18, scope: !427, inlinedAt: !493, atomGroup: 4, atomRank: 1)
!502 = !DILocation(line: 166, column: 24, scope: !430, inlinedAt: !493, atomGroup: 5, atomRank: 1)
!503 = !DILocation(line: 167, column: 9, scope: !430, inlinedAt: !493)
!504 = !DILocation(line: 168, column: 19, scope: !433, inlinedAt: !493)
!505 = !DILocation(line: 168, column: 24, scope: !433, inlinedAt: !493, atomGroup: 6, atomRank: 1)
!506 = !DILocation(line: 170, column: 18, scope: !436, inlinedAt: !493, atomGroup: 7, atomRank: 2)
!507 = !DILocation(line: 170, column: 18, scope: !436, inlinedAt: !493, atomGroup: 7, atomRank: 1)
!508 = !DILocation(line: 171, column: 24, scope: !439, inlinedAt: !493, atomGroup: 8, atomRank: 1)
!509 = !DILocation(line: 172, column: 9, scope: !439, inlinedAt: !493)
!510 = !DILocation(line: 173, column: 24, scope: !443, inlinedAt: !493, atomGroup: 9, atomRank: 1)
!511 = !DILocation(line: 175, column: 20, scope: !416, inlinedAt: !493, atomGroup: 10, atomRank: 1)
!512 = !DILocation(line: 176, column: 20, scope: !416, inlinedAt: !493, atomGroup: 11, atomRank: 1)
!513 = !DILocation(line: 177, column: 15, scope: !416, inlinedAt: !493)
!514 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !493)
!515 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !493, atomGroup: 12, atomRank: 2)
!516 = !DILocation(line: 177, column: 20, scope: !416, inlinedAt: !493, atomGroup: 12, atomRank: 1)
!517 = !DILocation(line: 178, column: 5, scope: !416, inlinedAt: !493)
!518 = !DILocation(line: 189, column: 5, scope: !486, atomGroup: 1, atomRank: 1)
!519 = distinct !DISubprogram(name: "List_GetPrev", scope: !11, file: !11, line: 193, type: !520, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !522, keyInstructions: true)
!520 = !DISubroutineType(types: !521)
!521 = !{!101, !101}
!522 = !{!523, !524}
!523 = !DILocalVariable(name: "node", arg: 1, scope: !519, file: !11, line: 193, type: !101)
!524 = !DILocalVariable(name: "prev", scope: !519, file: !11, line: 194, type: !20)
!525 = !DILocation(line: 0, scope: !519)
!526 = !DILocation(line: 196, column: 14, scope: !527, atomGroup: 2, atomRank: 2)
!527 = distinct !DILexicalBlock(scope: !519, file: !11, line: 196, column: 9)
!528 = !DILocation(line: 196, column: 14, scope: !527, atomGroup: 2, atomRank: 1)
!529 = !DILocation(line: 197, column: 22, scope: !530, atomGroup: 3, atomRank: 2)
!530 = distinct !DILexicalBlock(scope: !527, file: !11, line: 196, column: 20)
!531 = !DILocation(line: 198, column: 5, scope: !530)
!532 = !DILocation(line: 199, column: 12, scope: !519, atomGroup: 5, atomRank: 2)
!533 = !DILocation(line: 199, column: 5, scope: !519, atomGroup: 5, atomRank: 1)
!534 = distinct !DISubprogram(name: "List_GetNext", scope: !11, file: !11, line: 203, type: !520, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !535, keyInstructions: true)
!535 = !{!536, !537}
!536 = !DILocalVariable(name: "node", arg: 1, scope: !534, file: !11, line: 203, type: !101)
!537 = !DILocalVariable(name: "next", scope: !534, file: !11, line: 204, type: !20)
!538 = !DILocation(line: 0, scope: !534)
!539 = !DILocation(line: 206, column: 14, scope: !540, atomGroup: 2, atomRank: 2)
!540 = distinct !DILexicalBlock(scope: !534, file: !11, line: 206, column: 9)
!541 = !DILocation(line: 206, column: 14, scope: !540, atomGroup: 2, atomRank: 1)
!542 = !DILocation(line: 207, column: 22, scope: !543)
!543 = distinct !DILexicalBlock(scope: !540, file: !11, line: 206, column: 20)
!544 = !DILocation(line: 207, column: 22, scope: !543, atomGroup: 3, atomRank: 2)
!545 = !DILocation(line: 208, column: 5, scope: !543)
!546 = !DILocation(line: 209, column: 12, scope: !534, atomGroup: 5, atomRank: 2)
!547 = !DILocation(line: 209, column: 5, scope: !534, atomGroup: 5, atomRank: 1)
!548 = distinct !DISubprogram(name: "List_Contains", scope: !11, file: !11, line: 213, type: !549, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !551, keyInstructions: true)
!549 = !DISubroutineType(types: !550)
!550 = !{!32, !14, !101}
!551 = !{!552, !553, !554, !555}
!552 = !DILocalVariable(name: "list", arg: 1, scope: !548, file: !11, line: 213, type: !14)
!553 = !DILocalVariable(name: "node", arg: 2, scope: !548, file: !11, line: 213, type: !101)
!554 = !DILocalVariable(name: "found", scope: !548, file: !11, line: 214, type: !32)
!555 = !DILocalVariable(name: "cur", scope: !548, file: !11, line: 215, type: !20)
!556 = !DILocation(line: 0, scope: !548)
!557 = !DILocation(line: 0, scope: !98, inlinedAt: !558)
!558 = distinct !DILocation(line: 217, column: 16, scope: !548)
!559 = !DILocation(line: 29, column: 14, scope: !107, inlinedAt: !558, atomGroup: 2, atomRank: 2)
!560 = !DILocation(line: 29, column: 14, scope: !107, inlinedAt: !558, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 30, column: 22, scope: !110, inlinedAt: !558, atomGroup: 3, atomRank: 2)
!562 = !DILocation(line: 218, column: 20, scope: !563)
!563 = distinct !DILexicalBlock(scope: !564, file: !11, line: 218, column: 13)
!564 = distinct !DILexicalBlock(scope: !565, file: !11, line: 217, column: 71)
!565 = distinct !DILexicalBlock(scope: !548, file: !11, line: 217, column: 5)
!566 = !DILocation(line: 217, column: 40, scope: !565, atomGroup: 14, atomRank: 1)
!567 = !DILocation(line: 217, column: 5, scope: !548, atomGroup: 15, atomRank: 1)
!568 = !DILocation(line: 217, scope: !548)
!569 = !DILocation(line: 218, column: 17, scope: !563, atomGroup: 5, atomRank: 2)
!570 = !DILocation(line: 218, column: 17, scope: !563, atomGroup: 5, atomRank: 1)
!571 = !DILocation(line: 0, scope: !534, inlinedAt: !572)
!572 = distinct !DILocation(line: 217, column: 52, scope: !565)
!573 = !DILocation(line: 206, column: 14, scope: !540, inlinedAt: !572, atomGroup: 2, atomRank: 2)
!574 = !DILocation(line: 206, column: 14, scope: !540, inlinedAt: !572, atomGroup: 2, atomRank: 1)
!575 = !DILocation(line: 207, column: 22, scope: !543, inlinedAt: !572)
!576 = !DILocation(line: 207, column: 22, scope: !543, inlinedAt: !572, atomGroup: 3, atomRank: 2)
!577 = !DILocation(line: 217, column: 40, scope: !565, atomGroup: 3, atomRank: 1)
!578 = !DILocation(line: 217, column: 5, scope: !548, atomGroup: 4, atomRank: 1)
!579 = distinct !{!579, !580, !581}
!580 = !DILocation(line: 217, column: 5, scope: !548)
!581 = !DILocation(line: 222, column: 5, scope: !548)
!582 = !DILocation(line: 223, column: 5, scope: !548, atomGroup: 11, atomRank: 1)
!583 = distinct !DISubprogram(name: "SList_Init", scope: !11, file: !11, line: 227, type: !584, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !586, keyInstructions: true)
!584 = !DISubroutineType(types: !585)
!585 = !{null, !54}
!586 = !{!587}
!587 = !DILocalVariable(name: "list", arg: 1, scope: !583, file: !11, line: 227, type: !54)
!588 = !DILocation(line: 0, scope: !583)
!589 = !DILocation(line: 228, column: 16, scope: !583, atomGroup: 1, atomRank: 1)
!590 = !DILocation(line: 229, column: 11, scope: !583)
!591 = !DILocation(line: 229, column: 16, scope: !583, atomGroup: 2, atomRank: 1)
!592 = !DILocation(line: 230, column: 11, scope: !583)
!593 = !DILocation(line: 230, column: 17, scope: !583, atomGroup: 3, atomRank: 1)
!594 = !DILocation(line: 231, column: 1, scope: !583, atomGroup: 4, atomRank: 1)
!595 = distinct !DISubprogram(name: "SList_GetHead", scope: !11, file: !11, line: 234, type: !596, scopeLine: 234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !599, keyInstructions: true)
!596 = !DISubroutineType(types: !597)
!597 = !{!598, !54}
!598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!599 = !{!600, !601}
!600 = !DILocalVariable(name: "list", arg: 1, scope: !595, file: !11, line: 234, type: !54)
!601 = !DILocalVariable(name: "node", scope: !595, file: !11, line: 235, type: !59)
!602 = !DILocation(line: 0, scope: !595)
!603 = !DILocation(line: 237, column: 14, scope: !604, atomGroup: 2, atomRank: 2)
!604 = distinct !DILexicalBlock(scope: !595, file: !11, line: 237, column: 9)
!605 = !DILocation(line: 237, column: 14, scope: !604, atomGroup: 2, atomRank: 1)
!606 = !DILocation(line: 238, column: 22, scope: !607, atomGroup: 3, atomRank: 2)
!607 = distinct !DILexicalBlock(scope: !604, file: !11, line: 237, column: 20)
!608 = !DILocation(line: 239, column: 5, scope: !607)
!609 = !DILocation(line: 240, column: 12, scope: !595, atomGroup: 5, atomRank: 2)
!610 = !DILocation(line: 240, column: 5, scope: !595, atomGroup: 5, atomRank: 1)
!611 = distinct !DISubprogram(name: "SList_GetTail", scope: !11, file: !11, line: 244, type: !596, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !612, keyInstructions: true)
!612 = !{!613, !614}
!613 = !DILocalVariable(name: "list", arg: 1, scope: !611, file: !11, line: 244, type: !54)
!614 = !DILocalVariable(name: "node", scope: !611, file: !11, line: 245, type: !59)
!615 = !DILocation(line: 0, scope: !611)
!616 = !DILocation(line: 247, column: 14, scope: !617, atomGroup: 2, atomRank: 2)
!617 = distinct !DILexicalBlock(scope: !611, file: !11, line: 247, column: 9)
!618 = !DILocation(line: 247, column: 14, scope: !617, atomGroup: 2, atomRank: 1)
!619 = !DILocation(line: 248, column: 22, scope: !620)
!620 = distinct !DILexicalBlock(scope: !617, file: !11, line: 247, column: 20)
!621 = !DILocation(line: 248, column: 22, scope: !620, atomGroup: 3, atomRank: 2)
!622 = !DILocation(line: 249, column: 5, scope: !620)
!623 = !DILocation(line: 250, column: 12, scope: !611, atomGroup: 5, atomRank: 2)
!624 = !DILocation(line: 250, column: 5, scope: !611, atomGroup: 5, atomRank: 1)
!625 = distinct !DISubprogram(name: "SList_GetCount", scope: !11, file: !11, line: 254, type: !626, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !628, keyInstructions: true)
!626 = !DISubroutineType(types: !627)
!627 = !{!32, !54}
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "list", arg: 1, scope: !625, file: !11, line: 254, type: !54)
!630 = !DILocalVariable(name: "count", scope: !625, file: !11, line: 255, type: !32)
!631 = !DILocation(line: 0, scope: !625)
!632 = !DILocation(line: 257, column: 14, scope: !633, atomGroup: 2, atomRank: 2)
!633 = distinct !DILexicalBlock(scope: !625, file: !11, line: 257, column: 9)
!634 = !DILocation(line: 257, column: 14, scope: !633, atomGroup: 2, atomRank: 1)
!635 = !DILocation(line: 258, column: 23, scope: !636)
!636 = distinct !DILexicalBlock(scope: !633, file: !11, line: 257, column: 20)
!637 = !DILocation(line: 258, column: 23, scope: !636, atomGroup: 3, atomRank: 2)
!638 = !DILocation(line: 259, column: 5, scope: !636)
!639 = !DILocation(line: 260, column: 5, scope: !625, atomGroup: 5, atomRank: 1)
!640 = distinct !DISubprogram(name: "SList_PushFront", scope: !11, file: !11, line: 264, type: !641, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !643, keyInstructions: true)
!641 = !DISubroutineType(types: !642)
!642 = !{null, !54, !598}
!643 = !{!644, !645}
!644 = !DILocalVariable(name: "list", arg: 1, scope: !640, file: !11, line: 264, type: !54)
!645 = !DILocalVariable(name: "node", arg: 2, scope: !640, file: !11, line: 264, type: !598)
!646 = !DILocation(line: 0, scope: !640)
!647 = !DILocation(line: 265, column: 15, scope: !648)
!648 = distinct !DILexicalBlock(scope: !640, file: !11, line: 265, column: 9)
!649 = !DILocation(line: 265, column: 20, scope: !648, atomGroup: 1, atomRank: 2)
!650 = !DILocation(line: 265, column: 20, scope: !648, atomGroup: 1, atomRank: 1)
!651 = !DILocation(line: 268, column: 22, scope: !652, atomGroup: 3, atomRank: 2)
!652 = distinct !DILexicalBlock(scope: !648, file: !11, line: 267, column: 12)
!653 = !DILocation(line: 268, column: 15, scope: !652)
!654 = !DILocation(line: 268, column: 20, scope: !652, atomGroup: 3, atomRank: 1)
!655 = !DILocation(line: 271, column: 18, scope: !640, atomGroup: 5, atomRank: 2)
!656 = !DILocation(line: 0, scope: !648)
!657 = !DILocation(line: 271, column: 16, scope: !640, atomGroup: 5, atomRank: 1)
!658 = !DILocation(line: 272, column: 11, scope: !640)
!659 = !DILocation(line: 272, column: 16, scope: !640)
!660 = !DILocation(line: 272, column: 16, scope: !640, atomGroup: 6, atomRank: 2)
!661 = !DILocation(line: 272, column: 16, scope: !640, atomGroup: 6, atomRank: 1)
!662 = !DILocation(line: 273, column: 1, scope: !640, atomGroup: 7, atomRank: 1)
!663 = distinct !DISubprogram(name: "SList_PushBack", scope: !11, file: !11, line: 276, type: !641, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !664, keyInstructions: true)
!664 = !{!665, !666}
!665 = !DILocalVariable(name: "list", arg: 1, scope: !663, file: !11, line: 276, type: !54)
!666 = !DILocalVariable(name: "node", arg: 2, scope: !663, file: !11, line: 276, type: !598)
!667 = !DILocation(line: 0, scope: !663)
!668 = !DILocation(line: 277, column: 15, scope: !669)
!669 = distinct !DILexicalBlock(scope: !663, file: !11, line: 277, column: 9)
!670 = !DILocation(line: 277, column: 20, scope: !669, atomGroup: 1, atomRank: 2)
!671 = !DILocation(line: 0, scope: !669)
!672 = !DILocation(line: 277, column: 20, scope: !669, atomGroup: 1, atomRank: 1)
!673 = !DILocation(line: 278, column: 26, scope: !674, atomGroup: 2, atomRank: 1)
!674 = distinct !DILexicalBlock(scope: !669, file: !11, line: 277, column: 26)
!675 = !DILocation(line: 279, column: 5, scope: !674)
!676 = !DILocation(line: 280, column: 20, scope: !677, atomGroup: 3, atomRank: 1)
!677 = distinct !DILexicalBlock(scope: !669, file: !11, line: 279, column: 12)
!678 = !DILocation(line: 283, column: 18, scope: !663, atomGroup: 5, atomRank: 2)
!679 = !DILocation(line: 282, column: 16, scope: !663, atomGroup: 4, atomRank: 1)
!680 = !DILocation(line: 283, column: 16, scope: !663, atomGroup: 5, atomRank: 1)
!681 = !DILocation(line: 284, column: 11, scope: !663)
!682 = !DILocation(line: 284, column: 16, scope: !663)
!683 = !DILocation(line: 284, column: 16, scope: !663, atomGroup: 6, atomRank: 2)
!684 = !DILocation(line: 284, column: 16, scope: !663, atomGroup: 6, atomRank: 1)
!685 = !DILocation(line: 285, column: 1, scope: !663, atomGroup: 7, atomRank: 1)
!686 = distinct !DISubprogram(name: "SList_PrependList", scope: !11, file: !11, line: 288, type: !52, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !687, keyInstructions: true)
!687 = !{!688, !689, !690, !691, !692}
!688 = !DILocalVariable(name: "list", arg: 1, scope: !686, file: !11, line: 288, type: !54)
!689 = !DILocalVariable(name: "other", arg: 2, scope: !686, file: !11, line: 288, type: !54)
!690 = !DILocalVariable(name: "head", scope: !686, file: !11, line: 289, type: !59)
!691 = !DILocalVariable(name: "tail", scope: !686, file: !11, line: 290, type: !59)
!692 = !DILocalVariable(name: "count", scope: !686, file: !11, line: 291, type: !32)
!693 = !DILocation(line: 0, scope: !686)
!694 = !DILocation(line: 289, column: 46, scope: !686, atomGroup: 1, atomRank: 2)
!695 = !DILocation(line: 290, column: 46, scope: !686)
!696 = !DILocation(line: 290, column: 46, scope: !686, atomGroup: 2, atomRank: 2)
!697 = !DILocation(line: 291, column: 24, scope: !686)
!698 = !DILocation(line: 291, column: 24, scope: !686, atomGroup: 3, atomRank: 2)
!699 = !DILocation(line: 293, column: 15, scope: !700, atomGroup: 4, atomRank: 2)
!700 = distinct !DILexicalBlock(scope: !686, file: !11, line: 293, column: 9)
!701 = !DILocation(line: 293, column: 15, scope: !700, atomGroup: 4, atomRank: 1)
!702 = !DILocation(line: 294, column: 19, scope: !703)
!703 = distinct !DILexicalBlock(scope: !704, file: !11, line: 294, column: 13)
!704 = distinct !DILexicalBlock(scope: !700, file: !11, line: 293, column: 21)
!705 = !DILocation(line: 294, column: 24, scope: !703, atomGroup: 5, atomRank: 2)
!706 = !DILocation(line: 294, column: 24, scope: !703, atomGroup: 5, atomRank: 1)
!707 = !DILocation(line: 295, column: 24, scope: !708, atomGroup: 6, atomRank: 1)
!708 = distinct !DILexicalBlock(scope: !703, file: !11, line: 294, column: 30)
!709 = !DILocation(line: 296, column: 24, scope: !708, atomGroup: 7, atomRank: 1)
!710 = !DILocation(line: 297, column: 19, scope: !708)
!711 = !DILocation(line: 297, column: 25, scope: !708)
!712 = !DILocation(line: 297, column: 25, scope: !708, atomGroup: 8, atomRank: 2)
!713 = !DILocation(line: 297, column: 25, scope: !708, atomGroup: 8, atomRank: 1)
!714 = !DILocation(line: 298, column: 9, scope: !708)
!715 = !DILocation(line: 0, scope: !51, inlinedAt: !716)
!716 = distinct !DILocation(line: 299, column: 13, scope: !717)
!717 = distinct !DILexicalBlock(scope: !703, file: !11, line: 298, column: 16)
!718 = !DILocation(line: 13, column: 15, scope: !51, inlinedAt: !716, atomGroup: 1, atomRank: 1)
!719 = !DILocation(line: 14, column: 22, scope: !51, inlinedAt: !716, atomGroup: 2, atomRank: 2)
!720 = !DILocation(line: 14, column: 10, scope: !51, inlinedAt: !716)
!721 = !DILocation(line: 14, column: 15, scope: !51, inlinedAt: !716, atomGroup: 2, atomRank: 1)
!722 = !DILocation(line: 15, column: 23, scope: !51, inlinedAt: !716, atomGroup: 3, atomRank: 2)
!723 = !DILocation(line: 15, column: 10, scope: !51, inlinedAt: !716)
!724 = !DILocation(line: 15, column: 16, scope: !51, inlinedAt: !716, atomGroup: 3, atomRank: 1)
!725 = !DILocation(line: 0, scope: !583, inlinedAt: !726)
!726 = distinct !DILocation(line: 301, column: 9, scope: !704)
!727 = !DILocation(line: 228, column: 16, scope: !583, inlinedAt: !726, atomGroup: 1, atomRank: 1)
!728 = !DILocation(line: 229, column: 16, scope: !583, inlinedAt: !726, atomGroup: 2, atomRank: 1)
!729 = !DILocation(line: 230, column: 17, scope: !583, inlinedAt: !726, atomGroup: 3, atomRank: 1)
!730 = !DILocation(line: 302, column: 5, scope: !704)
!731 = !DILocation(line: 303, column: 1, scope: !686, atomGroup: 9, atomRank: 1)
!732 = distinct !DISubprogram(name: "SList_AppendList", scope: !11, file: !11, line: 306, type: !52, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !733, keyInstructions: true)
!733 = !{!734, !735, !736, !737, !738}
!734 = !DILocalVariable(name: "list", arg: 1, scope: !732, file: !11, line: 306, type: !54)
!735 = !DILocalVariable(name: "other", arg: 2, scope: !732, file: !11, line: 306, type: !54)
!736 = !DILocalVariable(name: "head", scope: !732, file: !11, line: 307, type: !59)
!737 = !DILocalVariable(name: "tail", scope: !732, file: !11, line: 308, type: !59)
!738 = !DILocalVariable(name: "count", scope: !732, file: !11, line: 309, type: !32)
!739 = !DILocation(line: 0, scope: !732)
!740 = !DILocation(line: 307, column: 46, scope: !732, atomGroup: 1, atomRank: 2)
!741 = !DILocation(line: 308, column: 46, scope: !732)
!742 = !DILocation(line: 308, column: 46, scope: !732, atomGroup: 2, atomRank: 2)
!743 = !DILocation(line: 309, column: 24, scope: !732)
!744 = !DILocation(line: 309, column: 24, scope: !732, atomGroup: 3, atomRank: 2)
!745 = !DILocation(line: 311, column: 15, scope: !746, atomGroup: 4, atomRank: 2)
!746 = distinct !DILexicalBlock(scope: !732, file: !11, line: 311, column: 9)
!747 = !DILocation(line: 311, column: 15, scope: !746, atomGroup: 4, atomRank: 1)
!748 = !DILocation(line: 312, column: 19, scope: !749)
!749 = distinct !DILexicalBlock(scope: !750, file: !11, line: 312, column: 13)
!750 = distinct !DILexicalBlock(scope: !746, file: !11, line: 311, column: 21)
!751 = !DILocation(line: 312, column: 24, scope: !749, atomGroup: 5, atomRank: 2)
!752 = !DILocation(line: 312, column: 24, scope: !749, atomGroup: 5, atomRank: 1)
!753 = !DILocation(line: 313, column: 30, scope: !754, atomGroup: 6, atomRank: 1)
!754 = distinct !DILexicalBlock(scope: !749, file: !11, line: 312, column: 30)
!755 = !DILocation(line: 314, column: 24, scope: !754, atomGroup: 7, atomRank: 1)
!756 = !DILocation(line: 315, column: 19, scope: !754)
!757 = !DILocation(line: 315, column: 25, scope: !754)
!758 = !DILocation(line: 315, column: 25, scope: !754, atomGroup: 8, atomRank: 2)
!759 = !DILocation(line: 315, column: 25, scope: !754, atomGroup: 8, atomRank: 1)
!760 = !DILocation(line: 316, column: 9, scope: !754)
!761 = !DILocation(line: 0, scope: !51, inlinedAt: !762)
!762 = distinct !DILocation(line: 317, column: 13, scope: !763)
!763 = distinct !DILexicalBlock(scope: !749, file: !11, line: 316, column: 16)
!764 = !DILocation(line: 13, column: 15, scope: !51, inlinedAt: !762, atomGroup: 1, atomRank: 1)
!765 = !DILocation(line: 14, column: 22, scope: !51, inlinedAt: !762, atomGroup: 2, atomRank: 2)
!766 = !DILocation(line: 14, column: 15, scope: !51, inlinedAt: !762, atomGroup: 2, atomRank: 1)
!767 = !DILocation(line: 15, column: 23, scope: !51, inlinedAt: !762, atomGroup: 3, atomRank: 2)
!768 = !DILocation(line: 15, column: 10, scope: !51, inlinedAt: !762)
!769 = !DILocation(line: 15, column: 16, scope: !51, inlinedAt: !762, atomGroup: 3, atomRank: 1)
!770 = !DILocation(line: 0, scope: !583, inlinedAt: !771)
!771 = distinct !DILocation(line: 319, column: 9, scope: !750)
!772 = !DILocation(line: 228, column: 16, scope: !583, inlinedAt: !771, atomGroup: 1, atomRank: 1)
!773 = !DILocation(line: 229, column: 16, scope: !583, inlinedAt: !771, atomGroup: 2, atomRank: 1)
!774 = !DILocation(line: 230, column: 17, scope: !583, inlinedAt: !771, atomGroup: 3, atomRank: 1)
!775 = !DILocation(line: 320, column: 5, scope: !750)
!776 = !DILocation(line: 321, column: 1, scope: !732, atomGroup: 9, atomRank: 1)
!777 = distinct !DISubprogram(name: "SList_PopFront", scope: !11, file: !11, line: 324, type: !596, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !778, keyInstructions: true)
!778 = !{!779, !780}
!779 = !DILocalVariable(name: "list", arg: 1, scope: !777, file: !11, line: 324, type: !54)
!780 = !DILocalVariable(name: "node", scope: !777, file: !11, line: 325, type: !59)
!781 = !DILocation(line: 0, scope: !777)
!782 = !DILocation(line: 327, column: 15, scope: !783)
!783 = distinct !DILexicalBlock(scope: !777, file: !11, line: 327, column: 9)
!784 = !DILocation(line: 327, column: 20, scope: !783, atomGroup: 2, atomRank: 2)
!785 = !DILocation(line: 327, column: 20, scope: !783, atomGroup: 2, atomRank: 1)
!786 = !DILocation(line: 329, column: 28, scope: !787, atomGroup: 4, atomRank: 2)
!787 = distinct !DILexicalBlock(scope: !783, file: !11, line: 327, column: 26)
!788 = !DILocation(line: 329, column: 20, scope: !787, atomGroup: 4, atomRank: 1)
!789 = !DILocation(line: 330, column: 24, scope: !790, atomGroup: 5, atomRank: 2)
!790 = distinct !DILexicalBlock(scope: !787, file: !11, line: 330, column: 13)
!791 = !DILocation(line: 330, column: 24, scope: !790, atomGroup: 5, atomRank: 1)
!792 = !DILocation(line: 331, column: 19, scope: !793)
!793 = distinct !DILexicalBlock(scope: !790, file: !11, line: 330, column: 30)
!794 = !DILocation(line: 331, column: 24, scope: !793, atomGroup: 6, atomRank: 1)
!795 = !DILocation(line: 332, column: 9, scope: !793)
!796 = !DILocation(line: 333, column: 20, scope: !787, atomGroup: 7, atomRank: 1)
!797 = !DILocation(line: 334, column: 15, scope: !787)
!798 = !DILocation(line: 334, column: 20, scope: !787)
!799 = !DILocation(line: 334, column: 20, scope: !787, atomGroup: 8, atomRank: 2)
!800 = !DILocation(line: 334, column: 20, scope: !787, atomGroup: 8, atomRank: 1)
!801 = !DILocation(line: 335, column: 5, scope: !787)
!802 = !DILocation(line: 336, column: 12, scope: !777, atomGroup: 10, atomRank: 2)
!803 = !DILocation(line: 336, column: 5, scope: !777, atomGroup: 10, atomRank: 1)
!804 = distinct !DISubprogram(name: "SList_GetNext", scope: !11, file: !11, line: 340, type: !805, scopeLine: 340, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !807, keyInstructions: true)
!805 = !DISubroutineType(types: !806)
!806 = !{!598, !598}
!807 = !{!808, !809}
!808 = !DILocalVariable(name: "node", arg: 1, scope: !804, file: !11, line: 340, type: !598)
!809 = !DILocalVariable(name: "next", scope: !804, file: !11, line: 341, type: !59)
!810 = !DILocation(line: 0, scope: !804)
!811 = !DILocation(line: 343, column: 14, scope: !812, atomGroup: 2, atomRank: 2)
!812 = distinct !DILexicalBlock(scope: !804, file: !11, line: 343, column: 9)
!813 = !DILocation(line: 343, column: 14, scope: !812, atomGroup: 2, atomRank: 1)
!814 = !DILocation(line: 344, column: 22, scope: !815, atomGroup: 3, atomRank: 2)
!815 = distinct !DILexicalBlock(scope: !812, file: !11, line: 343, column: 20)
!816 = !DILocation(line: 345, column: 5, scope: !815)
!817 = !DILocation(line: 346, column: 12, scope: !804, atomGroup: 5, atomRank: 2)
!818 = !DILocation(line: 346, column: 5, scope: !804, atomGroup: 5, atomRank: 1)
!819 = distinct !DISubprogram(name: "SList_Contains", scope: !11, file: !11, line: 350, type: !820, scopeLine: 350, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !822, keyInstructions: true)
!820 = !DISubroutineType(types: !821)
!821 = !{!32, !54, !598}
!822 = !{!823, !824, !825, !826}
!823 = !DILocalVariable(name: "list", arg: 1, scope: !819, file: !11, line: 350, type: !54)
!824 = !DILocalVariable(name: "node", arg: 2, scope: !819, file: !11, line: 350, type: !598)
!825 = !DILocalVariable(name: "found", scope: !819, file: !11, line: 351, type: !32)
!826 = !DILocalVariable(name: "cur", scope: !819, file: !11, line: 352, type: !59)
!827 = !DILocation(line: 0, scope: !819)
!828 = !DILocation(line: 0, scope: !595, inlinedAt: !829)
!829 = distinct !DILocation(line: 354, column: 16, scope: !819)
!830 = !DILocation(line: 237, column: 14, scope: !604, inlinedAt: !829, atomGroup: 2, atomRank: 2)
!831 = !DILocation(line: 237, column: 14, scope: !604, inlinedAt: !829, atomGroup: 2, atomRank: 1)
!832 = !DILocation(line: 238, column: 22, scope: !607, inlinedAt: !829, atomGroup: 3, atomRank: 2)
!833 = !DILocation(line: 355, column: 20, scope: !834)
!834 = distinct !DILexicalBlock(scope: !835, file: !11, line: 355, column: 13)
!835 = distinct !DILexicalBlock(scope: !836, file: !11, line: 354, column: 73)
!836 = distinct !DILexicalBlock(scope: !819, file: !11, line: 354, column: 5)
!837 = !DILocation(line: 354, column: 41, scope: !836, atomGroup: 18, atomRank: 1)
!838 = !DILocation(line: 354, column: 5, scope: !819, atomGroup: 19, atomRank: 1)
!839 = !DILocation(line: 354, scope: !819)
!840 = !DILocation(line: 355, column: 17, scope: !834, atomGroup: 5, atomRank: 2)
!841 = !DILocation(line: 355, column: 17, scope: !834, atomGroup: 5, atomRank: 1)
!842 = !DILocation(line: 0, scope: !804, inlinedAt: !843)
!843 = distinct !DILocation(line: 354, column: 53, scope: !836)
!844 = !DILocation(line: 343, column: 14, scope: !812, inlinedAt: !843, atomGroup: 2, atomRank: 2)
!845 = !DILocation(line: 343, column: 14, scope: !812, inlinedAt: !843, atomGroup: 2, atomRank: 1)
!846 = !DILocation(line: 344, column: 22, scope: !815, inlinedAt: !843, atomGroup: 3, atomRank: 2)
!847 = !DILocation(line: 354, column: 41, scope: !836, atomGroup: 3, atomRank: 1)
!848 = !DILocation(line: 354, column: 5, scope: !819, atomGroup: 4, atomRank: 1)
!849 = distinct !{!849, !850, !851}
!850 = !DILocation(line: 354, column: 5, scope: !819)
!851 = !DILocation(line: 359, column: 5, scope: !819)
!852 = !DILocation(line: 360, column: 5, scope: !819, atomGroup: 11, atomRank: 1)
