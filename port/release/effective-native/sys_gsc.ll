; ModuleID = '/src/src/sys/gsc.c'
source_filename = "/src/src/sys/gsc.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.List = type { i32, i32, %union.anon }
%union.anon = type { i32 }
%struct.GscFile = type { %struct.ListNode, i32, i32, i32, i32, i32, i32, i32 }
%struct.ListNode = type { i32, i32 }
%struct.GscTask = type { %struct.ListNode, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [32 x i8] }

@gGscActive = external local_unnamed_addr global i32, align 4
@gGscFilePool = external local_unnamed_addr global i32, align 4
@gGscTaskPool = external local_unnamed_addr global i32, align 4
@gGscCommands = external local_unnamed_addr global i32, align 4
@gGscFileMax = external local_unnamed_addr global i32, align 4
@gGscFileSerial = external local_unnamed_addr global i32, align 4
@gGscFileList = external global %struct.List, align 4
@gGscFileFree = external global %struct.List, align 4
@gGscTaskMax = external local_unnamed_addr global i32, align 4
@gGscCurTask = external local_unnamed_addr global i32, align 4
@gGscTaskList = external global %struct.List, align 4
@gGscTaskFree = external global %struct.List, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_Init(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !95 {
    #dbg_value(ptr %0, !106, !DIExpression(), !110)
    #dbg_value(i32 %1, !107, !DIExpression(), !110)
    #dbg_value(i32 %2, !108, !DIExpression(), !110)
  store i32 1, ptr @gGscActive, align 4, !dbg !111
  %4 = mul i32 %1, 36, !dbg !112
  %5 = tail call ptr @Heap_Alloc(i32 noundef %4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !113
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !114
  store ptr addrspace(271) %6, ptr @gGscFilePool, align 4, !dbg !115
  %7 = mul i32 %2, 80, !dbg !116
  %8 = tail call ptr @Heap_Alloc(i32 noundef %7, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !117
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !118
  store ptr addrspace(271) %9, ptr @gGscTaskPool, align 4, !dbg !119
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !120
  store ptr addrspace(271) %10, ptr @gGscCommands, align 4, !dbg !121
  store i32 %1, ptr @gGscFileMax, align 4, !dbg !122
  store i32 0, ptr @gGscFileSerial, align 4, !dbg !123
  tail call void @List_Init(ptr noundef nonnull @gGscFileList) #11, !dbg !124
  tail call void @List_Init(ptr noundef nonnull @gGscFileFree) #11, !dbg !125
  store i32 %2, ptr @gGscTaskMax, align 4, !dbg !126
  store ptr addrspace(271) null, ptr @gGscCurTask, align 4, !dbg !127
  tail call void @List_Init(ptr noundef nonnull @gGscTaskList) #11, !dbg !128
  tail call void @List_Init(ptr noundef nonnull @gGscTaskFree) #11, !dbg !129
    #dbg_value(i32 0, !109, !DIExpression(), !110)
  %11 = load i32, ptr @gGscFileMax, align 4, !dbg !130
  %12 = icmp sgt i32 %11, 0, !dbg !132
  br i1 %12, label %16, label %13, !dbg !133

13:                                               ; preds = %16, %3
    #dbg_value(i32 0, !109, !DIExpression(), !110)
  %14 = load i32, ptr @gGscTaskMax, align 4, !dbg !134
  %15 = icmp sgt i32 %14, 0, !dbg !136
  br i1 %15, label %24, label %32, !dbg !137

16:                                               ; preds = %3, %16
  %17 = phi i32 [ %21, %16 ], [ 0, %3 ]
    #dbg_value(i32 %17, !109, !DIExpression(), !110)
  %18 = load ptr addrspace(271), ptr @gGscFilePool, align 4, !dbg !138
  %19 = getelementptr inbounds nuw %struct.GscFile, ptr addrspace(271) %18, i32 %17, !dbg !138
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !140
  tail call void @List_PushBack(ptr noundef nonnull @gGscFileFree, ptr noundef %20) #11, !dbg !141
  %21 = add nuw nsw i32 %17, 1, !dbg !142
    #dbg_value(i32 %21, !109, !DIExpression(), !110)
  %22 = load i32, ptr @gGscFileMax, align 4, !dbg !130
  %23 = icmp slt i32 %21, %22, !dbg !143
  br i1 %23, label %16, label %13, !dbg !144, !llvm.loop !145

24:                                               ; preds = %13, %24
  %25 = phi i32 [ %29, %24 ], [ 0, %13 ]
    #dbg_value(i32 %25, !109, !DIExpression(), !110)
  %26 = load ptr addrspace(271), ptr @gGscTaskPool, align 4, !dbg !148
  %27 = getelementptr inbounds nuw %struct.GscTask, ptr addrspace(271) %26, i32 %25, !dbg !148
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !150
  tail call void @List_PushBack(ptr noundef nonnull @gGscTaskFree, ptr noundef %28) #11, !dbg !151
  %29 = add nuw nsw i32 %25, 1, !dbg !152
    #dbg_value(i32 %29, !109, !DIExpression(), !110)
  %30 = load i32, ptr @gGscTaskMax, align 4, !dbg !134
  %31 = icmp slt i32 %29, %30, !dbg !153
  br i1 %31, label %24, label %32, !dbg !154, !llvm.loop !155

32:                                               ; preds = %24, %13
  ret void, !dbg !158
}

; Function Attrs: noimplicitfloat
declare !dbg !159 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !163 dso_local void @List_Init(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_InitDefault(ptr noundef %0) local_unnamed_addr #0 !dbg !182 {
    #dbg_value(ptr %0, !186, !DIExpression(), !187)
  tail call void @Gsc_Init(ptr noundef %0, i32 noundef 10, i32 noundef 50) #12, !dbg !188
  ret void, !dbg !189
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_Exit() local_unnamed_addr #0 !dbg !190 {
  tail call void @List_Init(ptr noundef nonnull @gGscFileList) #11, !dbg !193
  tail call void @List_Init(ptr noundef nonnull @gGscFileFree) #11, !dbg !194
  tail call void @List_Init(ptr noundef nonnull @gGscTaskList) #11, !dbg !195
  tail call void @List_Init(ptr noundef nonnull @gGscTaskFree) #11, !dbg !196
  %1 = load ptr addrspace(271), ptr @gGscFilePool, align 4, !dbg !197
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !197
  tail call void @Heap_Free(ptr noundef %2) #11, !dbg !198
  %3 = load ptr addrspace(271), ptr @gGscTaskPool, align 4, !dbg !199
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !199
  tail call void @Heap_Free(ptr noundef %4) #11, !dbg !200
  store i32 0, ptr @gGscActive, align 4, !dbg !201
  store ptr addrspace(271) null, ptr @gGscCommands, align 4, !dbg !202
  store ptr addrspace(271) null, ptr @gGscCurTask, align 4, !dbg !203
  ret void, !dbg !204
}

; Function Attrs: noimplicitfloat
declare !dbg !205 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Gsc_Nop() local_unnamed_addr #2 !dbg !208 {
  ret void, !dbg !209
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gsc_SetCommands(ptr noundef %0) local_unnamed_addr #3 !dbg !210 {
    #dbg_value(ptr %0, !212, !DIExpression(), !213)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !214
  store ptr addrspace(271) %2, ptr @gGscCommands, align 4, !dbg !215
  ret void, !dbg !216
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_Update() local_unnamed_addr #0 !dbg !217 {
  %1 = load i32, ptr @gGscActive, align 4, !dbg !221
  %2 = icmp eq i32 %1, 0, !dbg !223
  br i1 %2, label %12, label %3, !dbg !224

3:                                                ; preds = %0
  %4 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !225
    #dbg_value(ptr addrspace(271) poison, !219, !DIExpression(), !227)
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !228
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !229
  br i1 %6, label %12, label %7, !dbg !231

7:                                                ; preds = %3, %7
  %8 = phi ptr [ %9, %7 ], [ %4, %3 ]
  %9 = tail call ptr @List_GetNext(ptr noundef %8) #11, !dbg !232
    #dbg_value(ptr addrspace(271) poison, !220, !DIExpression(), !227)
  tail call void @Gsc_StepTask(ptr noundef %8) #12, !dbg !234
    #dbg_value(ptr addrspace(271) poison, !219, !DIExpression(), !227)
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !228
    #dbg_value(ptr addrspace(271) %10, !219, !DIExpression(), !227)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !235
  br i1 %11, label %12, label %7, !dbg !236, !llvm.loop !237

12:                                               ; preds = %7, %3, %0
  ret void, !dbg !240
}

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_StepTask(ptr noundef %0) local_unnamed_addr #0 !dbg !247 {
    #dbg_value(ptr %0, !252, !DIExpression(), !261)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !262
  store ptr addrspace(271) %2, ptr @gGscCurTask, align 4, !dbg !263
    #dbg_value(i32 1, !253, !DIExpression(), !261)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %9 = load ptr addrspace(271), ptr %3, align 4, !dbg !264
  br label %10, !dbg !266

10:                                               ; preds = %210, %1
  %11 = phi ptr addrspace(271) [ %9, %1 ], [ %211, %210 ]
  %12 = load i32, ptr addrspace(271) %11, align 4
  %13 = and i32 %12, 15
  br label %14, !dbg !267

14:                                               ; preds = %10, %14
    #dbg_value(i32 1, !253, !DIExpression(), !261)
    #dbg_value(ptr addrspace(271) %11, !256, !DIExpression(), !261)
    #dbg_value(i32 %13, !257, !DIExpression(), !261)
  switch i32 %13, label %14 [
    i32 0, label %15
    i32 2, label %17
    i32 3, label %41
    i32 1, label %113
  ], !dbg !267

15:                                               ; preds = %14
    #dbg_value(ptr %0, !268, !DIExpression(), !271)
  %16 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskList, ptr noundef nonnull %0) #11, !dbg !274
  tail call void @List_PushBack(ptr noundef nonnull @gGscTaskFree, ptr noundef nonnull %0) #11, !dbg !275
    #dbg_value(i32 0, !253, !DIExpression(), !261)
  br label %215, !dbg !276

17:                                               ; preds = %14
  %18 = ashr i32 %12, 16, !dbg !277
    #dbg_value(i32 %18, !278, !DIExpression(), !288)
  %19 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !290
    #dbg_value(ptr addrspace(271) %19, !283, !DIExpression(), !288)
    #dbg_value(i32 %18, !285, !DIExpression(), !295)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !296
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !296
    #dbg_value(i32 %21, !297, !DIExpression(), !300)
  %22 = and i32 %21, -65536, !dbg !302
    #dbg_value(i32 %22, !287, !DIExpression(), !295)
  %23 = tail call i32 @Gsc_StartAction(i32 noundef %22, i32 noundef %18) #12, !dbg !303
    #dbg_value(i32 %23, !284, !DIExpression(), !288)
    #dbg_value(i32 %23, !304, !DIExpression(), !311)
  %24 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !313
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !311)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !311)
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !311
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !314
  br i1 %26, label %37, label %27, !dbg !315

27:                                               ; preds = %17, %33
  %28 = phi ptr addrspace(271) [ %35, %33 ], [ %25, %17 ]
  %29 = phi ptr [ %34, %33 ], [ %24, %17 ]
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !316
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !316
  %32 = icmp eq i32 %31, %23, !dbg !319
  br i1 %32, label %37, label %33, !dbg !320

33:                                               ; preds = %27
  %34 = tail call ptr @List_GetNext(ptr noundef %29) #11, !dbg !321
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !311)
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !311
    #dbg_value(ptr addrspace(271) %35, !309, !DIExpression(), !311)
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !322
  br i1 %36, label %37, label %27, !dbg !323, !llvm.loop !324

37:                                               ; preds = %27, %33, %17
  %38 = phi ptr [ %24, %17 ], [ %34, %33 ], [ %29, %27 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !311)
  tail call void @Gsc_StepTask(ptr noundef %38) #12, !dbg !327
  store ptr addrspace(271) %19, ptr @gGscCurTask, align 4, !dbg !328
  %39 = load ptr addrspace(271), ptr %3, align 4, !dbg !329
    #dbg_value(ptr addrspace(271) %39, !258, !DIExpression(), !261)
  store i32 0, ptr %5, align 4, !dbg !330
  store i32 0, ptr %7, align 4, !dbg !331
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !332
  store ptr addrspace(271) %40, ptr %3, align 4, !dbg !333
  br label %210, !dbg !334

41:                                               ; preds = %14
    #dbg_value(i16 poison, !260, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !261)
  %42 = load i32, ptr %5, align 4, !dbg !335
  %43 = and i32 %42, 1, !dbg !337
  %44 = icmp eq i32 %43, 0, !dbg !338
  br i1 %44, label %45, label %69, !dbg !339

45:                                               ; preds = %41
    #dbg_value(i32 %12, !260, !DIExpression(DW_OP_constu, 16, DW_OP_shr, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !261)
  %46 = ashr i32 %12, 16, !dbg !340
    #dbg_value(i32 %46, !260, !DIExpression(), !261)
    #dbg_value(i32 %46, !278, !DIExpression(), !341)
  %47 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !344
    #dbg_value(ptr addrspace(271) %47, !283, !DIExpression(), !341)
    #dbg_value(i32 %46, !285, !DIExpression(), !346)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !347
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !347
    #dbg_value(i32 %49, !297, !DIExpression(), !348)
  %50 = and i32 %49, -65536, !dbg !350
    #dbg_value(i32 %50, !287, !DIExpression(), !346)
  %51 = tail call i32 @Gsc_StartAction(i32 noundef %50, i32 noundef %46) #12, !dbg !351
    #dbg_value(i32 %51, !284, !DIExpression(), !341)
    #dbg_value(i32 %51, !304, !DIExpression(), !352)
  %52 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !354
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !352)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !352)
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !352
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !355
  br i1 %54, label %65, label %55, !dbg !356

55:                                               ; preds = %45, %61
  %56 = phi ptr addrspace(271) [ %63, %61 ], [ %53, %45 ]
  %57 = phi ptr [ %62, %61 ], [ %52, %45 ]
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !357
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !357
  %60 = icmp eq i32 %59, %51, !dbg !358
  br i1 %60, label %65, label %61, !dbg !359

61:                                               ; preds = %55
  %62 = tail call ptr @List_GetNext(ptr noundef %57) #11, !dbg !360
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !352)
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !352
    #dbg_value(ptr addrspace(271) %63, !309, !DIExpression(), !352)
  %64 = icmp eq ptr addrspace(271) %63, null, !dbg !361
  br i1 %64, label %65, label %55, !dbg !362, !llvm.loop !363

65:                                               ; preds = %55, %61, %45
  %66 = phi ptr [ %52, %45 ], [ %62, %61 ], [ %57, %55 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !352)
  tail call void @Gsc_StepTask(ptr noundef %66) #12, !dbg !366
  store ptr addrspace(271) %47, ptr @gGscCurTask, align 4, !dbg !367
  store i32 %51, ptr %8, align 4, !dbg !368
  %67 = load i32, ptr %5, align 4, !dbg !369
  %68 = or i32 %67, 1, !dbg !370
  store i32 %68, ptr %5, align 4, !dbg !371
  br label %69, !dbg !372

69:                                               ; preds = %65, %41
  %70 = load i32, ptr %4, align 4, !dbg !373
  %71 = icmp eq i32 %70, 0, !dbg !375
  br i1 %71, label %92, label %72, !dbg !376

72:                                               ; preds = %69
  %73 = load i32, ptr %8, align 4, !dbg !377
    #dbg_value(i32 %73, !379, !DIExpression(), !385)
    #dbg_value(i32 %73, !304, !DIExpression(), !387)
  %74 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !389
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !387)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !387)
  %75 = addrspacecast ptr %74 to ptr addrspace(271), !dbg !387
  %76 = icmp eq ptr addrspace(271) %75, null, !dbg !390
  br i1 %76, label %92, label %77, !dbg !391

77:                                               ; preds = %72, %83
  %78 = phi ptr addrspace(271) [ %85, %83 ], [ %75, %72 ]
  %79 = phi ptr [ %84, %83 ], [ %74, %72 ]
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !392
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !392
  %82 = icmp eq i32 %81, %73, !dbg !393
  br i1 %82, label %87, label %83, !dbg !394

83:                                               ; preds = %77
  %84 = tail call ptr @List_GetNext(ptr noundef %79) #11, !dbg !395
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !387)
  %85 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !387
    #dbg_value(ptr addrspace(271) %85, !309, !DIExpression(), !387)
  %86 = icmp eq ptr addrspace(271) %85, null, !dbg !396
  br i1 %86, label %92, label %77, !dbg !397, !llvm.loop !398

87:                                               ; preds = %77
  %88 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !401
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !387)
    #dbg_value(ptr addrspace(271) %88, !384, !DIExpression(), !385)
  %89 = icmp eq ptr addrspace(271) %88, null, !dbg !402
  br i1 %89, label %92, label %90, !dbg !404

90:                                               ; preds = %87
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 44, !dbg !405
  store i32 1, ptr addrspace(271) %91, align 4, !dbg !407
  br label %92, !dbg !408

92:                                               ; preds = %83, %90, %87, %72, %69
  %93 = load i32, ptr %8, align 4, !dbg !409
    #dbg_value(i32 %93, !411, !DIExpression(), !414)
    #dbg_value(i32 %93, !304, !DIExpression(), !416)
  %94 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !418
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !416)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !416)
  %95 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !416
  %96 = icmp eq ptr addrspace(271) %95, null, !dbg !419
  br i1 %96, label %107, label %97, !dbg !420

97:                                               ; preds = %92, %103
  %98 = phi ptr addrspace(271) [ %105, %103 ], [ %95, %92 ]
  %99 = phi ptr [ %104, %103 ], [ %94, %92 ]
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 12, !dbg !421
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !421
  %102 = icmp eq i32 %101, %93, !dbg !422
  br i1 %102, label %107, label %103, !dbg !423

103:                                              ; preds = %97
  %104 = tail call ptr @List_GetNext(ptr noundef %99) #11, !dbg !424
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !416)
  %105 = addrspacecast ptr %104 to ptr addrspace(271), !dbg !416
    #dbg_value(ptr addrspace(271) %105, !309, !DIExpression(), !416)
  %106 = icmp eq ptr addrspace(271) %105, null, !dbg !425
  br i1 %106, label %107, label %97, !dbg !426, !llvm.loop !427

107:                                              ; preds = %97, %103, %92
  %108 = phi ptr [ %94, %92 ], [ %99, %97 ], [ %104, %103 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !416)
  %109 = icmp eq ptr %108, null, !dbg !430
  br i1 %109, label %110, label %215, !dbg !431

110:                                              ; preds = %107
  %111 = load ptr addrspace(271), ptr %3, align 4, !dbg !432
    #dbg_value(ptr addrspace(271) %111, !259, !DIExpression(), !261)
  store i32 0, ptr %5, align 4, !dbg !434
  store i32 0, ptr %7, align 4, !dbg !435
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 4, !dbg !436
  store ptr addrspace(271) %112, ptr %3, align 4, !dbg !437
  br label %210, !dbg !438

113:                                              ; preds = %14
  %114 = lshr i32 %12, 16
    #dbg_value(i32 0, !255, !DIExpression(), !261)
    #dbg_value(i32 %114, !439, !DIExpression(), !447)
  %115 = load ptr addrspace(271), ptr @gGscCommands, align 4, !dbg !449
    #dbg_value(ptr addrspace(271) %115, !444, !DIExpression(), !447)
    #dbg_value(ptr addrspace(271) null, !446, !DIExpression(), !447)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 4, !dbg !450
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !450
  %118 = icmp eq ptr addrspace(271) %117, null, !dbg !451
  br i1 %118, label %131, label %119, !dbg !452

119:                                              ; preds = %113
    #dbg_value(ptr addrspace(271) %115, !444, !DIExpression(), !447)
  %120 = load i32, ptr addrspace(271) %115, align 4, !dbg !453
  %121 = icmp eq i32 %120, %114, !dbg !456
  br i1 %121, label %131, label %122, !dbg !457

122:                                              ; preds = %119, %127
  %123 = phi ptr addrspace(271) [ %128, %127 ], [ %115, %119 ]
    #dbg_value(ptr addrspace(271) %123, !444, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !447)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 12, !dbg !450
  %125 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !450
  %126 = icmp eq ptr addrspace(271) %125, null, !dbg !458
  br i1 %126, label %131, label %127, !dbg !459, !llvm.loop !460

127:                                              ; preds = %122
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 8, !dbg !463
    #dbg_value(ptr addrspace(271) poison, !444, !DIExpression(), !447)
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !453
  %130 = icmp eq i32 %129, %114, !dbg !464
    #dbg_value(ptr addrspace(271) poison, !444, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !447)
  br i1 %130, label %131, label %122, !dbg !465, !llvm.loop !460

131:                                              ; preds = %127, %122, %119, %113
  %132 = phi ptr addrspace(271) [ null, %113 ], [ %117, %119 ], [ %125, %127 ], [ null, %122 ], !dbg !450
    #dbg_value(ptr addrspace(271) %132, !446, !DIExpression(), !447)
    #dbg_value(ptr addrspace(271) %132, !254, !DIExpression(), !261)
  %133 = load i32, ptr %4, align 4, !dbg !466
  %134 = icmp eq i32 %133, 0, !dbg !468
  %135 = load i32, ptr %5, align 4, !dbg !469
  %136 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !470
  br i1 %134, label %140, label %137, !dbg !475

137:                                              ; preds = %131
  %138 = and i32 %135, 2, !dbg !476
  %139 = icmp eq i32 %138, 0, !dbg !479
  br i1 %139, label %143, label %156, !dbg !480

140:                                              ; preds = %131
  %141 = and i32 %135, 1, !dbg !481
  %142 = icmp eq i32 %141, 0, !dbg !483
  br i1 %142, label %143, label %156, !dbg !484

143:                                              ; preds = %140, %137
  %144 = phi i32 [ 4, %137 ], [ 0, %140 ]
  %145 = phi i32 [ 2, %137 ], [ 1, %140 ]
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 24, !dbg !485
  %147 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !485
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !486
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 28, !dbg !487
  store ptr addrspace(271) %148, ptr addrspace(271) %149, align 4, !dbg !488
  %p32fix.1 = addrspacecast ptr addrspace(271) %132 to ptr
  %150 = tail call i32 %p32fix.1(i32 noundef %144, ptr noundef nonnull %6) #11, !dbg !469
  %151 = load i32, ptr %5, align 4, !dbg !469
  %152 = or i32 %151, %145, !dbg !469
  store i32 %152, ptr %5, align 4, !dbg !469
    #dbg_value(i32 %150, !255, !DIExpression(), !261)
  %153 = icmp eq i32 %150, 0, !dbg !489
  br i1 %153, label %154, label %164, !dbg !490

154:                                              ; preds = %143
  %155 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !470
  br label %156, !dbg !490

156:                                              ; preds = %154, %140, %137
  %157 = phi ptr addrspace(271) [ %155, %154 ], [ %136, %140 ], [ %136, %137 ], !dbg !470
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 24, !dbg !491
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !491
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 4, !dbg !492
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 28, !dbg !493
  store ptr addrspace(271) %160, ptr addrspace(271) %161, align 4, !dbg !494
  %p32fix.2 = addrspacecast ptr addrspace(271) %132 to ptr
  %162 = tail call i32 %p32fix.2(i32 noundef 2, ptr noundef nonnull %6) #11, !dbg !495
    #dbg_value(i32 %162, !255, !DIExpression(), !261)
  %163 = icmp eq i32 %162, 0, !dbg !496
    #dbg_value(i32 poison, !255, !DIExpression(), !261)
  br i1 %163, label %212, label %164, !dbg !498

164:                                              ; preds = %143, %156
  %165 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !499
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 24, !dbg !502
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !502
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 4, !dbg !503
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 28, !dbg !504
  store ptr addrspace(271) %168, ptr addrspace(271) %169, align 4, !dbg !505
  %p32fix.3 = addrspacecast ptr addrspace(271) %132 to ptr
  %170 = tail call i32 %p32fix.3(i32 noundef 1, ptr noundef nonnull %6) #11, !dbg !506
  %171 = load ptr addrspace(271), ptr %3, align 4, !dbg !507
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !508
    #dbg_value(ptr %172, !509, !DIExpression(), !518)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 1, !dbg !520
  %174 = load i8, ptr addrspace(271) %173, align 1, !dbg !521
  %175 = zext i8 %174 to i32, !dbg !522
    #dbg_value(i32 %175, !515, !DIExpression(), !518)
  %176 = zext i8 %174 to i64, !dbg !523
  %177 = getelementptr inbounds nuw i32, ptr %172, i64 %176, !dbg !523
  %178 = getelementptr inbounds nuw i8, ptr %177, i64 4, !dbg !524
  %179 = addrspacecast ptr %178 to ptr addrspace(271), !dbg !525
    #dbg_value(ptr addrspace(271) %179, !516, !DIExpression(), !518)
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !526
  %181 = and i32 %180, 8, !dbg !527
  %182 = icmp eq i32 %181, 0, !dbg !528
  br i1 %182, label %204, label %183, !dbg !529

183:                                              ; preds = %164, %197
  %184 = phi i32 [ %201, %197 ], [ %180, %164 ]
  %185 = phi i32 [ %199, %197 ], [ %175, %164 ]
  %186 = phi ptr addrspace(271) [ %200, %197 ], [ %179, %164 ]
    #dbg_value(i32 %185, !515, !DIExpression(), !518)
    #dbg_value(ptr addrspace(271) %186, !516, !DIExpression(), !518)
  %187 = and i32 %184, 15, !dbg !530
  %188 = icmp eq i32 %187, 8, !dbg !533
  br i1 %188, label %189, label %197, !dbg !534

189:                                              ; preds = %183
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 2, !dbg !535
  %191 = load i8, ptr addrspace(271) %190, align 1, !dbg !535
  %192 = zext i8 %191 to i32, !dbg !535
    #dbg_value(i32 poison, !517, !DIExpression(), !518)
  %193 = shl nuw nsw i32 %192, 2, !dbg !537
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 %193, !dbg !538
    #dbg_value(ptr addrspace(271) %194, !516, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !518)
  %195 = add i32 %185, 1, !dbg !539
  %196 = add i32 %195, %192, !dbg !540
    #dbg_value(i32 %196, !515, !DIExpression(), !518)
  br label %197, !dbg !541

197:                                              ; preds = %189, %183
  %198 = phi ptr addrspace(271) [ %194, %189 ], [ %186, %183 ]
  %199 = phi i32 [ %196, %189 ], [ %185, %183 ], !dbg !518
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 4, !dbg !542
    #dbg_value(i32 %199, !515, !DIExpression(), !518)
    #dbg_value(ptr addrspace(271) %200, !516, !DIExpression(), !518)
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !526
  %202 = and i32 %201, 8, !dbg !527
  %203 = icmp eq i32 %202, 0, !dbg !543
  br i1 %203, label %204, label %183, !dbg !544, !llvm.loop !545

204:                                              ; preds = %197, %164
  %205 = phi i32 [ %175, %164 ], [ %199, %197 ], !dbg !518
  %206 = sext i32 %205 to i64, !dbg !548
  %207 = getelementptr inbounds i32, ptr %172, i64 %206, !dbg !548
  %208 = getelementptr inbounds nuw i8, ptr %207, i64 4, !dbg !549
  %209 = addrspacecast ptr %208 to ptr addrspace(271), !dbg !550
    #dbg_value(ptr addrspace(271) %209, !256, !DIExpression(), !261)
  store i32 0, ptr %5, align 4, !dbg !551
  store ptr addrspace(271) %209, ptr %3, align 4, !dbg !552
  store i32 0, ptr %7, align 4, !dbg !553
  br label %210, !dbg !554

210:                                              ; preds = %204, %110, %37
  %211 = phi ptr addrspace(271) [ %40, %37 ], [ %112, %110 ], [ %209, %204 ]
  br label %10, !dbg !267

212:                                              ; preds = %156
    #dbg_value(i32 0, !253, !DIExpression(), !261)
  %213 = load i32, ptr %7, align 4, !dbg !555
  %214 = add nsw i32 %213, 10, !dbg !557
  store i32 %214, ptr %7, align 4, !dbg !558
  br label %215

215:                                              ; preds = %107, %212, %15
    #dbg_value(i32 poison, !253, !DIExpression(), !261)
  store ptr addrspace(271) null, ptr @gGscCurTask, align 4, !dbg !559
  ret void, !dbg !560
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_StepTaskById(i32 noundef %0) local_unnamed_addr #0 !dbg !561 {
    #dbg_value(i32 %0, !563, !DIExpression(), !564)
  %2 = load i32, ptr @gGscActive, align 4, !dbg !565
  %3 = icmp eq i32 %2, 0, !dbg !567
  br i1 %3, label %20, label %4, !dbg !568

4:                                                ; preds = %1
    #dbg_value(i32 %0, !304, !DIExpression(), !569)
  %5 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !572
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !569)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !569)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !569
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !573
  br i1 %7, label %18, label %8, !dbg !574

8:                                                ; preds = %4, %14
  %9 = phi ptr addrspace(271) [ %16, %14 ], [ %6, %4 ]
  %10 = phi ptr [ %15, %14 ], [ %5, %4 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !575
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !575
  %13 = icmp eq i32 %12, %0, !dbg !576
  br i1 %13, label %18, label %14, !dbg !577

14:                                               ; preds = %8
  %15 = tail call ptr @List_GetNext(ptr noundef %10) #11, !dbg !578
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !569)
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !569
    #dbg_value(ptr addrspace(271) %16, !309, !DIExpression(), !569)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !579
  br i1 %17, label %18, label %8, !dbg !580, !llvm.loop !581

18:                                               ; preds = %8, %14, %4
  %19 = phi ptr [ %5, %4 ], [ %15, %14 ], [ %10, %8 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !569)
  tail call void @Gsc_StepTask(ptr noundef %19) #12, !dbg !584
  br label %20, !dbg !585

20:                                               ; preds = %18, %1
  ret void, !dbg !586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Gsc_FindTask(i32 noundef %0) local_unnamed_addr #0 !dbg !305 {
    #dbg_value(i32 %0, !304, !DIExpression(), !587)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !588
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !587)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !587)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !587
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !589
  br i1 %4, label %15, label %5, !dbg !590

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !591
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !591
  %10 = icmp eq i32 %9, %0, !dbg !592
  br i1 %10, label %15, label %11, !dbg !593

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !594
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !587)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !587
    #dbg_value(ptr addrspace(271) %13, !309, !DIExpression(), !587)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !595
  br i1 %14, label %15, label %5, !dbg !596, !llvm.loop !597

15:                                               ; preds = %11, %5, %1
  %16 = phi ptr [ %2, %1 ], [ %7, %5 ], [ %12, %11 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !587)
  ret ptr %16, !dbg !600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_NotifyAll() local_unnamed_addr #0 !dbg !601 {
  %1 = load i32, ptr @gGscActive, align 4, !dbg !605
  %2 = icmp eq i32 %1, 0, !dbg !607
  br i1 %2, label %41, label %3, !dbg !608

3:                                                ; preds = %0
  %4 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !609
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !611
    #dbg_value(ptr addrspace(271) %5, !603, !DIExpression(), !612)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !613
  br i1 %6, label %41, label %7, !dbg !615

7:                                                ; preds = %3, %35
  %8 = phi ptr addrspace(271) [ %38, %35 ], [ %5, %3 ], !dbg !616
    #dbg_value(ptr addrspace(271) %8, !603, !DIExpression(), !612)
  store ptr addrspace(271) %8, ptr @gGscCurTask, align 4, !dbg !617
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !620
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !620
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !622
  %12 = and i32 %11, 15, !dbg !623
  %13 = icmp eq i32 %12, 1, !dbg !624
  br i1 %13, label %14, label %35, !dbg !625

14:                                               ; preds = %7
  %15 = lshr i32 %11, 16, !dbg !625
    #dbg_value(i32 %15, !439, !DIExpression(), !626)
  %16 = load ptr addrspace(271), ptr @gGscCommands, align 4, !dbg !629
    #dbg_value(ptr addrspace(271) %16, !444, !DIExpression(), !626)
    #dbg_value(ptr addrspace(271) null, !446, !DIExpression(), !626)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !630
    #dbg_value(ptr addrspace(271) %16, !444, !DIExpression(), !626)
  %18 = load i32, ptr addrspace(271) %16, align 4, !dbg !631
  %19 = icmp eq i32 %18, %15, !dbg !632
  br i1 %19, label %27, label %20, !dbg !633

20:                                               ; preds = %14, %20
  %21 = phi ptr addrspace(271) [ %22, %20 ], [ %16, %14 ]
    #dbg_value(ptr addrspace(271) %21, !444, !DIExpression(), !626)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !634
    #dbg_value(ptr addrspace(271) %22, !444, !DIExpression(), !626)
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !631
  %24 = icmp eq i32 %23, %15, !dbg !635
    #dbg_value(ptr addrspace(271) %22, !444, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !626)
  br i1 %24, label %25, label %20, !dbg !636

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12
  br label %27, !dbg !636

27:                                               ; preds = %25, %14
  %28 = phi ptr addrspace(271) [ %26, %25 ], [ %17, %14 ]
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !630, !nonnull !637, !noundef !637
    #dbg_value(ptr addrspace(271) %29, !446, !DIExpression(), !626)
    #dbg_value(ptr addrspace(271) %29, !604, !DIExpression(), !612)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !638
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !640
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !641
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !642
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !643
  %p32fix.4 = addrspacecast ptr addrspace(271) %29 to ptr
  %34 = tail call i32 %p32fix.4(i32 noundef 3, ptr noundef %33) #11, !dbg !644
  br label %35, !dbg !645

35:                                               ; preds = %27, %7
  %36 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !646
  %37 = tail call ptr @List_GetNext(ptr noundef %36) #11, !dbg !647
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !648
    #dbg_value(ptr addrspace(271) %38, !603, !DIExpression(), !612)
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !649
  br i1 %39, label %40, label %7, !dbg !650, !llvm.loop !651

40:                                               ; preds = %35
  store ptr addrspace(271) null, ptr @gGscCurTask, align 4, !dbg !654
  br label %41, !dbg !655

41:                                               ; preds = %3, %40, %0
  ret void, !dbg !656
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr addrspace(271) @Gsc_FindHandler(i32 noundef %0) local_unnamed_addr #4 !dbg !440 {
    #dbg_value(i32 %0, !439, !DIExpression(), !657)
  %2 = load ptr addrspace(271), ptr @gGscCommands, align 4, !dbg !658
    #dbg_value(ptr addrspace(271) %2, !444, !DIExpression(), !657)
    #dbg_value(ptr addrspace(271) null, !446, !DIExpression(), !657)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !659
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !659
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !660
  br i1 %5, label %18, label %6, !dbg !661

6:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %2, !444, !DIExpression(), !657)
  %7 = load i32, ptr addrspace(271) %2, align 4, !dbg !662
  %8 = icmp eq i32 %7, %0, !dbg !663
  br i1 %8, label %18, label %9, !dbg !664

9:                                                ; preds = %6, %14
  %10 = phi ptr addrspace(271) [ %15, %14 ], [ %2, %6 ]
    #dbg_value(ptr addrspace(271) %10, !444, !DIExpression(), !657)
    #dbg_value(ptr addrspace(271) %10, !444, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !657)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !659
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !659
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !665
  br i1 %13, label %18, label %14, !dbg !666, !llvm.loop !667

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !670
    #dbg_value(ptr addrspace(271) %15, !444, !DIExpression(), !657)
    #dbg_value(ptr addrspace(271) %15, !444, !DIExpression(), !657)
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !662
  %17 = icmp eq i32 %16, %0, !dbg !671
    #dbg_value(ptr addrspace(271) %15, !444, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !657)
  br i1 %17, label %18, label %9, !dbg !672, !llvm.loop !667

18:                                               ; preds = %14, %9, %6, %1
  %19 = phi ptr addrspace(271) [ null, %1 ], [ %4, %6 ], [ null, %9 ], [ %12, %14 ], !dbg !659
    #dbg_value(ptr addrspace(271) %19, !446, !DIExpression(), !657)
  ret ptr addrspace(271) %19, !dbg !673
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gsc_ResetOperands() local_unnamed_addr #5 !dbg !471 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !674
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !675
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !675
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !676
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !677
  store ptr addrspace(271) %4, ptr addrspace(271) %5, align 4, !dbg !678
  ret void, !dbg !679
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_FreeTask(ptr noundef %0) local_unnamed_addr #0 !dbg !269 {
    #dbg_value(ptr %0, !268, !DIExpression(), !680)
  %2 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskList, ptr noundef %0) #11, !dbg !681
  tail call void @List_PushBack(ptr noundef nonnull @gGscTaskFree, ptr noundef %0) #11, !dbg !682
  ret void, !dbg !683
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_CallAction(i32 noundef %0) local_unnamed_addr #0 !dbg !279 {
    #dbg_value(i32 %0, !278, !DIExpression(), !684)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !685
    #dbg_value(ptr addrspace(271) %2, !283, !DIExpression(), !684)
    #dbg_value(i32 %0, !285, !DIExpression(), !687)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !688
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !688
    #dbg_value(i32 %4, !297, !DIExpression(), !689)
  %5 = and i32 %4, -65536, !dbg !691
    #dbg_value(i32 %5, !287, !DIExpression(), !687)
  %6 = tail call i32 @Gsc_StartAction(i32 noundef %5, i32 noundef %0) #12, !dbg !692
    #dbg_value(i32 %6, !284, !DIExpression(), !684)
    #dbg_value(i32 %6, !304, !DIExpression(), !693)
  %7 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !695
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !693)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !693)
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !693
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !696
  br i1 %9, label %20, label %10, !dbg !697

10:                                               ; preds = %1, %16
  %11 = phi ptr addrspace(271) [ %18, %16 ], [ %8, %1 ]
  %12 = phi ptr [ %17, %16 ], [ %7, %1 ]
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !698
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !698
  %15 = icmp eq i32 %14, %6, !dbg !699
  br i1 %15, label %20, label %16, !dbg !700

16:                                               ; preds = %10
  %17 = tail call ptr @List_GetNext(ptr noundef %12) #11, !dbg !701
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !693)
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !693
    #dbg_value(ptr addrspace(271) %18, !309, !DIExpression(), !693)
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !702
  br i1 %19, label %20, label %10, !dbg !703, !llvm.loop !704

20:                                               ; preds = %10, %16, %1
  %21 = phi ptr [ %7, %1 ], [ %17, %16 ], [ %12, %10 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !693)
  tail call void @Gsc_StepTask(ptr noundef %21) #12, !dbg !707
  store ptr addrspace(271) %2, ptr @gGscCurTask, align 4, !dbg !708
  ret i32 %6, !dbg !709
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_AbortTask(i32 noundef %0) local_unnamed_addr #0 !dbg !380 {
    #dbg_value(i32 %0, !379, !DIExpression(), !710)
    #dbg_value(i32 %0, !304, !DIExpression(), !711)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !713
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !711)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !711)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !711
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !714
  br i1 %4, label %20, label %5, !dbg !715

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !716
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !716
  %10 = icmp eq i32 %9, %0, !dbg !717
  br i1 %10, label %15, label %11, !dbg !718

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !719
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !711)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !711
    #dbg_value(ptr addrspace(271) %13, !309, !DIExpression(), !711)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !720
  br i1 %14, label %20, label %5, !dbg !721, !llvm.loop !722

15:                                               ; preds = %5
  %16 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !725
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !711)
    #dbg_value(ptr addrspace(271) %16, !384, !DIExpression(), !710)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !726
  br i1 %17, label %20, label %18, !dbg !727

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !728
  store i32 1, ptr addrspace(271) %19, align 4, !dbg !729
  br label %20, !dbg !730

20:                                               ; preds = %11, %1, %18, %15
  ret void, !dbg !731
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Gsc_IsTaskAlive(i32 noundef %0) local_unnamed_addr #0 !dbg !412 {
    #dbg_value(i32 %0, !411, !DIExpression(), !732)
    #dbg_value(i32 %0, !304, !DIExpression(), !733)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !735
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !733)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !733)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !733
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !736
  br i1 %4, label %15, label %5, !dbg !737

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !738
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !738
  %10 = icmp eq i32 %9, %0, !dbg !739
  br i1 %10, label %15, label %11, !dbg !740

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !741
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !733)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !733
    #dbg_value(ptr addrspace(271) %13, !309, !DIExpression(), !733)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !742
  br i1 %14, label %15, label %5, !dbg !743, !llvm.loop !744

15:                                               ; preds = %5, %11, %1
  %16 = phi ptr [ %2, %1 ], [ %12, %11 ], [ %7, %5 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !733)
  %17 = icmp ne ptr %16, null, !dbg !747
  %18 = zext i1 %17 to i32, !dbg !748
  ret i32 %18, !dbg !749
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local nonnull ptr @Gsc_NextCommand(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #6 !dbg !510 {
    #dbg_value(ptr %0, !509, !DIExpression(), !750)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !751
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1, !dbg !751
  %4 = load i8, ptr addrspace(271) %3, align 1, !dbg !752
  %5 = zext i8 %4 to i32, !dbg !753
    #dbg_value(i32 %5, !515, !DIExpression(), !750)
  %6 = zext i8 %4 to i64, !dbg !754
  %7 = getelementptr inbounds nuw i32, ptr %0, i64 %6, !dbg !754
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !755
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !756
    #dbg_value(ptr addrspace(271) %9, !516, !DIExpression(), !750)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !757
  %11 = and i32 %10, 8, !dbg !758
  %12 = icmp eq i32 %11, 0, !dbg !759
  br i1 %12, label %34, label %13, !dbg !760

13:                                               ; preds = %1, %27
  %14 = phi i32 [ %31, %27 ], [ %10, %1 ]
  %15 = phi i32 [ %29, %27 ], [ %5, %1 ]
  %16 = phi ptr addrspace(271) [ %30, %27 ], [ %9, %1 ]
    #dbg_value(i32 %15, !515, !DIExpression(), !750)
    #dbg_value(ptr addrspace(271) %16, !516, !DIExpression(), !750)
  %17 = and i32 %14, 15, !dbg !761
  %18 = icmp eq i32 %17, 8, !dbg !762
  br i1 %18, label %19, label %27, !dbg !763

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2, !dbg !764
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !764
  %22 = zext i8 %21 to i32, !dbg !764
    #dbg_value(i32 poison, !517, !DIExpression(), !750)
  %23 = shl nuw nsw i32 %22, 2, !dbg !765
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %23, !dbg !766
    #dbg_value(ptr addrspace(271) %24, !516, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !750)
  %25 = add i32 %15, 1, !dbg !767
  %26 = add i32 %25, %22, !dbg !768
    #dbg_value(i32 %26, !515, !DIExpression(), !750)
  br label %27, !dbg !769

27:                                               ; preds = %13, %19
  %28 = phi ptr addrspace(271) [ %24, %19 ], [ %16, %13 ]
  %29 = phi i32 [ %26, %19 ], [ %15, %13 ], !dbg !750
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !770
    #dbg_value(i32 %29, !515, !DIExpression(), !750)
    #dbg_value(ptr addrspace(271) %30, !516, !DIExpression(), !750)
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !757
  %32 = and i32 %31, 8, !dbg !758
  %33 = icmp eq i32 %32, 0, !dbg !771
  br i1 %33, label %34, label %13, !dbg !772, !llvm.loop !773

34:                                               ; preds = %27, %1
  %35 = phi i32 [ %5, %1 ], [ %29, %27 ], !dbg !750
  %36 = sext i32 %35 to i64, !dbg !776
  %37 = getelementptr inbounds i32, ptr %0, i64 %36, !dbg !776
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 4, !dbg !777
  ret ptr %38, !dbg !778
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_LoadFile(ptr noundef %0) local_unnamed_addr #0 !dbg !779 {
    #dbg_value(ptr %0, !784, !DIExpression(), !789)
    #dbg_value(ptr addrspace(271) %2, !786, !DIExpression(), !789)
    #dbg_value(!DIArgList(i64 poison, i32 poison), !788, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_constu, 2, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !789)
    #dbg_value(i32 0, !787, !DIExpression(), !789)
    #dbg_value(i32 poison, !787, !DIExpression(), !789)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !790
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !791
  %4 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileFree) #11, !dbg !792
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !798
    #dbg_value(ptr addrspace(271) %5, !785, !DIExpression(), !789)
  %6 = load i32, ptr @gGscFileSerial, align 4, !dbg !799
    #dbg_value(i32 %6, !800, !DIExpression(), !803)
  %7 = shl i32 %6, 16, !dbg !805
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !806
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !807
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !808
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !809
  %10 = load i32, ptr @gGscFileSerial, align 4, !dbg !810
  %11 = add nsw i32 %10, 1, !dbg !811
  store i32 %11, ptr @gGscFileSerial, align 4, !dbg !812
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !813
  store ptr addrspace(271) %2, ptr addrspace(271) %12, align 4, !dbg !814
  %13 = load i32, ptr addrspace(271) %3, align 4, !dbg !815
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 %13, !dbg !816
    #dbg_value(ptr addrspace(271) %14, !786, !DIExpression(), !789)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !817
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !818
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !819
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !820
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !820
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %18, !dbg !821
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !822
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !822
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %21, !dbg !823
    #dbg_value(ptr addrspace(271) %22, !786, !DIExpression(), !789)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !824
  store ptr addrspace(271) %22, ptr addrspace(271) %23, align 4, !dbg !825
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !826
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !827
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !827
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 %26, !dbg !828
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !829
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !829
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %29, !dbg !830
    #dbg_value(ptr addrspace(271) %30, !786, !DIExpression(), !789)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !831
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !832
    #dbg_value(ptr %4, !833, !DIExpression(), !838)
  %32 = tail call ptr @List_Remove(ptr noundef nonnull @gGscFileFree, ptr noundef %4) #11, !dbg !840
  tail call void @List_PushBack(ptr noundef nonnull @gGscFileList, ptr noundef %4) #11, !dbg !841
  %33 = load i32, ptr addrspace(271) %8, align 4, !dbg !842
  ret i32 %33, !dbg !843
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Gsc_GetFreeFile() local_unnamed_addr #0 !dbg !793 {
  %1 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileFree) #11, !dbg !844
  ret ptr %1, !dbg !845
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, -65535) i32 @Gsc_MakeFileHandle(i32 noundef %0) local_unnamed_addr #2 !dbg !801 {
    #dbg_value(i32 %0, !800, !DIExpression(), !846)
  %2 = shl i32 %0, 16, !dbg !847
  ret i32 %2, !dbg !848
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_LinkFile(ptr noundef %0) local_unnamed_addr #0 !dbg !834 {
    #dbg_value(ptr %0, !833, !DIExpression(), !849)
  %2 = tail call ptr @List_Remove(ptr noundef nonnull @gGscFileFree, ptr noundef %0) #11, !dbg !850
  tail call void @List_PushBack(ptr noundef nonnull @gGscFileList, ptr noundef %0) #11, !dbg !851
  ret void, !dbg !852
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_UnloadFile(i32 noundef %0) local_unnamed_addr #0 !dbg !853 {
    #dbg_value(i32 %0, !855, !DIExpression(), !857)
    #dbg_value(i32 %0, !858, !DIExpression(), !865)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !867
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !865)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !865)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !865
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !868
  br i1 %4, label %19, label %5, !dbg !869

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !870
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !870
  %10 = icmp eq i32 %9, %0, !dbg !873
  br i1 %10, label %15, label %11, !dbg !874

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !875
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !865)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !865
    #dbg_value(ptr addrspace(271) %13, !863, !DIExpression(), !865)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !876
  br i1 %14, label %19, label %5, !dbg !877, !llvm.loop !878

15:                                               ; preds = %5
  %16 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !881
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !882
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !865)
    #dbg_value(ptr addrspace(271) poison, !856, !DIExpression(), !857)
  br i1 %17, label %19, label %18, !dbg !884

18:                                               ; preds = %15
  tail call void @Gsc_FreeFile(ptr noundef %7) #12, !dbg !885
  br label %19, !dbg !887

19:                                               ; preds = %11, %1, %18, %15
  ret void, !dbg !888
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Gsc_FindFile(i32 noundef %0) local_unnamed_addr #0 !dbg !859 {
    #dbg_value(i32 %0, !858, !DIExpression(), !889)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !890
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !889)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !889)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !889
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !891
  br i1 %4, label %15, label %5, !dbg !892

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !893
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !893
  %10 = icmp eq i32 %9, %0, !dbg !894
  br i1 %10, label %15, label %11, !dbg !895

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !896
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !889)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !889
    #dbg_value(ptr addrspace(271) %13, !863, !DIExpression(), !889)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !897
  br i1 %14, label %15, label %5, !dbg !898, !llvm.loop !899

15:                                               ; preds = %11, %5, %1
  %16 = phi ptr [ %2, %1 ], [ %7, %5 ], [ %12, %11 ]
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !889)
  ret ptr %16, !dbg !902
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_FreeFile(ptr noundef %0) local_unnamed_addr #0 !dbg !903 {
    #dbg_value(ptr %0, !905, !DIExpression(), !908)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !909
    #dbg_value(ptr addrspace(271) poison, !906, !DIExpression(), !908)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !908
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !910
  br i1 %4, label %21, label %5, !dbg !912

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12
  br label %7, !dbg !912

7:                                                ; preds = %5, %18
  %8 = phi ptr addrspace(271) [ %3, %5 ], [ %19, %18 ]
  %9 = phi ptr [ %2, %5 ], [ %10, %18 ]
  %10 = tail call ptr @List_GetNext(ptr noundef %9) #11, !dbg !913
    #dbg_value(ptr addrspace(271) poison, !907, !DIExpression(), !908)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !915
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !915
    #dbg_value(i32 %12, !297, !DIExpression(), !917)
  %13 = and i32 %12, -65536, !dbg !919
  %14 = load i32, ptr %6, align 4, !dbg !920
  %15 = icmp eq i32 %13, %14, !dbg !921
  br i1 %15, label %16, label %18, !dbg !922

16:                                               ; preds = %7
    #dbg_value(ptr %9, !268, !DIExpression(), !923)
  %17 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskList, ptr noundef %9) #11, !dbg !926
  tail call void @List_PushBack(ptr noundef nonnull @gGscTaskFree, ptr noundef %9) #11, !dbg !927
  br label %18, !dbg !928

18:                                               ; preds = %7, %16
    #dbg_value(ptr addrspace(271) poison, !906, !DIExpression(), !908)
  %19 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !908
    #dbg_value(ptr addrspace(271) %19, !906, !DIExpression(), !908)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !929
  br i1 %20, label %21, label %7, !dbg !930, !llvm.loop !931

21:                                               ; preds = %18, %1
  %22 = tail call ptr @List_Remove(ptr noundef nonnull @gGscFileList, ptr noundef %0) #11, !dbg !934
  tail call void @List_PushBack(ptr noundef nonnull @gGscFileFree, ptr noundef %0) #11, !dbg !935
  ret void, !dbg !936
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Gsc_IsFileLoaded(i32 noundef %0) local_unnamed_addr #0 !dbg !937 {
    #dbg_value(i32 %0, !939, !DIExpression(), !940)
    #dbg_value(i32 %0, !858, !DIExpression(), !941)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !943
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !941)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !941)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !941
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !944
  br i1 %4, label %15, label %5, !dbg !945

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !946
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !946
  %10 = icmp eq i32 %9, %0, !dbg !947
  br i1 %10, label %15, label %11, !dbg !948

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !949
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !941)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !941
    #dbg_value(ptr addrspace(271) %13, !863, !DIExpression(), !941)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !950
  br i1 %14, label %15, label %5, !dbg !951, !llvm.loop !952

15:                                               ; preds = %5, %11, %1
  %16 = phi ptr [ %2, %1 ], [ %12, %11 ], [ %7, %5 ]
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !941)
  %17 = icmp ne ptr %16, null, !dbg !955
  %18 = zext i1 %17 to i32, !dbg !956
  ret i32 %18, !dbg !957
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_GetFileCount() local_unnamed_addr #0 !dbg !958 {
  %1 = tail call i32 @List_GetCount(ptr noundef nonnull @gGscFileList) #11, !dbg !961
  ret i32 %1, !dbg !962
}

; Function Attrs: noimplicitfloat
declare !dbg !963 dso_local i32 @List_GetCount(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_GetTaskCount() local_unnamed_addr #0 !dbg !966 {
  %1 = tail call i32 @List_GetCount(ptr noundef nonnull @gGscTaskList) #11, !dbg !967
  ret i32 %1, !dbg !968
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_GetTaskTime(i32 noundef %0) local_unnamed_addr #0 !dbg !969 {
    #dbg_value(i32 %0, !971, !DIExpression(), !974)
    #dbg_value(i32 %0, !304, !DIExpression(), !975)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !977
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !975)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !975)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !975
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !978
  br i1 %4, label %21, label %5, !dbg !979

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !980
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !980
  %10 = icmp eq i32 %9, %0, !dbg !981
  br i1 %10, label %15, label %11, !dbg !982

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !983
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !975)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !975
    #dbg_value(ptr addrspace(271) %13, !309, !DIExpression(), !975)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !984
  br i1 %14, label %21, label %5, !dbg !985, !llvm.loop !986

15:                                               ; preds = %5
  %16 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !989
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !975)
    #dbg_value(ptr addrspace(271) %16, !972, !DIExpression(), !974)
    #dbg_value(i32 0, !973, !DIExpression(), !974)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !990
  br i1 %17, label %21, label %18, !dbg !992

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 36, !dbg !993
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !995
    #dbg_value(i32 %20, !973, !DIExpression(), !974)
  br label %21, !dbg !996

21:                                               ; preds = %11, %1, %18, %15
  %22 = phi i32 [ %20, %18 ], [ 0, %15 ], [ 0, %1 ], [ 0, %11 ], !dbg !974
    #dbg_value(i32 %22, !973, !DIExpression(), !974)
  ret i32 %22, !dbg !997
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_StartMain(i32 noundef %0) local_unnamed_addr #0 !dbg !998 {
    #dbg_value(i32 %0, !1000, !DIExpression(), !1001)
  %2 = tail call i32 @Gsc_StartAction(i32 noundef %0, i32 noundef -1) #12, !dbg !1002
  ret i32 %2, !dbg !1003
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_StartAction(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1004 {
    #dbg_value(i32 %0, !1008, !DIExpression(), !1012)
    #dbg_value(i32 %1, !1009, !DIExpression(), !1012)
    #dbg_value(i32 %0, !858, !DIExpression(), !1013)
  %3 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !1015
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1013)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !1013)
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1013
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1016
  br i1 %5, label %18, label %6, !dbg !1017

6:                                                ; preds = %2, %14
  %7 = phi ptr addrspace(271) [ %16, %14 ], [ %4, %2 ]
  %8 = phi ptr [ %15, %14 ], [ %3, %2 ]
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1018
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1018
  %11 = icmp eq i32 %10, %0, !dbg !1019
  br i1 %11, label %12, label %14, !dbg !1020

12:                                               ; preds = %6
  %13 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1021
  br label %18, !dbg !1020

14:                                               ; preds = %6
  %15 = tail call ptr @List_GetNext(ptr noundef %8) #11, !dbg !1022
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1013)
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1013
    #dbg_value(ptr addrspace(271) %16, !863, !DIExpression(), !1013)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1023
  br i1 %17, label %18, label %6, !dbg !1024, !llvm.loop !1025

18:                                               ; preds = %14, %12, %2
  %19 = phi ptr addrspace(271) [ null, %2 ], [ %13, %12 ], [ null, %14 ], !dbg !1021
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !1013)
    #dbg_value(ptr addrspace(271) %19, !1010, !DIExpression(), !1012)
  %20 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskFree) #11, !dbg !1028
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !1031
    #dbg_value(ptr addrspace(271) %21, !1011, !DIExpression(), !1012)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !1032
  store i32 %1, ptr addrspace(271) %22, align 4, !dbg !1033
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1034
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1034
    #dbg_value(i32 %0, !1035, !DIExpression(), !1039)
    #dbg_value(i32 %24, !1038, !DIExpression(), !1039)
  %25 = and i32 %24, 65535, !dbg !1041
  %26 = or i32 %25, %0, !dbg !1042
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !1043
  store i32 %26, ptr addrspace(271) %27, align 4, !dbg !1044
  %28 = load i32, ptr addrspace(271) %23, align 4, !dbg !1045
  %29 = add nsw i32 %28, 1, !dbg !1046
  store i32 %29, ptr addrspace(271) %23, align 4, !dbg !1047
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !1048
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !1049
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !1050
  store ptr addrspace(271) %31, ptr addrspace(271) %32, align 4, !dbg !1051
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !1052
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1052
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1053
    #dbg_value(ptr %35, !1054, !DIExpression(), !1063)
    #dbg_value(i32 %1, !1059, !DIExpression(), !1063)
    #dbg_value(i32 1, !1060, !DIExpression(), !1063)
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 4, !dbg !1065
  %37 = load i32, ptr %36, align 4, !dbg !1065
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 %37, !dbg !1066
    #dbg_value(ptr addrspace(271) %38, !1061, !DIExpression(), !1063)
    #dbg_value(ptr addrspace(271) null, !1062, !DIExpression(), !1063)
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1067
  %40 = icmp eq i32 %39, 1128354631, !dbg !1068
  br i1 %40, label %41, label %60, !dbg !1069

41:                                               ; preds = %18, %50
  %42 = phi ptr addrspace(271) [ %57, %50 ], [ %38, %18 ]
    #dbg_value(ptr addrspace(271) %42, !1061, !DIExpression(), !1063)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !1070
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1070
  %45 = icmp eq i32 %44, %1, !dbg !1073
  br i1 %45, label %46, label %50, !dbg !1074

46:                                               ; preds = %41
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !1075
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1075
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 %48, !dbg !1077
    #dbg_value(ptr addrspace(271) %49, !1062, !DIExpression(), !1063)
  br label %60, !dbg !1078

50:                                               ; preds = %41
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !1079
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !1080
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1080
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 %53, !dbg !1081
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !1082
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1082
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 %56, !dbg !1083
    #dbg_value(ptr addrspace(271) %57, !1061, !DIExpression(), !1063)
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1067
  %59 = icmp eq i32 %58, 1128354631, !dbg !1084
  br i1 %59, label %41, label %60, !dbg !1085, !llvm.loop !1086

60:                                               ; preds = %50, %18, %46
  %61 = phi ptr addrspace(271) [ %49, %46 ], [ null, %18 ], [ null, %50 ], !dbg !1063
    #dbg_value(ptr addrspace(271) %61, !1062, !DIExpression(), !1063)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !1089
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !1090
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 28, !dbg !1091
  store ptr addrspace(271) null, ptr addrspace(271) %63, align 4, !dbg !1092
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !1093
  store i32 0, ptr addrspace(271) %64, align 4, !dbg !1094
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 36, !dbg !1095
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !1096
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 40, !dbg !1097
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !1098
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !1099
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !1100
    #dbg_value(ptr %20, !1101, !DIExpression(), !1104)
  %68 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskFree, ptr noundef %20) #11, !dbg !1106
  tail call void @List_PushFront(ptr noundef nonnull @gGscTaskList, ptr noundef %20) #11, !dbg !1107
  %69 = load i32, ptr addrspace(271) %27, align 4, !dbg !1108
  ret i32 %69, !dbg !1109
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_RunAction(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1110 {
    #dbg_value(i32 %0, !1114, !DIExpression(), !1117)
    #dbg_value(i32 %1, !1115, !DIExpression(), !1117)
  %3 = tail call i32 @Gsc_StartAction(i32 noundef %0, i32 noundef %1) #12, !dbg !1118
    #dbg_value(i32 %3, !1116, !DIExpression(), !1117)
  br label %4, !dbg !1119

4:                                                ; preds = %24, %2
    #dbg_value(i32 %3, !411, !DIExpression(), !1120)
    #dbg_value(i32 %3, !304, !DIExpression(), !1122)
  %5 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !1124
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1122)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !1122)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1122
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1125
  br i1 %7, label %18, label %8, !dbg !1126

8:                                                ; preds = %4, %14
  %9 = phi ptr addrspace(271) [ %16, %14 ], [ %6, %4 ]
  %10 = phi ptr [ %15, %14 ], [ %5, %4 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1127
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1127
  %13 = icmp eq i32 %12, %3, !dbg !1128
  br i1 %13, label %18, label %14, !dbg !1129

14:                                               ; preds = %8
  %15 = tail call ptr @List_GetNext(ptr noundef %10) #11, !dbg !1130
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1122)
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1122
    #dbg_value(ptr addrspace(271) %16, !309, !DIExpression(), !1122)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1131
  br i1 %17, label %18, label %8, !dbg !1132, !llvm.loop !1133

18:                                               ; preds = %8, %14, %4
  %19 = phi ptr [ %5, %4 ], [ %10, %8 ], [ %15, %14 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !1122)
  %20 = icmp eq ptr %19, null, !dbg !1136
  br i1 %20, label %41, label %21, !dbg !1137

21:                                               ; preds = %18
    #dbg_value(i32 %3, !563, !DIExpression(), !1138)
  %22 = load i32, ptr @gGscActive, align 4, !dbg !1141
  %23 = icmp eq i32 %22, 0, !dbg !1142
  br i1 %23, label %24, label %25, !dbg !1143

24:                                               ; preds = %21, %39
  br label %4, !dbg !1124

25:                                               ; preds = %21
    #dbg_value(i32 %3, !304, !DIExpression(), !1144)
  %26 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !1146
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1144)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !1144)
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !1144
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1147
  br i1 %28, label %39, label %29, !dbg !1148

29:                                               ; preds = %25, %35
  %30 = phi ptr addrspace(271) [ %37, %35 ], [ %27, %25 ]
  %31 = phi ptr [ %36, %35 ], [ %26, %25 ]
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !1149
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1149
  %34 = icmp eq i32 %33, %3, !dbg !1150
  br i1 %34, label %39, label %35, !dbg !1151

35:                                               ; preds = %29
  %36 = tail call ptr @List_GetNext(ptr noundef %31) #11, !dbg !1152
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1144)
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !1144
    #dbg_value(ptr addrspace(271) %37, !309, !DIExpression(), !1144)
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !1153
  br i1 %38, label %39, label %29, !dbg !1154, !llvm.loop !1155

39:                                               ; preds = %35, %29, %25
  %40 = phi ptr [ %26, %25 ], [ %31, %29 ], [ %36, %35 ]
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !1144)
  tail call void @Gsc_StepTask(ptr noundef %40) #12, !dbg !1158
  br label %24, !dbg !1159

41:                                               ; preds = %18
  ret void, !dbg !1160
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Gsc_GetFreeTask() local_unnamed_addr #0 !dbg !1029 {
  %1 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskFree) #11, !dbg !1161
  ret ptr %1, !dbg !1162
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Gsc_MakeTaskId(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1036 {
    #dbg_value(i32 %0, !1035, !DIExpression(), !1163)
    #dbg_value(i32 %1, !1038, !DIExpression(), !1163)
  %3 = and i32 %1, 65535, !dbg !1164
  %4 = or i32 %3, %0, !dbg !1165
  ret i32 %4, !dbg !1166
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local ptr @Gsc_FindAction(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !1055 {
    #dbg_value(ptr %0, !1054, !DIExpression(), !1167)
    #dbg_value(i32 %1, !1059, !DIExpression(), !1167)
    #dbg_value(i32 %2, !1060, !DIExpression(), !1167)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1168
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1169
  %6 = load i32, ptr %5, align 4, !dbg !1169
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %6, !dbg !1170
    #dbg_value(ptr addrspace(271) %7, !1061, !DIExpression(), !1167)
    #dbg_value(ptr addrspace(271) null, !1062, !DIExpression(), !1167)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1171
  %9 = icmp eq i32 %8, 1128354631, !dbg !1172
  br i1 %9, label %10, label %29, !dbg !1173

10:                                               ; preds = %3, %19
  %11 = phi ptr addrspace(271) [ %26, %19 ], [ %7, %3 ]
    #dbg_value(ptr addrspace(271) %11, !1061, !DIExpression(), !1167)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !1174
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1174
  %14 = icmp eq i32 %13, %1, !dbg !1175
  br i1 %14, label %15, label %19, !dbg !1176

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1177
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1177
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %17, !dbg !1178
    #dbg_value(ptr addrspace(271) %18, !1062, !DIExpression(), !1167)
  br label %29, !dbg !1179

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1180
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1181
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1181
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %22, !dbg !1182
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1183
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1183
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 %25, !dbg !1184
    #dbg_value(ptr addrspace(271) %26, !1061, !DIExpression(), !1167)
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1171
  %28 = icmp eq i32 %27, 1128354631, !dbg !1185
  br i1 %28, label %10, label %29, !dbg !1186, !llvm.loop !1187

29:                                               ; preds = %19, %3, %15
  %30 = phi ptr addrspace(271) [ %18, %15 ], [ null, %3 ], [ null, %19 ], !dbg !1167
    #dbg_value(ptr addrspace(271) %30, !1062, !DIExpression(), !1167)
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1190
  ret ptr %31, !dbg !1191
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_LinkTask(ptr noundef %0) local_unnamed_addr #0 !dbg !1102 {
    #dbg_value(ptr %0, !1101, !DIExpression(), !1192)
  %2 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskFree, ptr noundef %0) #11, !dbg !1193
  tail call void @List_PushFront(ptr noundef nonnull @gGscTaskList, ptr noundef %0) #11, !dbg !1194
  ret void, !dbg !1195
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_KillTask(i32 noundef %0) local_unnamed_addr #0 !dbg !1196 {
    #dbg_value(i32 %0, !1198, !DIExpression(), !1200)
    #dbg_value(i32 %0, !304, !DIExpression(), !1201)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !1203
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1201)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !1201)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1201
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1204
  br i1 %4, label %20, label %5, !dbg !1205

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1206
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1206
  %10 = icmp eq i32 %9, %0, !dbg !1207
  br i1 %10, label %15, label %11, !dbg !1208

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !1209
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1201)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1201
    #dbg_value(ptr addrspace(271) %13, !309, !DIExpression(), !1201)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1210
  br i1 %14, label %20, label %5, !dbg !1211, !llvm.loop !1212

15:                                               ; preds = %5
  %16 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1215
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1216
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !1201)
    #dbg_value(ptr addrspace(271) poison, !1199, !DIExpression(), !1200)
  br i1 %17, label %20, label %18, !dbg !1218

18:                                               ; preds = %15
    #dbg_value(ptr %7, !268, !DIExpression(), !1219)
  %19 = tail call ptr @List_Remove(ptr noundef nonnull @gGscTaskList, ptr noundef %7) #11, !dbg !1222
  tail call void @List_PushBack(ptr noundef nonnull @gGscTaskFree, ptr noundef %7) #11, !dbg !1223
  br label %20, !dbg !1224

20:                                               ; preds = %11, %1, %18, %15
  ret void, !dbg !1225
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Gsc_HasAction(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1226 {
    #dbg_value(i32 %0, !1228, !DIExpression(), !1233)
    #dbg_value(i32 %1, !1229, !DIExpression(), !1233)
    #dbg_value(i32 %1, !1230, !DIExpression(), !1234)
    #dbg_value(i32 %0, !858, !DIExpression(), !1235)
  %3 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !1237
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1235)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !1235)
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1235
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1238
  br i1 %5, label %16, label %6, !dbg !1239

6:                                                ; preds = %2, %12
  %7 = phi ptr addrspace(271) [ %14, %12 ], [ %4, %2 ]
  %8 = phi ptr [ %13, %12 ], [ %3, %2 ]
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1240
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1240
  %11 = icmp eq i32 %10, %0, !dbg !1241
  br i1 %11, label %16, label %12, !dbg !1242

12:                                               ; preds = %6
  %13 = tail call ptr @List_GetNext(ptr noundef %8) #11, !dbg !1243
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1235)
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1235
    #dbg_value(ptr addrspace(271) %14, !863, !DIExpression(), !1235)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1244
  br i1 %15, label %16, label %6, !dbg !1245, !llvm.loop !1246

16:                                               ; preds = %6, %12, %2
  %17 = phi ptr [ %3, %2 ], [ %13, %12 ], [ %8, %6 ]
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !1235)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 28, !dbg !1249
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !1250
    #dbg_value(ptr addrspace(271) %19, !1232, !DIExpression(), !1234)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1251
    #dbg_value(ptr %20, !1054, !DIExpression(), !1252)
    #dbg_value(i32 %1, !1059, !DIExpression(), !1252)
    #dbg_value(i32 0, !1060, !DIExpression(), !1252)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !1254
  %22 = load i32, ptr %21, align 4, !dbg !1254
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %22, !dbg !1255
    #dbg_value(ptr addrspace(271) %23, !1061, !DIExpression(), !1252)
    #dbg_value(ptr addrspace(271) null, !1062, !DIExpression(), !1252)
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1256
  %25 = icmp eq i32 %24, 1128354631, !dbg !1257
  br i1 %25, label %26, label %45, !dbg !1258

26:                                               ; preds = %16, %35
  %27 = phi ptr addrspace(271) [ %42, %35 ], [ %23, %16 ]
    #dbg_value(ptr addrspace(271) %27, !1061, !DIExpression(), !1252)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !1259
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1259
  %30 = icmp eq i32 %29, %1, !dbg !1260
  br i1 %30, label %31, label %35, !dbg !1261

31:                                               ; preds = %26
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1262
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1262
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 %33, !dbg !1263
    #dbg_value(ptr addrspace(271) %34, !1062, !DIExpression(), !1252)
  br label %45, !dbg !1264

35:                                               ; preds = %26
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !1265
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1266
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1266
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 %38, !dbg !1267
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !1268
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1268
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 %41, !dbg !1269
    #dbg_value(ptr addrspace(271) %42, !1061, !DIExpression(), !1252)
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1256
  %44 = icmp eq i32 %43, 1128354631, !dbg !1270
  br i1 %44, label %26, label %45, !dbg !1271, !llvm.loop !1272

45:                                               ; preds = %35, %16, %31
  %46 = phi ptr addrspace(271) [ %34, %31 ], [ null, %16 ], [ null, %35 ], !dbg !1252
    #dbg_value(ptr addrspace(271) %46, !1062, !DIExpression(), !1252)
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1275
  %48 = icmp ne ptr %47, null, !dbg !1276
  %49 = zext i1 %48 to i32, !dbg !1277
  ret i32 %49, !dbg !1278
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Gsc_GetCurrentTask() local_unnamed_addr #7 !dbg !291 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1279
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1280
  ret ptr %2, !dbg !1281
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, -65535) i32 @Gsc_GetFileHandle(i32 noundef %0) local_unnamed_addr #2 !dbg !298 {
    #dbg_value(i32 %0, !297, !DIExpression(), !1282)
  %2 = and i32 %0, -65536, !dbg !1283
  ret i32 %2, !dbg !1284
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Gsc_GetCurrentTime() local_unnamed_addr #0 !dbg !1285 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1286
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1288
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1289
  %4 = load i32, ptr %3, align 4, !dbg !1289
    #dbg_value(i32 %4, !971, !DIExpression(), !1290)
    #dbg_value(i32 %4, !304, !DIExpression(), !1292)
  %5 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscTaskList) #11, !dbg !1294
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1292)
    #dbg_value(ptr addrspace(271) null, !310, !DIExpression(), !1292)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1292
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1295
  br i1 %7, label %24, label %8, !dbg !1296

8:                                                ; preds = %0, %14
  %9 = phi ptr addrspace(271) [ %16, %14 ], [ %6, %0 ]
  %10 = phi ptr [ %15, %14 ], [ %5, %0 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1297
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1297
  %13 = icmp eq i32 %12, %4, !dbg !1298
  br i1 %13, label %18, label %14, !dbg !1299

14:                                               ; preds = %8
  %15 = tail call ptr @List_GetNext(ptr noundef %10) #11, !dbg !1300
    #dbg_value(ptr addrspace(271) poison, !309, !DIExpression(), !1292)
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1292
    #dbg_value(ptr addrspace(271) %16, !309, !DIExpression(), !1292)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1301
  br i1 %17, label %24, label %8, !dbg !1302, !llvm.loop !1303

18:                                               ; preds = %8
  %19 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1306
    #dbg_value(ptr addrspace(271) poison, !310, !DIExpression(), !1292)
    #dbg_value(ptr addrspace(271) %19, !972, !DIExpression(), !1290)
    #dbg_value(i32 0, !973, !DIExpression(), !1290)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1307
  br i1 %20, label %24, label %21, !dbg !1308

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !1309
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1310
    #dbg_value(i32 %23, !973, !DIExpression(), !1290)
  br label %24, !dbg !1311

24:                                               ; preds = %14, %0, %18, %21
  %25 = phi i32 [ %23, %21 ], [ 0, %18 ], [ 0, %0 ], [ 0, %14 ], !dbg !1290
    #dbg_value(i32 %25, !973, !DIExpression(), !1290)
  ret i32 %25, !dbg !1312
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Gsc_IsCurrentBegun() local_unnamed_addr #8 !dbg !1313 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1314
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1316
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1317
  %4 = load i32, ptr %3, align 4, !dbg !1317
  %5 = and i32 %4, 1, !dbg !1318
  ret i32 %5, !dbg !1319
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Gsc_DumpFile(i32 noundef %0) local_unnamed_addr #0 !dbg !1320 {
    #dbg_value(i32 %0, !1322, !DIExpression(), !1323)
    #dbg_value(i32 %0, !858, !DIExpression(), !1324)
  %2 = tail call ptr @List_GetHead(ptr noundef nonnull @gGscFileList) #11, !dbg !1326
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1324)
    #dbg_value(ptr addrspace(271) null, !864, !DIExpression(), !1324)
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1324
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1327
  br i1 %4, label %15, label %5, !dbg !1328

5:                                                ; preds = %1, %11
  %6 = phi ptr addrspace(271) [ %13, %11 ], [ %3, %1 ]
  %7 = phi ptr [ %12, %11 ], [ %2, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1329
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1329
  %10 = icmp eq i32 %9, %0, !dbg !1330
  br i1 %10, label %15, label %11, !dbg !1331

11:                                               ; preds = %5
  %12 = tail call ptr @List_GetNext(ptr noundef %7) #11, !dbg !1332
    #dbg_value(ptr addrspace(271) poison, !863, !DIExpression(), !1324)
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1324
    #dbg_value(ptr addrspace(271) %13, !863, !DIExpression(), !1324)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1333
  br i1 %14, label %15, label %5, !dbg !1334, !llvm.loop !1335

15:                                               ; preds = %5, %11, %1
  %16 = phi ptr [ %2, %1 ], [ %12, %11 ], [ %7, %5 ]
    #dbg_value(ptr addrspace(271) poison, !864, !DIExpression(), !1324)
    #dbg_value(ptr %16, !1338, !DIExpression(), !1344)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 28, !dbg !1346
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !1346
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1347
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1347
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 %20, !dbg !1348
    #dbg_value(ptr addrspace(271) %21, !1341, !DIExpression(), !1344)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1342, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1344)
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1349
  %23 = icmp eq i32 %22, 1128354631, !dbg !1350
  br i1 %23, label %24, label %90, !dbg !1351

24:                                               ; preds = %15, %82
  %25 = phi ptr addrspace(271) [ %87, %82 ], [ %21, %15 ]
    #dbg_value(ptr addrspace(271) %25, !1341, !DIExpression(), !1344)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1352
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1352
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 %27, !dbg !1354
    #dbg_value(ptr addrspace(271) %28, !1343, !DIExpression(), !1344)
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1355
  %30 = and i32 %29, 15, !dbg !1356
  %31 = icmp eq i32 %30, 0, !dbg !1357
  br i1 %31, label %82, label %32, !dbg !1358

32:                                               ; preds = %24, %73
  %33 = phi ptr addrspace(271) [ %78, %73 ], [ %28, %24 ]
    #dbg_value(ptr addrspace(271) %33, !1343, !DIExpression(), !1344)
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1359
    #dbg_value(ptr %34, !1361, !DIExpression(), !1373)
    #dbg_value(ptr poison, !1366, !DIExpression(), !1373)
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1375, ptr poison, !DIExpression(), !1373)
  br label %35, !dbg !1376

35:                                               ; preds = %35, %32
  %36 = phi ptr [ %34, %32 ], [ %37, %35 ]
    #dbg_value(ptr %36, !1361, !DIExpression(), !1373)
    #dbg_value(i32 poison, !1372, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1373)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !1377
    #dbg_value(ptr %37, !1361, !DIExpression(), !1373)
  %38 = load i32, ptr %37, align 4, !dbg !1379
  %39 = and i32 %38, 8, !dbg !1380
  %40 = icmp eq i32 %39, 0, !dbg !1381
  br i1 %40, label %41, label %35, !dbg !1382, !llvm.loop !1383

41:                                               ; preds = %35
    #dbg_value(ptr %34, !509, !DIExpression(), !1385)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1, !dbg !1387
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !1388
  %44 = zext i8 %43 to i32, !dbg !1389
    #dbg_value(i32 %44, !515, !DIExpression(), !1385)
  %45 = zext i8 %43 to i64, !dbg !1390
  %46 = getelementptr inbounds nuw i32, ptr %34, i64 %45, !dbg !1390
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !1391
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !1392
    #dbg_value(ptr addrspace(271) %48, !516, !DIExpression(), !1385)
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1393
  %50 = and i32 %49, 8, !dbg !1394
  %51 = icmp eq i32 %50, 0, !dbg !1395
  br i1 %51, label %73, label %52, !dbg !1396

52:                                               ; preds = %41, %66
  %53 = phi i32 [ %70, %66 ], [ %49, %41 ]
  %54 = phi i32 [ %68, %66 ], [ %44, %41 ]
  %55 = phi ptr addrspace(271) [ %69, %66 ], [ %48, %41 ]
    #dbg_value(i32 %54, !515, !DIExpression(), !1385)
    #dbg_value(ptr addrspace(271) %55, !516, !DIExpression(), !1385)
  %56 = and i32 %53, 15, !dbg !1397
  %57 = icmp eq i32 %56, 8, !dbg !1398
  br i1 %57, label %58, label %66, !dbg !1399

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 2, !dbg !1400
  %60 = load i8, ptr addrspace(271) %59, align 1, !dbg !1400
  %61 = zext i8 %60 to i32, !dbg !1400
    #dbg_value(i32 poison, !517, !DIExpression(), !1385)
  %62 = shl nuw nsw i32 %61, 2, !dbg !1401
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 %62, !dbg !1402
    #dbg_value(ptr addrspace(271) %63, !516, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1385)
  %64 = add i32 %54, 1, !dbg !1403
  %65 = add i32 %64, %61, !dbg !1404
    #dbg_value(i32 %65, !515, !DIExpression(), !1385)
  br label %66, !dbg !1405

66:                                               ; preds = %58, %52
  %67 = phi ptr addrspace(271) [ %63, %58 ], [ %55, %52 ]
  %68 = phi i32 [ %65, %58 ], [ %54, %52 ], !dbg !1385
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !1406
    #dbg_value(i32 %68, !515, !DIExpression(), !1385)
    #dbg_value(ptr addrspace(271) %69, !516, !DIExpression(), !1385)
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1393
  %71 = and i32 %70, 8, !dbg !1394
  %72 = icmp eq i32 %71, 0, !dbg !1407
  br i1 %72, label %73, label %52, !dbg !1408, !llvm.loop !1409

73:                                               ; preds = %66, %41
  %74 = phi i32 [ %44, %41 ], [ %68, %66 ], !dbg !1385
  %75 = sext i32 %74 to i64, !dbg !1412
  %76 = getelementptr inbounds i32, ptr %34, i64 %75, !dbg !1412
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 4, !dbg !1413
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !1414
    #dbg_value(ptr addrspace(271) %78, !1343, !DIExpression(), !1344)
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1355
  %80 = and i32 %79, 15, !dbg !1356
  %81 = icmp eq i32 %80, 0, !dbg !1415
  br i1 %81, label %82, label %32, !dbg !1416, !llvm.loop !1417

82:                                               ; preds = %73, %24
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !1420
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 %27, !dbg !1421
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !1422
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1422
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 %86, !dbg !1423
    #dbg_value(ptr addrspace(271) %87, !1341, !DIExpression(), !1344)
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !1349
  %89 = icmp eq i32 %88, 1128354631, !dbg !1424
  br i1 %89, label %24, label %90, !dbg !1425, !llvm.loop !1426

90:                                               ; preds = %82, %15
  ret void, !dbg !1429
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gsc_DumpFileNode(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1339 {
    #dbg_value(ptr %0, !1338, !DIExpression(), !1430)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1431
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1431
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1432
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1432
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %5, !dbg !1433
    #dbg_value(ptr addrspace(271) %6, !1341, !DIExpression(), !1430)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1342, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1430)
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1434
  %8 = icmp eq i32 %7, 1128354631, !dbg !1435
  br i1 %8, label %9, label %75, !dbg !1436

9:                                                ; preds = %1, %67
  %10 = phi ptr addrspace(271) [ %72, %67 ], [ %6, %1 ]
    #dbg_value(ptr addrspace(271) %10, !1341, !DIExpression(), !1430)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1437
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1437
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !1438
    #dbg_value(ptr addrspace(271) %13, !1343, !DIExpression(), !1430)
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1439
  %15 = and i32 %14, 15, !dbg !1440
  %16 = icmp eq i32 %15, 0, !dbg !1441
  br i1 %16, label %67, label %17, !dbg !1442

17:                                               ; preds = %9, %58
  %18 = phi ptr addrspace(271) [ %63, %58 ], [ %13, %9 ]
    #dbg_value(ptr addrspace(271) %18, !1343, !DIExpression(), !1430)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1443
    #dbg_value(ptr %19, !1361, !DIExpression(), !1444)
    #dbg_value(ptr poison, !1366, !DIExpression(), !1444)
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1446, ptr poison, !DIExpression(), !1444)
  br label %20, !dbg !1447

20:                                               ; preds = %20, %17
  %21 = phi ptr [ %19, %17 ], [ %22, %20 ]
    #dbg_value(ptr %21, !1361, !DIExpression(), !1444)
    #dbg_value(i32 poison, !1372, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1444)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !1448
    #dbg_value(ptr %22, !1361, !DIExpression(), !1444)
  %23 = load i32, ptr %22, align 4, !dbg !1449
  %24 = and i32 %23, 8, !dbg !1450
  %25 = icmp eq i32 %24, 0, !dbg !1451
  br i1 %25, label %26, label %20, !dbg !1452, !llvm.loop !1453

26:                                               ; preds = %20
    #dbg_value(ptr %19, !509, !DIExpression(), !1455)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1, !dbg !1457
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1458
  %29 = zext i8 %28 to i32, !dbg !1459
    #dbg_value(i32 %29, !515, !DIExpression(), !1455)
  %30 = zext i8 %28 to i64, !dbg !1460
  %31 = getelementptr inbounds nuw i32, ptr %19, i64 %30, !dbg !1460
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 4, !dbg !1461
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1462
    #dbg_value(ptr addrspace(271) %33, !516, !DIExpression(), !1455)
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1463
  %35 = and i32 %34, 8, !dbg !1464
  %36 = icmp eq i32 %35, 0, !dbg !1465
  br i1 %36, label %58, label %37, !dbg !1466

37:                                               ; preds = %26, %51
  %38 = phi i32 [ %55, %51 ], [ %34, %26 ]
  %39 = phi i32 [ %53, %51 ], [ %29, %26 ]
  %40 = phi ptr addrspace(271) [ %54, %51 ], [ %33, %26 ]
    #dbg_value(i32 %39, !515, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) %40, !516, !DIExpression(), !1455)
  %41 = and i32 %38, 15, !dbg !1467
  %42 = icmp eq i32 %41, 8, !dbg !1468
  br i1 %42, label %43, label %51, !dbg !1469

43:                                               ; preds = %37
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 2, !dbg !1470
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !1470
  %46 = zext i8 %45 to i32, !dbg !1470
    #dbg_value(i32 poison, !517, !DIExpression(), !1455)
  %47 = shl nuw nsw i32 %46, 2, !dbg !1471
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 %47, !dbg !1472
    #dbg_value(ptr addrspace(271) %48, !516, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1455)
  %49 = add i32 %39, 1, !dbg !1473
  %50 = add i32 %49, %46, !dbg !1474
    #dbg_value(i32 %50, !515, !DIExpression(), !1455)
  br label %51, !dbg !1475

51:                                               ; preds = %43, %37
  %52 = phi ptr addrspace(271) [ %48, %43 ], [ %40, %37 ]
  %53 = phi i32 [ %50, %43 ], [ %39, %37 ], !dbg !1455
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !1476
    #dbg_value(i32 %53, !515, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) %54, !516, !DIExpression(), !1455)
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1463
  %56 = and i32 %55, 8, !dbg !1464
  %57 = icmp eq i32 %56, 0, !dbg !1477
  br i1 %57, label %58, label %37, !dbg !1478, !llvm.loop !1479

58:                                               ; preds = %51, %26
  %59 = phi i32 [ %29, %26 ], [ %53, %51 ], !dbg !1455
  %60 = sext i32 %59 to i64, !dbg !1482
  %61 = getelementptr inbounds i32, ptr %19, i64 %60, !dbg !1482
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 4, !dbg !1483
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !1484
    #dbg_value(ptr addrspace(271) %63, !1343, !DIExpression(), !1430)
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1439
  %65 = and i32 %64, 15, !dbg !1440
  %66 = icmp eq i32 %65, 0, !dbg !1485
  br i1 %66, label %67, label %17, !dbg !1486, !llvm.loop !1487

67:                                               ; preds = %58, %9
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1490
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 %12, !dbg !1491
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !1492
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1492
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 %71, !dbg !1493
    #dbg_value(ptr addrspace(271) %72, !1341, !DIExpression(), !1430)
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1434
  %74 = icmp eq i32 %73, 1128354631, !dbg !1494
  br i1 %74, label %9, label %75, !dbg !1495, !llvm.loop !1496

75:                                               ; preds = %67, %1
  ret void, !dbg !1499
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gsc_DumpCurrent() local_unnamed_addr #4 !dbg !1500 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1503
    #dbg_value(ptr addrspace(271) poison, !1502, !DIExpression(), !1504)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1505
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1505
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1506
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1507, ptr poison, !DIExpression(), !1508)
    #dbg_value(ptr %4, !1361, !DIExpression(), !1508)
    #dbg_value(ptr poison, !1366, !DIExpression(), !1508)
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1510, ptr poison, !DIExpression(), !1508)
  br label %5, !dbg !1511

5:                                                ; preds = %5, %0
  %6 = phi ptr [ %4, %0 ], [ %7, %5 ]
    #dbg_value(ptr %6, !1361, !DIExpression(), !1508)
    #dbg_value(i32 poison, !1372, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1508)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1512
    #dbg_value(ptr %7, !1361, !DIExpression(), !1508)
  %8 = load i32, ptr %7, align 4, !dbg !1513
  %9 = and i32 %8, 8, !dbg !1514
  %10 = icmp eq i32 %9, 0, !dbg !1515
  br i1 %10, label %11, label %5, !dbg !1516, !llvm.loop !1517

11:                                               ; preds = %5
  ret void, !dbg !1519
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local void @Gsc_DumpCommand(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #6 !dbg !1362 {
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1520, ptr poison, !DIExpression(), !1521)
    #dbg_value(ptr %0, !1361, !DIExpression(), !1521)
    #dbg_value(ptr %1, !1366, !DIExpression(), !1521)
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1522, ptr poison, !DIExpression(), !1521)
  br label %3, !dbg !1523

3:                                                ; preds = %3, %2
  %4 = phi ptr [ %0, %2 ], [ %5, %3 ]
    #dbg_value(ptr %4, !1361, !DIExpression(), !1521)
    #dbg_value(i32 poison, !1372, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1521)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1524
    #dbg_value(ptr %5, !1361, !DIExpression(), !1521)
  %6 = load i32, ptr %5, align 4, !dbg !1525
  %7 = and i32 %6, 8, !dbg !1526
  %8 = icmp eq i32 %7, 0, !dbg !1527
  br i1 %8, label %9, label %3, !dbg !1528, !llvm.loop !1529

9:                                                ; preds = %3
  ret void, !dbg !1531
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Gsc_DumpCommandsById(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1532 {
    #dbg_value(ptr %0, !1536, !DIExpression(), !1541)
    #dbg_value(i32 %1, !1537, !DIExpression(), !1541)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1542
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1542
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1543
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1543
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %6, !dbg !1544
    #dbg_value(ptr addrspace(271) %7, !1538, !DIExpression(), !1541)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1539, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1541)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1545
  %9 = icmp eq i32 %8, 1128354631, !dbg !1546
  br i1 %9, label %10, label %77, !dbg !1547

10:                                               ; preds = %2, %69
  %11 = phi ptr addrspace(271) [ %74, %69 ], [ %7, %2 ]
    #dbg_value(ptr addrspace(271) %11, !1538, !DIExpression(), !1541)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1548
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1548
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %13, !dbg !1550
    #dbg_value(ptr addrspace(271) %14, !1540, !DIExpression(), !1541)
  br label %15, !dbg !1551

15:                                               ; preds = %63, %10
  %16 = phi ptr addrspace(271) [ %14, %10 ], [ %68, %63 ], !dbg !1552
    #dbg_value(ptr addrspace(271) %16, !1540, !DIExpression(), !1541)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1553
  %18 = and i32 %17, 15, !dbg !1554
  %19 = lshr i32 %17, 8, !dbg !1555
  switch i32 %18, label %31 [
    i32 0, label %69
    i32 1, label %20
  ], !dbg !1555

20:                                               ; preds = %15
  %21 = lshr i32 %17, 16, !dbg !1555
  %22 = icmp eq i32 %1, %21, !dbg !1556
  br i1 %22, label %23, label %31, !dbg !1559

23:                                               ; preds = %20
  %24 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1560
    #dbg_value(ptr %24, !1361, !DIExpression(), !1562)
    #dbg_value(ptr poison, !1366, !DIExpression(), !1562)
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1564, ptr poison, !DIExpression(), !1562)
  br label %25, !dbg !1565

25:                                               ; preds = %25, %23
  %26 = phi ptr [ %24, %23 ], [ %27, %25 ]
    #dbg_value(ptr %26, !1361, !DIExpression(), !1562)
    #dbg_value(i32 poison, !1372, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1562)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !1566
    #dbg_value(ptr %27, !1361, !DIExpression(), !1562)
  %28 = load i32, ptr %27, align 4, !dbg !1567
  %29 = and i32 %28, 8, !dbg !1568
  %30 = icmp eq i32 %29, 0, !dbg !1569
  br i1 %30, label %31, label %25, !dbg !1570, !llvm.loop !1571

31:                                               ; preds = %25, %15, %20
  %32 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1573
    #dbg_value(ptr %32, !509, !DIExpression(), !1574)
  %33 = and i32 %19, 255, !dbg !1576
    #dbg_value(i32 %33, !515, !DIExpression(), !1574)
  %34 = and i32 %19, 255, !dbg !1577
  %35 = zext nneg i32 %34 to i64, !dbg !1577
  %36 = getelementptr inbounds nuw i32, ptr %32, i64 %35, !dbg !1577
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 4, !dbg !1578
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !1579
    #dbg_value(ptr addrspace(271) %38, !516, !DIExpression(), !1574)
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1580
  %40 = and i32 %39, 8, !dbg !1581
  %41 = icmp eq i32 %40, 0, !dbg !1582
  br i1 %41, label %63, label %42, !dbg !1583

42:                                               ; preds = %31, %56
  %43 = phi i32 [ %60, %56 ], [ %39, %31 ]
  %44 = phi i32 [ %58, %56 ], [ %33, %31 ]
  %45 = phi ptr addrspace(271) [ %59, %56 ], [ %38, %31 ]
    #dbg_value(i32 %44, !515, !DIExpression(), !1574)
    #dbg_value(ptr addrspace(271) %45, !516, !DIExpression(), !1574)
  %46 = and i32 %43, 15, !dbg !1584
  %47 = icmp eq i32 %46, 8, !dbg !1585
  br i1 %47, label %48, label %56, !dbg !1586

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 2, !dbg !1587
  %50 = load i8, ptr addrspace(271) %49, align 1, !dbg !1587
  %51 = zext i8 %50 to i32, !dbg !1587
    #dbg_value(i32 poison, !517, !DIExpression(), !1574)
  %52 = shl nuw nsw i32 %51, 2, !dbg !1588
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 %52, !dbg !1589
    #dbg_value(ptr addrspace(271) %53, !516, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1574)
  %54 = add i32 %44, 1, !dbg !1590
  %55 = add i32 %54, %51, !dbg !1591
    #dbg_value(i32 %55, !515, !DIExpression(), !1574)
  br label %56, !dbg !1592

56:                                               ; preds = %48, %42
  %57 = phi ptr addrspace(271) [ %53, %48 ], [ %45, %42 ]
  %58 = phi i32 [ %55, %48 ], [ %44, %42 ], !dbg !1574
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !1593
    #dbg_value(i32 %58, !515, !DIExpression(), !1574)
    #dbg_value(ptr addrspace(271) %59, !516, !DIExpression(), !1574)
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1580
  %61 = and i32 %60, 8, !dbg !1581
  %62 = icmp eq i32 %61, 0, !dbg !1594
  br i1 %62, label %63, label %42, !dbg !1595, !llvm.loop !1596

63:                                               ; preds = %56, %31
  %64 = phi i32 [ %33, %31 ], [ %58, %56 ], !dbg !1574
  %65 = sext i32 %64 to i64, !dbg !1599
  %66 = getelementptr inbounds i32, ptr %32, i64 %65, !dbg !1599
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 4, !dbg !1600
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !1601
    #dbg_value(ptr addrspace(271) %68, !1540, !DIExpression(), !1541)
  br label %15, !dbg !1551, !llvm.loop !1602

69:                                               ; preds = %15
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1604
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 %13, !dbg !1605
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1606
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1606
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 %73, !dbg !1607
    #dbg_value(ptr addrspace(271) %74, !1538, !DIExpression(), !1541)
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1545
  %76 = icmp eq i32 %75, 1128354631, !dbg !1608
  br i1 %76, label %10, label %77, !dbg !1609, !llvm.loop !1610

77:                                               ; preds = %69, %2
  ret void, !dbg !1613
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Gsc_GetInt() local_unnamed_addr #5 !dbg !1614 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1615
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1615
    #dbg_value(ptr %2, !1616, !DIExpression(), !1624)
    #dbg_value(i32 0, !1621, !DIExpression(), !1624)
    #dbg_value(ptr %2, !1626, !DIExpression(), !1634)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1636
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1636
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1637
    #dbg_value(i32 %5, !1631, !DIExpression(), !1634)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1634)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1634)
  %6 = and i32 %5, 15, !dbg !1638
  %7 = icmp eq i32 %6, 10, !dbg !1640
  br i1 %7, label %8, label %19, !dbg !1641

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1642
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1642
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1643
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1643
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i32 %12), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1634)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !1644
    #dbg_value(ptr addrspace(271) %13, !1632, !DIExpression(), !1634)
  %14 = lshr i32 %5, 8, !dbg !1645
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %14, !dbg !1647
    #dbg_value(ptr addrspace(271) %15, !1633, !DIExpression(), !1634)
    #dbg_value(ptr addrspace(271) %15, !1622, !DIExpression(), !1624)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1648
  br i1 %16, label %19, label %17, !dbg !1650

17:                                               ; preds = %8
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1651
  store ptr addrspace(271) %18, ptr %3, align 4, !dbg !1653
  br label %19, !dbg !1654

19:                                               ; preds = %0, %8, %17
  %20 = phi ptr addrspace(271) [ null, %8 ], [ %15, %17 ], [ null, %0 ]
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1655
  ret i32 %21, !dbg !1656
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @GscTask_NextOperand(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #9 !dbg !1617 {
    #dbg_value(ptr %0, !1616, !DIExpression(), !1657)
    #dbg_value(i32 %1, !1621, !DIExpression(), !1657)
    #dbg_value(ptr %0, !1626, !DIExpression(), !1658)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1660
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1660
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1661
    #dbg_value(i32 %5, !1631, !DIExpression(), !1658)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1658)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1658)
  %6 = and i32 %5, 15, !dbg !1662
  %7 = icmp eq i32 %6, 10, !dbg !1663
  br i1 %7, label %8, label %20, !dbg !1664

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1665
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1665
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1666
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1666
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i32 %12), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1658)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !1667
    #dbg_value(ptr addrspace(271) %13, !1632, !DIExpression(), !1658)
  %14 = lshr i32 %5, 8, !dbg !1668
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %14, !dbg !1669
    #dbg_value(ptr addrspace(271) %15, !1633, !DIExpression(), !1658)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1670
    #dbg_value(ptr addrspace(271) %15, !1622, !DIExpression(), !1657)
  %17 = icmp eq ptr addrspace(271) %15, null, !dbg !1671
  br i1 %17, label %20, label %18, !dbg !1672

18:                                               ; preds = %8
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1673
  store ptr addrspace(271) %19, ptr %3, align 4, !dbg !1674
  br label %20, !dbg !1675

20:                                               ; preds = %2, %18, %8
  %21 = phi ptr [ %16, %8 ], [ %16, %18 ], [ addrspacecast (ptr addrspace(271) null to ptr), %2 ]
  ret ptr %21, !dbg !1676
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Gsc_GetFloat() local_unnamed_addr #5 !dbg !1677 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1680
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1680
    #dbg_value(ptr %2, !1616, !DIExpression(), !1681)
    #dbg_value(i32 1, !1621, !DIExpression(), !1681)
    #dbg_value(ptr %2, !1626, !DIExpression(), !1683)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1685
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1685
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1686
    #dbg_value(i32 %5, !1631, !DIExpression(), !1683)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1683)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1683)
  %6 = and i32 %5, 15, !dbg !1687
  %7 = icmp eq i32 %6, 10, !dbg !1688
  br i1 %7, label %8, label %19, !dbg !1689

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1690
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1690
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1691
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1691
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i32 %12), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1683)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !1692
    #dbg_value(ptr addrspace(271) %13, !1632, !DIExpression(), !1683)
  %14 = lshr i32 %5, 8, !dbg !1693
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %14, !dbg !1694
    #dbg_value(ptr addrspace(271) %15, !1633, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %15, !1622, !DIExpression(), !1681)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1695
  br i1 %16, label %19, label %17, !dbg !1696

17:                                               ; preds = %8
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1697
  store ptr addrspace(271) %18, ptr %3, align 4, !dbg !1698
  br label %19, !dbg !1699

19:                                               ; preds = %0, %8, %17
  %20 = phi ptr addrspace(271) [ null, %8 ], [ %15, %17 ], [ null, %0 ]
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1700
  ret float %21, !dbg !1701
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Gsc_GetString() local_unnamed_addr #5 !dbg !1702 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1706
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1706
    #dbg_value(ptr %2, !1616, !DIExpression(), !1707)
    #dbg_value(i32 2, !1621, !DIExpression(), !1707)
    #dbg_value(ptr %2, !1626, !DIExpression(), !1709)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1711
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1711
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1712
    #dbg_value(i32 %5, !1631, !DIExpression(), !1709)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1709)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1709)
  %6 = and i32 %5, 15, !dbg !1713
  %7 = icmp eq i32 %6, 10, !dbg !1714
  br i1 %7, label %8, label %20, !dbg !1715

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1716
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1716
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1717
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1717
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i32 %12), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1709)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %12, !dbg !1718
    #dbg_value(ptr addrspace(271) %13, !1632, !DIExpression(), !1709)
  %14 = lshr i32 %5, 8, !dbg !1719
  %15 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %14, !dbg !1720
    #dbg_value(ptr addrspace(271) %15, !1633, !DIExpression(), !1709)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1721
    #dbg_value(ptr addrspace(271) %15, !1622, !DIExpression(), !1707)
  %17 = icmp eq ptr addrspace(271) %15, null, !dbg !1722
  br i1 %17, label %20, label %18, !dbg !1723

18:                                               ; preds = %8
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1724
  store ptr addrspace(271) %19, ptr %3, align 4, !dbg !1725
  br label %20, !dbg !1726

20:                                               ; preds = %0, %8, %18
  %21 = phi ptr [ %16, %8 ], [ %16, %18 ], [ addrspacecast (ptr addrspace(271) null to ptr), %0 ]
  ret ptr %21, !dbg !1727
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Gsc_GetIntOr(i32 noundef %0) local_unnamed_addr #5 !dbg !1728 {
    #dbg_value(i32 %0, !1730, !DIExpression(), !1732)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1733
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1733
    #dbg_value(ptr %3, !1616, !DIExpression(), !1734)
    #dbg_value(i32 0, !1621, !DIExpression(), !1734)
    #dbg_value(ptr %3, !1626, !DIExpression(), !1736)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1738
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1738
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1739
    #dbg_value(i32 %6, !1631, !DIExpression(), !1736)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1736)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1736)
  %7 = and i32 %6, 15, !dbg !1740
  %8 = icmp eq i32 %7, 10, !dbg !1741
  br i1 %8, label %9, label %21, !dbg !1742

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1743
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1743
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1744
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1744
    #dbg_value(!DIArgList(ptr addrspace(271) %11, i32 %13), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1736)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %13, !dbg !1745
    #dbg_value(ptr addrspace(271) %14, !1632, !DIExpression(), !1736)
  %15 = lshr i32 %6, 8, !dbg !1746
  %16 = getelementptr inbounds nuw i32, ptr addrspace(271) %14, i32 %15, !dbg !1747
    #dbg_value(ptr addrspace(271) %16, !1633, !DIExpression(), !1736)
    #dbg_value(ptr addrspace(271) %16, !1622, !DIExpression(), !1734)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1748
  br i1 %17, label %21, label %18, !dbg !1749

18:                                               ; preds = %9
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1750
  store ptr addrspace(271) %19, ptr %4, align 4, !dbg !1751
    #dbg_value(ptr addrspace(271) %16, !1731, !DIExpression(), !1732)
  %20 = load i32, ptr addrspace(271) %16, align 4, !dbg !1752
  br label %21, !dbg !1753

21:                                               ; preds = %1, %9, %18
  %22 = phi i32 [ %20, %18 ], [ %0, %9 ], [ %0, %1 ], !dbg !1732
  ret i32 %22, !dbg !1754
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Gsc_GetFloatOr(float noundef %0) local_unnamed_addr #5 !dbg !1755 {
    #dbg_value(float %0, !1759, !DIExpression(), !1761)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1762
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1762
    #dbg_value(ptr %3, !1616, !DIExpression(), !1763)
    #dbg_value(i32 1, !1621, !DIExpression(), !1763)
    #dbg_value(ptr %3, !1626, !DIExpression(), !1765)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1767
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1767
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1768
    #dbg_value(i32 %6, !1631, !DIExpression(), !1765)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1765)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1765)
  %7 = and i32 %6, 15, !dbg !1769
  %8 = icmp eq i32 %7, 10, !dbg !1770
  br i1 %8, label %9, label %21, !dbg !1771

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1772
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1772
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1773
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1773
    #dbg_value(!DIArgList(ptr addrspace(271) %11, i32 %13), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1765)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %13, !dbg !1774
    #dbg_value(ptr addrspace(271) %14, !1632, !DIExpression(), !1765)
  %15 = lshr i32 %6, 8, !dbg !1775
  %16 = getelementptr inbounds nuw i32, ptr addrspace(271) %14, i32 %15, !dbg !1776
    #dbg_value(ptr addrspace(271) %16, !1633, !DIExpression(), !1765)
    #dbg_value(ptr addrspace(271) %16, !1622, !DIExpression(), !1763)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1777
  br i1 %17, label %21, label %18, !dbg !1778

18:                                               ; preds = %9
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1779
  store ptr addrspace(271) %19, ptr %4, align 4, !dbg !1780
    #dbg_value(ptr addrspace(271) %16, !1760, !DIExpression(), !1761)
  %20 = load float, ptr addrspace(271) %16, align 4, !dbg !1781
  br label %21, !dbg !1782

21:                                               ; preds = %1, %9, %18
  %22 = phi float [ %20, %18 ], [ %0, %9 ], [ %0, %1 ], !dbg !1761
  ret float %22, !dbg !1783
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Gsc_GetStringOr(ptr noundef readnone captures(ret: address, provenance) %0) local_unnamed_addr #5 !dbg !1784 {
    #dbg_value(ptr %0, !1788, !DIExpression(), !1790)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1791
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1791
    #dbg_value(ptr %3, !1616, !DIExpression(), !1792)
    #dbg_value(i32 2, !1621, !DIExpression(), !1792)
    #dbg_value(ptr %3, !1626, !DIExpression(), !1794)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1796
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1796
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1797
    #dbg_value(i32 %6, !1631, !DIExpression(), !1794)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1794)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !1794)
  %7 = and i32 %6, 15, !dbg !1798
  %8 = icmp eq i32 %7, 10, !dbg !1799
  br i1 %8, label %9, label %21, !dbg !1800

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1801
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1801
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1802
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1802
    #dbg_value(!DIArgList(ptr addrspace(271) %11, i32 %13), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1794)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %13, !dbg !1803
    #dbg_value(ptr addrspace(271) %14, !1632, !DIExpression(), !1794)
  %15 = lshr i32 %6, 8, !dbg !1804
  %16 = getelementptr inbounds nuw i32, ptr addrspace(271) %14, i32 %15, !dbg !1805
    #dbg_value(ptr addrspace(271) %16, !1633, !DIExpression(), !1794)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1806
    #dbg_value(ptr addrspace(271) %16, !1622, !DIExpression(), !1792)
  %18 = icmp eq ptr addrspace(271) %16, null, !dbg !1807
  br i1 %18, label %21, label %19, !dbg !1808

19:                                               ; preds = %9
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1809
  store ptr addrspace(271) %20, ptr %4, align 4, !dbg !1810
  br label %21, !dbg !1811

21:                                               ; preds = %1, %9, %19
  %22 = phi ptr [ %17, %9 ], [ %17, %19 ], [ addrspacecast (ptr addrspace(271) null to ptr), %1 ]
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !1812
    #dbg_value(ptr addrspace(271) %23, !1789, !DIExpression(), !1790)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !1813
  %25 = select i1 %24, ptr %0, ptr %22, !dbg !1815
    #dbg_value(ptr %25, !1788, !DIExpression(), !1790)
  ret ptr %25, !dbg !1816
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Gsc_SkipOperand() local_unnamed_addr #5 !dbg !1817 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1820
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !1823
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1823
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1824
  %5 = and i32 %4, 15, !dbg !1825
  %6 = icmp eq i32 %5, 10, !dbg !1826
    #dbg_value(i1 %6, !1819, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1827)
  br i1 %6, label %7, label %9, !dbg !1828

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1830
  store ptr addrspace(271) %8, ptr addrspace(271) %2, align 4, !dbg !1832
  br label %9, !dbg !1833

9:                                                ; preds = %7, %0
  %10 = zext i1 %6 to i32, !dbg !1834
    #dbg_value(i32 %10, !1819, !DIExpression(), !1827)
  ret i32 %10, !dbg !1835
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Gsc_HasOperand() local_unnamed_addr #8 !dbg !1821 {
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1836
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !1837
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1837
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1838
  %5 = and i32 %4, 15, !dbg !1839
  %6 = icmp eq i32 %5, 10, !dbg !1840
  %7 = zext i1 %6 to i32, !dbg !1841
  ret i32 %7, !dbg !1842
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Gsc_FindOption(i8 noundef %0) local_unnamed_addr #10 !dbg !1843 {
    #dbg_value(i8 %0, !1847, !DIExpression(), !1848)
    #dbg_value(i8 %0, !1849, !DIExpression(), !1860)
    #dbg_value(i32 0, !1854, !DIExpression(), !1860)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1862
    #dbg_value(ptr addrspace(271) %2, !1857, !DIExpression(), !1860)
    #dbg_value(i32 0, !1858, !DIExpression(), !1860)
    #dbg_value(i32 0, !1859, !DIExpression(), !1860)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1863
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1863
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1, !dbg !1864
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !1864
  %7 = zext i8 %6 to i32, !dbg !1864
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %7, !dbg !1865
    #dbg_value(ptr addrspace(271) %8, !1855, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1860)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1860
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1866
  %11 = and i32 %10, 8, !dbg !1867
  %12 = icmp eq i32 %11, 0, !dbg !1868
  br i1 %12, label %34, label %13, !dbg !1869

13:                                               ; preds = %1
  %14 = sext i8 %0 to i32
  br label %15, !dbg !1869

15:                                               ; preds = %29, %13
  %16 = phi i32 [ %10, %13 ], [ %31, %29 ]
  %17 = phi ptr addrspace(271) [ %9, %13 ], [ %30, %29 ]
  %18 = phi ptr addrspace(271) [ %8, %13 ], [ %17, %29 ]
    #dbg_value(i32 0, !1859, !DIExpression(), !1860)
  %19 = and i32 %16, 15, !dbg !1870
    #dbg_value(i32 %19, !1856, !DIExpression(), !1860)
  %20 = icmp eq i32 %19, 8, !dbg !1871
  br i1 %20, label %21, label %29, !dbg !1874

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 5, !dbg !1875
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !1875
  %24 = zext i8 %23 to i32, !dbg !1875
  %25 = icmp eq i32 %24, %14, !dbg !1876
  br i1 %25, label %26, label %29, !dbg !1877

26:                                               ; preds = %21
    #dbg_value(i32 1, !1858, !DIExpression(), !1860)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !1878
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !1882
  store ptr addrspace(271) %27, ptr addrspace(271) %28, align 4, !dbg !1883
  br label %34, !dbg !1884

29:                                               ; preds = %21, %15
    #dbg_value(i32 0, !1859, !DIExpression(), !1860)
    #dbg_value(ptr addrspace(271) %17, !1855, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1860)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !1860
    #dbg_value(ptr addrspace(271) %30, !1855, !DIExpression(), !1860)
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1866
    #dbg_value(i32 %31, !1856, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1860)
  %32 = and i32 %31, 8, !dbg !1867
  %33 = icmp eq i32 %32, 0, !dbg !1885
  br i1 %33, label %34, label %15, !dbg !1886, !llvm.loop !1887

34:                                               ; preds = %29, %1, %26
  %35 = phi i32 [ 1, %26 ], [ 0, %1 ], [ 0, %29 ], !dbg !1860
    #dbg_value(i32 %35, !1858, !DIExpression(), !1860)
  ret i32 %35, !dbg !1890
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Gsc_FindOptionN(i8 noundef %0, i32 noundef %1) local_unnamed_addr #10 !dbg !1850 {
    #dbg_value(i8 %0, !1849, !DIExpression(), !1891)
    #dbg_value(i32 %1, !1854, !DIExpression(), !1891)
  %3 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1892
    #dbg_value(ptr addrspace(271) %3, !1857, !DIExpression(), !1891)
    #dbg_value(i32 0, !1858, !DIExpression(), !1891)
    #dbg_value(i32 0, !1859, !DIExpression(), !1891)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1893
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1893
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1, !dbg !1894
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !1894
  %8 = zext i8 %7 to i32, !dbg !1894
  %9 = getelementptr inbounds nuw i32, ptr addrspace(271) %5, i32 %8, !dbg !1895
    #dbg_value(ptr addrspace(271) %9, !1855, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1891)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1891
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1896
  %12 = and i32 %11, 8, !dbg !1897
  %13 = icmp eq i32 %12, 0, !dbg !1898
  br i1 %13, label %47, label %14, !dbg !1899

14:                                               ; preds = %2
  %15 = sext i8 %0 to i32
  br label %16, !dbg !1899

16:                                               ; preds = %14, %40
  %17 = phi i32 [ %11, %14 ], [ %44, %40 ]
  %18 = phi ptr addrspace(271) [ %10, %14 ], [ %43, %40 ]
  %19 = phi i32 [ 0, %14 ], [ %42, %40 ]
  %20 = phi ptr addrspace(271) [ %9, %14 ], [ %41, %40 ]
    #dbg_value(i32 %19, !1859, !DIExpression(), !1891)
  %21 = and i32 %17, 15, !dbg !1900
    #dbg_value(i32 %21, !1856, !DIExpression(), !1891)
  %22 = icmp eq i32 %21, 8, !dbg !1901
  br i1 %22, label %23, label %40, !dbg !1902

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 5, !dbg !1903
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !1903
  %26 = zext i8 %25 to i32, !dbg !1903
  %27 = icmp eq i32 %26, %15, !dbg !1904
  br i1 %27, label %28, label %40, !dbg !1905

28:                                               ; preds = %23
  %29 = icmp slt i32 %19, %1, !dbg !1906
  br i1 %29, label %33, label %30, !dbg !1907

30:                                               ; preds = %28
    #dbg_value(i32 1, !1858, !DIExpression(), !1891)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !1908
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !1909
  store ptr addrspace(271) %31, ptr addrspace(271) %32, align 4, !dbg !1910
  br label %47, !dbg !1911

33:                                               ; preds = %28
  %34 = add nsw i32 %19, 1, !dbg !1912
    #dbg_value(i32 %34, !1859, !DIExpression(), !1891)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 6, !dbg !1913
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !1913
  %37 = zext i8 %36 to i32, !dbg !1913
  %38 = shl nuw nsw i32 %37, 2, !dbg !1914
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 %38, !dbg !1915
    #dbg_value(ptr addrspace(271) %39, !1855, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1891)
  br label %40, !dbg !1916

40:                                               ; preds = %16, %23, %33
  %41 = phi ptr addrspace(271) [ %39, %33 ], [ %18, %23 ], [ %18, %16 ]
  %42 = phi i32 [ %34, %33 ], [ %19, %23 ], [ %19, %16 ], !dbg !1891
    #dbg_value(i32 %42, !1859, !DIExpression(), !1891)
    #dbg_value(ptr addrspace(271) %41, !1855, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1891)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !1891
    #dbg_value(ptr addrspace(271) %43, !1855, !DIExpression(), !1891)
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1896
    #dbg_value(i32 %44, !1856, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1891)
  %45 = and i32 %44, 8, !dbg !1897
  %46 = icmp eq i32 %45, 0, !dbg !1917
  br i1 %46, label %47, label %16, !dbg !1918, !llvm.loop !1919

47:                                               ; preds = %40, %2, %30
  %48 = phi i32 [ 1, %30 ], [ 0, %2 ], [ 0, %40 ], !dbg !1891
    #dbg_value(i32 %48, !1858, !DIExpression(), !1891)
  ret i32 %48, !dbg !1922
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -128, 128) i32 @Gsc_SeekOption(i32 noundef %0) local_unnamed_addr #10 !dbg !1923 {
    #dbg_value(i32 %0, !1925, !DIExpression(), !1931)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1932
    #dbg_value(ptr addrspace(271) %2, !1928, !DIExpression(), !1931)
    #dbg_value(i32 0, !1929, !DIExpression(), !1931)
    #dbg_value(i32 0, !1930, !DIExpression(), !1931)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1933
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1933
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1, !dbg !1934
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !1934
  %7 = zext i8 %6 to i32, !dbg !1934
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %7, !dbg !1935
    #dbg_value(ptr addrspace(271) %8, !1926, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1931)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1931
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1936
  %11 = and i32 %10, 8, !dbg !1937
  %12 = icmp eq i32 %11, 0, !dbg !1938
  br i1 %12, label %42, label %13, !dbg !1939

13:                                               ; preds = %1, %35
  %14 = phi i32 [ %39, %35 ], [ %10, %1 ]
  %15 = phi ptr addrspace(271) [ %38, %35 ], [ %9, %1 ]
  %16 = phi i32 [ %37, %35 ], [ 0, %1 ]
  %17 = phi ptr addrspace(271) [ %36, %35 ], [ %8, %1 ]
    #dbg_value(i32 %16, !1930, !DIExpression(), !1931)
  %18 = and i32 %14, 15, !dbg !1940
    #dbg_value(i32 %18, !1927, !DIExpression(), !1931)
  %19 = icmp eq i32 %18, 8, !dbg !1941
  br i1 %19, label %20, label %35, !dbg !1944

20:                                               ; preds = %13
  %21 = icmp slt i32 %16, %0, !dbg !1945
  br i1 %21, label %28, label %22, !dbg !1948

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !1949
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !1951
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !1952
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 5, !dbg !1953
  %26 = load i8, ptr addrspace(271) %25, align 1, !dbg !1954
  %27 = sext i8 %26 to i32, !dbg !1955
    #dbg_value(i32 %27, !1929, !DIExpression(), !1931)
  br label %42, !dbg !1956

28:                                               ; preds = %20
  %29 = add nsw i32 %16, 1, !dbg !1957
    #dbg_value(i32 %29, !1930, !DIExpression(), !1931)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 6, !dbg !1958
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !1958
  %32 = zext i8 %31 to i32, !dbg !1958
  %33 = shl nuw nsw i32 %32, 2, !dbg !1959
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %33, !dbg !1960
    #dbg_value(ptr addrspace(271) %34, !1926, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1931)
  br label %35, !dbg !1961

35:                                               ; preds = %13, %28
  %36 = phi ptr addrspace(271) [ %34, %28 ], [ %15, %13 ]
  %37 = phi i32 [ %29, %28 ], [ %16, %13 ], !dbg !1931
    #dbg_value(i32 %37, !1930, !DIExpression(), !1931)
    #dbg_value(ptr addrspace(271) %36, !1926, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1931)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !1931
    #dbg_value(ptr addrspace(271) %38, !1926, !DIExpression(), !1931)
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1936
    #dbg_value(i32 %39, !1927, !DIExpression(DW_OP_constu, 15, DW_OP_and, DW_OP_stack_value), !1931)
  %40 = and i32 %39, 8, !dbg !1937
  %41 = icmp eq i32 %40, 0, !dbg !1962
  br i1 %41, label %42, label %13, !dbg !1963, !llvm.loop !1964

42:                                               ; preds = %35, %1, %22
  %43 = phi i32 [ %27, %22 ], [ 0, %1 ], [ 0, %35 ], !dbg !1931
    #dbg_value(i32 %43, !1929, !DIExpression(), !1931)
  ret i32 %43, !dbg !1967
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -128, 128) i32 @Gsc_CountOptions() local_unnamed_addr #4 !dbg !1968 {
    #dbg_value(i8 0, !1970, !DIExpression(), !1972)
  %1 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !1973
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1974
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1974
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1, !dbg !1975
  %5 = load i8, ptr addrspace(271) %4, align 1, !dbg !1975
  %6 = zext i8 %5 to i32, !dbg !1975
  %7 = getelementptr inbounds nuw i32, ptr addrspace(271) %3, i32 %6, !dbg !1976
    #dbg_value(ptr addrspace(271) %7, !1971, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1972)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1972
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1977
  %10 = and i32 %9, 8, !dbg !1978
  %11 = icmp eq i32 %10, 0, !dbg !1979
  br i1 %11, label %35, label %12, !dbg !1980

12:                                               ; preds = %0, %26
  %13 = phi i32 [ %30, %26 ], [ %9, %0 ]
  %14 = phi ptr addrspace(271) [ %29, %26 ], [ %8, %0 ]
  %15 = phi ptr addrspace(271) [ %28, %26 ], [ %7, %0 ]
  %16 = phi i8 [ %27, %26 ], [ 0, %0 ]
    #dbg_value(i8 %16, !1970, !DIExpression(), !1972)
  %17 = and i32 %13, 15, !dbg !1981
  %18 = icmp eq i32 %17, 8, !dbg !1984
  br i1 %18, label %19, label %26, !dbg !1985

19:                                               ; preds = %12
  %20 = add i8 %16, 1, !dbg !1986
    #dbg_value(i8 %20, !1970, !DIExpression(), !1972)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 6, !dbg !1988
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1988
  %23 = zext i8 %22 to i32, !dbg !1988
  %24 = shl nuw nsw i32 %23, 2, !dbg !1989
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %24, !dbg !1990
    #dbg_value(ptr addrspace(271) %25, !1971, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1972)
  br label %26, !dbg !1991

26:                                               ; preds = %12, %19
  %27 = phi i8 [ %20, %19 ], [ %16, %12 ], !dbg !1972
  %28 = phi ptr addrspace(271) [ %25, %19 ], [ %14, %12 ]
    #dbg_value(ptr addrspace(271) %28, !1971, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1972)
    #dbg_value(i8 %27, !1970, !DIExpression(), !1972)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !1972
    #dbg_value(ptr addrspace(271) %29, !1971, !DIExpression(), !1972)
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1977
  %31 = and i32 %30, 8, !dbg !1978
  %32 = icmp eq i32 %31, 0, !dbg !1992
  br i1 %32, label %33, label %12, !dbg !1993, !llvm.loop !1994

33:                                               ; preds = %26
  %34 = sext i8 %27 to i32, !dbg !1997
  br label %35, !dbg !1997

35:                                               ; preds = %33, %0
  %36 = phi i32 [ 0, %0 ], [ %34, %33 ], !dbg !1972
  ret i32 %36, !dbg !1998
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -128, 128) i32 @Gsc_CountOption(i8 noundef %0) local_unnamed_addr #4 !dbg !1999 {
    #dbg_value(i8 %0, !2001, !DIExpression(), !2004)
    #dbg_value(i8 0, !2002, !DIExpression(), !2004)
  %2 = load ptr addrspace(271), ptr @gGscCurTask, align 4, !dbg !2005
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !2006
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2006
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1, !dbg !2007
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !2007
  %7 = zext i8 %6 to i32, !dbg !2007
  %8 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %7, !dbg !2008
    #dbg_value(ptr addrspace(271) %8, !2003, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2004)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2004
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2009
  %11 = and i32 %10, 8, !dbg !2010
  %12 = icmp eq i32 %11, 0, !dbg !2011
  br i1 %12, label %43, label %13, !dbg !2012

13:                                               ; preds = %1
  %14 = sext i8 %0 to i32
  br label %15, !dbg !2012

15:                                               ; preds = %13, %34
  %16 = phi i32 [ %10, %13 ], [ %38, %34 ]
  %17 = phi ptr addrspace(271) [ %9, %13 ], [ %37, %34 ]
  %18 = phi ptr addrspace(271) [ %8, %13 ], [ %36, %34 ]
  %19 = phi i8 [ 0, %13 ], [ %35, %34 ]
    #dbg_value(i8 %19, !2002, !DIExpression(), !2004)
  %20 = and i32 %16, 15, !dbg !2013
  %21 = icmp eq i32 %20, 8, !dbg !2016
  br i1 %21, label %22, label %34, !dbg !2017

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 5, !dbg !2018
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !2018
  %25 = zext i8 %24 to i32, !dbg !2018
  %26 = icmp eq i32 %25, %14, !dbg !2021
  %27 = zext i1 %26 to i8, !dbg !2022
  %28 = add i8 %19, %27, !dbg !2022
    #dbg_value(i8 %28, !2002, !DIExpression(), !2004)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 6, !dbg !2023
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !2023
  %31 = zext i8 %30 to i32, !dbg !2023
  %32 = shl nuw nsw i32 %31, 2, !dbg !2024
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %32, !dbg !2025
    #dbg_value(ptr addrspace(271) %33, !2003, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2004)
  br label %34, !dbg !2026

34:                                               ; preds = %15, %22
  %35 = phi i8 [ %28, %22 ], [ %19, %15 ], !dbg !2004
  %36 = phi ptr addrspace(271) [ %33, %22 ], [ %17, %15 ]
    #dbg_value(ptr addrspace(271) %36, !2003, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2004)
    #dbg_value(i8 %35, !2002, !DIExpression(), !2004)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !2004
    #dbg_value(ptr addrspace(271) %37, !2003, !DIExpression(), !2004)
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2009
  %39 = and i32 %38, 8, !dbg !2010
  %40 = icmp eq i32 %39, 0, !dbg !2027
  br i1 %40, label %41, label %15, !dbg !2028, !llvm.loop !2029

41:                                               ; preds = %34
  %42 = sext i8 %35 to i32, !dbg !2032
  br label %43, !dbg !2032

43:                                               ; preds = %41, %1
  %44 = phi i32 [ 0, %1 ], [ %42, %41 ], !dbg !2004
  ret i32 %44, !dbg !2033
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @GscTask_PeekOperand(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !1627 {
    #dbg_value(ptr %0, !1626, !DIExpression(), !2034)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2035
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !2035
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2036
    #dbg_value(i32 %4, !1631, !DIExpression(), !2034)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2034)
    #dbg_value(ptr addrspace(271) null, !1633, !DIExpression(), !2034)
  %5 = and i32 %4, 15, !dbg !2037
  %6 = icmp eq i32 %5, 10, !dbg !2038
  br i1 %6, label %7, label %15, !dbg !2039

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2040
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2040
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2041
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2041
    #dbg_value(!DIArgList(ptr addrspace(271) %9, i32 %11), !1632, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2034)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %11, !dbg !2042
    #dbg_value(ptr addrspace(271) %12, !1632, !DIExpression(), !2034)
  %13 = lshr i32 %4, 8, !dbg !2043
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %13, !dbg !2044
    #dbg_value(ptr addrspace(271) %14, !1633, !DIExpression(), !2034)
  br label %15, !dbg !2045

15:                                               ; preds = %7, %1
  %16 = phi ptr addrspace(271) [ %14, %7 ], [ null, %1 ], !dbg !2034
    #dbg_value(ptr addrspace(271) %16, !1633, !DIExpression(), !2034)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2046
  ret ptr %17, !dbg !2047
}

; Function Attrs: noimplicitfloat
declare !dbg !2048 dso_local ptr @List_Remove(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2051 dso_local void @List_PushFront(ptr noundef, ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!87, !88, !89, !90, !91, !92, !93}
!llvm.ident = !{!94}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, globals: !75, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gsc.c", directory: "/src")
!2 = !{!3, !46, !49, !53, !23, !56, !57, !34, !69, !70, !73}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscTask", file: !5, line: 80, baseType: !6)
!5 = !DIFile(filename: "include/sys/gsc.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscTask", file: !5, line: 67, size: 640, elements: !7)
!7 = !{!8, !16, !20, !21, !22, !33, !35, !36, !37, !38, !39, !40}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !6, file: !5, line: 68, baseType: !9, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !10, line: 10, baseType: !11)
!10 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !10, line: 7, size: 64, elements: !12)
!12 = !{!13, !15}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !11, file: !10, line: 8, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !11, file: !10, line: 9, baseType: !14, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !6, file: !5, line: 69, baseType: !17, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !18, line: 17, baseType: !19)
!18 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !6, file: !5, line: 70, baseType: !17, size: 32, offset: 96)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !6, file: !5, line: 71, baseType: !17, size: 32, offset: 128)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !6, file: !5, line: 72, baseType: !23, size: 32, offset: 160)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscChunk", file: !5, line: 39, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscChunk", file: !5, line: 34, size: 128, elements: !26)
!26 = !{!27, !30, !31, !32}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !25, file: !5, line: 35, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !18, line: 18, baseType: !29)
!29 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "headSize", scope: !25, file: !5, line: 36, baseType: !28, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !25, file: !5, line: 37, baseType: !28, size: 32, offset: 64)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !25, file: !5, line: 38, baseType: !17, size: 32, offset: 96)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "pc", scope: !6, file: !5, line: 73, baseType: !34, size: 32, offset: 192)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "operand", scope: !6, file: !5, line: 74, baseType: !34, size: 32, offset: 224)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 75, baseType: !17, size: 32, offset: 256)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !6, file: !5, line: 76, baseType: !17, size: 32, offset: 288)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !6, file: !5, line: 77, baseType: !17, size: 32, offset: 320)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "abort", scope: !6, file: !5, line: 78, baseType: !17, size: 32, offset: 352)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !6, file: !5, line: 79, baseType: !41, size: 256, offset: 384)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 256, elements: !44)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !18, line: 14, baseType: !43)
!43 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!44 = !{!45}
!45 = !DISubrange(count: 32)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !18, line: 16, baseType: !48)
!48 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DISubroutineType(types: !51)
!51 = !{!17, !17, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !18, line: 15, baseType: !55)
!55 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscFile", file: !5, line: 64, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscFile", file: !5, line: 55, size: 288, elements: !60)
!60 = !{!61, !62, !63, !64, !65, !66, !67, !68}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !59, file: !5, line: 56, baseType: !9, size: 64)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !59, file: !5, line: 57, baseType: !17, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !59, file: !5, line: 58, baseType: !17, size: 32, offset: 96)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "taskSerial", scope: !59, file: !5, line: 59, baseType: !17, size: 32, offset: 128)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !59, file: !5, line: 60, baseType: !23, size: 32, offset: 160)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !59, file: !5, line: 61, baseType: !23, size: 32, offset: 192)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !59, file: !5, line: 62, baseType: !23, size: 32, offset: 224)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !59, file: !5, line: 63, baseType: !23, size: 32, offset: 256)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !18, line: 21, baseType: !72)
!72 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !18, line: 13, baseType: !74)
!74 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!75 = !{!76, !83, !85}
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !78, line: 423, type: !79, isLocal: true, isDefinition: true)
!78 = !DIFile(filename: "src/sys/gsc.c", directory: "/src")
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 56, elements: !81)
!80 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!81 = !{!82}
!82 = !DISubrange(count: 7)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !78, line: 423, type: !79, isLocal: true, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !78, line: 423, type: !79, isLocal: true, isDefinition: true)
!87 = !{i32 7, !"Dwarf Version", i32 4}
!88 = !{i32 2, !"Debug Info Version", i32 3}
!89 = !{i32 1, !"wchar_size", i32 2}
!90 = !{i32 8, !"PIC Level", i32 2}
!91 = !{i32 7, !"uwtable", i32 2}
!92 = !{i32 1, !"MaxTLSAlign", i32 65536}
!93 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!94 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!95 = distinct !DISubprogram(name: "Gsc_Init", scope: !78, file: !78, line: 51, type: !96, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !105, keyInstructions: true)
!96 = !DISubroutineType(types: !97)
!97 = !{null, !98, !17, !17}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscCommand", file: !5, line: 52, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GscCommand", file: !5, line: 49, size: 64, elements: !101)
!101 = !{!102, !103}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !100, file: !5, line: 50, baseType: !17, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !100, file: !5, line: 51, baseType: !104, size: 32, offset: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "GscHandler", file: !5, line: 46, baseType: !49)
!105 = !{!106, !107, !108, !109}
!106 = !DILocalVariable(name: "commands", arg: 1, scope: !95, file: !78, line: 51, type: !98)
!107 = !DILocalVariable(name: "fileMax", arg: 2, scope: !95, file: !78, line: 51, type: !17)
!108 = !DILocalVariable(name: "taskMax", arg: 3, scope: !95, file: !78, line: 51, type: !17)
!109 = !DILocalVariable(name: "i", scope: !95, file: !78, line: 52, type: !17)
!110 = !DILocation(line: 0, scope: !95)
!111 = !DILocation(line: 54, column: 16, scope: !95, atomGroup: 1, atomRank: 1)
!112 = !DILocation(line: 55, column: 39, scope: !95)
!113 = !DILocation(line: 55, column: 20, scope: !95, atomGroup: 2, atomRank: 3)
!114 = !DILocation(line: 55, column: 20, scope: !95, atomGroup: 2, atomRank: 2)
!115 = !DILocation(line: 55, column: 18, scope: !95, atomGroup: 2, atomRank: 1)
!116 = !DILocation(line: 56, column: 39, scope: !95)
!117 = !DILocation(line: 56, column: 20, scope: !95, atomGroup: 3, atomRank: 3)
!118 = !DILocation(line: 56, column: 20, scope: !95, atomGroup: 3, atomRank: 2)
!119 = !DILocation(line: 56, column: 18, scope: !95, atomGroup: 3, atomRank: 1)
!120 = !DILocation(line: 57, column: 20, scope: !95, atomGroup: 4, atomRank: 2)
!121 = !DILocation(line: 57, column: 18, scope: !95, atomGroup: 4, atomRank: 1)
!122 = !DILocation(line: 58, column: 17, scope: !95, atomGroup: 5, atomRank: 1)
!123 = !DILocation(line: 59, column: 20, scope: !95, atomGroup: 6, atomRank: 1)
!124 = !DILocation(line: 60, column: 5, scope: !95)
!125 = !DILocation(line: 61, column: 5, scope: !95)
!126 = !DILocation(line: 62, column: 17, scope: !95, atomGroup: 7, atomRank: 1)
!127 = !DILocation(line: 63, column: 17, scope: !95, atomGroup: 8, atomRank: 1)
!128 = !DILocation(line: 64, column: 5, scope: !95)
!129 = !DILocation(line: 65, column: 5, scope: !95)
!130 = !DILocation(line: 66, column: 21, scope: !131)
!131 = distinct !DILexicalBlock(scope: !95, file: !78, line: 66, column: 5)
!132 = !DILocation(line: 66, column: 19, scope: !131, atomGroup: 49, atomRank: 1)
!133 = !DILocation(line: 66, column: 5, scope: !95, atomGroup: 50, atomRank: 1)
!134 = !DILocation(line: 69, column: 21, scope: !135)
!135 = distinct !DILexicalBlock(scope: !95, file: !78, line: 69, column: 5)
!136 = !DILocation(line: 69, column: 19, scope: !135, atomGroup: 51, atomRank: 1)
!137 = !DILocation(line: 69, column: 5, scope: !95, atomGroup: 52, atomRank: 1)
!138 = !DILocation(line: 67, column: 39, scope: !139)
!139 = distinct !DILexicalBlock(scope: !131, file: !78, line: 66, column: 39)
!140 = !DILocation(line: 67, column: 38, scope: !139)
!141 = !DILocation(line: 67, column: 9, scope: !139)
!142 = !DILocation(line: 66, column: 35, scope: !131, atomGroup: 12, atomRank: 2)
!143 = !DILocation(line: 66, column: 19, scope: !131, atomGroup: 10, atomRank: 1)
!144 = !DILocation(line: 66, column: 5, scope: !95, atomGroup: 11, atomRank: 1)
!145 = distinct !{!145, !146, !147}
!146 = !DILocation(line: 66, column: 5, scope: !95)
!147 = !DILocation(line: 68, column: 5, scope: !95)
!148 = !DILocation(line: 70, column: 39, scope: !149)
!149 = distinct !DILexicalBlock(scope: !135, file: !78, line: 69, column: 39)
!150 = !DILocation(line: 70, column: 38, scope: !149)
!151 = !DILocation(line: 70, column: 9, scope: !149)
!152 = !DILocation(line: 69, column: 35, scope: !135, atomGroup: 17, atomRank: 2)
!153 = !DILocation(line: 69, column: 19, scope: !135, atomGroup: 15, atomRank: 1)
!154 = !DILocation(line: 69, column: 5, scope: !95, atomGroup: 16, atomRank: 1)
!155 = distinct !{!155, !156, !157}
!156 = !DILocation(line: 69, column: 5, scope: !95)
!157 = !DILocation(line: 71, column: 5, scope: !95)
!158 = !DILocation(line: 72, column: 1, scope: !95, atomGroup: 19, atomRank: 1)
!159 = !DISubprogram(name: "Heap_Alloc", scope: !160, file: !160, line: 23, type: !161, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!160 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!161 = !DISubroutineType(types: !162)
!162 = !{!52, !17, !28, !17, !17}
!163 = !DISubprogram(name: "List_Init", scope: !10, file: !10, line: 37, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!164 = !DISubroutineType(types: !165)
!165 = !{null, !166}
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 64)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !10, line: 20, baseType: !168)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !10, line: 16, size: 96, elements: !169)
!169 = !{!170, !172, !173}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !168, file: !10, line: 17, baseType: !171, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !168, file: !10, line: 18, baseType: !171, size: 32, offset: 32)
!173 = !DIDerivedType(tag: DW_TAG_member, scope: !168, file: !10, line: 19, baseType: !174, size: 32, offset: 64)
!174 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !168, file: !10, line: 19, size: 32, elements: !175)
!175 = !{!176, !177}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !174, file: !10, line: 19, baseType: !17, size: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !174, file: !10, line: 19, baseType: !171, size: 32)
!178 = !DISubprogram(name: "List_PushBack", scope: !10, file: !10, line: 42, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{null, !166, !181}
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!182 = distinct !DISubprogram(name: "Gsc_InitDefault", scope: !78, file: !78, line: 75, type: !183, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !185, keyInstructions: true)
!183 = !DISubroutineType(types: !184)
!184 = !{null, !98}
!185 = !{!186}
!186 = !DILocalVariable(name: "commands", arg: 1, scope: !182, file: !78, line: 75, type: !98)
!187 = !DILocation(line: 0, scope: !182)
!188 = !DILocation(line: 76, column: 5, scope: !182)
!189 = !DILocation(line: 77, column: 1, scope: !182, atomGroup: 1, atomRank: 1)
!190 = distinct !DISubprogram(name: "Gsc_Exit", scope: !78, file: !78, line: 80, type: !191, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!191 = !DISubroutineType(types: !192)
!192 = !{null}
!193 = !DILocation(line: 81, column: 5, scope: !190)
!194 = !DILocation(line: 82, column: 5, scope: !190)
!195 = !DILocation(line: 83, column: 5, scope: !190)
!196 = !DILocation(line: 84, column: 5, scope: !190)
!197 = !DILocation(line: 85, column: 15, scope: !190)
!198 = !DILocation(line: 85, column: 5, scope: !190)
!199 = !DILocation(line: 86, column: 15, scope: !190)
!200 = !DILocation(line: 86, column: 5, scope: !190)
!201 = !DILocation(line: 87, column: 16, scope: !190, atomGroup: 1, atomRank: 1)
!202 = !DILocation(line: 88, column: 18, scope: !190, atomGroup: 2, atomRank: 1)
!203 = !DILocation(line: 89, column: 17, scope: !190, atomGroup: 3, atomRank: 1)
!204 = !DILocation(line: 90, column: 1, scope: !190, atomGroup: 4, atomRank: 1)
!205 = !DISubprogram(name: "Heap_Free", scope: !160, file: !160, line: 24, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!206 = !DISubroutineType(types: !207)
!207 = !{null, !52}
!208 = distinct !DISubprogram(name: "Gsc_Nop", scope: !78, file: !78, line: 93, type: !191, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!209 = !DILocation(line: 94, column: 1, scope: !208, atomGroup: 1, atomRank: 1)
!210 = distinct !DISubprogram(name: "Gsc_SetCommands", scope: !78, file: !78, line: 97, type: !183, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !211, keyInstructions: true)
!211 = !{!212}
!212 = !DILocalVariable(name: "commands", arg: 1, scope: !210, file: !78, line: 97, type: !98)
!213 = !DILocation(line: 0, scope: !210)
!214 = !DILocation(line: 98, column: 20, scope: !210, atomGroup: 1, atomRank: 2)
!215 = !DILocation(line: 98, column: 18, scope: !210, atomGroup: 1, atomRank: 1)
!216 = !DILocation(line: 99, column: 1, scope: !210, atomGroup: 2, atomRank: 1)
!217 = distinct !DISubprogram(name: "Gsc_Update", scope: !78, file: !78, line: 102, type: !191, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !218, keyInstructions: true)
!218 = !{!219, !220}
!219 = !DILocalVariable(name: "task", scope: !217, file: !78, line: 103, type: !3)
!220 = !DILocalVariable(name: "next", scope: !217, file: !78, line: 104, type: !3)
!221 = !DILocation(line: 106, column: 9, scope: !222)
!222 = distinct !DILexicalBlock(scope: !217, file: !78, line: 106, column: 9)
!223 = !DILocation(line: 106, column: 9, scope: !222, atomGroup: 1, atomRank: 2)
!224 = !DILocation(line: 106, column: 9, scope: !222, atomGroup: 1, atomRank: 1)
!225 = !DILocation(line: 107, column: 48, scope: !226, atomGroup: 2, atomRank: 3)
!226 = distinct !DILexicalBlock(scope: !222, file: !78, line: 106, column: 21)
!227 = !DILocation(line: 0, scope: !217)
!228 = !DILocation(line: 0, scope: !226)
!229 = !DILocation(line: 107, column: 82, scope: !230, atomGroup: 69, atomRank: 1)
!230 = distinct !DILexicalBlock(scope: !226, file: !78, line: 107, column: 9)
!231 = !DILocation(line: 107, column: 9, scope: !226, atomGroup: 70, atomRank: 1)
!232 = !DILocation(line: 108, column: 47, scope: !233, atomGroup: 5, atomRank: 3)
!233 = distinct !DILexicalBlock(scope: !230, file: !78, line: 107, column: 101)
!234 = !DILocation(line: 109, column: 13, scope: !233)
!235 = !DILocation(line: 107, column: 82, scope: !230, atomGroup: 3, atomRank: 1)
!236 = !DILocation(line: 107, column: 9, scope: !226, atomGroup: 4, atomRank: 1)
!237 = distinct !{!237, !238, !239}
!238 = !DILocation(line: 107, column: 9, scope: !226)
!239 = !DILocation(line: 110, column: 9, scope: !226)
!240 = !DILocation(line: 112, column: 1, scope: !217, atomGroup: 8, atomRank: 1)
!241 = !DISubprogram(name: "List_GetHead", scope: !10, file: !10, line: 38, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubroutineType(types: !243)
!243 = !{!181, !166}
!244 = !DISubprogram(name: "List_GetNext", scope: !10, file: !10, line: 51, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubroutineType(types: !246)
!246 = !{!181, !181}
!247 = distinct !DISubprogram(name: "Gsc_StepTask", scope: !78, file: !78, line: 144, type: !248, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !251, keyInstructions: true)
!248 = !DISubroutineType(types: !249)
!249 = !{null, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259, !260}
!252 = !DILocalVariable(name: "task", arg: 1, scope: !247, file: !78, line: 144, type: !250)
!253 = !DILocalVariable(name: "run", scope: !247, file: !78, line: 145, type: !17)
!254 = !DILocalVariable(name: "handler", scope: !247, file: !78, line: 146, type: !104)
!255 = !DILocalVariable(name: "done", scope: !247, file: !78, line: 147, type: !17)
!256 = !DILocalVariable(name: "cmd", scope: !247, file: !78, line: 148, type: !34)
!257 = !DILocalVariable(name: "type", scope: !247, file: !78, line: 149, type: !17)
!258 = !DILocalVariable(name: "next", scope: !247, file: !78, line: 150, type: !34)
!259 = !DILocalVariable(name: "next2", scope: !247, file: !78, line: 151, type: !34)
!260 = !DILocalVariable(name: "action", scope: !247, file: !78, line: 152, type: !17)
!261 = !DILocation(line: 0, scope: !247)
!262 = !DILocation(line: 154, column: 19, scope: !247, atomGroup: 1, atomRank: 2)
!263 = !DILocation(line: 154, column: 17, scope: !247, atomGroup: 1, atomRank: 1)
!264 = !DILocation(line: 157, column: 21, scope: !265, atomGroup: 3, atomRank: 2)
!265 = distinct !DILexicalBlock(scope: !247, file: !78, line: 156, column: 8)
!266 = !DILocation(line: 156, column: 5, scope: !247)
!267 = !DILocation(line: 159, column: 9, scope: !265, atomGroup: 5, atomRank: 1)
!268 = !DILocalVariable(name: "task", arg: 1, scope: !269, file: !78, line: 749, type: !250)
!269 = distinct !DISubprogram(name: "Gsc_FreeTask", scope: !78, file: !78, line: 749, type: !248, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !270, keyInstructions: true)
!270 = !{!268}
!271 = !DILocation(line: 0, scope: !269, inlinedAt: !272)
!272 = distinct !DILocation(line: 161, column: 13, scope: !273)
!273 = distinct !DILexicalBlock(scope: !265, file: !78, line: 159, column: 23)
!274 = !DILocation(line: 750, column: 5, scope: !269, inlinedAt: !272)
!275 = !DILocation(line: 751, column: 5, scope: !269, inlinedAt: !272)
!276 = !DILocation(line: 163, column: 13, scope: !273, atomGroup: 7, atomRank: 1)
!277 = !DILocation(line: 165, column: 28, scope: !273)
!278 = !DILocalVariable(name: "action", arg: 1, scope: !279, file: !78, line: 388, type: !17)
!279 = distinct !DISubprogram(name: "Gsc_CallAction", scope: !78, file: !78, line: 388, type: !280, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !282, keyInstructions: true)
!280 = !DISubroutineType(types: !281)
!281 = !{!17, !17}
!282 = !{!278, !283, !284, !285, !287}
!283 = !DILocalVariable(name: "cur", scope: !279, file: !78, line: 389, type: !3)
!284 = !DILocalVariable(name: "id", scope: !279, file: !78, line: 390, type: !17)
!285 = !DILocalVariable(name: "__r2l3", scope: !286, file: !78, line: 390, type: !17)
!286 = distinct !DILexicalBlock(scope: !279, file: !78, line: 390, column: 15)
!287 = !DILocalVariable(name: "__r2l4", scope: !286, file: !78, line: 390, type: !17)
!288 = !DILocation(line: 0, scope: !279, inlinedAt: !289)
!289 = distinct !DILocation(line: 165, column: 13, scope: !273)
!290 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !294, atomGroup: 1, atomRank: 3)
!291 = distinct !DISubprogram(name: "Gsc_GetCurrentTask", scope: !78, file: !78, line: 383, type: !292, scopeLine: 383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!292 = !DISubroutineType(types: !293)
!293 = !{!250}
!294 = distinct !DILocation(line: 389, column: 36, scope: !279, inlinedAt: !289)
!295 = !DILocation(line: 0, scope: !286, inlinedAt: !289)
!296 = !DILocation(line: 390, column: 93, scope: !286, inlinedAt: !289)
!297 = !DILocalVariable(name: "id", arg: 1, scope: !298, file: !78, line: 652, type: !17)
!298 = distinct !DISubprogram(name: "Gsc_GetFileHandle", scope: !78, file: !78, line: 652, type: !280, scopeLine: 652, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !299, keyInstructions: true)
!299 = !{!297}
!300 = !DILocation(line: 0, scope: !298, inlinedAt: !301)
!301 = distinct !DILocation(line: 390, column: 70, scope: !286, inlinedAt: !289)
!302 = !DILocation(line: 653, column: 15, scope: !298, inlinedAt: !301, atomGroup: 1, atomRank: 2)
!303 = !DILocation(line: 390, column: 99, scope: !286, inlinedAt: !289, atomGroup: 2, atomRank: 2)
!304 = !DILocalVariable(name: "id", arg: 1, scope: !305, file: !78, line: 289, type: !17)
!305 = distinct !DISubprogram(name: "Gsc_FindTask", scope: !78, file: !78, line: 289, type: !306, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !308, keyInstructions: true)
!306 = !DISubroutineType(types: !307)
!307 = !{!250, !17}
!308 = !{!304, !309, !310}
!309 = !DILocalVariable(name: "task", scope: !305, file: !78, line: 290, type: !3)
!310 = !DILocalVariable(name: "found", scope: !305, file: !78, line: 291, type: !3)
!311 = !DILocation(line: 0, scope: !305, inlinedAt: !312)
!312 = distinct !DILocation(line: 392, column: 18, scope: !279, inlinedAt: !289)
!313 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !312, atomGroup: 1, atomRank: 3)
!314 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !312, atomGroup: 57, atomRank: 1)
!315 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !312, atomGroup: 58, atomRank: 1)
!316 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !312)
!317 = distinct !DILexicalBlock(scope: !318, file: !78, line: 296, column: 13)
!318 = distinct !DILexicalBlock(scope: !305, file: !78, line: 295, column: 23)
!319 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !312, atomGroup: 5, atomRank: 2)
!320 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !312, atomGroup: 5, atomRank: 1)
!321 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !312, atomGroup: 8, atomRank: 3)
!322 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !312, atomGroup: 3, atomRank: 1)
!323 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !312, atomGroup: 4, atomRank: 1)
!324 = distinct !{!324, !325, !326}
!325 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !312)
!326 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !312)
!327 = !DILocation(line: 392, column: 5, scope: !279, inlinedAt: !289)
!328 = !DILocation(line: 393, column: 17, scope: !279, inlinedAt: !289, atomGroup: 5, atomRank: 1)
!329 = !DILocation(line: 166, column: 26, scope: !273, atomGroup: 8, atomRank: 2)
!330 = !DILocation(line: 167, column: 25, scope: !273, atomGroup: 9, atomRank: 1)
!331 = !DILocation(line: 168, column: 24, scope: !273, atomGroup: 10, atomRank: 1)
!332 = !DILocation(line: 169, column: 29, scope: !273, atomGroup: 11, atomRank: 2)
!333 = !DILocation(line: 169, column: 22, scope: !273, atomGroup: 11, atomRank: 1)
!334 = !DILocation(line: 170, column: 13, scope: !273, atomGroup: 12, atomRank: 1)
!335 = !DILocation(line: 173, column: 25, scope: !336)
!336 = distinct !DILexicalBlock(scope: !273, file: !78, line: 173, column: 17)
!337 = !DILocation(line: 173, column: 31, scope: !336)
!338 = !DILocation(line: 173, column: 31, scope: !336, atomGroup: 14, atomRank: 2)
!339 = !DILocation(line: 173, column: 17, scope: !336, atomGroup: 14, atomRank: 1)
!340 = !DILocation(line: 172, column: 22, scope: !273, atomGroup: 13, atomRank: 2)
!341 = !DILocation(line: 0, scope: !279, inlinedAt: !342)
!342 = distinct !DILocation(line: 174, column: 31, scope: !343)
!343 = distinct !DILexicalBlock(scope: !336, file: !78, line: 173, column: 37)
!344 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !345, atomGroup: 1, atomRank: 3)
!345 = distinct !DILocation(line: 389, column: 36, scope: !279, inlinedAt: !342)
!346 = !DILocation(line: 0, scope: !286, inlinedAt: !342)
!347 = !DILocation(line: 390, column: 93, scope: !286, inlinedAt: !342)
!348 = !DILocation(line: 0, scope: !298, inlinedAt: !349)
!349 = distinct !DILocation(line: 390, column: 70, scope: !286, inlinedAt: !342)
!350 = !DILocation(line: 653, column: 15, scope: !298, inlinedAt: !349, atomGroup: 1, atomRank: 2)
!351 = !DILocation(line: 390, column: 99, scope: !286, inlinedAt: !342, atomGroup: 2, atomRank: 2)
!352 = !DILocation(line: 0, scope: !305, inlinedAt: !353)
!353 = distinct !DILocation(line: 392, column: 18, scope: !279, inlinedAt: !342)
!354 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !353, atomGroup: 1, atomRank: 3)
!355 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !353, atomGroup: 57, atomRank: 1)
!356 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !353, atomGroup: 58, atomRank: 1)
!357 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !353)
!358 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !353, atomGroup: 5, atomRank: 2)
!359 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !353, atomGroup: 5, atomRank: 1)
!360 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !353, atomGroup: 8, atomRank: 3)
!361 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !353, atomGroup: 3, atomRank: 1)
!362 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !353, atomGroup: 4, atomRank: 1)
!363 = distinct !{!363, !364, !365}
!364 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !353)
!365 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !353)
!366 = !DILocation(line: 392, column: 5, scope: !279, inlinedAt: !342)
!367 = !DILocation(line: 393, column: 17, scope: !279, inlinedAt: !342, atomGroup: 5, atomRank: 1)
!368 = !DILocation(line: 174, column: 29, scope: !343, atomGroup: 15, atomRank: 1)
!369 = !DILocation(line: 175, column: 29, scope: !343)
!370 = !DILocation(line: 175, column: 29, scope: !343, atomGroup: 16, atomRank: 2)
!371 = !DILocation(line: 175, column: 29, scope: !343, atomGroup: 16, atomRank: 1)
!372 = !DILocation(line: 176, column: 13, scope: !343)
!373 = !DILocation(line: 177, column: 23, scope: !374)
!374 = distinct !DILexicalBlock(scope: !273, file: !78, line: 177, column: 17)
!375 = !DILocation(line: 177, column: 17, scope: !374, atomGroup: 17, atomRank: 2)
!376 = !DILocation(line: 177, column: 17, scope: !374, atomGroup: 17, atomRank: 1)
!377 = !DILocation(line: 178, column: 37, scope: !378)
!378 = distinct !DILexicalBlock(scope: !374, file: !78, line: 177, column: 30)
!379 = !DILocalVariable(name: "id", arg: 1, scope: !380, file: !78, line: 369, type: !17)
!380 = distinct !DISubprogram(name: "Gsc_AbortTask", scope: !78, file: !78, line: 369, type: !381, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !383, keyInstructions: true)
!381 = !DISubroutineType(types: !382)
!382 = !{null, !17}
!383 = !{!379, !384}
!384 = !DILocalVariable(name: "task", scope: !380, file: !78, line: 370, type: !3)
!385 = !DILocation(line: 0, scope: !380, inlinedAt: !386)
!386 = distinct !DILocation(line: 178, column: 17, scope: !378)
!387 = !DILocation(line: 0, scope: !305, inlinedAt: !388)
!388 = distinct !DILocation(line: 370, column: 37, scope: !380, inlinedAt: !386)
!389 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !388, atomGroup: 1, atomRank: 3)
!390 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !388, atomGroup: 57, atomRank: 1)
!391 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !388, atomGroup: 58, atomRank: 1)
!392 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !388)
!393 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !388, atomGroup: 5, atomRank: 2)
!394 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !388, atomGroup: 5, atomRank: 1)
!395 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !388, atomGroup: 8, atomRank: 3)
!396 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !388, atomGroup: 3, atomRank: 1)
!397 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !388, atomGroup: 4, atomRank: 1)
!398 = distinct !{!398, !399, !400}
!399 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !388)
!400 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !388)
!401 = !DILocation(line: 370, column: 37, scope: !380, inlinedAt: !386, atomGroup: 1, atomRank: 2)
!402 = !DILocation(line: 372, column: 14, scope: !403, inlinedAt: !386, atomGroup: 2, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !380, file: !78, line: 372, column: 9)
!404 = !DILocation(line: 372, column: 14, scope: !403, inlinedAt: !386, atomGroup: 2, atomRank: 1)
!405 = !DILocation(line: 373, column: 15, scope: !406, inlinedAt: !386)
!406 = distinct !DILexicalBlock(scope: !403, file: !78, line: 372, column: 20)
!407 = !DILocation(line: 373, column: 21, scope: !406, inlinedAt: !386, atomGroup: 3, atomRank: 1)
!408 = !DILocation(line: 374, column: 5, scope: !406, inlinedAt: !386)
!409 = !DILocation(line: 180, column: 40, scope: !410)
!410 = distinct !DILexicalBlock(scope: !273, file: !78, line: 180, column: 17)
!411 = !DILocalVariable(name: "id", arg: 1, scope: !412, file: !78, line: 306, type: !17)
!412 = distinct !DISubprogram(name: "Gsc_IsTaskAlive", scope: !78, file: !78, line: 306, type: !280, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !413, keyInstructions: true)
!413 = !{!411}
!414 = !DILocation(line: 0, scope: !412, inlinedAt: !415)
!415 = distinct !DILocation(line: 180, column: 18, scope: !410)
!416 = !DILocation(line: 0, scope: !305, inlinedAt: !417)
!417 = distinct !DILocation(line: 307, column: 12, scope: !412, inlinedAt: !415)
!418 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !417, atomGroup: 1, atomRank: 3)
!419 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !417, atomGroup: 57, atomRank: 1)
!420 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !417, atomGroup: 58, atomRank: 1)
!421 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !417)
!422 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !417, atomGroup: 5, atomRank: 2)
!423 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !417, atomGroup: 5, atomRank: 1)
!424 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !417, atomGroup: 8, atomRank: 3)
!425 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !417, atomGroup: 3, atomRank: 1)
!426 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !417, atomGroup: 4, atomRank: 1)
!427 = distinct !{!427, !428, !429}
!428 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !417)
!429 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !417)
!430 = !DILocation(line: 307, column: 29, scope: !412, inlinedAt: !415, atomGroup: 1, atomRank: 3)
!431 = !DILocation(line: 180, column: 17, scope: !410, atomGroup: 18, atomRank: 1)
!432 = !DILocation(line: 181, column: 31, scope: !433, atomGroup: 19, atomRank: 2)
!433 = distinct !DILexicalBlock(scope: !410, file: !78, line: 180, column: 48)
!434 = !DILocation(line: 182, column: 29, scope: !433, atomGroup: 20, atomRank: 1)
!435 = !DILocation(line: 183, column: 28, scope: !433, atomGroup: 21, atomRank: 1)
!436 = !DILocation(line: 184, column: 34, scope: !433, atomGroup: 22, atomRank: 2)
!437 = !DILocation(line: 184, column: 26, scope: !433, atomGroup: 22, atomRank: 1)
!438 = !DILocation(line: 185, column: 13, scope: !433)
!439 = !DILocalVariable(name: "id", arg: 1, scope: !440, file: !78, line: 697, type: !17)
!440 = distinct !DISubprogram(name: "Gsc_FindHandler", scope: !78, file: !78, line: 697, type: !441, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !443, keyInstructions: true)
!441 = !DISubroutineType(types: !442)
!442 = !{!104, !17}
!443 = !{!439, !444, !446}
!444 = !DILocalVariable(name: "entry", scope: !440, file: !78, line: 698, type: !445)
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!446 = !DILocalVariable(name: "found", scope: !440, file: !78, line: 699, type: !104)
!447 = !DILocation(line: 0, scope: !440, inlinedAt: !448)
!448 = distinct !DILocation(line: 191, column: 23, scope: !273)
!449 = !DILocation(line: 698, column: 41, scope: !440, inlinedAt: !448, atomGroup: 1, atomRank: 2)
!450 = !DILocation(line: 701, column: 19, scope: !440, inlinedAt: !448)
!451 = !DILocation(line: 701, column: 27, scope: !440, inlinedAt: !448, atomGroup: 61, atomRank: 1)
!452 = !DILocation(line: 701, column: 5, scope: !440, inlinedAt: !448, atomGroup: 62, atomRank: 1)
!453 = !DILocation(line: 702, column: 20, scope: !454, inlinedAt: !448)
!454 = distinct !DILexicalBlock(scope: !455, file: !78, line: 702, column: 13)
!455 = distinct !DILexicalBlock(scope: !440, file: !78, line: 701, column: 33)
!456 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !448, atomGroup: 66, atomRank: 2)
!457 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !448, atomGroup: 66, atomRank: 1)
!458 = !DILocation(line: 701, column: 27, scope: !440, inlinedAt: !448, atomGroup: 3, atomRank: 1)
!459 = !DILocation(line: 701, column: 5, scope: !440, inlinedAt: !448, atomGroup: 4, atomRank: 1)
!460 = distinct !{!460, !461, !462}
!461 = !DILocation(line: 701, column: 5, scope: !440, inlinedAt: !448)
!462 = !DILocation(line: 707, column: 5, scope: !440, inlinedAt: !448)
!463 = !DILocation(line: 706, column: 14, scope: !455, inlinedAt: !448, atomGroup: 8, atomRank: 2)
!464 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !448, atomGroup: 5, atomRank: 2)
!465 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !448, atomGroup: 5, atomRank: 1)
!466 = !DILocation(line: 192, column: 23, scope: !467)
!467 = distinct !DILexicalBlock(scope: !273, file: !78, line: 192, column: 17)
!468 = !DILocation(line: 192, column: 17, scope: !467, atomGroup: 27, atomRank: 2)
!469 = !DILocation(line: 0, scope: !467)
!470 = !DILocation(line: 544, column: 28, scope: !471, inlinedAt: !472)
!471 = distinct !DISubprogram(name: "Gsc_ResetOperands", scope: !78, file: !78, line: 543, type: !191, scopeLine: 543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!472 = distinct !DILocation(line: 204, column: 17, scope: !473)
!473 = distinct !DILexicalBlock(scope: !474, file: !78, line: 203, column: 28)
!474 = distinct !DILexicalBlock(scope: !273, file: !78, line: 203, column: 17)
!475 = !DILocation(line: 192, column: 17, scope: !467, atomGroup: 27, atomRank: 1)
!476 = !DILocation(line: 193, column: 35, scope: !477)
!477 = distinct !DILexicalBlock(scope: !478, file: !78, line: 193, column: 21)
!478 = distinct !DILexicalBlock(scope: !467, file: !78, line: 192, column: 30)
!479 = !DILocation(line: 193, column: 35, scope: !477, atomGroup: 28, atomRank: 2)
!480 = !DILocation(line: 193, column: 21, scope: !477, atomGroup: 28, atomRank: 1)
!481 = !DILocation(line: 198, column: 38, scope: !482)
!482 = distinct !DILexicalBlock(scope: !467, file: !78, line: 198, column: 24)
!483 = !DILocation(line: 198, column: 38, scope: !482, atomGroup: 31, atomRank: 2)
!484 = !DILocation(line: 198, column: 24, scope: !482, atomGroup: 31, atomRank: 1)
!485 = !DILocation(line: 544, column: 41, scope: !471, inlinedAt: !469)
!486 = !DILocation(line: 544, column: 44, scope: !471, inlinedAt: !469, atomGroup: 68, atomRank: 1)
!487 = !DILocation(line: 544, column: 18, scope: !471, inlinedAt: !469)
!488 = !DILocation(line: 544, column: 26, scope: !471, inlinedAt: !469, atomGroup: 67, atomRank: 1)
!489 = !DILocation(line: 203, column: 22, scope: !474, atomGroup: 34, atomRank: 2)
!490 = !DILocation(line: 203, column: 22, scope: !474, atomGroup: 34, atomRank: 1)
!491 = !DILocation(line: 544, column: 41, scope: !471, inlinedAt: !472)
!492 = !DILocation(line: 544, column: 44, scope: !471, inlinedAt: !472, atomGroup: 1, atomRank: 2)
!493 = !DILocation(line: 544, column: 18, scope: !471, inlinedAt: !472)
!494 = !DILocation(line: 544, column: 26, scope: !471, inlinedAt: !472, atomGroup: 1, atomRank: 1)
!495 = !DILocation(line: 205, column: 24, scope: !473, atomGroup: 35, atomRank: 2)
!496 = !DILocation(line: 207, column: 22, scope: !497, atomGroup: 36, atomRank: 2)
!497 = distinct !DILexicalBlock(scope: !273, file: !78, line: 207, column: 17)
!498 = !DILocation(line: 207, column: 22, scope: !497, atomGroup: 36, atomRank: 1)
!499 = !DILocation(line: 544, column: 28, scope: !471, inlinedAt: !500)
!500 = distinct !DILocation(line: 208, column: 17, scope: !501)
!501 = distinct !DILexicalBlock(scope: !497, file: !78, line: 207, column: 28)
!502 = !DILocation(line: 544, column: 41, scope: !471, inlinedAt: !500)
!503 = !DILocation(line: 544, column: 44, scope: !471, inlinedAt: !500, atomGroup: 1, atomRank: 2)
!504 = !DILocation(line: 544, column: 18, scope: !471, inlinedAt: !500)
!505 = !DILocation(line: 544, column: 26, scope: !471, inlinedAt: !500, atomGroup: 1, atomRank: 1)
!506 = !DILocation(line: 209, column: 17, scope: !501)
!507 = !DILocation(line: 210, column: 45, scope: !501)
!508 = !DILocation(line: 210, column: 39, scope: !501)
!509 = !DILocalVariable(name: "cmd", arg: 1, scope: !510, file: !78, line: 657, type: !513)
!510 = distinct !DISubprogram(name: "Gsc_NextCommand", scope: !78, file: !78, line: 657, type: !511, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !514, keyInstructions: true)
!511 = !DISubroutineType(types: !512)
!512 = !{!513, !513}
!513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!514 = !{!509, !515, !516, !517}
!515 = !DILocalVariable(name: "count", scope: !510, file: !78, line: 658, type: !17)
!516 = !DILocalVariable(name: "word", scope: !510, file: !78, line: 659, type: !56)
!517 = !DILocalVariable(name: "n", scope: !510, file: !78, line: 660, type: !17)
!518 = !DILocation(line: 0, scope: !510, inlinedAt: !519)
!519 = distinct !DILocation(line: 210, column: 23, scope: !501)
!520 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !519)
!521 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !519, atomGroup: 1, atomRank: 3)
!522 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !519, atomGroup: 1, atomRank: 2)
!523 = !DILocation(line: 659, column: 59, scope: !510, inlinedAt: !519)
!524 = !DILocation(line: 659, column: 67, scope: !510, inlinedAt: !519, atomGroup: 2, atomRank: 3)
!525 = !DILocation(line: 659, column: 32, scope: !510, inlinedAt: !519, atomGroup: 2, atomRank: 2)
!526 = !DILocation(line: 662, column: 12, scope: !510, inlinedAt: !519)
!527 = !DILocation(line: 662, column: 41, scope: !510, inlinedAt: !519)
!528 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !519, atomGroup: 63, atomRank: 1)
!529 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !519, atomGroup: 64, atomRank: 1)
!530 = !DILocation(line: 663, column: 43, scope: !531, inlinedAt: !519)
!531 = distinct !DILexicalBlock(scope: !532, file: !78, line: 663, column: 13)
!532 = distinct !DILexicalBlock(scope: !510, file: !78, line: 662, column: 46)
!533 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !519, atomGroup: 5, atomRank: 2)
!534 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !519, atomGroup: 5, atomRank: 1)
!535 = !DILocation(line: 664, column: 17, scope: !536, inlinedAt: !519)
!536 = distinct !DILexicalBlock(scope: !531, file: !78, line: 663, column: 56)
!537 = !DILocation(line: 665, column: 35, scope: !536, inlinedAt: !519)
!538 = !DILocation(line: 665, column: 25, scope: !536, inlinedAt: !519)
!539 = !DILocation(line: 664, column: 25, scope: !536, inlinedAt: !519, atomGroup: 6, atomRank: 2)
!540 = !DILocation(line: 666, column: 19, scope: !536, inlinedAt: !519, atomGroup: 8, atomRank: 2)
!541 = !DILocation(line: 667, column: 9, scope: !536, inlinedAt: !519)
!542 = !DILocation(line: 0, scope: !531, inlinedAt: !519)
!543 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !519, atomGroup: 3, atomRank: 1)
!544 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !519, atomGroup: 4, atomRank: 1)
!545 = distinct !{!545, !546, !547}
!546 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !519)
!547 = !DILocation(line: 670, column: 5, scope: !510, inlinedAt: !519)
!548 = !DILocation(line: 671, column: 16, scope: !510, inlinedAt: !519)
!549 = !DILocation(line: 671, column: 24, scope: !510, inlinedAt: !519, atomGroup: 11, atomRank: 2)
!550 = !DILocation(line: 210, column: 23, scope: !501, atomGroup: 37, atomRank: 2)
!551 = !DILocation(line: 211, column: 29, scope: !501, atomGroup: 38, atomRank: 1)
!552 = !DILocation(line: 212, column: 26, scope: !501, atomGroup: 39, atomRank: 1)
!553 = !DILocation(line: 213, column: 28, scope: !501, atomGroup: 40, atomRank: 1)
!554 = !DILocation(line: 214, column: 13, scope: !501)
!555 = !DILocation(line: 216, column: 28, scope: !556)
!556 = distinct !DILexicalBlock(scope: !497, file: !78, line: 214, column: 20)
!557 = !DILocation(line: 216, column: 28, scope: !556, atomGroup: 42, atomRank: 2)
!558 = !DILocation(line: 216, column: 28, scope: !556, atomGroup: 42, atomRank: 1)
!559 = !DILocation(line: 223, column: 17, scope: !247, atomGroup: 47, atomRank: 1)
!560 = !DILocation(line: 224, column: 1, scope: !247, atomGroup: 48, atomRank: 1)
!561 = distinct !DISubprogram(name: "Gsc_StepTaskById", scope: !78, file: !78, line: 115, type: !381, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !562, keyInstructions: true)
!562 = !{!563}
!563 = !DILocalVariable(name: "id", arg: 1, scope: !561, file: !78, line: 115, type: !17)
!564 = !DILocation(line: 0, scope: !561)
!565 = !DILocation(line: 116, column: 9, scope: !566)
!566 = distinct !DILexicalBlock(scope: !561, file: !78, line: 116, column: 9)
!567 = !DILocation(line: 116, column: 9, scope: !566, atomGroup: 1, atomRank: 2)
!568 = !DILocation(line: 116, column: 9, scope: !566, atomGroup: 1, atomRank: 1)
!569 = !DILocation(line: 0, scope: !305, inlinedAt: !570)
!570 = distinct !DILocation(line: 117, column: 22, scope: !571)
!571 = distinct !DILexicalBlock(scope: !566, file: !78, line: 116, column: 21)
!572 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !570, atomGroup: 1, atomRank: 3)
!573 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !570, atomGroup: 57, atomRank: 1)
!574 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !570, atomGroup: 58, atomRank: 1)
!575 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !570)
!576 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !570, atomGroup: 5, atomRank: 2)
!577 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !570, atomGroup: 5, atomRank: 1)
!578 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !570, atomGroup: 8, atomRank: 3)
!579 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !570, atomGroup: 3, atomRank: 1)
!580 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !570, atomGroup: 4, atomRank: 1)
!581 = distinct !{!581, !582, !583}
!582 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !570)
!583 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !570)
!584 = !DILocation(line: 117, column: 9, scope: !571)
!585 = !DILocation(line: 118, column: 5, scope: !571)
!586 = !DILocation(line: 119, column: 1, scope: !561, atomGroup: 2, atomRank: 1)
!587 = !DILocation(line: 0, scope: !305)
!588 = !DILocation(line: 293, column: 39, scope: !305, atomGroup: 1, atomRank: 3)
!589 = !DILocation(line: 295, column: 17, scope: !305, atomGroup: 57, atomRank: 1)
!590 = !DILocation(line: 295, column: 5, scope: !305, atomGroup: 58, atomRank: 1)
!591 = !DILocation(line: 296, column: 19, scope: !317)
!592 = !DILocation(line: 296, column: 22, scope: !317, atomGroup: 5, atomRank: 2)
!593 = !DILocation(line: 296, column: 22, scope: !317, atomGroup: 5, atomRank: 1)
!594 = !DILocation(line: 300, column: 43, scope: !318, atomGroup: 8, atomRank: 3)
!595 = !DILocation(line: 295, column: 17, scope: !305, atomGroup: 3, atomRank: 1)
!596 = !DILocation(line: 295, column: 5, scope: !305, atomGroup: 4, atomRank: 1)
!597 = distinct !{!597, !598, !599}
!598 = !DILocation(line: 295, column: 5, scope: !305)
!599 = !DILocation(line: 301, column: 5, scope: !305)
!600 = !DILocation(line: 302, column: 5, scope: !305, atomGroup: 10, atomRank: 1)
!601 = distinct !DISubprogram(name: "Gsc_NotifyAll", scope: !78, file: !78, line: 122, type: !191, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !602, keyInstructions: true)
!602 = !{!603, !604}
!603 = !DILocalVariable(name: "task", scope: !601, file: !78, line: 123, type: !3)
!604 = !DILocalVariable(name: "handler", scope: !601, file: !78, line: 124, type: !104)
!605 = !DILocation(line: 126, column: 9, scope: !606)
!606 = distinct !DILexicalBlock(scope: !601, file: !78, line: 126, column: 9)
!607 = !DILocation(line: 126, column: 9, scope: !606, atomGroup: 1, atomRank: 2)
!608 = !DILocation(line: 126, column: 9, scope: !606, atomGroup: 1, atomRank: 1)
!609 = !DILocation(line: 127, column: 43, scope: !610, atomGroup: 2, atomRank: 3)
!610 = distinct !DILexicalBlock(scope: !606, file: !78, line: 126, column: 21)
!611 = !DILocation(line: 127, column: 16, scope: !610, atomGroup: 2, atomRank: 2)
!612 = !DILocation(line: 0, scope: !601)
!613 = !DILocation(line: 128, column: 18, scope: !614, atomGroup: 3, atomRank: 2)
!614 = distinct !DILexicalBlock(scope: !610, file: !78, line: 128, column: 13)
!615 = !DILocation(line: 128, column: 18, scope: !614, atomGroup: 3, atomRank: 1)
!616 = !DILocation(line: 0, scope: !610)
!617 = !DILocation(line: 130, column: 29, scope: !618, atomGroup: 4, atomRank: 1)
!618 = distinct !DILexicalBlock(scope: !619, file: !78, line: 129, column: 16)
!619 = distinct !DILexicalBlock(scope: !614, file: !78, line: 128, column: 24)
!620 = !DILocation(line: 131, column: 29, scope: !621)
!621 = distinct !DILexicalBlock(scope: !618, file: !78, line: 131, column: 21)
!622 = !DILocation(line: 131, column: 22, scope: !621)
!623 = !DILocation(line: 131, column: 32, scope: !621)
!624 = !DILocation(line: 131, column: 39, scope: !621, atomGroup: 5, atomRank: 2)
!625 = !DILocation(line: 131, column: 39, scope: !621, atomGroup: 5, atomRank: 1)
!626 = !DILocation(line: 0, scope: !440, inlinedAt: !627)
!627 = distinct !DILocation(line: 132, column: 31, scope: !628)
!628 = distinct !DILexicalBlock(scope: !621, file: !78, line: 131, column: 45)
!629 = !DILocation(line: 698, column: 41, scope: !440, inlinedAt: !627, atomGroup: 1, atomRank: 2)
!630 = !DILocation(line: 701, column: 19, scope: !440, inlinedAt: !627)
!631 = !DILocation(line: 702, column: 20, scope: !454, inlinedAt: !627)
!632 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !627, atomGroup: 71, atomRank: 2)
!633 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !627, atomGroup: 71, atomRank: 1)
!634 = !DILocation(line: 706, column: 14, scope: !455, inlinedAt: !627, atomGroup: 8, atomRank: 2)
!635 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !627, atomGroup: 5, atomRank: 2)
!636 = !DILocation(line: 702, column: 23, scope: !454, inlinedAt: !627, atomGroup: 5, atomRank: 1)
!637 = !{}
!638 = !DILocation(line: 544, column: 44, scope: !471, inlinedAt: !639, atomGroup: 1, atomRank: 2)
!639 = distinct !DILocation(line: 133, column: 21, scope: !628)
!640 = !DILocation(line: 544, column: 18, scope: !471, inlinedAt: !639)
!641 = !DILocation(line: 544, column: 26, scope: !471, inlinedAt: !639, atomGroup: 1, atomRank: 1)
!642 = !DILocation(line: 134, column: 68, scope: !628)
!643 = !DILocation(line: 134, column: 62, scope: !628)
!644 = !DILocation(line: 134, column: 21, scope: !628)
!645 = !DILocation(line: 135, column: 17, scope: !628)
!646 = !DILocation(line: 136, column: 64, scope: !618)
!647 = !DILocation(line: 136, column: 51, scope: !618, atomGroup: 7, atomRank: 3)
!648 = !DILocation(line: 136, column: 24, scope: !618, atomGroup: 7, atomRank: 2)
!649 = !DILocation(line: 137, column: 27, scope: !619, atomGroup: 8, atomRank: 1)
!650 = !DILocation(line: 137, column: 13, scope: !618, atomGroup: 9, atomRank: 1)
!651 = distinct !{!651, !652, !653}
!652 = !DILocation(line: 129, column: 13, scope: !619)
!653 = !DILocation(line: 137, column: 31, scope: !619)
!654 = !DILocation(line: 138, column: 25, scope: !619, atomGroup: 10, atomRank: 1)
!655 = !DILocation(line: 139, column: 9, scope: !619)
!656 = !DILocation(line: 141, column: 1, scope: !601, atomGroup: 11, atomRank: 1)
!657 = !DILocation(line: 0, scope: !440)
!658 = !DILocation(line: 698, column: 41, scope: !440, atomGroup: 1, atomRank: 2)
!659 = !DILocation(line: 701, column: 19, scope: !440)
!660 = !DILocation(line: 701, column: 27, scope: !440, atomGroup: 61, atomRank: 1)
!661 = !DILocation(line: 701, column: 5, scope: !440, atomGroup: 62, atomRank: 1)
!662 = !DILocation(line: 702, column: 20, scope: !454)
!663 = !DILocation(line: 702, column: 23, scope: !454, atomGroup: 96, atomRank: 2)
!664 = !DILocation(line: 702, column: 23, scope: !454, atomGroup: 96, atomRank: 1)
!665 = !DILocation(line: 701, column: 27, scope: !440, atomGroup: 3, atomRank: 1)
!666 = !DILocation(line: 701, column: 5, scope: !440, atomGroup: 4, atomRank: 1)
!667 = distinct !{!667, !668, !669}
!668 = !DILocation(line: 701, column: 5, scope: !440)
!669 = !DILocation(line: 707, column: 5, scope: !440)
!670 = !DILocation(line: 706, column: 14, scope: !455, atomGroup: 8, atomRank: 2)
!671 = !DILocation(line: 702, column: 23, scope: !454, atomGroup: 5, atomRank: 2)
!672 = !DILocation(line: 702, column: 23, scope: !454, atomGroup: 5, atomRank: 1)
!673 = !DILocation(line: 708, column: 5, scope: !440, atomGroup: 10, atomRank: 1)
!674 = !DILocation(line: 544, column: 28, scope: !471)
!675 = !DILocation(line: 544, column: 41, scope: !471)
!676 = !DILocation(line: 544, column: 44, scope: !471, atomGroup: 1, atomRank: 2)
!677 = !DILocation(line: 544, column: 18, scope: !471)
!678 = !DILocation(line: 544, column: 26, scope: !471, atomGroup: 1, atomRank: 1)
!679 = !DILocation(line: 545, column: 1, scope: !471, atomGroup: 2, atomRank: 1)
!680 = !DILocation(line: 0, scope: !269)
!681 = !DILocation(line: 750, column: 5, scope: !269)
!682 = !DILocation(line: 751, column: 5, scope: !269)
!683 = !DILocation(line: 752, column: 1, scope: !269, atomGroup: 1, atomRank: 1)
!684 = !DILocation(line: 0, scope: !279)
!685 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !686, atomGroup: 1, atomRank: 3)
!686 = distinct !DILocation(line: 389, column: 36, scope: !279)
!687 = !DILocation(line: 0, scope: !286)
!688 = !DILocation(line: 390, column: 93, scope: !286)
!689 = !DILocation(line: 0, scope: !298, inlinedAt: !690)
!690 = distinct !DILocation(line: 390, column: 70, scope: !286)
!691 = !DILocation(line: 653, column: 15, scope: !298, inlinedAt: !690, atomGroup: 1, atomRank: 2)
!692 = !DILocation(line: 390, column: 99, scope: !286, atomGroup: 2, atomRank: 2)
!693 = !DILocation(line: 0, scope: !305, inlinedAt: !694)
!694 = distinct !DILocation(line: 392, column: 18, scope: !279)
!695 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !694, atomGroup: 1, atomRank: 3)
!696 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !694, atomGroup: 57, atomRank: 1)
!697 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !694, atomGroup: 58, atomRank: 1)
!698 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !694)
!699 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !694, atomGroup: 5, atomRank: 2)
!700 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !694, atomGroup: 5, atomRank: 1)
!701 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !694, atomGroup: 8, atomRank: 3)
!702 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !694, atomGroup: 3, atomRank: 1)
!703 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !694, atomGroup: 4, atomRank: 1)
!704 = distinct !{!704, !705, !706}
!705 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !694)
!706 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !694)
!707 = !DILocation(line: 392, column: 5, scope: !279)
!708 = !DILocation(line: 393, column: 17, scope: !279, atomGroup: 5, atomRank: 1)
!709 = !DILocation(line: 394, column: 5, scope: !279, atomGroup: 7, atomRank: 1)
!710 = !DILocation(line: 0, scope: !380)
!711 = !DILocation(line: 0, scope: !305, inlinedAt: !712)
!712 = distinct !DILocation(line: 370, column: 37, scope: !380)
!713 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !712, atomGroup: 1, atomRank: 3)
!714 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !712, atomGroup: 57, atomRank: 1)
!715 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !712, atomGroup: 58, atomRank: 1)
!716 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !712)
!717 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !712, atomGroup: 5, atomRank: 2)
!718 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !712, atomGroup: 5, atomRank: 1)
!719 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !712, atomGroup: 8, atomRank: 3)
!720 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !712, atomGroup: 3, atomRank: 1)
!721 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !712, atomGroup: 4, atomRank: 1)
!722 = distinct !{!722, !723, !724}
!723 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !712)
!724 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !712)
!725 = !DILocation(line: 370, column: 37, scope: !380, atomGroup: 1, atomRank: 2)
!726 = !DILocation(line: 372, column: 14, scope: !403, atomGroup: 2, atomRank: 2)
!727 = !DILocation(line: 372, column: 14, scope: !403, atomGroup: 2, atomRank: 1)
!728 = !DILocation(line: 373, column: 15, scope: !406)
!729 = !DILocation(line: 373, column: 21, scope: !406, atomGroup: 3, atomRank: 1)
!730 = !DILocation(line: 374, column: 5, scope: !406)
!731 = !DILocation(line: 375, column: 1, scope: !380, atomGroup: 4, atomRank: 1)
!732 = !DILocation(line: 0, scope: !412)
!733 = !DILocation(line: 0, scope: !305, inlinedAt: !734)
!734 = distinct !DILocation(line: 307, column: 12, scope: !412)
!735 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !734, atomGroup: 1, atomRank: 3)
!736 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !734, atomGroup: 57, atomRank: 1)
!737 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !734, atomGroup: 58, atomRank: 1)
!738 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !734)
!739 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !734, atomGroup: 5, atomRank: 2)
!740 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !734, atomGroup: 5, atomRank: 1)
!741 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !734, atomGroup: 8, atomRank: 3)
!742 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !734, atomGroup: 3, atomRank: 1)
!743 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !734, atomGroup: 4, atomRank: 1)
!744 = distinct !{!744, !745, !746}
!745 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !734)
!746 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !734)
!747 = !DILocation(line: 307, column: 29, scope: !412, atomGroup: 1, atomRank: 3)
!748 = !DILocation(line: 307, column: 29, scope: !412, atomGroup: 1, atomRank: 2)
!749 = !DILocation(line: 307, column: 5, scope: !412, atomGroup: 1, atomRank: 1)
!750 = !DILocation(line: 0, scope: !510)
!751 = !DILocation(line: 658, column: 17, scope: !510)
!752 = !DILocation(line: 658, column: 17, scope: !510, atomGroup: 1, atomRank: 3)
!753 = !DILocation(line: 658, column: 17, scope: !510, atomGroup: 1, atomRank: 2)
!754 = !DILocation(line: 659, column: 59, scope: !510)
!755 = !DILocation(line: 659, column: 67, scope: !510, atomGroup: 2, atomRank: 3)
!756 = !DILocation(line: 659, column: 32, scope: !510, atomGroup: 2, atomRank: 2)
!757 = !DILocation(line: 662, column: 12, scope: !510)
!758 = !DILocation(line: 662, column: 41, scope: !510)
!759 = !DILocation(line: 662, column: 5, scope: !510, atomGroup: 63, atomRank: 1)
!760 = !DILocation(line: 662, column: 5, scope: !510, atomGroup: 64, atomRank: 1)
!761 = !DILocation(line: 663, column: 43, scope: !531)
!762 = !DILocation(line: 663, column: 50, scope: !531, atomGroup: 5, atomRank: 2)
!763 = !DILocation(line: 663, column: 50, scope: !531, atomGroup: 5, atomRank: 1)
!764 = !DILocation(line: 664, column: 17, scope: !536)
!765 = !DILocation(line: 665, column: 35, scope: !536)
!766 = !DILocation(line: 665, column: 25, scope: !536)
!767 = !DILocation(line: 664, column: 25, scope: !536, atomGroup: 6, atomRank: 2)
!768 = !DILocation(line: 666, column: 19, scope: !536, atomGroup: 8, atomRank: 2)
!769 = !DILocation(line: 667, column: 9, scope: !536)
!770 = !DILocation(line: 0, scope: !531)
!771 = !DILocation(line: 662, column: 5, scope: !510, atomGroup: 3, atomRank: 1)
!772 = !DILocation(line: 662, column: 5, scope: !510, atomGroup: 4, atomRank: 1)
!773 = distinct !{!773, !774, !775}
!774 = !DILocation(line: 662, column: 5, scope: !510)
!775 = !DILocation(line: 670, column: 5, scope: !510)
!776 = !DILocation(line: 671, column: 16, scope: !510)
!777 = !DILocation(line: 671, column: 24, scope: !510, atomGroup: 11, atomRank: 2)
!778 = !DILocation(line: 671, column: 5, scope: !510, atomGroup: 11, atomRank: 1)
!779 = distinct !DISubprogram(name: "Gsc_LoadFile", scope: !78, file: !78, line: 227, type: !780, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !783, keyInstructions: true)
!780 = !DISubroutineType(types: !781)
!781 = !{!17, !782}
!782 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!783 = !{!784, !785, !786, !787, !788}
!784 = !DILocalVariable(name: "file", arg: 1, scope: !779, file: !78, line: 227, type: !782)
!785 = !DILocalVariable(name: "node", scope: !779, file: !78, line: 228, type: !57)
!786 = !DILocalVariable(name: "chunk", scope: !779, file: !78, line: 229, type: !23)
!787 = !DILocalVariable(name: "i", scope: !779, file: !78, line: 230, type: !28)
!788 = !DILocalVariable(name: "count", scope: !779, file: !78, line: 231, type: !28)
!789 = !DILocation(line: 0, scope: !779)
!790 = !DILocation(line: 233, column: 13, scope: !779, atomGroup: 1, atomRank: 2)
!791 = !DILocation(line: 234, column: 40, scope: !779)
!792 = !DILocation(line: 713, column: 39, scope: !793, inlinedAt: !797, atomGroup: 1, atomRank: 4)
!793 = distinct !DISubprogram(name: "Gsc_GetFreeFile", scope: !78, file: !78, line: 712, type: !794, scopeLine: 712, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!794 = !DISubroutineType(types: !795)
!795 = !{!796}
!796 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!797 = distinct !DILocation(line: 237, column: 12, scope: !779)
!798 = !DILocation(line: 237, column: 12, scope: !779, atomGroup: 8, atomRank: 2)
!799 = !DILocation(line: 238, column: 39, scope: !779)
!800 = !DILocalVariable(name: "serial", arg: 1, scope: !801, file: !78, line: 642, type: !17)
!801 = distinct !DISubprogram(name: "Gsc_MakeFileHandle", scope: !78, file: !78, line: 642, type: !280, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !802, keyInstructions: true)
!802 = !{!800}
!803 = !DILocation(line: 0, scope: !801, inlinedAt: !804)
!804 = distinct !DILocation(line: 238, column: 20, scope: !779)
!805 = !DILocation(line: 643, column: 19, scope: !801, inlinedAt: !804, atomGroup: 1, atomRank: 2)
!806 = !DILocation(line: 238, column: 11, scope: !779)
!807 = !DILocation(line: 238, column: 18, scope: !779, atomGroup: 9, atomRank: 1)
!808 = !DILocation(line: 239, column: 11, scope: !779)
!809 = !DILocation(line: 239, column: 22, scope: !779, atomGroup: 10, atomRank: 1)
!810 = !DILocation(line: 240, column: 19, scope: !779)
!811 = !DILocation(line: 240, column: 19, scope: !779, atomGroup: 11, atomRank: 2)
!812 = !DILocation(line: 240, column: 19, scope: !779, atomGroup: 11, atomRank: 1)
!813 = !DILocation(line: 241, column: 11, scope: !779)
!814 = !DILocation(line: 241, column: 16, scope: !779, atomGroup: 12, atomRank: 1)
!815 = !DILocation(line: 242, column: 79, scope: !779)
!816 = !DILocation(line: 242, column: 70, scope: !779, atomGroup: 13, atomRank: 2)
!817 = !DILocation(line: 243, column: 11, scope: !779)
!818 = !DILocation(line: 243, column: 16, scope: !779, atomGroup: 14, atomRank: 1)
!819 = !DILocation(line: 244, column: 74, scope: !779)
!820 = !DILocation(line: 244, column: 90, scope: !779)
!821 = !DILocation(line: 244, column: 79, scope: !779)
!822 = !DILocation(line: 244, column: 110, scope: !779)
!823 = !DILocation(line: 244, column: 99, scope: !779, atomGroup: 15, atomRank: 2)
!824 = !DILocation(line: 245, column: 11, scope: !779)
!825 = !DILocation(line: 245, column: 16, scope: !779, atomGroup: 16, atomRank: 1)
!826 = !DILocation(line: 246, column: 74, scope: !779)
!827 = !DILocation(line: 246, column: 90, scope: !779)
!828 = !DILocation(line: 246, column: 79, scope: !779)
!829 = !DILocation(line: 246, column: 110, scope: !779)
!830 = !DILocation(line: 246, column: 99, scope: !779, atomGroup: 17, atomRank: 2)
!831 = !DILocation(line: 247, column: 11, scope: !779)
!832 = !DILocation(line: 247, column: 16, scope: !779, atomGroup: 18, atomRank: 1)
!833 = !DILocalVariable(name: "file", arg: 1, scope: !834, file: !78, line: 717, type: !796)
!834 = distinct !DISubprogram(name: "Gsc_LinkFile", scope: !78, file: !78, line: 717, type: !835, scopeLine: 717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !837, keyInstructions: true)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !796}
!837 = !{!833}
!838 = !DILocation(line: 0, scope: !834, inlinedAt: !839)
!839 = distinct !DILocation(line: 248, column: 5, scope: !779)
!840 = !DILocation(line: 718, column: 5, scope: !834, inlinedAt: !839)
!841 = !DILocation(line: 719, column: 5, scope: !834, inlinedAt: !839)
!842 = !DILocation(line: 249, column: 18, scope: !779, atomGroup: 20, atomRank: 2)
!843 = !DILocation(line: 249, column: 5, scope: !779, atomGroup: 20, atomRank: 1)
!844 = !DILocation(line: 713, column: 39, scope: !793, atomGroup: 1, atomRank: 4)
!845 = !DILocation(line: 713, column: 5, scope: !793, atomGroup: 1, atomRank: 1)
!846 = !DILocation(line: 0, scope: !801)
!847 = !DILocation(line: 643, column: 19, scope: !801, atomGroup: 1, atomRank: 2)
!848 = !DILocation(line: 643, column: 5, scope: !801, atomGroup: 1, atomRank: 1)
!849 = !DILocation(line: 0, scope: !834)
!850 = !DILocation(line: 718, column: 5, scope: !834)
!851 = !DILocation(line: 719, column: 5, scope: !834)
!852 = !DILocation(line: 720, column: 1, scope: !834, atomGroup: 1, atomRank: 1)
!853 = distinct !DISubprogram(name: "Gsc_UnloadFile", scope: !78, file: !78, line: 253, type: !381, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !854, keyInstructions: true)
!854 = !{!855, !856}
!855 = !DILocalVariable(name: "handle", arg: 1, scope: !853, file: !78, line: 253, type: !17)
!856 = !DILocalVariable(name: "file", scope: !853, file: !78, line: 254, type: !57)
!857 = !DILocation(line: 0, scope: !853)
!858 = !DILocalVariable(name: "handle", arg: 1, scope: !859, file: !78, line: 262, type: !17)
!859 = distinct !DISubprogram(name: "Gsc_FindFile", scope: !78, file: !78, line: 262, type: !860, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !862, keyInstructions: true)
!860 = !DISubroutineType(types: !861)
!861 = !{!796, !17}
!862 = !{!858, !863, !864}
!863 = !DILocalVariable(name: "file", scope: !859, file: !78, line: 263, type: !57)
!864 = !DILocalVariable(name: "found", scope: !859, file: !78, line: 264, type: !57)
!865 = !DILocation(line: 0, scope: !859, inlinedAt: !866)
!866 = distinct !DILocation(line: 254, column: 37, scope: !853)
!867 = !DILocation(line: 266, column: 39, scope: !859, inlinedAt: !866, atomGroup: 1, atomRank: 3)
!868 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !866, atomGroup: 53, atomRank: 1)
!869 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !866, atomGroup: 54, atomRank: 1)
!870 = !DILocation(line: 269, column: 19, scope: !871, inlinedAt: !866)
!871 = distinct !DILexicalBlock(scope: !872, file: !78, line: 269, column: 13)
!872 = distinct !DILexicalBlock(scope: !859, file: !78, line: 268, column: 23)
!873 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !866, atomGroup: 5, atomRank: 2)
!874 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !866, atomGroup: 5, atomRank: 1)
!875 = !DILocation(line: 273, column: 43, scope: !872, inlinedAt: !866, atomGroup: 8, atomRank: 3)
!876 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !866, atomGroup: 3, atomRank: 1)
!877 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !866, atomGroup: 4, atomRank: 1)
!878 = distinct !{!878, !879, !880}
!879 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !866)
!880 = !DILocation(line: 274, column: 5, scope: !859, inlinedAt: !866)
!881 = !DILocation(line: 254, column: 37, scope: !853, atomGroup: 1, atomRank: 2)
!882 = !DILocation(line: 256, column: 14, scope: !883, atomGroup: 2, atomRank: 2)
!883 = distinct !DILexicalBlock(scope: !853, file: !78, line: 256, column: 9)
!884 = !DILocation(line: 256, column: 14, scope: !883, atomGroup: 2, atomRank: 1)
!885 = !DILocation(line: 257, column: 9, scope: !886)
!886 = distinct !DILexicalBlock(scope: !883, file: !78, line: 256, column: 20)
!887 = !DILocation(line: 258, column: 5, scope: !886)
!888 = !DILocation(line: 259, column: 1, scope: !853, atomGroup: 3, atomRank: 1)
!889 = !DILocation(line: 0, scope: !859)
!890 = !DILocation(line: 266, column: 39, scope: !859, atomGroup: 1, atomRank: 3)
!891 = !DILocation(line: 268, column: 17, scope: !859, atomGroup: 53, atomRank: 1)
!892 = !DILocation(line: 268, column: 5, scope: !859, atomGroup: 54, atomRank: 1)
!893 = !DILocation(line: 269, column: 19, scope: !871)
!894 = !DILocation(line: 269, column: 26, scope: !871, atomGroup: 5, atomRank: 2)
!895 = !DILocation(line: 269, column: 26, scope: !871, atomGroup: 5, atomRank: 1)
!896 = !DILocation(line: 273, column: 43, scope: !872, atomGroup: 8, atomRank: 3)
!897 = !DILocation(line: 268, column: 17, scope: !859, atomGroup: 3, atomRank: 1)
!898 = !DILocation(line: 268, column: 5, scope: !859, atomGroup: 4, atomRank: 1)
!899 = distinct !{!899, !900, !901}
!900 = !DILocation(line: 268, column: 5, scope: !859)
!901 = !DILocation(line: 274, column: 5, scope: !859)
!902 = !DILocation(line: 275, column: 5, scope: !859, atomGroup: 10, atomRank: 1)
!903 = distinct !DISubprogram(name: "Gsc_FreeFile", scope: !78, file: !78, line: 723, type: !835, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !904, keyInstructions: true)
!904 = !{!905, !906, !907}
!905 = !DILocalVariable(name: "file", arg: 1, scope: !903, file: !78, line: 723, type: !796)
!906 = !DILocalVariable(name: "task", scope: !903, file: !78, line: 724, type: !3)
!907 = !DILocalVariable(name: "next", scope: !903, file: !78, line: 725, type: !3)
!908 = !DILocation(line: 0, scope: !903)
!909 = !DILocation(line: 727, column: 44, scope: !903, atomGroup: 1, atomRank: 3)
!910 = !DILocation(line: 727, column: 78, scope: !911, atomGroup: 72, atomRank: 1)
!911 = distinct !DILexicalBlock(scope: !903, file: !78, line: 727, column: 5)
!912 = !DILocation(line: 727, column: 5, scope: !903, atomGroup: 73, atomRank: 1)
!913 = !DILocation(line: 728, column: 43, scope: !914, atomGroup: 4, atomRank: 3)
!914 = distinct !DILexicalBlock(scope: !911, file: !78, line: 727, column: 97)
!915 = !DILocation(line: 729, column: 37, scope: !916)
!916 = distinct !DILexicalBlock(scope: !914, file: !78, line: 729, column: 13)
!917 = !DILocation(line: 0, scope: !298, inlinedAt: !918)
!918 = distinct !DILocation(line: 729, column: 13, scope: !916)
!919 = !DILocation(line: 653, column: 15, scope: !298, inlinedAt: !918, atomGroup: 1, atomRank: 2)
!920 = !DILocation(line: 729, column: 50, scope: !916)
!921 = !DILocation(line: 729, column: 41, scope: !916, atomGroup: 5, atomRank: 2)
!922 = !DILocation(line: 729, column: 41, scope: !916, atomGroup: 5, atomRank: 1)
!923 = !DILocation(line: 0, scope: !269, inlinedAt: !924)
!924 = distinct !DILocation(line: 730, column: 13, scope: !925)
!925 = distinct !DILexicalBlock(scope: !916, file: !78, line: 729, column: 58)
!926 = !DILocation(line: 750, column: 5, scope: !269, inlinedAt: !924)
!927 = !DILocation(line: 751, column: 5, scope: !269, inlinedAt: !924)
!928 = !DILocation(line: 731, column: 9, scope: !925)
!929 = !DILocation(line: 727, column: 78, scope: !911, atomGroup: 2, atomRank: 1)
!930 = !DILocation(line: 727, column: 5, scope: !903, atomGroup: 3, atomRank: 1)
!931 = distinct !{!931, !932, !933}
!932 = !DILocation(line: 727, column: 5, scope: !903)
!933 = !DILocation(line: 732, column: 5, scope: !903)
!934 = !DILocation(line: 733, column: 5, scope: !903)
!935 = !DILocation(line: 734, column: 5, scope: !903)
!936 = !DILocation(line: 735, column: 1, scope: !903, atomGroup: 8, atomRank: 1)
!937 = distinct !DISubprogram(name: "Gsc_IsFileLoaded", scope: !78, file: !78, line: 279, type: !280, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !938, keyInstructions: true)
!938 = !{!939}
!939 = !DILocalVariable(name: "handle", arg: 1, scope: !937, file: !78, line: 279, type: !17)
!940 = !DILocation(line: 0, scope: !937)
!941 = !DILocation(line: 0, scope: !859, inlinedAt: !942)
!942 = distinct !DILocation(line: 280, column: 12, scope: !937)
!943 = !DILocation(line: 266, column: 39, scope: !859, inlinedAt: !942, atomGroup: 1, atomRank: 3)
!944 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !942, atomGroup: 53, atomRank: 1)
!945 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !942, atomGroup: 54, atomRank: 1)
!946 = !DILocation(line: 269, column: 19, scope: !871, inlinedAt: !942)
!947 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !942, atomGroup: 5, atomRank: 2)
!948 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !942, atomGroup: 5, atomRank: 1)
!949 = !DILocation(line: 273, column: 43, scope: !872, inlinedAt: !942, atomGroup: 8, atomRank: 3)
!950 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !942, atomGroup: 3, atomRank: 1)
!951 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !942, atomGroup: 4, atomRank: 1)
!952 = distinct !{!952, !953, !954}
!953 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !942)
!954 = !DILocation(line: 274, column: 5, scope: !859, inlinedAt: !942)
!955 = !DILocation(line: 280, column: 33, scope: !937, atomGroup: 1, atomRank: 3)
!956 = !DILocation(line: 280, column: 33, scope: !937, atomGroup: 1, atomRank: 2)
!957 = !DILocation(line: 280, column: 5, scope: !937, atomGroup: 1, atomRank: 1)
!958 = distinct !DISubprogram(name: "Gsc_GetFileCount", scope: !78, file: !78, line: 284, type: !959, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!959 = !DISubroutineType(types: !960)
!960 = !{!17}
!961 = !DILocation(line: 285, column: 12, scope: !958, atomGroup: 1, atomRank: 2)
!962 = !DILocation(line: 285, column: 5, scope: !958, atomGroup: 1, atomRank: 1)
!963 = !DISubprogram(name: "List_GetCount", scope: !10, file: !10, line: 40, type: !964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!964 = !DISubroutineType(types: !965)
!965 = !{!17, !166}
!966 = distinct !DISubprogram(name: "Gsc_GetTaskCount", scope: !78, file: !78, line: 311, type: !959, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!967 = !DILocation(line: 312, column: 12, scope: !966, atomGroup: 1, atomRank: 2)
!968 = !DILocation(line: 312, column: 5, scope: !966, atomGroup: 1, atomRank: 1)
!969 = distinct !DISubprogram(name: "Gsc_GetTaskTime", scope: !78, file: !78, line: 316, type: !280, scopeLine: 316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !970, keyInstructions: true)
!970 = !{!971, !972, !973}
!971 = !DILocalVariable(name: "id", arg: 1, scope: !969, file: !78, line: 316, type: !17)
!972 = !DILocalVariable(name: "task", scope: !969, file: !78, line: 317, type: !3)
!973 = !DILocalVariable(name: "time", scope: !969, file: !78, line: 318, type: !17)
!974 = !DILocation(line: 0, scope: !969)
!975 = !DILocation(line: 0, scope: !305, inlinedAt: !976)
!976 = distinct !DILocation(line: 317, column: 37, scope: !969)
!977 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !976, atomGroup: 1, atomRank: 3)
!978 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !976, atomGroup: 57, atomRank: 1)
!979 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !976, atomGroup: 58, atomRank: 1)
!980 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !976)
!981 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !976, atomGroup: 5, atomRank: 2)
!982 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !976, atomGroup: 5, atomRank: 1)
!983 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !976, atomGroup: 8, atomRank: 3)
!984 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !976, atomGroup: 3, atomRank: 1)
!985 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !976, atomGroup: 4, atomRank: 1)
!986 = distinct !{!986, !987, !988}
!987 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !976)
!988 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !976)
!989 = !DILocation(line: 317, column: 37, scope: !969, atomGroup: 1, atomRank: 2)
!990 = !DILocation(line: 320, column: 14, scope: !991, atomGroup: 3, atomRank: 2)
!991 = distinct !DILexicalBlock(scope: !969, file: !78, line: 320, column: 9)
!992 = !DILocation(line: 320, column: 14, scope: !991, atomGroup: 3, atomRank: 1)
!993 = !DILocation(line: 321, column: 22, scope: !994)
!994 = distinct !DILexicalBlock(scope: !991, file: !78, line: 320, column: 20)
!995 = !DILocation(line: 321, column: 22, scope: !994, atomGroup: 4, atomRank: 2)
!996 = !DILocation(line: 322, column: 5, scope: !994)
!997 = !DILocation(line: 323, column: 5, scope: !969, atomGroup: 6, atomRank: 1)
!998 = distinct !DISubprogram(name: "Gsc_StartMain", scope: !78, file: !78, line: 327, type: !280, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !999, keyInstructions: true)
!999 = !{!1000}
!1000 = !DILocalVariable(name: "handle", arg: 1, scope: !998, file: !78, line: 327, type: !17)
!1001 = !DILocation(line: 0, scope: !998)
!1002 = !DILocation(line: 328, column: 12, scope: !998, atomGroup: 1, atomRank: 2)
!1003 = !DILocation(line: 328, column: 5, scope: !998, atomGroup: 1, atomRank: 1)
!1004 = distinct !DISubprogram(name: "Gsc_StartAction", scope: !78, file: !78, line: 341, type: !1005, scopeLine: 341, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1007, keyInstructions: true)
!1005 = !DISubroutineType(types: !1006)
!1006 = !{!17, !17, !17}
!1007 = !{!1008, !1009, !1010, !1011}
!1008 = !DILocalVariable(name: "handle", arg: 1, scope: !1004, file: !78, line: 341, type: !17)
!1009 = !DILocalVariable(name: "action", arg: 2, scope: !1004, file: !78, line: 341, type: !17)
!1010 = !DILocalVariable(name: "file", scope: !1004, file: !78, line: 342, type: !57)
!1011 = !DILocalVariable(name: "task", scope: !1004, file: !78, line: 343, type: !3)
!1012 = !DILocation(line: 0, scope: !1004)
!1013 = !DILocation(line: 0, scope: !859, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 342, column: 37, scope: !1004)
!1015 = !DILocation(line: 266, column: 39, scope: !859, inlinedAt: !1014, atomGroup: 1, atomRank: 3)
!1016 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1014, atomGroup: 53, atomRank: 1)
!1017 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1014, atomGroup: 54, atomRank: 1)
!1018 = !DILocation(line: 269, column: 19, scope: !871, inlinedAt: !1014)
!1019 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1014, atomGroup: 5, atomRank: 2)
!1020 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1014, atomGroup: 5, atomRank: 1)
!1021 = !DILocation(line: 342, column: 37, scope: !1004, atomGroup: 1, atomRank: 2)
!1022 = !DILocation(line: 273, column: 43, scope: !872, inlinedAt: !1014, atomGroup: 8, atomRank: 3)
!1023 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1014, atomGroup: 3, atomRank: 1)
!1024 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1014, atomGroup: 4, atomRank: 1)
!1025 = distinct !{!1025, !1026, !1027}
!1026 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1014)
!1027 = !DILocation(line: 274, column: 5, scope: !859, inlinedAt: !1014)
!1028 = !DILocation(line: 739, column: 39, scope: !1029, inlinedAt: !1030, atomGroup: 1, atomRank: 4)
!1029 = distinct !DISubprogram(name: "Gsc_GetFreeTask", scope: !78, file: !78, line: 738, type: !292, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1030 = distinct !DILocation(line: 343, column: 37, scope: !1004)
!1031 = !DILocation(line: 343, column: 37, scope: !1004, atomGroup: 2, atomRank: 2)
!1032 = !DILocation(line: 345, column: 11, scope: !1004)
!1033 = !DILocation(line: 345, column: 18, scope: !1004, atomGroup: 3, atomRank: 1)
!1034 = !DILocation(line: 346, column: 45, scope: !1004)
!1035 = !DILocalVariable(name: "handle", arg: 1, scope: !1036, file: !78, line: 647, type: !17)
!1036 = distinct !DISubprogram(name: "Gsc_MakeTaskId", scope: !78, file: !78, line: 647, type: !1005, scopeLine: 647, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1037, keyInstructions: true)
!1037 = !{!1035, !1038}
!1038 = !DILocalVariable(name: "serial", arg: 2, scope: !1036, file: !78, line: 647, type: !17)
!1039 = !DILocation(line: 0, scope: !1036, inlinedAt: !1040)
!1040 = distinct !DILocation(line: 346, column: 16, scope: !1004)
!1041 = !DILocation(line: 648, column: 29, scope: !1036, inlinedAt: !1040)
!1042 = !DILocation(line: 648, column: 19, scope: !1036, inlinedAt: !1040, atomGroup: 1, atomRank: 2)
!1043 = !DILocation(line: 346, column: 11, scope: !1004)
!1044 = !DILocation(line: 346, column: 14, scope: !1004, atomGroup: 4, atomRank: 1)
!1045 = !DILocation(line: 347, column: 21, scope: !1004)
!1046 = !DILocation(line: 347, column: 21, scope: !1004, atomGroup: 5, atomRank: 2)
!1047 = !DILocation(line: 347, column: 21, scope: !1004, atomGroup: 5, atomRank: 1)
!1048 = !DILocation(line: 348, column: 24, scope: !1004)
!1049 = !DILocation(line: 348, column: 24, scope: !1004, atomGroup: 6, atomRank: 2)
!1050 = !DILocation(line: 348, column: 11, scope: !1004)
!1051 = !DILocation(line: 348, column: 16, scope: !1004, atomGroup: 6, atomRank: 1)
!1052 = !DILocation(line: 349, column: 37, scope: !1004)
!1053 = !DILocation(line: 349, column: 31, scope: !1004)
!1054 = !DILocalVariable(name: "code", arg: 1, scope: !1055, file: !78, line: 755, type: !782)
!1055 = distinct !DISubprogram(name: "Gsc_FindAction", scope: !78, file: !78, line: 755, type: !1056, scopeLine: 755, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1058, keyInstructions: true)
!1056 = !DISubroutineType(types: !1057)
!1057 = !{!513, !782, !17, !17}
!1058 = !{!1054, !1059, !1060, !1061, !1062}
!1059 = !DILocalVariable(name: "action", arg: 2, scope: !1055, file: !78, line: 755, type: !17)
!1060 = !DILocalVariable(name: "unused", arg: 3, scope: !1055, file: !78, line: 755, type: !17)
!1061 = !DILocalVariable(name: "chunk", scope: !1055, file: !78, line: 756, type: !23)
!1062 = !DILocalVariable(name: "found", scope: !1055, file: !78, line: 757, type: !34)
!1063 = !DILocation(line: 0, scope: !1055, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 349, column: 16, scope: !1004)
!1065 = !DILocation(line: 756, column: 103, scope: !1055, inlinedAt: !1064)
!1066 = !DILocation(line: 756, column: 95, scope: !1055, inlinedAt: !1064, atomGroup: 1, atomRank: 2)
!1067 = !DILocation(line: 759, column: 23, scope: !1055, inlinedAt: !1064)
!1068 = !DILocation(line: 759, column: 150, scope: !1055, inlinedAt: !1064, atomGroup: 55, atomRank: 1)
!1069 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1064, atomGroup: 56, atomRank: 1)
!1070 = !DILocation(line: 760, column: 20, scope: !1071, inlinedAt: !1064)
!1071 = distinct !DILexicalBlock(scope: !1072, file: !78, line: 760, column: 13)
!1072 = distinct !DILexicalBlock(scope: !1055, file: !78, line: 759, column: 165)
!1073 = !DILocation(line: 760, column: 24, scope: !1071, inlinedAt: !1064, atomGroup: 5, atomRank: 2)
!1074 = !DILocation(line: 760, column: 24, scope: !1071, inlinedAt: !1064, atomGroup: 5, atomRank: 1)
!1075 = !DILocation(line: 761, column: 82, scope: !1076, inlinedAt: !1064)
!1076 = distinct !DILexicalBlock(scope: !1071, file: !78, line: 760, column: 35)
!1077 = !DILocation(line: 761, column: 73, scope: !1076, inlinedAt: !1064, atomGroup: 6, atomRank: 2)
!1078 = !DILocation(line: 762, column: 13, scope: !1076, inlinedAt: !1064, atomGroup: 7, atomRank: 1)
!1079 = !DILocation(line: 764, column: 78, scope: !1072, inlinedAt: !1064)
!1080 = !DILocation(line: 764, column: 94, scope: !1072, inlinedAt: !1064)
!1081 = !DILocation(line: 764, column: 83, scope: !1072, inlinedAt: !1064)
!1082 = !DILocation(line: 764, column: 114, scope: !1072, inlinedAt: !1064)
!1083 = !DILocation(line: 764, column: 103, scope: !1072, inlinedAt: !1064, atomGroup: 8, atomRank: 2)
!1084 = !DILocation(line: 759, column: 150, scope: !1055, inlinedAt: !1064, atomGroup: 3, atomRank: 1)
!1085 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1064, atomGroup: 4, atomRank: 1)
!1086 = distinct !{!1086, !1087, !1088}
!1087 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1064)
!1088 = !DILocation(line: 765, column: 5, scope: !1055, inlinedAt: !1064)
!1089 = !DILocation(line: 349, column: 11, scope: !1004)
!1090 = !DILocation(line: 349, column: 14, scope: !1004, atomGroup: 7, atomRank: 1)
!1091 = !DILocation(line: 350, column: 11, scope: !1004)
!1092 = !DILocation(line: 350, column: 19, scope: !1004, atomGroup: 8, atomRank: 1)
!1093 = !DILocation(line: 351, column: 11, scope: !1004)
!1094 = !DILocation(line: 351, column: 17, scope: !1004, atomGroup: 9, atomRank: 1)
!1095 = !DILocation(line: 352, column: 11, scope: !1004)
!1096 = !DILocation(line: 352, column: 16, scope: !1004, atomGroup: 10, atomRank: 1)
!1097 = !DILocation(line: 353, column: 11, scope: !1004)
!1098 = !DILocation(line: 353, column: 17, scope: !1004, atomGroup: 11, atomRank: 1)
!1099 = !DILocation(line: 354, column: 11, scope: !1004)
!1100 = !DILocation(line: 354, column: 17, scope: !1004, atomGroup: 12, atomRank: 1)
!1101 = !DILocalVariable(name: "task", arg: 1, scope: !1102, file: !78, line: 743, type: !250)
!1102 = distinct !DISubprogram(name: "Gsc_LinkTask", scope: !78, file: !78, line: 743, type: !248, scopeLine: 743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1103, keyInstructions: true)
!1103 = !{!1101}
!1104 = !DILocation(line: 0, scope: !1102, inlinedAt: !1105)
!1105 = distinct !DILocation(line: 355, column: 5, scope: !1004)
!1106 = !DILocation(line: 744, column: 5, scope: !1102, inlinedAt: !1105)
!1107 = !DILocation(line: 745, column: 5, scope: !1102, inlinedAt: !1105)
!1108 = !DILocation(line: 356, column: 18, scope: !1004, atomGroup: 14, atomRank: 2)
!1109 = !DILocation(line: 356, column: 5, scope: !1004, atomGroup: 14, atomRank: 1)
!1110 = distinct !DISubprogram(name: "Gsc_RunAction", scope: !78, file: !78, line: 332, type: !1111, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1113, keyInstructions: true)
!1111 = !DISubroutineType(types: !1112)
!1112 = !{null, !17, !17}
!1113 = !{!1114, !1115, !1116}
!1114 = !DILocalVariable(name: "handle", arg: 1, scope: !1110, file: !78, line: 332, type: !17)
!1115 = !DILocalVariable(name: "action", arg: 2, scope: !1110, file: !78, line: 332, type: !17)
!1116 = !DILocalVariable(name: "id", scope: !1110, file: !78, line: 333, type: !17)
!1117 = !DILocation(line: 0, scope: !1110)
!1118 = !DILocation(line: 333, column: 14, scope: !1110, atomGroup: 1, atomRank: 2)
!1119 = !DILocation(line: 335, column: 5, scope: !1110)
!1120 = !DILocation(line: 0, scope: !412, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 335, column: 12, scope: !1110)
!1122 = !DILocation(line: 0, scope: !305, inlinedAt: !1123)
!1123 = distinct !DILocation(line: 307, column: 12, scope: !412, inlinedAt: !1121)
!1124 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !1123, atomGroup: 1, atomRank: 3)
!1125 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1123, atomGroup: 57, atomRank: 1)
!1126 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1123, atomGroup: 58, atomRank: 1)
!1127 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !1123)
!1128 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1123, atomGroup: 5, atomRank: 2)
!1129 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1123, atomGroup: 5, atomRank: 1)
!1130 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !1123, atomGroup: 8, atomRank: 3)
!1131 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1123, atomGroup: 3, atomRank: 1)
!1132 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1123, atomGroup: 4, atomRank: 1)
!1133 = distinct !{!1133, !1134, !1135}
!1134 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1123)
!1135 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !1123)
!1136 = !DILocation(line: 307, column: 29, scope: !412, inlinedAt: !1121, atomGroup: 1, atomRank: 3)
!1137 = !DILocation(line: 335, column: 5, scope: !1110, atomGroup: 3, atomRank: 1)
!1138 = !DILocation(line: 0, scope: !561, inlinedAt: !1139)
!1139 = distinct !DILocation(line: 336, column: 9, scope: !1140)
!1140 = distinct !DILexicalBlock(scope: !1110, file: !78, line: 335, column: 33)
!1141 = !DILocation(line: 116, column: 9, scope: !566, inlinedAt: !1139)
!1142 = !DILocation(line: 116, column: 9, scope: !566, inlinedAt: !1139, atomGroup: 1, atomRank: 2)
!1143 = !DILocation(line: 116, column: 9, scope: !566, inlinedAt: !1139, atomGroup: 1, atomRank: 1)
!1144 = !DILocation(line: 0, scope: !305, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 117, column: 22, scope: !571, inlinedAt: !1139)
!1146 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !1145, atomGroup: 1, atomRank: 3)
!1147 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1145, atomGroup: 57, atomRank: 1)
!1148 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1145, atomGroup: 58, atomRank: 1)
!1149 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !1145)
!1150 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1145, atomGroup: 5, atomRank: 2)
!1151 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1145, atomGroup: 5, atomRank: 1)
!1152 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !1145, atomGroup: 8, atomRank: 3)
!1153 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1145, atomGroup: 3, atomRank: 1)
!1154 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1145, atomGroup: 4, atomRank: 1)
!1155 = distinct !{!1155, !1156, !1157}
!1156 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1145)
!1157 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !1145)
!1158 = !DILocation(line: 117, column: 9, scope: !571, inlinedAt: !1139)
!1159 = !DILocation(line: 118, column: 5, scope: !571, inlinedAt: !1139)
!1160 = !DILocation(line: 338, column: 1, scope: !1110, atomGroup: 4, atomRank: 1)
!1161 = !DILocation(line: 739, column: 39, scope: !1029, atomGroup: 1, atomRank: 4)
!1162 = !DILocation(line: 739, column: 5, scope: !1029, atomGroup: 1, atomRank: 1)
!1163 = !DILocation(line: 0, scope: !1036)
!1164 = !DILocation(line: 648, column: 29, scope: !1036)
!1165 = !DILocation(line: 648, column: 19, scope: !1036, atomGroup: 1, atomRank: 2)
!1166 = !DILocation(line: 648, column: 5, scope: !1036, atomGroup: 1, atomRank: 1)
!1167 = !DILocation(line: 0, scope: !1055)
!1168 = !DILocation(line: 756, column: 68, scope: !1055)
!1169 = !DILocation(line: 756, column: 103, scope: !1055)
!1170 = !DILocation(line: 756, column: 95, scope: !1055, atomGroup: 1, atomRank: 2)
!1171 = !DILocation(line: 759, column: 23, scope: !1055)
!1172 = !DILocation(line: 759, column: 150, scope: !1055, atomGroup: 55, atomRank: 1)
!1173 = !DILocation(line: 759, column: 5, scope: !1055, atomGroup: 56, atomRank: 1)
!1174 = !DILocation(line: 760, column: 20, scope: !1071)
!1175 = !DILocation(line: 760, column: 24, scope: !1071, atomGroup: 5, atomRank: 2)
!1176 = !DILocation(line: 760, column: 24, scope: !1071, atomGroup: 5, atomRank: 1)
!1177 = !DILocation(line: 761, column: 82, scope: !1076)
!1178 = !DILocation(line: 761, column: 73, scope: !1076, atomGroup: 6, atomRank: 2)
!1179 = !DILocation(line: 762, column: 13, scope: !1076, atomGroup: 7, atomRank: 1)
!1180 = !DILocation(line: 764, column: 78, scope: !1072)
!1181 = !DILocation(line: 764, column: 94, scope: !1072)
!1182 = !DILocation(line: 764, column: 83, scope: !1072)
!1183 = !DILocation(line: 764, column: 114, scope: !1072)
!1184 = !DILocation(line: 764, column: 103, scope: !1072, atomGroup: 8, atomRank: 2)
!1185 = !DILocation(line: 759, column: 150, scope: !1055, atomGroup: 3, atomRank: 1)
!1186 = !DILocation(line: 759, column: 5, scope: !1055, atomGroup: 4, atomRank: 1)
!1187 = distinct !{!1187, !1188, !1189}
!1188 = !DILocation(line: 759, column: 5, scope: !1055)
!1189 = !DILocation(line: 765, column: 5, scope: !1055)
!1190 = !DILocation(line: 766, column: 12, scope: !1055, atomGroup: 10, atomRank: 2)
!1191 = !DILocation(line: 766, column: 5, scope: !1055, atomGroup: 10, atomRank: 1)
!1192 = !DILocation(line: 0, scope: !1102)
!1193 = !DILocation(line: 744, column: 5, scope: !1102)
!1194 = !DILocation(line: 745, column: 5, scope: !1102)
!1195 = !DILocation(line: 746, column: 1, scope: !1102, atomGroup: 1, atomRank: 1)
!1196 = distinct !DISubprogram(name: "Gsc_KillTask", scope: !78, file: !78, line: 360, type: !381, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1197, keyInstructions: true)
!1197 = !{!1198, !1199}
!1198 = !DILocalVariable(name: "id", arg: 1, scope: !1196, file: !78, line: 360, type: !17)
!1199 = !DILocalVariable(name: "task", scope: !1196, file: !78, line: 361, type: !3)
!1200 = !DILocation(line: 0, scope: !1196)
!1201 = !DILocation(line: 0, scope: !305, inlinedAt: !1202)
!1202 = distinct !DILocation(line: 361, column: 37, scope: !1196)
!1203 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !1202, atomGroup: 1, atomRank: 3)
!1204 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1202, atomGroup: 57, atomRank: 1)
!1205 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1202, atomGroup: 58, atomRank: 1)
!1206 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !1202)
!1207 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1202, atomGroup: 5, atomRank: 2)
!1208 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1202, atomGroup: 5, atomRank: 1)
!1209 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !1202, atomGroup: 8, atomRank: 3)
!1210 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1202, atomGroup: 3, atomRank: 1)
!1211 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1202, atomGroup: 4, atomRank: 1)
!1212 = distinct !{!1212, !1213, !1214}
!1213 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1202)
!1214 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !1202)
!1215 = !DILocation(line: 361, column: 37, scope: !1196, atomGroup: 1, atomRank: 2)
!1216 = !DILocation(line: 363, column: 14, scope: !1217, atomGroup: 2, atomRank: 2)
!1217 = distinct !DILexicalBlock(scope: !1196, file: !78, line: 363, column: 9)
!1218 = !DILocation(line: 363, column: 14, scope: !1217, atomGroup: 2, atomRank: 1)
!1219 = !DILocation(line: 0, scope: !269, inlinedAt: !1220)
!1220 = distinct !DILocation(line: 364, column: 9, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1217, file: !78, line: 363, column: 20)
!1222 = !DILocation(line: 750, column: 5, scope: !269, inlinedAt: !1220)
!1223 = !DILocation(line: 751, column: 5, scope: !269, inlinedAt: !1220)
!1224 = !DILocation(line: 365, column: 5, scope: !1221)
!1225 = !DILocation(line: 366, column: 1, scope: !1196, atomGroup: 3, atomRank: 1)
!1226 = distinct !DISubprogram(name: "Gsc_HasAction", scope: !78, file: !78, line: 378, type: !1005, scopeLine: 378, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1227, keyInstructions: true)
!1227 = !{!1228, !1229, !1230, !1232}
!1228 = !DILocalVariable(name: "handle", arg: 1, scope: !1226, file: !78, line: 378, type: !17)
!1229 = !DILocalVariable(name: "action", arg: 2, scope: !1226, file: !78, line: 378, type: !17)
!1230 = !DILocalVariable(name: "__r2l1", scope: !1231, file: !78, line: 379, type: !17)
!1231 = distinct !DILexicalBlock(scope: !1226, file: !78, line: 379, column: 13)
!1232 = !DILocalVariable(name: "__r2l2", scope: !1231, file: !78, line: 379, type: !23)
!1233 = !DILocation(line: 0, scope: !1226)
!1234 = !DILocation(line: 0, scope: !1231)
!1235 = !DILocation(line: 0, scope: !859, inlinedAt: !1236)
!1236 = distinct !DILocation(line: 379, column: 68, scope: !1231)
!1237 = !DILocation(line: 266, column: 39, scope: !859, inlinedAt: !1236, atomGroup: 1, atomRank: 3)
!1238 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1236, atomGroup: 53, atomRank: 1)
!1239 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1236, atomGroup: 54, atomRank: 1)
!1240 = !DILocation(line: 269, column: 19, scope: !871, inlinedAt: !1236)
!1241 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1236, atomGroup: 5, atomRank: 2)
!1242 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1236, atomGroup: 5, atomRank: 1)
!1243 = !DILocation(line: 273, column: 43, scope: !872, inlinedAt: !1236, atomGroup: 8, atomRank: 3)
!1244 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1236, atomGroup: 3, atomRank: 1)
!1245 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1236, atomGroup: 4, atomRank: 1)
!1246 = distinct !{!1246, !1247, !1248}
!1247 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1236)
!1248 = !DILocation(line: 274, column: 5, scope: !859, inlinedAt: !1236)
!1249 = !DILocation(line: 379, column: 90, scope: !1231)
!1250 = !DILocation(line: 379, column: 90, scope: !1231, atomGroup: 3, atomRank: 2)
!1251 = !DILocation(line: 379, column: 112, scope: !1231)
!1252 = !DILocation(line: 0, scope: !1055, inlinedAt: !1253)
!1253 = distinct !DILocation(line: 379, column: 97, scope: !1231)
!1254 = !DILocation(line: 756, column: 103, scope: !1055, inlinedAt: !1253)
!1255 = !DILocation(line: 756, column: 95, scope: !1055, inlinedAt: !1253, atomGroup: 1, atomRank: 2)
!1256 = !DILocation(line: 759, column: 23, scope: !1055, inlinedAt: !1253)
!1257 = !DILocation(line: 759, column: 150, scope: !1055, inlinedAt: !1253, atomGroup: 55, atomRank: 1)
!1258 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1253, atomGroup: 56, atomRank: 1)
!1259 = !DILocation(line: 760, column: 20, scope: !1071, inlinedAt: !1253)
!1260 = !DILocation(line: 760, column: 24, scope: !1071, inlinedAt: !1253, atomGroup: 5, atomRank: 2)
!1261 = !DILocation(line: 760, column: 24, scope: !1071, inlinedAt: !1253, atomGroup: 5, atomRank: 1)
!1262 = !DILocation(line: 761, column: 82, scope: !1076, inlinedAt: !1253)
!1263 = !DILocation(line: 761, column: 73, scope: !1076, inlinedAt: !1253, atomGroup: 6, atomRank: 2)
!1264 = !DILocation(line: 762, column: 13, scope: !1076, inlinedAt: !1253, atomGroup: 7, atomRank: 1)
!1265 = !DILocation(line: 764, column: 78, scope: !1072, inlinedAt: !1253)
!1266 = !DILocation(line: 764, column: 94, scope: !1072, inlinedAt: !1253)
!1267 = !DILocation(line: 764, column: 83, scope: !1072, inlinedAt: !1253)
!1268 = !DILocation(line: 764, column: 114, scope: !1072, inlinedAt: !1253)
!1269 = !DILocation(line: 764, column: 103, scope: !1072, inlinedAt: !1253, atomGroup: 8, atomRank: 2)
!1270 = !DILocation(line: 759, column: 150, scope: !1055, inlinedAt: !1253, atomGroup: 3, atomRank: 1)
!1271 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1253, atomGroup: 4, atomRank: 1)
!1272 = distinct !{!1272, !1273, !1274}
!1273 = !DILocation(line: 759, column: 5, scope: !1055, inlinedAt: !1253)
!1274 = !DILocation(line: 765, column: 5, scope: !1055, inlinedAt: !1253)
!1275 = !DILocation(line: 766, column: 12, scope: !1055, inlinedAt: !1253, atomGroup: 10, atomRank: 2)
!1276 = !DILocation(line: 379, column: 135, scope: !1226, atomGroup: 1, atomRank: 3)
!1277 = !DILocation(line: 379, column: 135, scope: !1226, atomGroup: 1, atomRank: 2)
!1278 = !DILocation(line: 379, column: 5, scope: !1226, atomGroup: 1, atomRank: 1)
!1279 = !DILocation(line: 384, column: 12, scope: !291, atomGroup: 1, atomRank: 3)
!1280 = !DILocation(line: 384, column: 12, scope: !291, atomGroup: 1, atomRank: 2)
!1281 = !DILocation(line: 384, column: 5, scope: !291, atomGroup: 1, atomRank: 1)
!1282 = !DILocation(line: 0, scope: !298)
!1283 = !DILocation(line: 653, column: 15, scope: !298, atomGroup: 1, atomRank: 2)
!1284 = !DILocation(line: 653, column: 5, scope: !298, atomGroup: 1, atomRank: 1)
!1285 = distinct !DISubprogram(name: "Gsc_GetCurrentTime", scope: !78, file: !78, line: 398, type: !959, scopeLine: 398, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1286 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !1287, atomGroup: 1, atomRank: 3)
!1287 = distinct !DILocation(line: 399, column: 28, scope: !1285)
!1288 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !1287, atomGroup: 1, atomRank: 2)
!1289 = !DILocation(line: 399, column: 50, scope: !1285)
!1290 = !DILocation(line: 0, scope: !969, inlinedAt: !1291)
!1291 = distinct !DILocation(line: 399, column: 12, scope: !1285)
!1292 = !DILocation(line: 0, scope: !305, inlinedAt: !1293)
!1293 = distinct !DILocation(line: 317, column: 37, scope: !969, inlinedAt: !1291)
!1294 = !DILocation(line: 293, column: 39, scope: !305, inlinedAt: !1293, atomGroup: 1, atomRank: 3)
!1295 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1293, atomGroup: 57, atomRank: 1)
!1296 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1293, atomGroup: 58, atomRank: 1)
!1297 = !DILocation(line: 296, column: 19, scope: !317, inlinedAt: !1293)
!1298 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1293, atomGroup: 5, atomRank: 2)
!1299 = !DILocation(line: 296, column: 22, scope: !317, inlinedAt: !1293, atomGroup: 5, atomRank: 1)
!1300 = !DILocation(line: 300, column: 43, scope: !318, inlinedAt: !1293, atomGroup: 8, atomRank: 3)
!1301 = !DILocation(line: 295, column: 17, scope: !305, inlinedAt: !1293, atomGroup: 3, atomRank: 1)
!1302 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1293, atomGroup: 4, atomRank: 1)
!1303 = distinct !{!1303, !1304, !1305}
!1304 = !DILocation(line: 295, column: 5, scope: !305, inlinedAt: !1293)
!1305 = !DILocation(line: 301, column: 5, scope: !305, inlinedAt: !1293)
!1306 = !DILocation(line: 317, column: 37, scope: !969, inlinedAt: !1291, atomGroup: 1, atomRank: 2)
!1307 = !DILocation(line: 320, column: 14, scope: !991, inlinedAt: !1291, atomGroup: 3, atomRank: 2)
!1308 = !DILocation(line: 320, column: 14, scope: !991, inlinedAt: !1291, atomGroup: 3, atomRank: 1)
!1309 = !DILocation(line: 321, column: 22, scope: !994, inlinedAt: !1291)
!1310 = !DILocation(line: 321, column: 22, scope: !994, inlinedAt: !1291, atomGroup: 4, atomRank: 2)
!1311 = !DILocation(line: 322, column: 5, scope: !994, inlinedAt: !1291)
!1312 = !DILocation(line: 399, column: 5, scope: !1285, atomGroup: 1, atomRank: 1)
!1313 = distinct !DISubprogram(name: "Gsc_IsCurrentBegun", scope: !78, file: !78, line: 403, type: !959, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1314 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !1315, atomGroup: 1, atomRank: 3)
!1315 = distinct !DILocation(line: 404, column: 12, scope: !1313)
!1316 = !DILocation(line: 384, column: 12, scope: !291, inlinedAt: !1315, atomGroup: 1, atomRank: 2)
!1317 = !DILocation(line: 404, column: 34, scope: !1313)
!1318 = !DILocation(line: 404, column: 40, scope: !1313, atomGroup: 1, atomRank: 2)
!1319 = !DILocation(line: 404, column: 5, scope: !1313, atomGroup: 1, atomRank: 1)
!1320 = distinct !DISubprogram(name: "Gsc_DumpFile", scope: !78, file: !78, line: 408, type: !381, scopeLine: 408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1321, keyInstructions: true)
!1321 = !{!1322}
!1322 = !DILocalVariable(name: "handle", arg: 1, scope: !1320, file: !78, line: 408, type: !17)
!1323 = !DILocation(line: 0, scope: !1320)
!1324 = !DILocation(line: 0, scope: !859, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 409, column: 22, scope: !1320)
!1326 = !DILocation(line: 266, column: 39, scope: !859, inlinedAt: !1325, atomGroup: 1, atomRank: 3)
!1327 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1325, atomGroup: 53, atomRank: 1)
!1328 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1325, atomGroup: 54, atomRank: 1)
!1329 = !DILocation(line: 269, column: 19, scope: !871, inlinedAt: !1325)
!1330 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1325, atomGroup: 5, atomRank: 2)
!1331 = !DILocation(line: 269, column: 26, scope: !871, inlinedAt: !1325, atomGroup: 5, atomRank: 1)
!1332 = !DILocation(line: 273, column: 43, scope: !872, inlinedAt: !1325, atomGroup: 8, atomRank: 3)
!1333 = !DILocation(line: 268, column: 17, scope: !859, inlinedAt: !1325, atomGroup: 3, atomRank: 1)
!1334 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1325, atomGroup: 4, atomRank: 1)
!1335 = distinct !{!1335, !1336, !1337}
!1336 = !DILocation(line: 268, column: 5, scope: !859, inlinedAt: !1325)
!1337 = !DILocation(line: 274, column: 5, scope: !859, inlinedAt: !1325)
!1338 = !DILocalVariable(name: "file", arg: 1, scope: !1339, file: !78, line: 450, type: !796)
!1339 = distinct !DISubprogram(name: "Gsc_DumpFileNode", scope: !78, file: !78, line: 450, type: !835, scopeLine: 450, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1340, keyInstructions: true)
!1340 = !{!1338, !1341, !1342, !1343}
!1341 = !DILocalVariable(name: "action", scope: !1339, file: !78, line: 451, type: !23)
!1342 = !DILocalVariable(name: "data", scope: !1339, file: !78, line: 452, type: !34)
!1343 = !DILocalVariable(name: "cmd", scope: !1339, file: !78, line: 453, type: !34)
!1344 = !DILocation(line: 0, scope: !1339, inlinedAt: !1345)
!1345 = distinct !DILocation(line: 409, column: 5, scope: !1320)
!1346 = !DILocation(line: 455, column: 71, scope: !1339, inlinedAt: !1345)
!1347 = !DILocation(line: 455, column: 90, scope: !1339, inlinedAt: !1345)
!1348 = !DILocation(line: 455, column: 76, scope: !1339, inlinedAt: !1345, atomGroup: 1, atomRank: 2)
!1349 = !DILocation(line: 457, column: 24, scope: !1339, inlinedAt: !1345)
!1350 = !DILocation(line: 457, column: 154, scope: !1339, inlinedAt: !1345, atomGroup: 80, atomRank: 1)
!1351 = !DILocation(line: 457, column: 5, scope: !1339, inlinedAt: !1345, atomGroup: 81, atomRank: 1)
!1352 = !DILocation(line: 458, column: 78, scope: !1353, inlinedAt: !1345)
!1353 = distinct !DILexicalBlock(scope: !1339, file: !78, line: 457, column: 169)
!1354 = !DILocation(line: 458, column: 68, scope: !1353, inlinedAt: !1345, atomGroup: 5, atomRank: 2)
!1355 = !DILocation(line: 459, column: 17, scope: !1353, inlinedAt: !1345)
!1356 = !DILocation(line: 459, column: 22, scope: !1353, inlinedAt: !1345)
!1357 = !DILocation(line: 459, column: 29, scope: !1353, inlinedAt: !1345, atomGroup: 78, atomRank: 1)
!1358 = !DILocation(line: 459, column: 9, scope: !1353, inlinedAt: !1345, atomGroup: 79, atomRank: 1)
!1359 = !DILocation(line: 460, column: 29, scope: !1360, inlinedAt: !1345)
!1360 = distinct !DILexicalBlock(scope: !1353, file: !78, line: 459, column: 35)
!1361 = !DILocalVariable(name: "cmd", arg: 1, scope: !1362, file: !78, line: 422, type: !513)
!1362 = distinct !DISubprogram(name: "Gsc_DumpCommand", scope: !78, file: !78, line: 422, type: !1363, scopeLine: 422, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1365, keyInstructions: true)
!1363 = !DISubroutineType(types: !1364)
!1364 = !{null, !513, !782}
!1365 = !{!1361, !1366, !1367, !1372}
!1366 = !DILocalVariable(name: "data", arg: 2, scope: !1362, file: !78, line: 422, type: !782)
!1367 = !DILocalVariable(name: "typeNames", scope: !1362, file: !78, line: 423, type: !1368)
!1368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1369, size: 160, elements: !1370)
!1369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!1370 = !{!1371}
!1371 = !DISubrange(count: 5)
!1372 = !DILocalVariable(name: "kind", scope: !1362, file: !78, line: 424, type: !17)
!1373 = !DILocation(line: 0, scope: !1362, inlinedAt: !1374)
!1374 = distinct !DILocation(line: 460, column: 13, scope: !1360, inlinedAt: !1345)
!1375 = distinct !DIAssignID()
!1376 = !DILocation(line: 426, column: 5, scope: !1362, inlinedAt: !1374)
!1377 = !DILocation(line: 445, column: 12, scope: !1378, inlinedAt: !1374, atomGroup: 14, atomRank: 2)
!1378 = distinct !DILexicalBlock(scope: !1362, file: !78, line: 426, column: 8)
!1379 = !DILocation(line: 446, column: 14, scope: !1362, inlinedAt: !1374)
!1380 = !DILocation(line: 446, column: 19, scope: !1362, inlinedAt: !1374)
!1381 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1374, atomGroup: 15, atomRank: 1)
!1382 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1374, atomGroup: 16, atomRank: 1)
!1383 = distinct !{!1383, !1376, !1384}
!1384 = !DILocation(line: 446, column: 22, scope: !1362, inlinedAt: !1374)
!1385 = !DILocation(line: 0, scope: !510, inlinedAt: !1386)
!1386 = distinct !DILocation(line: 461, column: 19, scope: !1360, inlinedAt: !1345)
!1387 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1386)
!1388 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1386, atomGroup: 1, atomRank: 3)
!1389 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1386, atomGroup: 1, atomRank: 2)
!1390 = !DILocation(line: 659, column: 59, scope: !510, inlinedAt: !1386)
!1391 = !DILocation(line: 659, column: 67, scope: !510, inlinedAt: !1386, atomGroup: 2, atomRank: 3)
!1392 = !DILocation(line: 659, column: 32, scope: !510, inlinedAt: !1386, atomGroup: 2, atomRank: 2)
!1393 = !DILocation(line: 662, column: 12, scope: !510, inlinedAt: !1386)
!1394 = !DILocation(line: 662, column: 41, scope: !510, inlinedAt: !1386)
!1395 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1386, atomGroup: 63, atomRank: 1)
!1396 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1386, atomGroup: 64, atomRank: 1)
!1397 = !DILocation(line: 663, column: 43, scope: !531, inlinedAt: !1386)
!1398 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1386, atomGroup: 5, atomRank: 2)
!1399 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1386, atomGroup: 5, atomRank: 1)
!1400 = !DILocation(line: 664, column: 17, scope: !536, inlinedAt: !1386)
!1401 = !DILocation(line: 665, column: 35, scope: !536, inlinedAt: !1386)
!1402 = !DILocation(line: 665, column: 25, scope: !536, inlinedAt: !1386)
!1403 = !DILocation(line: 664, column: 25, scope: !536, inlinedAt: !1386, atomGroup: 6, atomRank: 2)
!1404 = !DILocation(line: 666, column: 19, scope: !536, inlinedAt: !1386, atomGroup: 8, atomRank: 2)
!1405 = !DILocation(line: 667, column: 9, scope: !536, inlinedAt: !1386)
!1406 = !DILocation(line: 0, scope: !531, inlinedAt: !1386)
!1407 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1386, atomGroup: 3, atomRank: 1)
!1408 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1386, atomGroup: 4, atomRank: 1)
!1409 = distinct !{!1409, !1410, !1411}
!1410 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1386)
!1411 = !DILocation(line: 670, column: 5, scope: !510, inlinedAt: !1386)
!1412 = !DILocation(line: 671, column: 16, scope: !510, inlinedAt: !1386)
!1413 = !DILocation(line: 671, column: 24, scope: !510, inlinedAt: !1386, atomGroup: 11, atomRank: 2)
!1414 = !DILocation(line: 461, column: 19, scope: !1360, inlinedAt: !1345, atomGroup: 8, atomRank: 2)
!1415 = !DILocation(line: 459, column: 29, scope: !1353, inlinedAt: !1345, atomGroup: 6, atomRank: 1)
!1416 = !DILocation(line: 459, column: 9, scope: !1353, inlinedAt: !1345, atomGroup: 7, atomRank: 1)
!1417 = distinct !{!1417, !1418, !1419}
!1418 = !DILocation(line: 459, column: 9, scope: !1353, inlinedAt: !1345)
!1419 = !DILocation(line: 462, column: 9, scope: !1353, inlinedAt: !1345)
!1420 = !DILocation(line: 463, column: 80, scope: !1353, inlinedAt: !1345)
!1421 = !DILocation(line: 463, column: 85, scope: !1353, inlinedAt: !1345)
!1422 = !DILocation(line: 463, column: 118, scope: !1353, inlinedAt: !1345)
!1423 = !DILocation(line: 463, column: 106, scope: !1353, inlinedAt: !1345, atomGroup: 9, atomRank: 2)
!1424 = !DILocation(line: 457, column: 154, scope: !1339, inlinedAt: !1345, atomGroup: 3, atomRank: 1)
!1425 = !DILocation(line: 457, column: 5, scope: !1339, inlinedAt: !1345, atomGroup: 4, atomRank: 1)
!1426 = distinct !{!1426, !1427, !1428}
!1427 = !DILocation(line: 457, column: 5, scope: !1339, inlinedAt: !1345)
!1428 = !DILocation(line: 464, column: 5, scope: !1339, inlinedAt: !1345)
!1429 = !DILocation(line: 410, column: 1, scope: !1320, atomGroup: 1, atomRank: 1)
!1430 = !DILocation(line: 0, scope: !1339)
!1431 = !DILocation(line: 455, column: 71, scope: !1339)
!1432 = !DILocation(line: 455, column: 90, scope: !1339)
!1433 = !DILocation(line: 455, column: 76, scope: !1339, atomGroup: 1, atomRank: 2)
!1434 = !DILocation(line: 457, column: 24, scope: !1339)
!1435 = !DILocation(line: 457, column: 154, scope: !1339, atomGroup: 80, atomRank: 1)
!1436 = !DILocation(line: 457, column: 5, scope: !1339, atomGroup: 81, atomRank: 1)
!1437 = !DILocation(line: 458, column: 78, scope: !1353)
!1438 = !DILocation(line: 458, column: 68, scope: !1353, atomGroup: 5, atomRank: 2)
!1439 = !DILocation(line: 459, column: 17, scope: !1353)
!1440 = !DILocation(line: 459, column: 22, scope: !1353)
!1441 = !DILocation(line: 459, column: 29, scope: !1353, atomGroup: 78, atomRank: 1)
!1442 = !DILocation(line: 459, column: 9, scope: !1353, atomGroup: 79, atomRank: 1)
!1443 = !DILocation(line: 460, column: 29, scope: !1360)
!1444 = !DILocation(line: 0, scope: !1362, inlinedAt: !1445)
!1445 = distinct !DILocation(line: 460, column: 13, scope: !1360)
!1446 = distinct !DIAssignID()
!1447 = !DILocation(line: 426, column: 5, scope: !1362, inlinedAt: !1445)
!1448 = !DILocation(line: 445, column: 12, scope: !1378, inlinedAt: !1445, atomGroup: 14, atomRank: 2)
!1449 = !DILocation(line: 446, column: 14, scope: !1362, inlinedAt: !1445)
!1450 = !DILocation(line: 446, column: 19, scope: !1362, inlinedAt: !1445)
!1451 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1445, atomGroup: 15, atomRank: 1)
!1452 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1445, atomGroup: 16, atomRank: 1)
!1453 = distinct !{!1453, !1447, !1454}
!1454 = !DILocation(line: 446, column: 22, scope: !1362, inlinedAt: !1445)
!1455 = !DILocation(line: 0, scope: !510, inlinedAt: !1456)
!1456 = distinct !DILocation(line: 461, column: 19, scope: !1360)
!1457 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1456)
!1458 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1456, atomGroup: 1, atomRank: 3)
!1459 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1456, atomGroup: 1, atomRank: 2)
!1460 = !DILocation(line: 659, column: 59, scope: !510, inlinedAt: !1456)
!1461 = !DILocation(line: 659, column: 67, scope: !510, inlinedAt: !1456, atomGroup: 2, atomRank: 3)
!1462 = !DILocation(line: 659, column: 32, scope: !510, inlinedAt: !1456, atomGroup: 2, atomRank: 2)
!1463 = !DILocation(line: 662, column: 12, scope: !510, inlinedAt: !1456)
!1464 = !DILocation(line: 662, column: 41, scope: !510, inlinedAt: !1456)
!1465 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1456, atomGroup: 63, atomRank: 1)
!1466 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1456, atomGroup: 64, atomRank: 1)
!1467 = !DILocation(line: 663, column: 43, scope: !531, inlinedAt: !1456)
!1468 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1456, atomGroup: 5, atomRank: 2)
!1469 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1456, atomGroup: 5, atomRank: 1)
!1470 = !DILocation(line: 664, column: 17, scope: !536, inlinedAt: !1456)
!1471 = !DILocation(line: 665, column: 35, scope: !536, inlinedAt: !1456)
!1472 = !DILocation(line: 665, column: 25, scope: !536, inlinedAt: !1456)
!1473 = !DILocation(line: 664, column: 25, scope: !536, inlinedAt: !1456, atomGroup: 6, atomRank: 2)
!1474 = !DILocation(line: 666, column: 19, scope: !536, inlinedAt: !1456, atomGroup: 8, atomRank: 2)
!1475 = !DILocation(line: 667, column: 9, scope: !536, inlinedAt: !1456)
!1476 = !DILocation(line: 0, scope: !531, inlinedAt: !1456)
!1477 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1456, atomGroup: 3, atomRank: 1)
!1478 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1456, atomGroup: 4, atomRank: 1)
!1479 = distinct !{!1479, !1480, !1481}
!1480 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1456)
!1481 = !DILocation(line: 670, column: 5, scope: !510, inlinedAt: !1456)
!1482 = !DILocation(line: 671, column: 16, scope: !510, inlinedAt: !1456)
!1483 = !DILocation(line: 671, column: 24, scope: !510, inlinedAt: !1456, atomGroup: 11, atomRank: 2)
!1484 = !DILocation(line: 461, column: 19, scope: !1360, atomGroup: 8, atomRank: 2)
!1485 = !DILocation(line: 459, column: 29, scope: !1353, atomGroup: 6, atomRank: 1)
!1486 = !DILocation(line: 459, column: 9, scope: !1353, atomGroup: 7, atomRank: 1)
!1487 = distinct !{!1487, !1488, !1489}
!1488 = !DILocation(line: 459, column: 9, scope: !1353)
!1489 = !DILocation(line: 462, column: 9, scope: !1353)
!1490 = !DILocation(line: 463, column: 80, scope: !1353)
!1491 = !DILocation(line: 463, column: 85, scope: !1353)
!1492 = !DILocation(line: 463, column: 118, scope: !1353)
!1493 = !DILocation(line: 463, column: 106, scope: !1353, atomGroup: 9, atomRank: 2)
!1494 = !DILocation(line: 457, column: 154, scope: !1339, atomGroup: 3, atomRank: 1)
!1495 = !DILocation(line: 457, column: 5, scope: !1339, atomGroup: 4, atomRank: 1)
!1496 = distinct !{!1496, !1497, !1498}
!1497 = !DILocation(line: 457, column: 5, scope: !1339)
!1498 = !DILocation(line: 464, column: 5, scope: !1339)
!1499 = !DILocation(line: 465, column: 1, scope: !1339, atomGroup: 10, atomRank: 1)
!1500 = distinct !DISubprogram(name: "Gsc_DumpCurrent", scope: !78, file: !78, line: 413, type: !191, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1501, keyInstructions: true)
!1501 = !{!1502}
!1502 = !DILocalVariable(name: "data", scope: !1500, file: !78, line: 414, type: !23)
!1503 = !DILocation(line: 414, column: 38, scope: !1500)
!1504 = !DILocation(line: 0, scope: !1500)
!1505 = !DILocation(line: 416, column: 34, scope: !1500)
!1506 = !DILocation(line: 416, column: 21, scope: !1500)
!1507 = distinct !DIAssignID()
!1508 = !DILocation(line: 0, scope: !1362, inlinedAt: !1509)
!1509 = distinct !DILocation(line: 416, column: 5, scope: !1500)
!1510 = distinct !DIAssignID()
!1511 = !DILocation(line: 426, column: 5, scope: !1362, inlinedAt: !1509)
!1512 = !DILocation(line: 445, column: 12, scope: !1378, inlinedAt: !1509, atomGroup: 14, atomRank: 2)
!1513 = !DILocation(line: 446, column: 14, scope: !1362, inlinedAt: !1509)
!1514 = !DILocation(line: 446, column: 19, scope: !1362, inlinedAt: !1509)
!1515 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1509, atomGroup: 15, atomRank: 1)
!1516 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1509, atomGroup: 16, atomRank: 1)
!1517 = distinct !{!1517, !1511, !1518}
!1518 = !DILocation(line: 446, column: 22, scope: !1362, inlinedAt: !1509)
!1519 = !DILocation(line: 417, column: 1, scope: !1500, atomGroup: 2, atomRank: 1)
!1520 = distinct !DIAssignID()
!1521 = !DILocation(line: 0, scope: !1362)
!1522 = distinct !DIAssignID()
!1523 = !DILocation(line: 426, column: 5, scope: !1362)
!1524 = !DILocation(line: 445, column: 12, scope: !1378, atomGroup: 14, atomRank: 2)
!1525 = !DILocation(line: 446, column: 14, scope: !1362)
!1526 = !DILocation(line: 446, column: 19, scope: !1362)
!1527 = !DILocation(line: 446, column: 5, scope: !1378, atomGroup: 15, atomRank: 1)
!1528 = !DILocation(line: 446, column: 5, scope: !1378, atomGroup: 16, atomRank: 1)
!1529 = distinct !{!1529, !1523, !1530}
!1530 = !DILocation(line: 446, column: 22, scope: !1362)
!1531 = !DILocation(line: 447, column: 1, scope: !1362, atomGroup: 17, atomRank: 1)
!1532 = distinct !DISubprogram(name: "Gsc_DumpCommandsById", scope: !78, file: !78, line: 468, type: !1533, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1535, keyInstructions: true)
!1533 = !DISubroutineType(types: !1534)
!1534 = !{null, !796, !17}
!1535 = !{!1536, !1537, !1538, !1539, !1540}
!1536 = !DILocalVariable(name: "file", arg: 1, scope: !1532, file: !78, line: 468, type: !796)
!1537 = !DILocalVariable(name: "id", arg: 2, scope: !1532, file: !78, line: 468, type: !17)
!1538 = !DILocalVariable(name: "action", scope: !1532, file: !78, line: 469, type: !23)
!1539 = !DILocalVariable(name: "data", scope: !1532, file: !78, line: 470, type: !34)
!1540 = !DILocalVariable(name: "cmd", scope: !1532, file: !78, line: 471, type: !34)
!1541 = !DILocation(line: 0, scope: !1532)
!1542 = !DILocation(line: 473, column: 71, scope: !1532)
!1543 = !DILocation(line: 473, column: 90, scope: !1532)
!1544 = !DILocation(line: 473, column: 76, scope: !1532, atomGroup: 1, atomRank: 2)
!1545 = !DILocation(line: 475, column: 24, scope: !1532)
!1546 = !DILocation(line: 475, column: 154, scope: !1532, atomGroup: 82, atomRank: 1)
!1547 = !DILocation(line: 475, column: 5, scope: !1532, atomGroup: 83, atomRank: 1)
!1548 = !DILocation(line: 476, column: 78, scope: !1549)
!1549 = distinct !DILexicalBlock(scope: !1532, file: !78, line: 475, column: 169)
!1550 = !DILocation(line: 476, column: 68, scope: !1549, atomGroup: 5, atomRank: 2)
!1551 = !DILocation(line: 477, column: 9, scope: !1549)
!1552 = !DILocation(line: 0, scope: !1549)
!1553 = !DILocation(line: 477, column: 17, scope: !1549)
!1554 = !DILocation(line: 477, column: 22, scope: !1549)
!1555 = !DILocation(line: 477, column: 9, scope: !1549, atomGroup: 7, atomRank: 1)
!1556 = !DILocation(line: 478, column: 70, scope: !1557, atomGroup: 9, atomRank: 2)
!1557 = distinct !DILexicalBlock(scope: !1558, file: !78, line: 478, column: 17)
!1558 = distinct !DILexicalBlock(scope: !1549, file: !78, line: 477, column: 35)
!1559 = !DILocation(line: 478, column: 35, scope: !1557, atomGroup: 9, atomRank: 1)
!1560 = !DILocation(line: 479, column: 33, scope: !1561)
!1561 = distinct !DILexicalBlock(scope: !1557, file: !78, line: 478, column: 77)
!1562 = !DILocation(line: 0, scope: !1362, inlinedAt: !1563)
!1563 = distinct !DILocation(line: 479, column: 17, scope: !1561)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 426, column: 5, scope: !1362, inlinedAt: !1563)
!1566 = !DILocation(line: 445, column: 12, scope: !1378, inlinedAt: !1563, atomGroup: 14, atomRank: 2)
!1567 = !DILocation(line: 446, column: 14, scope: !1362, inlinedAt: !1563)
!1568 = !DILocation(line: 446, column: 19, scope: !1362, inlinedAt: !1563)
!1569 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1563, atomGroup: 15, atomRank: 1)
!1570 = !DILocation(line: 446, column: 5, scope: !1378, inlinedAt: !1563, atomGroup: 16, atomRank: 1)
!1571 = distinct !{!1571, !1565, !1572}
!1572 = !DILocation(line: 446, column: 22, scope: !1362, inlinedAt: !1563)
!1573 = !DILocation(line: 481, column: 35, scope: !1558)
!1574 = !DILocation(line: 0, scope: !510, inlinedAt: !1575)
!1575 = distinct !DILocation(line: 481, column: 19, scope: !1558)
!1576 = !DILocation(line: 658, column: 17, scope: !510, inlinedAt: !1575, atomGroup: 1, atomRank: 2)
!1577 = !DILocation(line: 659, column: 59, scope: !510, inlinedAt: !1575)
!1578 = !DILocation(line: 659, column: 67, scope: !510, inlinedAt: !1575, atomGroup: 2, atomRank: 3)
!1579 = !DILocation(line: 659, column: 32, scope: !510, inlinedAt: !1575, atomGroup: 2, atomRank: 2)
!1580 = !DILocation(line: 662, column: 12, scope: !510, inlinedAt: !1575)
!1581 = !DILocation(line: 662, column: 41, scope: !510, inlinedAt: !1575)
!1582 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1575, atomGroup: 63, atomRank: 1)
!1583 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1575, atomGroup: 64, atomRank: 1)
!1584 = !DILocation(line: 663, column: 43, scope: !531, inlinedAt: !1575)
!1585 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1575, atomGroup: 5, atomRank: 2)
!1586 = !DILocation(line: 663, column: 50, scope: !531, inlinedAt: !1575, atomGroup: 5, atomRank: 1)
!1587 = !DILocation(line: 664, column: 17, scope: !536, inlinedAt: !1575)
!1588 = !DILocation(line: 665, column: 35, scope: !536, inlinedAt: !1575)
!1589 = !DILocation(line: 665, column: 25, scope: !536, inlinedAt: !1575)
!1590 = !DILocation(line: 664, column: 25, scope: !536, inlinedAt: !1575, atomGroup: 6, atomRank: 2)
!1591 = !DILocation(line: 666, column: 19, scope: !536, inlinedAt: !1575, atomGroup: 8, atomRank: 2)
!1592 = !DILocation(line: 667, column: 9, scope: !536, inlinedAt: !1575)
!1593 = !DILocation(line: 0, scope: !531, inlinedAt: !1575)
!1594 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1575, atomGroup: 3, atomRank: 1)
!1595 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1575, atomGroup: 4, atomRank: 1)
!1596 = distinct !{!1596, !1597, !1598}
!1597 = !DILocation(line: 662, column: 5, scope: !510, inlinedAt: !1575)
!1598 = !DILocation(line: 670, column: 5, scope: !510, inlinedAt: !1575)
!1599 = !DILocation(line: 671, column: 16, scope: !510, inlinedAt: !1575)
!1600 = !DILocation(line: 671, column: 24, scope: !510, inlinedAt: !1575, atomGroup: 11, atomRank: 2)
!1601 = !DILocation(line: 481, column: 19, scope: !1558, atomGroup: 10, atomRank: 2)
!1602 = distinct !{!1602, !1551, !1603}
!1603 = !DILocation(line: 482, column: 9, scope: !1549)
!1604 = !DILocation(line: 483, column: 80, scope: !1549)
!1605 = !DILocation(line: 483, column: 85, scope: !1549)
!1606 = !DILocation(line: 483, column: 118, scope: !1549)
!1607 = !DILocation(line: 483, column: 106, scope: !1549, atomGroup: 11, atomRank: 2)
!1608 = !DILocation(line: 475, column: 154, scope: !1532, atomGroup: 3, atomRank: 1)
!1609 = !DILocation(line: 475, column: 5, scope: !1532, atomGroup: 4, atomRank: 1)
!1610 = distinct !{!1610, !1611, !1612}
!1611 = !DILocation(line: 475, column: 5, scope: !1532)
!1612 = !DILocation(line: 484, column: 5, scope: !1532)
!1613 = !DILocation(line: 485, column: 1, scope: !1532, atomGroup: 12, atomRank: 1)
!1614 = distinct !DISubprogram(name: "Gsc_GetInt", scope: !78, file: !78, line: 488, type: !959, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1615 = !DILocation(line: 489, column: 56, scope: !1614)
!1616 = !DILocalVariable(name: "task", arg: 1, scope: !1617, file: !78, line: 687, type: !250)
!1617 = distinct !DISubprogram(name: "GscTask_NextOperand", scope: !78, file: !78, line: 687, type: !1618, scopeLine: 687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1620, keyInstructions: true)
!1618 = !DISubroutineType(types: !1619)
!1619 = !{!52, !250, !17}
!1620 = !{!1616, !1621, !1622}
!1621 = !DILocalVariable(name: "type", arg: 2, scope: !1617, file: !78, line: 687, type: !17)
!1622 = !DILocalVariable(name: "value", scope: !1617, file: !78, line: 688, type: !1623)
!1623 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1624 = !DILocation(line: 0, scope: !1617, inlinedAt: !1625)
!1625 = distinct !DILocation(line: 489, column: 36, scope: !1614)
!1626 = !DILocalVariable(name: "task", arg: 1, scope: !1627, file: !78, line: 675, type: !250)
!1627 = distinct !DISubprogram(name: "GscTask_PeekOperand", scope: !78, file: !78, line: 675, type: !1628, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1630, keyInstructions: true)
!1628 = !DISubroutineType(types: !1629)
!1629 = !{!52, !250}
!1630 = !{!1626, !1631, !1632, !1633}
!1631 = !DILocalVariable(name: "word", scope: !1627, file: !78, line: 676, type: !28)
!1632 = !DILocalVariable(name: "values", scope: !1627, file: !78, line: 677, type: !34)
!1633 = !DILocalVariable(name: "value", scope: !1627, file: !78, line: 678, type: !1623)
!1634 = !DILocation(line: 0, scope: !1627, inlinedAt: !1635)
!1635 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1625)
!1636 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1635)
!1637 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1635, atomGroup: 1, atomRank: 2)
!1638 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1635)
!1639 = distinct !DILexicalBlock(scope: !1627, file: !78, line: 680, column: 9)
!1640 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1635, atomGroup: 4, atomRank: 2)
!1641 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1635, atomGroup: 4, atomRank: 1)
!1642 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1635)
!1643 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1635)
!1644 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1635, atomGroup: 2, atomRank: 2)
!1645 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1635)
!1646 = distinct !DILexicalBlock(scope: !1639, file: !78, line: 680, column: 29)
!1647 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1635, atomGroup: 5, atomRank: 2)
!1648 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1625, atomGroup: 2, atomRank: 2)
!1649 = distinct !DILexicalBlock(scope: !1617, file: !78, line: 690, column: 9)
!1650 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1625, atomGroup: 2, atomRank: 1)
!1651 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1625, atomGroup: 3, atomRank: 2)
!1652 = distinct !DILexicalBlock(scope: !1649, file: !78, line: 690, column: 21)
!1653 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1625, atomGroup: 3, atomRank: 1)
!1654 = !DILocation(line: 692, column: 5, scope: !1652, inlinedAt: !1625)
!1655 = !DILocation(line: 489, column: 12, scope: !1614, atomGroup: 1, atomRank: 2)
!1656 = !DILocation(line: 489, column: 5, scope: !1614, atomGroup: 1, atomRank: 1)
!1657 = !DILocation(line: 0, scope: !1617)
!1658 = !DILocation(line: 0, scope: !1627, inlinedAt: !1659)
!1659 = distinct !DILocation(line: 688, column: 35, scope: !1617)
!1660 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1659)
!1661 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1659, atomGroup: 1, atomRank: 2)
!1662 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1659)
!1663 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1659, atomGroup: 4, atomRank: 2)
!1664 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1659, atomGroup: 4, atomRank: 1)
!1665 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1659)
!1666 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1659)
!1667 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1659, atomGroup: 2, atomRank: 2)
!1668 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1659)
!1669 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1659, atomGroup: 5, atomRank: 2)
!1670 = !DILocation(line: 683, column: 12, scope: !1627, inlinedAt: !1659, atomGroup: 7, atomRank: 2)
!1671 = !DILocation(line: 690, column: 15, scope: !1649, atomGroup: 2, atomRank: 2)
!1672 = !DILocation(line: 690, column: 15, scope: !1649, atomGroup: 2, atomRank: 1)
!1673 = !DILocation(line: 691, column: 22, scope: !1652, atomGroup: 3, atomRank: 2)
!1674 = !DILocation(line: 691, column: 22, scope: !1652, atomGroup: 3, atomRank: 1)
!1675 = !DILocation(line: 692, column: 5, scope: !1652)
!1676 = !DILocation(line: 693, column: 5, scope: !1617, atomGroup: 5, atomRank: 1)
!1677 = distinct !DISubprogram(name: "Gsc_GetFloat", scope: !78, file: !78, line: 493, type: !1678, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{!71}
!1680 = !DILocation(line: 494, column: 56, scope: !1677)
!1681 = !DILocation(line: 0, scope: !1617, inlinedAt: !1682)
!1682 = distinct !DILocation(line: 494, column: 36, scope: !1677)
!1683 = !DILocation(line: 0, scope: !1627, inlinedAt: !1684)
!1684 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1682)
!1685 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1684)
!1686 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1684, atomGroup: 1, atomRank: 2)
!1687 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1684)
!1688 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1684, atomGroup: 4, atomRank: 2)
!1689 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1684, atomGroup: 4, atomRank: 1)
!1690 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1684)
!1691 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1684)
!1692 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1684, atomGroup: 2, atomRank: 2)
!1693 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1684)
!1694 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1684, atomGroup: 5, atomRank: 2)
!1695 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1682, atomGroup: 2, atomRank: 2)
!1696 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1682, atomGroup: 2, atomRank: 1)
!1697 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1682, atomGroup: 3, atomRank: 2)
!1698 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1682, atomGroup: 3, atomRank: 1)
!1699 = !DILocation(line: 692, column: 5, scope: !1652, inlinedAt: !1682)
!1700 = !DILocation(line: 494, column: 12, scope: !1677, atomGroup: 1, atomRank: 2)
!1701 = !DILocation(line: 494, column: 5, scope: !1677, atomGroup: 1, atomRank: 1)
!1702 = distinct !DISubprogram(name: "Gsc_GetString", scope: !78, file: !78, line: 498, type: !1703, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1703 = !DISubroutineType(types: !1704)
!1704 = !{!1705}
!1705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!1706 = !DILocation(line: 499, column: 32, scope: !1702)
!1707 = !DILocation(line: 0, scope: !1617, inlinedAt: !1708)
!1708 = distinct !DILocation(line: 499, column: 12, scope: !1702)
!1709 = !DILocation(line: 0, scope: !1627, inlinedAt: !1710)
!1710 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1708)
!1711 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1710)
!1712 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1710, atomGroup: 1, atomRank: 2)
!1713 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1710)
!1714 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1710, atomGroup: 4, atomRank: 2)
!1715 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1710, atomGroup: 4, atomRank: 1)
!1716 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1710)
!1717 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1710)
!1718 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1710, atomGroup: 2, atomRank: 2)
!1719 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1710)
!1720 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1710, atomGroup: 5, atomRank: 2)
!1721 = !DILocation(line: 683, column: 12, scope: !1627, inlinedAt: !1710, atomGroup: 7, atomRank: 2)
!1722 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1708, atomGroup: 2, atomRank: 2)
!1723 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1708, atomGroup: 2, atomRank: 1)
!1724 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1708, atomGroup: 3, atomRank: 2)
!1725 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1708, atomGroup: 3, atomRank: 1)
!1726 = !DILocation(line: 692, column: 5, scope: !1652, inlinedAt: !1708)
!1727 = !DILocation(line: 499, column: 5, scope: !1702, atomGroup: 1, atomRank: 1)
!1728 = distinct !DISubprogram(name: "Gsc_GetIntOr", scope: !78, file: !78, line: 503, type: !280, scopeLine: 503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1729, keyInstructions: true)
!1729 = !{!1730, !1731}
!1730 = !DILocalVariable(name: "def", arg: 1, scope: !1728, file: !78, line: 503, type: !17)
!1731 = !DILocalVariable(name: "value", scope: !1728, file: !78, line: 504, type: !69)
!1732 = !DILocation(line: 0, scope: !1728)
!1733 = !DILocation(line: 504, column: 54, scope: !1728)
!1734 = !DILocation(line: 0, scope: !1617, inlinedAt: !1735)
!1735 = distinct !DILocation(line: 504, column: 34, scope: !1728)
!1736 = !DILocation(line: 0, scope: !1627, inlinedAt: !1737)
!1737 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1735)
!1738 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1737)
!1739 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1737, atomGroup: 1, atomRank: 2)
!1740 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1737)
!1741 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1737, atomGroup: 4, atomRank: 2)
!1742 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1737, atomGroup: 4, atomRank: 1)
!1743 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1737)
!1744 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1737)
!1745 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1737, atomGroup: 2, atomRank: 2)
!1746 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1737)
!1747 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1737, atomGroup: 5, atomRank: 2)
!1748 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1735, atomGroup: 2, atomRank: 2)
!1749 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1735, atomGroup: 2, atomRank: 1)
!1750 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1735, atomGroup: 3, atomRank: 2)
!1751 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1735, atomGroup: 3, atomRank: 1)
!1752 = !DILocation(line: 509, column: 12, scope: !1728, atomGroup: 4, atomRank: 2)
!1753 = !DILocation(line: 509, column: 5, scope: !1728, atomGroup: 4, atomRank: 1)
!1754 = !DILocation(line: 510, column: 1, scope: !1728, atomGroup: 5, atomRank: 1)
!1755 = distinct !DISubprogram(name: "Gsc_GetFloatOr", scope: !78, file: !78, line: 513, type: !1756, scopeLine: 513, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1758, keyInstructions: true)
!1756 = !DISubroutineType(types: !1757)
!1757 = !{!71, !71}
!1758 = !{!1759, !1760}
!1759 = !DILocalVariable(name: "def", arg: 1, scope: !1755, file: !78, line: 513, type: !71)
!1760 = !DILocalVariable(name: "value", scope: !1755, file: !78, line: 514, type: !70)
!1761 = !DILocation(line: 0, scope: !1755)
!1762 = !DILocation(line: 514, column: 54, scope: !1755)
!1763 = !DILocation(line: 0, scope: !1617, inlinedAt: !1764)
!1764 = distinct !DILocation(line: 514, column: 34, scope: !1755)
!1765 = !DILocation(line: 0, scope: !1627, inlinedAt: !1766)
!1766 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1764)
!1767 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1766)
!1768 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1766, atomGroup: 1, atomRank: 2)
!1769 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1766)
!1770 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1766, atomGroup: 4, atomRank: 2)
!1771 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1766, atomGroup: 4, atomRank: 1)
!1772 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1766)
!1773 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1766)
!1774 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1766, atomGroup: 2, atomRank: 2)
!1775 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1766)
!1776 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1766, atomGroup: 5, atomRank: 2)
!1777 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1764, atomGroup: 2, atomRank: 2)
!1778 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1764, atomGroup: 2, atomRank: 1)
!1779 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1764, atomGroup: 3, atomRank: 2)
!1780 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1764, atomGroup: 3, atomRank: 1)
!1781 = !DILocation(line: 519, column: 12, scope: !1755, atomGroup: 4, atomRank: 2)
!1782 = !DILocation(line: 519, column: 5, scope: !1755, atomGroup: 4, atomRank: 1)
!1783 = !DILocation(line: 520, column: 1, scope: !1755, atomGroup: 5, atomRank: 1)
!1784 = distinct !DISubprogram(name: "Gsc_GetStringOr", scope: !78, file: !78, line: 523, type: !1785, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1787, keyInstructions: true)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{!1705, !1705}
!1787 = !{!1788, !1789}
!1788 = !DILocalVariable(name: "def", arg: 1, scope: !1784, file: !78, line: 523, type: !1705)
!1789 = !DILocalVariable(name: "value", scope: !1784, file: !78, line: 524, type: !1369)
!1790 = !DILocation(line: 0, scope: !1784)
!1791 = !DILocation(line: 524, column: 55, scope: !1784)
!1792 = !DILocation(line: 0, scope: !1617, inlinedAt: !1793)
!1793 = distinct !DILocation(line: 524, column: 35, scope: !1784)
!1794 = !DILocation(line: 0, scope: !1627, inlinedAt: !1795)
!1795 = distinct !DILocation(line: 688, column: 35, scope: !1617, inlinedAt: !1793)
!1796 = !DILocation(line: 676, column: 23, scope: !1627, inlinedAt: !1795)
!1797 = !DILocation(line: 676, column: 16, scope: !1627, inlinedAt: !1795, atomGroup: 1, atomRank: 2)
!1798 = !DILocation(line: 680, column: 15, scope: !1639, inlinedAt: !1795)
!1799 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1795, atomGroup: 4, atomRank: 2)
!1800 = !DILocation(line: 680, column: 22, scope: !1639, inlinedAt: !1795, atomGroup: 4, atomRank: 1)
!1801 = !DILocation(line: 677, column: 87, scope: !1627, inlinedAt: !1795)
!1802 = !DILocation(line: 677, column: 106, scope: !1627, inlinedAt: !1795)
!1803 = !DILocation(line: 677, column: 92, scope: !1627, inlinedAt: !1795, atomGroup: 2, atomRank: 2)
!1804 = !DILocation(line: 681, column: 30, scope: !1646, inlinedAt: !1795)
!1805 = !DILocation(line: 681, column: 18, scope: !1646, inlinedAt: !1795, atomGroup: 5, atomRank: 2)
!1806 = !DILocation(line: 683, column: 12, scope: !1627, inlinedAt: !1795, atomGroup: 7, atomRank: 2)
!1807 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1793, atomGroup: 2, atomRank: 2)
!1808 = !DILocation(line: 690, column: 15, scope: !1649, inlinedAt: !1793, atomGroup: 2, atomRank: 1)
!1809 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1793, atomGroup: 3, atomRank: 2)
!1810 = !DILocation(line: 691, column: 22, scope: !1652, inlinedAt: !1793, atomGroup: 3, atomRank: 1)
!1811 = !DILocation(line: 692, column: 5, scope: !1652, inlinedAt: !1793)
!1812 = !DILocation(line: 524, column: 35, scope: !1784, atomGroup: 1, atomRank: 2)
!1813 = !DILocation(line: 526, column: 15, scope: !1814, atomGroup: 2, atomRank: 2)
!1814 = distinct !DILexicalBlock(scope: !1784, file: !78, line: 526, column: 9)
!1815 = !DILocation(line: 526, column: 15, scope: !1814, atomGroup: 2, atomRank: 1)
!1816 = !DILocation(line: 529, column: 5, scope: !1784, atomGroup: 5, atomRank: 1)
!1817 = distinct !DISubprogram(name: "Gsc_SkipOperand", scope: !78, file: !78, line: 533, type: !959, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1818, keyInstructions: true)
!1818 = !{!1819}
!1819 = !DILocalVariable(name: "has", scope: !1817, file: !78, line: 534, type: !17)
!1820 = !DILocation(line: 638, column: 14, scope: !1821, inlinedAt: !1822)
!1821 = distinct !DISubprogram(name: "Gsc_HasOperand", scope: !78, file: !78, line: 637, type: !959, scopeLine: 637, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1822 = distinct !DILocation(line: 534, column: 15, scope: !1817)
!1823 = !DILocation(line: 638, column: 27, scope: !1821, inlinedAt: !1822)
!1824 = !DILocation(line: 638, column: 13, scope: !1821, inlinedAt: !1822)
!1825 = !DILocation(line: 638, column: 35, scope: !1821, inlinedAt: !1822)
!1826 = !DILocation(line: 638, column: 42, scope: !1821, inlinedAt: !1822, atomGroup: 1, atomRank: 3)
!1827 = !DILocation(line: 0, scope: !1817)
!1828 = !DILocation(line: 536, column: 9, scope: !1829, atomGroup: 2, atomRank: 1)
!1829 = distinct !DILexicalBlock(scope: !1817, file: !78, line: 536, column: 9)
!1830 = !DILocation(line: 537, column: 29, scope: !1831, atomGroup: 3, atomRank: 2)
!1831 = distinct !DILexicalBlock(scope: !1829, file: !78, line: 536, column: 14)
!1832 = !DILocation(line: 537, column: 29, scope: !1831, atomGroup: 3, atomRank: 1)
!1833 = !DILocation(line: 538, column: 5, scope: !1831)
!1834 = !DILocation(line: 638, column: 42, scope: !1821, inlinedAt: !1822, atomGroup: 1, atomRank: 2)
!1835 = !DILocation(line: 539, column: 5, scope: !1817, atomGroup: 5, atomRank: 1)
!1836 = !DILocation(line: 638, column: 14, scope: !1821)
!1837 = !DILocation(line: 638, column: 27, scope: !1821)
!1838 = !DILocation(line: 638, column: 13, scope: !1821)
!1839 = !DILocation(line: 638, column: 35, scope: !1821)
!1840 = !DILocation(line: 638, column: 42, scope: !1821, atomGroup: 1, atomRank: 3)
!1841 = !DILocation(line: 638, column: 42, scope: !1821, atomGroup: 1, atomRank: 2)
!1842 = !DILocation(line: 638, column: 5, scope: !1821, atomGroup: 1, atomRank: 1)
!1843 = distinct !DISubprogram(name: "Gsc_FindOption", scope: !78, file: !78, line: 548, type: !1844, scopeLine: 548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1846, keyInstructions: true)
!1844 = !DISubroutineType(types: !1845)
!1845 = !{!17, !73}
!1846 = !{!1847}
!1847 = !DILocalVariable(name: "letter", arg: 1, scope: !1843, file: !78, line: 548, type: !73)
!1848 = !DILocation(line: 0, scope: !1843)
!1849 = !DILocalVariable(name: "letter", arg: 1, scope: !1850, file: !78, line: 553, type: !73)
!1850 = distinct !DISubprogram(name: "Gsc_FindOptionN", scope: !78, file: !78, line: 553, type: !1851, scopeLine: 553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1853, keyInstructions: true)
!1851 = !DISubroutineType(types: !1852)
!1852 = !{!17, !73, !17}
!1853 = !{!1849, !1854, !1855, !1856, !1857, !1858, !1859}
!1854 = !DILocalVariable(name: "n", arg: 2, scope: !1850, file: !78, line: 553, type: !17)
!1855 = !DILocalVariable(name: "word", scope: !1850, file: !78, line: 554, type: !56)
!1856 = !DILocalVariable(name: "type", scope: !1850, file: !78, line: 555, type: !17)
!1857 = !DILocalVariable(name: "task", scope: !1850, file: !78, line: 556, type: !3)
!1858 = !DILocalVariable(name: "found", scope: !1850, file: !78, line: 557, type: !17)
!1859 = !DILocalVariable(name: "count", scope: !1850, file: !78, line: 558, type: !17)
!1860 = !DILocation(line: 0, scope: !1850, inlinedAt: !1861)
!1861 = distinct !DILocation(line: 549, column: 12, scope: !1843)
!1862 = !DILocation(line: 556, column: 37, scope: !1850, inlinedAt: !1861, atomGroup: 1, atomRank: 2)
!1863 = !DILocation(line: 560, column: 41, scope: !1850, inlinedAt: !1861)
!1864 = !DILocation(line: 560, column: 46, scope: !1850, inlinedAt: !1861)
!1865 = !DILocation(line: 560, column: 44, scope: !1850, inlinedAt: !1861)
!1866 = !DILocation(line: 561, column: 19, scope: !1850, inlinedAt: !1861)
!1867 = !DILocation(line: 561, column: 84, scope: !1850, inlinedAt: !1861)
!1868 = !DILocation(line: 561, column: 5, scope: !1850, inlinedAt: !1861, atomGroup: 88, atomRank: 1)
!1869 = !DILocation(line: 561, column: 5, scope: !1850, inlinedAt: !1861, atomGroup: 89, atomRank: 1)
!1870 = !DILocation(line: 561, column: 48, scope: !1850, inlinedAt: !1861, atomGroup: 5, atomRank: 2)
!1871 = !DILocation(line: 562, column: 18, scope: !1872, inlinedAt: !1861, atomGroup: 8, atomRank: 2)
!1872 = distinct !DILexicalBlock(scope: !1873, file: !78, line: 562, column: 13)
!1873 = distinct !DILexicalBlock(scope: !1850, file: !78, line: 561, column: 89)
!1874 = !DILocation(line: 562, column: 23, scope: !1872, inlinedAt: !1861, atomGroup: 8, atomRank: 1)
!1875 = !DILocation(line: 562, column: 26, scope: !1872, inlinedAt: !1861)
!1876 = !DILocation(line: 562, column: 34, scope: !1872, inlinedAt: !1861, atomGroup: 9, atomRank: 2)
!1877 = !DILocation(line: 562, column: 23, scope: !1872, inlinedAt: !1861, atomGroup: 9, atomRank: 1)
!1878 = !DILocation(line: 565, column: 61, scope: !1879, inlinedAt: !1861, atomGroup: 12, atomRank: 2)
!1879 = distinct !DILexicalBlock(scope: !1880, file: !78, line: 563, column: 29)
!1880 = distinct !DILexicalBlock(scope: !1881, file: !78, line: 563, column: 17)
!1881 = distinct !DILexicalBlock(scope: !1872, file: !78, line: 562, column: 45)
!1882 = !DILocation(line: 565, column: 23, scope: !1879, inlinedAt: !1861)
!1883 = !DILocation(line: 565, column: 31, scope: !1879, inlinedAt: !1861, atomGroup: 12, atomRank: 1)
!1884 = !DILocation(line: 566, column: 17, scope: !1879, inlinedAt: !1861, atomGroup: 13, atomRank: 1)
!1885 = !DILocation(line: 561, column: 5, scope: !1850, inlinedAt: !1861, atomGroup: 6, atomRank: 1)
!1886 = !DILocation(line: 561, column: 5, scope: !1850, inlinedAt: !1861, atomGroup: 7, atomRank: 1)
!1887 = distinct !{!1887, !1888, !1889}
!1888 = !DILocation(line: 561, column: 5, scope: !1850, inlinedAt: !1861)
!1889 = !DILocation(line: 573, column: 5, scope: !1850, inlinedAt: !1861)
!1890 = !DILocation(line: 549, column: 5, scope: !1843, atomGroup: 1, atomRank: 1)
!1891 = !DILocation(line: 0, scope: !1850)
!1892 = !DILocation(line: 556, column: 37, scope: !1850, atomGroup: 1, atomRank: 2)
!1893 = !DILocation(line: 560, column: 41, scope: !1850)
!1894 = !DILocation(line: 560, column: 46, scope: !1850)
!1895 = !DILocation(line: 560, column: 44, scope: !1850)
!1896 = !DILocation(line: 561, column: 19, scope: !1850)
!1897 = !DILocation(line: 561, column: 84, scope: !1850)
!1898 = !DILocation(line: 561, column: 5, scope: !1850, atomGroup: 88, atomRank: 1)
!1899 = !DILocation(line: 561, column: 5, scope: !1850, atomGroup: 89, atomRank: 1)
!1900 = !DILocation(line: 561, column: 48, scope: !1850, atomGroup: 5, atomRank: 2)
!1901 = !DILocation(line: 562, column: 18, scope: !1872, atomGroup: 8, atomRank: 2)
!1902 = !DILocation(line: 562, column: 23, scope: !1872, atomGroup: 8, atomRank: 1)
!1903 = !DILocation(line: 562, column: 26, scope: !1872)
!1904 = !DILocation(line: 562, column: 34, scope: !1872, atomGroup: 9, atomRank: 2)
!1905 = !DILocation(line: 562, column: 23, scope: !1872, atomGroup: 9, atomRank: 1)
!1906 = !DILocation(line: 563, column: 23, scope: !1880, atomGroup: 10, atomRank: 2)
!1907 = !DILocation(line: 563, column: 23, scope: !1880, atomGroup: 10, atomRank: 1)
!1908 = !DILocation(line: 565, column: 61, scope: !1879, atomGroup: 12, atomRank: 2)
!1909 = !DILocation(line: 565, column: 23, scope: !1879)
!1910 = !DILocation(line: 565, column: 31, scope: !1879, atomGroup: 12, atomRank: 1)
!1911 = !DILocation(line: 566, column: 17, scope: !1879, atomGroup: 13, atomRank: 1)
!1912 = !DILocation(line: 568, column: 18, scope: !1881, atomGroup: 14, atomRank: 2)
!1913 = !DILocation(line: 569, column: 27, scope: !1881)
!1914 = !DILocation(line: 569, column: 35, scope: !1881)
!1915 = !DILocation(line: 569, column: 25, scope: !1881)
!1916 = !DILocation(line: 570, column: 9, scope: !1881)
!1917 = !DILocation(line: 561, column: 5, scope: !1850, atomGroup: 6, atomRank: 1)
!1918 = !DILocation(line: 561, column: 5, scope: !1850, atomGroup: 7, atomRank: 1)
!1919 = distinct !{!1919, !1920, !1921}
!1920 = !DILocation(line: 561, column: 5, scope: !1850)
!1921 = !DILocation(line: 573, column: 5, scope: !1850)
!1922 = !DILocation(line: 574, column: 5, scope: !1850, atomGroup: 18, atomRank: 1)
!1923 = distinct !DISubprogram(name: "Gsc_SeekOption", scope: !78, file: !78, line: 578, type: !280, scopeLine: 578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1924, keyInstructions: true)
!1924 = !{!1925, !1926, !1927, !1928, !1929, !1930}
!1925 = !DILocalVariable(name: "n", arg: 1, scope: !1923, file: !78, line: 578, type: !17)
!1926 = !DILocalVariable(name: "word", scope: !1923, file: !78, line: 579, type: !56)
!1927 = !DILocalVariable(name: "type", scope: !1923, file: !78, line: 580, type: !17)
!1928 = !DILocalVariable(name: "task", scope: !1923, file: !78, line: 581, type: !3)
!1929 = !DILocalVariable(name: "letter", scope: !1923, file: !78, line: 582, type: !17)
!1930 = !DILocalVariable(name: "count", scope: !1923, file: !78, line: 583, type: !17)
!1931 = !DILocation(line: 0, scope: !1923)
!1932 = !DILocation(line: 581, column: 37, scope: !1923, atomGroup: 1, atomRank: 2)
!1933 = !DILocation(line: 585, column: 41, scope: !1923)
!1934 = !DILocation(line: 585, column: 46, scope: !1923)
!1935 = !DILocation(line: 585, column: 44, scope: !1923)
!1936 = !DILocation(line: 586, column: 19, scope: !1923)
!1937 = !DILocation(line: 586, column: 84, scope: !1923)
!1938 = !DILocation(line: 586, column: 5, scope: !1923, atomGroup: 90, atomRank: 1)
!1939 = !DILocation(line: 586, column: 5, scope: !1923, atomGroup: 91, atomRank: 1)
!1940 = !DILocation(line: 586, column: 48, scope: !1923, atomGroup: 5, atomRank: 2)
!1941 = !DILocation(line: 587, column: 18, scope: !1942, atomGroup: 8, atomRank: 2)
!1942 = distinct !DILexicalBlock(scope: !1943, file: !78, line: 587, column: 13)
!1943 = distinct !DILexicalBlock(scope: !1923, file: !78, line: 586, column: 89)
!1944 = !DILocation(line: 587, column: 18, scope: !1942, atomGroup: 8, atomRank: 1)
!1945 = !DILocation(line: 588, column: 23, scope: !1946, atomGroup: 9, atomRank: 2)
!1946 = distinct !DILexicalBlock(scope: !1947, file: !78, line: 588, column: 17)
!1947 = distinct !DILexicalBlock(scope: !1942, file: !78, line: 587, column: 24)
!1948 = !DILocation(line: 588, column: 23, scope: !1946, atomGroup: 9, atomRank: 1)
!1949 = !DILocation(line: 589, column: 61, scope: !1950, atomGroup: 10, atomRank: 2)
!1950 = distinct !DILexicalBlock(scope: !1946, file: !78, line: 588, column: 29)
!1951 = !DILocation(line: 589, column: 23, scope: !1950)
!1952 = !DILocation(line: 589, column: 31, scope: !1950, atomGroup: 10, atomRank: 1)
!1953 = !DILocation(line: 590, column: 30, scope: !1950)
!1954 = !DILocation(line: 590, column: 30, scope: !1950, atomGroup: 11, atomRank: 3)
!1955 = !DILocation(line: 590, column: 26, scope: !1950, atomGroup: 11, atomRank: 2)
!1956 = !DILocation(line: 591, column: 17, scope: !1950, atomGroup: 12, atomRank: 1)
!1957 = !DILocation(line: 593, column: 18, scope: !1947, atomGroup: 13, atomRank: 2)
!1958 = !DILocation(line: 594, column: 27, scope: !1947)
!1959 = !DILocation(line: 594, column: 35, scope: !1947)
!1960 = !DILocation(line: 594, column: 25, scope: !1947)
!1961 = !DILocation(line: 595, column: 9, scope: !1947)
!1962 = !DILocation(line: 586, column: 5, scope: !1923, atomGroup: 6, atomRank: 1)
!1963 = !DILocation(line: 586, column: 5, scope: !1923, atomGroup: 7, atomRank: 1)
!1964 = distinct !{!1964, !1965, !1966}
!1965 = !DILocation(line: 586, column: 5, scope: !1923)
!1966 = !DILocation(line: 598, column: 5, scope: !1923)
!1967 = !DILocation(line: 599, column: 5, scope: !1923, atomGroup: 17, atomRank: 1)
!1968 = distinct !DISubprogram(name: "Gsc_CountOptions", scope: !78, file: !78, line: 603, type: !959, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1969, keyInstructions: true)
!1969 = !{!1970, !1971}
!1970 = !DILocalVariable(name: "count", scope: !1968, file: !78, line: 604, type: !73)
!1971 = !DILocalVariable(name: "word", scope: !1968, file: !78, line: 605, type: !56)
!1972 = !DILocation(line: 0, scope: !1968)
!1973 = !DILocation(line: 605, column: 55, scope: !1968)
!1974 = !DILocation(line: 605, column: 68, scope: !1968)
!1975 = !DILocation(line: 605, column: 73, scope: !1968)
!1976 = !DILocation(line: 605, column: 71, scope: !1968)
!1977 = !DILocation(line: 607, column: 12, scope: !1968)
!1978 = !DILocation(line: 607, column: 41, scope: !1968)
!1979 = !DILocation(line: 607, column: 5, scope: !1968, atomGroup: 92, atomRank: 1)
!1980 = !DILocation(line: 607, column: 5, scope: !1968, atomGroup: 93, atomRank: 1)
!1981 = !DILocation(line: 608, column: 43, scope: !1982)
!1982 = distinct !DILexicalBlock(scope: !1983, file: !78, line: 608, column: 13)
!1983 = distinct !DILexicalBlock(scope: !1968, file: !78, line: 607, column: 46)
!1984 = !DILocation(line: 608, column: 50, scope: !1982, atomGroup: 5, atomRank: 2)
!1985 = !DILocation(line: 608, column: 50, scope: !1982, atomGroup: 5, atomRank: 1)
!1986 = !DILocation(line: 609, column: 18, scope: !1987, atomGroup: 6, atomRank: 2)
!1987 = distinct !DILexicalBlock(scope: !1982, file: !78, line: 608, column: 56)
!1988 = !DILocation(line: 610, column: 27, scope: !1987)
!1989 = !DILocation(line: 610, column: 35, scope: !1987)
!1990 = !DILocation(line: 610, column: 25, scope: !1987)
!1991 = !DILocation(line: 611, column: 9, scope: !1987)
!1992 = !DILocation(line: 607, column: 5, scope: !1968, atomGroup: 3, atomRank: 1)
!1993 = !DILocation(line: 607, column: 5, scope: !1968, atomGroup: 4, atomRank: 1)
!1994 = distinct !{!1994, !1995, !1996}
!1995 = !DILocation(line: 607, column: 5, scope: !1968)
!1996 = !DILocation(line: 614, column: 5, scope: !1968)
!1997 = !DILocation(line: 615, column: 12, scope: !1968, atomGroup: 10, atomRank: 2)
!1998 = !DILocation(line: 615, column: 5, scope: !1968, atomGroup: 10, atomRank: 1)
!1999 = distinct !DISubprogram(name: "Gsc_CountOption", scope: !78, file: !78, line: 619, type: !1844, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2000, keyInstructions: true)
!2000 = !{!2001, !2002, !2003}
!2001 = !DILocalVariable(name: "letter", arg: 1, scope: !1999, file: !78, line: 619, type: !73)
!2002 = !DILocalVariable(name: "count", scope: !1999, file: !78, line: 620, type: !73)
!2003 = !DILocalVariable(name: "word", scope: !1999, file: !78, line: 621, type: !56)
!2004 = !DILocation(line: 0, scope: !1999)
!2005 = !DILocation(line: 621, column: 55, scope: !1999)
!2006 = !DILocation(line: 621, column: 68, scope: !1999)
!2007 = !DILocation(line: 621, column: 73, scope: !1999)
!2008 = !DILocation(line: 621, column: 71, scope: !1999)
!2009 = !DILocation(line: 623, column: 12, scope: !1999)
!2010 = !DILocation(line: 623, column: 41, scope: !1999)
!2011 = !DILocation(line: 623, column: 5, scope: !1999, atomGroup: 94, atomRank: 1)
!2012 = !DILocation(line: 623, column: 5, scope: !1999, atomGroup: 95, atomRank: 1)
!2013 = !DILocation(line: 624, column: 43, scope: !2014)
!2014 = distinct !DILexicalBlock(scope: !2015, file: !78, line: 624, column: 13)
!2015 = distinct !DILexicalBlock(scope: !1999, file: !78, line: 623, column: 46)
!2016 = !DILocation(line: 624, column: 50, scope: !2014, atomGroup: 5, atomRank: 2)
!2017 = !DILocation(line: 624, column: 50, scope: !2014, atomGroup: 5, atomRank: 1)
!2018 = !DILocation(line: 625, column: 17, scope: !2019)
!2019 = distinct !DILexicalBlock(scope: !2020, file: !78, line: 625, column: 17)
!2020 = distinct !DILexicalBlock(scope: !2014, file: !78, line: 624, column: 56)
!2021 = !DILocation(line: 625, column: 25, scope: !2019, atomGroup: 6, atomRank: 2)
!2022 = !DILocation(line: 625, column: 25, scope: !2019, atomGroup: 6, atomRank: 1)
!2023 = !DILocation(line: 628, column: 27, scope: !2020)
!2024 = !DILocation(line: 628, column: 35, scope: !2020)
!2025 = !DILocation(line: 628, column: 25, scope: !2020)
!2026 = !DILocation(line: 629, column: 9, scope: !2020)
!2027 = !DILocation(line: 623, column: 5, scope: !1999, atomGroup: 3, atomRank: 1)
!2028 = !DILocation(line: 623, column: 5, scope: !1999, atomGroup: 4, atomRank: 1)
!2029 = distinct !{!2029, !2030, !2031}
!2030 = !DILocation(line: 623, column: 5, scope: !1999)
!2031 = !DILocation(line: 632, column: 5, scope: !1999)
!2032 = !DILocation(line: 633, column: 12, scope: !1999, atomGroup: 11, atomRank: 2)
!2033 = !DILocation(line: 633, column: 5, scope: !1999, atomGroup: 11, atomRank: 1)
!2034 = !DILocation(line: 0, scope: !1627)
!2035 = !DILocation(line: 676, column: 23, scope: !1627)
!2036 = !DILocation(line: 676, column: 16, scope: !1627, atomGroup: 1, atomRank: 2)
!2037 = !DILocation(line: 680, column: 15, scope: !1639)
!2038 = !DILocation(line: 680, column: 22, scope: !1639, atomGroup: 4, atomRank: 2)
!2039 = !DILocation(line: 680, column: 22, scope: !1639, atomGroup: 4, atomRank: 1)
!2040 = !DILocation(line: 677, column: 87, scope: !1627)
!2041 = !DILocation(line: 677, column: 106, scope: !1627)
!2042 = !DILocation(line: 677, column: 92, scope: !1627, atomGroup: 2, atomRank: 2)
!2043 = !DILocation(line: 681, column: 30, scope: !1646)
!2044 = !DILocation(line: 681, column: 18, scope: !1646, atomGroup: 5, atomRank: 2)
!2045 = !DILocation(line: 682, column: 5, scope: !1646)
!2046 = !DILocation(line: 683, column: 12, scope: !1627, atomGroup: 7, atomRank: 2)
!2047 = !DILocation(line: 683, column: 5, scope: !1627, atomGroup: 7, atomRank: 1)
!2048 = !DISubprogram(name: "List_Remove", scope: !10, file: !10, line: 47, type: !2049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2049 = !DISubroutineType(types: !2050)
!2050 = !{!181, !166, !181}
!2051 = !DISubprogram(name: "List_PushFront", scope: !10, file: !10, line: 41, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
