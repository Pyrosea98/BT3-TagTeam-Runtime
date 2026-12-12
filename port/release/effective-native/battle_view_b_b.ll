; ModuleID = '/src/src/battle/view_b_b.c'
source_filename = "/src/src/battle/view_b_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ChrTblEntry = type { i32, i32, i16, i16, i16, i16, [7 x i32], [4 x i8], float, float, [4 x i8] }
%struct.SaveRec = type { [20 x i8], i16, i16, i32 }
%struct.SaveCustom = type { [3 x [8 x i16]], i32, i16, i16 }
%struct.ItemTblEntry = type { i8, [2 x i8], i8, [8 x i8], [4 x i16], i32, [4 x i32] }

@gCommonRes = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2147483648) i32 @ChrTbl_WrapCostume(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !73 {
    #dbg_value(i32 %0, !79, !DIExpression(), !85)
    #dbg_value(ptr %1, !80, !DIExpression(), !85)
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !86
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !86
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !87
    #dbg_value(ptr addrspace(271) %5, !81, !DIExpression(), !85)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !88
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !88
  %8 = and i32 %7, -4, !dbg !89
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !90
    #dbg_value(ptr addrspace(271) %9, !82, !DIExpression(), !85)
  %10 = tail call i32 @Port_Beta8CostumeCount(i32 noundef %0, ptr noundef %1) #5, !dbg !91
    #dbg_value(i32 %10, !83, !DIExpression(), !92)
  %11 = icmp slt i32 %10, 0, !dbg !93
  br i1 %11, label %12, label %34

12:                                               ; preds = %2
  %13 = icmp eq ptr %1, null, !dbg !95
  br i1 %13, label %29, label %14, !dbg !97

14:                                               ; preds = %12
  %15 = load i32, ptr %1, align 4, !dbg !98
  %16 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %9, i32 %0, !dbg !99
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 10, !dbg !100
  %18 = load i16, ptr addrspace(271) %17, align 2, !dbg !100
  %19 = zext i16 %18 to i32, !dbg !99
  %20 = icmp slt i32 %15, %19, !dbg !101
  br i1 %20, label %22, label %21, !dbg !102

21:                                               ; preds = %14
  store i32 0, ptr %1, align 4, !dbg !103
  br label %24, !dbg !105

22:                                               ; preds = %14
  %23 = icmp slt i32 %15, 0, !dbg !109
  br i1 %23, label %28, label %24, !dbg !110

24:                                               ; preds = %21, %22
  %25 = phi i32 [ 0, %21 ], [ %15, %22 ]
  %26 = tail call i32 @Port_Beta8CostumeSelectable(i32 noundef %0, i32 noundef %25) #5, !dbg !111
  %27 = icmp eq i32 %26, 0, !dbg !112
  br i1 %27, label %28, label %29, !dbg !113

28:                                               ; preds = %24, %22
  store i32 0, ptr %1, align 4, !dbg !114
  br label %29, !dbg !115

29:                                               ; preds = %12, %24, %28
  %30 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %9, i32 %0, !dbg !116
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 10, !dbg !117
  %32 = load i16, ptr addrspace(271) %31, align 2, !dbg !118
  %33 = zext i16 %32 to i32, !dbg !119
  br label %34, !dbg !120

34:                                               ; preds = %2, %29
  %35 = phi i32 [ %33, %29 ], [ %10, %2 ], !dbg !85
  ret i32 %35, !dbg !121
}

; Function Attrs: noimplicitfloat
declare !dbg !122 dso_local i32 @Port_Beta8CostumeCount(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !123 dso_local i32 @Port_Beta8CostumeSelectable(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 65536) i32 @ChrTbl_GetCost(i32 noundef %0) local_unnamed_addr #2 !dbg !126 {
    #dbg_value(i32 %0, !130, !DIExpression(), !133)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !134
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !134
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !135
    #dbg_value(ptr addrspace(271) %4, !131, !DIExpression(), !133)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !136
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !136
  %7 = and i32 %6, -4, !dbg !137
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !138
    #dbg_value(ptr addrspace(271) %8, !132, !DIExpression(), !133)
  %9 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %8, i32 %0, !dbg !139
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !140
  %11 = load i16, ptr addrspace(271) %10, align 4, !dbg !141
  %12 = zext i16 %11 to i32, !dbg !142
  ret i32 %12, !dbg !143
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 131071) i32 @ChrTbl_GetLevel(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !144 {
    #dbg_value(i32 %0, !148, !DIExpression(), !154)
    #dbg_value(i32 %1, !149, !DIExpression(), !154)
    #dbg_value(i32 %2, !150, !DIExpression(), !154)
  %4 = icmp eq i32 %2, 0, !dbg !155
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !157
  %6 = getelementptr %struct.SaveRec, ptr addrspace(271) %5, i32 %1, !dbg !157
  %7 = getelementptr i8, ptr addrspace(271) %6, i32 11604, !dbg !157
  %8 = getelementptr %struct.SaveCustom, ptr addrspace(271) %5, i32 %1, !dbg !157
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 6204, !dbg !157
  %10 = select i1 %4, ptr addrspace(271) %9, ptr addrspace(271) %7, !dbg !157
  %11 = load i16, ptr addrspace(271) %10, align 4, !dbg !158
  %12 = zext i16 %11 to i32, !dbg !158
    #dbg_value(i32 %12, !151, !DIExpression(), !154)
  %13 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !159
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !159
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !160
    #dbg_value(ptr addrspace(271) %15, !152, !DIExpression(), !154)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !161
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !161
  %18 = and i32 %17, -4, !dbg !162
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %18, !dbg !163
    #dbg_value(ptr addrspace(271) %19, !153, !DIExpression(), !154)
  %20 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %19, i32 %0, !dbg !164
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 14, !dbg !165
  %22 = load i16, ptr addrspace(271) %21, align 2, !dbg !165
  %23 = zext i16 %22 to i32, !dbg !164
  %24 = add nuw nsw i32 %23, %12, !dbg !166
  ret i32 %24, !dbg !167
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ChrTbl_GetExp(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !168 {
    #dbg_value(i32 %0, !172, !DIExpression(), !176)
    #dbg_value(i32 %1, !173, !DIExpression(), !176)
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !177
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !177
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !178
    #dbg_value(ptr addrspace(271) %5, !174, !DIExpression(), !176)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !179
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !179
  %8 = and i32 %7, -4, !dbg !180
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !181
    #dbg_value(ptr addrspace(271) %9, !175, !DIExpression(), !176)
  %10 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %9, i32 %0, !dbg !182
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !183
  %12 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !184
  %13 = getelementptr %struct.SaveCustom, ptr addrspace(271) %12, i32 %1, !dbg !184
  %14 = getelementptr i8, ptr addrspace(271) %13, i32 6204, !dbg !185
  %15 = load i16, ptr addrspace(271) %14, align 4, !dbg !185
  %16 = zext i16 %15 to i32, !dbg !182
  %17 = getelementptr inbounds nuw i32, ptr addrspace(271) %11, i32 %16, !dbg !182
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !186
  ret i32 %18, !dbg !187
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ChrTbl_GetMaxExp(i32 noundef %0) local_unnamed_addr #2 !dbg !188 {
    #dbg_value(i32 %0, !190, !DIExpression(), !195)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !196
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !196
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !197
    #dbg_value(ptr addrspace(271) %4, !191, !DIExpression(), !195)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !198
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !198
  %7 = and i32 %6, -4, !dbg !199
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !200
    #dbg_value(ptr addrspace(271) %8, !192, !DIExpression(), !195)
    #dbg_value(i32 0, !194, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
  %9 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %8, i32 %0, !dbg !201
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !205
    #dbg_value(i32 0, !194, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
    #dbg_value(i32 0, !194, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(), !195)
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !201
  %12 = icmp eq i32 %11, 0, !dbg !206
    #dbg_value(i32 %11, !194, !DIExpression(), !195)
    #dbg_value(i32 0, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %12, label %38, label %13, !dbg !207

13:                                               ; preds = %1
    #dbg_value(i32 %11, !194, !DIExpression(), !195)
    #dbg_value(i32 1, !193, !DIExpression(), !195)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !201
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !201
  %16 = icmp eq i32 %15, 0, !dbg !208
    #dbg_value(i32 %15, !194, !DIExpression(), !195)
    #dbg_value(i32 1, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %16, label %38, label %17, !dbg !209

17:                                               ; preds = %13
    #dbg_value(i32 %15, !194, !DIExpression(), !195)
    #dbg_value(i32 2, !193, !DIExpression(), !195)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !201
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !201
  %20 = icmp eq i32 %19, 0, !dbg !210
    #dbg_value(i32 %19, !194, !DIExpression(), !195)
    #dbg_value(i32 2, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %20, label %38, label %21, !dbg !211

21:                                               ; preds = %17
    #dbg_value(i32 %19, !194, !DIExpression(), !195)
    #dbg_value(i32 3, !193, !DIExpression(), !195)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !201
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !201
  %24 = icmp eq i32 %23, 0, !dbg !212
    #dbg_value(i32 %23, !194, !DIExpression(), !195)
    #dbg_value(i32 3, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %24, label %38, label %25, !dbg !213

25:                                               ; preds = %21
    #dbg_value(i32 %23, !194, !DIExpression(), !195)
    #dbg_value(i32 4, !193, !DIExpression(), !195)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !201
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !201
  %28 = icmp eq i32 %27, 0, !dbg !214
    #dbg_value(i32 %27, !194, !DIExpression(), !195)
    #dbg_value(i32 4, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %28, label %38, label %29, !dbg !215

29:                                               ; preds = %25
    #dbg_value(i32 %27, !194, !DIExpression(), !195)
    #dbg_value(i32 5, !193, !DIExpression(), !195)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !201
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !201
  %32 = icmp eq i32 %31, 0, !dbg !216
    #dbg_value(i32 %31, !194, !DIExpression(), !195)
    #dbg_value(i32 5, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  br i1 %32, label %38, label %33, !dbg !217

33:                                               ; preds = %29
    #dbg_value(i32 %31, !194, !DIExpression(), !195)
    #dbg_value(i32 6, !193, !DIExpression(), !195)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !201
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !201
  %36 = icmp eq i32 %35, 0, !dbg !218
    #dbg_value(i32 %35, !194, !DIExpression(), !195)
    #dbg_value(i32 6, !193, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !195)
  %37 = select i1 %36, i32 %31, i32 %35, !dbg !219
  br label %38, !dbg !219

38:                                               ; preds = %33, %29, %25, %21, %17, %13, %1
  %39 = phi i32 [ 0, %1 ], [ %27, %29 ], [ %11, %13 ], [ %37, %33 ], [ %15, %17 ], [ %23, %25 ], [ %19, %21 ], !dbg !195
  ret i32 %39, !dbg !220
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 1786) i32 @ItemSet_Fit(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, ptr noundef captures(address_is_null) %3) local_unnamed_addr #3 !dbg !221 {
    #dbg_value(ptr %0, !227, !DIExpression(), !237)
    #dbg_value(ptr %1, !228, !DIExpression(), !237)
    #dbg_value(i32 %2, !229, !DIExpression(), !237)
    #dbg_value(ptr %3, !230, !DIExpression(), !237)
    #dbg_value(i32 0, !231, !DIExpression(), !237)
  %5 = icmp eq ptr %3, null, !dbg !238
  br i1 %5, label %7, label %6, !dbg !240

6:                                                ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !241
  br label %7, !dbg !243

7:                                                ; preds = %6, %4
    #dbg_value(i32 0, !231, !DIExpression(), !237)
    #dbg_value(i64 0, !232, !DIExpression(), !237)
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !244
    #dbg_value(ptr addrspace(271) %8, !235, !DIExpression(), !237)
  %9 = load i16, ptr addrspace(271) %8, align 2, !dbg !247
  %10 = icmp eq i16 %9, 0, !dbg !249
  br i1 %10, label %50, label %11, !dbg !250

11:                                               ; preds = %7
  %12 = zext i16 %9 to i64, !dbg !247
  %13 = add nuw nsw i64 %12, 4294967295, !dbg !251
  %14 = and i64 %13, 4294967295, !dbg !253
  %15 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %14, !dbg !253
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 3, !dbg !254
  %17 = load i8, ptr %16, align 1, !dbg !254
  %18 = zext i8 %17 to i32, !dbg !253
    #dbg_value(i32 %18, !234, !DIExpression(), !237)
  %19 = icmp slt i32 %2, %18, !dbg !255
  br i1 %19, label %22, label %20, !dbg !257

20:                                               ; preds = %11
    #dbg_value(i32 %18, !231, !DIExpression(), !237)
  br i1 %5, label %50, label %21, !dbg !258

21:                                               ; preds = %20
  store i32 1, ptr %3, align 4, !dbg !261
  br label %50, !dbg !263

22:                                               ; preds = %146, %128, %110, %92, %74, %56, %11
  %23 = phi i32 [ 0, %11 ], [ %51, %56 ], [ %69, %74 ], [ %87, %92 ], [ %105, %110 ], [ %123, %128 ], [ %141, %146 ]
  %24 = phi i64 [ 0, %11 ], [ 1, %56 ], [ 2, %74 ], [ 3, %92 ], [ 4, %110 ], [ 5, %128 ], [ 6, %146 ]
    #dbg_value(i64 %24, !233, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !237)
    #dbg_value(i64 %24, !233, !DIExpression(), !237)
  %25 = getelementptr inbounds nuw i16, ptr %0, i64 %24, !dbg !264
  store i16 0, ptr %25, align 2, !dbg !268
  %26 = add nuw nsw i64 %24, 1, !dbg !269
    #dbg_value(i64 %26, !233, !DIExpression(), !237)
  %27 = icmp eq i64 %26, 7, !dbg !270
  br i1 %27, label %158, label %28, !dbg !271, !llvm.loop !272

28:                                               ; preds = %22
    #dbg_value(i64 %26, !233, !DIExpression(), !237)
  %29 = getelementptr inbounds nuw i16, ptr %0, i64 %26, !dbg !264
  store i16 0, ptr %29, align 2, !dbg !275
  %30 = add nuw nsw i64 %24, 2, !dbg !276
    #dbg_value(i64 %30, !233, !DIExpression(), !237)
  %31 = icmp eq i64 %30, 7, !dbg !277
  br i1 %31, label %158, label %32, !dbg !278, !llvm.loop !272

32:                                               ; preds = %28
    #dbg_value(i64 %30, !233, !DIExpression(), !237)
  %33 = getelementptr inbounds nuw i16, ptr %0, i64 %30, !dbg !264
  store i16 0, ptr %33, align 2, !dbg !279
  %34 = add nuw nsw i64 %24, 3, !dbg !280
    #dbg_value(i64 %34, !233, !DIExpression(), !237)
  %35 = icmp eq i64 %34, 7, !dbg !281
  br i1 %35, label %158, label %36, !dbg !282, !llvm.loop !272

36:                                               ; preds = %32
    #dbg_value(i64 %34, !233, !DIExpression(), !237)
  %37 = getelementptr inbounds nuw i16, ptr %0, i64 %34, !dbg !264
  store i16 0, ptr %37, align 2, !dbg !283
  %38 = add nuw nsw i64 %24, 4, !dbg !284
    #dbg_value(i64 %38, !233, !DIExpression(), !237)
  %39 = icmp eq i64 %38, 7, !dbg !285
  br i1 %39, label %158, label %40, !dbg !286, !llvm.loop !272

40:                                               ; preds = %36
    #dbg_value(i64 %38, !233, !DIExpression(), !237)
  %41 = getelementptr inbounds nuw i16, ptr %0, i64 %38, !dbg !264
  store i16 0, ptr %41, align 2, !dbg !287
  %42 = add nuw nsw i64 %24, 5, !dbg !288
    #dbg_value(i64 %42, !233, !DIExpression(), !237)
  %43 = icmp eq i64 %42, 7, !dbg !289
  br i1 %43, label %158, label %44, !dbg !290, !llvm.loop !272

44:                                               ; preds = %40
    #dbg_value(i64 %42, !233, !DIExpression(), !237)
  %45 = getelementptr inbounds nuw i16, ptr %0, i64 %42, !dbg !264
  store i16 0, ptr %45, align 2, !dbg !291
  %46 = add nuw nsw i64 %24, 6, !dbg !292
    #dbg_value(i64 %46, !233, !DIExpression(), !237)
  %47 = icmp eq i64 %46, 7, !dbg !293
  br i1 %47, label %158, label %48, !dbg !294, !llvm.loop !272

48:                                               ; preds = %44
    #dbg_value(i64 %46, !233, !DIExpression(), !237)
  %49 = getelementptr inbounds nuw i16, ptr %0, i64 %46, !dbg !264
  store i16 0, ptr %49, align 2, !dbg !295
    #dbg_value(i64 %24, !233, !DIExpression(DW_OP_plus_uconst, 7, DW_OP_stack_value), !237)
  br label %158, !dbg !296

50:                                               ; preds = %7, %20, %21
  %51 = phi i32 [ %18, %21 ], [ %18, %20 ], [ 0, %7 ], !dbg !237
    #dbg_value(i32 %51, !231, !DIExpression(), !237)
    #dbg_value(i64 1, !232, !DIExpression(), !237)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !297
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !298
    #dbg_value(ptr addrspace(271) %53, !235, !DIExpression(), !237)
  %54 = load i16, ptr addrspace(271) %53, align 2, !dbg !247
  %55 = icmp eq i16 %54, 0, !dbg !299
  br i1 %55, label %68, label %56, !dbg !300

56:                                               ; preds = %50
  %57 = zext i16 %54 to i64, !dbg !247
  %58 = add nuw nsw i64 %57, 4294967295, !dbg !251
  %59 = and i64 %58, 4294967295, !dbg !253
  %60 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %59, !dbg !253
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 3, !dbg !254
  %62 = load i8, ptr %61, align 1, !dbg !254
  %63 = zext i8 %62 to i32, !dbg !253
  %64 = add nuw nsw i32 %51, %63, !dbg !301
    #dbg_value(i32 %64, !234, !DIExpression(), !237)
  %65 = icmp slt i32 %2, %64, !dbg !302
  br i1 %65, label %22, label %66, !dbg !303

66:                                               ; preds = %56
    #dbg_value(i32 %64, !231, !DIExpression(), !237)
  br i1 %5, label %68, label %67, !dbg !304

67:                                               ; preds = %66
  store i32 2, ptr %3, align 4, !dbg !305
  br label %68, !dbg !263

68:                                               ; preds = %67, %66, %50
  %69 = phi i32 [ %64, %67 ], [ %64, %66 ], [ %51, %50 ], !dbg !237
    #dbg_value(i32 %69, !231, !DIExpression(), !237)
    #dbg_value(i64 2, !232, !DIExpression(), !237)
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !306
  %71 = addrspacecast ptr %70 to ptr addrspace(271), !dbg !307
    #dbg_value(ptr addrspace(271) %71, !235, !DIExpression(), !237)
  %72 = load i16, ptr addrspace(271) %71, align 2, !dbg !247
  %73 = icmp eq i16 %72, 0, !dbg !308
  br i1 %73, label %86, label %74, !dbg !309

74:                                               ; preds = %68
  %75 = zext i16 %72 to i64, !dbg !247
  %76 = add nuw nsw i64 %75, 4294967295, !dbg !251
  %77 = and i64 %76, 4294967295, !dbg !253
  %78 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %77, !dbg !253
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 3, !dbg !254
  %80 = load i8, ptr %79, align 1, !dbg !254
  %81 = zext i8 %80 to i32, !dbg !253
  %82 = add nuw nsw i32 %69, %81, !dbg !310
    #dbg_value(i32 %82, !234, !DIExpression(), !237)
  %83 = icmp slt i32 %2, %82, !dbg !311
  br i1 %83, label %22, label %84, !dbg !312

84:                                               ; preds = %74
    #dbg_value(i32 %82, !231, !DIExpression(), !237)
  br i1 %5, label %86, label %85, !dbg !313

85:                                               ; preds = %84
  store i32 3, ptr %3, align 4, !dbg !314
  br label %86, !dbg !263

86:                                               ; preds = %85, %84, %68
  %87 = phi i32 [ %82, %85 ], [ %82, %84 ], [ %69, %68 ], !dbg !237
    #dbg_value(i32 %87, !231, !DIExpression(), !237)
    #dbg_value(i64 3, !232, !DIExpression(), !237)
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !315
  %89 = addrspacecast ptr %88 to ptr addrspace(271), !dbg !316
    #dbg_value(ptr addrspace(271) %89, !235, !DIExpression(), !237)
  %90 = load i16, ptr addrspace(271) %89, align 2, !dbg !247
  %91 = icmp eq i16 %90, 0, !dbg !317
  br i1 %91, label %104, label %92, !dbg !318

92:                                               ; preds = %86
  %93 = zext i16 %90 to i64, !dbg !247
  %94 = add nuw nsw i64 %93, 4294967295, !dbg !251
  %95 = and i64 %94, 4294967295, !dbg !253
  %96 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %95, !dbg !253
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 3, !dbg !254
  %98 = load i8, ptr %97, align 1, !dbg !254
  %99 = zext i8 %98 to i32, !dbg !253
  %100 = add nuw nsw i32 %87, %99, !dbg !319
    #dbg_value(i32 %100, !234, !DIExpression(), !237)
  %101 = icmp slt i32 %2, %100, !dbg !320
  br i1 %101, label %22, label %102, !dbg !321

102:                                              ; preds = %92
    #dbg_value(i32 %100, !231, !DIExpression(), !237)
  br i1 %5, label %104, label %103, !dbg !322

103:                                              ; preds = %102
  store i32 4, ptr %3, align 4, !dbg !323
  br label %104, !dbg !263

104:                                              ; preds = %103, %102, %86
  %105 = phi i32 [ %100, %103 ], [ %100, %102 ], [ %87, %86 ], !dbg !237
    #dbg_value(i32 %105, !231, !DIExpression(), !237)
    #dbg_value(i64 4, !232, !DIExpression(), !237)
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !324
  %107 = addrspacecast ptr %106 to ptr addrspace(271), !dbg !325
    #dbg_value(ptr addrspace(271) %107, !235, !DIExpression(), !237)
  %108 = load i16, ptr addrspace(271) %107, align 2, !dbg !247
  %109 = icmp eq i16 %108, 0, !dbg !326
  br i1 %109, label %122, label %110, !dbg !327

110:                                              ; preds = %104
  %111 = zext i16 %108 to i64, !dbg !247
  %112 = add nuw nsw i64 %111, 4294967295, !dbg !251
  %113 = and i64 %112, 4294967295, !dbg !253
  %114 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %113, !dbg !253
  %115 = getelementptr inbounds nuw i8, ptr %114, i64 3, !dbg !254
  %116 = load i8, ptr %115, align 1, !dbg !254
  %117 = zext i8 %116 to i32, !dbg !253
  %118 = add nuw nsw i32 %105, %117, !dbg !328
    #dbg_value(i32 %118, !234, !DIExpression(), !237)
  %119 = icmp slt i32 %2, %118, !dbg !329
  br i1 %119, label %22, label %120, !dbg !330

120:                                              ; preds = %110
    #dbg_value(i32 %118, !231, !DIExpression(), !237)
  br i1 %5, label %122, label %121, !dbg !331

121:                                              ; preds = %120
  store i32 5, ptr %3, align 4, !dbg !332
  br label %122, !dbg !263

122:                                              ; preds = %121, %120, %104
  %123 = phi i32 [ %118, %121 ], [ %118, %120 ], [ %105, %104 ], !dbg !237
    #dbg_value(i32 %123, !231, !DIExpression(), !237)
    #dbg_value(i64 5, !232, !DIExpression(), !237)
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !333
  %125 = addrspacecast ptr %124 to ptr addrspace(271), !dbg !334
    #dbg_value(ptr addrspace(271) %125, !235, !DIExpression(), !237)
  %126 = load i16, ptr addrspace(271) %125, align 2, !dbg !247
  %127 = icmp eq i16 %126, 0, !dbg !335
  br i1 %127, label %140, label %128, !dbg !336

128:                                              ; preds = %122
  %129 = zext i16 %126 to i64, !dbg !247
  %130 = add nuw nsw i64 %129, 4294967295, !dbg !251
  %131 = and i64 %130, 4294967295, !dbg !253
  %132 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %131, !dbg !253
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 3, !dbg !254
  %134 = load i8, ptr %133, align 1, !dbg !254
  %135 = zext i8 %134 to i32, !dbg !253
  %136 = add nuw nsw i32 %123, %135, !dbg !337
    #dbg_value(i32 %136, !234, !DIExpression(), !237)
  %137 = icmp slt i32 %2, %136, !dbg !338
  br i1 %137, label %22, label %138, !dbg !339

138:                                              ; preds = %128
    #dbg_value(i32 %136, !231, !DIExpression(), !237)
  br i1 %5, label %140, label %139, !dbg !340

139:                                              ; preds = %138
  store i32 6, ptr %3, align 4, !dbg !341
  br label %140, !dbg !263

140:                                              ; preds = %139, %138, %122
  %141 = phi i32 [ %136, %139 ], [ %136, %138 ], [ %123, %122 ], !dbg !237
    #dbg_value(i32 %141, !231, !DIExpression(), !237)
    #dbg_value(i64 6, !232, !DIExpression(), !237)
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !342
  %143 = addrspacecast ptr %142 to ptr addrspace(271), !dbg !343
    #dbg_value(ptr addrspace(271) %143, !235, !DIExpression(), !237)
  %144 = load i16, ptr addrspace(271) %143, align 2, !dbg !247
  %145 = icmp eq i16 %144, 0, !dbg !344
  br i1 %145, label %158, label %146, !dbg !345

146:                                              ; preds = %140
  %147 = zext i16 %144 to i64, !dbg !247
  %148 = add nuw nsw i64 %147, 4294967295, !dbg !251
  %149 = and i64 %148, 4294967295, !dbg !253
  %150 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %149, !dbg !253
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 3, !dbg !254
  %152 = load i8, ptr %151, align 1, !dbg !254
  %153 = zext i8 %152 to i32, !dbg !253
  %154 = add nuw nsw i32 %141, %153, !dbg !346
    #dbg_value(i32 %154, !234, !DIExpression(), !237)
  %155 = icmp slt i32 %2, %154, !dbg !347
  br i1 %155, label %22, label %156, !dbg !348

156:                                              ; preds = %146
    #dbg_value(i32 %154, !231, !DIExpression(), !237)
  br i1 %5, label %165, label %157, !dbg !349

157:                                              ; preds = %156
  store i32 7, ptr %3, align 4, !dbg !350
  br label %160, !dbg !351

158:                                              ; preds = %22, %28, %32, %36, %40, %44, %48, %140
  %159 = phi i32 [ %141, %140 ], [ %23, %48 ], [ %23, %44 ], [ %23, %40 ], [ %23, %36 ], [ %23, %32 ], [ %23, %28 ], [ %23, %22 ]
  br i1 %5, label %165, label %160, !dbg !351

160:                                              ; preds = %157, %158
  %161 = phi i32 [ %154, %157 ], [ %159, %158 ]
  %162 = sub i32 %2, %161, !dbg !353
  %163 = load i32, ptr %3, align 4, !dbg !355
  %164 = add nsw i32 %162, %163, !dbg !356
  store i32 %164, ptr %3, align 4, !dbg !357
  br label %165, !dbg !358

165:                                              ; preds = %156, %160, %158
  %166 = phi i32 [ %159, %158 ], [ %161, %160 ], [ %154, %156 ]
  ret i32 %166, !dbg !359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemSet_GetBonus(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !360 {
    #dbg_value(ptr %0, !364, !DIExpression(), !371)
    #dbg_value(ptr %1, !365, !DIExpression(), !371)
    #dbg_value(ptr %2, !366, !DIExpression(), !371)
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 20) #5, !dbg !372
    #dbg_value(i32 0, !367, !DIExpression(), !371)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16
  br label %9, !dbg !373

9:                                                ; preds = %3, %48
  %10 = phi i64 [ 0, %3 ], [ %49, %48 ]
    #dbg_value(i64 %10, !367, !DIExpression(), !371)
  %11 = getelementptr inbounds nuw i16, ptr %0, i64 %10, !dbg !374
  %12 = load i16, ptr %11, align 2, !dbg !374
  %13 = icmp eq i16 %12, 0, !dbg !378
  br i1 %13, label %48, label %14, !dbg !379

14:                                               ; preds = %9
  %15 = zext i16 %12 to i64, !dbg !374
  %16 = add nuw nsw i64 %15, 4294967295, !dbg !380
  %17 = and i64 %16, 4294967295, !dbg !382
    #dbg_value(i64 %16, !369, !DIExpression(), !371)
  %18 = getelementptr inbounds nuw %struct.ItemTblEntry, ptr %1, i64 %17, !dbg !382
  %19 = load i8, ptr %18, align 4, !dbg !384
  %20 = icmp eq i8 %19, 1, !dbg !385
  br i1 %20, label %21, label %27, !dbg !386

21:                                               ; preds = %14
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 3, !dbg !387
  %23 = load i8, ptr %22, align 1, !dbg !387
  %24 = zext i8 %23 to i32, !dbg !389
  %25 = load i32, ptr %2, align 4, !dbg !390
  %26 = add nsw i32 %25, %24, !dbg !391
  store i32 %26, ptr %2, align 4, !dbg !392
  br label %27, !dbg !393

27:                                               ; preds = %21, %14
    #dbg_value(i32 0, !368, !DIExpression(), !371)
  %28 = getelementptr inbounds nuw i8, ptr %18, i64 12
    #dbg_value(i64 0, !368, !DIExpression(), !371)
  %29 = load i16, ptr %28, align 2, !dbg !394
  %30 = sext i16 %29 to i32, !dbg !394
  %31 = load i32, ptr %5, align 4, !dbg !397
  %32 = add nsw i32 %31, %30, !dbg !398
  store i32 %32, ptr %5, align 4, !dbg !399
    #dbg_value(i64 1, !368, !DIExpression(), !371)
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 14, !dbg !394
  %34 = load i16, ptr %33, align 2, !dbg !394
  %35 = sext i16 %34 to i32, !dbg !394
  %36 = load i32, ptr %6, align 4, !dbg !397
  %37 = add nsw i32 %36, %35, !dbg !400
  store i32 %37, ptr %6, align 4, !dbg !401
    #dbg_value(i64 2, !368, !DIExpression(), !371)
  %38 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !394
  %39 = load i16, ptr %38, align 2, !dbg !394
  %40 = sext i16 %39 to i32, !dbg !394
  %41 = load i32, ptr %7, align 4, !dbg !397
  %42 = add nsw i32 %41, %40, !dbg !402
  store i32 %42, ptr %7, align 4, !dbg !403
    #dbg_value(i64 3, !368, !DIExpression(), !371)
  %43 = getelementptr inbounds nuw i8, ptr %18, i64 18, !dbg !394
  %44 = load i16, ptr %43, align 2, !dbg !394
  %45 = sext i16 %44 to i32, !dbg !394
  %46 = load i32, ptr %8, align 4, !dbg !397
  %47 = add nsw i32 %46, %45, !dbg !404
  store i32 %47, ptr %8, align 4, !dbg !405
    #dbg_value(i64 4, !368, !DIExpression(), !371)
  br label %48, !dbg !406

48:                                               ; preds = %27, %9
  %49 = add nuw nsw i64 %10, 1, !dbg !406
    #dbg_value(i64 %49, !367, !DIExpression(), !371)
  %50 = icmp eq i64 %49, 8, !dbg !407
  br i1 %50, label %51, label %9, !dbg !408, !llvm.loop !409

51:                                               ; preds = %48
    #dbg_value(i64 0, !368, !DIExpression(), !371)
  %52 = load i32, ptr %2, align 4, !dbg !412
  %53 = icmp sgt i32 %52, 7, !dbg !418
  br i1 %53, label %54, label %55, !dbg !419

54:                                               ; preds = %51
  store i32 7, ptr %2, align 4, !dbg !420
  br label %55, !dbg !422

55:                                               ; preds = %51, %54
    #dbg_value(i64 1, !368, !DIExpression(), !371)
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !423
  %57 = load i32, ptr %56, align 4, !dbg !423
  %58 = icmp sgt i32 %57, 20, !dbg !425
  br i1 %58, label %61, label %59, !dbg !426

59:                                               ; preds = %55
  %60 = icmp slt i32 %57, -20, !dbg !427
  br i1 %60, label %61, label %63, !dbg !429

61:                                               ; preds = %55, %59
  %62 = phi i32 [ -20, %59 ], [ 20, %55 ]
  store i32 %62, ptr %56, align 4, !dbg !430
  br label %63, !dbg !423

63:                                               ; preds = %61, %59
    #dbg_value(i64 2, !368, !DIExpression(), !371)
  %64 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !423
  %65 = load i32, ptr %64, align 4, !dbg !423
  %66 = icmp sgt i32 %65, 20, !dbg !431
  br i1 %66, label %69, label %67, !dbg !432

67:                                               ; preds = %63
  %68 = icmp slt i32 %65, -20, !dbg !433
  br i1 %68, label %69, label %71, !dbg !434

69:                                               ; preds = %63, %67
  %70 = phi i32 [ -20, %67 ], [ 20, %63 ]
  store i32 %70, ptr %64, align 4, !dbg !430
  br label %71, !dbg !423

71:                                               ; preds = %69, %67
    #dbg_value(i64 3, !368, !DIExpression(), !371)
  %72 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !423
  %73 = load i32, ptr %72, align 4, !dbg !423
  %74 = icmp sgt i32 %73, 20, !dbg !435
  br i1 %74, label %77, label %75, !dbg !436

75:                                               ; preds = %71
  %76 = icmp slt i32 %73, -20, !dbg !437
  br i1 %76, label %77, label %79, !dbg !438

77:                                               ; preds = %71, %75
  %78 = phi i32 [ -20, %75 ], [ 20, %71 ]
  store i32 %78, ptr %72, align 4, !dbg !430
  br label %79, !dbg !423

79:                                               ; preds = %77, %75
    #dbg_value(i64 4, !368, !DIExpression(), !371)
  %80 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !423
  %81 = load i32, ptr %80, align 4, !dbg !423
  %82 = icmp sgt i32 %81, 20, !dbg !439
  br i1 %82, label %85, label %83, !dbg !440

83:                                               ; preds = %79
  %84 = icmp slt i32 %81, -20, !dbg !441
  br i1 %84, label %85, label %87, !dbg !442

85:                                               ; preds = %79, %83
  %86 = phi i32 [ -20, %83 ], [ 20, %79 ]
  store i32 %86, ptr %80, align 4, !dbg !430
  br label %87, !dbg !443

87:                                               ; preds = %85, %83
    #dbg_value(i64 0, !368, !DIExpression(), !371)
  %88 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !443
  %89 = load i32, ptr %88, align 4, !dbg !446
  %90 = sdiv i32 %89, 5, !dbg !447
  store i32 %90, ptr %88, align 4, !dbg !448
  %91 = icmp sgt i32 %89, 19, !dbg !449
  br i1 %91, label %94, label %92, !dbg !451

92:                                               ; preds = %87
  %93 = icmp slt i32 %89, -19, !dbg !452
  br i1 %93, label %94, label %96, !dbg !454

94:                                               ; preds = %92, %87
  %95 = phi i32 [ 3, %87 ], [ -3, %92 ]
  store i32 %95, ptr %88, align 4, !dbg !455
  br label %96, !dbg !443

96:                                               ; preds = %94, %92
    #dbg_value(i64 1, !368, !DIExpression(), !371)
  %97 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !443
  %98 = load i32, ptr %97, align 4, !dbg !446
  %99 = sdiv i32 %98, 5, !dbg !456
  store i32 %99, ptr %97, align 4, !dbg !457
  %100 = icmp sgt i32 %98, 19, !dbg !458
  br i1 %100, label %103, label %101, !dbg !459

101:                                              ; preds = %96
  %102 = icmp slt i32 %98, -19, !dbg !460
  br i1 %102, label %103, label %105, !dbg !461

103:                                              ; preds = %96, %101
  %104 = phi i32 [ -3, %101 ], [ 3, %96 ]
  store i32 %104, ptr %97, align 4, !dbg !455
  br label %105, !dbg !443

105:                                              ; preds = %103, %101
    #dbg_value(i64 2, !368, !DIExpression(), !371)
  %106 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !443
  %107 = load i32, ptr %106, align 4, !dbg !446
  %108 = sdiv i32 %107, 5, !dbg !462
  store i32 %108, ptr %106, align 4, !dbg !463
  %109 = icmp sgt i32 %107, 19, !dbg !464
  br i1 %109, label %112, label %110, !dbg !465

110:                                              ; preds = %105
  %111 = icmp slt i32 %107, -19, !dbg !466
  br i1 %111, label %112, label %114, !dbg !467

112:                                              ; preds = %105, %110
  %113 = phi i32 [ -3, %110 ], [ 3, %105 ]
  store i32 %113, ptr %106, align 4, !dbg !455
  br label %114, !dbg !443

114:                                              ; preds = %112, %110
    #dbg_value(i64 3, !368, !DIExpression(), !371)
  %115 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !443
  %116 = load i32, ptr %115, align 4, !dbg !446
  %117 = sdiv i32 %116, 5, !dbg !468
  store i32 %117, ptr %115, align 4, !dbg !469
  %118 = icmp sgt i32 %116, 19, !dbg !470
  br i1 %118, label %121, label %119, !dbg !471

119:                                              ; preds = %114
  %120 = icmp slt i32 %116, -19, !dbg !472
  br i1 %120, label %121, label %123, !dbg !473

121:                                              ; preds = %114, %119
  %122 = phi i32 [ -3, %119 ], [ 3, %114 ]
  store i32 %122, ptr %115, align 4, !dbg !455
  br label %123, !dbg !474

123:                                              ; preds = %121, %119
    #dbg_value(i64 4, !368, !DIExpression(), !371)
  ret void, !dbg !474
}

; Function Attrs: noimplicitfloat
declare !dbg !475 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemSet_GetStats(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !479 {
    #dbg_value(ptr %0, !483, !DIExpression(), !495)
    #dbg_value(ptr %1, !484, !DIExpression(), !495)
    #dbg_value(ptr %2, !485, !DIExpression(), !495)
    #dbg_value(i32 %3, !486, !DIExpression(), !495)
  %5 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !496
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !496
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !497
    #dbg_value(ptr addrspace(271) %7, !487, !DIExpression(), !495)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !498
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !498
  %10 = and i32 %9, -4, !dbg !499
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %10, !dbg !500
    #dbg_value(ptr addrspace(271) %11, !488, !DIExpression(), !495)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !501
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !501
    #dbg_value(ptr addrspace(271) %114, !489, !DIExpression(), !495)
  %14 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 20) #5, !dbg !502
  %15 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 16) #5, !dbg !503
    #dbg_value(i32 0, !490, !DIExpression(), !495)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 12
  br label %23, !dbg !504

23:                                               ; preds = %4, %109
  %24 = phi i64 [ 0, %4 ], [ %110, %109 ]
    #dbg_value(i64 %24, !490, !DIExpression(), !495)
  %25 = getelementptr inbounds nuw i16, ptr %0, i64 %24, !dbg !505
  %26 = load i16, ptr %25, align 2, !dbg !505
  %27 = zext i16 %26 to i32, !dbg !505
  %28 = icmp eq i16 %26, 0, !dbg !509
  br i1 %28, label %109, label %29, !dbg !510

29:                                               ; preds = %23
    #dbg_value(i32 %27, !493, !DIExpression(), !495)
    #dbg_value(i32 %27, !494, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !495)
  %30 = getelementptr %struct.ItemTblEntry, ptr addrspace(271) %11, i32 %27, !dbg !511
  %31 = getelementptr i8, ptr addrspace(271) %30, i32 -40, !dbg !511
  %32 = load i8, ptr addrspace(271) %31, align 4, !dbg !514
  %33 = icmp eq i8 %32, 2, !dbg !515
  br i1 %33, label %107, label %34, !dbg !516

34:                                               ; preds = %29
  %35 = getelementptr i8, ptr addrspace(271) %30, i32 -28
  %36 = getelementptr i8, ptr addrspace(271) %30, i32 -16
    #dbg_value(i32 0, !491, !DIExpression(), !495)
    #dbg_value(i64 0, !491, !DIExpression(), !495)
  %37 = load i16, ptr addrspace(271) %35, align 2, !dbg !517
  %38 = sext i16 %37 to i32, !dbg !517
  %39 = load i32, ptr %1, align 4, !dbg !521
  %40 = add nsw i32 %39, %38, !dbg !522
  store i32 %40, ptr %1, align 4, !dbg !523
    #dbg_value(i32 0, !492, !DIExpression(), !495)
    #dbg_value(i64 0, !492, !DIExpression(), !495)
  %41 = load i32, ptr addrspace(271) %36, align 4, !dbg !524
  %42 = load i32, ptr %2, align 4, !dbg !527
  %43 = or i32 %42, %41, !dbg !528
  store i32 %43, ptr %2, align 4, !dbg !529
    #dbg_value(i64 1, !492, !DIExpression(), !495)
  %44 = getelementptr i8, ptr addrspace(271) %30, i32 -12, !dbg !524
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !524
  %46 = load i32, ptr %17, align 4, !dbg !527
  %47 = or i32 %46, %45, !dbg !530
  store i32 %47, ptr %17, align 4, !dbg !531
    #dbg_value(i64 2, !492, !DIExpression(), !495)
  %48 = getelementptr i8, ptr addrspace(271) %30, i32 -8, !dbg !524
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !524
  %50 = load i32, ptr %18, align 4, !dbg !527
  %51 = or i32 %50, %49, !dbg !532
  store i32 %51, ptr %18, align 4, !dbg !533
    #dbg_value(i64 3, !492, !DIExpression(), !495)
  %52 = getelementptr i8, ptr addrspace(271) %30, i32 -4, !dbg !524
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !524
  %54 = load i32, ptr %19, align 4, !dbg !527
  %55 = or i32 %54, %53, !dbg !534
  store i32 %55, ptr %19, align 4, !dbg !535
    #dbg_value(i64 4, !492, !DIExpression(), !495)
    #dbg_value(i64 1, !491, !DIExpression(), !495)
  %56 = getelementptr i8, ptr addrspace(271) %30, i32 -26, !dbg !517
  %57 = load i16, ptr addrspace(271) %56, align 2, !dbg !517
  %58 = sext i16 %57 to i32, !dbg !517
  %59 = load i32, ptr %20, align 4, !dbg !521
  %60 = add nsw i32 %59, %58, !dbg !536
  store i32 %60, ptr %20, align 4, !dbg !537
    #dbg_value(i32 0, !492, !DIExpression(), !495)
    #dbg_value(i64 0, !492, !DIExpression(), !495)
  %61 = load i32, ptr addrspace(271) %36, align 4, !dbg !524
  %62 = load i32, ptr %2, align 4, !dbg !527
  %63 = or i32 %62, %61, !dbg !538
  store i32 %63, ptr %2, align 4, !dbg !539
    #dbg_value(i64 1, !492, !DIExpression(), !495)
  %64 = load i32, ptr addrspace(271) %44, align 4, !dbg !524
  %65 = load i32, ptr %17, align 4, !dbg !527
  %66 = or i32 %65, %64, !dbg !540
  store i32 %66, ptr %17, align 4, !dbg !541
    #dbg_value(i64 2, !492, !DIExpression(), !495)
  %67 = load i32, ptr addrspace(271) %48, align 4, !dbg !524
  %68 = load i32, ptr %18, align 4, !dbg !527
  %69 = or i32 %68, %67, !dbg !542
  store i32 %69, ptr %18, align 4, !dbg !543
    #dbg_value(i64 3, !492, !DIExpression(), !495)
  %70 = load i32, ptr addrspace(271) %52, align 4, !dbg !524
  %71 = load i32, ptr %19, align 4, !dbg !527
  %72 = or i32 %71, %70, !dbg !544
  store i32 %72, ptr %19, align 4, !dbg !545
    #dbg_value(i64 4, !492, !DIExpression(), !495)
    #dbg_value(i64 2, !491, !DIExpression(), !495)
  %73 = getelementptr i8, ptr addrspace(271) %30, i32 -24, !dbg !517
  %74 = load i16, ptr addrspace(271) %73, align 4, !dbg !517
  %75 = sext i16 %74 to i32, !dbg !517
  %76 = load i32, ptr %21, align 4, !dbg !521
  %77 = add nsw i32 %76, %75, !dbg !546
  store i32 %77, ptr %21, align 4, !dbg !547
    #dbg_value(i32 0, !492, !DIExpression(), !495)
    #dbg_value(i64 0, !492, !DIExpression(), !495)
  %78 = load i32, ptr addrspace(271) %36, align 4, !dbg !524
  %79 = load i32, ptr %2, align 4, !dbg !527
  %80 = or i32 %79, %78, !dbg !548
  store i32 %80, ptr %2, align 4, !dbg !549
    #dbg_value(i64 1, !492, !DIExpression(), !495)
  %81 = load i32, ptr addrspace(271) %44, align 4, !dbg !524
  %82 = load i32, ptr %17, align 4, !dbg !527
  %83 = or i32 %82, %81, !dbg !550
  store i32 %83, ptr %17, align 4, !dbg !551
    #dbg_value(i64 2, !492, !DIExpression(), !495)
  %84 = load i32, ptr addrspace(271) %48, align 4, !dbg !524
  %85 = load i32, ptr %18, align 4, !dbg !527
  %86 = or i32 %85, %84, !dbg !552
  store i32 %86, ptr %18, align 4, !dbg !553
    #dbg_value(i64 3, !492, !DIExpression(), !495)
  %87 = load i32, ptr addrspace(271) %52, align 4, !dbg !524
  %88 = load i32, ptr %19, align 4, !dbg !527
  %89 = or i32 %88, %87, !dbg !554
  store i32 %89, ptr %19, align 4, !dbg !555
    #dbg_value(i64 4, !492, !DIExpression(), !495)
    #dbg_value(i64 3, !491, !DIExpression(), !495)
  %90 = getelementptr i8, ptr addrspace(271) %30, i32 -22, !dbg !517
  %91 = load i16, ptr addrspace(271) %90, align 2, !dbg !517
  %92 = sext i16 %91 to i32, !dbg !517
  %93 = load i32, ptr %22, align 4, !dbg !521
  %94 = add nsw i32 %93, %92, !dbg !556
  store i32 %94, ptr %22, align 4, !dbg !557
    #dbg_value(i32 0, !492, !DIExpression(), !495)
    #dbg_value(i64 0, !492, !DIExpression(), !495)
  %95 = load i32, ptr addrspace(271) %36, align 4, !dbg !524
  %96 = load i32, ptr %2, align 4, !dbg !527
  %97 = or i32 %96, %95, !dbg !558
  store i32 %97, ptr %2, align 4, !dbg !559
    #dbg_value(i64 1, !492, !DIExpression(), !495)
  %98 = load i32, ptr addrspace(271) %44, align 4, !dbg !524
  %99 = load i32, ptr %17, align 4, !dbg !527
  %100 = or i32 %99, %98, !dbg !560
  store i32 %100, ptr %17, align 4, !dbg !561
    #dbg_value(i64 2, !492, !DIExpression(), !495)
  %101 = load i32, ptr addrspace(271) %48, align 4, !dbg !524
  %102 = load i32, ptr %18, align 4, !dbg !527
  %103 = or i32 %102, %101, !dbg !562
  store i32 %103, ptr %18, align 4, !dbg !563
    #dbg_value(i64 3, !492, !DIExpression(), !495)
  %104 = load i32, ptr addrspace(271) %52, align 4, !dbg !524
  %105 = load i32, ptr %19, align 4, !dbg !527
  %106 = or i32 %105, %104, !dbg !564
  store i32 %106, ptr %19, align 4, !dbg !565
    #dbg_value(i64 4, !492, !DIExpression(), !495)
    #dbg_value(i64 4, !491, !DIExpression(), !495)
  br label %109, !dbg !566

107:                                              ; preds = %29
  %108 = add nsw i32 %27, -135, !dbg !567
  store i32 %108, ptr %16, align 4, !dbg !569
  br label %109, !dbg !570

109:                                              ; preds = %34, %23, %107
  %110 = add nuw nsw i64 %24, 1, !dbg !566
    #dbg_value(i64 %110, !490, !DIExpression(), !495)
  %111 = icmp eq i64 %110, 8, !dbg !571
  br i1 %111, label %112, label %23, !dbg !572, !llvm.loop !573

112:                                              ; preds = %109
  %113 = and i32 %13, -4, !dbg !576
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %113, !dbg !577
  %115 = load i32, ptr %16, align 4, !dbg !578
  %116 = icmp eq i32 %115, 0, !dbg !580
  br i1 %116, label %117, label %124, !dbg !581

117:                                              ; preds = %112
  %118 = icmp slt i32 %3, 0, !dbg !582
  br i1 %118, label %122, label %119, !dbg !585

119:                                              ; preds = %117
  %120 = getelementptr inbounds nuw %struct.ChrTblEntry, ptr addrspace(271) %114, i32 %3, !dbg !586
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !588
  br label %122

122:                                              ; preds = %117, %119
  %123 = phi i32 [ %121, %119 ], [ 0, %117 ]
  store i32 %123, ptr %16, align 4, !dbg !589
  br label %124, !dbg !590

124:                                              ; preds = %122, %112
  ret void, !dbg !590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemSet_GetStatsList(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !591 {
    #dbg_value(ptr %0, !595, !DIExpression(), !606)
    #dbg_value(i32 %1, !596, !DIExpression(), !606)
    #dbg_value(ptr %2, !597, !DIExpression(), !606)
    #dbg_value(ptr %3, !598, !DIExpression(), !606)
  %5 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !607
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !607
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !608
    #dbg_value(ptr addrspace(271) %7, !599, !DIExpression(), !606)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !609
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !609
  %10 = and i32 %9, -4, !dbg !610
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %10, !dbg !611
    #dbg_value(ptr addrspace(271) %11, !600, !DIExpression(), !606)
  %12 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 20) #5, !dbg !612
  %13 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 16) #5, !dbg !613
    #dbg_value(i32 0, !601, !DIExpression(), !606)
  %14 = icmp sgt i32 %1, 0, !dbg !614
  br i1 %14, label %15, label %112, !dbg !616

15:                                               ; preds = %4
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %17 = zext nneg i32 %1 to i64, !dbg !617
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %24, !dbg !616

24:                                               ; preds = %15, %109
  %25 = phi i64 [ 0, %15 ], [ %110, %109 ]
    #dbg_value(i64 %25, !601, !DIExpression(), !606)
  %26 = getelementptr inbounds nuw i32, ptr %0, i64 %25, !dbg !618
  %27 = load i32, ptr %26, align 4, !dbg !618
  %28 = icmp eq i32 %27, 0, !dbg !621
  br i1 %28, label %109, label %29, !dbg !622

29:                                               ; preds = %24
    #dbg_value(i32 %27, !604, !DIExpression(), !606)
    #dbg_value(i32 %27, !605, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !606)
  %30 = getelementptr %struct.ItemTblEntry, ptr addrspace(271) %11, i32 %27, !dbg !623
  %31 = getelementptr i8, ptr addrspace(271) %30, i32 -40, !dbg !623
  %32 = load i8, ptr addrspace(271) %31, align 4, !dbg !626
  %33 = icmp eq i8 %32, 2, !dbg !627
  br i1 %33, label %107, label %34, !dbg !628

34:                                               ; preds = %29
  %35 = getelementptr i8, ptr addrspace(271) %30, i32 -28
  %36 = getelementptr i8, ptr addrspace(271) %30, i32 -16
    #dbg_value(i64 0, !602, !DIExpression(), !606)
  %37 = load i16, ptr addrspace(271) %35, align 2, !dbg !629
  %38 = sext i16 %37 to i32, !dbg !629
  %39 = load i32, ptr %2, align 4, !dbg !633
  %40 = add nsw i32 %39, %38, !dbg !634
  store i32 %40, ptr %2, align 4, !dbg !635
    #dbg_value(i64 0, !603, !DIExpression(), !606)
  %41 = load i32, ptr addrspace(271) %36, align 4, !dbg !636
  %42 = load i32, ptr %3, align 4, !dbg !639
  %43 = or i32 %42, %41, !dbg !640
  store i32 %43, ptr %3, align 4, !dbg !641
    #dbg_value(i64 1, !603, !DIExpression(), !606)
  %44 = getelementptr i8, ptr addrspace(271) %30, i32 -12, !dbg !636
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !636
  %46 = load i32, ptr %18, align 4, !dbg !639
  %47 = or i32 %46, %45, !dbg !642
  store i32 %47, ptr %18, align 4, !dbg !643
    #dbg_value(i64 2, !603, !DIExpression(), !606)
  %48 = getelementptr i8, ptr addrspace(271) %30, i32 -8, !dbg !636
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !636
  %50 = load i32, ptr %19, align 4, !dbg !639
  %51 = or i32 %50, %49, !dbg !644
  store i32 %51, ptr %19, align 4, !dbg !645
    #dbg_value(i64 3, !603, !DIExpression(), !606)
  %52 = getelementptr i8, ptr addrspace(271) %30, i32 -4, !dbg !636
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !636
  %54 = load i32, ptr %20, align 4, !dbg !639
  %55 = or i32 %54, %53, !dbg !646
  store i32 %55, ptr %20, align 4, !dbg !647
    #dbg_value(i64 4, !603, !DIExpression(), !606)
    #dbg_value(i64 1, !602, !DIExpression(), !606)
  %56 = getelementptr i8, ptr addrspace(271) %30, i32 -26, !dbg !629
  %57 = load i16, ptr addrspace(271) %56, align 2, !dbg !629
  %58 = sext i16 %57 to i32, !dbg !629
  %59 = load i32, ptr %21, align 4, !dbg !633
  %60 = add nsw i32 %59, %58, !dbg !648
  store i32 %60, ptr %21, align 4, !dbg !649
    #dbg_value(i64 0, !603, !DIExpression(), !606)
  %61 = load i32, ptr addrspace(271) %36, align 4, !dbg !636
  %62 = load i32, ptr %3, align 4, !dbg !639
  %63 = or i32 %62, %61, !dbg !650
  store i32 %63, ptr %3, align 4, !dbg !651
    #dbg_value(i64 1, !603, !DIExpression(), !606)
  %64 = load i32, ptr addrspace(271) %44, align 4, !dbg !636
  %65 = load i32, ptr %18, align 4, !dbg !639
  %66 = or i32 %65, %64, !dbg !652
  store i32 %66, ptr %18, align 4, !dbg !653
    #dbg_value(i64 2, !603, !DIExpression(), !606)
  %67 = load i32, ptr addrspace(271) %48, align 4, !dbg !636
  %68 = load i32, ptr %19, align 4, !dbg !639
  %69 = or i32 %68, %67, !dbg !654
  store i32 %69, ptr %19, align 4, !dbg !655
    #dbg_value(i64 3, !603, !DIExpression(), !606)
  %70 = load i32, ptr addrspace(271) %52, align 4, !dbg !636
  %71 = load i32, ptr %20, align 4, !dbg !639
  %72 = or i32 %71, %70, !dbg !656
  store i32 %72, ptr %20, align 4, !dbg !657
    #dbg_value(i64 4, !603, !DIExpression(), !606)
    #dbg_value(i64 2, !602, !DIExpression(), !606)
  %73 = getelementptr i8, ptr addrspace(271) %30, i32 -24, !dbg !629
  %74 = load i16, ptr addrspace(271) %73, align 4, !dbg !629
  %75 = sext i16 %74 to i32, !dbg !629
  %76 = load i32, ptr %22, align 4, !dbg !633
  %77 = add nsw i32 %76, %75, !dbg !658
  store i32 %77, ptr %22, align 4, !dbg !659
    #dbg_value(i64 0, !603, !DIExpression(), !606)
  %78 = load i32, ptr addrspace(271) %36, align 4, !dbg !636
  %79 = load i32, ptr %3, align 4, !dbg !639
  %80 = or i32 %79, %78, !dbg !660
  store i32 %80, ptr %3, align 4, !dbg !661
    #dbg_value(i64 1, !603, !DIExpression(), !606)
  %81 = load i32, ptr addrspace(271) %44, align 4, !dbg !636
  %82 = load i32, ptr %18, align 4, !dbg !639
  %83 = or i32 %82, %81, !dbg !662
  store i32 %83, ptr %18, align 4, !dbg !663
    #dbg_value(i64 2, !603, !DIExpression(), !606)
  %84 = load i32, ptr addrspace(271) %48, align 4, !dbg !636
  %85 = load i32, ptr %19, align 4, !dbg !639
  %86 = or i32 %85, %84, !dbg !664
  store i32 %86, ptr %19, align 4, !dbg !665
    #dbg_value(i64 3, !603, !DIExpression(), !606)
  %87 = load i32, ptr addrspace(271) %52, align 4, !dbg !636
  %88 = load i32, ptr %20, align 4, !dbg !639
  %89 = or i32 %88, %87, !dbg !666
  store i32 %89, ptr %20, align 4, !dbg !667
    #dbg_value(i64 4, !603, !DIExpression(), !606)
    #dbg_value(i64 3, !602, !DIExpression(), !606)
  %90 = getelementptr i8, ptr addrspace(271) %30, i32 -22, !dbg !629
  %91 = load i16, ptr addrspace(271) %90, align 2, !dbg !629
  %92 = sext i16 %91 to i32, !dbg !629
  %93 = load i32, ptr %23, align 4, !dbg !633
  %94 = add nsw i32 %93, %92, !dbg !668
  store i32 %94, ptr %23, align 4, !dbg !669
    #dbg_value(i64 0, !603, !DIExpression(), !606)
  %95 = load i32, ptr addrspace(271) %36, align 4, !dbg !636
  %96 = load i32, ptr %3, align 4, !dbg !639
  %97 = or i32 %96, %95, !dbg !670
  store i32 %97, ptr %3, align 4, !dbg !671
    #dbg_value(i64 1, !603, !DIExpression(), !606)
  %98 = load i32, ptr addrspace(271) %44, align 4, !dbg !636
  %99 = load i32, ptr %18, align 4, !dbg !639
  %100 = or i32 %99, %98, !dbg !672
  store i32 %100, ptr %18, align 4, !dbg !673
    #dbg_value(i64 2, !603, !DIExpression(), !606)
  %101 = load i32, ptr addrspace(271) %48, align 4, !dbg !636
  %102 = load i32, ptr %19, align 4, !dbg !639
  %103 = or i32 %102, %101, !dbg !674
  store i32 %103, ptr %19, align 4, !dbg !675
    #dbg_value(i64 3, !603, !DIExpression(), !606)
  %104 = load i32, ptr addrspace(271) %52, align 4, !dbg !636
  %105 = load i32, ptr %20, align 4, !dbg !639
  %106 = or i32 %105, %104, !dbg !676
  store i32 %106, ptr %20, align 4, !dbg !677
    #dbg_value(i64 4, !603, !DIExpression(), !606)
    #dbg_value(i64 4, !602, !DIExpression(), !606)
  br label %109, !dbg !678

107:                                              ; preds = %29
  %108 = add nsw i32 %27, -135, !dbg !679
  store i32 %108, ptr %16, align 4, !dbg !681
  br label %109, !dbg !682

109:                                              ; preds = %34, %24, %107
  %110 = add nuw nsw i64 %25, 1, !dbg !678
    #dbg_value(i64 %110, !601, !DIExpression(), !606)
  %111 = icmp eq i64 %110, %17, !dbg !617
  br i1 %111, label %112, label %24, !dbg !683, !llvm.loop !684

112:                                              ; preds = %109, %4
  ret void, !dbg !687
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ItemTbl_CanEquip(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #2 !dbg !688 {
    #dbg_value(i32 %0, !692, !DIExpression(), !698)
    #dbg_value(i32 %1, !693, !DIExpression(), !698)
    #dbg_value(ptr %2, !694, !DIExpression(), !698)
  %4 = sext i32 %0 to i64, !dbg !699
  %5 = getelementptr inbounds %struct.ItemTblEntry, ptr %2, i64 %4, !dbg !699
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !700
  %7 = load i32, ptr %6, align 4, !dbg !701
    #dbg_value(i32 %7, !695, !DIExpression(), !698)
  %8 = and i32 %7, 5, !dbg !702
  %9 = icmp eq i32 %8, 0, !dbg !704
  br i1 %9, label %10, label %29, !dbg !705

10:                                               ; preds = %3
  %11 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !706
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !706
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !707
    #dbg_value(ptr addrspace(271) %13, !696, !DIExpression(), !698)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !708
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !708
  %16 = and i32 %15, -4, !dbg !709
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 %16, !dbg !710
    #dbg_value(ptr addrspace(271) %17, !697, !DIExpression(), !698)
  %18 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %17, i32 %1, !dbg !711
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !713
  %20 = load i16, ptr addrspace(271) %19, align 4, !dbg !713
  %21 = and i16 %20, 1, !dbg !714
  %22 = icmp eq i16 %21, 0, !dbg !715
  br i1 %22, label %26, label %23, !dbg !716

23:                                               ; preds = %10
  %24 = lshr i32 %7, 3, !dbg !717
  %25 = and i32 %24, 1, !dbg !717
  br label %29, !dbg !717

26:                                               ; preds = %10
  %27 = lshr i32 %7, 4, !dbg !698
  %28 = and i32 %27, 1, !dbg !698
  br label %29, !dbg !698

29:                                               ; preds = %26, %23, %3
  %30 = phi i32 [ %28, %26 ], [ %25, %23 ], [ 0, %3 ], !dbg !698
  ret i32 %30, !dbg !719
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 3) i32 @ItemTbl_GetClass(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #4 !dbg !720 {
    #dbg_value(i32 %0, !724, !DIExpression(), !727)
    #dbg_value(ptr %1, !725, !DIExpression(), !727)
  %3 = sext i32 %0 to i64, !dbg !728
  %4 = getelementptr inbounds %struct.ItemTblEntry, ptr %1, i64 %3, !dbg !728
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !729
  %6 = load i32, ptr %5, align 4, !dbg !730
    #dbg_value(i32 %6, !726, !DIExpression(), !727)
  %7 = and i32 %6, 8, !dbg !731
  %8 = icmp eq i32 %7, 0, !dbg !733
  %9 = lshr i32 %6, 4, !dbg !734
  %10 = and i32 %9, 1, !dbg !734
  %11 = select i1 %8, i32 2, i32 %10, !dbg !734
  ret i32 %11, !dbg !735
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!65, !66, !67, !68, !69, !70, !71}
!llvm.ident = !{!72}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/view_b_b.c", directory: "/src")
!2 = !{!3, !14, !43, !44}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrTblFile", file: !5, line: 136, baseType: !6)
!5 = !DIFile(filename: "include/battle/view_b.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrTblFile", file: !5, line: 132, size: 96, elements: !7)
!7 = !{!8, !12, !13}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 133, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "charaOffset", scope: !6, file: !5, line: 134, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "itemOffset", scope: !6, file: !5, line: 135, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrTblEntry", file: !5, line: 105, baseType: !16)
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrTblEntry", file: !5, line: 93, size: 480, elements: !17)
!17 = !{!18, !21, !22, !25, !26, !27, !28, !32, !38, !41, !42}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !16, file: !5, line: 94, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !16, file: !5, line: 95, baseType: !19, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !16, file: !5, line: 96, baseType: !23, size: 16, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !24)
!24 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !16, file: !5, line: 97, baseType: !23, size: 16, offset: 80)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !16, file: !5, line: 98, baseType: !23, size: 16, offset: 96)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "baseLevel", scope: !16, file: !5, line: 99, baseType: !23, size: 16, offset: 112)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "exp", scope: !16, file: !5, line: 100, baseType: !29, size: 224, offset: 128)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 224, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 7)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !16, file: !5, line: 101, baseType: !33, size: 32, offset: 352)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 32, elements: !36)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !35)
!35 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!36 = !{!37}
!37 = !DISubrange(count: 4)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "targetY", scope: !16, file: !5, line: 102, baseType: !39, size: 32, offset: 384)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !40)
!40 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !16, file: !5, line: 103, baseType: !39, size: 32, offset: 416)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !16, file: !5, line: 104, baseType: !33, size: 32, offset: 448)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemTblEntry", file: !5, line: 129, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemTblEntry", file: !5, line: 121, size: 320, elements: !47)
!47 = !{!48, !49, !53, !54, !58, !62, !63}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !46, file: !5, line: 122, baseType: !34, size: 8)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !46, file: !5, line: 123, baseType: !50, size: 16, offset: 8)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 16, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 2)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !46, file: !5, line: 124, baseType: !34, size: 8, offset: 24)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !46, file: !5, line: 125, baseType: !55, size: 64, offset: 32)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 64, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 8)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !46, file: !5, line: 126, baseType: !59, size: 64, offset: 96)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 64, elements: !36)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !10, line: 15, baseType: !61)
!61 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !5, line: 127, baseType: !19, size: 32, offset: 160)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !46, file: !5, line: 128, baseType: !64, size: 128, offset: 192)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !36)
!65 = !{i32 7, !"Dwarf Version", i32 4}
!66 = !{i32 2, !"Debug Info Version", i32 3}
!67 = !{i32 1, !"wchar_size", i32 2}
!68 = !{i32 8, !"PIC Level", i32 2}
!69 = !{i32 7, !"uwtable", i32 2}
!70 = !{i32 1, !"MaxTLSAlign", i32 65536}
!71 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!72 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!73 = distinct !DISubprogram(name: "ChrTbl_WrapCostume", scope: !74, file: !74, line: 20, type: !75, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !78, keyInstructions: true)
!74 = !DIFile(filename: "src/battle/view_b_b.c", directory: "/src")
!75 = !DISubroutineType(types: !76)
!76 = !{!19, !19, !77}
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!78 = !{!79, !80, !81, !82, !83}
!79 = !DILocalVariable(name: "chara", arg: 1, scope: !73, file: !74, line: 20, type: !19)
!80 = !DILocalVariable(name: "costume", arg: 2, scope: !73, file: !74, line: 20, type: !77)
!81 = !DILocalVariable(name: "file", scope: !73, file: !74, line: 21, type: !3)
!82 = !DILocalVariable(name: "table", scope: !73, file: !74, line: 22, type: !14)
!83 = !DILocalVariable(name: "overridden", scope: !84, file: !74, line: 27, type: !19)
!84 = distinct !DILexicalBlock(scope: !73, file: !74, line: 25, column: 5)
!85 = !DILocation(line: 0, scope: !73)
!86 = !DILocation(line: 21, column: 71, scope: !73)
!87 = !DILocation(line: 21, column: 71, scope: !73, atomGroup: 1, atomRank: 2)
!88 = !DILocation(line: 22, column: 115, scope: !73)
!89 = !DILocation(line: 22, column: 133, scope: !73)
!90 = !DILocation(line: 22, column: 103, scope: !73, atomGroup: 2, atomRank: 2)
!91 = !DILocation(line: 27, column: 26, scope: !84, atomGroup: 3, atomRank: 2)
!92 = !DILocation(line: 0, scope: !84)
!93 = !DILocation(line: 29, column: 24, scope: !94, atomGroup: 4, atomRank: 2)
!94 = distinct !DILexicalBlock(scope: !84, file: !74, line: 29, column: 13)
!95 = !DILocation(line: 34, column: 17, scope: !96, atomGroup: 6, atomRank: 2)
!96 = distinct !DILexicalBlock(scope: !73, file: !74, line: 34, column: 9)
!97 = !DILocation(line: 34, column: 22, scope: !96, atomGroup: 6, atomRank: 1)
!98 = !DILocation(line: 34, column: 27, scope: !96)
!99 = !DILocation(line: 34, column: 38, scope: !96)
!100 = !DILocation(line: 34, column: 51, scope: !96)
!101 = !DILocation(line: 34, column: 36, scope: !96, atomGroup: 7, atomRank: 2)
!102 = !DILocation(line: 34, column: 22, scope: !96, atomGroup: 7, atomRank: 1)
!103 = !DILocation(line: 35, column: 18, scope: !104, atomGroup: 8, atomRank: 1)
!104 = distinct !DILexicalBlock(scope: !96, file: !74, line: 34, column: 62)
!105 = !DILocation(line: 38, column: 78, scope: !106, atomGroup: 40, atomRank: 1)
!106 = distinct !DILexicalBlock(scope: !107, file: !74, line: 38, column: 68)
!107 = distinct !DILexicalBlock(scope: !108, file: !74, line: 38, column: 16)
!108 = distinct !DILexicalBlock(scope: !73, file: !74, line: 38, column: 8)
!109 = !DILocation(line: 38, column: 76, scope: !106, atomGroup: 10, atomRank: 2)
!110 = !DILocation(line: 38, column: 78, scope: !106, atomGroup: 10, atomRank: 1)
!111 = !DILocation(line: 38, column: 81, scope: !106)
!112 = !DILocation(line: 38, column: 81, scope: !106, atomGroup: 11, atomRank: 2)
!113 = !DILocation(line: 38, column: 78, scope: !106, atomGroup: 11, atomRank: 1)
!114 = !DILocation(line: 38, column: 133, scope: !106, atomGroup: 12, atomRank: 1)
!115 = !DILocation(line: 38, column: 125, scope: !106)
!116 = !DILocation(line: 40, column: 12, scope: !73)
!117 = !DILocation(line: 40, column: 25, scope: !73)
!118 = !DILocation(line: 40, column: 25, scope: !73, atomGroup: 13, atomRank: 3)
!119 = !DILocation(line: 40, column: 12, scope: !73, atomGroup: 13, atomRank: 2)
!120 = !DILocation(line: 40, column: 5, scope: !73, atomGroup: 13, atomRank: 1)
!121 = !DILocation(line: 41, column: 1, scope: !73, atomGroup: 14, atomRank: 1)
!122 = !DISubprogram(name: "Port_Beta8CostumeCount", scope: !74, file: !74, line: 26, type: !75, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!123 = !DISubprogram(name: "Port_Beta8CostumeSelectable", scope: !74, file: !74, line: 38, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!124 = !DISubroutineType(types: !125)
!125 = !{!20, !20, !20}
!126 = distinct !DISubprogram(name: "ChrTbl_GetCost", scope: !74, file: !74, line: 44, type: !127, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !129, keyInstructions: true)
!127 = !DISubroutineType(types: !128)
!128 = !{!19, !19}
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "chara", arg: 1, scope: !126, file: !74, line: 44, type: !19)
!131 = !DILocalVariable(name: "file", scope: !126, file: !74, line: 45, type: !3)
!132 = !DILocalVariable(name: "table", scope: !126, file: !74, line: 46, type: !14)
!133 = !DILocation(line: 0, scope: !126)
!134 = !DILocation(line: 45, column: 71, scope: !126)
!135 = !DILocation(line: 45, column: 71, scope: !126, atomGroup: 1, atomRank: 2)
!136 = !DILocation(line: 46, column: 115, scope: !126)
!137 = !DILocation(line: 46, column: 133, scope: !126)
!138 = !DILocation(line: 46, column: 103, scope: !126, atomGroup: 2, atomRank: 2)
!139 = !DILocation(line: 48, column: 12, scope: !126)
!140 = !DILocation(line: 48, column: 25, scope: !126)
!141 = !DILocation(line: 48, column: 25, scope: !126, atomGroup: 4, atomRank: 3)
!142 = !DILocation(line: 48, column: 12, scope: !126, atomGroup: 4, atomRank: 2)
!143 = !DILocation(line: 48, column: 5, scope: !126, atomGroup: 4, atomRank: 1)
!144 = distinct !DISubprogram(name: "ChrTbl_GetLevel", scope: !74, file: !74, line: 52, type: !145, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !147, keyInstructions: true)
!145 = !DISubroutineType(types: !146)
!146 = !{!19, !19, !19, !19}
!147 = !{!148, !149, !150, !151, !152, !153}
!148 = !DILocalVariable(name: "chara", arg: 1, scope: !144, file: !74, line: 52, type: !19)
!149 = !DILocalVariable(name: "slot", arg: 2, scope: !144, file: !74, line: 52, type: !19)
!150 = !DILocalVariable(name: "fromRec", arg: 3, scope: !144, file: !74, line: 52, type: !19)
!151 = !DILocalVariable(name: "level", scope: !144, file: !74, line: 53, type: !19)
!152 = !DILocalVariable(name: "file", scope: !144, file: !74, line: 54, type: !3)
!153 = !DILocalVariable(name: "table", scope: !144, file: !74, line: 55, type: !14)
!154 = !DILocation(line: 0, scope: !144)
!155 = !DILocation(line: 57, column: 17, scope: !156, atomGroup: 1, atomRank: 2)
!156 = distinct !DILexicalBlock(scope: !144, file: !74, line: 57, column: 9)
!157 = !DILocation(line: 57, column: 17, scope: !156, atomGroup: 1, atomRank: 1)
!158 = !DILocation(line: 0, scope: !156)
!159 = !DILocation(line: 62, column: 43, scope: !144)
!160 = !DILocation(line: 62, column: 43, scope: !144, atomGroup: 4, atomRank: 2)
!161 = !DILocation(line: 63, column: 86, scope: !144)
!162 = !DILocation(line: 63, column: 104, scope: !144)
!163 = !DILocation(line: 63, column: 74, scope: !144, atomGroup: 5, atomRank: 2)
!164 = !DILocation(line: 64, column: 12, scope: !144)
!165 = !DILocation(line: 64, column: 25, scope: !144)
!166 = !DILocation(line: 64, column: 35, scope: !144, atomGroup: 7, atomRank: 2)
!167 = !DILocation(line: 64, column: 5, scope: !144, atomGroup: 7, atomRank: 1)
!168 = distinct !DISubprogram(name: "ChrTbl_GetExp", scope: !74, file: !74, line: 68, type: !169, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !171, keyInstructions: true)
!169 = !DISubroutineType(types: !170)
!170 = !{!19, !19, !19}
!171 = !{!172, !173, !174, !175}
!172 = !DILocalVariable(name: "chara", arg: 1, scope: !168, file: !74, line: 68, type: !19)
!173 = !DILocalVariable(name: "slot", arg: 2, scope: !168, file: !74, line: 68, type: !19)
!174 = !DILocalVariable(name: "file", scope: !168, file: !74, line: 69, type: !3)
!175 = !DILocalVariable(name: "table", scope: !168, file: !74, line: 70, type: !14)
!176 = !DILocation(line: 0, scope: !168)
!177 = !DILocation(line: 69, column: 71, scope: !168)
!178 = !DILocation(line: 69, column: 71, scope: !168, atomGroup: 1, atomRank: 2)
!179 = !DILocation(line: 70, column: 115, scope: !168)
!180 = !DILocation(line: 70, column: 133, scope: !168)
!181 = !DILocation(line: 70, column: 103, scope: !168, atomGroup: 2, atomRank: 2)
!182 = !DILocation(line: 72, column: 12, scope: !168)
!183 = !DILocation(line: 72, column: 25, scope: !168)
!184 = !DILocation(line: 72, column: 29, scope: !168)
!185 = !DILocation(line: 72, column: 53, scope: !168)
!186 = !DILocation(line: 72, column: 12, scope: !168, atomGroup: 4, atomRank: 2)
!187 = !DILocation(line: 72, column: 5, scope: !168, atomGroup: 4, atomRank: 1)
!188 = distinct !DISubprogram(name: "ChrTbl_GetMaxExp", scope: !74, file: !74, line: 76, type: !127, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !189, keyInstructions: true)
!189 = !{!190, !191, !192, !193, !194}
!190 = !DILocalVariable(name: "chara", arg: 1, scope: !188, file: !74, line: 76, type: !19)
!191 = !DILocalVariable(name: "file", scope: !188, file: !74, line: 77, type: !3)
!192 = !DILocalVariable(name: "table", scope: !188, file: !74, line: 78, type: !14)
!193 = !DILocalVariable(name: "i", scope: !188, file: !74, line: 79, type: !19)
!194 = !DILocalVariable(name: "max", scope: !188, file: !74, line: 80, type: !19)
!195 = !DILocation(line: 0, scope: !188)
!196 = !DILocation(line: 77, column: 71, scope: !188)
!197 = !DILocation(line: 77, column: 71, scope: !188, atomGroup: 1, atomRank: 2)
!198 = !DILocation(line: 78, column: 115, scope: !188)
!199 = !DILocation(line: 78, column: 133, scope: !188)
!200 = !DILocation(line: 78, column: 103, scope: !188, atomGroup: 2, atomRank: 2)
!201 = !DILocation(line: 83, column: 13, scope: !202)
!202 = distinct !DILexicalBlock(scope: !203, file: !74, line: 83, column: 13)
!203 = distinct !DILexicalBlock(scope: !204, file: !74, line: 82, column: 29)
!204 = distinct !DILexicalBlock(scope: !188, file: !74, line: 82, column: 5)
!205 = !DILocation(line: 83, column: 26, scope: !202)
!206 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 7, atomRank: 2)
!207 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 7, atomRank: 1)
!208 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 43, atomRank: 2)
!209 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 43, atomRank: 1)
!210 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 47, atomRank: 2)
!211 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 47, atomRank: 1)
!212 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 51, atomRank: 2)
!213 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 51, atomRank: 1)
!214 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 55, atomRank: 2)
!215 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 55, atomRank: 1)
!216 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 59, atomRank: 2)
!217 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 59, atomRank: 1)
!218 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 63, atomRank: 2)
!219 = !DILocation(line: 83, column: 33, scope: !202, atomGroup: 63, atomRank: 1)
!220 = !DILocation(line: 89, column: 5, scope: !188, atomGroup: 13, atomRank: 1)
!221 = distinct !DISubprogram(name: "ItemSet_Fit", scope: !74, file: !74, line: 95, type: !222, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !226, keyInstructions: true)
!222 = !DISubroutineType(types: !223)
!223 = !{!19, !224, !225, !19, !77}
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!226 = !{!227, !228, !229, !230, !231, !232, !233, !234, !235}
!227 = !DILocalVariable(name: "ids", arg: 1, scope: !221, file: !74, line: 95, type: !224)
!228 = !DILocalVariable(name: "table", arg: 2, scope: !221, file: !74, line: 95, type: !225)
!229 = !DILocalVariable(name: "capacity", arg: 3, scope: !221, file: !74, line: 95, type: !19)
!230 = !DILocalVariable(name: "used", arg: 4, scope: !221, file: !74, line: 95, type: !77)
!231 = !DILocalVariable(name: "total", scope: !221, file: !74, line: 96, type: !19)
!232 = !DILocalVariable(name: "i", scope: !221, file: !74, line: 97, type: !19)
!233 = !DILocalVariable(name: "j", scope: !221, file: !74, line: 98, type: !19)
!234 = !DILocalVariable(name: "sum", scope: !221, file: !74, line: 99, type: !19)
!235 = !DILocalVariable(name: "p", scope: !221, file: !74, line: 100, type: !236)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!237 = !DILocation(line: 0, scope: !221)
!238 = !DILocation(line: 102, column: 14, scope: !239, atomGroup: 2, atomRank: 2)
!239 = distinct !DILexicalBlock(scope: !221, file: !74, line: 102, column: 9)
!240 = !DILocation(line: 102, column: 14, scope: !239, atomGroup: 2, atomRank: 1)
!241 = !DILocation(line: 103, column: 15, scope: !242, atomGroup: 3, atomRank: 1)
!242 = distinct !DILexicalBlock(scope: !239, file: !74, line: 102, column: 20)
!243 = !DILocation(line: 104, column: 5, scope: !242)
!244 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 7, atomRank: 2)
!245 = distinct !DILexicalBlock(scope: !246, file: !74, line: 105, column: 29)
!246 = distinct !DILexicalBlock(scope: !221, file: !74, line: 105, column: 5)
!247 = !DILocation(line: 107, column: 13, scope: !248)
!248 = distinct !DILexicalBlock(scope: !245, file: !74, line: 107, column: 13)
!249 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 8, atomRank: 2)
!250 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 8, atomRank: 1)
!251 = !DILocation(line: 108, column: 36, scope: !252)
!252 = distinct !DILexicalBlock(scope: !248, file: !74, line: 107, column: 22)
!253 = !DILocation(line: 108, column: 27, scope: !252)
!254 = !DILocation(line: 108, column: 41, scope: !252)
!255 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 10, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !252, file: !74, line: 109, column: 17)
!257 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 10, atomRank: 1)
!258 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 12, atomRank: 1)
!259 = distinct !DILexicalBlock(scope: !260, file: !74, line: 111, column: 21)
!260 = distinct !DILexicalBlock(scope: !256, file: !74, line: 109, column: 36)
!261 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 13, atomRank: 1)
!262 = distinct !DILexicalBlock(scope: !259, file: !74, line: 111, column: 32)
!263 = !DILocation(line: 113, column: 17, scope: !262)
!264 = !DILocation(line: 116, column: 21, scope: !265)
!265 = distinct !DILexicalBlock(scope: !266, file: !74, line: 115, column: 41)
!266 = distinct !DILexicalBlock(scope: !267, file: !74, line: 115, column: 17)
!267 = distinct !DILexicalBlock(scope: !256, file: !74, line: 114, column: 20)
!268 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 17, atomRank: 1)
!269 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 18, atomRank: 2)
!270 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 15, atomRank: 1)
!271 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 16, atomRank: 1)
!272 = distinct !{!272, !273, !274}
!273 = !DILocation(line: 115, column: 17, scope: !267)
!274 = !DILocation(line: 117, column: 17, scope: !267)
!275 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 293, atomRank: 1)
!276 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 294, atomRank: 2)
!277 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 295, atomRank: 1)
!278 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 296, atomRank: 1)
!279 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 297, atomRank: 1)
!280 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 298, atomRank: 2)
!281 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 299, atomRank: 1)
!282 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 300, atomRank: 1)
!283 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 301, atomRank: 1)
!284 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 302, atomRank: 2)
!285 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 303, atomRank: 1)
!286 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 304, atomRank: 1)
!287 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 305, atomRank: 1)
!288 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 306, atomRank: 2)
!289 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 307, atomRank: 1)
!290 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 308, atomRank: 1)
!291 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 309, atomRank: 1)
!292 = !DILocation(line: 115, column: 37, scope: !266, atomGroup: 310, atomRank: 2)
!293 = !DILocation(line: 115, column: 31, scope: !266, atomGroup: 311, atomRank: 1)
!294 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 312, atomRank: 1)
!295 = !DILocation(line: 116, column: 28, scope: !265, atomGroup: 313, atomRank: 1)
!296 = !DILocation(line: 115, column: 17, scope: !267, atomGroup: 316, atomRank: 1)
!297 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 71, atomRank: 3)
!298 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 71, atomRank: 2)
!299 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 72, atomRank: 2)
!300 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 72, atomRank: 1)
!301 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 73, atomRank: 2)
!302 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 74, atomRank: 2)
!303 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 74, atomRank: 1)
!304 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 75, atomRank: 1)
!305 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 76, atomRank: 1)
!306 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 80, atomRank: 3)
!307 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 80, atomRank: 2)
!308 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 81, atomRank: 2)
!309 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 81, atomRank: 1)
!310 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 82, atomRank: 2)
!311 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 83, atomRank: 2)
!312 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 83, atomRank: 1)
!313 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 84, atomRank: 1)
!314 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 85, atomRank: 1)
!315 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 89, atomRank: 3)
!316 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 89, atomRank: 2)
!317 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 90, atomRank: 2)
!318 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 90, atomRank: 1)
!319 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 91, atomRank: 2)
!320 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 92, atomRank: 2)
!321 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 92, atomRank: 1)
!322 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 93, atomRank: 1)
!323 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 94, atomRank: 1)
!324 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 98, atomRank: 3)
!325 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 98, atomRank: 2)
!326 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 99, atomRank: 2)
!327 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 99, atomRank: 1)
!328 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 100, atomRank: 2)
!329 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 101, atomRank: 2)
!330 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 101, atomRank: 1)
!331 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 102, atomRank: 1)
!332 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 103, atomRank: 1)
!333 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 107, atomRank: 3)
!334 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 107, atomRank: 2)
!335 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 108, atomRank: 2)
!336 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 108, atomRank: 1)
!337 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 109, atomRank: 2)
!338 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 110, atomRank: 2)
!339 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 110, atomRank: 1)
!340 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 111, atomRank: 1)
!341 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 112, atomRank: 1)
!342 = !DILocation(line: 106, column: 17, scope: !245, atomGroup: 116, atomRank: 3)
!343 = !DILocation(line: 106, column: 13, scope: !245, atomGroup: 116, atomRank: 2)
!344 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 117, atomRank: 2)
!345 = !DILocation(line: 107, column: 16, scope: !248, atomGroup: 117, atomRank: 1)
!346 = !DILocation(line: 108, column: 25, scope: !252, atomGroup: 118, atomRank: 2)
!347 = !DILocation(line: 109, column: 28, scope: !256, atomGroup: 119, atomRank: 2)
!348 = !DILocation(line: 109, column: 17, scope: !256, atomGroup: 119, atomRank: 1)
!349 = !DILocation(line: 111, column: 26, scope: !259, atomGroup: 120, atomRank: 1)
!350 = !DILocation(line: 112, column: 27, scope: !262, atomGroup: 121, atomRank: 1)
!351 = !DILocation(line: 122, column: 14, scope: !352, atomGroup: 23, atomRank: 1)
!352 = distinct !DILexicalBlock(scope: !221, file: !74, line: 122, column: 9)
!353 = !DILocation(line: 123, column: 27, scope: !354)
!354 = distinct !DILexicalBlock(scope: !352, file: !74, line: 122, column: 20)
!355 = !DILocation(line: 123, column: 15, scope: !354)
!356 = !DILocation(line: 123, column: 15, scope: !354, atomGroup: 24, atomRank: 2)
!357 = !DILocation(line: 123, column: 15, scope: !354, atomGroup: 24, atomRank: 1)
!358 = !DILocation(line: 124, column: 5, scope: !354)
!359 = !DILocation(line: 125, column: 5, scope: !221, atomGroup: 26, atomRank: 1)
!360 = distinct !DISubprogram(name: "ItemSet_GetBonus", scope: !74, file: !74, line: 130, type: !361, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !363, keyInstructions: true)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !224, !225, !77}
!363 = !{!364, !365, !366, !367, !368, !369, !370}
!364 = !DILocalVariable(name: "ids", arg: 1, scope: !360, file: !74, line: 130, type: !224)
!365 = !DILocalVariable(name: "table", arg: 2, scope: !360, file: !74, line: 130, type: !225)
!366 = !DILocalVariable(name: "out", arg: 3, scope: !360, file: !74, line: 130, type: !77)
!367 = !DILocalVariable(name: "i", scope: !360, file: !74, line: 131, type: !19)
!368 = !DILocalVariable(name: "k", scope: !360, file: !74, line: 132, type: !19)
!369 = !DILocalVariable(name: "idx", scope: !360, file: !74, line: 133, type: !19)
!370 = !DILocalVariable(name: "div", scope: !360, file: !74, line: 134, type: !19)
!371 = !DILocation(line: 0, scope: !360)
!372 = !DILocation(line: 136, column: 5, scope: !360)
!373 = !DILocation(line: 137, column: 5, scope: !360, atomGroup: 128, atomRank: 1)
!374 = !DILocation(line: 138, column: 13, scope: !375)
!375 = distinct !DILexicalBlock(scope: !376, file: !74, line: 138, column: 13)
!376 = distinct !DILexicalBlock(scope: !377, file: !74, line: 137, column: 29)
!377 = distinct !DILexicalBlock(scope: !360, file: !74, line: 137, column: 5)
!378 = !DILocation(line: 138, column: 20, scope: !375, atomGroup: 4, atomRank: 2)
!379 = !DILocation(line: 138, column: 20, scope: !375, atomGroup: 4, atomRank: 1)
!380 = !DILocation(line: 139, column: 26, scope: !381, atomGroup: 5, atomRank: 2)
!381 = distinct !DILexicalBlock(scope: !375, file: !74, line: 138, column: 26)
!382 = !DILocation(line: 140, column: 17, scope: !383)
!383 = distinct !DILexicalBlock(scope: !381, file: !74, line: 140, column: 17)
!384 = !DILocation(line: 140, column: 28, scope: !383)
!385 = !DILocation(line: 140, column: 33, scope: !383, atomGroup: 6, atomRank: 2)
!386 = !DILocation(line: 140, column: 33, scope: !383, atomGroup: 6, atomRank: 1)
!387 = !DILocation(line: 141, column: 38, scope: !388)
!388 = distinct !DILexicalBlock(scope: !383, file: !74, line: 140, column: 39)
!389 = !DILocation(line: 141, column: 27, scope: !388)
!390 = !DILocation(line: 141, column: 24, scope: !388)
!391 = !DILocation(line: 141, column: 24, scope: !388, atomGroup: 7, atomRank: 2)
!392 = !DILocation(line: 141, column: 24, scope: !388, atomGroup: 7, atomRank: 1)
!393 = !DILocation(line: 142, column: 13, scope: !388)
!394 = !DILocation(line: 144, column: 31, scope: !395)
!395 = distinct !DILexicalBlock(scope: !396, file: !74, line: 143, column: 37)
!396 = distinct !DILexicalBlock(scope: !381, file: !74, line: 143, column: 13)
!397 = !DILocation(line: 144, column: 28, scope: !395)
!398 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 11, atomRank: 2)
!399 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 11, atomRank: 1)
!400 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 133, atomRank: 2)
!401 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 133, atomRank: 1)
!402 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 136, atomRank: 2)
!403 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 136, atomRank: 1)
!404 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 139, atomRank: 2)
!405 = !DILocation(line: 144, column: 28, scope: !395, atomGroup: 139, atomRank: 1)
!406 = !DILocation(line: 137, column: 25, scope: !377, atomGroup: 14, atomRank: 2)
!407 = !DILocation(line: 137, column: 19, scope: !377, atomGroup: 2, atomRank: 1)
!408 = !DILocation(line: 137, column: 5, scope: !360, atomGroup: 3, atomRank: 1)
!409 = distinct !{!409, !410, !411}
!410 = !DILocation(line: 137, column: 5, scope: !360)
!411 = !DILocation(line: 147, column: 5, scope: !360)
!412 = !DILocation(line: 150, column: 17, scope: !413)
!413 = distinct !DILexicalBlock(scope: !414, file: !74, line: 150, column: 17)
!414 = distinct !DILexicalBlock(scope: !415, file: !74, line: 149, column: 21)
!415 = distinct !DILexicalBlock(scope: !416, file: !74, line: 149, column: 13)
!416 = distinct !DILexicalBlock(scope: !417, file: !74, line: 148, column: 29)
!417 = distinct !DILexicalBlock(scope: !360, file: !74, line: 148, column: 5)
!418 = !DILocation(line: 150, column: 24, scope: !413, atomGroup: 20, atomRank: 2)
!419 = !DILocation(line: 150, column: 24, scope: !413, atomGroup: 20, atomRank: 1)
!420 = !DILocation(line: 151, column: 24, scope: !421, atomGroup: 21, atomRank: 1)
!421 = distinct !DILexicalBlock(scope: !413, file: !74, line: 150, column: 30)
!422 = !DILocation(line: 152, column: 13, scope: !421)
!423 = !DILocation(line: 153, column: 20, scope: !424)
!424 = distinct !DILexicalBlock(scope: !415, file: !74, line: 153, column: 20)
!425 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 143, atomRank: 2)
!426 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 143, atomRank: 1)
!427 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 144, atomRank: 2)
!428 = distinct !DILexicalBlock(scope: !424, file: !74, line: 155, column: 20)
!429 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 144, atomRank: 1)
!430 = !DILocation(line: 0, scope: !424)
!431 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 153, atomRank: 2)
!432 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 153, atomRank: 1)
!433 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 154, atomRank: 2)
!434 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 154, atomRank: 1)
!435 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 163, atomRank: 2)
!436 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 163, atomRank: 1)
!437 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 164, atomRank: 2)
!438 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 164, atomRank: 1)
!439 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 173, atomRank: 2)
!440 = !DILocation(line: 153, column: 27, scope: !424, atomGroup: 173, atomRank: 1)
!441 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 174, atomRank: 2)
!442 = !DILocation(line: 155, column: 27, scope: !428, atomGroup: 174, atomRank: 1)
!443 = !DILocation(line: 161, column: 9, scope: !444)
!444 = distinct !DILexicalBlock(scope: !445, file: !74, line: 160, column: 29)
!445 = distinct !DILexicalBlock(scope: !360, file: !74, line: 160, column: 5)
!446 = !DILocation(line: 161, column: 20, scope: !444)
!447 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 32, atomRank: 2)
!448 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 32, atomRank: 1)
!449 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 33, atomRank: 2)
!450 = distinct !DILexicalBlock(scope: !444, file: !74, line: 162, column: 13)
!451 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 33, atomRank: 1)
!452 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 35, atomRank: 2)
!453 = distinct !DILexicalBlock(scope: !450, file: !74, line: 164, column: 20)
!454 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 35, atomRank: 1)
!455 = !DILocation(line: 0, scope: !450)
!456 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 182, atomRank: 2)
!457 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 182, atomRank: 1)
!458 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 183, atomRank: 2)
!459 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 183, atomRank: 1)
!460 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 184, atomRank: 2)
!461 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 184, atomRank: 1)
!462 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 189, atomRank: 2)
!463 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 189, atomRank: 1)
!464 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 190, atomRank: 2)
!465 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 190, atomRank: 1)
!466 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 191, atomRank: 2)
!467 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 191, atomRank: 1)
!468 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 196, atomRank: 2)
!469 = !DILocation(line: 161, column: 20, scope: !444, atomGroup: 196, atomRank: 1)
!470 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 197, atomRank: 2)
!471 = !DILocation(line: 162, column: 24, scope: !450, atomGroup: 197, atomRank: 1)
!472 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 198, atomRank: 2)
!473 = !DILocation(line: 164, column: 31, scope: !453, atomGroup: 198, atomRank: 1)
!474 = !DILocation(line: 168, column: 1, scope: !360, atomGroup: 39, atomRank: 1)
!475 = !DISubprogram(name: "memset", scope: !74, file: !74, line: 13, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!476 = !DISubroutineType(types: !477)
!477 = !{!478, !478, !19, !9}
!478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!479 = distinct !DISubprogram(name: "ItemSet_GetStats", scope: !74, file: !74, line: 172, type: !480, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !482, keyInstructions: true)
!480 = !DISubroutineType(types: !481)
!481 = !{null, !224, !77, !77, !19}
!482 = !{!483, !484, !485, !486, !487, !488, !489, !490, !491, !492, !493, !494}
!483 = !DILocalVariable(name: "ids", arg: 1, scope: !479, file: !74, line: 172, type: !224)
!484 = !DILocalVariable(name: "stats", arg: 2, scope: !479, file: !74, line: 172, type: !77)
!485 = !DILocalVariable(name: "ability", arg: 3, scope: !479, file: !74, line: 172, type: !77)
!486 = !DILocalVariable(name: "chara", arg: 4, scope: !479, file: !74, line: 172, type: !19)
!487 = !DILocalVariable(name: "file", scope: !479, file: !74, line: 173, type: !3)
!488 = !DILocalVariable(name: "items", scope: !479, file: !74, line: 174, type: !44)
!489 = !DILocalVariable(name: "charas", scope: !479, file: !74, line: 175, type: !14)
!490 = !DILocalVariable(name: "i", scope: !479, file: !74, line: 176, type: !19)
!491 = !DILocalVariable(name: "k", scope: !479, file: !74, line: 177, type: !19)
!492 = !DILocalVariable(name: "m", scope: !479, file: !74, line: 178, type: !19)
!493 = !DILocalVariable(name: "id", scope: !479, file: !74, line: 179, type: !19)
!494 = !DILocalVariable(name: "idx", scope: !479, file: !74, line: 180, type: !19)
!495 = !DILocation(line: 0, scope: !479)
!496 = !DILocation(line: 173, column: 71, scope: !479)
!497 = !DILocation(line: 173, column: 71, scope: !479, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 174, column: 117, scope: !479)
!499 = !DILocation(line: 174, column: 134, scope: !479)
!500 = !DILocation(line: 174, column: 105, scope: !479, atomGroup: 2, atomRank: 2)
!501 = !DILocation(line: 175, column: 116, scope: !479)
!502 = !DILocation(line: 182, column: 5, scope: !479)
!503 = !DILocation(line: 183, column: 5, scope: !479)
!504 = !DILocation(line: 184, column: 5, scope: !479, atomGroup: 208, atomRank: 1)
!505 = !DILocation(line: 185, column: 13, scope: !506)
!506 = distinct !DILexicalBlock(scope: !507, file: !74, line: 185, column: 13)
!507 = distinct !DILexicalBlock(scope: !508, file: !74, line: 184, column: 29)
!508 = distinct !DILexicalBlock(scope: !479, file: !74, line: 184, column: 5)
!509 = !DILocation(line: 185, column: 20, scope: !506, atomGroup: 7, atomRank: 2)
!510 = !DILocation(line: 185, column: 20, scope: !506, atomGroup: 7, atomRank: 1)
!511 = !DILocation(line: 188, column: 17, scope: !512)
!512 = distinct !DILexicalBlock(scope: !513, file: !74, line: 188, column: 17)
!513 = distinct !DILexicalBlock(scope: !506, file: !74, line: 185, column: 26)
!514 = !DILocation(line: 188, column: 28, scope: !512)
!515 = !DILocation(line: 188, column: 33, scope: !512, atomGroup: 10, atomRank: 2)
!516 = !DILocation(line: 188, column: 33, scope: !512, atomGroup: 10, atomRank: 1)
!517 = !DILocation(line: 192, column: 33, scope: !518)
!518 = distinct !DILexicalBlock(scope: !519, file: !74, line: 191, column: 41)
!519 = distinct !DILexicalBlock(scope: !520, file: !74, line: 191, column: 17)
!520 = distinct !DILexicalBlock(scope: !512, file: !74, line: 190, column: 20)
!521 = !DILocation(line: 192, column: 30, scope: !518)
!522 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 15, atomRank: 2)
!523 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 15, atomRank: 1)
!524 = !DILocation(line: 194, column: 39, scope: !525)
!525 = distinct !DILexicalBlock(scope: !526, file: !74, line: 193, column: 45)
!526 = distinct !DILexicalBlock(scope: !518, file: !74, line: 193, column: 21)
!527 = !DILocation(line: 194, column: 36, scope: !525)
!528 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 19, atomRank: 2)
!529 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 19, atomRank: 1)
!530 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 209, atomRank: 2)
!531 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 209, atomRank: 1)
!532 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 213, atomRank: 2)
!533 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 213, atomRank: 1)
!534 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 217, atomRank: 2)
!535 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 217, atomRank: 1)
!536 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 221, atomRank: 2)
!537 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 221, atomRank: 1)
!538 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 223, atomRank: 2)
!539 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 223, atomRank: 1)
!540 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 224, atomRank: 2)
!541 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 224, atomRank: 1)
!542 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 225, atomRank: 2)
!543 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 225, atomRank: 1)
!544 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 226, atomRank: 2)
!545 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 226, atomRank: 1)
!546 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 230, atomRank: 2)
!547 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 230, atomRank: 1)
!548 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 232, atomRank: 2)
!549 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 232, atomRank: 1)
!550 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 233, atomRank: 2)
!551 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 233, atomRank: 1)
!552 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 234, atomRank: 2)
!553 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 234, atomRank: 1)
!554 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 235, atomRank: 2)
!555 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 235, atomRank: 1)
!556 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 239, atomRank: 2)
!557 = !DILocation(line: 192, column: 30, scope: !518, atomGroup: 239, atomRank: 1)
!558 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 241, atomRank: 2)
!559 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 241, atomRank: 1)
!560 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 242, atomRank: 2)
!561 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 242, atomRank: 1)
!562 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 243, atomRank: 2)
!563 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 243, atomRank: 1)
!564 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 244, atomRank: 2)
!565 = !DILocation(line: 194, column: 36, scope: !525, atomGroup: 244, atomRank: 1)
!566 = !DILocation(line: 184, column: 25, scope: !508, atomGroup: 24, atomRank: 2)
!567 = !DILocation(line: 189, column: 31, scope: !568, atomGroup: 11, atomRank: 2)
!568 = distinct !DILexicalBlock(scope: !512, file: !74, line: 188, column: 39)
!569 = !DILocation(line: 189, column: 26, scope: !568, atomGroup: 11, atomRank: 1)
!570 = !DILocation(line: 190, column: 13, scope: !568)
!571 = !DILocation(line: 184, column: 19, scope: !508, atomGroup: 5, atomRank: 1)
!572 = !DILocation(line: 184, column: 5, scope: !479, atomGroup: 6, atomRank: 1)
!573 = distinct !{!573, !574, !575}
!574 = !DILocation(line: 184, column: 5, scope: !479)
!575 = !DILocation(line: 199, column: 5, scope: !479)
!576 = !DILocation(line: 175, column: 134, scope: !479)
!577 = !DILocation(line: 175, column: 104, scope: !479, atomGroup: 3, atomRank: 2)
!578 = !DILocation(line: 200, column: 9, scope: !579)
!579 = distinct !DILexicalBlock(scope: !479, file: !74, line: 200, column: 9)
!580 = !DILocation(line: 200, column: 18, scope: !579, atomGroup: 26, atomRank: 2)
!581 = !DILocation(line: 200, column: 18, scope: !579, atomGroup: 26, atomRank: 1)
!582 = !DILocation(line: 201, column: 19, scope: !583, atomGroup: 27, atomRank: 2)
!583 = distinct !DILexicalBlock(scope: !584, file: !74, line: 201, column: 13)
!584 = distinct !DILexicalBlock(scope: !579, file: !74, line: 200, column: 24)
!585 = !DILocation(line: 201, column: 19, scope: !583, atomGroup: 27, atomRank: 1)
!586 = !DILocation(line: 204, column: 24, scope: !587)
!587 = distinct !DILexicalBlock(scope: !583, file: !74, line: 203, column: 16)
!588 = !DILocation(line: 204, column: 38, scope: !587, atomGroup: 29, atomRank: 2)
!589 = !DILocation(line: 0, scope: !583)
!590 = !DILocation(line: 207, column: 1, scope: !479, atomGroup: 30, atomRank: 1)
!591 = distinct !DISubprogram(name: "ItemSet_GetStatsList", scope: !74, file: !74, line: 210, type: !592, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !594, keyInstructions: true)
!592 = !DISubroutineType(types: !593)
!593 = !{null, !77, !19, !77, !77}
!594 = !{!595, !596, !597, !598, !599, !600, !601, !602, !603, !604, !605}
!595 = !DILocalVariable(name: "ids", arg: 1, scope: !591, file: !74, line: 210, type: !77)
!596 = !DILocalVariable(name: "count", arg: 2, scope: !591, file: !74, line: 210, type: !19)
!597 = !DILocalVariable(name: "stats", arg: 3, scope: !591, file: !74, line: 210, type: !77)
!598 = !DILocalVariable(name: "ability", arg: 4, scope: !591, file: !74, line: 210, type: !77)
!599 = !DILocalVariable(name: "file", scope: !591, file: !74, line: 211, type: !3)
!600 = !DILocalVariable(name: "items", scope: !591, file: !74, line: 212, type: !44)
!601 = !DILocalVariable(name: "i", scope: !591, file: !74, line: 213, type: !19)
!602 = !DILocalVariable(name: "k", scope: !591, file: !74, line: 214, type: !19)
!603 = !DILocalVariable(name: "m", scope: !591, file: !74, line: 215, type: !19)
!604 = !DILocalVariable(name: "id", scope: !591, file: !74, line: 216, type: !19)
!605 = !DILocalVariable(name: "idx", scope: !591, file: !74, line: 217, type: !19)
!606 = !DILocation(line: 0, scope: !591)
!607 = !DILocation(line: 211, column: 71, scope: !591)
!608 = !DILocation(line: 211, column: 71, scope: !591, atomGroup: 1, atomRank: 2)
!609 = !DILocation(line: 212, column: 117, scope: !591)
!610 = !DILocation(line: 212, column: 134, scope: !591)
!611 = !DILocation(line: 212, column: 105, scope: !591, atomGroup: 2, atomRank: 2)
!612 = !DILocation(line: 219, column: 5, scope: !591)
!613 = !DILocation(line: 220, column: 5, scope: !591)
!614 = !DILocation(line: 221, column: 19, scope: !615, atomGroup: 252, atomRank: 1)
!615 = distinct !DILexicalBlock(scope: !591, file: !74, line: 221, column: 5)
!616 = !DILocation(line: 221, column: 5, scope: !591, atomGroup: 253, atomRank: 1)
!617 = !DILocation(line: 221, column: 19, scope: !615, atomGroup: 4, atomRank: 1)
!618 = !DILocation(line: 222, column: 13, scope: !619)
!619 = distinct !DILexicalBlock(scope: !620, file: !74, line: 222, column: 13)
!620 = distinct !DILexicalBlock(scope: !615, file: !74, line: 221, column: 33)
!621 = !DILocation(line: 222, column: 20, scope: !619, atomGroup: 6, atomRank: 2)
!622 = !DILocation(line: 222, column: 20, scope: !619, atomGroup: 6, atomRank: 1)
!623 = !DILocation(line: 225, column: 17, scope: !624)
!624 = distinct !DILexicalBlock(scope: !625, file: !74, line: 225, column: 17)
!625 = distinct !DILexicalBlock(scope: !619, file: !74, line: 222, column: 26)
!626 = !DILocation(line: 225, column: 28, scope: !624)
!627 = !DILocation(line: 225, column: 33, scope: !624, atomGroup: 9, atomRank: 2)
!628 = !DILocation(line: 225, column: 33, scope: !624, atomGroup: 9, atomRank: 1)
!629 = !DILocation(line: 229, column: 33, scope: !630)
!630 = distinct !DILexicalBlock(scope: !631, file: !74, line: 228, column: 41)
!631 = distinct !DILexicalBlock(scope: !632, file: !74, line: 228, column: 17)
!632 = distinct !DILexicalBlock(scope: !624, file: !74, line: 227, column: 20)
!633 = !DILocation(line: 229, column: 30, scope: !630)
!634 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 14, atomRank: 2)
!635 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 14, atomRank: 1)
!636 = !DILocation(line: 231, column: 39, scope: !637)
!637 = distinct !DILexicalBlock(scope: !638, file: !74, line: 230, column: 45)
!638 = distinct !DILexicalBlock(scope: !630, file: !74, line: 230, column: 21)
!639 = !DILocation(line: 231, column: 36, scope: !637)
!640 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 18, atomRank: 2)
!641 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 18, atomRank: 1)
!642 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 254, atomRank: 2)
!643 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 254, atomRank: 1)
!644 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 258, atomRank: 2)
!645 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 258, atomRank: 1)
!646 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 262, atomRank: 2)
!647 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 262, atomRank: 1)
!648 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 266, atomRank: 2)
!649 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 266, atomRank: 1)
!650 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 268, atomRank: 2)
!651 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 268, atomRank: 1)
!652 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 269, atomRank: 2)
!653 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 269, atomRank: 1)
!654 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 270, atomRank: 2)
!655 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 270, atomRank: 1)
!656 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 271, atomRank: 2)
!657 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 271, atomRank: 1)
!658 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 275, atomRank: 2)
!659 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 275, atomRank: 1)
!660 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 277, atomRank: 2)
!661 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 277, atomRank: 1)
!662 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 278, atomRank: 2)
!663 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 278, atomRank: 1)
!664 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 279, atomRank: 2)
!665 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 279, atomRank: 1)
!666 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 280, atomRank: 2)
!667 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 280, atomRank: 1)
!668 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 284, atomRank: 2)
!669 = !DILocation(line: 229, column: 30, scope: !630, atomGroup: 284, atomRank: 1)
!670 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 286, atomRank: 2)
!671 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 286, atomRank: 1)
!672 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 287, atomRank: 2)
!673 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 287, atomRank: 1)
!674 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 288, atomRank: 2)
!675 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 288, atomRank: 1)
!676 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 289, atomRank: 2)
!677 = !DILocation(line: 231, column: 36, scope: !637, atomGroup: 289, atomRank: 1)
!678 = !DILocation(line: 221, column: 29, scope: !615, atomGroup: 23, atomRank: 2)
!679 = !DILocation(line: 226, column: 31, scope: !680, atomGroup: 10, atomRank: 2)
!680 = distinct !DILexicalBlock(scope: !624, file: !74, line: 225, column: 39)
!681 = !DILocation(line: 226, column: 26, scope: !680, atomGroup: 10, atomRank: 1)
!682 = !DILocation(line: 227, column: 13, scope: !680)
!683 = !DILocation(line: 221, column: 5, scope: !591, atomGroup: 5, atomRank: 1)
!684 = distinct !{!684, !685, !686}
!685 = !DILocation(line: 221, column: 5, scope: !591)
!686 = !DILocation(line: 236, column: 5, scope: !591)
!687 = !DILocation(line: 240, column: 1, scope: !591, atomGroup: 27, atomRank: 1)
!688 = distinct !DISubprogram(name: "ItemTbl_CanEquip", scope: !74, file: !74, line: 243, type: !689, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !691, keyInstructions: true)
!689 = !DISubroutineType(types: !690)
!690 = !{!19, !19, !19, !225}
!691 = !{!692, !693, !694, !695, !696, !697}
!692 = !DILocalVariable(name: "item", arg: 1, scope: !688, file: !74, line: 243, type: !19)
!693 = !DILocalVariable(name: "chara", arg: 2, scope: !688, file: !74, line: 243, type: !19)
!694 = !DILocalVariable(name: "table", arg: 3, scope: !688, file: !74, line: 243, type: !225)
!695 = !DILocalVariable(name: "flags", scope: !688, file: !74, line: 244, type: !9)
!696 = !DILocalVariable(name: "file", scope: !688, file: !74, line: 245, type: !3)
!697 = !DILocalVariable(name: "charas", scope: !688, file: !74, line: 246, type: !14)
!698 = !DILocation(line: 0, scope: !688)
!699 = !DILocation(line: 244, column: 17, scope: !688)
!700 = !DILocation(line: 244, column: 29, scope: !688)
!701 = !DILocation(line: 244, column: 29, scope: !688, atomGroup: 1, atomRank: 2)
!702 = !DILocation(line: 248, column: 15, scope: !703)
!703 = distinct !DILexicalBlock(scope: !688, file: !74, line: 248, column: 9)
!704 = !DILocation(line: 248, column: 15, scope: !703, atomGroup: 2, atomRank: 2)
!705 = !DILocation(line: 248, column: 15, scope: !703, atomGroup: 2, atomRank: 1)
!706 = !DILocation(line: 251, column: 43, scope: !688)
!707 = !DILocation(line: 251, column: 43, scope: !688, atomGroup: 4, atomRank: 2)
!708 = !DILocation(line: 252, column: 87, scope: !688)
!709 = !DILocation(line: 252, column: 105, scope: !688)
!710 = !DILocation(line: 252, column: 75, scope: !688, atomGroup: 5, atomRank: 2)
!711 = !DILocation(line: 253, column: 9, scope: !712)
!712 = distinct !DILexicalBlock(scope: !688, file: !74, line: 253, column: 9)
!713 = !DILocation(line: 253, column: 23, scope: !712)
!714 = !DILocation(line: 253, column: 29, scope: !712)
!715 = !DILocation(line: 253, column: 29, scope: !712, atomGroup: 6, atomRank: 2)
!716 = !DILocation(line: 253, column: 29, scope: !712, atomGroup: 6, atomRank: 1)
!717 = !DILocation(line: 0, scope: !718)
!718 = distinct !DILexicalBlock(scope: !712, file: !74, line: 253, column: 34)
!719 = !DILocation(line: 263, column: 1, scope: !688, atomGroup: 13, atomRank: 1)
!720 = distinct !DISubprogram(name: "ItemTbl_GetClass", scope: !74, file: !74, line: 266, type: !721, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !723, keyInstructions: true)
!721 = !DISubroutineType(types: !722)
!722 = !{!19, !19, !225}
!723 = !{!724, !725, !726}
!724 = !DILocalVariable(name: "item", arg: 1, scope: !720, file: !74, line: 266, type: !19)
!725 = !DILocalVariable(name: "table", arg: 2, scope: !720, file: !74, line: 266, type: !225)
!726 = !DILocalVariable(name: "flags", scope: !720, file: !74, line: 267, type: !9)
!727 = !DILocation(line: 0, scope: !720)
!728 = !DILocation(line: 267, column: 17, scope: !720)
!729 = !DILocation(line: 267, column: 29, scope: !720)
!730 = !DILocation(line: 267, column: 29, scope: !720, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 269, column: 15, scope: !732)
!732 = distinct !DILexicalBlock(scope: !720, file: !74, line: 269, column: 9)
!733 = !DILocation(line: 269, column: 15, scope: !732, atomGroup: 2, atomRank: 2)
!734 = !DILocation(line: 269, column: 15, scope: !732, atomGroup: 2, atomRank: 1)
!735 = !DILocation(line: 276, column: 1, scope: !720, atomGroup: 7, atomRank: 1)
