; ModuleID = '/src/src/battle/stg_a.c'
source_filename = "/src/src/battle/stg_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.StgPlace = type { %struct.Vec4, %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.StgZone = type { i32, i32, i32, i32, [16 x i8], %struct.Vec4, %struct.Vec4 }

@gBtlStage = external local_unnamed_addr global i32, align 4
@gStgDbgState = external local_unnamed_addr global i32, align 4
@gStgDbgPlaces = external global [6 x %struct.StgPlace], align 16
@gStgLastRadius = external local_unnamed_addr global float, align 4
@gStgLastTop = external local_unnamed_addr global float, align 4
@gStgLastBottom = external local_unnamed_addr global float, align 4
@gStgDbgExternFile = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gStgDbgUnk = external local_unnamed_addr global i32, align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @StgOfsTable_Relocate(ptr noundef %0) local_unnamed_addr #0 !dbg !64 {
    #dbg_value(ptr %0, !81, !DIExpression(), !83)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !84
  %3 = load i32, ptr %2, align 4, !dbg !84
  %4 = icmp eq i32 %3, 0, !dbg !86
  br i1 %4, label %5, label %54, !dbg !87

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i32, ptr %6, align 4
    #dbg_value(i32 0, !82, !DIExpression(), !83)
  %8 = icmp sgt i32 %7, 0, !dbg !88
  br i1 %8, label %9, label %53, !dbg !91

9:                                                ; preds = %5
  %10 = ptrtoint ptr %0 to i64
  %11 = trunc i64 %10 to i32
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %13 = zext nneg i32 %7 to i64, !dbg !92
  %14 = and i64 %13, 3, !dbg !93
  %15 = icmp ult i32 %7, 4, !dbg !93
  br i1 %15, label %41, label %16, !dbg !93

16:                                               ; preds = %9
  %17 = and i64 %13, 2147483644, !dbg !91
  br label %18, !dbg !91

18:                                               ; preds = %18, %16
  %19 = phi i64 [ 0, %16 ], [ %36, %18 ]
  %20 = phi i64 [ 0, %16 ], [ %37, %18 ]
    #dbg_value(i64 %19, !82, !DIExpression(), !83)
  %21 = getelementptr inbounds nuw i32, ptr %12, i64 %19, !dbg !94
  %22 = load i32, ptr %21, align 4, !dbg !96
  %23 = add nsw i32 %22, %11, !dbg !97
  store i32 %23, ptr %21, align 4, !dbg !98
    #dbg_value(i64 %19, !82, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !83)
  %24 = getelementptr inbounds nuw i32, ptr %12, i64 %19, !dbg !94
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !94
  %26 = load i32, ptr %25, align 4, !dbg !96
  %27 = add nsw i32 %26, %11, !dbg !99
  store i32 %27, ptr %25, align 4, !dbg !100
    #dbg_value(i64 %19, !82, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !83)
  %28 = getelementptr inbounds nuw i32, ptr %12, i64 %19, !dbg !94
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !94
  %30 = load i32, ptr %29, align 4, !dbg !96
  %31 = add nsw i32 %30, %11, !dbg !101
  store i32 %31, ptr %29, align 4, !dbg !102
    #dbg_value(i64 %19, !82, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !83)
  %32 = getelementptr inbounds nuw i32, ptr %12, i64 %19, !dbg !94
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 12, !dbg !94
  %34 = load i32, ptr %33, align 4, !dbg !96
  %35 = add nsw i32 %34, %11, !dbg !103
  store i32 %35, ptr %33, align 4, !dbg !104
  %36 = add nuw nsw i64 %19, 4, !dbg !105
    #dbg_value(i64 %36, !82, !DIExpression(), !83)
  %37 = add i64 %20, 4, !dbg !106
  %38 = icmp eq i64 %37, %17, !dbg !106
  br i1 %38, label %39, label %18, !dbg !106, !llvm.loop !107

39:                                               ; preds = %18
  %40 = icmp eq i64 %14, 0, !dbg !93
  br i1 %40, label %53, label %41, !dbg !93

41:                                               ; preds = %39, %9
  %42 = phi i64 [ 0, %9 ], [ %36, %39 ]
  %43 = icmp ne i64 %14, 0, !dbg !109
  tail call void @llvm.assume(i1 %43), !dbg !109
  br label %44, !dbg !109

44:                                               ; preds = %44, %41
  %45 = phi i64 [ %42, %41 ], [ %50, %44 ]
  %46 = phi i64 [ 0, %41 ], [ %51, %44 ]
    #dbg_value(i64 %45, !82, !DIExpression(), !83)
  %47 = getelementptr inbounds nuw i32, ptr %12, i64 %45, !dbg !94
  %48 = load i32, ptr %47, align 4, !dbg !96
  %49 = add nsw i32 %48, %11, !dbg !110
  store i32 %49, ptr %47, align 4, !dbg !111
  %50 = add nuw nsw i64 %45, 1, !dbg !112
    #dbg_value(i64 %50, !82, !DIExpression(), !83)
  %51 = add i64 %46, 1, !dbg !113
  %52 = icmp eq i64 %51, %14, !dbg !113
  br i1 %52, label %53, label %44, !dbg !113, !llvm.loop !114

53:                                               ; preds = %39, %44, %5
  store i32 1, ptr %2, align 4, !dbg !116
  br label %54, !dbg !117

54:                                               ; preds = %53, %1
  ret void, !dbg !118
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @StgOfsTable_Get(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !119 {
    #dbg_value(ptr %0, !123, !DIExpression(), !125)
    #dbg_value(i32 %1, !124, !DIExpression(), !125)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !126
  %4 = load i32, ptr %3, align 4, !dbg !126
  %5 = icmp slt i32 %1, %4, !dbg !128
  br i1 %5, label %6, label %11, !dbg !129

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !130
  %8 = sext i32 %1 to i64, !dbg !132
  %9 = getelementptr inbounds i32, ptr %7, i64 %8, !dbg !132
  %10 = load i32, ptr %9, align 4, !dbg !133
  br label %11, !dbg !134

11:                                               ; preds = %2, %6
  %12 = phi i32 [ %10, %6 ], [ 0, %2 ], !dbg !125
  ret i32 %12, !dbg !135
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @StgOfsTable_GetCount(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !136 {
    #dbg_value(ptr %0, !140, !DIExpression(), !141)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !142
  %3 = load i32, ptr %2, align 4, !dbg !143
  ret i32 %3, !dbg !144
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgPathTable_Relocate(ptr noundef %0) local_unnamed_addr #3 !dbg !145 {
    #dbg_value(ptr %0, !158, !DIExpression(), !161)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !162
  %3 = load i32, ptr %2, align 4, !dbg !162
  %4 = icmp eq i32 %3, 0, !dbg !164
  br i1 %4, label %5, label %27, !dbg !165

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !166
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !166
  %8 = ptrtoint ptr addrspace(271) %7 to i32, !dbg !168
  %9 = ptrtoint ptr %0 to i64, !dbg !169
  %10 = trunc i64 %9 to i32, !dbg !169
  %11 = add nsw i32 %8, %10, !dbg !170
  %12 = inttoptr i32 %11 to ptr addrspace(271), !dbg !171
  store ptr addrspace(271) %12, ptr %6, align 4, !dbg !172
    #dbg_value(ptr addrspace(271) %12, !160, !DIExpression(), !161)
    #dbg_value(i32 0, !159, !DIExpression(), !161)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i32, ptr %13, align 4, !dbg !173
  %15 = icmp sgt i32 %14, 0, !dbg !175
  br i1 %15, label %16, label %26, !dbg !176

16:                                               ; preds = %5, %16
  %17 = phi ptr addrspace(271) [ %23, %16 ], [ %12, %5 ]
  %18 = phi i32 [ %22, %16 ], [ 0, %5 ]
    #dbg_value(ptr addrspace(271) %17, !160, !DIExpression(), !161)
    #dbg_value(i32 %18, !159, !DIExpression(), !161)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !177
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !179
  %21 = add nsw i32 %20, %10, !dbg !180
  store i32 %21, ptr addrspace(271) %19, align 4, !dbg !181
  %22 = add nuw nsw i32 %18, 1, !dbg !182
    #dbg_value(i32 %22, !159, !DIExpression(), !161)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !183
    #dbg_value(ptr addrspace(271) %23, !160, !DIExpression(), !161)
  %24 = load i32, ptr %13, align 4, !dbg !173
  %25 = icmp slt i32 %22, %24, !dbg !184
  br i1 %25, label %16, label %26, !dbg !185, !llvm.loop !186

26:                                               ; preds = %16, %5
  store i32 1, ptr %2, align 4, !dbg !189
  br label %27, !dbg !190

27:                                               ; preds = %26, %1
  ret void, !dbg !191
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_IsReady() local_unnamed_addr #4 !dbg !192 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !195
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !197
  br i1 %2, label %15, label %3, !dbg !198

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #14, !dbg !199
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !201
  %6 = load i64, ptr %5, align 8, !dbg !201
  %7 = and i64 %6, 8192, !dbg !202
  %8 = icmp eq i64 %7, 0, !dbg !203
  br i1 %8, label %9, label %15, !dbg !204

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !205
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !207
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !207
  %13 = and i32 %12, 1, !dbg !208
  %14 = xor i32 %13, 1, !dbg !209
  br label %15, !dbg !209

15:                                               ; preds = %9, %3, %0
  %16 = phi i32 [ 0, %3 ], [ 0, %0 ], [ %14, %9 ], !dbg !209
  ret i32 %16, !dbg !210
}

; Function Attrs: noimplicitfloat
declare !dbg !211 dso_local ptr @Battle_GetWork() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_Reset() local_unnamed_addr #4 !dbg !374 {
  tail call void @Port_TerrainReset() #14, !dbg !377
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !379
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !380
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !381
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !382
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !382
  tail call void @BtlStage_BindFile(ptr noundef %4) #14, !dbg !383
  tail call void @BtlStage_ResetObjs(i32 noundef 0) #14, !dbg !384
  tail call void @StgModel_ResetAnims() #14, !dbg !385
  tail call void @StgRigid_Reset() #14, !dbg !386
  tail call void @StgAmb_Start() #14, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local void @Port_TerrainReset() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local void @BtlStage_BindFile(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !589 dso_local void @BtlStage_ResetObjs(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !592 dso_local void @StgModel_ResetAnims() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !593 dso_local void @StgRigid_Reset() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !594 dso_local void @StgAmb_Start() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_Init(ptr noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !595 {
    #dbg_value(ptr %0, !600, !DIExpression(), !602)
    #dbg_value(ptr %1, !601, !DIExpression(), !602)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !603
  store ptr addrspace(271) %3, ptr @gBtlStage, align 4, !dbg !604
  tail call void @BtlStage_Relocate(ptr noundef %1) #14, !dbg !605
  tail call void @ColMesh_SetBase(ptr noundef %1) #14, !dbg !606
  %4 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !607
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !608
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !609
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !610
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !610
  tail call void @BtlStage_BindFile(ptr noundef %7) #14, !dbg !611
  tail call void @StgModel_BindAnims() #14, !dbg !612
  tail call void @StgRigid_Init() #14, !dbg !613
  tail call void @Port_TerrainReset() #14, !dbg !614
  %8 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !616
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !617
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !618
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !619
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !619
  tail call void @BtlStage_BindFile(ptr noundef %11) #14, !dbg !620
  tail call void @BtlStage_ResetObjs(i32 noundef 0) #14, !dbg !621
  tail call void @StgModel_ResetAnims() #14, !dbg !622
  tail call void @StgRigid_Reset() #14, !dbg !623
  tail call void @StgAmb_Start() #14, !dbg !624
  ret void, !dbg !625
}

; Function Attrs: noimplicitfloat
declare !dbg !626 dso_local void @BtlStage_Relocate(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !629 dso_local void @ColMesh_SetBase(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !630 dso_local void @StgModel_BindAnims() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local void @StgRigid_Init() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_Term() local_unnamed_addr #4 !dbg !632 {
  tail call void @Port_TerrainReset() #14, !dbg !633
  tail call void @StgRigid_Term() #14, !dbg !635
  store ptr addrspace(271) null, ptr @gBtlStage, align 4, !dbg !636
  tail call void @StgAmb_Stop() #14, !dbg !637
  tail call void @StgModel_ClearAnims() #14, !dbg !638
  ret void, !dbg !639
}

; Function Attrs: noimplicitfloat
declare !dbg !640 dso_local void @StgRigid_Term() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local void @StgAmb_Stop() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local void @StgModel_ClearAnims() local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgDbg_SetState(i32 noundef %0) local_unnamed_addr #6 !dbg !643 {
    #dbg_value(i32 %0, !645, !DIExpression(), !646)
  store i32 %0, ptr @gStgDbgState, align 4, !dbg !647
  ret void, !dbg !648
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDbg_Bind() local_unnamed_addr #4 !dbg !649 {
  tail call void @StgModel_InitStage() #14, !dbg !650
  tail call void @StgFx_Reset() #14, !dbg !653
  ret void, !dbg !654
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDbg_BindFile() local_unnamed_addr #4 !dbg !651 {
  tail call void @StgModel_InitStage() #14, !dbg !655
  ret void, !dbg !656
}

; Function Attrs: noimplicitfloat
declare !dbg !657 dso_local void @StgFx_Reset() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDbg_PickRandomPlace(ptr noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !658 {
    #dbg_value(ptr %0, !663, !DIExpression(), !666)
    #dbg_value(ptr %1, !664, !DIExpression(), !666)
  %3 = tail call i32 @Port_Rand() #14, !dbg !667
  %4 = srem i32 %3, 6, !dbg !668
    #dbg_value(i32 %4, !665, !DIExpression(), !666)
  %5 = sext i32 %4 to i64, !dbg !669
  %6 = getelementptr inbounds %struct.StgPlace, ptr @gStgDbgPlaces, i64 %5, !dbg !669
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %6) #14, !dbg !670
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !671
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %7) #14, !dbg !672
  ret void, !dbg !673
}

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local i32 @Port_Rand() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @StgDbg_GetState() local_unnamed_addr #7 !dbg !676 {
  %1 = load i32, ptr @gStgDbgState, align 4, !dbg !677
  ret i32 %1, !dbg !678
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgDbg_ClearState() local_unnamed_addr #6 !dbg !679 {
  store i32 0, ptr @gStgDbgState, align 4, !dbg !680
  ret void, !dbg !681
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlStage_FindZone(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !682 {
    #dbg_value(ptr %0, !686, !DIExpression(), !691)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !692
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !693
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !694
    #dbg_value(ptr addrspace(271) %4, !690, !DIExpression(), !691)
    #dbg_value(i32 0, !689, !DIExpression(), !691)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56
  %6 = load i32, ptr addrspace(271) %5, align 4
  %7 = icmp eq i32 %6, 0, !dbg !695
  br i1 %7, label %37, label %8, !dbg !697

8:                                                ; preds = %1
  %9 = load float, ptr %0, align 4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %11, !dbg !697

11:                                               ; preds = %8, %34
  %12 = phi i32 [ 0, %8 ], [ %35, %34 ]
    #dbg_value(i32 %12, !689, !DIExpression(), !691)
  %13 = getelementptr inbounds nuw %struct.StgZone, ptr addrspace(271) %4, i32 %12, !dbg !698
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !701
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !702
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !703
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !704
    #dbg_value(float poison, !687, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !691)
    #dbg_value(float poison, !687, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !691)
  %18 = fadd float %15, %17, !dbg !705
    #dbg_value(float %18, !688, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !691)
    #dbg_value(float poison, !688, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !691)
  %19 = fcmp olt float %18, %9, !dbg !706
  br i1 %19, label %34, label %20, !dbg !707

20:                                               ; preds = %11
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 40, !dbg !708
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !708
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 56, !dbg !709
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !709
  %25 = fsub float %22, %24, !dbg !710
    #dbg_value(float %25, !687, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !691)
  %26 = fsub float %15, %17, !dbg !711
    #dbg_value(float %26, !687, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !691)
  %27 = fadd float %22, %24, !dbg !712
    #dbg_value(float %27, !688, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !691)
  %28 = load float, ptr %10, align 4, !dbg !713
  %29 = fcmp olt float %27, %28, !dbg !714
  %30 = fcmp olt float %9, %26
  %31 = or i1 %30, %29, !dbg !715
  %32 = fcmp olt float %28, %25
  %33 = or i1 %32, %31, !dbg !715
  br i1 %33, label %34, label %37, !dbg !715

34:                                               ; preds = %11, %20
  %35 = add nuw i32 %12, 1, !dbg !716
    #dbg_value(i32 %35, !689, !DIExpression(), !691)
  %36 = icmp eq i32 %35, %6, !dbg !717
  br i1 %36, label %37, label %11, !dbg !718, !llvm.loop !719

37:                                               ; preds = %20, %34, %1
  %38 = phi i32 [ -1, %1 ], [ -1, %34 ], [ %12, %20 ], !dbg !691
  ret i32 %38, !dbg !722
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStage_GetRadius() local_unnamed_addr #4 !dbg !723 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !728
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !731
  br i1 %2, label %15, label %3, !dbg !732

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #14, !dbg !733
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !734
  %6 = load i64, ptr %5, align 8, !dbg !734
  %7 = and i64 %6, 8192, !dbg !735
  %8 = icmp eq i64 %7, 0, !dbg !736
  br i1 %8, label %9, label %15, !dbg !737

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !738
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !739
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !739
  %13 = and i32 %12, 1, !dbg !740
  %14 = icmp eq i32 %13, 0, !dbg !741
  br i1 %14, label %17, label %15, !dbg !742

15:                                               ; preds = %0, %3, %9
  %16 = load float, ptr @gStgLastRadius, align 4, !dbg !743
  br label %21, !dbg !745

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !746
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !747
    #dbg_value(ptr addrspace(271) %19, !727, !DIExpression(), !748)
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !749
  store float %20, ptr @gStgLastRadius, align 4, !dbg !750
  br label %21, !dbg !751

21:                                               ; preds = %17, %15
  %22 = phi float [ %20, %17 ], [ %16, %15 ], !dbg !748
  ret float %22, !dbg !752
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #4 !dbg !753 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !756
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !759
  br i1 %2, label %15, label %3, !dbg !760

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #14, !dbg !761
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !762
  %6 = load i64, ptr %5, align 8, !dbg !762
  %7 = and i64 %6, 8192, !dbg !763
  %8 = icmp eq i64 %7, 0, !dbg !764
  br i1 %8, label %9, label %15, !dbg !765

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !766
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !767
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !767
  %13 = and i32 %12, 1, !dbg !768
  %14 = icmp eq i32 %13, 0, !dbg !769
  br i1 %14, label %17, label %15, !dbg !770

15:                                               ; preds = %0, %3, %9
  %16 = load float, ptr @gStgLastRadius, align 4, !dbg !771
  br label %22, !dbg !773

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !774
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !775
    #dbg_value(ptr addrspace(271) %19, !755, !DIExpression(), !776)
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !777
  store float %20, ptr @gStgLastRadius, align 4, !dbg !778
  %21 = fadd float %20, -1.000000e+02, !dbg !779
  br label %22, !dbg !780

22:                                               ; preds = %17, %15
  %23 = phi float [ %21, %17 ], [ %16, %15 ], !dbg !776
  ret float %23, !dbg !781
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStage_GetTop() local_unnamed_addr #4 !dbg !782 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !785
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !788
  br i1 %2, label %15, label %3, !dbg !789

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #14, !dbg !790
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !791
  %6 = load i64, ptr %5, align 8, !dbg !791
  %7 = and i64 %6, 8192, !dbg !792
  %8 = icmp eq i64 %7, 0, !dbg !793
  br i1 %8, label %9, label %15, !dbg !794

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !795
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !796
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !796
  %13 = and i32 %12, 1, !dbg !797
  %14 = icmp eq i32 %13, 0, !dbg !798
  br i1 %14, label %17, label %15, !dbg !799

15:                                               ; preds = %0, %3, %9
  %16 = load float, ptr @gStgLastTop, align 4, !dbg !800
  br label %22, !dbg !802

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !803
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !804
    #dbg_value(ptr addrspace(271) %19, !784, !DIExpression(), !805)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !806
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !807
  store float %21, ptr @gStgLastTop, align 4, !dbg !808
  br label %22, !dbg !809

22:                                               ; preds = %17, %15
  %23 = phi float [ %21, %17 ], [ %16, %15 ], !dbg !805
  ret float %23, !dbg !810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlStage_GetBottom() local_unnamed_addr #4 !dbg !811 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !814
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !817
  br i1 %2, label %15, label %3, !dbg !818

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #14, !dbg !819
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !820
  %6 = load i64, ptr %5, align 8, !dbg !820
  %7 = and i64 %6, 8192, !dbg !821
  %8 = icmp eq i64 %7, 0, !dbg !822
  br i1 %8, label %9, label %15, !dbg !823

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !824
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !825
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !825
  %13 = and i32 %12, 1, !dbg !826
  %14 = icmp eq i32 %13, 0, !dbg !827
  br i1 %14, label %17, label %15, !dbg !828

15:                                               ; preds = %0, %3, %9
  %16 = load float, ptr @gStgLastBottom, align 4, !dbg !829
  br label %22, !dbg !831

17:                                               ; preds = %9
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !832
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !833
    #dbg_value(ptr addrspace(271) %19, !813, !DIExpression(), !834)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !835
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !836
  store float %21, ptr @gStgLastBottom, align 4, !dbg !837
  br label %22, !dbg !838

22:                                               ; preds = %17, %15
  %23 = phi float [ %21, %17 ], [ %16, %15 ], !dbg !834
  ret float %23, !dbg !839
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlStage_FindZoneNear(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #8 !dbg !840 {
    #dbg_value(i32 %0, !844, !DIExpression(), !852)
    #dbg_value(ptr %1, !845, !DIExpression(), !852)
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !853
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 60, !dbg !854
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !855
    #dbg_value(ptr addrspace(271) %5, !848, !DIExpression(), !852)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !856
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !856
  %8 = icmp ult i32 %0, %7, !dbg !858
  %9 = icmp sgt i32 %0, -1
  %10 = and i1 %9, %8, !dbg !859
  br i1 %10, label %11, label %71, !dbg !859

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw %struct.StgZone, ptr addrspace(271) %5, i32 %0, !dbg !860
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !863
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !864
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !865
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !866
    #dbg_value(float poison, !846, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
    #dbg_value(float poison, !846, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %17 = fadd float %14, %16, !dbg !867
    #dbg_value(float %17, !847, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
    #dbg_value(float poison, !847, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %18 = load float, ptr %1, align 4, !dbg !868
  %19 = fcmp olt float %17, %18, !dbg !869
  br i1 %19, label %35, label %20, !dbg !870

20:                                               ; preds = %11
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !871
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !871
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !872
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !872
  %25 = fsub float %22, %24, !dbg !873
    #dbg_value(float %25, !846, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %26 = fsub float %14, %16, !dbg !874
    #dbg_value(float %26, !846, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
  %27 = fadd float %22, %24, !dbg !875
    #dbg_value(float %27, !847, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !876
  %29 = load float, ptr %28, align 4, !dbg !876
  %30 = fcmp olt float %27, %29, !dbg !877
  %31 = fcmp olt float %18, %26
  %32 = or i1 %31, %30, !dbg !878
  %33 = fcmp olt float %29, %25
  %34 = or i1 %33, %32, !dbg !878
  br i1 %34, label %35, label %105, !dbg !878

35:                                               ; preds = %20, %11
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !879
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !880
    #dbg_value(ptr addrspace(271) %37, !849, !DIExpression(), !852)
    #dbg_value(i32 0, !850, !DIExpression(), !852)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8
  %39 = load i32, ptr addrspace(271) %38, align 4
  %40 = icmp sgt i32 %39, 0, !dbg !881
  br i1 %40, label %41, label %73, !dbg !883

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 8
  br label %43, !dbg !883

43:                                               ; preds = %41, %68
  %44 = phi i32 [ 0, %41 ], [ %69, %68 ]
    #dbg_value(i32 %44, !850, !DIExpression(), !852)
  %45 = getelementptr inbounds nuw i32, ptr addrspace(271) %37, i32 %44, !dbg !884
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !884
  %47 = getelementptr inbounds %struct.StgZone, ptr addrspace(271) %5, i32 %46, !dbg !887
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 32, !dbg !888
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !889
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 48, !dbg !890
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !891
    #dbg_value(float poison, !846, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
    #dbg_value(float poison, !846, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %52 = fadd float %49, %51, !dbg !892
    #dbg_value(float %52, !847, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
    #dbg_value(float poison, !847, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %53 = fcmp olt float %52, %18, !dbg !893
  br i1 %53, label %68, label %54, !dbg !894

54:                                               ; preds = %43
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 40, !dbg !895
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !895
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 56, !dbg !896
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !896
  %59 = fsub float %56, %58, !dbg !897
    #dbg_value(float %59, !846, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %60 = fsub float %49, %51, !dbg !898
    #dbg_value(float %60, !846, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !852)
  %61 = fadd float %56, %58, !dbg !899
    #dbg_value(float %61, !847, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !852)
  %62 = load float, ptr %42, align 4, !dbg !900
  %63 = fcmp olt float %61, %62, !dbg !901
  %64 = fcmp olt float %18, %60
  %65 = or i1 %64, %63, !dbg !902
  %66 = fcmp olt float %62, %59
  %67 = or i1 %66, %65, !dbg !902
  br i1 %67, label %68, label %105, !dbg !902

68:                                               ; preds = %43, %54
  %69 = add nuw nsw i32 %44, 1, !dbg !903
    #dbg_value(i32 %69, !850, !DIExpression(), !852)
  %70 = icmp eq i32 %69, %39, !dbg !904
  br i1 %70, label %71, label %43, !dbg !905, !llvm.loop !906

71:                                               ; preds = %68, %2
    #dbg_value(ptr %1, !686, !DIExpression(), !909)
    #dbg_value(ptr addrspace(271) %5, !690, !DIExpression(), !909)
    #dbg_value(i32 0, !689, !DIExpression(), !909)
  %72 = icmp eq i32 %7, 0, !dbg !911
  br i1 %72, label %104, label %73, !dbg !912

73:                                               ; preds = %35, %71
  %74 = load float, ptr %1, align 4
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 8
  br label %76, !dbg !912

76:                                               ; preds = %99, %73
  %77 = phi i32 [ 0, %73 ], [ %100, %99 ]
    #dbg_value(i32 %77, !689, !DIExpression(), !909)
  %78 = getelementptr inbounds nuw %struct.StgZone, ptr addrspace(271) %5, i32 %77, !dbg !913
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 32, !dbg !914
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !915
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 48, !dbg !916
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !917
    #dbg_value(float poison, !687, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !909)
    #dbg_value(float poison, !687, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !909)
  %83 = fadd float %80, %82, !dbg !918
    #dbg_value(float %83, !688, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !909)
    #dbg_value(float poison, !688, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !909)
  %84 = fcmp olt float %83, %74, !dbg !919
  br i1 %84, label %99, label %85, !dbg !920

85:                                               ; preds = %76
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 40, !dbg !921
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !921
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 56, !dbg !922
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !922
  %90 = fsub float %87, %89, !dbg !923
    #dbg_value(float %90, !687, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !909)
  %91 = fsub float %80, %82, !dbg !924
    #dbg_value(float %91, !687, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !909)
  %92 = fadd float %87, %89, !dbg !925
    #dbg_value(float %92, !688, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !909)
  %93 = load float, ptr %75, align 4, !dbg !926
  %94 = fcmp olt float %92, %93, !dbg !927
  %95 = fcmp olt float %74, %91
  %96 = or i1 %95, %94, !dbg !928
  %97 = fcmp olt float %93, %90
  %98 = or i1 %97, %96, !dbg !928
  br i1 %98, label %99, label %102, !dbg !928

99:                                               ; preds = %85, %76
  %100 = add nuw i32 %77, 1, !dbg !929
    #dbg_value(i32 %100, !689, !DIExpression(), !909)
  %101 = icmp eq i32 %100, %7, !dbg !930
  br i1 %101, label %104, label %76, !dbg !931, !llvm.loop !932

102:                                              ; preds = %85
    #dbg_value(i32 %77, !851, !DIExpression(), !852)
  %103 = icmp eq i32 %77, -1, !dbg !935
  br i1 %103, label %104, label %105, !dbg !937

104:                                              ; preds = %99, %71, %102
  br label %105, !dbg !938

105:                                              ; preds = %54, %104, %102, %20
  %106 = phi i32 [ %0, %20 ], [ %77, %102 ], [ 0, %104 ], [ %46, %54 ], !dbg !852
  ret i32 %106, !dbg !939
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetZone(i32 noundef %0) local_unnamed_addr #9 !dbg !940 {
    #dbg_value(i32 %0, !945, !DIExpression(), !946)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !947
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !948
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !948
  %5 = getelementptr inbounds %struct.StgZone, ptr addrspace(271) %4, i32 %0, !dbg !949
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !950
  ret ptr %6, !dbg !951
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlStage_ClearZoneMarks() local_unnamed_addr #3 !dbg !952 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !957
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 60, !dbg !958
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !959
    #dbg_value(ptr addrspace(271) %3, !955, !DIExpression(), !960)
    #dbg_value(i32 0, !954, !DIExpression(), !960)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 56, !dbg !961
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !961
  %6 = icmp eq i32 %5, 0, !dbg !963
  br i1 %6, label %15, label %7, !dbg !964

7:                                                ; preds = %0, %7
  %8 = phi i32 [ %10, %7 ], [ 0, %0 ]
    #dbg_value(i32 %8, !954, !DIExpression(), !960)
  %9 = getelementptr inbounds nuw %struct.StgZone, ptr addrspace(271) %3, i32 %8, !dbg !965
    #dbg_value(ptr addrspace(271) %9, !956, !DIExpression(), !960)
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !967
  %10 = add nuw i32 %8, 1, !dbg !968
    #dbg_value(i32 %10, !954, !DIExpression(), !960)
  %11 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !969
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !961
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !961
  %14 = icmp ult i32 %10, %13, !dbg !970
  br i1 %14, label %7, label %15, !dbg !971, !llvm.loop !972

15:                                               ; preds = %7, %0
  ret void, !dbg !975
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFrustum_Build(ptr noundef %0, ptr noundef %1) local_unnamed_addr #4 !dbg !976 {
    #dbg_value(ptr %0, !1012, !DIExpression(), !1020)
    #dbg_value(ptr %1, !1013, !DIExpression(), !1020)
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 208) #14, !dbg !1021
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !1022
  %5 = load i32, ptr %4, align 4, !dbg !1022
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1024
  %7 = load i32, ptr %6, align 4, !dbg !1024
  %8 = sub nsw i32 %5, %7, !dbg !1025
  %9 = icmp sgt i32 %8, 256, !dbg !1026
  store float 4.330000e+02, ptr %1, align 4, !dbg !1027
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1027
  store float 0.000000e+00, ptr %10, align 4, !dbg !1027
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1027
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1027
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1027
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1027
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1027
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1027
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1027
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1027
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1027
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1027
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1027
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1027
  %23 = select i1 %9, float 0x4062AAAAA0000000, float 0x4072AAAAA0000000
  store float %23, ptr %11, align 4, !dbg !1027
  store float 1.000000e+00, ptr %12, align 4, !dbg !1027
  store float -4.330000e+02, ptr %13, align 4, !dbg !1027
  store float 0.000000e+00, ptr %14, align 4, !dbg !1027
  store float %23, ptr %15, align 4, !dbg !1027
  store float 1.000000e+00, ptr %16, align 4, !dbg !1027
  store float 0.000000e+00, ptr %17, align 4, !dbg !1027
  store float 4.330000e+02, ptr %18, align 4, !dbg !1027
  store float 2.240000e+02, ptr %19, align 4, !dbg !1027
  store float 1.000000e+00, ptr %20, align 4, !dbg !1027
  store float 0.000000e+00, ptr %21, align 4, !dbg !1027
  store float -4.330000e+02, ptr %22, align 4, !dbg !1027
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1027
  store float 2.240000e+02, ptr %24, align 4, !dbg !1027
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1027
  store float 1.000000e+00, ptr %25, align 4, !dbg !1027
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1027
  store float 0.000000e+00, ptr %26, align 4, !dbg !1027
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1027
  store float 0.000000e+00, ptr %27, align 4, !dbg !1027
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !1027
  store float 1.000000e+00, ptr %28, align 4, !dbg !1027
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !1027
  store float 1.000000e+00, ptr %29, align 4, !dbg !1027
  %30 = tail call float @Port_WideFactor() #14, !dbg !1028
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1029
  %32 = load float, ptr %31, align 4, !dbg !1030
  %33 = fmul float %30, %32, !dbg !1031
  store float %33, ptr %31, align 4, !dbg !1032
  %34 = tail call float @Port_WideFactor() #14, !dbg !1033
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1034
  %36 = load float, ptr %35, align 4, !dbg !1035
  %37 = fmul float %34, %36, !dbg !1036
  store float %37, ptr %35, align 4, !dbg !1037
  %38 = tail call i32 @Port_QuadMode() #14, !dbg !1038
  %39 = icmp eq i32 %38, 0, !dbg !1041
  br i1 %39, label %50, label %40, !dbg !1042

40:                                               ; preds = %2
  %41 = load float, ptr %31, align 4, !dbg !1043
  %42 = fmul float %41, 3.000000e+00, !dbg !1045
  store float %42, ptr %31, align 4, !dbg !1046
  %43 = load float, ptr %35, align 4, !dbg !1047
  %44 = fmul float %43, 3.000000e+00, !dbg !1048
  store float %44, ptr %35, align 4, !dbg !1049
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1050
  %46 = load float, ptr %45, align 4, !dbg !1051
  %47 = fmul float %46, 2.000000e+00, !dbg !1052
  store float %47, ptr %45, align 4, !dbg !1053
  %48 = load float, ptr %24, align 4, !dbg !1054
  %49 = fmul float %48, 2.000000e+00, !dbg !1055
  store float %49, ptr %24, align 4, !dbg !1056
  br label %50, !dbg !1057

50:                                               ; preds = %40, %2
    #dbg_value(i32 0, !1019, !DIExpression(), !1020)
    #dbg_value(i64 0, !1019, !DIExpression(), !1020)
  tail call void @Vec3_Normalize(ptr noundef nonnull %1, ptr noundef nonnull %1) #14, !dbg !1058
    #dbg_value(i64 1, !1019, !DIExpression(), !1020)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1061
  tail call void @Vec3_Normalize(ptr noundef nonnull %51, ptr noundef nonnull %51) #14, !dbg !1058
    #dbg_value(i64 2, !1019, !DIExpression(), !1020)
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1061
  tail call void @Vec3_Normalize(ptr noundef nonnull %52, ptr noundef nonnull %52) #14, !dbg !1058
    #dbg_value(i64 3, !1019, !DIExpression(), !1020)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1061
  tail call void @Vec3_Normalize(ptr noundef nonnull %53, ptr noundef nonnull %53) #14, !dbg !1058
    #dbg_value(i64 4, !1019, !DIExpression(), !1020)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !1062
  %55 = load float, ptr %54, align 4, !dbg !1062
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !1063
  %57 = load float, ptr %56, align 4, !dbg !1063
  %58 = fdiv float %55, %57, !dbg !1064
    #dbg_value(float %58, !1014, !DIExpression(), !1020)
  %59 = fmul float %58, 2.240000e+02, !dbg !1065
    #dbg_value(float %59, !1017, !DIExpression(), !1020)
  %60 = fmul float %58, -2.240000e+02, !dbg !1066
    #dbg_value(float %60, !1018, !DIExpression(), !1020)
  %61 = load i32, ptr %4, align 4, !dbg !1067
  %62 = load i32, ptr %6, align 4, !dbg !1069
  %63 = sub nsw i32 %61, %62, !dbg !1070
  %64 = icmp sgt i32 %63, 256, !dbg !1071
  %65 = fmul float %58, 2.560000e+02, !dbg !1072
  %66 = fmul float %65, 5.000000e-01, !dbg !1073
  %67 = select i1 %64, float 0xC062AAAAA0000000, float 0xC072AAAAA0000000, !dbg !1073
  %68 = select i1 %64, float %66, float %65, !dbg !1073
  %69 = fmul float %58, %67, !dbg !1072
  %70 = fmul float %68, 0x3FF2AAAAA0000000, !dbg !1072
    #dbg_value(float %70, !1016, !DIExpression(), !1020)
    #dbg_value(float %69, !1015, !DIExpression(), !1020)
  %71 = tail call float @Port_WideFactor() #14, !dbg !1074
  %72 = fmul float %70, %71, !dbg !1075
    #dbg_value(float %72, !1016, !DIExpression(), !1020)
  %73 = tail call float @Port_WideFactor() #14, !dbg !1076
  %74 = fmul float %69, %73, !dbg !1077
    #dbg_value(float %74, !1015, !DIExpression(), !1020)
  %75 = tail call i32 @Port_QuadMode() #14, !dbg !1078
  %76 = icmp eq i32 %75, 0, !dbg !1081
  br i1 %76, label %82, label %77, !dbg !1082

77:                                               ; preds = %50
  %78 = fmul float %72, 3.000000e+00, !dbg !1083
    #dbg_value(float %78, !1016, !DIExpression(), !1020)
  %79 = fmul float %74, 3.000000e+00, !dbg !1085
    #dbg_value(float %79, !1015, !DIExpression(), !1020)
  %80 = fmul float %59, 2.000000e+00, !dbg !1086
    #dbg_value(float %80, !1017, !DIExpression(), !1020)
  %81 = fmul float %60, 2.000000e+00, !dbg !1087
    #dbg_value(float %81, !1018, !DIExpression(), !1020)
  br label %82, !dbg !1088

82:                                               ; preds = %77, %50
  %83 = phi float [ %79, %77 ], [ %74, %50 ], !dbg !1020
  %84 = phi float [ %78, %77 ], [ %72, %50 ], !dbg !1020
  %85 = phi float [ %80, %77 ], [ %59, %50 ], !dbg !1020
  %86 = phi float [ %81, %77 ], [ %60, %50 ], !dbg !1020
    #dbg_value(float %86, !1018, !DIExpression(), !1020)
    #dbg_value(float %85, !1017, !DIExpression(), !1020)
    #dbg_value(float %84, !1016, !DIExpression(), !1020)
    #dbg_value(float %83, !1015, !DIExpression(), !1020)
  %87 = fsub float %84, %83, !dbg !1089
  %88 = fdiv float 1.000000e+00, %87, !dbg !1090
    #dbg_value(float %88, !1014, !DIExpression(), !1020)
  %89 = load float, ptr %54, align 4, !dbg !1091
  %90 = fadd float %89, %89, !dbg !1092
  %91 = fmul float %88, %90, !dbg !1093
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1094
  store float %91, ptr %92, align 4, !dbg !1095
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1096
  store float 0.000000e+00, ptr %93, align 4, !dbg !1097
  %94 = fadd float %83, %84, !dbg !1098
  %95 = fmul float %94, %88, !dbg !1099
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !1100
  store float %95, ptr %96, align 4, !dbg !1101
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !1102
  store float 0.000000e+00, ptr %97, align 4, !dbg !1103
  %98 = fsub float %85, %86, !dbg !1104
  %99 = fdiv float 1.000000e+00, %98, !dbg !1105
    #dbg_value(float %99, !1014, !DIExpression(), !1020)
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !1106
  store float 0.000000e+00, ptr %100, align 4, !dbg !1107
  %101 = load float, ptr %54, align 4, !dbg !1108
  %102 = fadd float %101, %101, !dbg !1109
  %103 = fmul float %99, %102, !dbg !1110
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !1111
  store float %103, ptr %104, align 4, !dbg !1112
  %105 = fadd float %85, %86, !dbg !1113
  %106 = fmul float %105, %99, !dbg !1114
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !1115
  store float %106, ptr %107, align 4, !dbg !1116
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !1117
  store float 0.000000e+00, ptr %108, align 4, !dbg !1118
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1119
  store float 0.000000e+00, ptr %109, align 4, !dbg !1120
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !1121
  store float 0.000000e+00, ptr %110, align 4, !dbg !1122
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !1123
  %112 = load float, ptr %111, align 4, !dbg !1123
  %113 = load float, ptr %54, align 4, !dbg !1124
  %114 = fsub float %112, %113, !dbg !1125
  %115 = fdiv float 1.000000e+00, %114, !dbg !1126
    #dbg_value(float %115, !1014, !DIExpression(), !1020)
  %116 = fneg float %113, !dbg !1127
  %117 = fmul float %115, %116, !dbg !1128
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !1129
  store float %117, ptr %118, align 4, !dbg !1130
  %119 = load float, ptr %111, align 4, !dbg !1131
  %120 = load float, ptr %54, align 4, !dbg !1132
  %121 = fneg float %120, !dbg !1133
  %122 = fmul float %119, %121, !dbg !1133
  %123 = fmul float %115, %122, !dbg !1134
  %124 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !1135
  store float %123, ptr %124, align 4, !dbg !1136
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !1137
  store float 0.000000e+00, ptr %125, align 4, !dbg !1138
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !1139
  store float 0.000000e+00, ptr %126, align 4, !dbg !1140
  %127 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !1141
  store float -1.000000e+00, ptr %127, align 4, !dbg !1142
  %128 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !1143
  store float 0.000000e+00, ptr %128, align 4, !dbg !1144
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1145
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1146
  tail call void @Mtx_Copy(ptr noundef nonnull %129, ptr noundef nonnull %130) #14, !dbg !1147
  ret void, !dbg !1148
}

; Function Attrs: noimplicitfloat
declare !dbg !1149 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1152 dso_local float @Port_WideFactor() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1153 dso_local i32 @Port_QuadMode() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1154 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1155 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @StgFrustum_TestBox(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #4 !dbg !1159 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1177
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1177, ptr %6, !DIExpression(), !1178)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1179
    #dbg_assign(i1 poison, !1169, !DIExpression(), !1179, ptr %7, !DIExpression(), !1178)
    #dbg_value(ptr %0, !1163, !DIExpression(), !1178)
    #dbg_value(float %1, !1164, !DIExpression(), !1178)
    #dbg_value(float %2, !1165, !DIExpression(), !1178)
    #dbg_value(float %3, !1166, !DIExpression(), !1178)
    #dbg_value(float %4, !1167, !DIExpression(), !1178)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !1180
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #15, !dbg !1181
    #dbg_value(i64 0, !1173, !DIExpression(), !1178)
    #dbg_value(i64 -1, !1174, !DIExpression(), !1178)
    #dbg_value(i32 0, !1170, !DIExpression(), !1178)
  %8 = fneg float %4
  %9 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %11 = fadd float %2, %4
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %13 = fsub float %2, %4
  %14 = fadd float %3, %4
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %16 = fsub float %3, %4
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 144
  br label %18, !dbg !1182

18:                                               ; preds = %5, %76
  %19 = phi i64 [ -1, %5 ], [ %74, %76 ]
  %20 = phi i64 [ 0, %5 ], [ %75, %76 ]
  %21 = phi i1 [ true, %5 ], [ false, %76 ]
    #dbg_value(i64 %19, !1174, !DIExpression(), !1178)
    #dbg_value(i64 %20, !1173, !DIExpression(), !1178)
    #dbg_value(i32 poison, !1170, !DIExpression(), !1178)
  %22 = select i1 %21, float %8, float %4
  %23 = fadd float %1, %22
    #dbg_value(i32 0, !1171, !DIExpression(), !1178)
  br label %24, !dbg !1183

24:                                               ; preds = %18, %24
  %25 = phi i64 [ %19, %18 ], [ %74, %24 ]
  %26 = phi i64 [ %20, %18 ], [ %75, %24 ]
  %27 = phi i1 [ true, %18 ], [ false, %24 ]
    #dbg_value(i64 %25, !1174, !DIExpression(), !1178)
    #dbg_value(i64 %26, !1173, !DIExpression(), !1178)
    #dbg_value(i32 poison, !1171, !DIExpression(), !1178)
    #dbg_value(i32 0, !1172, !DIExpression(), !1178)
    #dbg_value(i64 0, !1175, !DIExpression(), !1178)
  store float %23, ptr %7, align 4, !dbg !1186, !DIAssignID !1192
    #dbg_assign(float %11, !1169, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1193, ptr %12, !DIExpression(), !1178)
  %28 = select i1 %27, float %13, float %11, !dbg !1194
  store float %28, ptr %12, align 4, !dbg !1196, !DIAssignID !1193
  store float %16, ptr %15, align 4, !dbg !1197, !DIAssignID !1200
    #dbg_assign(float %16, !1169, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1200, ptr %15, !DIExpression(), !1178)
  store float 1.000000e+00, ptr %9, align 4, !dbg !1201, !DIAssignID !1202
    #dbg_assign(float 1.000000e+00, !1169, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1202, ptr %9, !DIExpression(), !1178)
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %10, ptr noundef nonnull %7) #14, !dbg !1203
  store float 1.000000e+00, ptr %9, align 4, !dbg !1204, !DIAssignID !1205
    #dbg_assign(float 1.000000e+00, !1169, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1205, ptr %9, !DIExpression(), !1178)
  call void @Mtx_MulVec4(ptr noundef nonnull %7, ptr noundef nonnull %17, ptr noundef nonnull %6) #14, !dbg !1206
  %29 = load float, ptr %9, align 4, !dbg !1207
  call void @Vec4_Div(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %29) #14, !dbg !1208
  %30 = load float, ptr %7, align 4, !dbg !1209
  %31 = fcmp olt float %30, -1.000000e+00, !dbg !1211
  %32 = zext i1 %31 to i64, !dbg !1212
    #dbg_value(i64 %32, !1175, !DIExpression(), !1178)
    #dbg_value(i64 2, !1176, !DIExpression(), !1178)
  %33 = fcmp ogt float %30, 1.000000e+00, !dbg !1213
  %34 = or disjoint i64 %32, 2, !dbg !1215
  %35 = select i1 %33, i64 %34, i64 %32, !dbg !1215
    #dbg_value(i64 %35, !1175, !DIExpression(), !1178)
    #dbg_value(i64 4, !1176, !DIExpression(), !1178)
  %36 = load float, ptr %12, align 4, !dbg !1216
  %37 = fcmp olt float %36, -1.000000e+00, !dbg !1218
  %38 = or disjoint i64 %35, 4, !dbg !1219
  %39 = select i1 %37, i64 %38, i64 %35, !dbg !1219
    #dbg_value(i64 %39, !1175, !DIExpression(), !1178)
    #dbg_value(i64 8, !1176, !DIExpression(), !1178)
  %40 = fcmp ogt float %36, 1.000000e+00, !dbg !1220
  %41 = or disjoint i64 %39, 8, !dbg !1222
  %42 = select i1 %40, i64 %41, i64 %39, !dbg !1222
    #dbg_value(i64 %42, !1175, !DIExpression(), !1178)
    #dbg_value(i64 16, !1176, !DIExpression(), !1178)
  %43 = load float, ptr %15, align 4, !dbg !1223
  %44 = fcmp olt float %43, 0.000000e+00, !dbg !1225
  %45 = or i64 %42, 16, !dbg !1226
  %46 = select i1 %44, i64 %45, i64 %42, !dbg !1226
    #dbg_value(i64 %46, !1175, !DIExpression(), !1178)
    #dbg_value(i64 32, !1176, !DIExpression(), !1178)
  %47 = fcmp ogt float %43, 1.000000e+00, !dbg !1227
  %48 = or i64 %46, 32, !dbg !1229
  %49 = select i1 %47, i64 %48, i64 %46, !dbg !1229
    #dbg_value(i64 %49, !1175, !DIExpression(), !1178)
  %50 = and i64 %49, %25, !dbg !1230
    #dbg_value(i64 %50, !1174, !DIExpression(), !1178)
  %51 = or i64 %49, %26, !dbg !1231
    #dbg_value(i64 %51, !1173, !DIExpression(), !1178)
    #dbg_value(i32 1, !1172, !DIExpression(), !1178)
    #dbg_value(i64 0, !1175, !DIExpression(), !1178)
  store float %23, ptr %7, align 4, !dbg !1186, !DIAssignID !1192
  %52 = select i1 %27, float %13, float %11, !dbg !1232
  store float %52, ptr %12, align 4, !dbg !1196, !DIAssignID !1193
  store float %14, ptr %15, align 4, !dbg !1233, !DIAssignID !1235
    #dbg_assign(float %14, !1169, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1235, ptr %15, !DIExpression(), !1178)
  store float 1.000000e+00, ptr %9, align 4, !dbg !1236, !DIAssignID !1202
    #dbg_assign(float 1.000000e+00, !1169, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1202, ptr %9, !DIExpression(), !1178)
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %10, ptr noundef nonnull %7) #14, !dbg !1203
  store float 1.000000e+00, ptr %9, align 4, !dbg !1237, !DIAssignID !1205
    #dbg_assign(float 1.000000e+00, !1169, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1205, ptr %9, !DIExpression(), !1178)
  call void @Mtx_MulVec4(ptr noundef nonnull %7, ptr noundef nonnull %17, ptr noundef nonnull %6) #14, !dbg !1206
  %53 = load float, ptr %9, align 4, !dbg !1207
  call void @Vec4_Div(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %53) #14, !dbg !1208
  %54 = load float, ptr %7, align 4, !dbg !1209
  %55 = fcmp olt float %54, -1.000000e+00, !dbg !1238
  %56 = zext i1 %55 to i64, !dbg !1239
    #dbg_value(i64 %56, !1175, !DIExpression(), !1178)
    #dbg_value(i64 2, !1176, !DIExpression(), !1178)
  %57 = fcmp ogt float %54, 1.000000e+00, !dbg !1240
  %58 = or disjoint i64 %56, 2, !dbg !1241
  %59 = select i1 %57, i64 %58, i64 %56, !dbg !1241
    #dbg_value(i64 %59, !1175, !DIExpression(), !1178)
    #dbg_value(i64 4, !1176, !DIExpression(), !1178)
  %60 = load float, ptr %12, align 4, !dbg !1216
  %61 = fcmp olt float %60, -1.000000e+00, !dbg !1242
  %62 = or disjoint i64 %59, 4, !dbg !1243
  %63 = select i1 %61, i64 %62, i64 %59, !dbg !1243
    #dbg_value(i64 %63, !1175, !DIExpression(), !1178)
    #dbg_value(i64 8, !1176, !DIExpression(), !1178)
  %64 = fcmp ogt float %60, 1.000000e+00, !dbg !1244
  %65 = or disjoint i64 %63, 8, !dbg !1245
  %66 = select i1 %64, i64 %65, i64 %63, !dbg !1245
    #dbg_value(i64 %66, !1175, !DIExpression(), !1178)
    #dbg_value(i64 16, !1176, !DIExpression(), !1178)
  %67 = load float, ptr %15, align 4, !dbg !1223
  %68 = fcmp olt float %67, 0.000000e+00, !dbg !1246
  %69 = or i64 %66, 16, !dbg !1247
  %70 = select i1 %68, i64 %69, i64 %66, !dbg !1247
    #dbg_value(i64 %70, !1175, !DIExpression(), !1178)
    #dbg_value(i64 32, !1176, !DIExpression(), !1178)
  %71 = fcmp ogt float %67, 1.000000e+00, !dbg !1248
  %72 = or i64 %70, 32, !dbg !1249
  %73 = select i1 %71, i64 %72, i64 %70, !dbg !1249
    #dbg_value(i64 %73, !1175, !DIExpression(), !1178)
  %74 = and i64 %73, %50, !dbg !1250
    #dbg_value(i64 %74, !1174, !DIExpression(), !1178)
  %75 = or i64 %73, %51, !dbg !1251
    #dbg_value(i64 %75, !1173, !DIExpression(), !1178)
    #dbg_value(i32 2, !1172, !DIExpression(), !1178)
    #dbg_value(i32 poison, !1171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1178)
  br i1 %27, label %24, label %76, !dbg !1252, !llvm.loop !1253

76:                                               ; preds = %24
    #dbg_value(i64 %74, !1174, !DIExpression(), !1178)
    #dbg_value(i64 %75, !1173, !DIExpression(), !1178)
    #dbg_value(i32 poison, !1170, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1178)
  br i1 %21, label %18, label %77, !dbg !1256, !llvm.loop !1257

77:                                               ; preds = %76
  %78 = icmp eq i64 %75, 0, !dbg !1260
  %79 = icmp eq i64 %74, 0, !dbg !1262
  %80 = select i1 %79, i32 1, i32 2, !dbg !1262
  %81 = select i1 %78, i32 0, i32 %80, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #15, !dbg !1263
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !1263
  ret i32 %81, !dbg !1264
}

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local void @Vec4_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @StgFrustum_TestPart(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #4 !dbg !1271 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1292
    #dbg_assign(i1 poison, !1278, !DIExpression(), !1292, ptr %3, !DIExpression(), !1293)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1294
    #dbg_assign(i1 poison, !1279, !DIExpression(), !1294, ptr %4, !DIExpression(), !1293)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1295
    #dbg_assign(i1 poison, !1280, !DIExpression(), !1295, ptr %5, !DIExpression(), !1293)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1296
    #dbg_assign(i1 poison, !1281, !DIExpression(), !1296, ptr %6, !DIExpression(), !1293)
    #dbg_value(ptr %0, !1276, !DIExpression(), !1293)
    #dbg_value(ptr %1, !1277, !DIExpression(), !1293)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1297
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1298
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1299
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !1300
    #dbg_value(i32 1, !1285, !DIExpression(), !1293)
    #dbg_value(i32 0, !1286, !DIExpression(), !1293)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1301
  %8 = load float, ptr %7, align 4, !dbg !1302
  store float %8, ptr %4, align 4, !dbg !1303, !DIAssignID !1304
    #dbg_assign(float %8, !1279, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1304, ptr %4, !DIExpression(), !1293)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1305
  %10 = load float, ptr %9, align 4, !dbg !1306
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1307
  store float %10, ptr %11, align 4, !dbg !1308, !DIAssignID !1309
    #dbg_assign(float %10, !1279, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1309, ptr %11, !DIExpression(), !1293)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1310
  %13 = load float, ptr %12, align 4, !dbg !1311
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1312
  store float %13, ptr %14, align 4, !dbg !1313, !DIAssignID !1314
    #dbg_assign(float %13, !1279, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1314, ptr %14, !DIExpression(), !1293)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1315
  store float 1.000000e+00, ptr %15, align 4, !dbg !1316, !DIAssignID !1317
    #dbg_assign(float 1.000000e+00, !1279, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1317, ptr %15, !DIExpression(), !1293)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1318
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1319
    #dbg_value(ptr addrspace(271) %17, !1283, !DIExpression(), !1293)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1320
  br i1 %18, label %34, label %19, !dbg !1321

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !1322
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1323
    #dbg_value(i32 %21, !1287, !DIExpression(), !1324)
    #dbg_value(ptr addrspace(271) poison, !1290, !DIExpression(), !1324)
  %22 = icmp eq i32 %21, 0, !dbg !1325
  br i1 %22, label %34, label %23, !dbg !1327

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !1328
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1329
    #dbg_value(ptr addrspace(271) %25, !1290, !DIExpression(), !1324)
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1330
  %27 = fadd float %8, %26, !dbg !1332
  store float %27, ptr %4, align 4, !dbg !1333, !DIAssignID !1334
    #dbg_assign(float %27, !1279, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1334, ptr %4, !DIExpression(), !1293)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1335
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !1335
  %30 = fadd float %10, %29, !dbg !1336
  store float %30, ptr %11, align 4, !dbg !1337, !DIAssignID !1338
    #dbg_assign(float %30, !1279, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1338, ptr %11, !DIExpression(), !1293)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !1339
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1339
  %33 = fadd float %13, %32, !dbg !1340
  store float %33, ptr %14, align 4, !dbg !1341, !DIAssignID !1342
    #dbg_assign(float %33, !1279, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1342, ptr %14, !DIExpression(), !1293)
  br label %34, !dbg !1343

34:                                               ; preds = %19, %23, %2
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1344
  call void @Mtx_MulVec4(ptr noundef nonnull %3, ptr noundef nonnull %35, ptr noundef nonnull %4) #14, !dbg !1345
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1346
    #dbg_value(ptr addrspace(271) poison, !1282, !DIExpression(), !1293)
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1347
  store float 1.000000e+00, ptr %37, align 4, !dbg !1348, !DIAssignID !1349
    #dbg_assign(float 1.000000e+00, !1278, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1349, ptr %37, !DIExpression(), !1293)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1350
  %39 = load float, ptr %38, align 4, !dbg !1350
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %36, float noundef %39) #14, !dbg !1351
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1352
  %40 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %36) #14, !dbg !1353
  %41 = fcmp olt float %40, 0.000000e+00, !dbg !1355
  br i1 %41, label %95, label %42, !dbg !1356

42:                                               ; preds = %34
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1357
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %43, ptr noundef nonnull %3) #14, !dbg !1359
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1360
  %45 = load float, ptr %44, align 4, !dbg !1360
  call void @Vec4_Div(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %45) #14, !dbg !1361
  %46 = load float, ptr %6, align 4, !dbg !1362
  %47 = call float @llvm.fabs.f32(float %46), !dbg !1364
  %48 = fcmp ole float %47, 1.000000e+00, !dbg !1364
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %50 = load float, ptr %49, align 4
  %51 = call float @llvm.fabs.f32(float %50), !dbg !1364
  %52 = fcmp ole float %51, 1.000000e+00, !dbg !1364
  %53 = select i1 %48, i1 %52, i1 false, !dbg !1364
  br i1 %53, label %96, label %54, !dbg !1364

54:                                               ; preds = %42
  br i1 %48, label %55, label %59, !dbg !1365

55:                                               ; preds = %54
  %56 = fcmp olt float %50, -1.000000e+00, !dbg !1367
  br i1 %56, label %87, label %57, !dbg !1370

57:                                               ; preds = %55
  %58 = fcmp ogt float %50, 1.000000e+00, !dbg !1371
  br i1 %58, label %87, label %96, !dbg !1373

59:                                               ; preds = %54
  %60 = fcmp olt float %46, -1.000000e+00, !dbg !1374
  br i1 %60, label %61, label %66, !dbg !1377

61:                                               ; preds = %59
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1378
    #dbg_value(ptr addrspace(271) poison, !1282, !DIExpression(), !1293)
  %63 = load float, ptr %38, align 4, !dbg !1380
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %62, float noundef %63) #14, !dbg !1381
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1382
  %64 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %62) #14, !dbg !1383
    #dbg_value(float %64, !1284, !DIExpression(), !1293)
  %65 = fcmp uge float %64, 0.000000e+00, !dbg !1384
    #dbg_value(i32 poison, !1286, !DIExpression(), !1293)
    #dbg_value(i1 %65, !1285, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1293)
  br i1 %65, label %72, label %95, !dbg !1386

66:                                               ; preds = %59
  %67 = fcmp ogt float %46, 1.000000e+00, !dbg !1388
  br i1 %67, label %68, label %96, !dbg !1390

68:                                               ; preds = %66
  %69 = load float, ptr %38, align 4, !dbg !1391
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %1, float noundef %69) #14, !dbg !1393
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1394
  %70 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %1) #14, !dbg !1395
    #dbg_value(float %70, !1284, !DIExpression(), !1293)
  %71 = fcmp uge float %70, 0.000000e+00, !dbg !1396
    #dbg_value(i32 poison, !1286, !DIExpression(), !1293)
    #dbg_value(i1 %71, !1285, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1293)
  br i1 %71, label %72, label %95, !dbg !1398

72:                                               ; preds = %61, %68
  %73 = load float, ptr %49, align 4, !dbg !1399
  %74 = fcmp olt float %73, -1.000000e+00, !dbg !1402
  br i1 %74, label %75, label %80, !dbg !1403

75:                                               ; preds = %72
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1404
    #dbg_value(ptr addrspace(271) poison, !1282, !DIExpression(), !1293)
  %77 = load float, ptr %38, align 4, !dbg !1406
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %76, float noundef %77) #14, !dbg !1407
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1408
  %78 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %76) #14, !dbg !1409
    #dbg_value(float %78, !1284, !DIExpression(), !1293)
  %79 = fcmp olt float %78, 0.000000e+00, !dbg !1410
  br i1 %79, label %95, label %96, !dbg !1412

80:                                               ; preds = %72
  %81 = fcmp ogt float %73, 1.000000e+00, !dbg !1413
  br i1 %81, label %82, label %96, !dbg !1415

82:                                               ; preds = %80
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1416
    #dbg_value(ptr addrspace(271) poison, !1282, !DIExpression(), !1293)
  %84 = load float, ptr %38, align 4, !dbg !1418
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %83, float noundef %84) #14, !dbg !1419
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1420
  %85 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %83) #14, !dbg !1421
    #dbg_value(float %85, !1284, !DIExpression(), !1293)
  %86 = fcmp olt float %85, 0.000000e+00, !dbg !1422
  br i1 %86, label %95, label %96, !dbg !1424

87:                                               ; preds = %57, %55
  %88 = phi i64 [ 48, %55 ], [ 32, %57 ]
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 %88, !dbg !1425
  %90 = load float, ptr %38, align 4, !dbg !1425
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %89, float noundef %90) #14, !dbg !1425
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %5) #14, !dbg !1425
  %91 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %89) #14, !dbg !1425
  %92 = freeze float %91, !dbg !1425
  %93 = fcmp uge float %92, 0.000000e+00, !dbg !1425
  %94 = zext i1 %93 to i32
    #dbg_value(i32 %94, !1286, !DIExpression(), !1293)
    #dbg_value(i32 %94, !1285, !DIExpression(), !1293)
    #dbg_label(!1291, !1426)
  br i1 %93, label %96, label %95, !dbg !1427

95:                                               ; preds = %61, %68, %82, %75, %34, %87
  br label %96, !dbg !1428

96:                                               ; preds = %75, %80, %82, %66, %57, %42, %87, %95
  %97 = phi i32 [ 2, %95 ], [ %94, %87 ], [ 0, %42 ], [ 0, %57 ], [ 0, %66 ], [ 1, %82 ], [ 1, %80 ], [ 1, %75 ], !dbg !1428
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !1429
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1429
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1429
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1429
  ret i32 %97, !dbg !1430
}

; Function Attrs: noimplicitfloat
declare !dbg !1431 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1432 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1435 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDbg_FreeFile() local_unnamed_addr #4 !dbg !1438 {
  %1 = load i32, ptr @gStgDbgExternFile, align 4, !dbg !1441
  %2 = icmp eq i32 %1, 1, !dbg !1443
  br i1 %2, label %11, label %3, !dbg !1444

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1445
    #dbg_value(ptr addrspace(271) %4, !1440, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1447)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1448
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1448
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1450
  br i1 %7, label %11, label %8, !dbg !1451

8:                                                ; preds = %3
  tail call void @Port_TerrainReset() #14, !dbg !1452
  tail call void @StgRigid_Term() #14, !dbg !1455
  store ptr addrspace(271) null, ptr @gBtlStage, align 4, !dbg !1456
  tail call void @StgAmb_Stop() #14, !dbg !1457
  tail call void @StgModel_ClearAnims() #14, !dbg !1458
  %9 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1459
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1460
  tail call void @Heap_Free(ptr noundef %10) #14, !dbg !1461
  store ptr addrspace(271) null, ptr addrspace(271) %5, align 4, !dbg !1462
  br label %11, !dbg !1463

11:                                               ; preds = %3, %8, %0
  ret void, !dbg !1464
}

; Function Attrs: noimplicitfloat
declare !dbg !1465 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgDbg_Reset() local_unnamed_addr #6 !dbg !1467 {
  store i32 0, ptr @gStgDbgUnk, align 4, !dbg !1468
  store i32 0, ptr @gStgDbgState, align 4, !dbg !1471
  ret void, !dbg !1473
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDbg_Unload() local_unnamed_addr #4 !dbg !1474 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1477
    #dbg_value(ptr addrspace(271) %1, !1476, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1478)
  tail call void @Port_TerrainReset() #14, !dbg !1479
  tail call void @StgRigid_Term() #14, !dbg !1481
  store ptr addrspace(271) null, ptr @gBtlStage, align 4, !dbg !1482
  tail call void @StgAmb_Stop() #14, !dbg !1483
  tail call void @StgModel_ClearAnims() #14, !dbg !1484
  %2 = load i32, ptr @gStgDbgExternFile, align 4, !dbg !1485
  %3 = icmp eq i32 %2, 1, !dbg !1487
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1478
  br i1 %3, label %5, label %6, !dbg !1488

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !1476, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1478)
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1489
  br label %12, !dbg !1491

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1492
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1494
  br i1 %8, label %11, label %9, !dbg !1495

9:                                                ; preds = %6
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1496
  tail call void @Heap_Free(ptr noundef %10) #14, !dbg !1498
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1499
  br label %11, !dbg !1500

11:                                               ; preds = %9, %6
  store i32 0, ptr @gStgDbgState, align 4, !dbg !1501
  tail call void @Port_TerrainReset() #14, !dbg !1503
  tail call void @StgRigid_Term() #14, !dbg !1505
  store ptr addrspace(271) null, ptr @gBtlStage, align 4, !dbg !1506
  tail call void @StgAmb_Stop() #14, !dbg !1507
  tail call void @StgModel_ClearAnims() #14, !dbg !1508
  store i32 0, ptr @gStgDbgState, align 4, !dbg !1509
  br label %12, !dbg !1511

12:                                               ; preds = %11, %5
  ret void, !dbg !1512
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @StgDbg_RequestFile(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1513 {
    #dbg_value(i32 %0, !1517, !DIExpression(), !1520)
    #dbg_value(i32 %1, !1518, !DIExpression(), !1520)
  %3 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1521
    #dbg_value(ptr addrspace(271) %3, !1519, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1520)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !1522
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1522
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1524
  br i1 %6, label %9, label %7, !dbg !1525

7:                                                ; preds = %2
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1526
  tail call void @Heap_Free(ptr noundef %8) #14, !dbg !1528
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 4, !dbg !1529
  br label %9, !dbg !1530

9:                                                ; preds = %7, %2
  %10 = icmp ne i32 %0, 0, !dbg !1531
  %11 = zext i1 %10 to i32, !dbg !1531
  %12 = tail call ptr @File_Request(i32 noundef %1, ptr noundef null, i32 noundef %11) #14, !dbg !1532
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1533
  store ptr addrspace(271) %13, ptr addrspace(271) %4, align 4, !dbg !1534
  store i32 0, ptr @gStgDbgExternFile, align 4, !dbg !1535
  ret i32 1, !dbg !1536
}

; Function Attrs: noimplicitfloat
declare !dbg !1537 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1540 dso_local void @StgModel_InitStage() local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @StgNode_IsRigid(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !1541 {
    #dbg_value(ptr %0, !1546, !DIExpression(), !1547)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1548
  %3 = load i32, ptr %2, align 4, !dbg !1548
  %4 = icmp eq i32 %3, 1, !dbg !1549
  %5 = zext i1 %4 to i32, !dbg !1550
  ret i32 %5, !dbg !1551
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @Stg_FadeRatio(float noundef %0, float noundef %1) local_unnamed_addr #10 !dbg !1552 {
    #dbg_value(float %0, !1556, !DIExpression(), !1559)
    #dbg_value(float %1, !1557, !DIExpression(), !1559)
  %3 = fsub float %1, %0, !dbg !1560
    #dbg_value(float %3, !1558, !DIExpression(), !1559)
  %4 = fcmp olt float %3, 3.000000e+01, !dbg !1561
  %5 = fdiv float %3, 3.000000e+01, !dbg !1563
  %6 = select i1 %4, float %5, float 1.000000e+00, !dbg !1563
  ret float %6, !dbg !1564
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Stg_FadeByCamDist(ptr noundef readonly captures(none) %0, float noundef %1) local_unnamed_addr #4 !dbg !1565 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1576
    #dbg_assign(i1 poison, !1571, !DIExpression(), !1576, ptr %3, !DIExpression(), !1577)
    #dbg_value(ptr %0, !1569, !DIExpression(), !1577)
    #dbg_value(float %1, !1570, !DIExpression(), !1577)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1578
  %4 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1579
    #dbg_value(ptr addrspace(271) %4, !1572, !DIExpression(), !1577)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !1580
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !1581
  %7 = load float, ptr %0, align 4, !dbg !1582
  %8 = fsub float %6, %7, !dbg !1583
  store float %8, ptr %3, align 4, !dbg !1584, !DIAssignID !1585
    #dbg_assign(float %8, !1571, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1585, ptr %3, !DIExpression(), !1577)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 548, !dbg !1586
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1586
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1587
  %12 = load float, ptr %11, align 4, !dbg !1587
  %13 = fsub float %10, %12, !dbg !1588
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1589
  store float %13, ptr %14, align 4, !dbg !1590, !DIAssignID !1591
    #dbg_assign(float %13, !1571, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1591, ptr %14, !DIExpression(), !1577)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 552, !dbg !1592
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !1592
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1593
  %18 = load float, ptr %17, align 4, !dbg !1593
  %19 = fsub float %16, %18, !dbg !1594
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1595
  store float %19, ptr %20, align 4, !dbg !1596, !DIAssignID !1597
    #dbg_assign(float %19, !1571, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1597, ptr %20, !DIExpression(), !1577)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1598
  store float 1.000000e+00, ptr %21, align 4, !dbg !1599, !DIAssignID !1600
    #dbg_assign(float 1.000000e+00, !1571, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1600, ptr %21, !DIExpression(), !1577)
  %22 = call float @Vec3_Length(ptr noundef nonnull %3) #14, !dbg !1601
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 592, !dbg !1602
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1602
  %25 = fsub float %22, %24, !dbg !1603
    #dbg_value(float %25, !1574, !DIExpression(), !1577)
    #dbg_value(float %1, !1575, !DIExpression(), !1577)
  %26 = fcmp ugt float %25, 0.000000e+00, !dbg !1604
  br i1 %26, label %27, label %35, !dbg !1606

27:                                               ; preds = %2
  %28 = fcmp ogt float %25, 1.000000e+02, !dbg !1607
  br i1 %28, label %35, label %29, !dbg !1609

29:                                               ; preds = %27
  %30 = fcmp ogt float %25, 7.500000e+01, !dbg !1610
  br i1 %30, label %31, label %35, !dbg !1612

31:                                               ; preds = %29
    #dbg_value(float 0.000000e+00, !1575, !DIExpression(), !1577)
  %32 = fadd float %25, -7.500000e+01, !dbg !1613
  %33 = fdiv float %32, 2.500000e+01, !dbg !1615
  %34 = fmul float %1, %33, !dbg !1616
    #dbg_value(float %34, !1575, !DIExpression(), !1577)
  br label %35, !dbg !1617

35:                                               ; preds = %31, %29, %27, %2
  %36 = phi float [ %1, %27 ], [ 0.000000e+00, %2 ], [ %34, %31 ], [ 0.000000e+00, %29 ], !dbg !1577
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1618
  ret float %36, !dbg !1619
}

; Function Attrs: noimplicitfloat
declare !dbg !1620 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPart_GetPos(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #4 !dbg !1623 {
    #dbg_value(ptr %0, !1627, !DIExpression(), !1629)
    #dbg_value(ptr %1, !1628, !DIExpression(), !1629)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1630
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1630
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !1631
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1632
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %6) #14, !dbg !1633
  ret void, !dbg !1634
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local float @Stg_WrapRange(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #11 !dbg !1635 {
    #dbg_value(float %0, !1639, !DIExpression(), !1642)
    #dbg_value(float %1, !1640, !DIExpression(), !1642)
    #dbg_value(float %2, !1641, !DIExpression(), !1642)
  %4 = fcmp olt float %2, %0, !dbg !1643
  br i1 %4, label %9, label %5, !dbg !1645

5:                                                ; preds = %3
    #dbg_value(float %2, !1641, !DIExpression(), !1642)
  %6 = fcmp olt float %1, %2, !dbg !1646
  br i1 %6, label %7, label %19, !dbg !1648

7:                                                ; preds = %5
  %8 = fsub float %1, %0
  br label %15, !dbg !1648

9:                                                ; preds = %3
    #dbg_value(float %2, !1641, !DIExpression(), !1642)
  %10 = fsub float %1, %0
  br label %11, !dbg !1649

11:                                               ; preds = %9, %11
  %12 = phi float [ %2, %9 ], [ %13, %11 ]
    #dbg_value(float %12, !1641, !DIExpression(), !1642)
  %13 = fadd float %10, %12, !dbg !1651
    #dbg_value(float %13, !1641, !DIExpression(), !1642)
  %14 = fcmp ogt float %0, %13, !dbg !1653
  br i1 %14, label %11, label %19, !dbg !1654, !llvm.loop !1655

15:                                               ; preds = %7, %15
  %16 = phi float [ %2, %7 ], [ %17, %15 ]
    #dbg_value(float %16, !1641, !DIExpression(), !1642)
  %17 = fsub float %16, %8, !dbg !1658
    #dbg_value(float %17, !1641, !DIExpression(), !1642)
  %18 = fcmp olt float %1, %17, !dbg !1660
  br i1 %18, label %15, label %19, !dbg !1661, !llvm.loop !1662

19:                                               ; preds = %15, %11, %5
  %20 = phi float [ %13, %11 ], [ %2, %5 ], [ %17, %15 ]
    #dbg_value(float %20, !1641, !DIExpression(), !1642)
  ret float %20, !dbg !1665
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #12

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!56, !57, !58, !59, !60, !61, !62}
!llvm.ident = !{!63}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/stg_a.c", directory: "/src")
!2 = !{!3, !6, !15, !17, !19, !47}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPath", file: !8, line: 36, baseType: !9)
!8 = !DIFile(filename: "include/battle/stg_a.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPath", file: !8, line: 31, size: 128, elements: !10)
!10 = !{!11, !12, !13, !14}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !9, file: !8, line: 32, baseType: !3, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !9, file: !8, line: 33, baseType: !3, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !9, file: !8, line: 34, baseType: !3, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !9, file: !8, line: 35, baseType: !3, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !16)
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !18)
!18 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRes", file: !21, line: 111, baseType: !22)
!21 = !DIFile(filename: "include/battle/battle_work.h", directory: "/src")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRes", file: !21, line: 96, size: 640, elements: !23)
!23 = !{!24, !25, !27, !28, !29, !30, !31, !32, !33, !37, !38, !39, !40, !41}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !22, file: !21, line: 97, baseType: !3, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !22, file: !21, line: 98, baseType: !26, size: 32, offset: 32)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !22, file: !21, line: 99, baseType: !26, size: 32, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !22, file: !21, line: 100, baseType: !26, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !22, file: !21, line: 101, baseType: !26, size: 32, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "transition", scope: !22, file: !21, line: 102, baseType: !26, size: 32, offset: 160)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "sndCommon", scope: !22, file: !21, line: 103, baseType: !26, size: 32, offset: 192)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "sndStage", scope: !22, file: !21, line: 104, baseType: !26, size: 32, offset: 224)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "sndChara", scope: !22, file: !21, line: 105, baseType: !34, size: 64, offset: 256)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 64, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 2)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !22, file: !21, line: 106, baseType: !3, size: 32, offset: 320)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "stageSize", scope: !22, file: !21, line: 107, baseType: !3, size: 32, offset: 352)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !22, file: !21, line: 108, baseType: !3, size: 32, offset: 384)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "bankSize", scope: !22, file: !21, line: 109, baseType: !3, size: 32, offset: 416)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !22, file: !21, line: 110, baseType: !42, size: 192, offset: 448)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 192, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 24)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !49, line: 13, baseType: !50)
!49 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !49, line: 8, size: 128, elements: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !50, file: !49, line: 9, baseType: !18, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !50, file: !49, line: 10, baseType: !18, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !50, file: !49, line: 11, baseType: !18, size: 32, offset: 64)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !50, file: !49, line: 12, baseType: !18, size: 32, offset: 96)
!56 = !{i32 7, !"Dwarf Version", i32 4}
!57 = !{i32 2, !"Debug Info Version", i32 3}
!58 = !{i32 1, !"wchar_size", i32 2}
!59 = !{i32 8, !"PIC Level", i32 2}
!60 = !{i32 7, !"uwtable", i32 2}
!61 = !{i32 1, !"MaxTLSAlign", i32 65536}
!62 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!63 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!64 = distinct !DISubprogram(name: "StgOfsTable_Relocate", scope: !65, file: !65, line: 121, type: !66, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !80, keyInstructions: true)
!65 = !DIFile(filename: "src/battle/stg_a.c", directory: "/src")
!66 = !DISubroutineType(types: !67)
!67 = !{null, !68}
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgOfsTable", file: !8, line: 28, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgOfsTable", file: !8, line: 22, size: 160, elements: !71)
!71 = !{!72, !73, !74, !75, !76}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !70, file: !8, line: 23, baseType: !3, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !70, file: !8, line: 24, baseType: !3, size: 32, offset: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !70, file: !8, line: 25, baseType: !3, size: 32, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "relocated", scope: !70, file: !8, line: 26, baseType: !3, size: 32, offset: 96)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !70, file: !8, line: 27, baseType: !77, size: 32, offset: 128)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 32, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 1)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "t", arg: 1, scope: !64, file: !65, line: 121, type: !68)
!82 = !DILocalVariable(name: "i", scope: !64, file: !65, line: 122, type: !3)
!83 = !DILocation(line: 0, scope: !64)
!84 = !DILocation(line: 124, column: 12, scope: !85)
!85 = distinct !DILexicalBlock(scope: !64, file: !65, line: 124, column: 9)
!86 = !DILocation(line: 124, column: 22, scope: !85, atomGroup: 1, atomRank: 2)
!87 = !DILocation(line: 124, column: 22, scope: !85, atomGroup: 1, atomRank: 1)
!88 = !DILocation(line: 125, column: 23, scope: !89, atomGroup: 89, atomRank: 1)
!89 = distinct !DILexicalBlock(scope: !90, file: !65, line: 125, column: 9)
!90 = distinct !DILexicalBlock(scope: !85, file: !65, line: 124, column: 28)
!91 = !DILocation(line: 125, column: 9, scope: !90, atomGroup: 90, atomRank: 1)
!92 = !DILocation(line: 125, column: 23, scope: !89, atomGroup: 3, atomRank: 1)
!93 = !DILocation(line: 125, column: 9, scope: !90)
!94 = !DILocation(line: 126, column: 13, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !65, line: 125, column: 40)
!96 = !DILocation(line: 126, column: 27, scope: !95)
!97 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 5, atomRank: 2)
!98 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 5, atomRank: 1)
!99 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 154, atomRank: 2)
!100 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 154, atomRank: 1)
!101 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 158, atomRank: 2)
!102 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 158, atomRank: 1)
!103 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 162, atomRank: 2)
!104 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 162, atomRank: 1)
!105 = !DILocation(line: 125, column: 36, scope: !89, atomGroup: 163, atomRank: 2)
!106 = !DILocation(line: 125, column: 9, scope: !90, atomGroup: 165, atomRank: 1)
!107 = distinct !{!107, !93, !108}
!108 = !DILocation(line: 127, column: 9, scope: !90)
!109 = !DILocation(line: 125, column: 9, scope: !90, atomGroup: 4, atomRank: 1)
!110 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 150, atomRank: 2)
!111 = !DILocation(line: 126, column: 27, scope: !95, atomGroup: 150, atomRank: 1)
!112 = !DILocation(line: 125, column: 36, scope: !89, atomGroup: 151, atomRank: 2)
!113 = !DILocation(line: 125, column: 9, scope: !90, atomGroup: 153, atomRank: 1)
!114 = distinct !{!114, !115}
!115 = !{!"llvm.loop.unroll.disable"}
!116 = !DILocation(line: 128, column: 22, scope: !90, atomGroup: 8, atomRank: 1)
!117 = !DILocation(line: 129, column: 5, scope: !90)
!118 = !DILocation(line: 130, column: 1, scope: !64, atomGroup: 9, atomRank: 1)
!119 = distinct !DISubprogram(name: "StgOfsTable_Get", scope: !65, file: !65, line: 133, type: !120, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !122, keyInstructions: true)
!120 = !DISubroutineType(types: !121)
!121 = !{!3, !68, !3}
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "t", arg: 1, scope: !119, file: !65, line: 133, type: !68)
!124 = !DILocalVariable(name: "i", arg: 2, scope: !119, file: !65, line: 133, type: !3)
!125 = !DILocation(line: 0, scope: !119)
!126 = !DILocation(line: 134, column: 16, scope: !127)
!127 = distinct !DILexicalBlock(scope: !119, file: !65, line: 134, column: 9)
!128 = !DILocation(line: 134, column: 11, scope: !127, atomGroup: 1, atomRank: 2)
!129 = !DILocation(line: 134, column: 11, scope: !127, atomGroup: 1, atomRank: 1)
!130 = !DILocation(line: 135, column: 19, scope: !131)
!131 = distinct !DILexicalBlock(scope: !127, file: !65, line: 134, column: 23)
!132 = !DILocation(line: 135, column: 16, scope: !131)
!133 = !DILocation(line: 135, column: 16, scope: !131, atomGroup: 2, atomRank: 2)
!134 = !DILocation(line: 135, column: 9, scope: !131, atomGroup: 2, atomRank: 1)
!135 = !DILocation(line: 138, column: 1, scope: !119, atomGroup: 4, atomRank: 1)
!136 = distinct !DISubprogram(name: "StgOfsTable_GetCount", scope: !65, file: !65, line: 141, type: !137, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !139, keyInstructions: true)
!137 = !DISubroutineType(types: !138)
!138 = !{!3, !68}
!139 = !{!140}
!140 = !DILocalVariable(name: "t", arg: 1, scope: !136, file: !65, line: 141, type: !68)
!141 = !DILocation(line: 0, scope: !136)
!142 = !DILocation(line: 142, column: 15, scope: !136)
!143 = !DILocation(line: 142, column: 15, scope: !136, atomGroup: 1, atomRank: 2)
!144 = !DILocation(line: 142, column: 5, scope: !136, atomGroup: 1, atomRank: 1)
!145 = distinct !DISubprogram(name: "StgPathTable_Relocate", scope: !65, file: !65, line: 146, type: !146, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !157, keyInstructions: true)
!146 = !DISubroutineType(types: !147)
!147 = !{null, !148}
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPathTable", file: !8, line: 44, baseType: !150)
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPathTable", file: !8, line: 38, size: 160, elements: !151)
!151 = !{!152, !153, !154, !155, !156}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !150, file: !8, line: 39, baseType: !3, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !150, file: !8, line: 40, baseType: !3, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !150, file: !8, line: 41, baseType: !3, size: 32, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "paths", scope: !150, file: !8, line: 42, baseType: !6, size: 32, offset: 96)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "relocated", scope: !150, file: !8, line: 43, baseType: !3, size: 32, offset: 128)
!157 = !{!158, !159, !160}
!158 = !DILocalVariable(name: "t", arg: 1, scope: !145, file: !65, line: 146, type: !148)
!159 = !DILocalVariable(name: "i", scope: !145, file: !65, line: 147, type: !3)
!160 = !DILocalVariable(name: "p", scope: !145, file: !65, line: 148, type: !6)
!161 = !DILocation(line: 0, scope: !145)
!162 = !DILocation(line: 150, column: 12, scope: !163)
!163 = distinct !DILexicalBlock(scope: !145, file: !65, line: 150, column: 9)
!164 = !DILocation(line: 150, column: 22, scope: !163, atomGroup: 1, atomRank: 2)
!165 = !DILocation(line: 150, column: 22, scope: !163, atomGroup: 1, atomRank: 1)
!166 = !DILocation(line: 151, column: 56, scope: !167)
!167 = distinct !DILexicalBlock(scope: !163, file: !65, line: 150, column: 28)
!168 = !DILocation(line: 151, column: 48, scope: !167)
!169 = !DILocation(line: 151, column: 64, scope: !167)
!170 = !DILocation(line: 151, column: 62, scope: !167, atomGroup: 2, atomRank: 3)
!171 = !DILocation(line: 151, column: 20, scope: !167, atomGroup: 2, atomRank: 2)
!172 = !DILocation(line: 151, column: 18, scope: !167, atomGroup: 2, atomRank: 1)
!173 = !DILocation(line: 153, column: 28, scope: !174)
!174 = distinct !DILexicalBlock(scope: !167, file: !65, line: 153, column: 9)
!175 = !DILocation(line: 153, column: 23, scope: !174, atomGroup: 91, atomRank: 1)
!176 = !DILocation(line: 153, column: 9, scope: !167, atomGroup: 92, atomRank: 1)
!177 = !DILocation(line: 154, column: 16, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !65, line: 153, column: 45)
!179 = !DILocation(line: 154, column: 23, scope: !178)
!180 = !DILocation(line: 154, column: 23, scope: !178, atomGroup: 7, atomRank: 2)
!181 = !DILocation(line: 154, column: 23, scope: !178, atomGroup: 7, atomRank: 1)
!182 = !DILocation(line: 153, column: 36, scope: !174, atomGroup: 8, atomRank: 2)
!183 = !DILocation(line: 153, column: 41, scope: !174, atomGroup: 9, atomRank: 2)
!184 = !DILocation(line: 153, column: 23, scope: !174, atomGroup: 5, atomRank: 1)
!185 = !DILocation(line: 153, column: 9, scope: !167, atomGroup: 6, atomRank: 1)
!186 = distinct !{!186, !187, !188}
!187 = !DILocation(line: 153, column: 9, scope: !167)
!188 = !DILocation(line: 155, column: 9, scope: !167)
!189 = !DILocation(line: 156, column: 22, scope: !167, atomGroup: 11, atomRank: 1)
!190 = !DILocation(line: 157, column: 5, scope: !167)
!191 = !DILocation(line: 158, column: 1, scope: !145, atomGroup: 12, atomRank: 1)
!192 = distinct !DISubprogram(name: "BtlStage_IsReady", scope: !65, file: !65, line: 161, type: !193, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!193 = !DISubroutineType(types: !194)
!194 = !{!3}
!195 = !DILocation(line: 162, column: 9, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !65, line: 162, column: 9)
!197 = !DILocation(line: 162, column: 19, scope: !196, atomGroup: 1, atomRank: 2)
!198 = !DILocation(line: 162, column: 19, scope: !196, atomGroup: 1, atomRank: 1)
!199 = !DILocation(line: 165, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !192, file: !65, line: 165, column: 9)
!201 = !DILocation(line: 165, column: 27, scope: !200)
!202 = !DILocation(line: 165, column: 33, scope: !200)
!203 = !DILocation(line: 165, column: 33, scope: !200, atomGroup: 3, atomRank: 2)
!204 = !DILocation(line: 165, column: 33, scope: !200, atomGroup: 3, atomRank: 1)
!205 = !DILocation(line: 168, column: 9, scope: !206)
!206 = distinct !DILexicalBlock(scope: !192, file: !65, line: 168, column: 9)
!207 = !DILocation(line: 168, column: 20, scope: !206)
!208 = !DILocation(line: 168, column: 26, scope: !206)
!209 = !DILocation(line: 0, scope: !192)
!210 = !DILocation(line: 172, column: 1, scope: !192, atomGroup: 8, atomRank: 1)
!211 = !DISubprogram(name: "Battle_GetWork", scope: !212, file: !212, line: 263, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!212 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!213 = !DISubroutineType(types: !214)
!214 = !{!215}
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 64)
!216 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !212, line: 260, baseType: !217)
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !212, line: 252, size: 53248, elements: !218)
!218 = !{!219, !316, !326, !354, !371, !372, !373}
!219 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !217, file: !212, line: 253, baseType: !220, size: 11584)
!220 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !212, line: 210, baseType: !221)
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !212, line: 201, size: 11584, elements: !222)
!222 = !{!223, !227, !228, !241, !254, !255, !314, !315}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !221, file: !212, line: 202, baseType: !224, size: 32)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 32, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 4)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !221, file: !212, line: 203, baseType: !3, size: 32, offset: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !221, file: !212, line: 204, baseType: !229, size: 288, offset: 64)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !212, line: 189, baseType: !230)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !212, line: 179, size: 288, elements: !231)
!231 = !{!232, !233, !234, !235, !236, !237, !238, !239, !240}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !230, file: !212, line: 180, baseType: !3, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !230, file: !212, line: 181, baseType: !3, size: 32, offset: 32)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !230, file: !212, line: 182, baseType: !3, size: 32, offset: 64)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !230, file: !212, line: 183, baseType: !3, size: 32, offset: 96)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !230, file: !212, line: 184, baseType: !3, size: 32, offset: 128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !230, file: !212, line: 185, baseType: !3, size: 32, offset: 160)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !230, file: !212, line: 186, baseType: !3, size: 32, offset: 192)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !230, file: !212, line: 187, baseType: !3, size: 32, offset: 224)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !230, file: !212, line: 188, baseType: !3, size: 32, offset: 256)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !221, file: !212, line: 205, baseType: !242, size: 1152, offset: 352)
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !212, line: 198, baseType: !243)
!243 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !212, line: 192, size: 1152, elements: !244)
!244 = !{!245, !246, !248, !249, !250}
!245 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !243, file: !212, line: 193, baseType: !3, size: 32)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !243, file: !212, line: 194, baseType: !247, size: 64, offset: 32)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 64, elements: !35)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !243, file: !212, line: 195, baseType: !247, size: 64, offset: 96)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !243, file: !212, line: 196, baseType: !3, size: 32, offset: 160)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !243, file: !212, line: 197, baseType: !251, size: 960, offset: 192)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 960, elements: !252)
!252 = !{!253}
!253 = !DISubrange(count: 120)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !221, file: !212, line: 206, baseType: !3, size: 32, offset: 1504)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !221, file: !212, line: 207, baseType: !256, size: 9984, offset: 1536)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !257, size: 9984, elements: !35)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !212, line: 176, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !212, line: 162, size: 4992, elements: !259)
!259 = !{!260, !261, !290, !291, !292, !293, !294, !295, !296, !304, !311, !312, !313}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !258, file: !212, line: 163, baseType: !3, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !258, file: !212, line: 164, baseType: !262, size: 4000, offset: 32)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !263, size: 4000, elements: !288)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !212, line: 147, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !212, line: 132, size: 800, elements: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !281, !283, !284, !286, !287}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !264, file: !212, line: 133, baseType: !3, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !264, file: !212, line: 134, baseType: !3, size: 32, offset: 32)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !264, file: !212, line: 135, baseType: !3, size: 32, offset: 64)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !264, file: !212, line: 136, baseType: !3, size: 32, offset: 96)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !264, file: !212, line: 137, baseType: !17, size: 32, offset: 128)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !264, file: !212, line: 138, baseType: !272, size: 128, offset: 160)
!272 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !212, line: 129, baseType: !273)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !212, line: 127, size: 128, elements: !274)
!274 = !{!275}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !273, file: !212, line: 128, baseType: !276, size: 128)
!276 = !DICompositeType(tag: DW_TAG_array_type, baseType: !277, size: 128, elements: !279)
!277 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !278)
!278 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!279 = !{!280}
!280 = !DISubrange(count: 8)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !264, file: !212, line: 139, baseType: !282, size: 256, offset: 288)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 256, elements: !279)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !264, file: !212, line: 141, baseType: !3, size: 32, offset: 544)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !264, file: !212, line: 143, baseType: !285, size: 128, offset: 576)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 128, elements: !225)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !264, file: !212, line: 144, baseType: !26, size: 32, offset: 704)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !264, file: !212, line: 146, baseType: !34, size: 64, offset: 736)
!288 = !{!289}
!289 = !DISubrange(count: 5)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !258, file: !212, line: 165, baseType: !3, size: 32, offset: 4032)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !258, file: !212, line: 166, baseType: !3, size: 32, offset: 4064)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !258, file: !212, line: 167, baseType: !3, size: 32, offset: 4096)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !258, file: !212, line: 168, baseType: !3, size: 32, offset: 4128)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !258, file: !212, line: 169, baseType: !3, size: 32, offset: 4160)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !258, file: !212, line: 170, baseType: !3, size: 32, offset: 4192)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !258, file: !212, line: 171, baseType: !297, size: 512, offset: 4224)
!297 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !212, line: 159, baseType: !298)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !212, line: 157, size: 512, elements: !299)
!299 = !{!300}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !298, file: !212, line: 158, baseType: !301, size: 512)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !302, size: 512, elements: !279)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !303)
!303 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !258, file: !212, line: 172, baseType: !305, size: 96, offset: 4736)
!305 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !212, line: 154, baseType: !306)
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !212, line: 150, size: 96, elements: !307)
!307 = !{!308, !309, !310}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !306, file: !212, line: 151, baseType: !3, size: 32)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !306, file: !212, line: 152, baseType: !3, size: 32, offset: 32)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !306, file: !212, line: 153, baseType: !3, size: 32, offset: 64)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !258, file: !212, line: 173, baseType: !305, size: 96, offset: 4832)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !258, file: !212, line: 174, baseType: !3, size: 32, offset: 4928)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !258, file: !212, line: 175, baseType: !3, size: 32, offset: 4960)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !221, file: !212, line: 208, baseType: !3, size: 32, offset: 11520)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !221, file: !212, line: 209, baseType: !3, size: 32, offset: 11552)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !217, file: !212, line: 254, baseType: !317, size: 40064, offset: 11584)
!317 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !212, line: 217, baseType: !318)
!318 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !212, line: 213, size: 40064, elements: !319)
!319 = !{!320, !321, !322}
!320 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !318, file: !212, line: 214, baseType: !3, size: 32)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !318, file: !212, line: 215, baseType: !3, size: 32, offset: 32)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !318, file: !212, line: 216, baseType: !323, size: 40000, offset: 64)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !263, size: 40000, elements: !324)
!324 = !{!325}
!325 = !DISubrange(count: 50)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !217, file: !212, line: 255, baseType: !327, size: 576, offset: 51648)
!327 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !212, line: 233, baseType: !328)
!328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !212, line: 221, size: 576, elements: !329)
!329 = !{!330, !331, !332, !333, !334, !335, !336, !337, !338, !340, !353}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !328, file: !212, line: 222, baseType: !3, size: 32)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !328, file: !212, line: 223, baseType: !3, size: 32, offset: 32)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !328, file: !212, line: 224, baseType: !3, size: 32, offset: 64)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !328, file: !212, line: 225, baseType: !3, size: 32, offset: 96)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !328, file: !212, line: 226, baseType: !302, size: 64, offset: 128)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !328, file: !212, line: 227, baseType: !3, size: 32, offset: 192)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !328, file: !212, line: 228, baseType: !247, size: 64, offset: 224)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !328, file: !212, line: 229, baseType: !247, size: 64, offset: 288)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !328, file: !212, line: 230, baseType: !339, size: 64, offset: 352)
!339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 64, elements: !35)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !328, file: !212, line: 231, baseType: !341, size: 128, offset: 416)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !212, line: 124, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !212, line: 116, size: 128, elements: !343)
!343 = !{!344, !345, !348, !349, !350, !351, !352}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !342, file: !212, line: 117, baseType: !15, size: 32)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !342, file: !212, line: 118, baseType: !346, size: 16, offset: 32)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !347)
!347 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !342, file: !212, line: 119, baseType: !346, size: 16, offset: 48)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !342, file: !212, line: 120, baseType: !346, size: 16, offset: 64)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !342, file: !212, line: 121, baseType: !346, size: 16, offset: 80)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !342, file: !212, line: 122, baseType: !346, size: 16, offset: 96)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !342, file: !212, line: 123, baseType: !346, size: 16, offset: 112)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !328, file: !212, line: 232, baseType: !3, size: 32, offset: 544)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !217, file: !212, line: 256, baseType: !355, size: 896, offset: 52224)
!355 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !212, line: 249, baseType: !356)
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !212, line: 243, size: 896, elements: !357)
!357 = !{!358, !359, !360, !369, !370}
!358 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !356, file: !212, line: 244, baseType: !3, size: 32)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !356, file: !212, line: 245, baseType: !3, size: 32, offset: 32)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !356, file: !212, line: 246, baseType: !361, size: 768, offset: 64)
!361 = !DICompositeType(tag: DW_TAG_array_type, baseType: !362, size: 768, elements: !35)
!362 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !212, line: 240, baseType: !363)
!363 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !212, line: 236, size: 384, elements: !364)
!364 = !{!365, !367, !368}
!365 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !363, file: !212, line: 237, baseType: !366, size: 128)
!366 = !DICompositeType(tag: DW_TAG_array_type, baseType: !302, size: 128, elements: !35)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !363, file: !212, line: 238, baseType: !366, size: 128, offset: 128)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !363, file: !212, line: 239, baseType: !366, size: 128, offset: 256)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !356, file: !212, line: 247, baseType: !3, size: 32, offset: 832)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !356, file: !212, line: 248, baseType: !3, size: 32, offset: 864)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !217, file: !212, line: 257, baseType: !302, size: 64, offset: 53120)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !217, file: !212, line: 258, baseType: !3, size: 32, offset: 53184)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !217, file: !212, line: 259, baseType: !3, size: 32, offset: 53216)
!374 = distinct !DISubprogram(name: "BtlStage_Reset", scope: !65, file: !65, line: 175, type: !375, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!375 = !DISubroutineType(types: !376)
!376 = !{null}
!377 = !DILocation(line: 177, column: 42, scope: !378)
!378 = distinct !DILexicalBlock(scope: !374, file: !65, line: 177, column: 5)
!379 = !DILocation(line: 179, column: 5, scope: !374)
!380 = !DILocation(line: 179, column: 16, scope: !374)
!381 = !DILocation(line: 179, column: 22, scope: !374, atomGroup: 1, atomRank: 1)
!382 = !DILocation(line: 180, column: 23, scope: !374)
!383 = !DILocation(line: 180, column: 5, scope: !374)
!384 = !DILocation(line: 181, column: 5, scope: !374)
!385 = !DILocation(line: 182, column: 5, scope: !374)
!386 = !DILocation(line: 183, column: 5, scope: !374)
!387 = !DILocation(line: 184, column: 5, scope: !374)
!388 = !DILocation(line: 185, column: 1, scope: !374, atomGroup: 2, atomRank: 1)
!389 = !DISubprogram(name: "Port_TerrainReset", scope: !65, file: !65, line: 177, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubprogram(name: "BtlStage_BindFile", scope: !8, file: !8, line: 283, type: !391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubroutineType(types: !392)
!392 = !{null, !393}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !394, size: 64)
!394 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStage", file: !8, line: 217, baseType: !395)
!395 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStage", file: !8, line: 204, size: 608, elements: !396)
!396 = !{!397, !398, !498, !499, !500, !501, !502, !506, !507, !520, !528, !529}
!397 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !395, file: !8, line: 205, baseType: !3, size: 32)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !395, file: !8, line: 206, baseType: !399, size: 32, offset: 32)
!399 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !400, size: 32)
!400 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgDataA", file: !8, line: 135, baseType: !401)
!401 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgDataA", file: !8, line: 112, size: 1344, elements: !402)
!402 = !{!403, !404, !405, !406, !421, !422, !431, !432, !439, !440, !449, !450, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !482, !483, !484, !485, !486, !487, !488, !489, !490, !491, !492, !493, !494, !495, !496, !497}
!403 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !401, file: !8, line: 113, baseType: !3, size: 32)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !401, file: !8, line: 114, baseType: !3, size: 32, offset: 32)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !401, file: !8, line: 115, baseType: !3, size: 32, offset: 64)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "objDefs", scope: !401, file: !8, line: 115, baseType: !407, size: 32, offset: 96)
!407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !408, size: 32)
!408 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgObjDef", file: !8, line: 75, baseType: !409)
!409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgObjDef", file: !8, line: 67, size: 512, elements: !410)
!410 = !{!411, !412, !413, !414, !415, !419, !420}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !409, file: !8, line: 68, baseType: !3, size: 32)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !409, file: !8, line: 69, baseType: !3, size: 32, offset: 32)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !409, file: !8, line: 70, baseType: !3, size: 32, offset: 64)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !409, file: !8, line: 71, baseType: !3, size: 32, offset: 96)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !409, file: !8, line: 72, baseType: !416, size: 128, offset: 128)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !417)
!417 = !{!418}
!418 = !DISubrange(count: 16)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !409, file: !8, line: 73, baseType: !48, size: 128, offset: 256)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !409, file: !8, line: 74, baseType: !416, size: 128, offset: 384)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "envCount", scope: !401, file: !8, line: 116, baseType: !3, size: 32, offset: 128)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "env", scope: !401, file: !8, line: 116, baseType: !423, size: 32, offset: 160)
!423 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !424, size: 32)
!424 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgEnv", file: !8, line: 94, baseType: !425)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgEnv", file: !8, line: 89, size: 128, elements: !426)
!426 = !{!427, !428, !429, !430}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !425, file: !8, line: 90, baseType: !3, size: 32)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !425, file: !8, line: 91, baseType: !3, size: 32, offset: 32)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "waterY", scope: !425, file: !8, line: 92, baseType: !17, size: 32, offset: 64)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "changeKind", scope: !425, file: !8, line: 93, baseType: !3, size: 32, offset: 96)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "lightCount", scope: !401, file: !8, line: 117, baseType: !3, size: 32, offset: 192)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !401, file: !8, line: 117, baseType: !433, size: 32, offset: 224)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 32)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgLight", file: !8, line: 106, baseType: !435)
!435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgLight", file: !8, line: 103, size: 256, elements: !436)
!436 = !{!437, !438}
!437 = !DIDerivedType(tag: DW_TAG_member, name: "dirA", scope: !435, file: !8, line: 104, baseType: !48, size: 128)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !435, file: !8, line: 105, baseType: !48, size: 128, offset: 128)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "pointCount", scope: !401, file: !8, line: 118, baseType: !3, size: 32, offset: 256)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !401, file: !8, line: 118, baseType: !441, size: 32, offset: 288)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !442, size: 32)
!442 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgVec", file: !8, line: 108, baseType: !443)
!443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgVec", file: !8, line: 108, size: 128, elements: !444)
!444 = !{!445, !446, !447, !448}
!445 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !443, file: !8, line: 108, baseType: !17, size: 32)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !443, file: !8, line: 108, baseType: !17, size: 32, offset: 32)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !443, file: !8, line: 108, baseType: !17, size: 32, offset: 64)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !443, file: !8, line: 108, baseType: !17, size: 32, offset: 96)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "startCount", scope: !401, file: !8, line: 119, baseType: !3, size: 32, offset: 320)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "starts", scope: !401, file: !8, line: 119, baseType: !451, size: 32, offset: 352)
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 32)
!452 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPlace", file: !8, line: 100, baseType: !453)
!453 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPlace", file: !8, line: 97, size: 256, elements: !454)
!454 = !{!455, !456}
!455 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !453, file: !8, line: 98, baseType: !48, size: 128)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !453, file: !8, line: 99, baseType: !48, size: 128, offset: 128)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "altCount", scope: !401, file: !8, line: 120, baseType: !3, size: 32, offset: 384)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "altStarts", scope: !401, file: !8, line: 120, baseType: !451, size: 32, offset: 416)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "placeCount", scope: !401, file: !8, line: 121, baseType: !3, size: 32, offset: 448)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "places", scope: !401, file: !8, line: 121, baseType: !451, size: 32, offset: 480)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "count40", scope: !401, file: !8, line: 122, baseType: !3, size: 32, offset: 512)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "list40", scope: !401, file: !8, line: 122, baseType: !441, size: 32, offset: 544)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "count48", scope: !401, file: !8, line: 123, baseType: !3, size: 32, offset: 576)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "list48", scope: !401, file: !8, line: 123, baseType: !26, size: 32, offset: 608)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "count50", scope: !401, file: !8, line: 124, baseType: !3, size: 32, offset: 640)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "list50", scope: !401, file: !8, line: 124, baseType: !26, size: 32, offset: 672)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "count58", scope: !401, file: !8, line: 125, baseType: !3, size: 32, offset: 704)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "list58", scope: !401, file: !8, line: 125, baseType: !451, size: 32, offset: 736)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "count60", scope: !401, file: !8, line: 126, baseType: !3, size: 32, offset: 768)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "list60", scope: !401, file: !8, line: 126, baseType: !471, size: 32, offset: 800)
!471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !472, size: 32)
!472 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgRec18", file: !8, line: 109, baseType: !473)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgRec18", file: !8, line: 109, size: 192, elements: !474)
!474 = !{!475, !476, !477, !478}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !473, file: !8, line: 109, baseType: !17, size: 32)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !473, file: !8, line: 109, baseType: !17, size: 32, offset: 32)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !473, file: !8, line: 109, baseType: !17, size: 32, offset: 64)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !473, file: !8, line: 109, baseType: !479, size: 96, offset: 96)
!479 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 96, elements: !480)
!480 = !{!481}
!481 = !DISubrange(count: 12)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "count68", scope: !401, file: !8, line: 127, baseType: !3, size: 32, offset: 832)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "list68", scope: !401, file: !8, line: 127, baseType: !26, size: 32, offset: 864)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "count70", scope: !401, file: !8, line: 128, baseType: !3, size: 32, offset: 896)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "list70", scope: !401, file: !8, line: 128, baseType: !26, size: 32, offset: 928)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "count78", scope: !401, file: !8, line: 129, baseType: !3, size: 32, offset: 960)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "list78", scope: !401, file: !8, line: 129, baseType: !26, size: 32, offset: 992)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "count80", scope: !401, file: !8, line: 130, baseType: !3, size: 32, offset: 1024)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "list80", scope: !401, file: !8, line: 130, baseType: !26, size: 32, offset: 1056)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "count88", scope: !401, file: !8, line: 131, baseType: !3, size: 32, offset: 1088)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "list88", scope: !401, file: !8, line: 131, baseType: !26, size: 32, offset: 1120)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "count90", scope: !401, file: !8, line: 132, baseType: !3, size: 32, offset: 1152)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "list90", scope: !401, file: !8, line: 132, baseType: !26, size: 32, offset: 1184)
!494 = !DIDerivedType(tag: DW_TAG_member, name: "count98", scope: !401, file: !8, line: 133, baseType: !3, size: 32, offset: 1216)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "list98", scope: !401, file: !8, line: 133, baseType: !26, size: 32, offset: 1248)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "countA0", scope: !401, file: !8, line: 134, baseType: !3, size: 32, offset: 1280)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "listA0", scope: !401, file: !8, line: 134, baseType: !26, size: 32, offset: 1312)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !395, file: !8, line: 207, baseType: !3, size: 32, offset: 64)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !395, file: !8, line: 208, baseType: !3, size: 32, offset: 96)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "timerCount", scope: !395, file: !8, line: 209, baseType: !15, size: 32, offset: 128)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "timers", scope: !395, file: !8, line: 210, baseType: !26, size: 32, offset: 160)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !395, file: !8, line: 211, baseType: !503, size: 256, offset: 192)
!503 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 256, elements: !504)
!504 = !{!505}
!505 = !DISubrange(count: 32)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "zoneCount", scope: !395, file: !8, line: 212, baseType: !15, size: 32, offset: 448)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "zones", scope: !395, file: !8, line: 213, baseType: !508, size: 32, offset: 480)
!508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !509, size: 32)
!509 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgZone", file: !8, line: 146, baseType: !510)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgZone", file: !8, line: 138, size: 512, elements: !511)
!511 = !{!512, !513, !514, !515, !517, !518, !519}
!512 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !510, file: !8, line: 139, baseType: !3, size: 32)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !510, file: !8, line: 140, baseType: !3, size: 32, offset: 32)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "nearCount", scope: !510, file: !8, line: 141, baseType: !3, size: 32, offset: 64)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !510, file: !8, line: 142, baseType: !516, size: 32, offset: 96)
!516 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !510, file: !8, line: 143, baseType: !416, size: 128, offset: 128)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !510, file: !8, line: 144, baseType: !48, size: 128, offset: 256)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !510, file: !8, line: 145, baseType: !48, size: 128, offset: 384)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !395, file: !8, line: 214, baseType: !521, size: 32, offset: 512)
!521 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !522, size: 32)
!522 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgBounds", file: !8, line: 153, baseType: !523)
!523 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgBounds", file: !8, line: 149, size: 96, elements: !524)
!524 = !{!525, !526, !527}
!525 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !523, file: !8, line: 150, baseType: !17, size: 32)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !523, file: !8, line: 151, baseType: !17, size: 32, offset: 32)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "bottom", scope: !523, file: !8, line: 152, baseType: !17, size: 32, offset: 64)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !395, file: !8, line: 215, baseType: !15, size: 32, offset: 544)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !395, file: !8, line: 216, baseType: !530, size: 32, offset: 576)
!530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !531, size: 32)
!531 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgObj", file: !8, line: 201, baseType: !532)
!532 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgObj", file: !8, line: 187, size: 640, elements: !533)
!533 = !{!534, !535, !536, !537, !580, !581, !583, !584, !585, !586, !587, !588}
!534 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !532, file: !8, line: 188, baseType: !3, size: 32)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !532, file: !8, line: 189, baseType: !3, size: 32, offset: 32)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !532, file: !8, line: 190, baseType: !3, size: 32, offset: 64)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !532, file: !8, line: 191, baseType: !538, size: 192, offset: 96)
!538 = !DICompositeType(tag: DW_TAG_array_type, baseType: !539, size: 192, elements: !578)
!539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !540, size: 32)
!540 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPart", file: !8, line: 180, baseType: !541)
!541 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPart", file: !8, line: 173, size: 224, elements: !542)
!542 = !{!543, !544, !545, !546, !574, !575, !576, !577}
!543 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !541, file: !8, line: 174, baseType: !277, size: 16)
!544 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !541, file: !8, line: 175, baseType: !277, size: 16, offset: 16)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !541, file: !8, line: 176, baseType: !3, size: 32, offset: 32)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !541, file: !8, line: 177, baseType: !547, size: 32, offset: 64)
!547 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !548, size: 32)
!548 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgNode", file: !8, line: 170, baseType: !549)
!549 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgNode", file: !8, line: 164, size: 640, elements: !550)
!550 = !{!551, !558, !559, !572, !573}
!551 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !549, file: !8, line: 165, baseType: !552, size: 512)
!552 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !49, line: 27, baseType: !553)
!553 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !49, line: 25, size: 512, elements: !554)
!554 = !{!555}
!555 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !553, file: !49, line: 26, baseType: !556, size: 512)
!556 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !557)
!557 = !{!226, !226}
!558 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !549, file: !8, line: 166, baseType: !3, size: 32, offset: 512)
!559 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !549, file: !8, line: 167, baseType: !560, size: 32, offset: 544)
!560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !561, size: 32)
!561 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgKey", file: !8, line: 161, baseType: !562)
!562 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgKey", file: !8, line: 156, size: 256, elements: !563)
!563 = !{!564, !565, !566, !567, !568, !569, !570, !571}
!564 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !562, file: !8, line: 157, baseType: !17, size: 32)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !562, file: !8, line: 157, baseType: !17, size: 32, offset: 32)
!566 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !562, file: !8, line: 157, baseType: !17, size: 32, offset: 64)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !562, file: !8, line: 158, baseType: !3, size: 32, offset: 96)
!568 = !DIDerivedType(tag: DW_TAG_member, name: "rx", scope: !562, file: !8, line: 159, baseType: !17, size: 32, offset: 128)
!569 = !DIDerivedType(tag: DW_TAG_member, name: "ry", scope: !562, file: !8, line: 159, baseType: !17, size: 32, offset: 160)
!570 = !DIDerivedType(tag: DW_TAG_member, name: "rz", scope: !562, file: !8, line: 159, baseType: !17, size: 32, offset: 192)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !562, file: !8, line: 160, baseType: !3, size: 32, offset: 224)
!572 = !DIDerivedType(tag: DW_TAG_member, name: "endFrame", scope: !549, file: !8, line: 168, baseType: !3, size: 32, offset: 576)
!573 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !549, file: !8, line: 169, baseType: !3, size: 32, offset: 608)
!574 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !541, file: !8, line: 178, baseType: !17, size: 32, offset: 96)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !541, file: !8, line: 179, baseType: !17, size: 32, offset: 128)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !541, file: !8, line: 179, baseType: !17, size: 32, offset: 160)
!577 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !541, file: !8, line: 179, baseType: !17, size: 32, offset: 192)
!578 = !{!579}
!579 = !DISubrange(count: 6)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "pieceCount", scope: !532, file: !8, line: 193, baseType: !15, size: 32, offset: 288)
!581 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !532, file: !8, line: 194, baseType: !582, size: 32, offset: 320)
!582 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !539, size: 32)
!583 = !DIDerivedType(tag: DW_TAG_member, name: "animEnd", scope: !532, file: !8, line: 195, baseType: !3, size: 32, offset: 352)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !532, file: !8, line: 196, baseType: !3, size: 32, offset: 384)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !532, file: !8, line: 197, baseType: !3, size: 32, offset: 416)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !532, file: !8, line: 198, baseType: !3, size: 32, offset: 448)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !532, file: !8, line: 199, baseType: !3, size: 32, offset: 480)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !532, file: !8, line: 200, baseType: !48, size: 128, offset: 512)
!589 = !DISubprogram(name: "BtlStage_ResetObjs", scope: !8, file: !8, line: 310, type: !590, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!590 = !DISubroutineType(types: !591)
!591 = !{null, !3}
!592 = !DISubprogram(name: "StgModel_ResetAnims", scope: !65, file: !65, line: 69, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!593 = !DISubprogram(name: "StgRigid_Reset", scope: !65, file: !65, line: 73, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!594 = !DISubprogram(name: "StgAmb_Start", scope: !65, file: !65, line: 81, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!595 = distinct !DISubprogram(name: "BtlStage_Init", scope: !65, file: !65, line: 188, type: !596, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !599, keyInstructions: true)
!596 = !DISubroutineType(types: !597)
!597 = !{null, !393, !598}
!598 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!599 = !{!600, !601}
!600 = !DILocalVariable(name: "stage", arg: 1, scope: !595, file: !65, line: 188, type: !393)
!601 = !DILocalVariable(name: "arg", arg: 2, scope: !595, file: !65, line: 188, type: !598)
!602 = !DILocation(line: 0, scope: !595)
!603 = !DILocation(line: 189, column: 17, scope: !595, atomGroup: 1, atomRank: 2)
!604 = !DILocation(line: 189, column: 15, scope: !595, atomGroup: 1, atomRank: 1)
!605 = !DILocation(line: 190, column: 5, scope: !595)
!606 = !DILocation(line: 191, column: 5, scope: !595)
!607 = !DILocation(line: 192, column: 5, scope: !595)
!608 = !DILocation(line: 192, column: 16, scope: !595)
!609 = !DILocation(line: 192, column: 22, scope: !595, atomGroup: 2, atomRank: 1)
!610 = !DILocation(line: 193, column: 23, scope: !595)
!611 = !DILocation(line: 193, column: 5, scope: !595)
!612 = !DILocation(line: 194, column: 5, scope: !595)
!613 = !DILocation(line: 195, column: 5, scope: !595)
!614 = !DILocation(line: 177, column: 42, scope: !378, inlinedAt: !615)
!615 = distinct !DILocation(line: 196, column: 5, scope: !595)
!616 = !DILocation(line: 179, column: 5, scope: !374, inlinedAt: !615)
!617 = !DILocation(line: 179, column: 16, scope: !374, inlinedAt: !615)
!618 = !DILocation(line: 179, column: 22, scope: !374, inlinedAt: !615, atomGroup: 1, atomRank: 1)
!619 = !DILocation(line: 180, column: 23, scope: !374, inlinedAt: !615)
!620 = !DILocation(line: 180, column: 5, scope: !374, inlinedAt: !615)
!621 = !DILocation(line: 181, column: 5, scope: !374, inlinedAt: !615)
!622 = !DILocation(line: 182, column: 5, scope: !374, inlinedAt: !615)
!623 = !DILocation(line: 183, column: 5, scope: !374, inlinedAt: !615)
!624 = !DILocation(line: 184, column: 5, scope: !374, inlinedAt: !615)
!625 = !DILocation(line: 197, column: 1, scope: !595, atomGroup: 3, atomRank: 1)
!626 = !DISubprogram(name: "BtlStage_Relocate", scope: !65, file: !65, line: 67, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!627 = !DISubroutineType(types: !628)
!628 = !{null, !598}
!629 = !DISubprogram(name: "ColMesh_SetBase", scope: !65, file: !65, line: 72, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!630 = !DISubprogram(name: "StgModel_BindAnims", scope: !65, file: !65, line: 70, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!631 = !DISubprogram(name: "StgRigid_Init", scope: !65, file: !65, line: 74, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = distinct !DISubprogram(name: "BtlStage_Term", scope: !65, file: !65, line: 200, type: !375, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!633 = !DILocation(line: 202, column: 42, scope: !634)
!634 = distinct !DILexicalBlock(scope: !632, file: !65, line: 202, column: 5)
!635 = !DILocation(line: 204, column: 5, scope: !632)
!636 = !DILocation(line: 205, column: 15, scope: !632, atomGroup: 1, atomRank: 1)
!637 = !DILocation(line: 206, column: 5, scope: !632)
!638 = !DILocation(line: 207, column: 5, scope: !632)
!639 = !DILocation(line: 208, column: 1, scope: !632, atomGroup: 2, atomRank: 1)
!640 = !DISubprogram(name: "StgRigid_Term", scope: !65, file: !65, line: 75, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!641 = !DISubprogram(name: "StgAmb_Stop", scope: !65, file: !65, line: 82, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubprogram(name: "StgModel_ClearAnims", scope: !65, file: !65, line: 71, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = distinct !DISubprogram(name: "StgDbg_SetState", scope: !65, file: !65, line: 211, type: !590, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !644, keyInstructions: true)
!644 = !{!645}
!645 = !DILocalVariable(name: "state", arg: 1, scope: !643, file: !65, line: 211, type: !3)
!646 = !DILocation(line: 0, scope: !643)
!647 = !DILocation(line: 212, column: 18, scope: !643, atomGroup: 1, atomRank: 1)
!648 = !DILocation(line: 213, column: 1, scope: !643, atomGroup: 2, atomRank: 1)
!649 = distinct !DISubprogram(name: "StgDbg_Bind", scope: !65, file: !65, line: 216, type: !375, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!650 = !DILocation(line: 673, column: 5, scope: !651, inlinedAt: !652)
!651 = distinct !DISubprogram(name: "StgDbg_BindFile", scope: !65, file: !65, line: 672, type: !375, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!652 = distinct !DILocation(line: 217, column: 5, scope: !649)
!653 = !DILocation(line: 218, column: 5, scope: !649)
!654 = !DILocation(line: 219, column: 1, scope: !649, atomGroup: 1, atomRank: 1)
!655 = !DILocation(line: 673, column: 5, scope: !651)
!656 = !DILocation(line: 674, column: 1, scope: !651, atomGroup: 1, atomRank: 1)
!657 = !DISubprogram(name: "StgFx_Reset", scope: !65, file: !65, line: 84, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!658 = distinct !DISubprogram(name: "StgDbg_PickRandomPlace", scope: !65, file: !65, line: 222, type: !659, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !662, keyInstructions: true)
!659 = !DISubroutineType(types: !660)
!660 = !{null, !661, !661}
!661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!662 = !{!663, !664, !665}
!663 = !DILocalVariable(name: "pos", arg: 1, scope: !658, file: !65, line: 222, type: !661)
!664 = !DILocalVariable(name: "target", arg: 2, scope: !658, file: !65, line: 222, type: !661)
!665 = !DILocalVariable(name: "n", scope: !658, file: !65, line: 223, type: !3)
!666 = !DILocation(line: 0, scope: !658)
!667 = !DILocation(line: 223, column: 13, scope: !658)
!668 = !DILocation(line: 223, column: 25, scope: !658, atomGroup: 1, atomRank: 2)
!669 = !DILocation(line: 225, column: 21, scope: !658)
!670 = !DILocation(line: 225, column: 5, scope: !658)
!671 = !DILocation(line: 226, column: 41, scope: !658)
!672 = !DILocation(line: 226, column: 5, scope: !658)
!673 = !DILocation(line: 227, column: 1, scope: !658, atomGroup: 2, atomRank: 1)
!674 = !DISubprogram(name: "Port_Rand", scope: !65, file: !65, line: 40, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubprogram(name: "Vec4_Copy", scope: !65, file: !65, line: 45, type: !659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = distinct !DISubprogram(name: "StgDbg_GetState", scope: !65, file: !65, line: 230, type: !193, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!677 = !DILocation(line: 231, column: 12, scope: !676, atomGroup: 1, atomRank: 2)
!678 = !DILocation(line: 231, column: 5, scope: !676, atomGroup: 1, atomRank: 1)
!679 = distinct !DISubprogram(name: "StgDbg_ClearState", scope: !65, file: !65, line: 235, type: !375, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!680 = !DILocation(line: 236, column: 18, scope: !679, atomGroup: 1, atomRank: 1)
!681 = !DILocation(line: 237, column: 1, scope: !679, atomGroup: 2, atomRank: 1)
!682 = distinct !DISubprogram(name: "BtlStage_FindZone", scope: !65, file: !65, line: 248, type: !683, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !685, keyInstructions: true)
!683 = !DISubroutineType(types: !684)
!684 = !{!3, !661}
!685 = !{!686, !687, !688, !689, !690}
!686 = !DILocalVariable(name: "pos", arg: 1, scope: !682, file: !65, line: 248, type: !661)
!687 = !DILocalVariable(name: "min", scope: !682, file: !65, line: 249, type: !48)
!688 = !DILocalVariable(name: "max", scope: !682, file: !65, line: 250, type: !48)
!689 = !DILocalVariable(name: "i", scope: !682, file: !65, line: 251, type: !15)
!690 = !DILocalVariable(name: "zones", scope: !682, file: !65, line: 252, type: !508)
!691 = !DILocation(line: 0, scope: !682)
!692 = !DILocation(line: 252, column: 38, scope: !682)
!693 = !DILocation(line: 252, column: 49, scope: !682)
!694 = !DILocation(line: 252, column: 49, scope: !682, atomGroup: 1, atomRank: 2)
!695 = !DILocation(line: 254, column: 19, scope: !696, atomGroup: 93, atomRank: 1)
!696 = distinct !DILexicalBlock(scope: !682, file: !65, line: 254, column: 5)
!697 = !DILocation(line: 254, column: 5, scope: !682, atomGroup: 94, atomRank: 1)
!698 = !DILocation(line: 255, column: 24, scope: !699)
!699 = distinct !DILexicalBlock(scope: !700, file: !65, line: 255, column: 13)
!700 = distinct !DILexicalBlock(scope: !696, file: !65, line: 254, column: 48)
!701 = !DILocation(line: 255, column: 34, scope: !699)
!702 = !DILocation(line: 255, column: 41, scope: !699)
!703 = !DILocation(line: 255, column: 56, scope: !699)
!704 = !DILocation(line: 255, column: 61, scope: !699)
!705 = !DILocation(line: 255, column: 141, scope: !699, atomGroup: 7, atomRank: 2)
!706 = !DILocation(line: 255, column: 217, scope: !699, atomGroup: 9, atomRank: 2)
!707 = !DILocation(line: 255, column: 228, scope: !699, atomGroup: 9, atomRank: 1)
!708 = !DILocation(line: 255, column: 90, scope: !699)
!709 = !DILocation(line: 255, column: 110, scope: !699)
!710 = !DILocation(line: 255, column: 92, scope: !699, atomGroup: 6, atomRank: 2)
!711 = !DILocation(line: 255, column: 43, scope: !699, atomGroup: 5, atomRank: 2)
!712 = !DILocation(line: 255, column: 190, scope: !699, atomGroup: 8, atomRank: 2)
!713 = !DILocation(line: 255, column: 246, scope: !699)
!714 = !DILocation(line: 255, column: 237, scope: !699, atomGroup: 10, atomRank: 2)
!715 = !DILocation(line: 255, column: 248, scope: !699, atomGroup: 10, atomRank: 1)
!716 = !DILocation(line: 254, column: 44, scope: !696, atomGroup: 14, atomRank: 2)
!717 = !DILocation(line: 254, column: 19, scope: !696, atomGroup: 3, atomRank: 1)
!718 = !DILocation(line: 254, column: 5, scope: !682, atomGroup: 4, atomRank: 1)
!719 = distinct !{!719, !720, !721}
!720 = !DILocation(line: 254, column: 5, scope: !682)
!721 = !DILocation(line: 258, column: 5, scope: !682)
!722 = !DILocation(line: 260, column: 1, scope: !682, atomGroup: 17, atomRank: 1)
!723 = distinct !DISubprogram(name: "BtlStage_GetRadius", scope: !65, file: !65, line: 263, type: !724, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !726, keyInstructions: true)
!724 = !DISubroutineType(types: !725)
!725 = !{!17}
!726 = !{!727}
!727 = !DILocalVariable(name: "b", scope: !723, file: !65, line: 264, type: !521)
!728 = !DILocation(line: 162, column: 9, scope: !196, inlinedAt: !729)
!729 = distinct !DILocation(line: 266, column: 10, scope: !730)
!730 = distinct !DILexicalBlock(scope: !723, file: !65, line: 266, column: 9)
!731 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !729, atomGroup: 1, atomRank: 2)
!732 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !729, atomGroup: 1, atomRank: 1)
!733 = !DILocation(line: 165, column: 9, scope: !200, inlinedAt: !729)
!734 = !DILocation(line: 165, column: 27, scope: !200, inlinedAt: !729)
!735 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !729)
!736 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !729, atomGroup: 3, atomRank: 2)
!737 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !729, atomGroup: 3, atomRank: 1)
!738 = !DILocation(line: 168, column: 9, scope: !206, inlinedAt: !729)
!739 = !DILocation(line: 168, column: 20, scope: !206, inlinedAt: !729)
!740 = !DILocation(line: 168, column: 26, scope: !206, inlinedAt: !729)
!741 = !DILocation(line: 266, column: 10, scope: !730, atomGroup: 1, atomRank: 2)
!742 = !DILocation(line: 266, column: 9, scope: !730, atomGroup: 1, atomRank: 1)
!743 = !DILocation(line: 267, column: 16, scope: !744, atomGroup: 2, atomRank: 2)
!744 = distinct !DILexicalBlock(scope: !730, file: !65, line: 266, column: 30)
!745 = !DILocation(line: 267, column: 9, scope: !744, atomGroup: 2, atomRank: 1)
!746 = !DILocation(line: 269, column: 20, scope: !723)
!747 = !DILocation(line: 269, column: 20, scope: !723, atomGroup: 3, atomRank: 2)
!748 = !DILocation(line: 0, scope: !723)
!749 = !DILocation(line: 270, column: 25, scope: !723, atomGroup: 4, atomRank: 2)
!750 = !DILocation(line: 270, column: 20, scope: !723, atomGroup: 4, atomRank: 1)
!751 = !DILocation(line: 271, column: 5, scope: !723, atomGroup: 5, atomRank: 1)
!752 = !DILocation(line: 272, column: 1, scope: !723, atomGroup: 6, atomRank: 1)
!753 = distinct !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !65, file: !65, line: 275, type: !724, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !754, keyInstructions: true)
!754 = !{!755}
!755 = !DILocalVariable(name: "b", scope: !753, file: !65, line: 276, type: !521)
!756 = !DILocation(line: 162, column: 9, scope: !196, inlinedAt: !757)
!757 = distinct !DILocation(line: 278, column: 10, scope: !758)
!758 = distinct !DILexicalBlock(scope: !753, file: !65, line: 278, column: 9)
!759 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !757, atomGroup: 1, atomRank: 2)
!760 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !757, atomGroup: 1, atomRank: 1)
!761 = !DILocation(line: 165, column: 9, scope: !200, inlinedAt: !757)
!762 = !DILocation(line: 165, column: 27, scope: !200, inlinedAt: !757)
!763 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !757)
!764 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !757, atomGroup: 3, atomRank: 2)
!765 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !757, atomGroup: 3, atomRank: 1)
!766 = !DILocation(line: 168, column: 9, scope: !206, inlinedAt: !757)
!767 = !DILocation(line: 168, column: 20, scope: !206, inlinedAt: !757)
!768 = !DILocation(line: 168, column: 26, scope: !206, inlinedAt: !757)
!769 = !DILocation(line: 278, column: 10, scope: !758, atomGroup: 1, atomRank: 2)
!770 = !DILocation(line: 278, column: 9, scope: !758, atomGroup: 1, atomRank: 1)
!771 = !DILocation(line: 279, column: 16, scope: !772, atomGroup: 2, atomRank: 2)
!772 = distinct !DILexicalBlock(scope: !758, file: !65, line: 278, column: 30)
!773 = !DILocation(line: 279, column: 9, scope: !772, atomGroup: 2, atomRank: 1)
!774 = !DILocation(line: 281, column: 20, scope: !753)
!775 = !DILocation(line: 281, column: 20, scope: !753, atomGroup: 3, atomRank: 2)
!776 = !DILocation(line: 0, scope: !753)
!777 = !DILocation(line: 282, column: 25, scope: !753, atomGroup: 4, atomRank: 2)
!778 = !DILocation(line: 282, column: 20, scope: !753, atomGroup: 4, atomRank: 1)
!779 = !DILocation(line: 283, column: 22, scope: !753, atomGroup: 5, atomRank: 2)
!780 = !DILocation(line: 283, column: 5, scope: !753, atomGroup: 5, atomRank: 1)
!781 = !DILocation(line: 284, column: 1, scope: !753, atomGroup: 6, atomRank: 1)
!782 = distinct !DISubprogram(name: "BtlStage_GetTop", scope: !65, file: !65, line: 287, type: !724, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !783, keyInstructions: true)
!783 = !{!784}
!784 = !DILocalVariable(name: "b", scope: !782, file: !65, line: 288, type: !521)
!785 = !DILocation(line: 162, column: 9, scope: !196, inlinedAt: !786)
!786 = distinct !DILocation(line: 290, column: 10, scope: !787)
!787 = distinct !DILexicalBlock(scope: !782, file: !65, line: 290, column: 9)
!788 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !786, atomGroup: 1, atomRank: 2)
!789 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !786, atomGroup: 1, atomRank: 1)
!790 = !DILocation(line: 165, column: 9, scope: !200, inlinedAt: !786)
!791 = !DILocation(line: 165, column: 27, scope: !200, inlinedAt: !786)
!792 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !786)
!793 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !786, atomGroup: 3, atomRank: 2)
!794 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !786, atomGroup: 3, atomRank: 1)
!795 = !DILocation(line: 168, column: 9, scope: !206, inlinedAt: !786)
!796 = !DILocation(line: 168, column: 20, scope: !206, inlinedAt: !786)
!797 = !DILocation(line: 168, column: 26, scope: !206, inlinedAt: !786)
!798 = !DILocation(line: 290, column: 10, scope: !787, atomGroup: 1, atomRank: 2)
!799 = !DILocation(line: 290, column: 9, scope: !787, atomGroup: 1, atomRank: 1)
!800 = !DILocation(line: 291, column: 16, scope: !801, atomGroup: 2, atomRank: 2)
!801 = distinct !DILexicalBlock(scope: !787, file: !65, line: 290, column: 30)
!802 = !DILocation(line: 291, column: 9, scope: !801, atomGroup: 2, atomRank: 1)
!803 = !DILocation(line: 293, column: 20, scope: !782)
!804 = !DILocation(line: 293, column: 20, scope: !782, atomGroup: 3, atomRank: 2)
!805 = !DILocation(line: 0, scope: !782)
!806 = !DILocation(line: 294, column: 22, scope: !782)
!807 = !DILocation(line: 294, column: 22, scope: !782, atomGroup: 4, atomRank: 2)
!808 = !DILocation(line: 294, column: 17, scope: !782, atomGroup: 4, atomRank: 1)
!809 = !DILocation(line: 295, column: 5, scope: !782, atomGroup: 5, atomRank: 1)
!810 = !DILocation(line: 296, column: 1, scope: !782, atomGroup: 6, atomRank: 1)
!811 = distinct !DISubprogram(name: "BtlStage_GetBottom", scope: !65, file: !65, line: 299, type: !724, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !812, keyInstructions: true)
!812 = !{!813}
!813 = !DILocalVariable(name: "b", scope: !811, file: !65, line: 300, type: !521)
!814 = !DILocation(line: 162, column: 9, scope: !196, inlinedAt: !815)
!815 = distinct !DILocation(line: 302, column: 10, scope: !816)
!816 = distinct !DILexicalBlock(scope: !811, file: !65, line: 302, column: 9)
!817 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !815, atomGroup: 1, atomRank: 2)
!818 = !DILocation(line: 162, column: 19, scope: !196, inlinedAt: !815, atomGroup: 1, atomRank: 1)
!819 = !DILocation(line: 165, column: 9, scope: !200, inlinedAt: !815)
!820 = !DILocation(line: 165, column: 27, scope: !200, inlinedAt: !815)
!821 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !815)
!822 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !815, atomGroup: 3, atomRank: 2)
!823 = !DILocation(line: 165, column: 33, scope: !200, inlinedAt: !815, atomGroup: 3, atomRank: 1)
!824 = !DILocation(line: 168, column: 9, scope: !206, inlinedAt: !815)
!825 = !DILocation(line: 168, column: 20, scope: !206, inlinedAt: !815)
!826 = !DILocation(line: 168, column: 26, scope: !206, inlinedAt: !815)
!827 = !DILocation(line: 302, column: 10, scope: !816, atomGroup: 1, atomRank: 2)
!828 = !DILocation(line: 302, column: 9, scope: !816, atomGroup: 1, atomRank: 1)
!829 = !DILocation(line: 303, column: 16, scope: !830, atomGroup: 2, atomRank: 2)
!830 = distinct !DILexicalBlock(scope: !816, file: !65, line: 302, column: 30)
!831 = !DILocation(line: 303, column: 9, scope: !830, atomGroup: 2, atomRank: 1)
!832 = !DILocation(line: 305, column: 20, scope: !811)
!833 = !DILocation(line: 305, column: 20, scope: !811, atomGroup: 3, atomRank: 2)
!834 = !DILocation(line: 0, scope: !811)
!835 = !DILocation(line: 306, column: 25, scope: !811)
!836 = !DILocation(line: 306, column: 25, scope: !811, atomGroup: 4, atomRank: 2)
!837 = !DILocation(line: 306, column: 20, scope: !811, atomGroup: 4, atomRank: 1)
!838 = !DILocation(line: 307, column: 5, scope: !811, atomGroup: 5, atomRank: 1)
!839 = !DILocation(line: 308, column: 1, scope: !811, atomGroup: 6, atomRank: 1)
!840 = distinct !DISubprogram(name: "BtlStage_FindZoneNear", scope: !65, file: !65, line: 311, type: !841, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !843, keyInstructions: true)
!841 = !DISubroutineType(types: !842)
!842 = !{!3, !3, !661}
!843 = !{!844, !845, !846, !847, !848, !849, !850, !851}
!844 = !DILocalVariable(name: "zone", arg: 1, scope: !840, file: !65, line: 311, type: !3)
!845 = !DILocalVariable(name: "pos", arg: 2, scope: !840, file: !65, line: 311, type: !661)
!846 = !DILocalVariable(name: "min", scope: !840, file: !65, line: 312, type: !48)
!847 = !DILocalVariable(name: "max", scope: !840, file: !65, line: 313, type: !48)
!848 = !DILocalVariable(name: "zones", scope: !840, file: !65, line: 314, type: !508)
!849 = !DILocalVariable(name: "near", scope: !840, file: !65, line: 315, type: !516)
!850 = !DILocalVariable(name: "i", scope: !840, file: !65, line: 316, type: !3)
!851 = !DILocalVariable(name: "r", scope: !840, file: !65, line: 317, type: !3)
!852 = !DILocation(line: 0, scope: !840)
!853 = !DILocation(line: 314, column: 38, scope: !840)
!854 = !DILocation(line: 314, column: 49, scope: !840)
!855 = !DILocation(line: 314, column: 49, scope: !840, atomGroup: 1, atomRank: 2)
!856 = !DILocation(line: 319, column: 32, scope: !857)
!857 = distinct !DILexicalBlock(scope: !840, file: !65, line: 319, column: 9)
!858 = !DILocation(line: 319, column: 19, scope: !857, atomGroup: 2, atomRank: 2)
!859 = !DILocation(line: 319, column: 42, scope: !857, atomGroup: 2, atomRank: 1)
!860 = !DILocation(line: 320, column: 24, scope: !861)
!861 = distinct !DILexicalBlock(scope: !862, file: !65, line: 320, column: 13)
!862 = distinct !DILexicalBlock(scope: !857, file: !65, line: 319, column: 56)
!863 = !DILocation(line: 320, column: 37, scope: !861)
!864 = !DILocation(line: 320, column: 44, scope: !861)
!865 = !DILocation(line: 320, column: 62, scope: !861)
!866 = !DILocation(line: 320, column: 67, scope: !861)
!867 = !DILocation(line: 320, column: 156, scope: !861, atomGroup: 6, atomRank: 2)
!868 = !DILocation(line: 320, column: 250, scope: !861)
!869 = !DILocation(line: 320, column: 241, scope: !861, atomGroup: 8, atomRank: 2)
!870 = !DILocation(line: 320, column: 252, scope: !861, atomGroup: 8, atomRank: 1)
!871 = !DILocation(line: 320, column: 99, scope: !861)
!872 = !DILocation(line: 320, column: 122, scope: !861)
!873 = !DILocation(line: 320, column: 101, scope: !861, atomGroup: 5, atomRank: 2)
!874 = !DILocation(line: 320, column: 46, scope: !861, atomGroup: 4, atomRank: 2)
!875 = !DILocation(line: 320, column: 211, scope: !861, atomGroup: 7, atomRank: 2)
!876 = !DILocation(line: 320, column: 270, scope: !861)
!877 = !DILocation(line: 320, column: 261, scope: !861, atomGroup: 9, atomRank: 2)
!878 = !DILocation(line: 320, column: 272, scope: !861, atomGroup: 9, atomRank: 1)
!879 = !DILocation(line: 323, column: 28, scope: !862)
!880 = !DILocation(line: 323, column: 28, scope: !862, atomGroup: 13, atomRank: 2)
!881 = !DILocation(line: 324, column: 23, scope: !882, atomGroup: 100, atomRank: 1)
!882 = distinct !DILexicalBlock(scope: !862, file: !65, line: 324, column: 9)
!883 = !DILocation(line: 324, column: 9, scope: !862, atomGroup: 101, atomRank: 1)
!884 = !DILocation(line: 325, column: 34, scope: !885)
!885 = distinct !DILexicalBlock(scope: !886, file: !65, line: 325, column: 17)
!886 = distinct !DILexicalBlock(scope: !882, file: !65, line: 324, column: 53)
!887 = !DILocation(line: 325, column: 28, scope: !885)
!888 = !DILocation(line: 325, column: 44, scope: !885)
!889 = !DILocation(line: 325, column: 51, scope: !885)
!890 = !DILocation(line: 325, column: 72, scope: !885)
!891 = !DILocation(line: 325, column: 77, scope: !885)
!892 = !DILocation(line: 325, column: 175, scope: !885, atomGroup: 19, atomRank: 2)
!893 = !DILocation(line: 325, column: 269, scope: !885, atomGroup: 21, atomRank: 2)
!894 = !DILocation(line: 325, column: 280, scope: !885, atomGroup: 21, atomRank: 1)
!895 = !DILocation(line: 325, column: 112, scope: !885)
!896 = !DILocation(line: 325, column: 138, scope: !885)
!897 = !DILocation(line: 325, column: 114, scope: !885, atomGroup: 18, atomRank: 2)
!898 = !DILocation(line: 325, column: 53, scope: !885, atomGroup: 17, atomRank: 2)
!899 = !DILocation(line: 325, column: 236, scope: !885, atomGroup: 20, atomRank: 2)
!900 = !DILocation(line: 325, column: 298, scope: !885)
!901 = !DILocation(line: 325, column: 289, scope: !885, atomGroup: 22, atomRank: 2)
!902 = !DILocation(line: 325, column: 300, scope: !885, atomGroup: 22, atomRank: 1)
!903 = !DILocation(line: 324, column: 49, scope: !882, atomGroup: 26, atomRank: 2)
!904 = !DILocation(line: 324, column: 23, scope: !882, atomGroup: 15, atomRank: 1)
!905 = !DILocation(line: 324, column: 9, scope: !862, atomGroup: 16, atomRank: 1)
!906 = distinct !{!906, !907, !908}
!907 = !DILocation(line: 324, column: 9, scope: !862)
!908 = !DILocation(line: 328, column: 9, scope: !862)
!909 = !DILocation(line: 0, scope: !682, inlinedAt: !910)
!910 = distinct !DILocation(line: 330, column: 9, scope: !840)
!911 = !DILocation(line: 254, column: 19, scope: !696, inlinedAt: !910, atomGroup: 93, atomRank: 1)
!912 = !DILocation(line: 254, column: 5, scope: !682, inlinedAt: !910, atomGroup: 94, atomRank: 1)
!913 = !DILocation(line: 255, column: 24, scope: !699, inlinedAt: !910)
!914 = !DILocation(line: 255, column: 34, scope: !699, inlinedAt: !910)
!915 = !DILocation(line: 255, column: 41, scope: !699, inlinedAt: !910)
!916 = !DILocation(line: 255, column: 56, scope: !699, inlinedAt: !910)
!917 = !DILocation(line: 255, column: 61, scope: !699, inlinedAt: !910)
!918 = !DILocation(line: 255, column: 141, scope: !699, inlinedAt: !910, atomGroup: 7, atomRank: 2)
!919 = !DILocation(line: 255, column: 217, scope: !699, inlinedAt: !910, atomGroup: 9, atomRank: 2)
!920 = !DILocation(line: 255, column: 228, scope: !699, inlinedAt: !910, atomGroup: 9, atomRank: 1)
!921 = !DILocation(line: 255, column: 90, scope: !699, inlinedAt: !910)
!922 = !DILocation(line: 255, column: 110, scope: !699, inlinedAt: !910)
!923 = !DILocation(line: 255, column: 92, scope: !699, inlinedAt: !910, atomGroup: 6, atomRank: 2)
!924 = !DILocation(line: 255, column: 43, scope: !699, inlinedAt: !910, atomGroup: 5, atomRank: 2)
!925 = !DILocation(line: 255, column: 190, scope: !699, inlinedAt: !910, atomGroup: 8, atomRank: 2)
!926 = !DILocation(line: 255, column: 246, scope: !699, inlinedAt: !910)
!927 = !DILocation(line: 255, column: 237, scope: !699, inlinedAt: !910, atomGroup: 10, atomRank: 2)
!928 = !DILocation(line: 255, column: 248, scope: !699, inlinedAt: !910, atomGroup: 10, atomRank: 1)
!929 = !DILocation(line: 254, column: 44, scope: !696, inlinedAt: !910, atomGroup: 14, atomRank: 2)
!930 = !DILocation(line: 254, column: 19, scope: !696, inlinedAt: !910, atomGroup: 3, atomRank: 1)
!931 = !DILocation(line: 254, column: 5, scope: !682, inlinedAt: !910, atomGroup: 4, atomRank: 1)
!932 = distinct !{!932, !933, !934}
!933 = !DILocation(line: 254, column: 5, scope: !682, inlinedAt: !910)
!934 = !DILocation(line: 258, column: 5, scope: !682, inlinedAt: !910)
!935 = !DILocation(line: 331, column: 11, scope: !936, atomGroup: 29, atomRank: 2)
!936 = distinct !DILexicalBlock(scope: !840, file: !65, line: 331, column: 9)
!937 = !DILocation(line: 331, column: 11, scope: !936)
!938 = !DILocation(line: 331, column: 11, scope: !936, atomGroup: 29, atomRank: 1)
!939 = !DILocation(line: 335, column: 1, scope: !840, atomGroup: 32, atomRank: 1)
!940 = distinct !DISubprogram(name: "BtlStage_GetZone", scope: !65, file: !65, line: 338, type: !941, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !944, keyInstructions: true)
!941 = !DISubroutineType(types: !942)
!942 = !{!943, !3}
!943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !509, size: 64)
!944 = !{!945}
!945 = !DILocalVariable(name: "zone", arg: 1, scope: !940, file: !65, line: 338, type: !3)
!946 = !DILocation(line: 0, scope: !940)
!947 = !DILocation(line: 339, column: 13, scope: !940)
!948 = !DILocation(line: 339, column: 24, scope: !940)
!949 = !DILocation(line: 339, column: 13, scope: !940, atomGroup: 1, atomRank: 3)
!950 = !DILocation(line: 339, column: 12, scope: !940, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 339, column: 5, scope: !940, atomGroup: 1, atomRank: 1)
!952 = distinct !DISubprogram(name: "BtlStage_ClearZoneMarks", scope: !65, file: !65, line: 343, type: !375, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !953, keyInstructions: true)
!953 = !{!954, !955, !956}
!954 = !DILocalVariable(name: "i", scope: !952, file: !65, line: 344, type: !15)
!955 = !DILocalVariable(name: "zones", scope: !952, file: !65, line: 345, type: !508)
!956 = !DILocalVariable(name: "z", scope: !952, file: !65, line: 346, type: !508)
!957 = !DILocation(line: 345, column: 38, scope: !952)
!958 = !DILocation(line: 345, column: 49, scope: !952)
!959 = !DILocation(line: 345, column: 49, scope: !952, atomGroup: 1, atomRank: 2)
!960 = !DILocation(line: 0, scope: !952)
!961 = !DILocation(line: 348, column: 32, scope: !962)
!962 = distinct !DILexicalBlock(scope: !952, file: !65, line: 348, column: 5)
!963 = !DILocation(line: 348, column: 19, scope: !962, atomGroup: 103, atomRank: 1)
!964 = !DILocation(line: 348, column: 5, scope: !952, atomGroup: 104, atomRank: 1)
!965 = !DILocation(line: 349, column: 14, scope: !966, atomGroup: 5, atomRank: 2)
!966 = distinct !DILexicalBlock(scope: !962, file: !65, line: 348, column: 48)
!967 = !DILocation(line: 350, column: 17, scope: !966, atomGroup: 6, atomRank: 1)
!968 = !DILocation(line: 348, column: 44, scope: !962, atomGroup: 7, atomRank: 2)
!969 = !DILocation(line: 348, column: 21, scope: !962)
!970 = !DILocation(line: 348, column: 19, scope: !962, atomGroup: 3, atomRank: 1)
!971 = !DILocation(line: 348, column: 5, scope: !952, atomGroup: 4, atomRank: 1)
!972 = distinct !{!972, !973, !974}
!973 = !DILocation(line: 348, column: 5, scope: !952)
!974 = !DILocation(line: 351, column: 5, scope: !952)
!975 = !DILocation(line: 352, column: 1, scope: !952, atomGroup: 9, atomRank: 1)
!976 = distinct !DISubprogram(name: "StgFrustum_Build", scope: !65, file: !65, line: 380, type: !977, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1011, keyInstructions: true)
!977 = !DISubroutineType(types: !978)
!978 = !{null, !979, !1003}
!979 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !980, size: 64)
!980 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgView", file: !8, line: 268, baseType: !981)
!981 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgView", file: !8, line: 253, size: 4800, elements: !982)
!982 = !{!983, !987, !988, !992, !993, !994, !995, !996, !997, !998, !999, !1000, !1001, !1002}
!983 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !981, file: !8, line: 254, baseType: !984, size: 512)
!984 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 512, elements: !985)
!985 = !{!986}
!986 = !DISubrange(count: 64)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !981, file: !8, line: 255, baseType: !552, size: 512, offset: 512)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !981, file: !8, line: 256, baseType: !989, size: 3072, offset: 1024)
!989 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 3072, elements: !990)
!990 = !{!991}
!991 = !DISubrange(count: 384)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !981, file: !8, line: 257, baseType: !3, size: 32, offset: 4096)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !981, file: !8, line: 258, baseType: !3, size: 32, offset: 4128)
!994 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !981, file: !8, line: 259, baseType: !3, size: 32, offset: 4160)
!995 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !981, file: !8, line: 260, baseType: !3, size: 32, offset: 4192)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !981, file: !8, line: 261, baseType: !416, size: 128, offset: 4224)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !981, file: !8, line: 262, baseType: !48, size: 128, offset: 4352)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "unk230", scope: !981, file: !8, line: 263, baseType: !17, size: 32, offset: 4480)
!999 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !981, file: !8, line: 264, baseType: !17, size: 32, offset: 4512)
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "unk238", scope: !981, file: !8, line: 265, baseType: !42, size: 192, offset: 4544)
!1001 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !981, file: !8, line: 266, baseType: !17, size: 32, offset: 4736)
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !981, file: !8, line: 267, baseType: !17, size: 32, offset: 4768)
!1003 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1004, size: 64)
!1004 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFrustum", file: !8, line: 233, baseType: !1005)
!1005 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFrustum", file: !8, line: 229, size: 1664, elements: !1006)
!1006 = !{!1007, !1009, !1010}
!1007 = !DIDerivedType(tag: DW_TAG_member, name: "plane", scope: !1005, file: !8, line: 230, baseType: !1008, size: 640)
!1008 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 640, elements: !288)
!1009 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !1005, file: !8, line: 231, baseType: !552, size: 512, offset: 640)
!1010 = !DIDerivedType(tag: DW_TAG_member, name: "proj", scope: !1005, file: !8, line: 232, baseType: !552, size: 512, offset: 1152)
!1011 = !{!1012, !1013, !1014, !1015, !1016, !1017, !1018, !1019}
!1012 = !DILocalVariable(name: "view", arg: 1, scope: !976, file: !65, line: 380, type: !979)
!1013 = !DILocalVariable(name: "fr", arg: 2, scope: !976, file: !65, line: 380, type: !1003)
!1014 = !DILocalVariable(name: "k", scope: !976, file: !65, line: 381, type: !17)
!1015 = !DILocalVariable(name: "left", scope: !976, file: !65, line: 382, type: !17)
!1016 = !DILocalVariable(name: "right", scope: !976, file: !65, line: 382, type: !17)
!1017 = !DILocalVariable(name: "top", scope: !976, file: !65, line: 382, type: !17)
!1018 = !DILocalVariable(name: "bottom", scope: !976, file: !65, line: 382, type: !17)
!1019 = !DILocalVariable(name: "i", scope: !976, file: !65, line: 383, type: !3)
!1020 = !DILocation(line: 0, scope: !976)
!1021 = !DILocation(line: 385, column: 5, scope: !976)
!1022 = !DILocation(line: 386, column: 21, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !976, file: !65, line: 386, column: 9)
!1024 = !DILocation(line: 386, column: 32, scope: !1023)
!1025 = !DILocation(line: 386, column: 24, scope: !1023)
!1026 = !DILocation(line: 386, column: 36, scope: !1023, atomGroup: 1, atomRank: 2)
!1027 = !DILocation(line: 0, scope: !1023)
!1028 = !DILocation(line: 392, column: 23, scope: !976)
!1029 = !DILocation(line: 392, column: 18, scope: !976)
!1030 = !DILocation(line: 392, column: 20, scope: !976)
!1031 = !DILocation(line: 392, column: 20, scope: !976, atomGroup: 42, atomRank: 2)
!1032 = !DILocation(line: 392, column: 20, scope: !976, atomGroup: 42, atomRank: 1)
!1033 = !DILocation(line: 393, column: 23, scope: !976)
!1034 = !DILocation(line: 393, column: 18, scope: !976)
!1035 = !DILocation(line: 393, column: 20, scope: !976)
!1036 = !DILocation(line: 393, column: 20, scope: !976, atomGroup: 43, atomRank: 2)
!1037 = !DILocation(line: 393, column: 20, scope: !976, atomGroup: 43, atomRank: 1)
!1038 = !DILocation(line: 401, column: 13, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1040, file: !65, line: 401, column: 13)
!1040 = distinct !DILexicalBlock(scope: !976, file: !65, line: 394, column: 5)
!1041 = !DILocation(line: 401, column: 13, scope: !1039, atomGroup: 44, atomRank: 2)
!1042 = !DILocation(line: 401, column: 13, scope: !1039, atomGroup: 44, atomRank: 1)
!1043 = !DILocation(line: 402, column: 28, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !1039, file: !65, line: 401, column: 30)
!1045 = !DILocation(line: 402, column: 28, scope: !1044, atomGroup: 45, atomRank: 2)
!1046 = !DILocation(line: 402, column: 28, scope: !1044, atomGroup: 45, atomRank: 1)
!1047 = !DILocation(line: 403, column: 28, scope: !1044)
!1048 = !DILocation(line: 403, column: 28, scope: !1044, atomGroup: 46, atomRank: 2)
!1049 = !DILocation(line: 403, column: 28, scope: !1044, atomGroup: 46, atomRank: 1)
!1050 = !DILocation(line: 404, column: 26, scope: !1044)
!1051 = !DILocation(line: 404, column: 28, scope: !1044)
!1052 = !DILocation(line: 404, column: 28, scope: !1044, atomGroup: 47, atomRank: 2)
!1053 = !DILocation(line: 404, column: 28, scope: !1044, atomGroup: 47, atomRank: 1)
!1054 = !DILocation(line: 405, column: 28, scope: !1044)
!1055 = !DILocation(line: 405, column: 28, scope: !1044, atomGroup: 48, atomRank: 2)
!1056 = !DILocation(line: 405, column: 28, scope: !1044, atomGroup: 48, atomRank: 1)
!1057 = !DILocation(line: 406, column: 9, scope: !1044)
!1058 = !DILocation(line: 410, column: 9, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1060, file: !65, line: 409, column: 29)
!1060 = distinct !DILexicalBlock(scope: !976, file: !65, line: 409, column: 5)
!1061 = !DILocation(line: 410, column: 25, scope: !1059)
!1062 = !DILocation(line: 412, column: 15, scope: !976)
!1063 = !DILocation(line: 412, column: 29, scope: !976)
!1064 = !DILocation(line: 412, column: 21, scope: !976, atomGroup: 54, atomRank: 2)
!1065 = !DILocation(line: 413, column: 14, scope: !976, atomGroup: 55, atomRank: 2)
!1066 = !DILocation(line: 414, column: 17, scope: !976, atomGroup: 56, atomRank: 2)
!1067 = !DILocation(line: 415, column: 21, scope: !1068)
!1068 = distinct !DILexicalBlock(scope: !976, file: !65, line: 415, column: 9)
!1069 = !DILocation(line: 415, column: 32, scope: !1068)
!1070 = !DILocation(line: 415, column: 24, scope: !1068)
!1071 = !DILocation(line: 415, column: 36, scope: !1068, atomGroup: 57, atomRank: 2)
!1072 = !DILocation(line: 0, scope: !1068)
!1073 = !DILocation(line: 415, column: 36, scope: !1068, atomGroup: 57, atomRank: 1)
!1074 = !DILocation(line: 423, column: 14, scope: !976)
!1075 = !DILocation(line: 423, column: 11, scope: !976, atomGroup: 62, atomRank: 2)
!1076 = !DILocation(line: 424, column: 13, scope: !976)
!1077 = !DILocation(line: 424, column: 10, scope: !976, atomGroup: 63, atomRank: 2)
!1078 = !DILocation(line: 427, column: 13, scope: !1079)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !65, line: 427, column: 13)
!1080 = distinct !DILexicalBlock(scope: !976, file: !65, line: 425, column: 5)
!1081 = !DILocation(line: 427, column: 13, scope: !1079, atomGroup: 64, atomRank: 2)
!1082 = !DILocation(line: 427, column: 13, scope: !1079, atomGroup: 64, atomRank: 1)
!1083 = !DILocation(line: 428, column: 19, scope: !1084, atomGroup: 65, atomRank: 2)
!1084 = distinct !DILexicalBlock(scope: !1079, file: !65, line: 427, column: 30)
!1085 = !DILocation(line: 429, column: 18, scope: !1084, atomGroup: 66, atomRank: 2)
!1086 = !DILocation(line: 430, column: 17, scope: !1084, atomGroup: 67, atomRank: 2)
!1087 = !DILocation(line: 431, column: 20, scope: !1084, atomGroup: 68, atomRank: 2)
!1088 = !DILocation(line: 432, column: 9, scope: !1084)
!1089 = !DILocation(line: 435, column: 32, scope: !976)
!1090 = !DILocation(line: 435, column: 23, scope: !976, atomGroup: 69, atomRank: 2)
!1091 = !DILocation(line: 436, column: 31, scope: !976)
!1092 = !DILocation(line: 436, column: 37, scope: !976)
!1093 = !DILocation(line: 436, column: 52, scope: !976, atomGroup: 70, atomRank: 2)
!1094 = !DILocation(line: 436, column: 9, scope: !976)
!1095 = !DILocation(line: 436, column: 22, scope: !976, atomGroup: 70, atomRank: 1)
!1096 = !DILocation(line: 437, column: 5, scope: !976)
!1097 = !DILocation(line: 437, column: 22, scope: !976, atomGroup: 71, atomRank: 1)
!1098 = !DILocation(line: 438, column: 31, scope: !976)
!1099 = !DILocation(line: 438, column: 39, scope: !976, atomGroup: 72, atomRank: 2)
!1100 = !DILocation(line: 438, column: 5, scope: !976)
!1101 = !DILocation(line: 438, column: 22, scope: !976, atomGroup: 72, atomRank: 1)
!1102 = !DILocation(line: 439, column: 5, scope: !976)
!1103 = !DILocation(line: 439, column: 22, scope: !976, atomGroup: 73, atomRank: 1)
!1104 = !DILocation(line: 440, column: 30, scope: !976)
!1105 = !DILocation(line: 440, column: 23, scope: !976, atomGroup: 74, atomRank: 2)
!1106 = !DILocation(line: 441, column: 5, scope: !976)
!1107 = !DILocation(line: 441, column: 22, scope: !976, atomGroup: 75, atomRank: 1)
!1108 = !DILocation(line: 442, column: 31, scope: !976)
!1109 = !DILocation(line: 442, column: 37, scope: !976)
!1110 = !DILocation(line: 442, column: 52, scope: !976, atomGroup: 76, atomRank: 2)
!1111 = !DILocation(line: 442, column: 5, scope: !976)
!1112 = !DILocation(line: 442, column: 22, scope: !976, atomGroup: 76, atomRank: 1)
!1113 = !DILocation(line: 443, column: 29, scope: !976)
!1114 = !DILocation(line: 443, column: 39, scope: !976, atomGroup: 77, atomRank: 2)
!1115 = !DILocation(line: 443, column: 5, scope: !976)
!1116 = !DILocation(line: 443, column: 22, scope: !976, atomGroup: 77, atomRank: 1)
!1117 = !DILocation(line: 444, column: 5, scope: !976)
!1118 = !DILocation(line: 444, column: 22, scope: !976, atomGroup: 78, atomRank: 1)
!1119 = !DILocation(line: 445, column: 5, scope: !976)
!1120 = !DILocation(line: 445, column: 22, scope: !976, atomGroup: 79, atomRank: 1)
!1121 = !DILocation(line: 446, column: 5, scope: !976)
!1122 = !DILocation(line: 446, column: 22, scope: !976, atomGroup: 80, atomRank: 1)
!1123 = !DILocation(line: 447, column: 32, scope: !976)
!1124 = !DILocation(line: 447, column: 45, scope: !976)
!1125 = !DILocation(line: 447, column: 37, scope: !976)
!1126 = !DILocation(line: 447, column: 23, scope: !976, atomGroup: 81, atomRank: 2)
!1127 = !DILocation(line: 448, column: 24, scope: !976)
!1128 = !DILocation(line: 448, column: 37, scope: !976, atomGroup: 82, atomRank: 2)
!1129 = !DILocation(line: 448, column: 5, scope: !976)
!1130 = !DILocation(line: 448, column: 22, scope: !976, atomGroup: 82, atomRank: 1)
!1131 = !DILocation(line: 449, column: 32, scope: !976)
!1132 = !DILocation(line: 449, column: 45, scope: !976)
!1133 = !DILocation(line: 449, column: 24, scope: !976)
!1134 = !DILocation(line: 449, column: 52, scope: !976, atomGroup: 83, atomRank: 2)
!1135 = !DILocation(line: 449, column: 5, scope: !976)
!1136 = !DILocation(line: 449, column: 22, scope: !976, atomGroup: 83, atomRank: 1)
!1137 = !DILocation(line: 450, column: 5, scope: !976)
!1138 = !DILocation(line: 450, column: 22, scope: !976, atomGroup: 84, atomRank: 1)
!1139 = !DILocation(line: 451, column: 5, scope: !976)
!1140 = !DILocation(line: 451, column: 22, scope: !976, atomGroup: 85, atomRank: 1)
!1141 = !DILocation(line: 452, column: 5, scope: !976)
!1142 = !DILocation(line: 452, column: 22, scope: !976, atomGroup: 86, atomRank: 1)
!1143 = !DILocation(line: 453, column: 5, scope: !976)
!1144 = !DILocation(line: 453, column: 22, scope: !976, atomGroup: 87, atomRank: 1)
!1145 = !DILocation(line: 454, column: 19, scope: !976)
!1146 = !DILocation(line: 454, column: 32, scope: !976)
!1147 = !DILocation(line: 454, column: 5, scope: !976)
!1148 = !DILocation(line: 455, column: 1, scope: !976, atomGroup: 88, atomRank: 1)
!1149 = !DISubprogram(name: "memset", scope: !65, file: !65, line: 39, type: !1150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!598, !598, !3, !15}
!1152 = !DISubprogram(name: "Port_WideFactor", scope: !65, file: !65, line: 36, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1153 = !DISubprogram(name: "Port_QuadMode", scope: !65, file: !65, line: 400, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1154 = !DISubprogram(name: "Vec3_Normalize", scope: !65, file: !65, line: 49, type: !659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1155 = !DISubprogram(name: "Mtx_Copy", scope: !65, file: !65, line: 54, type: !1156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1156 = !DISubroutineType(types: !1157)
!1157 = !{null, !1158, !1158}
!1158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !552, size: 64)
!1159 = distinct !DISubprogram(name: "StgFrustum_TestBox", scope: !65, file: !65, line: 458, type: !1160, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1162, keyInstructions: true)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!3, !1003, !17, !17, !17, !17}
!1162 = !{!1163, !1164, !1165, !1166, !1167, !1168, !1169, !1170, !1171, !1172, !1173, !1174, !1175, !1176}
!1163 = !DILocalVariable(name: "fr", arg: 1, scope: !1159, file: !65, line: 458, type: !1003)
!1164 = !DILocalVariable(name: "x", arg: 2, scope: !1159, file: !65, line: 458, type: !17)
!1165 = !DILocalVariable(name: "y", arg: 3, scope: !1159, file: !65, line: 458, type: !17)
!1166 = !DILocalVariable(name: "z", arg: 4, scope: !1159, file: !65, line: 458, type: !17)
!1167 = !DILocalVariable(name: "r", arg: 5, scope: !1159, file: !65, line: 458, type: !17)
!1168 = !DILocalVariable(name: "v", scope: !1159, file: !65, line: 459, type: !48)
!1169 = !DILocalVariable(name: "p", scope: !1159, file: !65, line: 460, type: !48)
!1170 = !DILocalVariable(name: "i", scope: !1159, file: !65, line: 461, type: !3)
!1171 = !DILocalVariable(name: "j", scope: !1159, file: !65, line: 461, type: !3)
!1172 = !DILocalVariable(name: "k", scope: !1159, file: !65, line: 461, type: !3)
!1173 = !DILocalVariable(name: "any", scope: !1159, file: !65, line: 462, type: !302)
!1174 = !DILocalVariable(name: "all", scope: !1159, file: !65, line: 463, type: !302)
!1175 = !DILocalVariable(name: "code", scope: !1159, file: !65, line: 464, type: !302)
!1176 = !DILocalVariable(name: "bit", scope: !1159, file: !65, line: 465, type: !302)
!1177 = distinct !DIAssignID()
!1178 = !DILocation(line: 0, scope: !1159)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 459, column: 5, scope: !1159)
!1181 = !DILocation(line: 460, column: 5, scope: !1159)
!1182 = !DILocation(line: 467, column: 5, scope: !1159, atomGroup: 121, atomRank: 1)
!1183 = !DILocation(line: 468, column: 9, scope: !1184, atomGroup: 119, atomRank: 1)
!1184 = distinct !DILexicalBlock(scope: !1185, file: !65, line: 467, column: 29)
!1185 = distinct !DILexicalBlock(scope: !1159, file: !65, line: 467, column: 5)
!1186 = !DILocation(line: 0, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 471, column: 21)
!1188 = distinct !DILexicalBlock(scope: !1189, file: !65, line: 469, column: 37)
!1189 = distinct !DILexicalBlock(scope: !1190, file: !65, line: 469, column: 13)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !65, line: 468, column: 33)
!1191 = distinct !DILexicalBlock(scope: !1184, file: !65, line: 468, column: 9)
!1192 = distinct !DIAssignID()
!1193 = distinct !DIAssignID()
!1194 = !DILocation(line: 476, column: 23, scope: !1195, atomGroup: 16, atomRank: 1)
!1195 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 476, column: 21)
!1196 = !DILocation(line: 0, scope: !1195)
!1197 = !DILocation(line: 482, column: 25, scope: !1198, atomGroup: 20, atomRank: 1)
!1198 = distinct !DILexicalBlock(scope: !1199, file: !65, line: 481, column: 29)
!1199 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 481, column: 21)
!1200 = distinct !DIAssignID()
!1201 = !DILocation(line: 486, column: 21, scope: !1188, atomGroup: 22, atomRank: 1)
!1202 = distinct !DIAssignID()
!1203 = !DILocation(line: 487, column: 17, scope: !1188)
!1204 = !DILocation(line: 488, column: 21, scope: !1188, atomGroup: 23, atomRank: 1)
!1205 = distinct !DIAssignID()
!1206 = !DILocation(line: 489, column: 17, scope: !1188)
!1207 = !DILocation(line: 490, column: 36, scope: !1188)
!1208 = !DILocation(line: 490, column: 17, scope: !1188)
!1209 = !DILocation(line: 491, column: 23, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 491, column: 21)
!1211 = !DILocation(line: 491, column: 25, scope: !1210, atomGroup: 24, atomRank: 2)
!1212 = !DILocation(line: 491, column: 25, scope: !1210, atomGroup: 24, atomRank: 1)
!1213 = !DILocation(line: 495, column: 25, scope: !1214, atomGroup: 27, atomRank: 2)
!1214 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 495, column: 21)
!1215 = !DILocation(line: 495, column: 25, scope: !1214, atomGroup: 27, atomRank: 1)
!1216 = !DILocation(line: 499, column: 23, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 499, column: 21)
!1218 = !DILocation(line: 499, column: 25, scope: !1217, atomGroup: 30, atomRank: 2)
!1219 = !DILocation(line: 499, column: 25, scope: !1217, atomGroup: 30, atomRank: 1)
!1220 = !DILocation(line: 503, column: 25, scope: !1221, atomGroup: 33, atomRank: 2)
!1221 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 503, column: 21)
!1222 = !DILocation(line: 503, column: 25, scope: !1221, atomGroup: 33, atomRank: 1)
!1223 = !DILocation(line: 507, column: 23, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 507, column: 21)
!1225 = !DILocation(line: 507, column: 25, scope: !1224, atomGroup: 36, atomRank: 2)
!1226 = !DILocation(line: 507, column: 25, scope: !1224, atomGroup: 36, atomRank: 1)
!1227 = !DILocation(line: 511, column: 25, scope: !1228, atomGroup: 39, atomRank: 2)
!1228 = distinct !DILexicalBlock(scope: !1188, file: !65, line: 511, column: 21)
!1229 = !DILocation(line: 511, column: 25, scope: !1228, atomGroup: 39, atomRank: 1)
!1230 = !DILocation(line: 514, column: 21, scope: !1188, atomGroup: 41, atomRank: 2)
!1231 = !DILocation(line: 515, column: 21, scope: !1188, atomGroup: 42, atomRank: 2)
!1232 = !DILocation(line: 476, column: 23, scope: !1195, atomGroup: 122, atomRank: 1)
!1233 = !DILocation(line: 484, column: 25, scope: !1234, atomGroup: 126, atomRank: 1)
!1234 = distinct !DILexicalBlock(scope: !1199, file: !65, line: 483, column: 24)
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 486, column: 21, scope: !1188, atomGroup: 128, atomRank: 1)
!1237 = !DILocation(line: 488, column: 21, scope: !1188, atomGroup: 129, atomRank: 1)
!1238 = !DILocation(line: 491, column: 25, scope: !1210, atomGroup: 130, atomRank: 2)
!1239 = !DILocation(line: 491, column: 25, scope: !1210, atomGroup: 130, atomRank: 1)
!1240 = !DILocation(line: 495, column: 25, scope: !1214, atomGroup: 131, atomRank: 2)
!1241 = !DILocation(line: 495, column: 25, scope: !1214, atomGroup: 131, atomRank: 1)
!1242 = !DILocation(line: 499, column: 25, scope: !1217, atomGroup: 132, atomRank: 2)
!1243 = !DILocation(line: 499, column: 25, scope: !1217, atomGroup: 132, atomRank: 1)
!1244 = !DILocation(line: 503, column: 25, scope: !1221, atomGroup: 133, atomRank: 2)
!1245 = !DILocation(line: 503, column: 25, scope: !1221, atomGroup: 133, atomRank: 1)
!1246 = !DILocation(line: 507, column: 25, scope: !1224, atomGroup: 134, atomRank: 2)
!1247 = !DILocation(line: 507, column: 25, scope: !1224, atomGroup: 134, atomRank: 1)
!1248 = !DILocation(line: 511, column: 25, scope: !1228, atomGroup: 135, atomRank: 2)
!1249 = !DILocation(line: 511, column: 25, scope: !1228, atomGroup: 135, atomRank: 1)
!1250 = !DILocation(line: 514, column: 21, scope: !1188, atomGroup: 136, atomRank: 2)
!1251 = !DILocation(line: 515, column: 21, scope: !1188, atomGroup: 137, atomRank: 2)
!1252 = !DILocation(line: 468, column: 9, scope: !1184, atomGroup: 8, atomRank: 1)
!1253 = distinct !{!1253, !1254, !1255}
!1254 = !DILocation(line: 468, column: 9, scope: !1184)
!1255 = !DILocation(line: 517, column: 9, scope: !1184)
!1256 = !DILocation(line: 467, column: 5, scope: !1159, atomGroup: 5, atomRank: 1)
!1257 = distinct !{!1257, !1258, !1259}
!1258 = !DILocation(line: 467, column: 5, scope: !1159)
!1259 = !DILocation(line: 518, column: 5, scope: !1159)
!1260 = !DILocation(line: 519, column: 13, scope: !1261, atomGroup: 49, atomRank: 2)
!1261 = distinct !DILexicalBlock(scope: !1159, file: !65, line: 519, column: 9)
!1262 = !DILocation(line: 519, column: 13, scope: !1261, atomGroup: 49, atomRank: 1)
!1263 = !DILocation(line: 523, column: 1, scope: !1159)
!1264 = !DILocation(line: 523, column: 1, scope: !1159, atomGroup: 52, atomRank: 1)
!1265 = !DISubprogram(name: "Mtx_MulVec4", scope: !65, file: !65, line: 52, type: !1266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = !DISubroutineType(types: !1267)
!1267 = !{null, !661, !1158, !661}
!1268 = !DISubprogram(name: "Vec4_Div", scope: !65, file: !65, line: 53, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{null, !661, !661, !17}
!1271 = distinct !DISubprogram(name: "StgFrustum_TestPart", scope: !65, file: !65, line: 539, type: !1272, scopeLine: 539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1275, keyInstructions: true)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{!3, !1274, !1003}
!1274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !540, size: 64)
!1275 = !{!1276, !1277, !1278, !1279, !1280, !1281, !1282, !1283, !1284, !1285, !1286, !1287, !1290, !1291}
!1276 = !DILocalVariable(name: "part", arg: 1, scope: !1271, file: !65, line: 539, type: !1274)
!1277 = !DILocalVariable(name: "fr", arg: 2, scope: !1271, file: !65, line: 539, type: !1003)
!1278 = !DILocalVariable(name: "v", scope: !1271, file: !65, line: 540, type: !48)
!1279 = !DILocalVariable(name: "c", scope: !1271, file: !65, line: 541, type: !48)
!1280 = !DILocalVariable(name: "t", scope: !1271, file: !65, line: 542, type: !48)
!1281 = !DILocalVariable(name: "p", scope: !1271, file: !65, line: 543, type: !48)
!1282 = !DILocalVariable(name: "pl", scope: !1271, file: !65, line: 544, type: !47)
!1283 = !DILocalVariable(name: "node", scope: !1271, file: !65, line: 545, type: !547)
!1284 = !DILocalVariable(name: "dot", scope: !1271, file: !65, line: 546, type: !17)
!1285 = !DILocalVariable(name: "in", scope: !1271, file: !65, line: 547, type: !3)
!1286 = !DILocalVariable(name: "cross", scope: !1271, file: !65, line: 548, type: !3)
!1287 = !DILocalVariable(name: "count", scope: !1288, file: !65, line: 556, type: !3)
!1288 = distinct !DILexicalBlock(scope: !1289, file: !65, line: 555, column: 20)
!1289 = distinct !DILexicalBlock(scope: !1271, file: !65, line: 555, column: 9)
!1290 = !DILocalVariable(name: "key", scope: !1288, file: !65, line: 557, type: !560)
!1291 = !DILabel(scope: !1271, name: "end", file: !65, line: 611, column: 1)
!1292 = distinct !DIAssignID()
!1293 = !DILocation(line: 0, scope: !1271)
!1294 = distinct !DIAssignID()
!1295 = distinct !DIAssignID()
!1296 = distinct !DIAssignID()
!1297 = !DILocation(line: 540, column: 5, scope: !1271)
!1298 = !DILocation(line: 541, column: 5, scope: !1271)
!1299 = !DILocation(line: 542, column: 5, scope: !1271)
!1300 = !DILocation(line: 543, column: 5, scope: !1271)
!1301 = !DILocation(line: 550, column: 17, scope: !1271)
!1302 = !DILocation(line: 550, column: 17, scope: !1271, atomGroup: 3, atomRank: 2)
!1303 = !DILocation(line: 550, column: 9, scope: !1271, atomGroup: 3, atomRank: 1)
!1304 = distinct !DIAssignID()
!1305 = !DILocation(line: 551, column: 17, scope: !1271)
!1306 = !DILocation(line: 551, column: 17, scope: !1271, atomGroup: 4, atomRank: 2)
!1307 = !DILocation(line: 551, column: 7, scope: !1271)
!1308 = !DILocation(line: 551, column: 9, scope: !1271, atomGroup: 4, atomRank: 1)
!1309 = distinct !DIAssignID()
!1310 = !DILocation(line: 552, column: 17, scope: !1271)
!1311 = !DILocation(line: 552, column: 17, scope: !1271, atomGroup: 5, atomRank: 2)
!1312 = !DILocation(line: 552, column: 7, scope: !1271)
!1313 = !DILocation(line: 552, column: 9, scope: !1271, atomGroup: 5, atomRank: 1)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 553, column: 7, scope: !1271)
!1316 = !DILocation(line: 553, column: 9, scope: !1271, atomGroup: 6, atomRank: 1)
!1317 = distinct !DIAssignID()
!1318 = !DILocation(line: 554, column: 18, scope: !1271)
!1319 = !DILocation(line: 554, column: 18, scope: !1271, atomGroup: 7, atomRank: 2)
!1320 = !DILocation(line: 555, column: 14, scope: !1289, atomGroup: 8, atomRank: 2)
!1321 = !DILocation(line: 555, column: 14, scope: !1289, atomGroup: 8, atomRank: 1)
!1322 = !DILocation(line: 556, column: 27, scope: !1288)
!1323 = !DILocation(line: 556, column: 27, scope: !1288, atomGroup: 9, atomRank: 2)
!1324 = !DILocation(line: 0, scope: !1288)
!1325 = !DILocation(line: 559, column: 19, scope: !1326, atomGroup: 11, atomRank: 2)
!1326 = distinct !DILexicalBlock(scope: !1288, file: !65, line: 559, column: 13)
!1327 = !DILocation(line: 559, column: 19, scope: !1326, atomGroup: 11, atomRank: 1)
!1328 = !DILocation(line: 557, column: 45, scope: !1288)
!1329 = !DILocation(line: 557, column: 45, scope: !1288, atomGroup: 10, atomRank: 2)
!1330 = !DILocation(line: 560, column: 25, scope: !1331)
!1331 = distinct !DILexicalBlock(scope: !1326, file: !65, line: 559, column: 25)
!1332 = !DILocation(line: 560, column: 17, scope: !1331, atomGroup: 12, atomRank: 2)
!1333 = !DILocation(line: 560, column: 17, scope: !1331, atomGroup: 12, atomRank: 1)
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 561, column: 25, scope: !1331)
!1336 = !DILocation(line: 561, column: 17, scope: !1331, atomGroup: 13, atomRank: 2)
!1337 = !DILocation(line: 561, column: 17, scope: !1331, atomGroup: 13, atomRank: 1)
!1338 = distinct !DIAssignID()
!1339 = !DILocation(line: 562, column: 25, scope: !1331)
!1340 = !DILocation(line: 562, column: 17, scope: !1331, atomGroup: 14, atomRank: 2)
!1341 = !DILocation(line: 562, column: 17, scope: !1331, atomGroup: 14, atomRank: 1)
!1342 = distinct !DIAssignID()
!1343 = !DILocation(line: 563, column: 9, scope: !1331)
!1344 = !DILocation(line: 565, column: 26, scope: !1271)
!1345 = !DILocation(line: 565, column: 5, scope: !1271)
!1346 = !DILocation(line: 566, column: 11, scope: !1271, atomGroup: 15, atomRank: 3)
!1347 = !DILocation(line: 567, column: 7, scope: !1271)
!1348 = !DILocation(line: 567, column: 9, scope: !1271, atomGroup: 16, atomRank: 1)
!1349 = distinct !DIAssignID()
!1350 = !DILocation(line: 568, column: 30, scope: !1271)
!1351 = !DILocation(line: 568, column: 5, scope: !1271)
!1352 = !DILocation(line: 569, column: 5, scope: !1271)
!1353 = !DILocation(line: 570, column: 9, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1271, file: !65, line: 570, column: 9)
!1355 = !DILocation(line: 570, column: 26, scope: !1354, atomGroup: 17, atomRank: 2)
!1356 = !DILocation(line: 570, column: 26, scope: !1354, atomGroup: 17, atomRank: 1)
!1357 = !DILocation(line: 573, column: 30, scope: !1358)
!1358 = distinct !DILexicalBlock(scope: !1354, file: !65, line: 572, column: 12)
!1359 = !DILocation(line: 573, column: 9, scope: !1358)
!1360 = !DILocation(line: 574, column: 28, scope: !1358)
!1361 = !DILocation(line: 574, column: 9, scope: !1358)
!1362 = !DILocation(line: 575, column: 35, scope: !1363)
!1363 = distinct !DILexicalBlock(scope: !1358, file: !65, line: 575, column: 13)
!1364 = !DILocation(line: 575, column: 37, scope: !1363, atomGroup: 19, atomRank: 1)
!1365 = !DILocation(line: 578, column: 37, scope: !1366, atomGroup: 24, atomRank: 1)
!1366 = distinct !DILexicalBlock(scope: !1358, file: !65, line: 578, column: 13)
!1367 = !DILocation(line: 579, column: 21, scope: !1368, atomGroup: 26, atomRank: 2)
!1368 = distinct !DILexicalBlock(scope: !1369, file: !65, line: 579, column: 17)
!1369 = distinct !DILexicalBlock(scope: !1366, file: !65, line: 578, column: 62)
!1370 = !DILocation(line: 579, column: 21, scope: !1368, atomGroup: 26, atomRank: 1)
!1371 = !DILocation(line: 582, column: 28, scope: !1372, atomGroup: 32, atomRank: 2)
!1372 = distinct !DILexicalBlock(scope: !1368, file: !65, line: 582, column: 24)
!1373 = !DILocation(line: 582, column: 28, scope: !1372, atomGroup: 32, atomRank: 1)
!1374 = !DILocation(line: 587, column: 21, scope: !1375, atomGroup: 38, atomRank: 2)
!1375 = distinct !DILexicalBlock(scope: !1376, file: !65, line: 587, column: 17)
!1376 = distinct !DILexicalBlock(scope: !1366, file: !65, line: 586, column: 16)
!1377 = !DILocation(line: 587, column: 21, scope: !1375, atomGroup: 38, atomRank: 1)
!1378 = !DILocation(line: 588, column: 24, scope: !1379, atomGroup: 39, atomRank: 3)
!1379 = distinct !DILexicalBlock(scope: !1375, file: !65, line: 587, column: 41)
!1380 = !DILocation(line: 588, column: 64, scope: !1379)
!1381 = !DILocation(line: 588, column: 39, scope: !1379)
!1382 = !DILocation(line: 588, column: 73, scope: !1379)
!1383 = !DILocation(line: 588, column: 101, scope: !1379, atomGroup: 40, atomRank: 2)
!1384 = !DILocation(line: 589, column: 25, scope: !1385, atomGroup: 41, atomRank: 2)
!1385 = distinct !DILexicalBlock(scope: !1379, file: !65, line: 589, column: 21)
!1386 = !DILocation(line: 596, column: 23, scope: !1387, atomGroup: 141, atomRank: 1)
!1387 = distinct !DILexicalBlock(scope: !1376, file: !65, line: 596, column: 17)
!1388 = !DILocation(line: 590, column: 28, scope: !1389, atomGroup: 44, atomRank: 2)
!1389 = distinct !DILexicalBlock(scope: !1375, file: !65, line: 590, column: 24)
!1390 = !DILocation(line: 590, column: 28, scope: !1389, atomGroup: 44, atomRank: 1)
!1391 = !DILocation(line: 591, column: 53, scope: !1392)
!1392 = distinct !DILexicalBlock(scope: !1389, file: !65, line: 590, column: 45)
!1393 = !DILocation(line: 591, column: 17, scope: !1392)
!1394 = !DILocation(line: 592, column: 17, scope: !1392)
!1395 = !DILocation(line: 593, column: 23, scope: !1392, atomGroup: 45, atomRank: 2)
!1396 = !DILocation(line: 594, column: 25, scope: !1397, atomGroup: 46, atomRank: 2)
!1397 = distinct !DILexicalBlock(scope: !1392, file: !65, line: 594, column: 21)
!1398 = !DILocation(line: 596, column: 23, scope: !1387, atomGroup: 49, atomRank: 1)
!1399 = !DILocation(line: 597, column: 23, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1401, file: !65, line: 597, column: 21)
!1401 = distinct !DILexicalBlock(scope: !1387, file: !65, line: 596, column: 29)
!1402 = !DILocation(line: 597, column: 25, scope: !1400, atomGroup: 50, atomRank: 2)
!1403 = !DILocation(line: 597, column: 25, scope: !1400, atomGroup: 50, atomRank: 1)
!1404 = !DILocation(line: 598, column: 28, scope: !1405, atomGroup: 51, atomRank: 3)
!1405 = distinct !DILexicalBlock(scope: !1400, file: !65, line: 597, column: 45)
!1406 = !DILocation(line: 598, column: 68, scope: !1405)
!1407 = !DILocation(line: 598, column: 43, scope: !1405)
!1408 = !DILocation(line: 598, column: 77, scope: !1405)
!1409 = !DILocation(line: 598, column: 105, scope: !1405, atomGroup: 52, atomRank: 2)
!1410 = !DILocation(line: 599, column: 29, scope: !1411, atomGroup: 53, atomRank: 2)
!1411 = distinct !DILexicalBlock(scope: !1405, file: !65, line: 599, column: 25)
!1412 = !DILocation(line: 599, column: 29, scope: !1411, atomGroup: 53, atomRank: 1)
!1413 = !DILocation(line: 602, column: 32, scope: !1414, atomGroup: 55, atomRank: 2)
!1414 = distinct !DILexicalBlock(scope: !1400, file: !65, line: 602, column: 28)
!1415 = !DILocation(line: 602, column: 32, scope: !1414, atomGroup: 55, atomRank: 1)
!1416 = !DILocation(line: 603, column: 28, scope: !1417, atomGroup: 56, atomRank: 3)
!1417 = distinct !DILexicalBlock(scope: !1414, file: !65, line: 602, column: 49)
!1418 = !DILocation(line: 603, column: 68, scope: !1417)
!1419 = !DILocation(line: 603, column: 43, scope: !1417)
!1420 = !DILocation(line: 603, column: 77, scope: !1417)
!1421 = !DILocation(line: 603, column: 105, scope: !1417, atomGroup: 57, atomRank: 2)
!1422 = !DILocation(line: 604, column: 29, scope: !1423, atomGroup: 58, atomRank: 2)
!1423 = distinct !DILexicalBlock(scope: !1417, file: !65, line: 604, column: 25)
!1424 = !DILocation(line: 604, column: 29, scope: !1423, atomGroup: 58, atomRank: 1)
!1425 = !DILocation(line: 0, scope: !1368)
!1426 = !DILocation(line: 611, column: 1, scope: !1271)
!1427 = !DILocation(line: 612, column: 12, scope: !1271)
!1428 = !DILocation(line: 612, column: 12, scope: !1271, atomGroup: 61, atomRank: 1)
!1429 = !DILocation(line: 613, column: 1, scope: !1271)
!1430 = !DILocation(line: 612, column: 5, scope: !1271, atomGroup: 62, atomRank: 1)
!1431 = !DISubprogram(name: "Vec4_Scale", scope: !65, file: !65, line: 47, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1432 = !DISubprogram(name: "Vec4_Add", scope: !65, file: !65, line: 46, type: !1433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1433 = !DISubroutineType(types: !1434)
!1434 = !{null, !661, !661, !661}
!1435 = !DISubprogram(name: "Vec3_Dot", scope: !65, file: !65, line: 51, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{!17, !661, !661}
!1438 = distinct !DISubprogram(name: "StgDbg_FreeFile", scope: !65, file: !65, line: 616, type: !375, scopeLine: 616, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1439, keyInstructions: true)
!1439 = !{!1440}
!1440 = !DILocalVariable(name: "res", scope: !1438, file: !65, line: 617, type: !19)
!1441 = !DILocation(line: 619, column: 9, scope: !1442)
!1442 = distinct !DILexicalBlock(scope: !1438, file: !65, line: 619, column: 9)
!1443 = !DILocation(line: 619, column: 27, scope: !1442, atomGroup: 1, atomRank: 2)
!1444 = !DILocation(line: 619, column: 27, scope: !1442, atomGroup: 1, atomRank: 1)
!1445 = !DILocation(line: 620, column: 45, scope: !1446)
!1446 = distinct !DILexicalBlock(scope: !1442, file: !65, line: 619, column: 33)
!1447 = !DILocation(line: 0, scope: !1438)
!1448 = !DILocation(line: 621, column: 18, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1446, file: !65, line: 621, column: 13)
!1450 = !DILocation(line: 621, column: 24, scope: !1449, atomGroup: 3, atomRank: 2)
!1451 = !DILocation(line: 621, column: 24, scope: !1449, atomGroup: 3, atomRank: 1)
!1452 = !DILocation(line: 202, column: 42, scope: !634, inlinedAt: !1453)
!1453 = distinct !DILocation(line: 622, column: 13, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1449, file: !65, line: 621, column: 30)
!1455 = !DILocation(line: 204, column: 5, scope: !632, inlinedAt: !1453)
!1456 = !DILocation(line: 205, column: 15, scope: !632, inlinedAt: !1453, atomGroup: 1, atomRank: 1)
!1457 = !DILocation(line: 206, column: 5, scope: !632, inlinedAt: !1453)
!1458 = !DILocation(line: 207, column: 5, scope: !632, inlinedAt: !1453)
!1459 = !DILocation(line: 623, column: 28, scope: !1454)
!1460 = !DILocation(line: 623, column: 23, scope: !1454)
!1461 = !DILocation(line: 623, column: 13, scope: !1454)
!1462 = !DILocation(line: 624, column: 24, scope: !1454, atomGroup: 4, atomRank: 1)
!1463 = !DILocation(line: 625, column: 9, scope: !1454)
!1464 = !DILocation(line: 627, column: 1, scope: !1438, atomGroup: 5, atomRank: 1)
!1465 = !DISubprogram(name: "Heap_Free", scope: !1466, file: !1466, line: 24, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1466 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1467 = distinct !DISubprogram(name: "StgDbg_Reset", scope: !65, file: !65, line: 635, type: !375, scopeLine: 635, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1468 = !DILocation(line: 630, column: 16, scope: !1469, inlinedAt: !1470, atomGroup: 1, atomRank: 1)
!1469 = distinct !DISubprogram(name: "StgDbg_ResetOnce", scope: !65, file: !65, line: 629, type: !375, scopeLine: 629, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1470 = distinct !DILocation(line: 637, column: 5, scope: !1467)
!1471 = !DILocation(line: 236, column: 18, scope: !679, inlinedAt: !1472, atomGroup: 1, atomRank: 1)
!1472 = distinct !DILocation(line: 631, column: 5, scope: !1469, inlinedAt: !1470)
!1473 = !DILocation(line: 638, column: 1, scope: !1467, atomGroup: 1, atomRank: 1)
!1474 = distinct !DISubprogram(name: "StgDbg_Unload", scope: !65, file: !65, line: 641, type: !375, scopeLine: 641, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1475, keyInstructions: true)
!1475 = !{!1476}
!1476 = !DILocalVariable(name: "res", scope: !1474, file: !65, line: 642, type: !19)
!1477 = !DILocation(line: 642, column: 68, scope: !1474)
!1478 = !DILocation(line: 0, scope: !1474)
!1479 = !DILocation(line: 202, column: 42, scope: !634, inlinedAt: !1480)
!1480 = distinct !DILocation(line: 644, column: 5, scope: !1474)
!1481 = !DILocation(line: 204, column: 5, scope: !632, inlinedAt: !1480)
!1482 = !DILocation(line: 205, column: 15, scope: !632, inlinedAt: !1480, atomGroup: 1, atomRank: 1)
!1483 = !DILocation(line: 206, column: 5, scope: !632, inlinedAt: !1480)
!1484 = !DILocation(line: 207, column: 5, scope: !632, inlinedAt: !1480)
!1485 = !DILocation(line: 645, column: 9, scope: !1486)
!1486 = distinct !DILexicalBlock(scope: !1474, file: !65, line: 645, column: 9)
!1487 = !DILocation(line: 645, column: 27, scope: !1486, atomGroup: 2, atomRank: 2)
!1488 = !DILocation(line: 645, column: 27, scope: !1486, atomGroup: 2, atomRank: 1)
!1489 = !DILocation(line: 646, column: 20, scope: !1490, atomGroup: 3, atomRank: 1)
!1490 = distinct !DILexicalBlock(scope: !1486, file: !65, line: 645, column: 33)
!1491 = !DILocation(line: 647, column: 9, scope: !1490, atomGroup: 4, atomRank: 1)
!1492 = !DILocation(line: 649, column: 14, scope: !1493)
!1493 = distinct !DILexicalBlock(scope: !1474, file: !65, line: 649, column: 9)
!1494 = !DILocation(line: 649, column: 20, scope: !1493, atomGroup: 5, atomRank: 2)
!1495 = !DILocation(line: 649, column: 20, scope: !1493, atomGroup: 5, atomRank: 1)
!1496 = !DILocation(line: 650, column: 19, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1493, file: !65, line: 649, column: 26)
!1498 = !DILocation(line: 650, column: 9, scope: !1497)
!1499 = !DILocation(line: 651, column: 20, scope: !1497, atomGroup: 6, atomRank: 1)
!1500 = !DILocation(line: 652, column: 5, scope: !1497)
!1501 = !DILocation(line: 236, column: 18, scope: !679, inlinedAt: !1502, atomGroup: 1, atomRank: 1)
!1502 = distinct !DILocation(line: 653, column: 5, scope: !1474)
!1503 = !DILocation(line: 202, column: 42, scope: !634, inlinedAt: !1504)
!1504 = distinct !DILocation(line: 654, column: 5, scope: !1474)
!1505 = !DILocation(line: 204, column: 5, scope: !632, inlinedAt: !1504)
!1506 = !DILocation(line: 205, column: 15, scope: !632, inlinedAt: !1504, atomGroup: 1, atomRank: 1)
!1507 = !DILocation(line: 206, column: 5, scope: !632, inlinedAt: !1504)
!1508 = !DILocation(line: 207, column: 5, scope: !632, inlinedAt: !1504)
!1509 = !DILocation(line: 236, column: 18, scope: !679, inlinedAt: !1510, atomGroup: 1, atomRank: 1)
!1510 = distinct !DILocation(line: 655, column: 5, scope: !1474)
!1511 = !DILocation(line: 656, column: 1, scope: !1474)
!1512 = !DILocation(line: 656, column: 1, scope: !1474, atomGroup: 7, atomRank: 1)
!1513 = distinct !DISubprogram(name: "StgDbg_RequestFile", scope: !65, file: !65, line: 659, type: !1514, scopeLine: 659, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1516, keyInstructions: true)
!1514 = !DISubroutineType(types: !1515)
!1515 = !{!3, !3, !3}
!1516 = !{!1517, !1518, !1519}
!1517 = !DILocalVariable(name: "arg", arg: 1, scope: !1513, file: !65, line: 659, type: !3)
!1518 = !DILocalVariable(name: "id", arg: 2, scope: !1513, file: !65, line: 659, type: !3)
!1519 = !DILocalVariable(name: "res", scope: !1513, file: !65, line: 660, type: !19)
!1520 = !DILocation(line: 0, scope: !1513)
!1521 = !DILocation(line: 660, column: 68, scope: !1513)
!1522 = !DILocation(line: 662, column: 14, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1513, file: !65, line: 662, column: 9)
!1524 = !DILocation(line: 662, column: 20, scope: !1523, atomGroup: 2, atomRank: 2)
!1525 = !DILocation(line: 662, column: 20, scope: !1523, atomGroup: 2, atomRank: 1)
!1526 = !DILocation(line: 663, column: 19, scope: !1527)
!1527 = distinct !DILexicalBlock(scope: !1523, file: !65, line: 662, column: 26)
!1528 = !DILocation(line: 663, column: 9, scope: !1527)
!1529 = !DILocation(line: 664, column: 20, scope: !1527, atomGroup: 3, atomRank: 1)
!1530 = !DILocation(line: 665, column: 5, scope: !1527)
!1531 = !DILocation(line: 666, column: 42, scope: !1513)
!1532 = !DILocation(line: 666, column: 18, scope: !1513, atomGroup: 4, atomRank: 3)
!1533 = !DILocation(line: 666, column: 18, scope: !1513, atomGroup: 4, atomRank: 2)
!1534 = !DILocation(line: 666, column: 16, scope: !1513, atomGroup: 4, atomRank: 1)
!1535 = !DILocation(line: 667, column: 23, scope: !1513, atomGroup: 5, atomRank: 1)
!1536 = !DILocation(line: 668, column: 5, scope: !1513, atomGroup: 7, atomRank: 1)
!1537 = !DISubprogram(name: "File_Request", scope: !65, file: !65, line: 59, type: !1538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1538 = !DISubroutineType(types: !1539)
!1539 = !{!598, !3, !598, !3}
!1540 = !DISubprogram(name: "StgModel_InitStage", scope: !65, file: !65, line: 68, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1541 = distinct !DISubprogram(name: "StgNode_IsRigid", scope: !65, file: !65, line: 677, type: !1542, scopeLine: 677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1545, keyInstructions: true)
!1542 = !DISubroutineType(types: !1543)
!1543 = !{!3, !1544}
!1544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !548, size: 64)
!1545 = !{!1546}
!1546 = !DILocalVariable(name: "node", arg: 1, scope: !1541, file: !65, line: 677, type: !1544)
!1547 = !DILocation(line: 0, scope: !1541)
!1548 = !DILocation(line: 678, column: 18, scope: !1541)
!1549 = !DILocation(line: 678, column: 27, scope: !1541, atomGroup: 1, atomRank: 3)
!1550 = !DILocation(line: 678, column: 27, scope: !1541, atomGroup: 1, atomRank: 2)
!1551 = !DILocation(line: 678, column: 5, scope: !1541, atomGroup: 1, atomRank: 1)
!1552 = distinct !DISubprogram(name: "Stg_FadeRatio", scope: !65, file: !65, line: 682, type: !1553, scopeLine: 682, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1555, keyInstructions: true)
!1553 = !DISubroutineType(types: !1554)
!1554 = !{!17, !17, !17}
!1555 = !{!1556, !1557, !1558}
!1556 = !DILocalVariable(name: "a", arg: 1, scope: !1552, file: !65, line: 682, type: !17)
!1557 = !DILocalVariable(name: "b", arg: 2, scope: !1552, file: !65, line: 682, type: !17)
!1558 = !DILocalVariable(name: "d", scope: !1552, file: !65, line: 683, type: !17)
!1559 = !DILocation(line: 0, scope: !1552)
!1560 = !DILocation(line: 683, column: 15, scope: !1552, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 685, column: 11, scope: !1562, atomGroup: 2, atomRank: 2)
!1562 = distinct !DILexicalBlock(scope: !1552, file: !65, line: 685, column: 9)
!1563 = !DILocation(line: 685, column: 11, scope: !1562, atomGroup: 2, atomRank: 1)
!1564 = !DILocation(line: 689, column: 1, scope: !1552, atomGroup: 5, atomRank: 1)
!1565 = distinct !DISubprogram(name: "Stg_FadeByCamDist", scope: !65, file: !65, line: 693, type: !1566, scopeLine: 693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1568, keyInstructions: true)
!1566 = !DISubroutineType(types: !1567)
!1567 = !{!17, !661, !17}
!1568 = !{!1569, !1570, !1571, !1572, !1574, !1575}
!1569 = !DILocalVariable(name: "pos", arg: 1, scope: !1565, file: !65, line: 693, type: !661)
!1570 = !DILocalVariable(name: "value", arg: 2, scope: !1565, file: !65, line: 693, type: !17)
!1571 = !DILocalVariable(name: "d", scope: !1565, file: !65, line: 694, type: !48)
!1572 = !DILocalVariable(name: "view", scope: !1565, file: !65, line: 695, type: !1573)
!1573 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !980, size: 32)
!1574 = !DILocalVariable(name: "dist", scope: !1565, file: !65, line: 696, type: !17)
!1575 = !DILocalVariable(name: "r", scope: !1565, file: !65, line: 697, type: !17)
!1576 = distinct !DIAssignID()
!1577 = !DILocation(line: 0, scope: !1565)
!1578 = !DILocation(line: 694, column: 5, scope: !1565)
!1579 = !DILocation(line: 695, column: 37, scope: !1565, atomGroup: 1, atomRank: 2)
!1580 = !DILocation(line: 699, column: 17, scope: !1565)
!1581 = !DILocation(line: 699, column: 21, scope: !1565)
!1582 = !DILocation(line: 699, column: 30, scope: !1565)
!1583 = !DILocation(line: 699, column: 23, scope: !1565, atomGroup: 2, atomRank: 2)
!1584 = !DILocation(line: 699, column: 9, scope: !1565, atomGroup: 2, atomRank: 1)
!1585 = distinct !DIAssignID()
!1586 = !DILocation(line: 700, column: 21, scope: !1565)
!1587 = !DILocation(line: 700, column: 30, scope: !1565)
!1588 = !DILocation(line: 700, column: 23, scope: !1565, atomGroup: 3, atomRank: 2)
!1589 = !DILocation(line: 700, column: 7, scope: !1565)
!1590 = !DILocation(line: 700, column: 9, scope: !1565, atomGroup: 3, atomRank: 1)
!1591 = distinct !DIAssignID()
!1592 = !DILocation(line: 701, column: 21, scope: !1565)
!1593 = !DILocation(line: 701, column: 30, scope: !1565)
!1594 = !DILocation(line: 701, column: 23, scope: !1565, atomGroup: 4, atomRank: 2)
!1595 = !DILocation(line: 701, column: 7, scope: !1565)
!1596 = !DILocation(line: 701, column: 9, scope: !1565, atomGroup: 4, atomRank: 1)
!1597 = distinct !DIAssignID()
!1598 = !DILocation(line: 702, column: 7, scope: !1565)
!1599 = !DILocation(line: 702, column: 9, scope: !1565, atomGroup: 5, atomRank: 1)
!1600 = distinct !DIAssignID()
!1601 = !DILocation(line: 703, column: 12, scope: !1565)
!1602 = !DILocation(line: 703, column: 36, scope: !1565)
!1603 = !DILocation(line: 703, column: 28, scope: !1565, atomGroup: 6, atomRank: 2)
!1604 = !DILocation(line: 705, column: 14, scope: !1605, atomGroup: 8, atomRank: 2)
!1605 = distinct !DILexicalBlock(scope: !1565, file: !65, line: 705, column: 9)
!1606 = !DILocation(line: 705, column: 14, scope: !1605, atomGroup: 8, atomRank: 1)
!1607 = !DILocation(line: 708, column: 14, scope: !1608, atomGroup: 10, atomRank: 2)
!1608 = distinct !DILexicalBlock(scope: !1565, file: !65, line: 708, column: 9)
!1609 = !DILocation(line: 708, column: 14, scope: !1608, atomGroup: 10, atomRank: 1)
!1610 = !DILocation(line: 711, column: 14, scope: !1611, atomGroup: 12, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1565, file: !65, line: 711, column: 9)
!1612 = !DILocation(line: 711, column: 14, scope: !1611, atomGroup: 12, atomRank: 1)
!1613 = !DILocation(line: 715, column: 19, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1611, file: !65, line: 711, column: 31)
!1615 = !DILocation(line: 715, column: 36, scope: !1614)
!1616 = !DILocation(line: 715, column: 52, scope: !1614, atomGroup: 14, atomRank: 2)
!1617 = !DILocation(line: 716, column: 5, scope: !1614)
!1618 = !DILocation(line: 720, column: 1, scope: !1565)
!1619 = !DILocation(line: 720, column: 1, scope: !1565, atomGroup: 17, atomRank: 1)
!1620 = !DISubprogram(name: "Vec3_Length", scope: !65, file: !65, line: 50, type: !1621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1621 = !DISubroutineType(types: !1622)
!1622 = !{!17, !661}
!1623 = distinct !DISubprogram(name: "StgPart_GetPos", scope: !65, file: !65, line: 723, type: !1624, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1626, keyInstructions: true)
!1624 = !DISubroutineType(types: !1625)
!1625 = !{null, !1274, !661}
!1626 = !{!1627, !1628}
!1627 = !DILocalVariable(name: "part", arg: 1, scope: !1623, file: !65, line: 723, type: !1274)
!1628 = !DILocalVariable(name: "out", arg: 2, scope: !1623, file: !65, line: 723, type: !661)
!1629 = !DILocation(line: 0, scope: !1623)
!1630 = !DILocation(line: 724, column: 50, scope: !1623)
!1631 = !DILocation(line: 724, column: 44, scope: !1623)
!1632 = !DILocation(line: 724, column: 20, scope: !1623)
!1633 = !DILocation(line: 724, column: 5, scope: !1623)
!1634 = !DILocation(line: 725, column: 1, scope: !1623, atomGroup: 1, atomRank: 1)
!1635 = distinct !DISubprogram(name: "Stg_WrapRange", scope: !65, file: !65, line: 728, type: !1636, scopeLine: 728, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1638, keyInstructions: true)
!1636 = !DISubroutineType(types: !1637)
!1637 = !{!17, !17, !17, !17}
!1638 = !{!1639, !1640, !1641}
!1639 = !DILocalVariable(name: "lo", arg: 1, scope: !1635, file: !65, line: 728, type: !17)
!1640 = !DILocalVariable(name: "hi", arg: 2, scope: !1635, file: !65, line: 728, type: !17)
!1641 = !DILocalVariable(name: "v", arg: 3, scope: !1635, file: !65, line: 728, type: !17)
!1642 = !DILocation(line: 0, scope: !1635)
!1643 = !DILocation(line: 729, column: 11, scope: !1644, atomGroup: 1, atomRank: 2)
!1644 = distinct !DILexicalBlock(scope: !1635, file: !65, line: 729, column: 9)
!1645 = !DILocation(line: 729, column: 11, scope: !1644, atomGroup: 1, atomRank: 1)
!1646 = !DILocation(line: 734, column: 19, scope: !1647, atomGroup: 146, atomRank: 1)
!1647 = distinct !DILexicalBlock(scope: !1644, file: !65, line: 733, column: 12)
!1648 = !DILocation(line: 734, column: 9, scope: !1647, atomGroup: 147, atomRank: 1)
!1649 = !DILocation(line: 730, column: 9, scope: !1650, atomGroup: 149, atomRank: 1)
!1650 = distinct !DILexicalBlock(scope: !1644, file: !65, line: 729, column: 17)
!1651 = !DILocation(line: 731, column: 15, scope: !1652, atomGroup: 4, atomRank: 2)
!1652 = distinct !DILexicalBlock(scope: !1650, file: !65, line: 730, column: 24)
!1653 = !DILocation(line: 730, column: 19, scope: !1650, atomGroup: 2, atomRank: 1)
!1654 = !DILocation(line: 730, column: 9, scope: !1650, atomGroup: 3, atomRank: 1)
!1655 = distinct !{!1655, !1656, !1657}
!1656 = !DILocation(line: 730, column: 9, scope: !1650)
!1657 = !DILocation(line: 732, column: 9, scope: !1650)
!1658 = !DILocation(line: 735, column: 15, scope: !1659, atomGroup: 7, atomRank: 2)
!1659 = distinct !DILexicalBlock(scope: !1647, file: !65, line: 734, column: 24)
!1660 = !DILocation(line: 734, column: 19, scope: !1647, atomGroup: 5, atomRank: 1)
!1661 = !DILocation(line: 734, column: 9, scope: !1647, atomGroup: 6, atomRank: 1)
!1662 = distinct !{!1662, !1663, !1664}
!1663 = !DILocation(line: 734, column: 9, scope: !1647)
!1664 = !DILocation(line: 736, column: 9, scope: !1647)
!1665 = !DILocation(line: 738, column: 5, scope: !1635, atomGroup: 8, atomRank: 1)
