; ModuleID = '/src/port/build/gen/src/src/battle/btl_scene.c'
source_filename = "/src/port/build/gen/src/src/battle/btl_scene.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlTaskClass = type { i32, i32, i32, i32, i32, i32 }
%struct.BtlSceneRate = type { [6 x float], float }
%struct.BtlBlastRec = type { i32, [2 x i32], i32, [64 x i8], i32, [316 x i8] }

@gBtlScene = external local_unnamed_addr global i32, align 4
@gPortExtraObjs = external local_unnamed_addr global i32, align 4
@gBtlSceneRootClass = external global %struct.BtlTaskClass, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@gBtlSceneCharCount = external local_unnamed_addr global i32, align 4
@D_002C3550 = external global %struct.BtlTaskClass, align 4
@D_002C36D0 = external global %struct.BtlTaskClass, align 4
@gEftCharRootClass = external global %struct.BtlTaskClass, align 4
@gEftLayer3Class = external global %struct.BtlTaskClass, align 4
@D_002C35D0 = external global %struct.BtlTaskClass, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !23 {
    #dbg_value(i32 %0, !28, !DIExpression(), !29)
  tail call void @Port_GroundChargeReset() #10, !dbg !30
  %2 = tail call ptr @Heap_Alloc(i32 noundef 52, i32 noundef 32, i32 noundef 0, i32 noundef 2) #10, !dbg !32
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !33
  store ptr addrspace(271) %3, ptr @gBtlScene, align 4, !dbg !34
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 52) #10, !dbg !35
  %5 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !36
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !37
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !38
  %7 = icmp eq i32 %0, 0, !dbg !39
  br i1 %7, label %8, label %11, !dbg !41

8:                                                ; preds = %1
  %9 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !42
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !44
  store i32 31, ptr addrspace(271) %10, align 4, !dbg !45
  br label %11, !dbg !46

11:                                               ; preds = %8, %1
  %12 = load i32, ptr @gPortExtraObjs, align 4, !dbg !47
  %13 = add nsw i32 %12, 2, !dbg !49
    #dbg_value(i32 %13, !50, !DIExpression(), !53)
  store i32 %13, ptr @gBtlSceneCharCount, align 4, !dbg !55
  %14 = tail call i32 @Battle_IsSplitScreen() #10, !dbg !56
  %15 = icmp eq i32 %14, 0, !dbg !58
  %16 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !59
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 36, !dbg !64
  %18 = zext i1 %15 to i32
  store i32 %18, ptr addrspace(271) %17, align 4, !dbg !65
  tail call void @BtlPool_Init(i32 noundef 0) #10, !dbg !66
  tail call void @EftVram_Init() #10, !dbg !67
  tail call void @EftHit_Init() #10, !dbg !68
  tail call void @EftCam_Init() #10, !dbg !69
  tail call void @BtlScene_InitRates() #11, !dbg !70
  tail call void @EftSprAnim_InitPool() #10, !dbg !71
  %19 = tail call ptr @BtlTaskList_Create(ptr noundef null, i32 noundef 1, i32 noundef 0) #10, !dbg !72
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !73
  %21 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !74
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 4, !dbg !75
  %22 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !76
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !77
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !76
  %25 = tail call ptr @BtlTaskList_AddFirst(ptr noundef %24, ptr noundef nonnull @gBtlSceneRootClass, ptr noundef null) #10, !dbg !78
  ret void, !dbg !79
}

; Function Attrs: noimplicitfloat
declare !dbg !80 dso_local void @Port_GroundChargeReset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !83 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !88 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScene_SetCharCount(i32 noundef %0) local_unnamed_addr #2 !dbg !51 {
    #dbg_value(i32 %0, !50, !DIExpression(), !91)
  store i32 %0, ptr @gBtlSceneCharCount, align 4, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: noimplicitfloat
declare !dbg !94 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScene_SetSingleView(i32 noundef %0) local_unnamed_addr #3 !dbg !60 {
    #dbg_value(i32 %0, !62, !DIExpression(), !98)
  %2 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !99
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !100
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !101
  ret void, !dbg !102
}

; Function Attrs: noimplicitfloat
declare !dbg !103 dso_local void @BtlPool_Init(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !105 dso_local void @EftVram_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !106 dso_local void @EftHit_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !107 dso_local void @EftCam_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_InitRates() local_unnamed_addr #0 !dbg !108 {
  %1 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !116
  %2 = mul i32 %1, 28, !dbg !117
    #dbg_value(i32 %2, !110, !DIExpression(), !118)
    #dbg_value(i32 %2, !113, !DIExpression(), !119)
  %3 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !120
    #dbg_value(i32 %3, !115, !DIExpression(), !119)
  %4 = tail call ptr @BtlPool_Alloc(i32 noundef %3, i32 noundef %2) #10, !dbg !121
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !122
  %6 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !123
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !124
  store ptr addrspace(271) %5, ptr addrspace(271) %7, align 4, !dbg !125
  %8 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !126
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !127
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !127
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !126
  %12 = tail call ptr @memset(ptr noundef %11, i32 noundef 0, i32 noundef %2) #10, !dbg !128
    #dbg_value(i32 poison, !111, !DIExpression(), !118)
  %13 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !129
  %14 = icmp sgt i32 %13, 0, !dbg !131
  br i1 %14, label %15, label %79, !dbg !132

15:                                               ; preds = %0, %75
  %16 = phi i32 [ %76, %75 ], [ %13, %0 ]
  %17 = phi i32 [ %77, %75 ], [ 0, %0 ]
    #dbg_value(i32 0, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 0, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %18 = icmp slt i32 %17, %16
  br i1 %18, label %19, label %25, !dbg !156

19:                                               ; preds = %15
  %20 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 44, !dbg !160
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !160
  %23 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %22, i32 %17, !dbg !161
    #dbg_value(ptr addrspace(271) %23, !140, !DIExpression(), !151)
  store float 1.000000e+00, ptr addrspace(271) %23, align 4, !dbg !162
  %24 = load i32, ptr @gBtlSceneCharCount, align 4
  br label %25, !dbg !163

25:                                               ; preds = %15, %19
  %26 = phi i32 [ %16, %15 ], [ %24, %19 ]
    #dbg_value(i32 1, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 1, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %27 = icmp slt i32 %17, %26
  br i1 %27, label %28, label %35, !dbg !164

28:                                               ; preds = %25
  %29 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 44, !dbg !160
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !160
  %32 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %31, i32 %17, !dbg !165
    #dbg_value(ptr addrspace(271) %32, !140, !DIExpression(), !151)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !166
  store float 1.000000e+00, ptr addrspace(271) %33, align 4, !dbg !167
  %34 = load i32, ptr @gBtlSceneCharCount, align 4
  br label %35, !dbg !163

35:                                               ; preds = %28, %25
  %36 = phi i32 [ %34, %28 ], [ %26, %25 ]
    #dbg_value(i32 2, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 2, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %37 = icmp slt i32 %17, %36
  br i1 %37, label %38, label %45, !dbg !168

38:                                               ; preds = %35
  %39 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 44, !dbg !160
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !160
  %42 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %41, i32 %17, !dbg !169
    #dbg_value(ptr addrspace(271) %42, !140, !DIExpression(), !151)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !166
  store float 1.000000e+00, ptr addrspace(271) %43, align 4, !dbg !170
  %44 = load i32, ptr @gBtlSceneCharCount, align 4
  br label %45, !dbg !163

45:                                               ; preds = %38, %35
  %46 = phi i32 [ %44, %38 ], [ %36, %35 ]
    #dbg_value(i32 3, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 3, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %47 = icmp slt i32 %17, %46
  br i1 %47, label %48, label %55, !dbg !171

48:                                               ; preds = %45
  %49 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 44, !dbg !160
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !160
  %52 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %51, i32 %17, !dbg !172
    #dbg_value(ptr addrspace(271) %52, !140, !DIExpression(), !151)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 12, !dbg !166
  store float 1.000000e+00, ptr addrspace(271) %53, align 4, !dbg !173
  %54 = load i32, ptr @gBtlSceneCharCount, align 4
  br label %55, !dbg !163

55:                                               ; preds = %48, %45
  %56 = phi i32 [ %54, %48 ], [ %46, %45 ]
    #dbg_value(i32 4, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 4, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %57 = icmp slt i32 %17, %56
  br i1 %57, label %58, label %65, !dbg !174

58:                                               ; preds = %55
  %59 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 44, !dbg !160
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !160
  %62 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %61, i32 %17, !dbg !175
    #dbg_value(ptr addrspace(271) %62, !140, !DIExpression(), !151)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !166
  store float 1.000000e+00, ptr addrspace(271) %63, align 4, !dbg !176
  %64 = load i32, ptr @gBtlSceneCharCount, align 4
  br label %65, !dbg !163

65:                                               ; preds = %58, %55
  %66 = phi i32 [ %64, %58 ], [ %56, %55 ]
    #dbg_value(i32 5, !112, !DIExpression(), !118)
    #dbg_value(i32 poison, !133, !DIExpression(), !151)
    #dbg_value(i32 5, !138, !DIExpression(), !151)
    #dbg_value(float 1.000000e+00, !139, !DIExpression(), !151)
  %67 = icmp slt i32 %17, %66
  br i1 %67, label %68, label %75, !dbg !177

68:                                               ; preds = %65
  %69 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !158
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 44, !dbg !160
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !160
  %72 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %71, i32 %17, !dbg !178
    #dbg_value(ptr addrspace(271) %72, !140, !DIExpression(), !151)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 20, !dbg !166
  store float 1.000000e+00, ptr addrspace(271) %73, align 4, !dbg !179
  %74 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !129
  br label %75, !dbg !163

75:                                               ; preds = %68, %65
  %76 = phi i32 [ %74, %68 ], [ %66, %65 ], !dbg !129
    #dbg_value(i32 6, !112, !DIExpression(), !118)
  %77 = add nuw nsw i32 %17, 1, !dbg !180
    #dbg_value(i32 poison, !111, !DIExpression(), !118)
  %78 = icmp slt i32 %77, %76, !dbg !181
  br i1 %78, label %15, label %79, !dbg !182, !llvm.loop !183

79:                                               ; preds = %75, %0
  ret void, !dbg !186
}

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local void @EftSprAnim_InitPool() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !188 dso_local ptr @BtlTaskList_Create(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local ptr @BtlTaskList_AddFirst(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_Term() local_unnamed_addr #0 !dbg !210 {
  tail call void @BtlScene_Reset(i32 noundef 0) #11, !dbg !211
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !212
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !213
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !212
  tail call void @BtlTaskList_Destroy(ptr noundef %3) #10, !dbg !214
  tail call void @EftHit_Term() #10, !dbg !215
  tail call void @EftCam_Term() #10, !dbg !216
  tail call void @EftVram_Term() #10, !dbg !217
  %4 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !218
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !227
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !227
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !228
  br i1 %7, label %13, label %8, !dbg !229

8:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %6, !222, !DIExpression(), !230)
  %9 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !231
    #dbg_value(i32 %9, !225, !DIExpression(), !230)
  %10 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !232
  tail call void @BtlPool_Free(i32 noundef %9, ptr noundef %10) #10, !dbg !233
  %11 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !234
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !235
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !236
  br label %13, !dbg !237

13:                                               ; preds = %0, %8
  tail call void @EftSprAnim_TermPool() #10, !dbg !238
  tail call void @BtlPool_Term() #10, !dbg !239
  tail call void @BtlPool_SetInitArg(i32 noundef 0) #10, !dbg !240
  %14 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !241
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !243
  br i1 %15, label %18, label %16, !dbg !244

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !245
  tail call void @Heap_Free(ptr noundef %17) #10, !dbg !247
  store ptr addrspace(271) null, ptr @gBtlScene, align 4, !dbg !248
  br label %18, !dbg !249

18:                                               ; preds = %16, %13
  ret void, !dbg !250
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_Reset(i32 noundef %0) local_unnamed_addr #0 !dbg !251 {
    #dbg_value(i32 %0, !253, !DIExpression(), !254)
  %2 = icmp ult i32 %0, 2, !dbg !255
  br i1 %2, label %3, label %4, !dbg !255

3:                                                ; preds = %1
  tail call void @Port_GroundChargeReset() #10, !dbg !257
  br label %4, !dbg !259

4:                                                ; preds = %1, %3
    #dbg_value(i32 %0, !260, !DIExpression(), !266)
  switch i32 %0, label %5 [
    i32 2, label %10
    i32 3, label %9
  ], !dbg !269

5:                                                ; preds = %4
  %6 = icmp sgt i32 %0, 4, !dbg !270
  %7 = add nsw i32 %0, -3, !dbg !271
  %8 = select i1 %6, i32 %7, i32 -1, !dbg !271
  br label %10, !dbg !272

9:                                                ; preds = %4
  br label %10, !dbg !273

10:                                               ; preds = %9, %5, %4
  %11 = phi i32 [ 0, %4 ], [ %8, %5 ], [ 1, %9 ], !dbg !275
    #dbg_value(i32 %11, !265, !DIExpression(), !266)
  %12 = load i32, ptr @gPortExtraObjs, align 4, !dbg !273
  %13 = icmp slt i32 %12, 1, !dbg !276
  br i1 %13, label %23, label %14, !dbg !277

14:                                               ; preds = %10
  %15 = tail call i32 @Port_EftCamOwner() #10, !dbg !278
  %16 = icmp slt i32 %15, 0, !dbg !279
  br i1 %16, label %23, label %17, !dbg !280

17:                                               ; preds = %14
  %18 = icmp sgt i32 %11, -1, !dbg !281
  br i1 %18, label %19, label %22, !dbg !283

19:                                               ; preds = %17
  %20 = tail call i32 @Port_EftCamOwner() #10, !dbg !284
  %21 = icmp eq i32 %20, %11, !dbg !285
  br i1 %21, label %22, label %24, !dbg !286

22:                                               ; preds = %19, %17
  tail call void @DemoCam_Stop() #10, !dbg !287
  br label %23, !dbg !288

23:                                               ; preds = %22, %10, %14
  tail call void @EftCam_Clear() #10, !dbg !289
  br label %24, !dbg !289

24:                                               ; preds = %19, %23
  %25 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !290
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 40, !dbg !293
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !294
  %28 = and i32 %27, -2, !dbg !295
  store i32 %28, ptr addrspace(271) %26, align 4, !dbg !296
  %29 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !297
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48, !dbg !298
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !299
  switch i32 %0, label %51 [
    i32 0, label %31
    i32 1, label %35
    i32 2, label %39
    i32 3, label %43
    i32 4, label %47
  ], !dbg !300

31:                                               ; preds = %24
  %32 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !301
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !303
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !301
  tail call void @BtlTaskList_Reset(ptr noundef %34, i32 noundef 0) #10, !dbg !304
  tail call void @EftHit_Clear() #10, !dbg !305
  br label %60, !dbg !306

35:                                               ; preds = %24
  %36 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !307
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !308
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !307
  tail call void @BtlTaskList_Reset(ptr noundef %38, i32 noundef 0) #10, !dbg !309
  tail call void @BtlScene_FreeLayers() #11, !dbg !310
  tail call void @BtlScene_CreateLayers(ptr poison) #11, !dbg !311
  br label %60, !dbg !312

39:                                               ; preds = %24
  %40 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !313
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !314
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !313
  tail call void @BtlTaskList_Reset(ptr noundef %42, i32 noundef 2048) #10, !dbg !315
  br label %60, !dbg !316

43:                                               ; preds = %24
  %44 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !317
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !318
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !317
  tail call void @BtlTaskList_Reset(ptr noundef %46, i32 noundef 4096) #10, !dbg !319
  br label %60, !dbg !320

47:                                               ; preds = %24
  %48 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !321
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !322
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !321
  tail call void @BtlTaskList_Reset(ptr noundef %50, i32 noundef 8192) #10, !dbg !323
  br label %60, !dbg !324

51:                                               ; preds = %24
  %52 = add i32 %0, -5, !dbg !325
  %53 = icmp ult i32 %52, 14, !dbg !325
  br i1 %53, label %54, label %60, !dbg !325

54:                                               ; preds = %51
  %55 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !327
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !329
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !327
  %58 = shl nuw nsw i32 %0, 20, !dbg !330
  %59 = add nsw i32 %58, -4194304, !dbg !330
  tail call void @BtlTaskList_Reset(ptr noundef %57, i32 noundef %59) #10, !dbg !331
  br label %60, !dbg !332

60:                                               ; preds = %51, %54, %47, %43, %39, %35, %31
  ret void, !dbg !333
}

; Function Attrs: noimplicitfloat
declare !dbg !334 dso_local void @BtlTaskList_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !335 dso_local void @EftHit_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !336 dso_local void @EftCam_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local void @EftVram_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_TermRates() local_unnamed_addr #0 !dbg !220 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !338
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !339
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !339
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !340
  br i1 %4, label %10, label %5, !dbg !341

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !222, !DIExpression(), !342)
  %6 = tail call i32 @BtlPool_GetCurrent() #10, !dbg !343
    #dbg_value(i32 %6, !225, !DIExpression(), !342)
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !344
  tail call void @BtlPool_Free(i32 noundef %6, ptr noundef %7) #10, !dbg !345
  %8 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !346
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !347
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !348
  br label %10, !dbg !349

10:                                               ; preds = %5, %0
  ret void, !dbg !350
}

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local void @EftSprAnim_TermPool() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !352 dso_local void @BtlPool_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !353 dso_local void @BtlPool_SetInitArg(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_Update() local_unnamed_addr #0 !dbg !355 {
  tail call void @Port_GroundChargeTick() #10, !dbg !356
  tail call void @EftHit_BeginFrame() #10, !dbg !358
  tail call void @EftCam_Update() #10, !dbg !359
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !360
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !367
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !367
  %4 = icmp ne i32 %3, 8, !dbg !368
    #dbg_value(i32 0, !365, !DIExpression(), !369)
  %5 = load i32, ptr @gBtlSceneCharCount, align 4
  %6 = icmp sgt i32 %5, 0
  %7 = select i1 %4, i1 %6, i1 false, !dbg !370
  br i1 %7, label %8, label %29, !dbg !370

8:                                                ; preds = %0, %23
  %9 = phi i32 [ %24, %23 ], [ 0, %0 ]
    #dbg_value(i32 %9, !365, !DIExpression(), !369)
  %10 = tail call i32 @BtlCharApi_IsFighter(i32 noundef %9) #10, !dbg !371
  %11 = icmp eq i32 %10, 0, !dbg !376
  br i1 %11, label %23, label %12, !dbg !377

12:                                               ; preds = %8
  %13 = tail call i32 @BtlCharApi_IsChanging(i32 noundef %9) #10, !dbg !378
  %14 = icmp eq i32 %13, 0, !dbg !379
  br i1 %14, label %15, label %23, !dbg !380

15:                                               ; preds = %12
  %16 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !381
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !383
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !383
  %19 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %18, i32 %9, !dbg !384
    #dbg_value(ptr addrspace(271) %19, !364, !DIExpression(), !369)
  %20 = tail call float @BtlCharApi_GetHeight(i32 noundef %9) #10, !dbg !385
  %21 = fdiv float %20, 0x4033599980000000, !dbg !386
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 24, !dbg !387
  store float %21, ptr addrspace(271) %22, align 4, !dbg !388
  br label %23, !dbg !389

23:                                               ; preds = %15, %12, %8
  %24 = add nuw nsw i32 %9, 1, !dbg !390
    #dbg_value(i32 %24, !365, !DIExpression(), !369)
  %25 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !391
  %26 = icmp slt i32 %24, %25, !dbg !392
  br i1 %26, label %8, label %27, !dbg !393, !llvm.loop !394

27:                                               ; preds = %23
  %28 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !397
  br label %29, !dbg !397

29:                                               ; preds = %27, %0
  %30 = phi ptr addrspace(271) [ %28, %27 ], [ %1, %0 ], !dbg !397
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !398
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !397
  tail call void @BtlTaskList_Update(ptr noundef %32) #10, !dbg !399
  tail call void @EftHit_ClampToStage() #10, !dbg !400
  ret void, !dbg !401
}

; Function Attrs: noimplicitfloat
declare !dbg !402 dso_local void @Port_GroundChargeTick() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !403 dso_local void @EftHit_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @EftCam_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_UpdateCharScales() local_unnamed_addr #0 !dbg !362 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !405
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !406
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !406
  %4 = icmp ne i32 %3, 8, !dbg !407
    #dbg_value(i32 0, !365, !DIExpression(), !408)
  %5 = load i32, ptr @gBtlSceneCharCount, align 4
  %6 = icmp sgt i32 %5, 0
  %7 = select i1 %4, i1 %6, i1 false, !dbg !409
  br i1 %7, label %8, label %27, !dbg !409

8:                                                ; preds = %0, %23
  %9 = phi i32 [ %24, %23 ], [ 0, %0 ]
    #dbg_value(i32 %9, !365, !DIExpression(), !408)
  %10 = tail call i32 @BtlCharApi_IsFighter(i32 noundef %9) #10, !dbg !410
  %11 = icmp eq i32 %10, 0, !dbg !411
  br i1 %11, label %23, label %12, !dbg !412

12:                                               ; preds = %8
  %13 = tail call i32 @BtlCharApi_IsChanging(i32 noundef %9) #10, !dbg !413
  %14 = icmp eq i32 %13, 0, !dbg !414
  br i1 %14, label %15, label %23, !dbg !415

15:                                               ; preds = %12
  %16 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !416
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !417
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !417
  %19 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %18, i32 %9, !dbg !418
    #dbg_value(ptr addrspace(271) %19, !364, !DIExpression(), !408)
  %20 = tail call float @BtlCharApi_GetHeight(i32 noundef %9) #10, !dbg !419
  %21 = fdiv float %20, 0x4033599980000000, !dbg !420
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 24, !dbg !421
  store float %21, ptr addrspace(271) %22, align 4, !dbg !422
  br label %23, !dbg !423

23:                                               ; preds = %8, %12, %15
  %24 = add nuw nsw i32 %9, 1, !dbg !424
    #dbg_value(i32 %24, !365, !DIExpression(), !408)
  %25 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !425
  %26 = icmp slt i32 %24, %25, !dbg !426
  br i1 %26, label %8, label %27, !dbg !427, !llvm.loop !428

27:                                               ; preds = %23, %0
  ret void, !dbg !431
}

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @BtlTaskList_Update(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !433 dso_local void @EftHit_ClampToStage() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_PostUpdate() local_unnamed_addr #0 !dbg !434 {
  tail call void @EftHit_UpdateResults() #10, !dbg !435
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !436
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !437
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !436
  tail call void @BtlTaskList_PostUpdate(ptr noundef %3) #10, !dbg !438
  %4 = tail call ptr @EftHit_GetList() #10, !dbg !439
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !470
    #dbg_value(ptr addrspace(271) %5, !442, !DIExpression(), !471)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !472
  br i1 %6, label %18, label %7, !dbg !474

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25600
    #dbg_value(i32 0, !468, !DIExpression(), !471)
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !475
  %10 = icmp sgt i32 %9, 0, !dbg !478
  br i1 %10, label %11, label %18, !dbg !479

11:                                               ; preds = %7, %11
  %12 = phi i32 [ %15, %11 ], [ 0, %7 ]
    #dbg_value(i32 %12, !468, !DIExpression(), !471)
  %13 = getelementptr inbounds nuw %struct.BtlBlastRec, ptr addrspace(271) %5, i32 %12, !dbg !480
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !482
  tail call void @EftWater_UpdateBlast(ptr noundef %14) #10, !dbg !483
  tail call void @EftBubble_OnBlastRecord(ptr noundef %14) #10, !dbg !484
  %15 = add nuw nsw i32 %12, 1, !dbg !485
    #dbg_value(i32 %15, !468, !DIExpression(), !471)
  %16 = load i32, ptr addrspace(271) %8, align 4, !dbg !475
  %17 = icmp slt i32 %15, %16, !dbg !486
  br i1 %17, label %11, label %18, !dbg !487, !llvm.loop !488

18:                                               ; preds = %11, %0, %7
  tail call void @EftHit_SpawnImpacts() #10, !dbg !491
  ret void, !dbg !492
}

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local void @EftHit_UpdateResults() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !494 dso_local void @BtlTaskList_PostUpdate(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_UpdateRecords() local_unnamed_addr #0 !dbg !440 {
  %1 = tail call ptr @EftHit_GetList() #10, !dbg !495
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !496
    #dbg_value(ptr addrspace(271) %2, !442, !DIExpression(), !497)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !498
  br i1 %3, label %15, label %4, !dbg !499

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 25600
    #dbg_value(i32 0, !468, !DIExpression(), !497)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !500
  %7 = icmp sgt i32 %6, 0, !dbg !501
  br i1 %7, label %8, label %15, !dbg !502

8:                                                ; preds = %4, %8
  %9 = phi i32 [ %12, %8 ], [ 0, %4 ]
    #dbg_value(i32 %9, !468, !DIExpression(), !497)
  %10 = getelementptr inbounds nuw %struct.BtlBlastRec, ptr addrspace(271) %2, i32 %9, !dbg !503
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !504
  tail call void @EftWater_UpdateBlast(ptr noundef %11) #10, !dbg !505
  tail call void @EftBubble_OnBlastRecord(ptr noundef %11) #10, !dbg !506
  %12 = add nuw nsw i32 %9, 1, !dbg !507
    #dbg_value(i32 %12, !468, !DIExpression(), !497)
  %13 = load i32, ptr addrspace(271) %5, align 4, !dbg !500
  %14 = icmp slt i32 %12, %13, !dbg !508
  br i1 %14, label %8, label %15, !dbg !509, !llvm.loop !510

15:                                               ; preds = %8, %4, %0
  ret void, !dbg !513
}

; Function Attrs: noimplicitfloat
declare !dbg !514 dso_local void @EftHit_SpawnImpacts() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @EftCam_Clear() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScene_ClearStageChangeRequest() local_unnamed_addr #4 !dbg !291 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !516
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !517
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !518
  %4 = and i32 %3, -2, !dbg !519
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !520
  ret void, !dbg !521
}

; Function Attrs: noimplicitfloat
declare !dbg !522 dso_local void @BtlTaskList_Reset(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !525 dso_local void @EftHit_Clear() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_FreeLayers() local_unnamed_addr #0 !dbg !526 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !527
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !529
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !529
  %4 = and i32 %3, 1, !dbg !530
  %5 = icmp eq i32 %4, 0, !dbg !531
  br i1 %5, label %15, label %6, !dbg !532

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !533
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !533
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !533
  tail call void @BtlTask_Kill(ptr noundef %9) #10, !dbg !535
  %10 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !536
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !536
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !537
  %12 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !538
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 28
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !540
  br label %15, !dbg !541

15:                                               ; preds = %6, %0
  %16 = phi i32 [ %14, %6 ], [ %3, %0 ], !dbg !540
  %17 = phi ptr addrspace(271) [ %12, %6 ], [ %1, %0 ], !dbg !538
  %18 = and i32 %16, 2, !dbg !542
  %19 = icmp eq i32 %18, 0, !dbg !543
  br i1 %19, label %29, label %20, !dbg !544

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !545
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !545
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !545
  tail call void @BtlTask_Kill(ptr noundef %23) #10, !dbg !547
  %24 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !548
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !548
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !549
  %26 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !550
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 28
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !552
  br label %29, !dbg !553

29:                                               ; preds = %20, %15
  %30 = phi i32 [ %28, %20 ], [ %16, %15 ], !dbg !552
  %31 = phi ptr addrspace(271) [ %26, %20 ], [ %17, %15 ], !dbg !550
  %32 = and i32 %30, 4, !dbg !554
  %33 = icmp eq i32 %32, 0, !dbg !555
  br i1 %33, label %43, label %34, !dbg !556

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !557
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !557
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !557
  tail call void @BtlTask_Kill(ptr noundef %37) #10, !dbg !559
  %38 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !560
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !560
  store ptr addrspace(271) null, ptr addrspace(271) %39, align 4, !dbg !561
  %40 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !562
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 28
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !564
  br label %43, !dbg !565

43:                                               ; preds = %34, %29
  %44 = phi i32 [ %42, %34 ], [ %30, %29 ], !dbg !564
  %45 = phi ptr addrspace(271) [ %40, %34 ], [ %31, %29 ], !dbg !562
  %46 = and i32 %44, 8, !dbg !566
  %47 = icmp eq i32 %46, 0, !dbg !567
  br i1 %47, label %57, label %48, !dbg !568

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 8, !dbg !569
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !571
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !571
  tail call void @BtlTask_Kill(ptr noundef %51) #10, !dbg !572
  %52 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !573
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !574
  store ptr addrspace(271) null, ptr addrspace(271) %53, align 4, !dbg !575
  %54 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !576
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 28
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !578
  br label %57, !dbg !579

57:                                               ; preds = %48, %43
  %58 = phi i32 [ %56, %48 ], [ %44, %43 ], !dbg !578
  %59 = phi ptr addrspace(271) [ %54, %48 ], [ %45, %43 ], !dbg !576
  %60 = and i32 %58, 16, !dbg !580
  %61 = icmp eq i32 %60, 0, !dbg !581
  br i1 %61, label %68, label %62, !dbg !582

62:                                               ; preds = %57
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 24, !dbg !583
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !583
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !583
  tail call void @BtlTask_Kill(ptr noundef %65) #10, !dbg !585
  %66 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !586
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 24, !dbg !586
  store ptr addrspace(271) null, ptr addrspace(271) %67, align 4, !dbg !587
  br label %68, !dbg !588

68:                                               ; preds = %62, %57
  ret void, !dbg !589
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_CreateLayers(ptr readnone captures(none) %0) local_unnamed_addr #0 !dbg !590 {
    #dbg_value(ptr poison, !592, !DIExpression(), !593)
  %2 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !594
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !596
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !596
  %5 = and i32 %4, 8, !dbg !597
  %6 = icmp eq i32 %5, 0, !dbg !598
  br i1 %6, label %18, label %7, !dbg !599

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !600
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !600
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !602
  %11 = tail call ptr @BtlTaskList_AddTail(ptr noundef %10, ptr noundef nonnull @D_002C3550, ptr noundef null) #10, !dbg !603
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !604
  %13 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !605
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !606
  store ptr addrspace(271) %12, ptr addrspace(271) %14, align 4, !dbg !607
  %15 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !608
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !610
  br label %18, !dbg !611

18:                                               ; preds = %7, %1
  %19 = phi i32 [ %17, %7 ], [ %4, %1 ], !dbg !610
  %20 = phi ptr addrspace(271) [ %15, %7 ], [ %2, %1 ], !dbg !608
  %21 = and i32 %19, 4, !dbg !612
  %22 = icmp eq i32 %21, 0, !dbg !613
  br i1 %22, label %34, label %23, !dbg !614

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !615
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !615
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !617
  %27 = tail call ptr @BtlTaskList_AddTail(ptr noundef %26, ptr noundef nonnull @D_002C36D0, ptr noundef null) #10, !dbg !618
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !619
  %29 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !620
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !620
  store ptr addrspace(271) %28, ptr addrspace(271) %30, align 4, !dbg !621
  %31 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !622
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 28
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !624
  br label %34, !dbg !625

34:                                               ; preds = %23, %18
  %35 = phi i32 [ %33, %23 ], [ %19, %18 ], !dbg !624
  %36 = phi ptr addrspace(271) [ %31, %23 ], [ %20, %18 ], !dbg !622
  %37 = and i32 %35, 2, !dbg !626
  %38 = icmp eq i32 %37, 0, !dbg !627
  br i1 %38, label %50, label %39, !dbg !628

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !629
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !629
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !631
  %43 = tail call ptr @BtlTaskList_AddTail(ptr noundef %42, ptr noundef nonnull @gEftCharRootClass, ptr noundef null) #10, !dbg !632
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !633
  %45 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !634
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !634
  store ptr addrspace(271) %44, ptr addrspace(271) %46, align 4, !dbg !635
  %47 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !636
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 28
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !638
  br label %50, !dbg !639

50:                                               ; preds = %39, %34
  %51 = phi i32 [ %49, %39 ], [ %35, %34 ], !dbg !638
  %52 = phi ptr addrspace(271) [ %47, %39 ], [ %36, %34 ], !dbg !636
  %53 = and i32 %51, 1, !dbg !640
  %54 = icmp eq i32 %53, 0, !dbg !641
  br i1 %54, label %66, label %55, !dbg !642

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !643
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !643
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !645
  %59 = tail call ptr @BtlTaskList_AddTail(ptr noundef %58, ptr noundef nonnull @gEftLayer3Class, ptr noundef null) #10, !dbg !646
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !647
  %61 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !648
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 20, !dbg !648
  store ptr addrspace(271) %60, ptr addrspace(271) %62, align 4, !dbg !649
  %63 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !650
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 28
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !652
  br label %66, !dbg !653

66:                                               ; preds = %55, %50
  %67 = phi i32 [ %65, %55 ], [ %51, %50 ], !dbg !652
  %68 = phi ptr addrspace(271) [ %63, %55 ], [ %52, %50 ], !dbg !650
  %69 = and i32 %67, 16, !dbg !654
  %70 = icmp eq i32 %69, 0, !dbg !655
  br i1 %70, label %79, label %71, !dbg !656

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !657
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !657
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !659
  %75 = tail call ptr @BtlTaskList_AddTail(ptr noundef %74, ptr noundef nonnull @D_002C35D0, ptr noundef null) #10, !dbg !660
  %76 = addrspacecast ptr %75 to ptr addrspace(271), !dbg !661
  %77 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !662
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 24, !dbg !662
  store ptr addrspace(271) %76, ptr addrspace(271) %78, align 4, !dbg !663
  br label %79, !dbg !664

79:                                               ; preds = %71, %66
  ret void, !dbg !665
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_Draw(i32 noundef %0) local_unnamed_addr #0 !dbg !666 {
    #dbg_value(i32 %0, !668, !DIExpression(), !669)
  %2 = icmp ne i32 %0, 1, !dbg !670
  %3 = zext i1 %2 to i32, !dbg !671
  %4 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !672
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !673
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !674
  %6 = icmp eq i32 %0, 0, !dbg !675
  br i1 %6, label %12, label %7, !dbg !677

7:                                                ; preds = %1
  tail call void @EftSurf_BuildPalettes() #10, !dbg !678
  %8 = tail call i32 @BtlStage_IsReady() #10, !dbg !680
  %9 = icmp eq i32 %8, 0, !dbg !682
  br i1 %9, label %11, label %10, !dbg !683

10:                                               ; preds = %7
  tail call void @Port_GroundChargePrepare() #10, !dbg !684
  tail call void @EftVram_UploadAll() #10, !dbg !687
  br label %11, !dbg !688

11:                                               ; preds = %10, %7
  tail call void @EftVram_Reset() #10, !dbg !689
  br label %12, !dbg !690

12:                                               ; preds = %11, %1
  tail call void @EftGfx_UpdateClipPlanes() #10, !dbg !691
  %13 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !692
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !693
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !692
  tail call void @BtlTaskList_Draw(ptr noundef %15) #10, !dbg !694
  tail call void @Port_GroundChargeDraw() #10, !dbg !695
  ret void, !dbg !697
}

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local void @EftSurf_BuildPalettes() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !700 dso_local void @Port_GroundChargePrepare() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !701 dso_local void @EftVram_UploadAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @EftVram_Reset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local void @EftGfx_UpdateClipPlanes() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !704 dso_local void @BtlTaskList_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @Port_GroundChargeDraw() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlScene_GetCommonEntry(i32 noundef %0) local_unnamed_addr #5 !dbg !706 {
    #dbg_value(i32 %0, !711, !DIExpression(), !713)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !714
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !714
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !715
    #dbg_value(ptr addrspace(271) %4, !712, !DIExpression(), !713)
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !716
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !716
  %7 = and i32 %6, -4, !dbg !717
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !718
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !719
  ret ptr %9, !dbg !720
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @BtlScene_GetPackEntry(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !721 {
    #dbg_value(ptr %0, !725, !DIExpression(), !727)
    #dbg_value(i32 %1, !726, !DIExpression(), !727)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !728
  %4 = sext i32 %1 to i64, !dbg !729
  %5 = getelementptr inbounds i32, ptr %0, i64 %4, !dbg !729
  %6 = load i32, ptr %5, align 4, !dbg !729
  %7 = and i32 %6, -4, !dbg !730
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %7, !dbg !731
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !732
  ret ptr %9, !dbg !733
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlScene_GetPackEntrySize(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !734 {
    #dbg_value(ptr %0, !738, !DIExpression(), !740)
    #dbg_value(i32 %1, !739, !DIExpression(), !740)
  %3 = sext i32 %1 to i64, !dbg !741
  %4 = getelementptr i32, ptr %0, i64 %3, !dbg !741
  %5 = getelementptr i8, ptr %4, i64 4, !dbg !741
  %6 = load i32, ptr %5, align 4, !dbg !741
  %7 = load i32, ptr %4, align 4, !dbg !742
  %8 = sub nsw i32 %6, %7, !dbg !743
  ret i32 %8, !dbg !744
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_TestCharPackBit(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !745 {
    #dbg_value(i32 %0, !749, !DIExpression(), !754)
    #dbg_value(i32 %1, !750, !DIExpression(), !754)
    #dbg_value(i32 %0, !755, !DIExpression(), !764)
    #dbg_value(i32 1, !760, !DIExpression(), !764)
  %3 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %0) #10, !dbg !766
    #dbg_value(i32 %3, !761, !DIExpression(), !767)
  %4 = icmp slt i32 %3, 0, !dbg !768
  %5 = select i1 %4, i32 %0, i32 %3, !dbg !768
    #dbg_value(i32 %5, !755, !DIExpression(), !764)
  %6 = tail call ptr @BtlCharApi_GetPlayerObjUnk58(i32 noundef %5) #10, !dbg !770
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !771
    #dbg_value(ptr addrspace(271) %7, !763, !DIExpression(), !764)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !772
  br i1 %8, label %15, label %9, !dbg !774

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !775
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !775
  %12 = and i32 %11, -4, !dbg !777
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %12, !dbg !778
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !779
  br label %15, !dbg !780

15:                                               ; preds = %2, %9
  %16 = phi ptr addrspace(271) [ null, %2 ], [ %13, %9 ], !dbg !781
  %17 = phi ptr [ %6, %2 ], [ %14, %9 ], !dbg !764
    #dbg_value(ptr addrspace(271) poison, !751, !DIExpression(), !754)
  %18 = add nsw i32 %1, -1, !dbg !783
    #dbg_value(!DIArgList(i32 1, i32 %18), !752, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !754)
    #dbg_value(ptr %17, !725, !DIExpression(), !784)
    #dbg_value(i32 1, !726, !DIExpression(), !784)
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !785
  %20 = load i32, ptr %19, align 4, !dbg !785
  %21 = and i32 %20, -4, !dbg !786
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %21, !dbg !787
    #dbg_value(ptr addrspace(271) %22, !753, !DIExpression(), !754)
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !788
  %24 = lshr i32 %23, %18, !dbg !789
  %25 = and i32 %24, 1, !dbg !789
  ret i32 %25, !dbg !790
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlScene_GetCharPackEntry(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !756 {
    #dbg_value(i32 %0, !755, !DIExpression(), !791)
    #dbg_value(i32 %1, !760, !DIExpression(), !791)
  %3 = tail call i32 @Port_StoryTechniqueDonor(i32 noundef %0) #10, !dbg !792
    #dbg_value(i32 %3, !761, !DIExpression(), !793)
  %4 = icmp sgt i32 %3, -1, !dbg !794
  %5 = add i32 %1, -1, !dbg !795
  %6 = icmp ult i32 %5, 11, !dbg !795
  %7 = and i1 %6, %4, !dbg !795
  %8 = select i1 %7, i32 %3, i32 %0, !dbg !795
    #dbg_value(i32 %8, !755, !DIExpression(), !791)
  %9 = tail call ptr @BtlCharApi_GetPlayerObjUnk58(i32 noundef %8) #10, !dbg !796
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !797
    #dbg_value(ptr addrspace(271) %10, !763, !DIExpression(), !791)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !798
  br i1 %11, label %18, label %12, !dbg !799

12:                                               ; preds = %2
  %13 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %1, !dbg !800
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !800
  %15 = and i32 %14, -4, !dbg !801
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %15, !dbg !802
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !803
  br label %18, !dbg !804

18:                                               ; preds = %2, %12
  %19 = phi ptr [ %17, %12 ], [ %9, %2 ], !dbg !791
  ret ptr %19, !dbg !805
}

; Function Attrs: noimplicitfloat
declare !dbg !806 dso_local i32 @Port_StoryTechniqueDonor(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !809 dso_local ptr @BtlCharApi_GetPlayerObjUnk58(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlScene_GetStageData() local_unnamed_addr #5 !dbg !810 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !811
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !812
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !813
  ret i32 %3, !dbg !814
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsTimeStopped() local_unnamed_addr #0 !dbg !815 {
    #dbg_value(i32 1, !817, !DIExpression(), !819)
    #dbg_value(i32 0, !818, !DIExpression(), !819)
  %1 = tail call ptr @Battle_GetWork() #10, !dbg !820
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !822
  %3 = load i64, ptr %2, align 8, !dbg !822
  %4 = and i64 %3, 256, !dbg !823
  %5 = icmp ne i64 %4, 0, !dbg !824
    #dbg_value(i32 poison, !818, !DIExpression(), !819)
  %6 = tail call i32 @BtlStage_IsReady() #10, !dbg !825
  %7 = icmp eq i32 %6, 0, !dbg !827
  %8 = or i1 %7, %5, !dbg !828
  %9 = zext i1 %8 to i32, !dbg !828
    #dbg_value(i32 %9, !817, !DIExpression(), !819)
  ret i32 %9, !dbg !829
}

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsCharStopped(i32 noundef %0) local_unnamed_addr #0 !dbg !993 {
    #dbg_value(i32 %0, !995, !DIExpression(), !998)
    #dbg_value(i32 1, !996, !DIExpression(), !998)
  %2 = tail call i32 @BtlCharApi_IsFrozen(i32 noundef %0) #10, !dbg !999
  %3 = icmp ne i32 %2, 0, !dbg !1000
    #dbg_value(i1 %3, !997, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !998)
  %4 = tail call ptr @Battle_GetWork() #10, !dbg !1001
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !1003
  %6 = load i64, ptr %5, align 8, !dbg !1003
  %7 = and i64 %6, 256, !dbg !1004
  %8 = icmp ne i64 %7, 0, !dbg !1005
  %9 = select i1 %8, i1 true, i1 %3, !dbg !1006
  %10 = zext i1 %9 to i32, !dbg !1006
    #dbg_value(i32 %10, !997, !DIExpression(), !998)
  ret i32 %10, !dbg !1007
}

; Function Attrs: noimplicitfloat
declare !dbg !1008 dso_local i32 @BtlCharApi_IsFrozen(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsAnyCharStopped() local_unnamed_addr #0 !dbg !1009 {
  %1 = tail call i32 @BtlCharApi_AnyFrozen() #10, !dbg !1012
    #dbg_value(i32 %1, !1011, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1013)
  %2 = tail call i32 @BtlChar_GetCount() #10, !dbg !1014
  %3 = icmp sgt i32 %2, 2, !dbg !1017
  br i1 %3, label %4, label %14, !dbg !1018

4:                                                ; preds = %0
  %5 = tail call i32 @Port_WatchedStopped() #10, !dbg !1019
  %6 = icmp eq i32 %5, 0, !dbg !1021
  br i1 %6, label %7, label %29, !dbg !1022

7:                                                ; preds = %4
  %8 = tail call ptr @Battle_GetWork() #10, !dbg !1023
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6640, !dbg !1024
  %10 = load i64, ptr %9, align 8, !dbg !1024
  %11 = trunc i64 %10 to i32, !dbg !1025
  %12 = lshr i32 %11, 8, !dbg !1025
  %13 = and i32 %12, 1, !dbg !1025
  br label %29, !dbg !1026

14:                                               ; preds = %0
    #dbg_value(i32 %1, !1011, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1013)
    #dbg_value(i32 %1, !1011, !DIExpression(DW_OP_lit0, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1013)
  %15 = tail call ptr @Battle_GetWork() #10, !dbg !1027
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 6640, !dbg !1029
  %17 = load i64, ptr %16, align 8, !dbg !1029
    #dbg_value(i32 poison, !1011, !DIExpression(), !1013)
  %18 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef 0) #10, !dbg !1030
  %19 = icmp eq i32 %18, 0, !dbg !1032
  br i1 %19, label %20, label %29, !dbg !1033

20:                                               ; preds = %14
  %21 = and i64 %17, 256, !dbg !1034
  %22 = icmp ne i64 %21, 0, !dbg !1035
  %23 = icmp ne i32 %1, 0, !dbg !1036
    #dbg_value(i1 %23, !1011, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1013)
    #dbg_value(i1 poison, !1011, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1013)
  %24 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef 1) #10, !dbg !1037
  %25 = icmp ne i32 %24, 0, !dbg !1039
  %26 = select i1 %25, i1 true, i1 %22, !dbg !1040
  %27 = select i1 %26, i1 true, i1 %23, !dbg !1040
  %28 = zext i1 %27 to i32, !dbg !1040
  br label %29, !dbg !1040

29:                                               ; preds = %20, %14, %4, %7
  %30 = phi i32 [ %13, %7 ], [ 1, %4 ], [ %28, %20 ], [ 1, %14 ], !dbg !1013
  ret i32 %30, !dbg !1041
}

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local i32 @BtlCharApi_AnyFrozen() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local i32 @Port_WatchedStopped() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1045 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlScene_GetCharCount() local_unnamed_addr #7 !dbg !1046 {
  %1 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !1047
  ret i32 %1, !dbg !1048
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlScene_IsSecondView() local_unnamed_addr #5 !dbg !1049 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1050
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !1051
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1052
  ret i32 %3, !dbg !1053
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlScene_IsCharInView(i32 noundef %0) local_unnamed_addr #0 !dbg !1054 {
    #dbg_value(i32 %0, !1056, !DIExpression(), !1057)
  %2 = tail call i32 @Battle_IsSplitScreen() #10, !dbg !1058
  %3 = icmp eq i32 %2, 0, !dbg !1060
  br i1 %3, label %32, label %4, !dbg !1061

4:                                                ; preds = %1
  %5 = tail call i32 @Battle_IsSplitScreen() #10, !dbg !1062
  %6 = icmp eq i32 %5, 0, !dbg !1068
  br i1 %6, label %12, label %7, !dbg !1069

7:                                                ; preds = %4
  %8 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1070
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !1071
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1072
  %11 = icmp eq i32 %10, 0, !dbg !1073
  br i1 %11, label %27, label %12, !dbg !1074

12:                                               ; preds = %4, %7
  %13 = tail call i32 @EftCam_IsActive() #10, !dbg !1075
  %14 = icmp eq i32 %13, 0, !dbg !1078
  br i1 %14, label %15, label %34, !dbg !1079

15:                                               ; preds = %12
  %16 = tail call i32 @Port_NetView() #10, !dbg !1080
  %17 = icmp sgt i32 %16, -1, !dbg !1082
  br i1 %17, label %18, label %25, !dbg !1083

18:                                               ; preds = %15
  %19 = tail call i32 @BtlCam_GetPriorityView() #10, !dbg !1084
  %20 = icmp slt i32 %19, 0, !dbg !1085
  br i1 %20, label %21, label %25, !dbg !1086

21:                                               ; preds = %18
  %22 = tail call i32 @Port_NetView() #10, !dbg !1087
  %23 = icmp eq i32 %0, %22, !dbg !1089
  %24 = zext i1 %23 to i32, !dbg !1090
  br label %34, !dbg !1091

25:                                               ; preds = %18, %15
  %26 = tail call i32 @BtlCharApi_IsCamShown(i32 noundef %0) #10, !dbg !1092
  br label %34, !dbg !1093

27:                                               ; preds = %7
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !1094
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1096
  %30 = icmp eq i32 %29, %0, !dbg !1097
  %31 = zext i1 %30 to i32, !dbg !1098
  br label %34, !dbg !1099

32:                                               ; preds = %1
  %33 = tail call i32 @BtlCharApi_IsCamShown(i32 noundef %0) #10, !dbg !1100
  br label %34, !dbg !1101

34:                                               ; preds = %12, %32, %27, %25, %21
  %35 = phi i32 [ %33, %32 ], [ %24, %21 ], [ %26, %25 ], [ %31, %27 ], [ 1, %12 ], !dbg !1057
  ret i32 %35, !dbg !1102
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlScene_IsSingleView() local_unnamed_addr #0 !dbg !1064 {
  %1 = tail call i32 @Battle_IsSplitScreen() #10, !dbg !1103
  %2 = icmp eq i32 %1, 0, !dbg !1104
  br i1 %2, label %7, label %3, !dbg !1105

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1106
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1107
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1108
  br label %7, !dbg !1109

7:                                                ; preds = %0, %3
  %8 = phi i32 [ %6, %3 ], [ 1, %0 ], !dbg !1110
  ret i32 %8, !dbg !1111
}

; Function Attrs: noimplicitfloat
declare !dbg !1112 dso_local i32 @EftCam_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1113 dso_local i32 @Port_NetView() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1116 dso_local i32 @BtlCam_GetPriorityView() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1117 dso_local i32 @BtlCharApi_IsCamShown(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsStageFlagOn() local_unnamed_addr #0 !dbg !1118 {
  %1 = tail call i32 @Battle_GetStage() #10, !dbg !1121
  switch i32 %1, label %2 [
    i32 3, label %11
    i32 15, label %11
    i32 16, label %11
    i32 24, label %11
    i32 26, label %11
    i32 30, label %11
    i32 32, label %11
  ], !dbg !1122

2:                                                ; preds = %0
  %3 = tail call ptr @StgTint_GetWork() #10, !dbg !1123
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1125
    #dbg_value(ptr addrspace(271) %4, !1120, !DIExpression(), !1126)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1127
  br i1 %5, label %11, label %6, !dbg !1129

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1130
  %8 = load i8, ptr addrspace(271) %7, align 1, !dbg !1130
  %9 = icmp ne i8 %8, 0, !dbg !1132
  %10 = zext i1 %9 to i32, !dbg !1133
  br label %11, !dbg !1134

11:                                               ; preds = %2, %0, %0, %0, %0, %0, %0, %0, %6
  %12 = phi i32 [ %10, %6 ], [ 1, %0 ], [ 1, %0 ], [ 1, %0 ], [ 1, %0 ], [ 1, %0 ], [ 1, %0 ], [ 1, %0 ], [ 0, %2 ], !dbg !1135
  ret i32 %12, !dbg !1136
}

; Function Attrs: noimplicitfloat
declare !dbg !1137 dso_local i32 @Battle_GetStage() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1139 dso_local ptr @StgTint_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_GetStageFlag() local_unnamed_addr #0 !dbg !1143 {
  %1 = tail call ptr @StgTint_GetWork() #10, !dbg !1146
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1147
    #dbg_value(ptr addrspace(271) %2, !1145, !DIExpression(), !1148)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1149
  br i1 %3, label %9, label %4, !dbg !1151

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1152
  %6 = load i8, ptr addrspace(271) %5, align 1, !dbg !1152
  %7 = icmp ne i8 %6, 0, !dbg !1154
  %8 = zext i1 %7 to i32, !dbg !1155
  br label %9, !dbg !1156

9:                                                ; preds = %0, %4
  %10 = phi i32 [ %8, %4 ], [ 0, %0 ], !dbg !1148
  ret i32 %10, !dbg !1157
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_FreeLayer0() local_unnamed_addr #0 !dbg !1158 {
  tail call void @BtlPool_SetCurrent(i32 noundef 2) #10, !dbg !1159
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1160
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1161
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1160
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1160
  tail call void @BtlTask_Kill(ptr noundef %4) #10, !dbg !1162
  %5 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1163
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1164
  store ptr addrspace(271) null, ptr addrspace(271) %6, align 4, !dbg !1165
  tail call void @BtlPool_Reset(i32 noundef 2) #10, !dbg !1166
  ret void, !dbg !1167
}

; Function Attrs: noimplicitfloat
declare !dbg !1168 dso_local void @BtlPool_SetCurrent(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1169 dso_local void @BtlTask_Kill(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1170 dso_local void @BtlPool_Reset(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_CreateLayer0() local_unnamed_addr #0 !dbg !1171 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1172
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1174
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1172
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1175
  br i1 %4, label %5, label %13, !dbg !1176

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1177
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1177
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1179
  %9 = tail call ptr @BtlTaskList_AddHead(ptr noundef %8, ptr noundef nonnull @D_002C3550, ptr noundef null) #10, !dbg !1180
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1181
  %11 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1182
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1183
  store ptr addrspace(271) %10, ptr addrspace(271) %12, align 4, !dbg !1184
  br label %13, !dbg !1185

13:                                               ; preds = %5, %0
  ret void, !dbg !1186
}

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local ptr @BtlTaskList_AddHead(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlScene_GetGroup() local_unnamed_addr #5 !dbg !1188 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1191
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1192
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1193
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1194
  ret ptr %4, !dbg !1195
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_FreeCharLayer2(i32 noundef %0) local_unnamed_addr #0 !dbg !1196 {
    #dbg_value(i32 %0, !1198, !DIExpression(), !1199)
  tail call void @EftChar_Kill(i32 noundef %0) #10, !dbg !1200
  ret void, !dbg !1201
}

; Function Attrs: noimplicitfloat
declare !dbg !1202 dso_local void @EftChar_Kill(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_CreateCharLayer2(i32 noundef %0) local_unnamed_addr #0 !dbg !1203 {
    #dbg_value(i32 %0, !1205, !DIExpression(), !1206)
  tail call void @EftChar_Create(i32 noundef %0) #10, !dbg !1207
  ret void, !dbg !1208
}

; Function Attrs: noimplicitfloat
declare !dbg !1209 dso_local void @EftChar_Create(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_FreeChar(i32 noundef %0) local_unnamed_addr #0 !dbg !1210 {
    #dbg_value(i32 %0, !1212, !DIExpression(), !1213)
    #dbg_value(i32 %0, !1198, !DIExpression(), !1214)
  tail call void @EftChar_Kill(i32 noundef %0) #10, !dbg !1216
  tail call void @EftShot_DestroyChar(i32 noundef %0) #10, !dbg !1217
  ret void, !dbg !1218
}

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local void @EftShot_DestroyChar(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_CreateChar(i32 noundef %0) local_unnamed_addr #0 !dbg !1220 {
    #dbg_value(i32 %0, !1222, !DIExpression(), !1223)
  tail call void @EftShot_CreateChar(i32 noundef %0) #10, !dbg !1224
    #dbg_value(i32 %0, !1205, !DIExpression(), !1225)
  tail call void @EftChar_Create(i32 noundef %0) #10, !dbg !1227
  ret void, !dbg !1228
}

; Function Attrs: noimplicitfloat
declare !dbg !1229 dso_local void @EftShot_CreateChar(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsEffectStopped(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1230 {
    #dbg_value(i32 %0, !1232, !DIExpression(), !1235)
    #dbg_value(i32 %1, !1233, !DIExpression(), !1235)
    #dbg_value(i32 0, !1234, !DIExpression(), !1235)
  switch i32 %1, label %48 [
    i32 0, label %3
    i32 1, label %5
    i32 3, label %15
    i32 6, label %25
    i32 4, label %35
  ], !dbg !1236

3:                                                ; preds = %2
  %4 = tail call i32 @BtlScene_IsAnyCharStopped() #11, !dbg !1237
  br label %58, !dbg !1240

5:                                                ; preds = %2
    #dbg_value(i32 %0, !995, !DIExpression(), !1241)
    #dbg_value(i32 1, !996, !DIExpression(), !1241)
  %6 = tail call i32 @BtlCharApi_IsFrozen(i32 noundef %0) #10, !dbg !1244
  %7 = icmp ne i32 %6, 0, !dbg !1245
    #dbg_value(i1 %7, !997, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1241)
  %8 = tail call ptr @Battle_GetWork() #10, !dbg !1246
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6640, !dbg !1247
  %10 = load i64, ptr %9, align 8, !dbg !1247
  %11 = and i64 %10, 256, !dbg !1248
  %12 = icmp ne i64 %11, 0, !dbg !1249
  %13 = select i1 %12, i1 true, i1 %7, !dbg !1250
    #dbg_value(i1 %13, !997, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1241)
  %14 = zext i1 %13 to i32, !dbg !1250
  br label %58, !dbg !1250

15:                                               ; preds = %2
    #dbg_value(i32 1, !817, !DIExpression(), !1251)
    #dbg_value(i32 0, !818, !DIExpression(), !1251)
  %16 = tail call ptr @Battle_GetWork() #10, !dbg !1254
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 6640, !dbg !1255
  %18 = load i64, ptr %17, align 8, !dbg !1255
  %19 = and i64 %18, 256, !dbg !1256
  %20 = icmp ne i64 %19, 0, !dbg !1257
    #dbg_value(i32 poison, !818, !DIExpression(), !1251)
  %21 = tail call i32 @BtlStage_IsReady() #10, !dbg !1258
  %22 = icmp eq i32 %21, 0, !dbg !1259
  %23 = or i1 %22, %20, !dbg !1260
    #dbg_value(i1 %23, !817, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1251)
  %24 = zext i1 %23 to i32, !dbg !1260
  br label %58, !dbg !1260

25:                                               ; preds = %2
    #dbg_value(i32 1, !817, !DIExpression(), !1261)
    #dbg_value(i32 0, !818, !DIExpression(), !1261)
  %26 = tail call ptr @Battle_GetWork() #10, !dbg !1264
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 6640, !dbg !1265
  %28 = load i64, ptr %27, align 8, !dbg !1265
  %29 = and i64 %28, 256, !dbg !1266
  %30 = icmp ne i64 %29, 0, !dbg !1267
    #dbg_value(i32 poison, !818, !DIExpression(), !1261)
  %31 = tail call i32 @BtlStage_IsReady() #10, !dbg !1268
  %32 = icmp eq i32 %31, 0, !dbg !1269
  %33 = or i1 %32, %30, !dbg !1270
    #dbg_value(i1 %33, !817, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1261)
  %34 = zext i1 %33 to i32, !dbg !1270
  br label %58, !dbg !1270

35:                                               ; preds = %2
    #dbg_value(i32 1, !817, !DIExpression(), !1271)
    #dbg_value(i32 0, !818, !DIExpression(), !1271)
  %36 = tail call ptr @Battle_GetWork() #10, !dbg !1274
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 6640, !dbg !1275
  %38 = load i64, ptr %37, align 8, !dbg !1275
  %39 = and i64 %38, 256, !dbg !1276
  %40 = icmp eq i64 %39, 0, !dbg !1277
    #dbg_value(i32 poison, !818, !DIExpression(), !1271)
  %41 = tail call i32 @BtlStage_IsReady() #10, !dbg !1278
  %42 = icmp ne i32 %41, 0, !dbg !1279
  %43 = and i1 %42, %40, !dbg !1280
    #dbg_value(i1 %43, !817, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1271)
  br i1 %43, label %44, label %58, !dbg !1281

44:                                               ; preds = %35
  %45 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %0) #10, !dbg !1282
  %46 = icmp ne i32 %45, 0, !dbg !1284
  %47 = zext i1 %46 to i32, !dbg !1285
  br label %58, !dbg !1285

48:                                               ; preds = %2
    #dbg_value(i32 1, !817, !DIExpression(), !1286)
    #dbg_value(i32 0, !818, !DIExpression(), !1286)
  %49 = tail call ptr @Battle_GetWork() #10, !dbg !1288
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 6640, !dbg !1289
  %51 = load i64, ptr %50, align 8, !dbg !1289
  %52 = and i64 %51, 256, !dbg !1290
  %53 = icmp ne i64 %52, 0, !dbg !1291
    #dbg_value(i32 poison, !818, !DIExpression(), !1286)
  %54 = tail call i32 @BtlStage_IsReady() #10, !dbg !1292
  %55 = icmp eq i32 %54, 0, !dbg !1293
  %56 = or i1 %55, %53, !dbg !1294
  %57 = zext i1 %56 to i32, !dbg !1294
    #dbg_value(i32 %57, !817, !DIExpression(), !1286)
    #dbg_value(i32 %57, !1234, !DIExpression(), !1235)
  br label %58, !dbg !1295

58:                                               ; preds = %44, %25, %15, %5, %3, %35, %48
  %59 = phi i32 [ %57, %48 ], [ %24, %15 ], [ %47, %44 ], [ %4, %3 ], [ 1, %35 ], [ %14, %5 ], [ %34, %25 ], !dbg !1235
    #dbg_value(i32 %59, !1234, !DIExpression(), !1235)
  ret i32 %59, !dbg !1296
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlScene_IsEffectHidden(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1297 {
    #dbg_value(i32 %0, !1299, !DIExpression(), !1302)
    #dbg_value(i32 %1, !1300, !DIExpression(), !1302)
    #dbg_value(i32 0, !1301, !DIExpression(), !1302)
  %3 = icmp eq i32 %1, 0, !dbg !1303
  br i1 %3, label %4, label %7, !dbg !1306

4:                                                ; preds = %2
  %5 = tail call i32 @Port_StoryChargeHandActive(i32 noundef %0) #10, !dbg !1307
  %6 = icmp eq i32 %5, 0, !dbg !1308
  br i1 %6, label %7, label %59, !dbg !1309

7:                                                ; preds = %4, %2
  %8 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %0) #10, !dbg !1310
  %9 = icmp eq i32 %8, 0, !dbg !1312
  br i1 %9, label %26, label %10, !dbg !1313

10:                                               ; preds = %7
  switch i32 %1, label %19 [
    i32 0, label %11
    i32 1, label %15
    i32 3, label %26
    i32 6, label %26
  ], !dbg !1314

11:                                               ; preds = %10
  %12 = tail call i32 @BtlCharApi_AnyFrozen() #10, !dbg !1316
  %13 = icmp ne i32 %12, 0, !dbg !1319
  %14 = zext i1 %13 to i32, !dbg !1320
  br label %36, !dbg !1320

15:                                               ; preds = %10
  %16 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %0) #10, !dbg !1321
  %17 = icmp eq i32 %16, 0, !dbg !1323
  %18 = zext i1 %17 to i32, !dbg !1324
  br label %36, !dbg !1324

19:                                               ; preds = %10
  %20 = tail call i32 @BtlCharApi_IsFrozen(i32 noundef %0) #10, !dbg !1325
  %21 = icmp ne i32 %20, 0, !dbg !1327
    #dbg_value(i1 %21, !1301, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1302)
  %22 = tail call i32 @BtlStage_IsReady() #10, !dbg !1328
  %23 = icmp eq i32 %22, 0, !dbg !1330
  %24 = select i1 %23, i1 true, i1 %21, !dbg !1331
  %25 = zext i1 %24 to i32, !dbg !1331
  br label %26, !dbg !1331

26:                                               ; preds = %19, %10, %10, %7
  %27 = phi i32 [ %25, %19 ], [ 1, %10 ], [ 0, %7 ], [ 1, %10 ], !dbg !1302
    #dbg_value(i32 %27, !1301, !DIExpression(), !1302)
  %28 = icmp eq i32 %1, 4, !dbg !1332
  br i1 %28, label %29, label %36, !dbg !1334

29:                                               ; preds = %26
  %30 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %0) #10, !dbg !1335
  %31 = icmp eq i32 %30, 0, !dbg !1338
  br i1 %31, label %32, label %36, !dbg !1339

32:                                               ; preds = %29
  %33 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %0) #10, !dbg !1340
  %34 = icmp eq i32 %33, 0, !dbg !1342
  %35 = select i1 %34, i32 %27, i32 1, !dbg !1343
  br label %36, !dbg !1343

36:                                               ; preds = %11, %15, %32, %29, %26
  %37 = phi i32 [ %27, %26 ], [ 1, %29 ], [ %35, %32 ], [ %14, %11 ], [ %18, %15 ], !dbg !1302
    #dbg_value(i32 %37, !1301, !DIExpression(), !1302)
  %38 = tail call i32 @BtlCharApi_IsChanging(i32 noundef %0) #10, !dbg !1344
  %39 = icmp eq i32 %38, 0, !dbg !1346
  %40 = add i32 %1, -5
  %41 = icmp ult i32 %40, 2
  %42 = or i1 %41, %39, !dbg !1347
  %43 = select i1 %42, i32 %37, i32 1, !dbg !1347
    #dbg_value(i32 %43, !1301, !DIExpression(), !1302)
  br i1 %3, label %44, label %59, !dbg !1348

44:                                               ; preds = %36
  %45 = tail call i32 @BtlCharApi_AnyCamPriority() #10, !dbg !1350
  %46 = icmp eq i32 %45, 0, !dbg !1353
  br i1 %46, label %47, label %59, !dbg !1354

47:                                               ; preds = %44
  %48 = tail call i32 @BtlChar_GetCount() #10, !dbg !1355
  %49 = icmp sgt i32 %48, 2, !dbg !1357
  br i1 %49, label %50, label %52, !dbg !1358

50:                                               ; preds = %47
  %51 = tail call i32 @Port_WatchedStopped() #10, !dbg !1359
    #dbg_value(i32 %51, !1301, !DIExpression(), !1302)
  br label %59, !dbg !1361

52:                                               ; preds = %47
  %53 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef 0) #10, !dbg !1362
  %54 = icmp eq i32 %53, 0, !dbg !1364
  br i1 %54, label %55, label %59, !dbg !1365

55:                                               ; preds = %52
  %56 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef 1) #10, !dbg !1366
  %57 = icmp eq i32 %56, 0, !dbg !1368
  %58 = select i1 %57, i32 %43, i32 1, !dbg !1369
  br label %59, !dbg !1369

59:                                               ; preds = %55, %36, %50, %44, %52, %4
  %60 = phi i32 [ 0, %4 ], [ %43, %36 ], [ %51, %50 ], [ 1, %44 ], [ 1, %52 ], [ %58, %55 ], !dbg !1302
  ret i32 %60, !dbg !1370
}

; Function Attrs: noimplicitfloat
declare !dbg !1371 dso_local i32 @Port_StoryChargeHandActive(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1373 dso_local i32 @BtlCharApi_IsChanging(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1374 dso_local i32 @BtlCharApi_AnyCamPriority() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScene_RequestStageChange() local_unnamed_addr #4 !dbg !1375 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1376
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1377
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1378
  %4 = or i32 %3, 1, !dbg !1379
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !1380
  ret void, !dbg !1381
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlScene_IsStageChangeRequested() local_unnamed_addr #5 !dbg !1382 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1383
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1385
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1385
  %4 = and i32 %3, 1, !dbg !1386
  ret i32 %4, !dbg !1387
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_CheckStageChange() local_unnamed_addr #0 !dbg !1388 {
    #dbg_value(i32 0, !1390, !DIExpression(), !1399)
    #dbg_value(i32 -1, !1391, !DIExpression(), !1399)
    #dbg_value(i32 0, !1392, !DIExpression(), !1399)
  %1 = tail call ptr @EftHit_GetList() #10, !dbg !1400
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1401
    #dbg_value(ptr addrspace(271) %2, !1393, !DIExpression(), !1399)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1402
  br i1 %3, label %91, label %4, !dbg !1404

4:                                                ; preds = %0
  %5 = tail call i32 @Battle_GetMode() #10, !dbg !1405
    #dbg_value(i32 %5, !1398, !DIExpression(), !1399)
  %6 = and i32 %5, -4, !dbg !1406
  %7 = icmp eq i32 %6, 4, !dbg !1406
  br i1 %7, label %91, label %8, !dbg !1406

8:                                                ; preds = %4
  %9 = tail call i32 @Battle_IsTimeLimitOff() #10, !dbg !1408
  %10 = icmp eq i32 %9, 0, !dbg !1410
  br i1 %10, label %11, label %14, !dbg !1411

11:                                               ; preds = %8
  %12 = tail call i32 @Battle_GetTimeLimit() #10, !dbg !1412
  %13 = icmp slt i32 %12, 10, !dbg !1413
  br i1 %13, label %91, label %14, !dbg !1414

14:                                               ; preds = %11, %8
  %15 = tail call i32 @BtlGame_IsFighting() #10, !dbg !1415
  %16 = icmp eq i32 %15, 0, !dbg !1417
  br i1 %16, label %91, label %17, !dbg !1418

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 25600
    #dbg_value(i32 0, !1390, !DIExpression(), !1399)
    #dbg_value(i32 -1, !1391, !DIExpression(), !1399)
    #dbg_value(i32 0, !1396, !DIExpression(), !1399)
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1419
  %20 = icmp sgt i32 %19, 0, !dbg !1421
  br i1 %20, label %21, label %76, !dbg !1422

21:                                               ; preds = %17, %71
  %22 = phi i32 [ %73, %71 ], [ 0, %17 ]
    #dbg_value(i32 %22, !1396, !DIExpression(), !1399)
  %23 = getelementptr inbounds nuw %struct.BtlBlastRec, ptr addrspace(271) %2, i32 %22, !dbg !1423
    #dbg_value(ptr addrspace(271) %23, !1394, !DIExpression(), !1399)
    #dbg_value(i32 0, !1390, !DIExpression(), !1399)
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1425
  %25 = tail call i32 @BtlCharApi_GetOpponentObjId(i32 noundef %24) #10, !dbg !1426
    #dbg_value(i32 %25, !1391, !DIExpression(), !1399)
  %26 = tail call i32 @EftHit_GetTaskFlags(i32 noundef %22) #10, !dbg !1427
    #dbg_value(i32 %26, !1397, !DIExpression(), !1399)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !1428
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1428
  %29 = icmp eq i32 %28, 0, !dbg !1430
  br i1 %29, label %71, label %30, !dbg !1431

30:                                               ; preds = %21
  %31 = tail call i32 @Battle_GetRuleUnk10() #10, !dbg !1432
  %32 = icmp eq i32 %31, 0, !dbg !1435
  br i1 %32, label %41, label %33, !dbg !1436

33:                                               ; preds = %30
  %34 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1437
  %35 = tail call i32 @EftHit_HasDefFlag200000(ptr noundef %34) #10, !dbg !1438
  %36 = icmp eq i32 %35, 0, !dbg !1439
  br i1 %36, label %41, label %37, !dbg !1440

37:                                               ; preds = %33
  %38 = load i32, ptr addrspace(271) %23, align 4, !dbg !1441
  %39 = tail call i32 @BtlCharApi_IsTargetBelowHalfHp(i32 noundef %38, i32 noundef %25) #10, !dbg !1442
  %40 = icmp eq i32 %39, 0, !dbg !1443
  br i1 %40, label %41, label %49, !dbg !1444

41:                                               ; preds = %37, %33, %30
  %42 = load i32, ptr addrspace(271) %23, align 4, !dbg !1445
  %43 = tail call i32 @BtlCharApi_CanTechniqueFinish(i32 noundef %42, i32 noundef %25) #10, !dbg !1447
  %44 = icmp eq i32 %43, 0, !dbg !1448
  br i1 %44, label %71, label %45, !dbg !1449

45:                                               ; preds = %41
  %46 = load i32, ptr addrspace(271) %23, align 4, !dbg !1450
  %47 = tail call i32 @Port_PowerArmorProtectsObjectFinish(i32 noundef %46, i32 noundef %25) #10, !dbg !1453
  %48 = icmp eq i32 %47, 0, !dbg !1454
  br i1 %48, label %49, label %71, !dbg !1455

49:                                               ; preds = %45, %37
  %50 = phi i1 [ true, %37 ], [ false, %45 ]
  %51 = phi i32 [ 1, %37 ], [ 2, %45 ]
    #dbg_value(i32 %51, !1390, !DIExpression(), !1399)
  %52 = and i32 %26, 3, !dbg !1456
  %53 = icmp eq i32 %52, 1, !dbg !1460
  br i1 %53, label %54, label %71, !dbg !1461

54:                                               ; preds = %49
  %55 = and i32 %26, 16384, !dbg !1462
  %56 = icmp eq i32 %55, 0, !dbg !1465
  br i1 %56, label %66, label %57, !dbg !1466

57:                                               ; preds = %54
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !1467
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1467
  %60 = and i32 %59, 16, !dbg !1470
  %61 = icmp eq i32 %60, 0, !dbg !1471
  br i1 %61, label %71, label %62, !dbg !1472

62:                                               ; preds = %57
    #dbg_value(i32 1, !1392, !DIExpression(), !1399)
  br i1 %50, label %63, label %76, !dbg !1473

63:                                               ; preds = %62
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80
  %65 = or i32 %59, 10, !dbg !1476
  store i32 %65, ptr addrspace(271) %64, align 4, !dbg !1478
  br label %76, !dbg !1479

66:                                               ; preds = %54
    #dbg_value(i32 1, !1392, !DIExpression(), !1399)
  br i1 %50, label %67, label %76, !dbg !1480

67:                                               ; preds = %66
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !1483
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1485
  %70 = or i32 %69, 10, !dbg !1486
  store i32 %70, ptr addrspace(271) %68, align 4, !dbg !1487
  br label %76, !dbg !1488

71:                                               ; preds = %41, %21, %49, %57, %45
  %72 = phi i32 [ %51, %57 ], [ %51, %49 ], [ 0, %21 ], [ 0, %45 ], [ 0, %41 ], !dbg !1489
    #dbg_value(i32 %72, !1390, !DIExpression(), !1399)
  %73 = add nuw nsw i32 %22, 1, !dbg !1490
    #dbg_value(i32 %25, !1391, !DIExpression(), !1399)
    #dbg_value(i32 %73, !1396, !DIExpression(), !1399)
  %74 = load i32, ptr addrspace(271) %18, align 4, !dbg !1419
  %75 = icmp slt i32 %73, %74, !dbg !1491
  br i1 %75, label %21, label %76, !dbg !1492, !llvm.loop !1493

76:                                               ; preds = %71, %17, %66, %67, %62, %63
  %77 = phi i1 [ true, %63 ], [ true, %62 ], [ true, %67 ], [ true, %66 ], [ false, %17 ], [ false, %71 ]
  %78 = phi i32 [ %25, %63 ], [ %25, %62 ], [ %25, %67 ], [ %25, %66 ], [ -1, %17 ], [ %25, %71 ], !dbg !1399
  %79 = phi i32 [ 1, %63 ], [ 2, %62 ], [ 1, %67 ], [ 2, %66 ], [ 0, %17 ], [ %72, %71 ], !dbg !1399
    #dbg_value(i32 %79, !1390, !DIExpression(), !1399)
    #dbg_value(i32 %78, !1391, !DIExpression(), !1399)
    #dbg_value(i32 poison, !1392, !DIExpression(), !1399)
  %80 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1496
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 40, !dbg !1499
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1499
  %83 = and i32 %82, 1, !dbg !1500
  %84 = icmp eq i32 %83, 0, !dbg !1501
  br i1 %84, label %87, label %85, !dbg !1502

85:                                               ; preds = %76
  %86 = and i32 %82, -2, !dbg !1503
  store i32 %86, ptr addrspace(271) %81, align 4, !dbg !1506
    #dbg_value(i32 1, !1390, !DIExpression(), !1399)
    #dbg_value(i32 1, !1392, !DIExpression(), !1399)
  br label %89, !dbg !1507

87:                                               ; preds = %76
    #dbg_value(i32 %79, !1390, !DIExpression(), !1399)
    #dbg_value(i32 poison, !1392, !DIExpression(), !1399)
  br i1 %77, label %88, label %91, !dbg !1511

88:                                               ; preds = %87
  switch i32 %79, label %91 [
    i32 1, label %89
    i32 2, label %90
  ], !dbg !1507

89:                                               ; preds = %85, %88
  tail call void @BtlStage_RequestChange() #10, !dbg !1512
  br label %91, !dbg !1514

90:                                               ; preds = %88
  tail call void @BtlCharApi_SetHeldFlagAB(i32 noundef %78) #10, !dbg !1515
  br label %91, !dbg !1518

91:                                               ; preds = %87, %90, %89, %88, %14, %11, %4, %0
  ret void, !dbg !1519
}

; Function Attrs: noimplicitfloat
declare !dbg !1520 dso_local ptr @EftHit_GetList() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1524 dso_local i32 @Battle_GetMode() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1525 dso_local i32 @Battle_IsTimeLimitOff() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1526 dso_local i32 @Battle_GetTimeLimit() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1527 dso_local i32 @BtlGame_IsFighting() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1528 dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1529 dso_local i32 @EftHit_GetTaskFlags(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1530 dso_local i32 @Battle_GetRuleUnk10() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1531 dso_local i32 @EftHit_HasDefFlag200000(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1535 dso_local i32 @BtlCharApi_IsTargetBelowHalfHp(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1536 dso_local i32 @BtlCharApi_CanTechniqueFinish(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1537 dso_local i32 @Port_PowerArmorProtectsObjectFinish(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1540 dso_local void @BtlStage_RequestChange() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1541 dso_local void @BtlCharApi_SetHeldFlagAB(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1542 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1543 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlScene_SetCharRate(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #4 !dbg !134 {
    #dbg_value(i32 %0, !133, !DIExpression(), !1546)
    #dbg_value(i32 %1, !138, !DIExpression(), !1546)
    #dbg_value(float %2, !139, !DIExpression(), !1546)
  %4 = icmp sgt i32 %0, -1, !dbg !1547
  %5 = load i32, ptr @gBtlSceneCharCount, align 4
  %6 = icmp slt i32 %0, %5
  %7 = select i1 %4, i1 %6, i1 false, !dbg !1548
  br i1 %7, label %8, label %14, !dbg !1548

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1549
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !1550
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1550
  %12 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %11, i32 %0, !dbg !1551
    #dbg_value(ptr addrspace(271) %12, !140, !DIExpression(), !1546)
  %13 = getelementptr inbounds float, ptr addrspace(271) %12, i32 %1, !dbg !1552
  store float %2, ptr addrspace(271) %13, align 4, !dbg !1553
  br label %14, !dbg !1554

14:                                               ; preds = %8, %3
  ret void, !dbg !1555
}

; Function Attrs: noimplicitfloat
declare !dbg !1556 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @BtlScene_GetCharRate(i32 noundef %0, i32 noundef %1) local_unnamed_addr #5 !dbg !1559 {
    #dbg_value(i32 %0, !1563, !DIExpression(), !1566)
    #dbg_value(i32 %1, !1564, !DIExpression(), !1566)
  %3 = icmp sgt i32 %0, -1, !dbg !1567
  %4 = load i32, ptr @gBtlSceneCharCount, align 4
  %5 = icmp slt i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !1569
  br i1 %6, label %7, label %14, !dbg !1569

7:                                                ; preds = %2
  %8 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1570
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !1571
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1571
  %11 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %10, i32 %0, !dbg !1572
    #dbg_value(ptr addrspace(271) %11, !1565, !DIExpression(), !1566)
  %12 = getelementptr inbounds float, ptr addrspace(271) %11, i32 %1, !dbg !1573
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !1574
  br label %14, !dbg !1575

14:                                               ; preds = %2, %7
  %15 = phi float [ %13, %7 ], [ 1.000000e+00, %2 ], !dbg !1566
  ret float %15, !dbg !1576
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlScene_UpdateAllCharScales() local_unnamed_addr #0 !dbg !1577 {
    #dbg_value(i32 0, !1580, !DIExpression(), !1581)
  %1 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !1582
  %2 = icmp sgt i32 %1, 0, !dbg !1584
  br i1 %2, label %3, label %15, !dbg !1585

3:                                                ; preds = %0, %3
  %4 = phi i32 [ %12, %3 ], [ 0, %0 ]
    #dbg_value(i32 %4, !1580, !DIExpression(), !1581)
  %5 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1586
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !1588
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1588
  %8 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %7, i32 %4, !dbg !1589
    #dbg_value(ptr addrspace(271) %8, !1579, !DIExpression(), !1581)
  %9 = tail call float @BtlCharApi_GetHeight(i32 noundef %4) #10, !dbg !1590
  %10 = fdiv float %9, 0x4033599980000000, !dbg !1591
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !1592
  store float %10, ptr addrspace(271) %11, align 4, !dbg !1593
  %12 = add nuw nsw i32 %4, 1, !dbg !1594
    #dbg_value(i32 %12, !1580, !DIExpression(), !1581)
  %13 = load i32, ptr @gBtlSceneCharCount, align 4, !dbg !1582
  %14 = icmp slt i32 %12, %13, !dbg !1595
  br i1 %14, label %3, label %15, !dbg !1596, !llvm.loop !1597

15:                                               ; preds = %3, %0
  ret void, !dbg !1600
}

; Function Attrs: noimplicitfloat
declare !dbg !1601 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1604 dso_local i32 @BtlCharApi_IsFighter(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @BtlScene_GetCharScale(i32 noundef %0) local_unnamed_addr #5 !dbg !1605 {
    #dbg_value(i32 %0, !1607, !DIExpression(), !1609)
  %2 = icmp sgt i32 %0, -1, !dbg !1610
  %3 = load i32, ptr @gBtlSceneCharCount, align 4
  %4 = icmp slt i32 %0, %3
  %5 = select i1 %2, i1 %4, i1 false, !dbg !1612
  br i1 %5, label %6, label %13, !dbg !1612

6:                                                ; preds = %1
  %7 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1613
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !1614
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1614
  %10 = getelementptr inbounds nuw %struct.BtlSceneRate, ptr addrspace(271) %9, i32 %0, !dbg !1615
    #dbg_value(ptr addrspace(271) %10, !1608, !DIExpression(), !1609)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !1616
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1617
  br label %13, !dbg !1618

13:                                               ; preds = %1, %6
  %14 = phi float [ %12, %6 ], [ 1.000000e+00, %1 ], !dbg !1609
  ret float %14, !dbg !1619
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSceneRoot_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1620 {
    #dbg_value(ptr %0, !1622, !DIExpression(), !1623)
  %2 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 5, i32 noundef 0) #10, !dbg !1624
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1625
  %4 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1626
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1627
  store ptr addrspace(271) %3, ptr addrspace(271) %5, align 4, !dbg !1628
  tail call void @BtlScene_CreateLayers(ptr poison) #11, !dbg !1629
  ret void, !dbg !1630
}

; Function Attrs: noimplicitfloat
declare !dbg !1631 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlSceneRoot_Term() local_unnamed_addr #8 !dbg !1632 {
  ret void, !dbg !1633
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlSceneRoot_Update() local_unnamed_addr #8 !dbg !1634 {
  ret void, !dbg !1635
}

; Function Attrs: noimplicitfloat
declare !dbg !1636 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 150889) i32 @BtlScene_Rand() local_unnamed_addr #0 !dbg !1637 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1641
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1642
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1643
  %4 = zext i32 %3 to i64, !dbg !1644
    #dbg_value(i64 %4, !1639, !DIExpression(), !1645)
  %5 = mul nuw nsw i64 %4, 714025, !dbg !1646
  %6 = add nuw nsw i64 %5, 4096, !dbg !1647
  %7 = urem i64 %6, 150889, !dbg !1648
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !1649
    #dbg_value(i32 %8, !1640, !DIExpression(), !1645)
  %9 = tail call i32 @BtlChars_IsTimeStopped() #10, !dbg !1650
  %10 = icmp eq i32 %9, 0, !dbg !1652
  br i1 %10, label %11, label %14, !dbg !1653

11:                                               ; preds = %0
  %12 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1654
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1656
  store i32 %8, ptr addrspace(271) %13, align 4, !dbg !1657
  br label %14, !dbg !1658

14:                                               ; preds = %11, %0
  ret i32 %8, !dbg !1659
}

; Function Attrs: noimplicitfloat
declare !dbg !1660 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlScene_RandF() local_unnamed_addr #0 !dbg !1661 {
  %1 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1664
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1666
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1667
  %4 = zext i32 %3 to i64, !dbg !1668
    #dbg_value(i64 %4, !1639, !DIExpression(), !1669)
  %5 = mul nuw nsw i64 %4, 714025, !dbg !1670
  %6 = add nuw nsw i64 %5, 4096, !dbg !1671
  %7 = urem i64 %6, 150889, !dbg !1672
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !1673
    #dbg_value(i32 %8, !1640, !DIExpression(), !1669)
  %9 = tail call i32 @BtlChars_IsTimeStopped() #10, !dbg !1674
  %10 = icmp eq i32 %9, 0, !dbg !1675
  br i1 %10, label %11, label %14, !dbg !1676

11:                                               ; preds = %0
  %12 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1677
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !1678
  store i32 %8, ptr addrspace(271) %13, align 4, !dbg !1679
  br label %14, !dbg !1680

14:                                               ; preds = %0, %11
  %15 = uitofp nneg i32 %8 to float, !dbg !1681
  %16 = fdiv float %15, 1.508890e+05, !dbg !1682
  ret float %16, !dbg !1683
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlScene_RandRangeF(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !1684 {
    #dbg_value(float %0, !1688, !DIExpression(), !1691)
    #dbg_value(float %1, !1689, !DIExpression(), !1691)
  %3 = fcmp oeq float %1, %0, !dbg !1692
  br i1 %3, label %27, label %4, !dbg !1694

4:                                                ; preds = %2
  %5 = fcmp olt float %1, %0, !dbg !1695
  %6 = select i1 %5, float %1, float %0, !dbg !1697
  %7 = select i1 %5, float %0, float %1, !dbg !1697
    #dbg_value(float %7, !1689, !DIExpression(), !1691)
    #dbg_value(float %6, !1688, !DIExpression(), !1691)
  %8 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1698
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !1701
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1702
  %11 = zext i32 %10 to i64, !dbg !1703
    #dbg_value(i64 %11, !1639, !DIExpression(), !1704)
  %12 = mul nuw nsw i64 %11, 714025, !dbg !1705
  %13 = add nuw nsw i64 %12, 4096, !dbg !1706
  %14 = urem i64 %13, 150889, !dbg !1707
  %15 = trunc nuw nsw i64 %14 to i32, !dbg !1708
    #dbg_value(i32 %15, !1640, !DIExpression(), !1704)
  %16 = tail call i32 @BtlChars_IsTimeStopped() #10, !dbg !1709
  %17 = icmp eq i32 %16, 0, !dbg !1710
  br i1 %17, label %18, label %21, !dbg !1711

18:                                               ; preds = %4
  %19 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1712
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !1713
  store i32 %15, ptr addrspace(271) %20, align 4, !dbg !1714
  br label %21, !dbg !1715

21:                                               ; preds = %4, %18
  %22 = uitofp nneg i32 %15 to float, !dbg !1716
  %23 = fdiv float %22, 1.508890e+05, !dbg !1717
  %24 = fsub float %7, %6, !dbg !1718
  %25 = fmul float %24, %23, !dbg !1719
  %26 = fadd float %6, %25, !dbg !1720
  br label %27, !dbg !1721

27:                                               ; preds = %2, %21
  %28 = phi float [ %26, %21 ], [ %1, %2 ], !dbg !1691
  ret float %28, !dbg !1722
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlScene_RandRange(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1723 {
    #dbg_value(i32 %0, !1725, !DIExpression(), !1728)
    #dbg_value(i32 %1, !1726, !DIExpression(), !1728)
  %3 = icmp eq i32 %1, %0, !dbg !1729
  br i1 %3, label %25, label %4, !dbg !1731

4:                                                ; preds = %2
  %5 = tail call i32 @llvm.smin.i32(i32 %1, i32 %0), !dbg !1732
  %6 = tail call i32 @llvm.smax.i32(i32 %1, i32 %0), !dbg !1732
    #dbg_value(i32 %6, !1726, !DIExpression(), !1728)
    #dbg_value(i32 %5, !1725, !DIExpression(), !1728)
  %7 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1734
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !1736
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1737
  %10 = zext i32 %9 to i64, !dbg !1738
    #dbg_value(i64 %10, !1639, !DIExpression(), !1739)
  %11 = mul nuw nsw i64 %10, 714025, !dbg !1740
  %12 = add nuw nsw i64 %11, 4096, !dbg !1741
  %13 = urem i64 %12, 150889, !dbg !1742
  %14 = trunc nuw nsw i64 %13 to i32, !dbg !1743
    #dbg_value(i32 %14, !1640, !DIExpression(), !1739)
  %15 = tail call i32 @BtlChars_IsTimeStopped() #10, !dbg !1744
  %16 = icmp eq i32 %15, 0, !dbg !1745
  br i1 %16, label %17, label %20, !dbg !1746

17:                                               ; preds = %4
  %18 = load ptr addrspace(271), ptr @gBtlScene, align 4, !dbg !1747
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !1748
  store i32 %14, ptr addrspace(271) %19, align 4, !dbg !1749
  br label %20, !dbg !1750

20:                                               ; preds = %4, %17
  %21 = sub i32 %6, %5, !dbg !1751
  %22 = add i32 %21, 1, !dbg !1751
  %23 = urem i32 %14, %22, !dbg !1752
  %24 = add i32 %23, %5, !dbg !1753
  br label %25, !dbg !1754

25:                                               ; preds = %2, %20
  %26 = phi i32 [ %24, %20 ], [ %1, %2 ], !dbg !1728
  ret i32 %26, !dbg !1755
}

; Function Attrs: noimplicitfloat
declare !dbg !1756 dso_local void @EftWater_UpdateBlast(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1759 dso_local void @EftBubble_OnBlastRecord(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1760 dso_local i32 @Port_EftCamOwner() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1761 dso_local void @DemoCam_Stop() local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!15, !16, !17, !18, !19, !20, !21}
!llvm.ident = !{!22}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/btl_scene.c", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!2 = !{!3, !4, !8, !11, !12, !13}
!3 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!4 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !10)
!10 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !3)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !14)
!14 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 2}
!18 = !{i32 8, !"PIC Level", i32 2}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{i32 1, !"MaxTLSAlign", i32 65536}
!21 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!22 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!23 = distinct !DISubprogram(name: "BtlScene_Init", scope: !24, file: !24, line: 126, type: !25, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !27, keyInstructions: true)
!24 = !DIFile(filename: "/src/port/build/gen/src/src/battle/btl_scene.c", directory: "")
!25 = !DISubroutineType(types: !26)
!26 = !{null, !5}
!27 = !{!28}
!28 = !DILocalVariable(name: "layerMask", arg: 1, scope: !23, file: !24, line: 126, type: !5)
!29 = !DILocation(line: 0, scope: !23)
!30 = !DILocation(line: 128, column: 44, scope: !31)
!31 = distinct !DILexicalBlock(scope: !23, file: !24, line: 128, column: 2)
!32 = !DILocation(line: 130, column: 17, scope: !23, atomGroup: 1, atomRank: 3)
!33 = !DILocation(line: 130, column: 17, scope: !23, atomGroup: 1, atomRank: 2)
!34 = !DILocation(line: 130, column: 15, scope: !23, atomGroup: 1, atomRank: 1)
!35 = !DILocation(line: 131, column: 5, scope: !23)
!36 = !DILocation(line: 132, column: 5, scope: !23)
!37 = !DILocation(line: 132, column: 16, scope: !23)
!38 = !DILocation(line: 132, column: 26, scope: !23, atomGroup: 2, atomRank: 1)
!39 = !DILocation(line: 133, column: 19, scope: !40, atomGroup: 3, atomRank: 2)
!40 = distinct !DILexicalBlock(scope: !23, file: !24, line: 133, column: 9)
!41 = !DILocation(line: 133, column: 19, scope: !40, atomGroup: 3, atomRank: 1)
!42 = !DILocation(line: 134, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !24, line: 133, column: 25)
!44 = !DILocation(line: 134, column: 20, scope: !43)
!45 = !DILocation(line: 134, column: 30, scope: !43, atomGroup: 4, atomRank: 1)
!46 = !DILocation(line: 135, column: 5, scope: !43)
!47 = !DILocation(line: 142, column: 35, scope: !48)
!48 = distinct !DILexicalBlock(scope: !23, file: !24, line: 137, column: 5)
!49 = !DILocation(line: 142, column: 33, scope: !48)
!50 = !DILocalVariable(name: "count", arg: 1, scope: !51, file: !24, line: 384, type: !5)
!51 = distinct !DISubprogram(name: "BtlScene_SetCharCount", scope: !24, file: !24, line: 384, type: !25, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !52, keyInstructions: true)
!52 = !{!50}
!53 = !DILocation(line: 0, scope: !51, inlinedAt: !54)
!54 = distinct !DILocation(line: 142, column: 9, scope: !48)
!55 = !DILocation(line: 385, column: 24, scope: !51, inlinedAt: !54, atomGroup: 1, atomRank: 1)
!56 = !DILocation(line: 147, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !23, file: !24, line: 147, column: 9)
!58 = !DILocation(line: 147, column: 9, scope: !57, atomGroup: 5, atomRank: 2)
!59 = !DILocation(line: 461, column: 5, scope: !60, inlinedAt: !63)
!60 = distinct !DISubprogram(name: "BtlScene_SetSingleView", scope: !24, file: !24, line: 460, type: !25, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !61, keyInstructions: true)
!61 = !{!62}
!62 = !DILocalVariable(name: "singleView", arg: 1, scope: !60, file: !24, line: 460, type: !5)
!63 = !DILocation(line: 0, scope: !57)
!64 = !DILocation(line: 461, column: 16, scope: !60, inlinedAt: !63)
!65 = !DILocation(line: 461, column: 27, scope: !60, inlinedAt: !63, atomGroup: 90, atomRank: 1)
!66 = !DILocation(line: 152, column: 5, scope: !23)
!67 = !DILocation(line: 153, column: 5, scope: !23)
!68 = !DILocation(line: 154, column: 5, scope: !23)
!69 = !DILocation(line: 155, column: 5, scope: !23)
!70 = !DILocation(line: 156, column: 5, scope: !23)
!71 = !DILocation(line: 157, column: 5, scope: !23)
!72 = !DILocation(line: 158, column: 23, scope: !23, atomGroup: 6, atomRank: 3)
!73 = !DILocation(line: 158, column: 23, scope: !23, atomGroup: 6, atomRank: 2)
!74 = !DILocation(line: 158, column: 5, scope: !23)
!75 = !DILocation(line: 158, column: 21, scope: !23, atomGroup: 6, atomRank: 1)
!76 = !DILocation(line: 159, column: 26, scope: !23)
!77 = !DILocation(line: 159, column: 37, scope: !23)
!78 = !DILocation(line: 159, column: 5, scope: !23)
!79 = !DILocation(line: 160, column: 1, scope: !23, atomGroup: 7, atomRank: 1)
!80 = !DISubprogram(name: "Port_GroundChargeReset", scope: !24, file: !24, line: 128, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!81 = !DISubroutineType(types: !82)
!82 = !{null}
!83 = !DISubprogram(name: "Heap_Alloc", scope: !84, file: !84, line: 23, type: !85, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!84 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!85 = !DISubroutineType(types: !86)
!86 = !{!87, !5, !11, !5, !5}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!88 = !DISubprogram(name: "memset", scope: !24, file: !24, line: 53, type: !89, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!89 = !DISubroutineType(types: !90)
!90 = !{!87, !87, !5, !11}
!91 = !DILocation(line: 0, scope: !51)
!92 = !DILocation(line: 385, column: 24, scope: !51, atomGroup: 1, atomRank: 1)
!93 = !DILocation(line: 386, column: 1, scope: !51, atomGroup: 2, atomRank: 1)
!94 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !95, file: !95, line: 269, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!95 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!96 = !DISubroutineType(types: !97)
!97 = !{!5}
!98 = !DILocation(line: 0, scope: !60)
!99 = !DILocation(line: 461, column: 5, scope: !60)
!100 = !DILocation(line: 461, column: 16, scope: !60)
!101 = !DILocation(line: 461, column: 27, scope: !60, atomGroup: 1, atomRank: 1)
!102 = !DILocation(line: 462, column: 1, scope: !60, atomGroup: 2, atomRank: 1)
!103 = !DISubprogram(name: "BtlPool_Init", scope: !104, file: !104, line: 43, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!104 = !DIFile(filename: "include/battle/btl_pool.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!105 = !DISubprogram(name: "EftVram_Init", scope: !24, file: !24, line: 102, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!106 = !DISubprogram(name: "EftHit_Init", scope: !24, file: !24, line: 77, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!107 = !DISubprogram(name: "EftCam_Init", scope: !24, file: !24, line: 87, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!108 = distinct !DISubprogram(name: "BtlScene_InitRates", scope: !24, file: !24, line: 755, type: !81, scopeLine: 755, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !109, keyInstructions: true)
!109 = !{!110, !111, !112, !113, !115}
!110 = !DILocalVariable(name: "size", scope: !108, file: !24, line: 756, type: !5)
!111 = !DILocalVariable(name: "i", scope: !108, file: !24, line: 757, type: !5)
!112 = !DILocalVariable(name: "j", scope: !108, file: !24, line: 758, type: !5)
!113 = !DILocalVariable(name: "__r2l1", scope: !114, file: !24, line: 760, type: !5)
!114 = distinct !DILexicalBlock(scope: !108, file: !24, line: 760, column: 25)
!115 = !DILocalVariable(name: "__r2l2", scope: !114, file: !24, line: 760, type: !5)
!116 = !DILocation(line: 756, column: 16, scope: !108)
!117 = !DILocation(line: 756, column: 35, scope: !108, atomGroup: 1, atomRank: 3)
!118 = !DILocation(line: 0, scope: !108)
!119 = !DILocation(line: 0, scope: !114)
!120 = !DILocation(line: 760, column: 78, scope: !114, atomGroup: 4, atomRank: 2)
!121 = !DILocation(line: 760, column: 101, scope: !114, atomGroup: 2, atomRank: 2)
!122 = !DILocation(line: 760, column: 24, scope: !108, atomGroup: 2, atomRank: 2)
!123 = !DILocation(line: 760, column: 5, scope: !108)
!124 = !DILocation(line: 760, column: 16, scope: !108)
!125 = !DILocation(line: 760, column: 22, scope: !108, atomGroup: 2, atomRank: 1)
!126 = !DILocation(line: 761, column: 12, scope: !108)
!127 = !DILocation(line: 761, column: 23, scope: !108)
!128 = !DILocation(line: 761, column: 5, scope: !108)
!129 = !DILocation(line: 762, column: 21, scope: !130)
!130 = distinct !DILexicalBlock(scope: !108, file: !24, line: 762, column: 5)
!131 = !DILocation(line: 762, column: 19, scope: !130, atomGroup: 58, atomRank: 1)
!132 = !DILocation(line: 762, column: 5, scope: !108, atomGroup: 59, atomRank: 1)
!133 = !DILocalVariable(name: "idx", arg: 1, scope: !134, file: !24, line: 778, type: !5)
!134 = distinct !DISubprogram(name: "BtlScene_SetCharRate", scope: !24, file: !24, line: 778, type: !135, scopeLine: 778, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !137, keyInstructions: true)
!135 = !DISubroutineType(types: !136)
!136 = !{null, !5, !5, !13}
!137 = !{!133, !138, !139, !140}
!138 = !DILocalVariable(name: "slot", arg: 2, scope: !134, file: !24, line: 778, type: !5)
!139 = !DILocalVariable(name: "value", arg: 3, scope: !134, file: !24, line: 778, type: !13)
!140 = !DILocalVariable(name: "rate", scope: !134, file: !24, line: 779, type: !141)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlSceneRate", file: !143, line: 96, baseType: !144)
!143 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlSceneRate", file: !143, line: 93, size: 224, elements: !145)
!145 = !{!146, !150}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !144, file: !143, line: 94, baseType: !147, size: 192)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 192, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 6)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !144, file: !143, line: 95, baseType: !13, size: 32, offset: 192)
!151 = !DILocation(line: 0, scope: !134, inlinedAt: !152)
!152 = distinct !DILocation(line: 764, column: 13, scope: !153)
!153 = distinct !DILexicalBlock(scope: !154, file: !24, line: 763, column: 33)
!154 = distinct !DILexicalBlock(scope: !155, file: !24, line: 763, column: 9)
!155 = distinct !DILexicalBlock(scope: !130, file: !24, line: 762, column: 46)
!156 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 1, atomRank: 1)
!157 = distinct !DILexicalBlock(scope: !134, file: !24, line: 781, column: 9)
!158 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152)
!159 = distinct !DILexicalBlock(scope: !157, file: !24, line: 781, column: 52)
!160 = !DILocation(line: 782, column: 28, scope: !159, inlinedAt: !152)
!161 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 3, atomRank: 2)
!162 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 4, atomRank: 1)
!163 = !DILocation(line: 784, column: 5, scope: !159, inlinedAt: !152)
!164 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 60, atomRank: 1)
!165 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 61, atomRank: 2)
!166 = !DILocation(line: 783, column: 9, scope: !159, inlinedAt: !152)
!167 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 62, atomRank: 1)
!168 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 66, atomRank: 1)
!169 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 67, atomRank: 2)
!170 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 68, atomRank: 1)
!171 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 72, atomRank: 1)
!172 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 73, atomRank: 2)
!173 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 74, atomRank: 1)
!174 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 78, atomRank: 1)
!175 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 79, atomRank: 2)
!176 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 80, atomRank: 1)
!177 = !DILocation(line: 781, column: 18, scope: !157, inlinedAt: !152, atomGroup: 84, atomRank: 1)
!178 = !DILocation(line: 782, column: 17, scope: !159, inlinedAt: !152, atomGroup: 85, atomRank: 2)
!179 = !DILocation(line: 783, column: 26, scope: !159, inlinedAt: !152, atomGroup: 86, atomRank: 1)
!180 = !DILocation(line: 762, column: 42, scope: !130, atomGroup: 13, atomRank: 2)
!181 = !DILocation(line: 762, column: 19, scope: !130, atomGroup: 6, atomRank: 1)
!182 = !DILocation(line: 762, column: 5, scope: !108, atomGroup: 7, atomRank: 1)
!183 = distinct !{!183, !184, !185}
!184 = !DILocation(line: 762, column: 5, scope: !108)
!185 = !DILocation(line: 766, column: 5, scope: !108)
!186 = !DILocation(line: 767, column: 1, scope: !108, atomGroup: 15, atomRank: 1)
!187 = !DISubprogram(name: "EftSprAnim_InitPool", scope: !24, file: !24, line: 100, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = !DISubprogram(name: "BtlTaskList_Create", scope: !24, file: !24, line: 68, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!189 = !DISubroutineType(types: !190)
!190 = !{!87, !87, !5, !5}
!191 = !DISubprogram(name: "BtlTaskList_AddFirst", scope: !24, file: !24, line: 70, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DISubroutineType(types: !193)
!193 = !{!87, !87, !194, !87}
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !195, size: 64)
!195 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTaskClass", file: !143, line: 90, baseType: !196)
!196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTaskClass", file: !143, line: 83, size: 192, elements: !197)
!197 = !{!198, !202, !206, !207, !208, !209}
!198 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !196, file: !143, line: 84, baseType: !199, size: 32)
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !200, size: 32)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !87}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !196, file: !143, line: 85, baseType: !203, size: 32, offset: 32)
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !204, size: 32)
!204 = !DISubroutineType(types: !205)
!205 = !{null, !87, !87}
!206 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !196, file: !143, line: 86, baseType: !199, size: 32, offset: 64)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !196, file: !143, line: 87, baseType: !199, size: 32, offset: 96)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !196, file: !143, line: 88, baseType: !199, size: 32, offset: 128)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !196, file: !143, line: 89, baseType: !199, size: 32, offset: 160)
!210 = distinct !DISubprogram(name: "BtlScene_Term", scope: !24, file: !24, line: 163, type: !81, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!211 = !DILocation(line: 164, column: 5, scope: !210)
!212 = !DILocation(line: 165, column: 25, scope: !210)
!213 = !DILocation(line: 165, column: 36, scope: !210)
!214 = !DILocation(line: 165, column: 5, scope: !210)
!215 = !DILocation(line: 166, column: 5, scope: !210)
!216 = !DILocation(line: 167, column: 5, scope: !210)
!217 = !DILocation(line: 168, column: 5, scope: !210)
!218 = !DILocation(line: 771, column: 9, scope: !219, inlinedAt: !226)
!219 = distinct !DILexicalBlock(scope: !220, file: !24, line: 771, column: 9)
!220 = distinct !DISubprogram(name: "BtlScene_TermRates", scope: !24, file: !24, line: 770, type: !81, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !221, keyInstructions: true)
!221 = !{!222, !225}
!222 = !DILocalVariable(name: "__r2l3", scope: !223, file: !24, line: 772, type: !141)
!223 = distinct !DILexicalBlock(scope: !224, file: !24, line: 772, column: 10)
!224 = distinct !DILexicalBlock(scope: !219, file: !24, line: 771, column: 32)
!225 = !DILocalVariable(name: "__r2l4", scope: !223, file: !24, line: 772, type: !5)
!226 = distinct !DILocation(line: 169, column: 5, scope: !210)
!227 = !DILocation(line: 771, column: 20, scope: !219, inlinedAt: !226)
!228 = !DILocation(line: 771, column: 26, scope: !219, inlinedAt: !226, atomGroup: 1, atomRank: 2)
!229 = !DILocation(line: 771, column: 26, scope: !219, inlinedAt: !226, atomGroup: 1, atomRank: 1)
!230 = !DILocation(line: 0, scope: !223, inlinedAt: !226)
!231 = !DILocation(line: 772, column: 75, scope: !223, inlinedAt: !226, atomGroup: 3, atomRank: 2)
!232 = !DILocation(line: 772, column: 119, scope: !223, inlinedAt: !226)
!233 = !DILocation(line: 772, column: 98, scope: !223, inlinedAt: !226)
!234 = !DILocation(line: 773, column: 9, scope: !224, inlinedAt: !226)
!235 = !DILocation(line: 773, column: 20, scope: !224, inlinedAt: !226)
!236 = !DILocation(line: 773, column: 26, scope: !224, inlinedAt: !226, atomGroup: 4, atomRank: 1)
!237 = !DILocation(line: 774, column: 5, scope: !224, inlinedAt: !226)
!238 = !DILocation(line: 170, column: 5, scope: !210)
!239 = !DILocation(line: 171, column: 5, scope: !210)
!240 = !DILocation(line: 172, column: 5, scope: !210)
!241 = !DILocation(line: 173, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !210, file: !24, line: 173, column: 9)
!243 = !DILocation(line: 173, column: 19, scope: !242, atomGroup: 1, atomRank: 2)
!244 = !DILocation(line: 173, column: 19, scope: !242, atomGroup: 1, atomRank: 1)
!245 = !DILocation(line: 174, column: 19, scope: !246)
!246 = distinct !DILexicalBlock(scope: !242, file: !24, line: 173, column: 25)
!247 = !DILocation(line: 174, column: 9, scope: !246)
!248 = !DILocation(line: 175, column: 19, scope: !246, atomGroup: 2, atomRank: 1)
!249 = !DILocation(line: 176, column: 5, scope: !246)
!250 = !DILocation(line: 177, column: 1, scope: !210, atomGroup: 3, atomRank: 1)
!251 = distinct !DISubprogram(name: "BtlScene_Reset", scope: !24, file: !24, line: 223, type: !25, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !252, keyInstructions: true)
!252 = !{!253}
!253 = !DILocalVariable(name: "mode", arg: 1, scope: !251, file: !24, line: 223, type: !5)
!254 = !DILocation(line: 0, scope: !251)
!255 = !DILocation(line: 225, column: 12, scope: !256, atomGroup: 1, atomRank: 1)
!256 = distinct !DILexicalBlock(scope: !251, file: !24, line: 225, column: 5)
!257 = !DILocation(line: 225, column: 64, scope: !258)
!258 = distinct !DILexicalBlock(scope: !256, file: !24, line: 225, column: 22)
!259 = !DILocation(line: 225, column: 89, scope: !258)
!260 = !DILocalVariable(name: "mode", arg: 1, scope: !261, file: !24, line: 208, type: !5)
!261 = distinct !DISubprogram(name: "Port_SceneResetCam", scope: !24, file: !24, line: 208, type: !262, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !264, keyInstructions: true)
!262 = !DISubroutineType(types: !263)
!263 = !{!5, !5}
!264 = !{!260, !265}
!265 = !DILocalVariable(name: "owner", scope: !261, file: !24, line: 209, type: !5)
!266 = !DILocation(line: 0, scope: !261, inlinedAt: !267)
!267 = distinct !DILocation(line: 228, column: 9, scope: !268)
!268 = distinct !DILexicalBlock(scope: !251, file: !24, line: 228, column: 9)
!269 = !DILocation(line: 209, column: 17, scope: !261, inlinedAt: !267, atomGroup: 2, atomRank: 1)
!270 = !DILocation(line: 209, column: 54, scope: !261, inlinedAt: !267, atomGroup: 4, atomRank: 2)
!271 = !DILocation(line: 209, column: 49, scope: !261, inlinedAt: !267, atomGroup: 4, atomRank: 1)
!272 = !DILocation(line: 209, column: 33, scope: !261, inlinedAt: !267)
!273 = !DILocation(line: 211, column: 9, scope: !274, inlinedAt: !267)
!274 = distinct !DILexicalBlock(scope: !261, file: !24, line: 211, column: 9)
!275 = !DILocation(line: 209, column: 17, scope: !261, inlinedAt: !267, atomGroup: 1, atomRank: 2)
!276 = !DILocation(line: 211, column: 24, scope: !274, inlinedAt: !267, atomGroup: 5, atomRank: 2)
!277 = !DILocation(line: 211, column: 29, scope: !274, inlinedAt: !267, atomGroup: 5, atomRank: 1)
!278 = !DILocation(line: 211, column: 32, scope: !274, inlinedAt: !267)
!279 = !DILocation(line: 211, column: 51, scope: !274, inlinedAt: !267, atomGroup: 6, atomRank: 2)
!280 = !DILocation(line: 211, column: 29, scope: !274, inlinedAt: !267, atomGroup: 6, atomRank: 1)
!281 = !DILocation(line: 214, column: 15, scope: !282, inlinedAt: !267, atomGroup: 8, atomRank: 2)
!282 = distinct !DILexicalBlock(scope: !261, file: !24, line: 214, column: 9)
!283 = !DILocation(line: 214, column: 20, scope: !282, inlinedAt: !267, atomGroup: 8, atomRank: 1)
!284 = !DILocation(line: 214, column: 23, scope: !282, inlinedAt: !267)
!285 = !DILocation(line: 214, column: 42, scope: !282, inlinedAt: !267, atomGroup: 9, atomRank: 2)
!286 = !DILocation(line: 214, column: 20, scope: !282, inlinedAt: !267, atomGroup: 9, atomRank: 1)
!287 = !DILocation(line: 217, column: 5, scope: !261, inlinedAt: !267)
!288 = !DILocation(line: 218, column: 5, scope: !261, inlinedAt: !267, atomGroup: 11, atomRank: 1)
!289 = !DILocation(line: 230, column: 5, scope: !268)
!290 = !DILocation(line: 665, column: 5, scope: !291, inlinedAt: !292)
!291 = distinct !DISubprogram(name: "BtlScene_ClearStageChangeRequest", scope: !24, file: !24, line: 664, type: !81, scopeLine: 664, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!292 = distinct !DILocation(line: 231, column: 5, scope: !251)
!293 = !DILocation(line: 665, column: 16, scope: !291, inlinedAt: !292)
!294 = !DILocation(line: 665, column: 22, scope: !291, inlinedAt: !292)
!295 = !DILocation(line: 665, column: 22, scope: !291, inlinedAt: !292, atomGroup: 1, atomRank: 2)
!296 = !DILocation(line: 665, column: 22, scope: !291, inlinedAt: !292, atomGroup: 1, atomRank: 1)
!297 = !DILocation(line: 232, column: 5, scope: !251)
!298 = !DILocation(line: 232, column: 16, scope: !251)
!299 = !DILocation(line: 232, column: 26, scope: !251, atomGroup: 4, atomRank: 1)
!300 = !DILocation(line: 233, column: 5, scope: !251, atomGroup: 5, atomRank: 1)
!301 = !DILocation(line: 235, column: 27, scope: !302)
!302 = distinct !DILexicalBlock(scope: !251, file: !24, line: 233, column: 19)
!303 = !DILocation(line: 235, column: 38, scope: !302)
!304 = !DILocation(line: 235, column: 9, scope: !302)
!305 = !DILocation(line: 236, column: 9, scope: !302)
!306 = !DILocation(line: 237, column: 9, scope: !302, atomGroup: 6, atomRank: 1)
!307 = !DILocation(line: 239, column: 27, scope: !302)
!308 = !DILocation(line: 239, column: 38, scope: !302)
!309 = !DILocation(line: 239, column: 9, scope: !302)
!310 = !DILocation(line: 240, column: 9, scope: !302)
!311 = !DILocation(line: 241, column: 9, scope: !302)
!312 = !DILocation(line: 242, column: 9, scope: !302, atomGroup: 7, atomRank: 1)
!313 = !DILocation(line: 244, column: 27, scope: !302)
!314 = !DILocation(line: 244, column: 38, scope: !302)
!315 = !DILocation(line: 244, column: 9, scope: !302)
!316 = !DILocation(line: 245, column: 9, scope: !302, atomGroup: 8, atomRank: 1)
!317 = !DILocation(line: 247, column: 27, scope: !302)
!318 = !DILocation(line: 247, column: 38, scope: !302)
!319 = !DILocation(line: 247, column: 9, scope: !302)
!320 = !DILocation(line: 248, column: 9, scope: !302, atomGroup: 9, atomRank: 1)
!321 = !DILocation(line: 250, column: 27, scope: !302)
!322 = !DILocation(line: 250, column: 38, scope: !302)
!323 = !DILocation(line: 250, column: 9, scope: !302)
!324 = !DILocation(line: 251, column: 9, scope: !302, atomGroup: 10, atomRank: 1)
!325 = !DILocation(line: 254, column: 23, scope: !326, atomGroup: 11, atomRank: 1)
!326 = distinct !DILexicalBlock(scope: !302, file: !24, line: 254, column: 13)
!327 = !DILocation(line: 255, column: 31, scope: !328)
!328 = distinct !DILexicalBlock(scope: !326, file: !24, line: 254, column: 37)
!329 = !DILocation(line: 255, column: 42, scope: !328)
!330 = !DILocation(line: 255, column: 74, scope: !328, atomGroup: 14, atomRank: 1)
!331 = !DILocation(line: 255, column: 13, scope: !328)
!332 = !DILocation(line: 256, column: 9, scope: !328)
!333 = !DILocation(line: 260, column: 1, scope: !251, atomGroup: 16, atomRank: 1)
!334 = !DISubprogram(name: "BtlTaskList_Destroy", scope: !24, file: !24, line: 69, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!335 = !DISubprogram(name: "EftHit_Term", scope: !24, file: !24, line: 78, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!336 = !DISubprogram(name: "EftCam_Term", scope: !24, file: !24, line: 88, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!337 = !DISubprogram(name: "EftVram_Term", scope: !24, file: !24, line: 103, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DILocation(line: 771, column: 9, scope: !219)
!339 = !DILocation(line: 771, column: 20, scope: !219)
!340 = !DILocation(line: 771, column: 26, scope: !219, atomGroup: 1, atomRank: 2)
!341 = !DILocation(line: 771, column: 26, scope: !219, atomGroup: 1, atomRank: 1)
!342 = !DILocation(line: 0, scope: !223)
!343 = !DILocation(line: 772, column: 75, scope: !223, atomGroup: 3, atomRank: 2)
!344 = !DILocation(line: 772, column: 119, scope: !223)
!345 = !DILocation(line: 772, column: 98, scope: !223)
!346 = !DILocation(line: 773, column: 9, scope: !224)
!347 = !DILocation(line: 773, column: 20, scope: !224)
!348 = !DILocation(line: 773, column: 26, scope: !224, atomGroup: 4, atomRank: 1)
!349 = !DILocation(line: 774, column: 5, scope: !224)
!350 = !DILocation(line: 775, column: 1, scope: !220, atomGroup: 5, atomRank: 1)
!351 = !DISubprogram(name: "EftSprAnim_TermPool", scope: !24, file: !24, line: 101, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubprogram(name: "BtlPool_Term", scope: !104, file: !104, line: 44, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!353 = !DISubprogram(name: "BtlPool_SetInitArg", scope: !104, file: !104, line: 50, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = !DISubprogram(name: "Heap_Free", scope: !84, file: !84, line: 24, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = distinct !DISubprogram(name: "BtlScene_Update", scope: !24, file: !24, line: 180, type: !81, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!356 = !DILocation(line: 182, column: 43, scope: !357)
!357 = distinct !DILexicalBlock(scope: !355, file: !24, line: 182, column: 2)
!358 = !DILocation(line: 184, column: 5, scope: !355)
!359 = !DILocation(line: 185, column: 5, scope: !355)
!360 = !DILocation(line: 814, column: 9, scope: !361, inlinedAt: !366)
!361 = distinct !DILexicalBlock(scope: !362, file: !24, line: 814, column: 9)
!362 = distinct !DISubprogram(name: "BtlScene_UpdateCharScales", scope: !24, file: !24, line: 810, type: !81, scopeLine: 810, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !363, keyInstructions: true)
!363 = !{!364, !365}
!364 = !DILocalVariable(name: "rate", scope: !362, file: !24, line: 811, type: !141)
!365 = !DILocalVariable(name: "i", scope: !362, file: !24, line: 812, type: !5)
!366 = distinct !DILocation(line: 186, column: 5, scope: !355)
!367 = !DILocation(line: 814, column: 20, scope: !361, inlinedAt: !366)
!368 = !DILocation(line: 814, column: 30, scope: !361, inlinedAt: !366, atomGroup: 1, atomRank: 2)
!369 = !DILocation(line: 0, scope: !362, inlinedAt: !366)
!370 = !DILocation(line: 814, column: 30, scope: !361, inlinedAt: !366, atomGroup: 1, atomRank: 1)
!371 = !DILocation(line: 816, column: 17, scope: !372, inlinedAt: !366)
!372 = distinct !DILexicalBlock(scope: !373, file: !24, line: 816, column: 17)
!373 = distinct !DILexicalBlock(scope: !374, file: !24, line: 815, column: 50)
!374 = distinct !DILexicalBlock(scope: !375, file: !24, line: 815, column: 9)
!375 = distinct !DILexicalBlock(scope: !361, file: !24, line: 814, column: 36)
!376 = !DILocation(line: 816, column: 17, scope: !372, inlinedAt: !366, atomGroup: 5, atomRank: 2)
!377 = !DILocation(line: 816, column: 41, scope: !372, inlinedAt: !366, atomGroup: 5, atomRank: 1)
!378 = !DILocation(line: 816, column: 45, scope: !372, inlinedAt: !366)
!379 = !DILocation(line: 816, column: 45, scope: !372, inlinedAt: !366, atomGroup: 6, atomRank: 2)
!380 = !DILocation(line: 816, column: 41, scope: !372, inlinedAt: !366, atomGroup: 6, atomRank: 1)
!381 = !DILocation(line: 817, column: 25, scope: !382, inlinedAt: !366)
!382 = distinct !DILexicalBlock(scope: !372, file: !24, line: 816, column: 71)
!383 = !DILocation(line: 817, column: 36, scope: !382, inlinedAt: !366)
!384 = !DILocation(line: 817, column: 25, scope: !382, inlinedAt: !366, atomGroup: 7, atomRank: 2)
!385 = !DILocation(line: 818, column: 31, scope: !382, inlinedAt: !366)
!386 = !DILocation(line: 818, column: 55, scope: !382, inlinedAt: !366, atomGroup: 8, atomRank: 2)
!387 = !DILocation(line: 818, column: 23, scope: !382, inlinedAt: !366)
!388 = !DILocation(line: 818, column: 29, scope: !382, inlinedAt: !366, atomGroup: 8, atomRank: 1)
!389 = !DILocation(line: 819, column: 13, scope: !382, inlinedAt: !366)
!390 = !DILocation(line: 815, column: 46, scope: !374, inlinedAt: !366, atomGroup: 9, atomRank: 2)
!391 = !DILocation(line: 815, column: 25, scope: !374, inlinedAt: !366)
!392 = !DILocation(line: 815, column: 23, scope: !374, inlinedAt: !366, atomGroup: 3, atomRank: 1)
!393 = !DILocation(line: 815, column: 9, scope: !375, inlinedAt: !366, atomGroup: 4, atomRank: 1)
!394 = distinct !{!394, !395, !396}
!395 = !DILocation(line: 815, column: 9, scope: !375, inlinedAt: !366)
!396 = !DILocation(line: 820, column: 9, scope: !375, inlinedAt: !366)
!397 = !DILocation(line: 187, column: 24, scope: !355)
!398 = !DILocation(line: 187, column: 35, scope: !355)
!399 = !DILocation(line: 187, column: 5, scope: !355)
!400 = !DILocation(line: 188, column: 5, scope: !355)
!401 = !DILocation(line: 189, column: 1, scope: !355, atomGroup: 1, atomRank: 1)
!402 = !DISubprogram(name: "Port_GroundChargeTick", scope: !24, file: !24, line: 182, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!403 = !DISubprogram(name: "EftHit_BeginFrame", scope: !24, file: !24, line: 79, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!404 = !DISubprogram(name: "EftCam_Update", scope: !24, file: !24, line: 91, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DILocation(line: 814, column: 9, scope: !361)
!406 = !DILocation(line: 814, column: 20, scope: !361)
!407 = !DILocation(line: 814, column: 30, scope: !361, atomGroup: 1, atomRank: 2)
!408 = !DILocation(line: 0, scope: !362)
!409 = !DILocation(line: 814, column: 30, scope: !361, atomGroup: 1, atomRank: 1)
!410 = !DILocation(line: 816, column: 17, scope: !372)
!411 = !DILocation(line: 816, column: 17, scope: !372, atomGroup: 5, atomRank: 2)
!412 = !DILocation(line: 816, column: 41, scope: !372, atomGroup: 5, atomRank: 1)
!413 = !DILocation(line: 816, column: 45, scope: !372)
!414 = !DILocation(line: 816, column: 45, scope: !372, atomGroup: 6, atomRank: 2)
!415 = !DILocation(line: 816, column: 41, scope: !372, atomGroup: 6, atomRank: 1)
!416 = !DILocation(line: 817, column: 25, scope: !382)
!417 = !DILocation(line: 817, column: 36, scope: !382)
!418 = !DILocation(line: 817, column: 25, scope: !382, atomGroup: 7, atomRank: 2)
!419 = !DILocation(line: 818, column: 31, scope: !382)
!420 = !DILocation(line: 818, column: 55, scope: !382, atomGroup: 8, atomRank: 2)
!421 = !DILocation(line: 818, column: 23, scope: !382)
!422 = !DILocation(line: 818, column: 29, scope: !382, atomGroup: 8, atomRank: 1)
!423 = !DILocation(line: 819, column: 13, scope: !382)
!424 = !DILocation(line: 815, column: 46, scope: !374, atomGroup: 9, atomRank: 2)
!425 = !DILocation(line: 815, column: 25, scope: !374)
!426 = !DILocation(line: 815, column: 23, scope: !374, atomGroup: 3, atomRank: 1)
!427 = !DILocation(line: 815, column: 9, scope: !375, atomGroup: 4, atomRank: 1)
!428 = distinct !{!428, !429, !430}
!429 = !DILocation(line: 815, column: 9, scope: !375)
!430 = !DILocation(line: 820, column: 9, scope: !375)
!431 = !DILocation(line: 822, column: 1, scope: !362, atomGroup: 11, atomRank: 1)
!432 = !DISubprogram(name: "BtlTaskList_Update", scope: !24, file: !24, line: 63, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubprogram(name: "EftHit_ClampToStage", scope: !24, file: !24, line: 85, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!434 = distinct !DISubprogram(name: "BtlScene_PostUpdate", scope: !24, file: !24, line: 192, type: !81, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!435 = !DILocation(line: 193, column: 5, scope: !434)
!436 = !DILocation(line: 194, column: 28, scope: !434)
!437 = !DILocation(line: 194, column: 39, scope: !434)
!438 = !DILocation(line: 194, column: 5, scope: !434)
!439 = !DILocation(line: 940, column: 42, scope: !440, inlinedAt: !469, atomGroup: 1, atomRank: 3)
!440 = distinct !DISubprogram(name: "BtlScene_UpdateRecords", scope: !24, file: !24, line: 939, type: !81, scopeLine: 939, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !441, keyInstructions: true)
!441 = !{!442, !468}
!442 = !DILocalVariable(name: "list", scope: !440, file: !24, line: 940, type: !443)
!443 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !444, size: 32)
!444 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlBlastList", file: !143, line: 124, baseType: !445)
!445 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlBlastList", file: !143, line: 121, size: 204832, elements: !446)
!446 = !{!447, !467}
!447 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !445, file: !143, line: 122, baseType: !448, size: 204800)
!448 = !DICompositeType(tag: DW_TAG_array_type, baseType: !449, size: 204800, elements: !460)
!449 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlBlastRec", file: !143, line: 119, baseType: !450)
!450 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlBlastRec", file: !143, line: 112, size: 3200, elements: !451)
!451 = !{!452, !453, !457, !458, !462, !463}
!452 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !450, file: !143, line: 113, baseType: !5, size: 32)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !450, file: !143, line: 114, baseType: !454, size: 64, offset: 32)
!454 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !455)
!455 = !{!456}
!456 = !DISubrange(count: 2)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !450, file: !143, line: 115, baseType: !5, size: 32, offset: 96)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !450, file: !143, line: 116, baseType: !459, size: 512, offset: 128)
!459 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !460)
!460 = !{!461}
!461 = !DISubrange(count: 64)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !450, file: !143, line: 117, baseType: !5, size: 32, offset: 640)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !450, file: !143, line: 118, baseType: !464, size: 2528, offset: 672)
!464 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 2528, elements: !465)
!465 = !{!466}
!466 = !DISubrange(count: 316)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !445, file: !143, line: 123, baseType: !5, size: 32, offset: 204800)
!468 = !DILocalVariable(name: "i", scope: !440, file: !24, line: 941, type: !5)
!469 = distinct !DILocation(line: 195, column: 5, scope: !434)
!470 = !DILocation(line: 940, column: 42, scope: !440, inlinedAt: !469, atomGroup: 1, atomRank: 2)
!471 = !DILocation(line: 0, scope: !440, inlinedAt: !469)
!472 = !DILocation(line: 943, column: 14, scope: !473, inlinedAt: !469, atomGroup: 2, atomRank: 2)
!473 = distinct !DILexicalBlock(scope: !440, file: !24, line: 943, column: 9)
!474 = !DILocation(line: 943, column: 14, scope: !473, inlinedAt: !469, atomGroup: 2, atomRank: 1)
!475 = !DILocation(line: 944, column: 31, scope: !476, inlinedAt: !469)
!476 = distinct !DILexicalBlock(scope: !477, file: !24, line: 944, column: 9)
!477 = distinct !DILexicalBlock(scope: !473, file: !24, line: 943, column: 20)
!478 = !DILocation(line: 944, column: 23, scope: !476, inlinedAt: !469, atomGroup: 94, atomRank: 1)
!479 = !DILocation(line: 944, column: 9, scope: !477, inlinedAt: !469, atomGroup: 95, atomRank: 1)
!480 = !DILocation(line: 945, column: 35, scope: !481, inlinedAt: !469)
!481 = distinct !DILexicalBlock(scope: !476, file: !24, line: 944, column: 43)
!482 = !DILocation(line: 945, column: 34, scope: !481, inlinedAt: !469)
!483 = !DILocation(line: 945, column: 13, scope: !481, inlinedAt: !469)
!484 = !DILocation(line: 946, column: 13, scope: !481, inlinedAt: !469)
!485 = !DILocation(line: 944, column: 39, scope: !476, inlinedAt: !469, atomGroup: 6, atomRank: 2)
!486 = !DILocation(line: 944, column: 23, scope: !476, inlinedAt: !469, atomGroup: 4, atomRank: 1)
!487 = !DILocation(line: 944, column: 9, scope: !477, inlinedAt: !469, atomGroup: 5, atomRank: 1)
!488 = distinct !{!488, !489, !490}
!489 = !DILocation(line: 944, column: 9, scope: !477, inlinedAt: !469)
!490 = !DILocation(line: 947, column: 9, scope: !477, inlinedAt: !469)
!491 = !DILocation(line: 196, column: 5, scope: !434)
!492 = !DILocation(line: 197, column: 1, scope: !434, atomGroup: 1, atomRank: 1)
!493 = !DISubprogram(name: "EftHit_UpdateResults", scope: !24, file: !24, line: 86, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = !DISubprogram(name: "BtlTaskList_PostUpdate", scope: !24, file: !24, line: 64, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!495 = !DILocation(line: 940, column: 42, scope: !440, atomGroup: 1, atomRank: 3)
!496 = !DILocation(line: 940, column: 42, scope: !440, atomGroup: 1, atomRank: 2)
!497 = !DILocation(line: 0, scope: !440)
!498 = !DILocation(line: 943, column: 14, scope: !473, atomGroup: 2, atomRank: 2)
!499 = !DILocation(line: 943, column: 14, scope: !473, atomGroup: 2, atomRank: 1)
!500 = !DILocation(line: 944, column: 31, scope: !476)
!501 = !DILocation(line: 944, column: 23, scope: !476, atomGroup: 94, atomRank: 1)
!502 = !DILocation(line: 944, column: 9, scope: !477, atomGroup: 95, atomRank: 1)
!503 = !DILocation(line: 945, column: 35, scope: !481)
!504 = !DILocation(line: 945, column: 34, scope: !481)
!505 = !DILocation(line: 945, column: 13, scope: !481)
!506 = !DILocation(line: 946, column: 13, scope: !481)
!507 = !DILocation(line: 944, column: 39, scope: !476, atomGroup: 6, atomRank: 2)
!508 = !DILocation(line: 944, column: 23, scope: !476, atomGroup: 4, atomRank: 1)
!509 = !DILocation(line: 944, column: 9, scope: !477, atomGroup: 5, atomRank: 1)
!510 = distinct !{!510, !511, !512}
!511 = !DILocation(line: 944, column: 9, scope: !477)
!512 = !DILocation(line: 947, column: 9, scope: !477)
!513 = !DILocation(line: 949, column: 1, scope: !440, atomGroup: 8, atomRank: 1)
!514 = !DISubprogram(name: "EftHit_SpawnImpacts", scope: !24, file: !24, line: 83, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!515 = !DISubprogram(name: "EftCam_Clear", scope: !24, file: !24, line: 89, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DILocation(line: 665, column: 5, scope: !291)
!517 = !DILocation(line: 665, column: 16, scope: !291)
!518 = !DILocation(line: 665, column: 22, scope: !291)
!519 = !DILocation(line: 665, column: 22, scope: !291, atomGroup: 1, atomRank: 2)
!520 = !DILocation(line: 665, column: 22, scope: !291, atomGroup: 1, atomRank: 1)
!521 = !DILocation(line: 666, column: 1, scope: !291, atomGroup: 2, atomRank: 1)
!522 = !DISubprogram(name: "BtlTaskList_Reset", scope: !24, file: !24, line: 65, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !87, !5}
!525 = !DISubprogram(name: "EftHit_Clear", scope: !24, file: !24, line: 80, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!526 = distinct !DISubprogram(name: "BtlScene_FreeLayers", scope: !24, file: !24, line: 869, type: !81, scopeLine: 869, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!527 = !DILocation(line: 870, column: 9, scope: !528)
!528 = distinct !DILexicalBlock(scope: !526, file: !24, line: 870, column: 9)
!529 = !DILocation(line: 870, column: 20, scope: !528)
!530 = !DILocation(line: 870, column: 30, scope: !528)
!531 = !DILocation(line: 870, column: 30, scope: !528, atomGroup: 1, atomRank: 2)
!532 = !DILocation(line: 870, column: 30, scope: !528, atomGroup: 1, atomRank: 1)
!533 = !DILocation(line: 871, column: 22, scope: !534)
!534 = distinct !DILexicalBlock(scope: !528, file: !24, line: 870, column: 35)
!535 = !DILocation(line: 871, column: 9, scope: !534)
!536 = !DILocation(line: 872, column: 9, scope: !534)
!537 = !DILocation(line: 872, column: 29, scope: !534, atomGroup: 2, atomRank: 1)
!538 = !DILocation(line: 874, column: 9, scope: !539)
!539 = distinct !DILexicalBlock(scope: !526, file: !24, line: 874, column: 9)
!540 = !DILocation(line: 874, column: 20, scope: !539)
!541 = !DILocation(line: 873, column: 5, scope: !534)
!542 = !DILocation(line: 874, column: 30, scope: !539)
!543 = !DILocation(line: 874, column: 30, scope: !539, atomGroup: 3, atomRank: 2)
!544 = !DILocation(line: 874, column: 30, scope: !539, atomGroup: 3, atomRank: 1)
!545 = !DILocation(line: 875, column: 22, scope: !546)
!546 = distinct !DILexicalBlock(scope: !539, file: !24, line: 874, column: 35)
!547 = !DILocation(line: 875, column: 9, scope: !546)
!548 = !DILocation(line: 876, column: 9, scope: !546)
!549 = !DILocation(line: 876, column: 29, scope: !546, atomGroup: 4, atomRank: 1)
!550 = !DILocation(line: 878, column: 9, scope: !551)
!551 = distinct !DILexicalBlock(scope: !526, file: !24, line: 878, column: 9)
!552 = !DILocation(line: 878, column: 20, scope: !551)
!553 = !DILocation(line: 877, column: 5, scope: !546)
!554 = !DILocation(line: 878, column: 30, scope: !551)
!555 = !DILocation(line: 878, column: 30, scope: !551, atomGroup: 5, atomRank: 2)
!556 = !DILocation(line: 878, column: 30, scope: !551, atomGroup: 5, atomRank: 1)
!557 = !DILocation(line: 879, column: 22, scope: !558)
!558 = distinct !DILexicalBlock(scope: !551, file: !24, line: 878, column: 35)
!559 = !DILocation(line: 879, column: 9, scope: !558)
!560 = !DILocation(line: 880, column: 9, scope: !558)
!561 = !DILocation(line: 880, column: 29, scope: !558, atomGroup: 6, atomRank: 1)
!562 = !DILocation(line: 882, column: 9, scope: !563)
!563 = distinct !DILexicalBlock(scope: !526, file: !24, line: 882, column: 9)
!564 = !DILocation(line: 882, column: 20, scope: !563)
!565 = !DILocation(line: 881, column: 5, scope: !558)
!566 = !DILocation(line: 882, column: 30, scope: !563)
!567 = !DILocation(line: 882, column: 30, scope: !563, atomGroup: 7, atomRank: 2)
!568 = !DILocation(line: 882, column: 30, scope: !563, atomGroup: 7, atomRank: 1)
!569 = !DILocation(line: 883, column: 33, scope: !570)
!570 = distinct !DILexicalBlock(scope: !563, file: !24, line: 882, column: 35)
!571 = !DILocation(line: 883, column: 22, scope: !570)
!572 = !DILocation(line: 883, column: 9, scope: !570)
!573 = !DILocation(line: 884, column: 9, scope: !570)
!574 = !DILocation(line: 884, column: 20, scope: !570)
!575 = !DILocation(line: 884, column: 29, scope: !570, atomGroup: 8, atomRank: 1)
!576 = !DILocation(line: 886, column: 9, scope: !577)
!577 = distinct !DILexicalBlock(scope: !526, file: !24, line: 886, column: 9)
!578 = !DILocation(line: 886, column: 20, scope: !577)
!579 = !DILocation(line: 885, column: 5, scope: !570)
!580 = !DILocation(line: 886, column: 30, scope: !577)
!581 = !DILocation(line: 886, column: 30, scope: !577, atomGroup: 9, atomRank: 2)
!582 = !DILocation(line: 886, column: 30, scope: !577, atomGroup: 9, atomRank: 1)
!583 = !DILocation(line: 887, column: 22, scope: !584)
!584 = distinct !DILexicalBlock(scope: !577, file: !24, line: 886, column: 38)
!585 = !DILocation(line: 887, column: 9, scope: !584)
!586 = !DILocation(line: 888, column: 9, scope: !584)
!587 = !DILocation(line: 888, column: 29, scope: !584, atomGroup: 10, atomRank: 1)
!588 = !DILocation(line: 889, column: 5, scope: !584)
!589 = !DILocation(line: 890, column: 1, scope: !526, atomGroup: 11, atomRank: 1)
!590 = distinct !DISubprogram(name: "BtlScene_CreateLayers", scope: !24, file: !24, line: 850, type: !200, scopeLine: 850, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !591, keyInstructions: true)
!591 = !{!592}
!592 = !DILocalVariable(name: "group", arg: 1, scope: !590, file: !24, line: 850, type: !87)
!593 = !DILocation(line: 0, scope: !590)
!594 = !DILocation(line: 851, column: 9, scope: !595)
!595 = distinct !DILexicalBlock(scope: !590, file: !24, line: 851, column: 9)
!596 = !DILocation(line: 851, column: 20, scope: !595)
!597 = !DILocation(line: 851, column: 30, scope: !595)
!598 = !DILocation(line: 851, column: 30, scope: !595, atomGroup: 1, atomRank: 2)
!599 = !DILocation(line: 851, column: 30, scope: !595, atomGroup: 1, atomRank: 1)
!600 = !DILocation(line: 852, column: 62, scope: !601)
!601 = distinct !DILexicalBlock(scope: !595, file: !24, line: 851, column: 35)
!602 = !DILocation(line: 852, column: 51, scope: !601)
!603 = !DILocation(line: 852, column: 31, scope: !601, atomGroup: 2, atomRank: 3)
!604 = !DILocation(line: 852, column: 31, scope: !601, atomGroup: 2, atomRank: 2)
!605 = !DILocation(line: 852, column: 9, scope: !601)
!606 = !DILocation(line: 852, column: 20, scope: !601)
!607 = !DILocation(line: 852, column: 29, scope: !601, atomGroup: 2, atomRank: 1)
!608 = !DILocation(line: 854, column: 9, scope: !609)
!609 = distinct !DILexicalBlock(scope: !590, file: !24, line: 854, column: 9)
!610 = !DILocation(line: 854, column: 20, scope: !609)
!611 = !DILocation(line: 853, column: 5, scope: !601)
!612 = !DILocation(line: 854, column: 30, scope: !609)
!613 = !DILocation(line: 854, column: 30, scope: !609, atomGroup: 3, atomRank: 2)
!614 = !DILocation(line: 854, column: 30, scope: !609, atomGroup: 3, atomRank: 1)
!615 = !DILocation(line: 855, column: 62, scope: !616)
!616 = distinct !DILexicalBlock(scope: !609, file: !24, line: 854, column: 35)
!617 = !DILocation(line: 855, column: 51, scope: !616)
!618 = !DILocation(line: 855, column: 31, scope: !616, atomGroup: 4, atomRank: 3)
!619 = !DILocation(line: 855, column: 31, scope: !616, atomGroup: 4, atomRank: 2)
!620 = !DILocation(line: 855, column: 9, scope: !616)
!621 = !DILocation(line: 855, column: 29, scope: !616, atomGroup: 4, atomRank: 1)
!622 = !DILocation(line: 857, column: 9, scope: !623)
!623 = distinct !DILexicalBlock(scope: !590, file: !24, line: 857, column: 9)
!624 = !DILocation(line: 857, column: 20, scope: !623)
!625 = !DILocation(line: 856, column: 5, scope: !616)
!626 = !DILocation(line: 857, column: 30, scope: !623)
!627 = !DILocation(line: 857, column: 30, scope: !623, atomGroup: 5, atomRank: 2)
!628 = !DILocation(line: 857, column: 30, scope: !623, atomGroup: 5, atomRank: 1)
!629 = !DILocation(line: 858, column: 62, scope: !630)
!630 = distinct !DILexicalBlock(scope: !623, file: !24, line: 857, column: 35)
!631 = !DILocation(line: 858, column: 51, scope: !630)
!632 = !DILocation(line: 858, column: 31, scope: !630, atomGroup: 6, atomRank: 3)
!633 = !DILocation(line: 858, column: 31, scope: !630, atomGroup: 6, atomRank: 2)
!634 = !DILocation(line: 858, column: 9, scope: !630)
!635 = !DILocation(line: 858, column: 29, scope: !630, atomGroup: 6, atomRank: 1)
!636 = !DILocation(line: 860, column: 9, scope: !637)
!637 = distinct !DILexicalBlock(scope: !590, file: !24, line: 860, column: 9)
!638 = !DILocation(line: 860, column: 20, scope: !637)
!639 = !DILocation(line: 859, column: 5, scope: !630)
!640 = !DILocation(line: 860, column: 30, scope: !637)
!641 = !DILocation(line: 860, column: 30, scope: !637, atomGroup: 7, atomRank: 2)
!642 = !DILocation(line: 860, column: 30, scope: !637, atomGroup: 7, atomRank: 1)
!643 = !DILocation(line: 861, column: 62, scope: !644)
!644 = distinct !DILexicalBlock(scope: !637, file: !24, line: 860, column: 35)
!645 = !DILocation(line: 861, column: 51, scope: !644)
!646 = !DILocation(line: 861, column: 31, scope: !644, atomGroup: 8, atomRank: 3)
!647 = !DILocation(line: 861, column: 31, scope: !644, atomGroup: 8, atomRank: 2)
!648 = !DILocation(line: 861, column: 9, scope: !644)
!649 = !DILocation(line: 861, column: 29, scope: !644, atomGroup: 8, atomRank: 1)
!650 = !DILocation(line: 863, column: 9, scope: !651)
!651 = distinct !DILexicalBlock(scope: !590, file: !24, line: 863, column: 9)
!652 = !DILocation(line: 863, column: 20, scope: !651)
!653 = !DILocation(line: 862, column: 5, scope: !644)
!654 = !DILocation(line: 863, column: 30, scope: !651)
!655 = !DILocation(line: 863, column: 30, scope: !651, atomGroup: 9, atomRank: 2)
!656 = !DILocation(line: 863, column: 30, scope: !651, atomGroup: 9, atomRank: 1)
!657 = !DILocation(line: 864, column: 62, scope: !658)
!658 = distinct !DILexicalBlock(scope: !651, file: !24, line: 863, column: 38)
!659 = !DILocation(line: 864, column: 51, scope: !658)
!660 = !DILocation(line: 864, column: 31, scope: !658, atomGroup: 10, atomRank: 3)
!661 = !DILocation(line: 864, column: 31, scope: !658, atomGroup: 10, atomRank: 2)
!662 = !DILocation(line: 864, column: 9, scope: !658)
!663 = !DILocation(line: 864, column: 29, scope: !658, atomGroup: 10, atomRank: 1)
!664 = !DILocation(line: 865, column: 5, scope: !658)
!665 = !DILocation(line: 866, column: 1, scope: !590, atomGroup: 11, atomRank: 1)
!666 = distinct !DISubprogram(name: "BtlScene_Draw", scope: !24, file: !24, line: 263, type: !25, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !667, keyInstructions: true)
!667 = !{!668}
!668 = !DILocalVariable(name: "first", arg: 1, scope: !666, file: !24, line: 263, type: !5)
!669 = !DILocation(line: 0, scope: !666)
!670 = !DILocation(line: 264, column: 37, scope: !666, atomGroup: 1, atomRank: 3)
!671 = !DILocation(line: 264, column: 37, scope: !666, atomGroup: 1, atomRank: 2)
!672 = !DILocation(line: 264, column: 5, scope: !666)
!673 = !DILocation(line: 264, column: 16, scope: !666)
!674 = !DILocation(line: 264, column: 29, scope: !666, atomGroup: 1, atomRank: 1)
!675 = !DILocation(line: 265, column: 9, scope: !676, atomGroup: 2, atomRank: 2)
!676 = distinct !DILexicalBlock(scope: !666, file: !24, line: 265, column: 9)
!677 = !DILocation(line: 265, column: 9, scope: !676, atomGroup: 2, atomRank: 1)
!678 = !DILocation(line: 266, column: 9, scope: !679)
!679 = distinct !DILexicalBlock(scope: !676, file: !24, line: 265, column: 16)
!680 = !DILocation(line: 267, column: 13, scope: !681)
!681 = distinct !DILexicalBlock(scope: !679, file: !24, line: 267, column: 13)
!682 = !DILocation(line: 267, column: 13, scope: !681, atomGroup: 3, atomRank: 2)
!683 = !DILocation(line: 267, column: 13, scope: !681, atomGroup: 3, atomRank: 1)
!684 = !DILocation(line: 269, column: 57, scope: !685)
!685 = distinct !DILexicalBlock(scope: !686, file: !24, line: 269, column: 13)
!686 = distinct !DILexicalBlock(scope: !681, file: !24, line: 267, column: 33)
!687 = !DILocation(line: 271, column: 13, scope: !686)
!688 = !DILocation(line: 272, column: 9, scope: !686)
!689 = !DILocation(line: 273, column: 9, scope: !679)
!690 = !DILocation(line: 274, column: 5, scope: !679)
!691 = !DILocation(line: 275, column: 5, scope: !666)
!692 = !DILocation(line: 276, column: 22, scope: !666)
!693 = !DILocation(line: 276, column: 33, scope: !666)
!694 = !DILocation(line: 276, column: 5, scope: !666)
!695 = !DILocation(line: 278, column: 43, scope: !696)
!696 = distinct !DILexicalBlock(scope: !666, file: !24, line: 278, column: 2)
!697 = !DILocation(line: 280, column: 1, scope: !666, atomGroup: 4, atomRank: 1)
!698 = !DISubprogram(name: "EftSurf_BuildPalettes", scope: !24, file: !24, line: 94, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = !DISubprogram(name: "BtlStage_IsReady", scope: !24, file: !24, line: 75, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubprogram(name: "Port_GroundChargePrepare", scope: !24, file: !24, line: 269, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubprogram(name: "EftVram_UploadAll", scope: !24, file: !24, line: 104, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!702 = !DISubprogram(name: "EftVram_Reset", scope: !24, file: !24, line: 105, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubprogram(name: "EftGfx_UpdateClipPlanes", scope: !24, file: !24, line: 92, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubprogram(name: "BtlTaskList_Draw", scope: !24, file: !24, line: 66, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!705 = !DISubprogram(name: "Port_GroundChargeDraw", scope: !24, file: !24, line: 278, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = distinct !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !24, file: !24, line: 283, type: !707, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !710, keyInstructions: true)
!707 = !DISubroutineType(types: !708)
!708 = !{!709, !5}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!710 = !{!711, !712}
!711 = !DILocalVariable(name: "idx", arg: 1, scope: !706, file: !24, line: 283, type: !5)
!712 = !DILocalVariable(name: "base", scope: !706, file: !24, line: 284, type: !4)
!713 = !DILocation(line: 0, scope: !706)
!714 = !DILocation(line: 284, column: 33, scope: !706)
!715 = !DILocation(line: 284, column: 33, scope: !706, atomGroup: 1, atomRank: 2)
!716 = !DILocation(line: 286, column: 71, scope: !706)
!717 = !DILocation(line: 286, column: 86, scope: !706)
!718 = !DILocation(line: 286, column: 63, scope: !706, atomGroup: 3, atomRank: 3)
!719 = !DILocation(line: 286, column: 12, scope: !706, atomGroup: 3, atomRank: 2)
!720 = !DILocation(line: 286, column: 5, scope: !706, atomGroup: 3, atomRank: 1)
!721 = distinct !DISubprogram(name: "BtlScene_GetPackEntry", scope: !24, file: !24, line: 290, type: !722, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !724, keyInstructions: true)
!722 = !DISubroutineType(types: !723)
!723 = !{!709, !709, !5}
!724 = !{!725, !726}
!725 = !DILocalVariable(name: "base", arg: 1, scope: !721, file: !24, line: 290, type: !709)
!726 = !DILocalVariable(name: "idx", arg: 2, scope: !721, file: !24, line: 290, type: !5)
!727 = !DILocation(line: 0, scope: !721)
!728 = !DILocation(line: 291, column: 36, scope: !721)
!729 = !DILocation(line: 291, column: 71, scope: !721)
!730 = !DILocation(line: 291, column: 86, scope: !721)
!731 = !DILocation(line: 291, column: 63, scope: !721, atomGroup: 1, atomRank: 3)
!732 = !DILocation(line: 291, column: 12, scope: !721, atomGroup: 1, atomRank: 2)
!733 = !DILocation(line: 291, column: 5, scope: !721, atomGroup: 1, atomRank: 1)
!734 = distinct !DISubprogram(name: "BtlScene_GetPackEntrySize", scope: !24, file: !24, line: 295, type: !735, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !737, keyInstructions: true)
!735 = !DISubroutineType(types: !736)
!736 = !{!5, !709, !5}
!737 = !{!738, !739}
!738 = !DILocalVariable(name: "base", arg: 1, scope: !734, file: !24, line: 295, type: !709)
!739 = !DILocalVariable(name: "idx", arg: 2, scope: !734, file: !24, line: 295, type: !5)
!740 = !DILocation(line: 0, scope: !734)
!741 = !DILocation(line: 296, column: 12, scope: !734)
!742 = !DILocation(line: 296, column: 28, scope: !734)
!743 = !DILocation(line: 296, column: 26, scope: !734, atomGroup: 1, atomRank: 2)
!744 = !DILocation(line: 296, column: 5, scope: !734, atomGroup: 1, atomRank: 1)
!745 = distinct !DISubprogram(name: "BtlScene_TestCharPackBit", scope: !24, file: !24, line: 303, type: !746, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !748, keyInstructions: true)
!746 = !DISubroutineType(types: !747)
!747 = !{!5, !5, !5}
!748 = !{!749, !750, !751, !752, !753}
!749 = !DILocalVariable(name: "side", arg: 1, scope: !745, file: !24, line: 303, type: !5)
!750 = !DILocalVariable(name: "bit", arg: 2, scope: !745, file: !24, line: 303, type: !5)
!751 = !DILocalVariable(name: "pack", scope: !745, file: !24, line: 304, type: !4)
!752 = !DILocalVariable(name: "mask", scope: !745, file: !24, line: 305, type: !11)
!753 = !DILocalVariable(name: "flags", scope: !745, file: !24, line: 306, type: !12)
!754 = !DILocation(line: 0, scope: !745)
!755 = !DILocalVariable(name: "side", arg: 1, scope: !756, file: !24, line: 312, type: !5)
!756 = distinct !DISubprogram(name: "BtlScene_GetCharPackEntry", scope: !24, file: !24, line: 312, type: !757, scopeLine: 312, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !759, keyInstructions: true)
!757 = !DISubroutineType(types: !758)
!758 = !{!709, !5, !5}
!759 = !{!755, !760, !761, !763}
!760 = !DILocalVariable(name: "idx", arg: 2, scope: !756, file: !24, line: 312, type: !5)
!761 = !DILocalVariable(name: "donor", scope: !762, file: !24, line: 316, type: !7)
!762 = distinct !DILexicalBlock(scope: !756, file: !24, line: 316, column: 5)
!763 = !DILocalVariable(name: "base", scope: !756, file: !24, line: 319, type: !4)
!764 = !DILocation(line: 0, scope: !756, inlinedAt: !765)
!765 = distinct !DILocation(line: 304, column: 33, scope: !745)
!766 = !DILocation(line: 316, column: 57, scope: !762, inlinedAt: !765, atomGroup: 1, atomRank: 2)
!767 = !DILocation(line: 0, scope: !762, inlinedAt: !765)
!768 = !DILocation(line: 317, column: 17, scope: !769, inlinedAt: !765, atomGroup: 2, atomRank: 1)
!769 = distinct !DILexicalBlock(scope: !762, file: !24, line: 317, column: 9)
!770 = !DILocation(line: 319, column: 33, scope: !756, inlinedAt: !765, atomGroup: 6, atomRank: 3)
!771 = !DILocation(line: 319, column: 33, scope: !756, inlinedAt: !765, atomGroup: 6, atomRank: 2)
!772 = !DILocation(line: 321, column: 14, scope: !773, inlinedAt: !765, atomGroup: 7, atomRank: 2)
!773 = distinct !DILexicalBlock(scope: !756, file: !24, line: 321, column: 9)
!774 = !DILocation(line: 321, column: 14, scope: !773, inlinedAt: !765, atomGroup: 7, atomRank: 1)
!775 = !DILocation(line: 322, column: 75, scope: !776, inlinedAt: !765)
!776 = distinct !DILexicalBlock(scope: !773, file: !24, line: 321, column: 20)
!777 = !DILocation(line: 322, column: 90, scope: !776, inlinedAt: !765)
!778 = !DILocation(line: 322, column: 67, scope: !776, inlinedAt: !765, atomGroup: 8, atomRank: 3)
!779 = !DILocation(line: 322, column: 16, scope: !776, inlinedAt: !765, atomGroup: 8, atomRank: 2)
!780 = !DILocation(line: 322, column: 9, scope: !776, inlinedAt: !765, atomGroup: 8, atomRank: 1)
!781 = !DILocation(line: 291, column: 36, scope: !721, inlinedAt: !782)
!782 = distinct !DILocation(line: 306, column: 57, scope: !745)
!783 = !DILocation(line: 305, column: 26, scope: !745)
!784 = !DILocation(line: 0, scope: !721, inlinedAt: !782)
!785 = !DILocation(line: 291, column: 71, scope: !721, inlinedAt: !782)
!786 = !DILocation(line: 291, column: 86, scope: !721, inlinedAt: !782)
!787 = !DILocation(line: 291, column: 63, scope: !721, inlinedAt: !782, atomGroup: 1, atomRank: 3)
!788 = !DILocation(line: 308, column: 13, scope: !745)
!789 = !DILocation(line: 308, column: 28, scope: !745, atomGroup: 5, atomRank: 2)
!790 = !DILocation(line: 308, column: 5, scope: !745, atomGroup: 5, atomRank: 1)
!791 = !DILocation(line: 0, scope: !756)
!792 = !DILocation(line: 316, column: 57, scope: !762, atomGroup: 1, atomRank: 2)
!793 = !DILocation(line: 0, scope: !762)
!794 = !DILocation(line: 317, column: 14, scope: !769, atomGroup: 2, atomRank: 2)
!795 = !DILocation(line: 317, column: 17, scope: !769, atomGroup: 2, atomRank: 1)
!796 = !DILocation(line: 319, column: 33, scope: !756, atomGroup: 6, atomRank: 3)
!797 = !DILocation(line: 319, column: 33, scope: !756, atomGroup: 6, atomRank: 2)
!798 = !DILocation(line: 321, column: 14, scope: !773, atomGroup: 7, atomRank: 2)
!799 = !DILocation(line: 321, column: 14, scope: !773, atomGroup: 7, atomRank: 1)
!800 = !DILocation(line: 322, column: 75, scope: !776)
!801 = !DILocation(line: 322, column: 90, scope: !776)
!802 = !DILocation(line: 322, column: 67, scope: !776, atomGroup: 8, atomRank: 3)
!803 = !DILocation(line: 322, column: 16, scope: !776, atomGroup: 8, atomRank: 2)
!804 = !DILocation(line: 322, column: 9, scope: !776, atomGroup: 8, atomRank: 1)
!805 = !DILocation(line: 325, column: 1, scope: !756, atomGroup: 10, atomRank: 1)
!806 = !DISubprogram(name: "Port_StoryTechniqueDonor", scope: !24, file: !24, line: 316, type: !807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!807 = !DISubroutineType(types: !808)
!808 = !{!7, !7}
!809 = !DISubprogram(name: "BtlCharApi_GetPlayerObjUnk58", scope: !24, file: !24, line: 110, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!810 = distinct !DISubprogram(name: "BtlScene_GetStageData", scope: !24, file: !24, line: 328, type: !96, scopeLine: 328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!811 = !DILocation(line: 329, column: 59, scope: !810)
!812 = !DILocation(line: 329, column: 12, scope: !810)
!813 = !DILocation(line: 329, column: 12, scope: !810, atomGroup: 1, atomRank: 2)
!814 = !DILocation(line: 329, column: 5, scope: !810, atomGroup: 1, atomRank: 1)
!815 = distinct !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !24, file: !24, line: 333, type: !96, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !816, keyInstructions: true)
!816 = !{!817, !818}
!817 = !DILocalVariable(name: "result", scope: !815, file: !24, line: 334, type: !5)
!818 = !DILocalVariable(name: "paused", scope: !815, file: !24, line: 335, type: !5)
!819 = !DILocation(line: 0, scope: !815)
!820 = !DILocation(line: 337, column: 9, scope: !821)
!821 = distinct !DILexicalBlock(scope: !815, file: !24, line: 337, column: 9)
!822 = !DILocation(line: 337, column: 27, scope: !821)
!823 = !DILocation(line: 337, column: 33, scope: !821)
!824 = !DILocation(line: 337, column: 33, scope: !821, atomGroup: 3, atomRank: 2)
!825 = !DILocation(line: 340, column: 9, scope: !826)
!826 = distinct !DILexicalBlock(scope: !815, file: !24, line: 340, column: 9)
!827 = !DILocation(line: 340, column: 9, scope: !826, atomGroup: 5, atomRank: 2)
!828 = !DILocation(line: 340, column: 9, scope: !826, atomGroup: 5, atomRank: 1)
!829 = !DILocation(line: 345, column: 5, scope: !815, atomGroup: 9, atomRank: 1)
!830 = !DISubprogram(name: "Battle_GetWork", scope: !95, file: !95, line: 263, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{!833}
!833 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !834, size: 64)
!834 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !95, line: 260, baseType: !835)
!835 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !95, line: 252, size: 53248, elements: !836)
!836 = !{!837, !935, !945, !973, !990, !991, !992}
!837 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !835, file: !95, line: 253, baseType: !838, size: 11584)
!838 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !95, line: 210, baseType: !839)
!839 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !95, line: 201, size: 11584, elements: !840)
!840 = !{!841, !845, !846, !859, !871, !872, !933, !934}
!841 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !839, file: !95, line: 202, baseType: !842, size: 32)
!842 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 32, elements: !843)
!843 = !{!844}
!844 = !DISubrange(count: 4)
!845 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !839, file: !95, line: 203, baseType: !5, size: 32, offset: 32)
!846 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !839, file: !95, line: 204, baseType: !847, size: 288, offset: 64)
!847 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !95, line: 189, baseType: !848)
!848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !95, line: 179, size: 288, elements: !849)
!849 = !{!850, !851, !852, !853, !854, !855, !856, !857, !858}
!850 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !848, file: !95, line: 180, baseType: !5, size: 32)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !848, file: !95, line: 181, baseType: !5, size: 32, offset: 32)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !848, file: !95, line: 182, baseType: !5, size: 32, offset: 64)
!853 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !848, file: !95, line: 183, baseType: !5, size: 32, offset: 96)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !848, file: !95, line: 184, baseType: !5, size: 32, offset: 128)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !848, file: !95, line: 185, baseType: !5, size: 32, offset: 160)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !848, file: !95, line: 186, baseType: !5, size: 32, offset: 192)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !848, file: !95, line: 187, baseType: !5, size: 32, offset: 224)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !848, file: !95, line: 188, baseType: !5, size: 32, offset: 256)
!859 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !839, file: !95, line: 205, baseType: !860, size: 1152, offset: 352)
!860 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !95, line: 198, baseType: !861)
!861 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !95, line: 192, size: 1152, elements: !862)
!862 = !{!863, !864, !865, !866, !867}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !861, file: !95, line: 193, baseType: !5, size: 32)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !861, file: !95, line: 194, baseType: !454, size: 64, offset: 32)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !861, file: !95, line: 195, baseType: !454, size: 64, offset: 96)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !861, file: !95, line: 196, baseType: !5, size: 32, offset: 160)
!867 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !861, file: !95, line: 197, baseType: !868, size: 960, offset: 192)
!868 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 960, elements: !869)
!869 = !{!870}
!870 = !DISubrange(count: 120)
!871 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !839, file: !95, line: 206, baseType: !5, size: 32, offset: 1504)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !839, file: !95, line: 207, baseType: !873, size: 9984, offset: 1536)
!873 = !DICompositeType(tag: DW_TAG_array_type, baseType: !874, size: 9984, elements: !455)
!874 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !95, line: 176, baseType: !875)
!875 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !95, line: 162, size: 4992, elements: !876)
!876 = !{!877, !878, !909, !910, !911, !912, !913, !914, !915, !923, !930, !931, !932}
!877 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !875, file: !95, line: 163, baseType: !5, size: 32)
!878 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !875, file: !95, line: 164, baseType: !879, size: 4000, offset: 32)
!879 = !DICompositeType(tag: DW_TAG_array_type, baseType: !880, size: 4000, elements: !907)
!880 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !95, line: 147, baseType: !881)
!881 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !95, line: 132, size: 800, elements: !882)
!882 = !{!883, !884, !885, !886, !887, !888, !898, !900, !901, !903, !905}
!883 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !881, file: !95, line: 133, baseType: !5, size: 32)
!884 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !881, file: !95, line: 134, baseType: !5, size: 32, offset: 32)
!885 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !881, file: !95, line: 135, baseType: !5, size: 32, offset: 64)
!886 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !881, file: !95, line: 136, baseType: !5, size: 32, offset: 96)
!887 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !881, file: !95, line: 137, baseType: !13, size: 32, offset: 128)
!888 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !881, file: !95, line: 138, baseType: !889, size: 128, offset: 160)
!889 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !95, line: 129, baseType: !890)
!890 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !95, line: 127, size: 128, elements: !891)
!891 = !{!892}
!892 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !890, file: !95, line: 128, baseType: !893, size: 128)
!893 = !DICompositeType(tag: DW_TAG_array_type, baseType: !894, size: 128, elements: !896)
!894 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !895)
!895 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!896 = !{!897}
!897 = !DISubrange(count: 8)
!898 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !881, file: !95, line: 139, baseType: !899, size: 256, offset: 288)
!899 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 256, elements: !896)
!900 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !881, file: !95, line: 141, baseType: !5, size: 32, offset: 544)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !881, file: !95, line: 143, baseType: !902, size: 128, offset: 576)
!902 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !843)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !881, file: !95, line: 144, baseType: !904, size: 32, offset: 704)
!904 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !881, file: !95, line: 146, baseType: !906, size: 64, offset: 736)
!906 = !DICompositeType(tag: DW_TAG_array_type, baseType: !904, size: 64, elements: !455)
!907 = !{!908}
!908 = !DISubrange(count: 5)
!909 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !875, file: !95, line: 165, baseType: !5, size: 32, offset: 4032)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !875, file: !95, line: 166, baseType: !5, size: 32, offset: 4064)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !875, file: !95, line: 167, baseType: !5, size: 32, offset: 4096)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !875, file: !95, line: 168, baseType: !5, size: 32, offset: 4128)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !875, file: !95, line: 169, baseType: !5, size: 32, offset: 4160)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !875, file: !95, line: 170, baseType: !5, size: 32, offset: 4192)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !875, file: !95, line: 171, baseType: !916, size: 512, offset: 4224)
!916 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !95, line: 159, baseType: !917)
!917 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !95, line: 157, size: 512, elements: !918)
!918 = !{!919}
!919 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !917, file: !95, line: 158, baseType: !920, size: 512)
!920 = !DICompositeType(tag: DW_TAG_array_type, baseType: !921, size: 512, elements: !896)
!921 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !922)
!922 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !875, file: !95, line: 172, baseType: !924, size: 96, offset: 4736)
!924 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !95, line: 154, baseType: !925)
!925 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !95, line: 150, size: 96, elements: !926)
!926 = !{!927, !928, !929}
!927 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !925, file: !95, line: 151, baseType: !5, size: 32)
!928 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !925, file: !95, line: 152, baseType: !5, size: 32, offset: 32)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !925, file: !95, line: 153, baseType: !5, size: 32, offset: 64)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !875, file: !95, line: 173, baseType: !924, size: 96, offset: 4832)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !875, file: !95, line: 174, baseType: !5, size: 32, offset: 4928)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !875, file: !95, line: 175, baseType: !5, size: 32, offset: 4960)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !839, file: !95, line: 208, baseType: !5, size: 32, offset: 11520)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !839, file: !95, line: 209, baseType: !5, size: 32, offset: 11552)
!935 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !835, file: !95, line: 254, baseType: !936, size: 40064, offset: 11584)
!936 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !95, line: 217, baseType: !937)
!937 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !95, line: 213, size: 40064, elements: !938)
!938 = !{!939, !940, !941}
!939 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !937, file: !95, line: 214, baseType: !5, size: 32)
!940 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !937, file: !95, line: 215, baseType: !5, size: 32, offset: 32)
!941 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !937, file: !95, line: 216, baseType: !942, size: 40000, offset: 64)
!942 = !DICompositeType(tag: DW_TAG_array_type, baseType: !880, size: 40000, elements: !943)
!943 = !{!944}
!944 = !DISubrange(count: 50)
!945 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !835, file: !95, line: 255, baseType: !946, size: 576, offset: 51648)
!946 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !95, line: 233, baseType: !947)
!947 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !95, line: 221, size: 576, elements: !948)
!948 = !{!949, !950, !951, !952, !953, !954, !955, !956, !957, !959, !972}
!949 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !947, file: !95, line: 222, baseType: !5, size: 32)
!950 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !947, file: !95, line: 223, baseType: !5, size: 32, offset: 32)
!951 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !947, file: !95, line: 224, baseType: !5, size: 32, offset: 64)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !947, file: !95, line: 225, baseType: !5, size: 32, offset: 96)
!953 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !947, file: !95, line: 226, baseType: !921, size: 64, offset: 128)
!954 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !947, file: !95, line: 227, baseType: !5, size: 32, offset: 192)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !947, file: !95, line: 228, baseType: !454, size: 64, offset: 224)
!956 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !947, file: !95, line: 229, baseType: !454, size: 64, offset: 288)
!957 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !947, file: !95, line: 230, baseType: !958, size: 64, offset: 352)
!958 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !455)
!959 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !947, file: !95, line: 231, baseType: !960, size: 128, offset: 416)
!960 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !95, line: 124, baseType: !961)
!961 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !95, line: 116, size: 128, elements: !962)
!962 = !{!963, !964, !967, !968, !969, !970, !971}
!963 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !961, file: !95, line: 117, baseType: !11, size: 32)
!964 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !961, file: !95, line: 118, baseType: !965, size: 16, offset: 32)
!965 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !966)
!966 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !961, file: !95, line: 119, baseType: !965, size: 16, offset: 48)
!968 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !961, file: !95, line: 120, baseType: !965, size: 16, offset: 64)
!969 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !961, file: !95, line: 121, baseType: !965, size: 16, offset: 80)
!970 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !961, file: !95, line: 122, baseType: !965, size: 16, offset: 96)
!971 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !961, file: !95, line: 123, baseType: !965, size: 16, offset: 112)
!972 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !947, file: !95, line: 232, baseType: !5, size: 32, offset: 544)
!973 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !835, file: !95, line: 256, baseType: !974, size: 896, offset: 52224)
!974 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !95, line: 249, baseType: !975)
!975 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !95, line: 243, size: 896, elements: !976)
!976 = !{!977, !978, !979, !988, !989}
!977 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !975, file: !95, line: 244, baseType: !5, size: 32)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !975, file: !95, line: 245, baseType: !5, size: 32, offset: 32)
!979 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !975, file: !95, line: 246, baseType: !980, size: 768, offset: 64)
!980 = !DICompositeType(tag: DW_TAG_array_type, baseType: !981, size: 768, elements: !455)
!981 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !95, line: 240, baseType: !982)
!982 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !95, line: 236, size: 384, elements: !983)
!983 = !{!984, !986, !987}
!984 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !982, file: !95, line: 237, baseType: !985, size: 128)
!985 = !DICompositeType(tag: DW_TAG_array_type, baseType: !921, size: 128, elements: !455)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !982, file: !95, line: 238, baseType: !985, size: 128, offset: 128)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !982, file: !95, line: 239, baseType: !985, size: 128, offset: 256)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !975, file: !95, line: 247, baseType: !5, size: 32, offset: 832)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !975, file: !95, line: 248, baseType: !5, size: 32, offset: 864)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !835, file: !95, line: 257, baseType: !921, size: 64, offset: 53120)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !835, file: !95, line: 258, baseType: !5, size: 32, offset: 53184)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !835, file: !95, line: 259, baseType: !5, size: 32, offset: 53216)
!993 = distinct !DISubprogram(name: "BtlScene_IsCharStopped", scope: !24, file: !24, line: 349, type: !262, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !994, keyInstructions: true)
!994 = !{!995, !996, !997}
!995 = !DILocalVariable(name: "objId", arg: 1, scope: !993, file: !24, line: 349, type: !5)
!996 = !DILocalVariable(name: "paused", scope: !993, file: !24, line: 350, type: !5)
!997 = !DILocalVariable(name: "result", scope: !993, file: !24, line: 351, type: !5)
!998 = !DILocation(line: 0, scope: !993)
!999 = !DILocation(line: 351, column: 18, scope: !993)
!1000 = !DILocation(line: 351, column: 45, scope: !993, atomGroup: 2, atomRank: 3)
!1001 = !DILocation(line: 353, column: 9, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !993, file: !24, line: 353, column: 9)
!1003 = !DILocation(line: 353, column: 27, scope: !1002)
!1004 = !DILocation(line: 353, column: 33, scope: !1002)
!1005 = !DILocation(line: 353, column: 33, scope: !1002, atomGroup: 3, atomRank: 2)
!1006 = !DILocation(line: 353, column: 33, scope: !1002, atomGroup: 3, atomRank: 1)
!1007 = !DILocation(line: 356, column: 5, scope: !993, atomGroup: 6, atomRank: 1)
!1008 = !DISubprogram(name: "BtlCharApi_IsFrozen", scope: !24, file: !24, line: 112, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1009 = distinct !DISubprogram(name: "BtlScene_IsAnyCharStopped", scope: !24, file: !24, line: 360, type: !96, scopeLine: 360, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1010, keyInstructions: true)
!1010 = !{!1011}
!1011 = !DILocalVariable(name: "result", scope: !1009, file: !24, line: 361, type: !5)
!1012 = !DILocation(line: 361, column: 18, scope: !1009)
!1013 = !DILocation(line: 0, scope: !1009)
!1014 = !DILocation(line: 367, column: 13, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !1016, file: !24, line: 367, column: 13)
!1016 = distinct !DILexicalBlock(scope: !1009, file: !24, line: 364, column: 5)
!1017 = !DILocation(line: 367, column: 32, scope: !1015, atomGroup: 2, atomRank: 2)
!1018 = !DILocation(line: 367, column: 32, scope: !1015, atomGroup: 2, atomRank: 1)
!1019 = !DILocation(line: 368, column: 20, scope: !1020)
!1020 = distinct !DILexicalBlock(scope: !1015, file: !24, line: 367, column: 37)
!1021 = !DILocation(line: 368, column: 20, scope: !1020, atomGroup: 4, atomRank: 2)
!1022 = !DILocation(line: 368, column: 42, scope: !1020, atomGroup: 4, atomRank: 1)
!1023 = !DILocation(line: 368, column: 46, scope: !1020)
!1024 = !DILocation(line: 368, column: 64, scope: !1020)
!1025 = !DILocation(line: 368, column: 42, scope: !1020, atomGroup: 3, atomRank: 2)
!1026 = !DILocation(line: 368, column: 42, scope: !1020)
!1027 = !DILocation(line: 372, column: 9, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1009, file: !24, line: 372, column: 9)
!1029 = !DILocation(line: 372, column: 27, scope: !1028)
!1030 = !DILocation(line: 375, column: 9, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1009, file: !24, line: 375, column: 9)
!1032 = !DILocation(line: 375, column: 9, scope: !1031, atomGroup: 7, atomRank: 2)
!1033 = !DILocation(line: 375, column: 9, scope: !1031, atomGroup: 7, atomRank: 1)
!1034 = !DILocation(line: 372, column: 33, scope: !1028)
!1035 = !DILocation(line: 372, column: 33, scope: !1028, atomGroup: 5, atomRank: 2)
!1036 = !DILocation(line: 361, column: 41, scope: !1009, atomGroup: 1, atomRank: 3)
!1037 = !DILocation(line: 377, column: 16, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1031, file: !24, line: 377, column: 16)
!1039 = !DILocation(line: 377, column: 16, scope: !1038, atomGroup: 9, atomRank: 2)
!1040 = !DILocation(line: 377, column: 16, scope: !1038, atomGroup: 9, atomRank: 1)
!1041 = !DILocation(line: 381, column: 1, scope: !1009, atomGroup: 12, atomRank: 1)
!1042 = !DISubprogram(name: "BtlCharApi_AnyFrozen", scope: !24, file: !24, line: 113, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = !DISubprogram(name: "BtlChar_GetCount", scope: !24, file: !24, line: 365, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DISubprogram(name: "Port_WatchedStopped", scope: !24, file: !24, line: 366, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !24, file: !24, line: 114, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1046 = distinct !DISubprogram(name: "BtlScene_GetCharCount", scope: !24, file: !24, line: 389, type: !96, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1047 = !DILocation(line: 390, column: 12, scope: !1046, atomGroup: 1, atomRank: 2)
!1048 = !DILocation(line: 390, column: 5, scope: !1046, atomGroup: 1, atomRank: 1)
!1049 = distinct !DISubprogram(name: "BtlScene_IsSecondView", scope: !24, file: !24, line: 394, type: !96, scopeLine: 394, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1050 = !DILocation(line: 395, column: 12, scope: !1049)
!1051 = !DILocation(line: 395, column: 23, scope: !1049)
!1052 = !DILocation(line: 395, column: 23, scope: !1049, atomGroup: 1, atomRank: 2)
!1053 = !DILocation(line: 395, column: 5, scope: !1049, atomGroup: 1, atomRank: 1)
!1054 = distinct !DISubprogram(name: "BtlScene_IsCharInView", scope: !24, file: !24, line: 403, type: !262, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1055, keyInstructions: true)
!1055 = !{!1056}
!1056 = !DILocalVariable(name: "objId", arg: 1, scope: !1054, file: !24, line: 403, type: !5)
!1057 = !DILocation(line: 0, scope: !1054)
!1058 = !DILocation(line: 404, column: 9, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1054, file: !24, line: 404, column: 9)
!1060 = !DILocation(line: 404, column: 9, scope: !1059, atomGroup: 1, atomRank: 2)
!1061 = !DILocation(line: 404, column: 9, scope: !1059, atomGroup: 1, atomRank: 1)
!1062 = !DILocation(line: 466, column: 10, scope: !1063, inlinedAt: !1065)
!1063 = distinct !DILexicalBlock(scope: !1064, file: !24, line: 466, column: 9)
!1064 = distinct !DISubprogram(name: "BtlScene_IsSingleView", scope: !24, file: !24, line: 465, type: !96, scopeLine: 465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1065 = distinct !DILocation(line: 405, column: 13, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1067, file: !24, line: 405, column: 13)
!1067 = distinct !DILexicalBlock(scope: !1059, file: !24, line: 404, column: 33)
!1068 = !DILocation(line: 466, column: 10, scope: !1063, inlinedAt: !1065, atomGroup: 1, atomRank: 2)
!1069 = !DILocation(line: 466, column: 9, scope: !1063, inlinedAt: !1065, atomGroup: 1, atomRank: 1)
!1070 = !DILocation(line: 469, column: 12, scope: !1064, inlinedAt: !1065)
!1071 = !DILocation(line: 469, column: 23, scope: !1064, inlinedAt: !1065)
!1072 = !DILocation(line: 469, column: 23, scope: !1064, inlinedAt: !1065, atomGroup: 3, atomRank: 2)
!1073 = !DILocation(line: 405, column: 13, scope: !1066, atomGroup: 2, atomRank: 2)
!1074 = !DILocation(line: 405, column: 13, scope: !1066, atomGroup: 2, atomRank: 1)
!1075 = !DILocation(line: 406, column: 17, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !1077, file: !24, line: 406, column: 17)
!1077 = distinct !DILexicalBlock(scope: !1066, file: !24, line: 405, column: 38)
!1078 = !DILocation(line: 406, column: 17, scope: !1076, atomGroup: 3, atomRank: 2)
!1079 = !DILocation(line: 406, column: 17, scope: !1076, atomGroup: 3, atomRank: 1)
!1080 = !DILocation(line: 416, column: 17, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1077, file: !24, line: 416, column: 17)
!1082 = !DILocation(line: 416, column: 32, scope: !1081, atomGroup: 5, atomRank: 2)
!1083 = !DILocation(line: 416, column: 37, scope: !1081, atomGroup: 5, atomRank: 1)
!1084 = !DILocation(line: 416, column: 40, scope: !1081)
!1085 = !DILocation(line: 416, column: 65, scope: !1081, atomGroup: 6, atomRank: 2)
!1086 = !DILocation(line: 416, column: 37, scope: !1081, atomGroup: 6, atomRank: 1)
!1087 = !DILocation(line: 417, column: 33, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1081, file: !24, line: 416, column: 70)
!1089 = !DILocation(line: 417, column: 30, scope: !1088, atomGroup: 7, atomRank: 3)
!1090 = !DILocation(line: 417, column: 30, scope: !1088, atomGroup: 7, atomRank: 2)
!1091 = !DILocation(line: 417, column: 17, scope: !1088, atomGroup: 7, atomRank: 1)
!1092 = !DILocation(line: 420, column: 20, scope: !1077, atomGroup: 8, atomRank: 2)
!1093 = !DILocation(line: 420, column: 13, scope: !1077, atomGroup: 8, atomRank: 1)
!1094 = !DILocation(line: 395, column: 23, scope: !1049, inlinedAt: !1095)
!1095 = distinct !DILocation(line: 422, column: 16, scope: !1067)
!1096 = !DILocation(line: 395, column: 23, scope: !1049, inlinedAt: !1095, atomGroup: 1, atomRank: 2)
!1097 = !DILocation(line: 422, column: 40, scope: !1067, atomGroup: 9, atomRank: 3)
!1098 = !DILocation(line: 422, column: 40, scope: !1067, atomGroup: 9, atomRank: 2)
!1099 = !DILocation(line: 422, column: 9, scope: !1067, atomGroup: 9, atomRank: 1)
!1100 = !DILocation(line: 424, column: 12, scope: !1054, atomGroup: 10, atomRank: 2)
!1101 = !DILocation(line: 424, column: 5, scope: !1054, atomGroup: 10, atomRank: 1)
!1102 = !DILocation(line: 425, column: 1, scope: !1054, atomGroup: 11, atomRank: 1)
!1103 = !DILocation(line: 466, column: 10, scope: !1063)
!1104 = !DILocation(line: 466, column: 10, scope: !1063, atomGroup: 1, atomRank: 2)
!1105 = !DILocation(line: 466, column: 9, scope: !1063, atomGroup: 1, atomRank: 1)
!1106 = !DILocation(line: 469, column: 12, scope: !1064)
!1107 = !DILocation(line: 469, column: 23, scope: !1064)
!1108 = !DILocation(line: 469, column: 23, scope: !1064, atomGroup: 3, atomRank: 2)
!1109 = !DILocation(line: 469, column: 5, scope: !1064, atomGroup: 3, atomRank: 1)
!1110 = !DILocation(line: 0, scope: !1064)
!1111 = !DILocation(line: 470, column: 1, scope: !1064, atomGroup: 4, atomRank: 1)
!1112 = !DISubprogram(name: "EftCam_IsActive", scope: !24, file: !24, line: 90, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1113 = !DISubprogram(name: "Port_NetView", scope: !24, file: !24, line: 400, type: !1114, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1114 = !DISubroutineType(types: !1115)
!1115 = !{!7}
!1116 = !DISubprogram(name: "BtlCam_GetPriorityView", scope: !24, file: !24, line: 401, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1117 = !DISubprogram(name: "BtlCharApi_IsCamShown", scope: !24, file: !24, line: 119, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1118 = distinct !DISubprogram(name: "BtlScene_IsStageFlagOn", scope: !24, file: !24, line: 428, type: !96, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1119, keyInstructions: true)
!1119 = !{!1120}
!1120 = !DILocalVariable(name: "p", scope: !1118, file: !24, line: 429, type: !8)
!1121 = !DILocation(line: 431, column: 13, scope: !1118, atomGroup: 1, atomRank: 2)
!1122 = !DILocation(line: 431, column: 5, scope: !1118, atomGroup: 1, atomRank: 1)
!1123 = !DILocation(line: 441, column: 13, scope: !1124, atomGroup: 3, atomRank: 3)
!1124 = distinct !DILexicalBlock(scope: !1118, file: !24, line: 431, column: 32)
!1125 = !DILocation(line: 441, column: 13, scope: !1124, atomGroup: 3, atomRank: 2)
!1126 = !DILocation(line: 0, scope: !1118)
!1127 = !DILocation(line: 442, column: 15, scope: !1128, atomGroup: 4, atomRank: 2)
!1128 = distinct !DILexicalBlock(scope: !1124, file: !24, line: 442, column: 13)
!1129 = !DILocation(line: 442, column: 15, scope: !1128, atomGroup: 4, atomRank: 1)
!1130 = !DILocation(line: 443, column: 20, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1128, file: !24, line: 442, column: 21)
!1132 = !DILocation(line: 443, column: 28, scope: !1131, atomGroup: 5, atomRank: 3)
!1133 = !DILocation(line: 443, column: 28, scope: !1131, atomGroup: 5, atomRank: 2)
!1134 = !DILocation(line: 443, column: 13, scope: !1131, atomGroup: 5, atomRank: 1)
!1135 = !DILocation(line: 0, scope: !1124)
!1136 = !DILocation(line: 447, column: 1, scope: !1118, atomGroup: 7, atomRank: 1)
!1137 = !DISubprogram(name: "Battle_GetStage", scope: !1138, file: !1138, line: 161, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1138 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!1139 = !DISubprogram(name: "StgTint_GetWork", scope: !24, file: !24, line: 123, type: !1140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1140 = !DISubroutineType(types: !1141)
!1141 = !{!1142}
!1142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!1143 = distinct !DISubprogram(name: "BtlScene_GetStageFlag", scope: !24, file: !24, line: 450, type: !96, scopeLine: 450, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1144, keyInstructions: true)
!1144 = !{!1145}
!1145 = !DILocalVariable(name: "p", scope: !1143, file: !24, line: 451, type: !8)
!1146 = !DILocation(line: 451, column: 29, scope: !1143, atomGroup: 1, atomRank: 3)
!1147 = !DILocation(line: 451, column: 29, scope: !1143, atomGroup: 1, atomRank: 2)
!1148 = !DILocation(line: 0, scope: !1143)
!1149 = !DILocation(line: 453, column: 11, scope: !1150, atomGroup: 2, atomRank: 2)
!1150 = distinct !DILexicalBlock(scope: !1143, file: !24, line: 453, column: 9)
!1151 = !DILocation(line: 453, column: 11, scope: !1150, atomGroup: 2, atomRank: 1)
!1152 = !DILocation(line: 454, column: 16, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1150, file: !24, line: 453, column: 17)
!1154 = !DILocation(line: 454, column: 24, scope: !1153, atomGroup: 3, atomRank: 3)
!1155 = !DILocation(line: 454, column: 24, scope: !1153, atomGroup: 3, atomRank: 2)
!1156 = !DILocation(line: 454, column: 9, scope: !1153, atomGroup: 3, atomRank: 1)
!1157 = !DILocation(line: 457, column: 1, scope: !1143, atomGroup: 5, atomRank: 1)
!1158 = distinct !DISubprogram(name: "BtlScene_FreeLayer0", scope: !24, file: !24, line: 473, type: !81, scopeLine: 473, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1159 = !DILocation(line: 474, column: 5, scope: !1158)
!1160 = !DILocation(line: 475, column: 18, scope: !1158)
!1161 = !DILocation(line: 475, column: 29, scope: !1158)
!1162 = !DILocation(line: 475, column: 5, scope: !1158)
!1163 = !DILocation(line: 476, column: 5, scope: !1158)
!1164 = !DILocation(line: 476, column: 16, scope: !1158)
!1165 = !DILocation(line: 476, column: 25, scope: !1158, atomGroup: 1, atomRank: 1)
!1166 = !DILocation(line: 477, column: 5, scope: !1158)
!1167 = !DILocation(line: 478, column: 1, scope: !1158, atomGroup: 2, atomRank: 1)
!1168 = !DISubprogram(name: "BtlPool_SetCurrent", scope: !104, file: !104, line: 48, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubprogram(name: "BtlTask_Kill", scope: !24, file: !24, line: 73, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1170 = !DISubprogram(name: "BtlPool_Reset", scope: !104, file: !104, line: 47, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1171 = distinct !DISubprogram(name: "BtlScene_CreateLayer0", scope: !24, file: !24, line: 481, type: !81, scopeLine: 481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1172 = !DILocation(line: 482, column: 9, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1171, file: !24, line: 482, column: 9)
!1174 = !DILocation(line: 482, column: 20, scope: !1173)
!1175 = !DILocation(line: 482, column: 29, scope: !1173, atomGroup: 1, atomRank: 2)
!1176 = !DILocation(line: 482, column: 29, scope: !1173, atomGroup: 1, atomRank: 1)
!1177 = !DILocation(line: 483, column: 62, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1173, file: !24, line: 482, column: 35)
!1179 = !DILocation(line: 483, column: 51, scope: !1178)
!1180 = !DILocation(line: 483, column: 31, scope: !1178, atomGroup: 2, atomRank: 3)
!1181 = !DILocation(line: 483, column: 31, scope: !1178, atomGroup: 2, atomRank: 2)
!1182 = !DILocation(line: 483, column: 9, scope: !1178)
!1183 = !DILocation(line: 483, column: 20, scope: !1178)
!1184 = !DILocation(line: 483, column: 29, scope: !1178, atomGroup: 2, atomRank: 1)
!1185 = !DILocation(line: 484, column: 5, scope: !1178)
!1186 = !DILocation(line: 485, column: 1, scope: !1171, atomGroup: 3, atomRank: 1)
!1187 = !DISubprogram(name: "BtlTaskList_AddHead", scope: !24, file: !24, line: 71, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = distinct !DISubprogram(name: "BtlScene_GetGroup", scope: !24, file: !24, line: 488, type: !1189, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1189 = !DISubroutineType(types: !1190)
!1190 = !{!87}
!1191 = !DILocation(line: 489, column: 12, scope: !1188)
!1192 = !DILocation(line: 489, column: 23, scope: !1188)
!1193 = !DILocation(line: 489, column: 23, scope: !1188, atomGroup: 1, atomRank: 3)
!1194 = !DILocation(line: 489, column: 12, scope: !1188, atomGroup: 1, atomRank: 2)
!1195 = !DILocation(line: 489, column: 5, scope: !1188, atomGroup: 1, atomRank: 1)
!1196 = distinct !DISubprogram(name: "BtlScene_FreeCharLayer2", scope: !24, file: !24, line: 493, type: !25, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1197, keyInstructions: true)
!1197 = !{!1198}
!1198 = !DILocalVariable(name: "chr", arg: 1, scope: !1196, file: !24, line: 493, type: !5)
!1199 = !DILocation(line: 0, scope: !1196)
!1200 = !DILocation(line: 494, column: 5, scope: !1196)
!1201 = !DILocation(line: 495, column: 1, scope: !1196, atomGroup: 1, atomRank: 1)
!1202 = !DISubprogram(name: "EftChar_Kill", scope: !24, file: !24, line: 98, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1203 = distinct !DISubprogram(name: "BtlScene_CreateCharLayer2", scope: !24, file: !24, line: 498, type: !25, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1204, keyInstructions: true)
!1204 = !{!1205}
!1205 = !DILocalVariable(name: "chr", arg: 1, scope: !1203, file: !24, line: 498, type: !5)
!1206 = !DILocation(line: 0, scope: !1203)
!1207 = !DILocation(line: 499, column: 5, scope: !1203)
!1208 = !DILocation(line: 500, column: 1, scope: !1203, atomGroup: 1, atomRank: 1)
!1209 = !DISubprogram(name: "EftChar_Create", scope: !24, file: !24, line: 99, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1210 = distinct !DISubprogram(name: "BtlScene_FreeChar", scope: !24, file: !24, line: 503, type: !25, scopeLine: 503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1211, keyInstructions: true)
!1211 = !{!1212}
!1212 = !DILocalVariable(name: "chr", arg: 1, scope: !1210, file: !24, line: 503, type: !5)
!1213 = !DILocation(line: 0, scope: !1210)
!1214 = !DILocation(line: 0, scope: !1196, inlinedAt: !1215)
!1215 = distinct !DILocation(line: 504, column: 5, scope: !1210)
!1216 = !DILocation(line: 494, column: 5, scope: !1196, inlinedAt: !1215)
!1217 = !DILocation(line: 505, column: 5, scope: !1210)
!1218 = !DILocation(line: 506, column: 1, scope: !1210, atomGroup: 1, atomRank: 1)
!1219 = !DISubprogram(name: "EftShot_DestroyChar", scope: !24, file: !24, line: 96, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = distinct !DISubprogram(name: "BtlScene_CreateChar", scope: !24, file: !24, line: 509, type: !25, scopeLine: 509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1221, keyInstructions: true)
!1221 = !{!1222}
!1222 = !DILocalVariable(name: "chr", arg: 1, scope: !1220, file: !24, line: 509, type: !5)
!1223 = !DILocation(line: 0, scope: !1220)
!1224 = !DILocation(line: 510, column: 5, scope: !1220)
!1225 = !DILocation(line: 0, scope: !1203, inlinedAt: !1226)
!1226 = distinct !DILocation(line: 511, column: 5, scope: !1220)
!1227 = !DILocation(line: 499, column: 5, scope: !1203, inlinedAt: !1226)
!1228 = !DILocation(line: 512, column: 1, scope: !1220, atomGroup: 1, atomRank: 1)
!1229 = !DISubprogram(name: "EftShot_CreateChar", scope: !24, file: !24, line: 97, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1230 = distinct !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !24, file: !24, line: 515, type: !746, scopeLine: 515, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1231, keyInstructions: true)
!1231 = !{!1232, !1233, !1234}
!1232 = !DILocalVariable(name: "objId", arg: 1, scope: !1230, file: !24, line: 515, type: !5)
!1233 = !DILocalVariable(name: "kind", arg: 2, scope: !1230, file: !24, line: 515, type: !5)
!1234 = !DILocalVariable(name: "result", scope: !1230, file: !24, line: 516, type: !5)
!1235 = !DILocation(line: 0, scope: !1230)
!1236 = !DILocation(line: 518, column: 5, scope: !1230, atomGroup: 2, atomRank: 1)
!1237 = !DILocation(line: 520, column: 13, scope: !1238)
!1238 = distinct !DILexicalBlock(scope: !1239, file: !24, line: 520, column: 13)
!1239 = distinct !DILexicalBlock(scope: !1230, file: !24, line: 518, column: 19)
!1240 = !DILocation(line: 520, column: 13, scope: !1238, atomGroup: 3, atomRank: 1)
!1241 = !DILocation(line: 0, scope: !993, inlinedAt: !1242)
!1242 = distinct !DILocation(line: 525, column: 13, scope: !1243)
!1243 = distinct !DILexicalBlock(scope: !1239, file: !24, line: 525, column: 13)
!1244 = !DILocation(line: 351, column: 18, scope: !993, inlinedAt: !1242)
!1245 = !DILocation(line: 351, column: 45, scope: !993, inlinedAt: !1242, atomGroup: 2, atomRank: 3)
!1246 = !DILocation(line: 353, column: 9, scope: !1002, inlinedAt: !1242)
!1247 = !DILocation(line: 353, column: 27, scope: !1002, inlinedAt: !1242)
!1248 = !DILocation(line: 353, column: 33, scope: !1002, inlinedAt: !1242)
!1249 = !DILocation(line: 353, column: 33, scope: !1002, inlinedAt: !1242, atomGroup: 3, atomRank: 2)
!1250 = !DILocation(line: 525, column: 13, scope: !1243, atomGroup: 6, atomRank: 1)
!1251 = !DILocation(line: 0, scope: !815, inlinedAt: !1252)
!1252 = distinct !DILocation(line: 530, column: 13, scope: !1253)
!1253 = distinct !DILexicalBlock(scope: !1239, file: !24, line: 530, column: 13)
!1254 = !DILocation(line: 337, column: 9, scope: !821, inlinedAt: !1252)
!1255 = !DILocation(line: 337, column: 27, scope: !821, inlinedAt: !1252)
!1256 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1252)
!1257 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1252, atomGroup: 3, atomRank: 2)
!1258 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1252)
!1259 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1252, atomGroup: 5, atomRank: 2)
!1260 = !DILocation(line: 530, column: 13, scope: !1253, atomGroup: 9, atomRank: 1)
!1261 = !DILocation(line: 0, scope: !815, inlinedAt: !1262)
!1262 = distinct !DILocation(line: 535, column: 13, scope: !1263)
!1263 = distinct !DILexicalBlock(scope: !1239, file: !24, line: 535, column: 13)
!1264 = !DILocation(line: 337, column: 9, scope: !821, inlinedAt: !1262)
!1265 = !DILocation(line: 337, column: 27, scope: !821, inlinedAt: !1262)
!1266 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1262)
!1267 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1262, atomGroup: 3, atomRank: 2)
!1268 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1262)
!1269 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1262, atomGroup: 5, atomRank: 2)
!1270 = !DILocation(line: 535, column: 13, scope: !1263, atomGroup: 12, atomRank: 1)
!1271 = !DILocation(line: 0, scope: !815, inlinedAt: !1272)
!1272 = distinct !DILocation(line: 540, column: 13, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1239, file: !24, line: 540, column: 13)
!1274 = !DILocation(line: 337, column: 9, scope: !821, inlinedAt: !1272)
!1275 = !DILocation(line: 337, column: 27, scope: !821, inlinedAt: !1272)
!1276 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1272)
!1277 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1272, atomGroup: 3, atomRank: 2)
!1278 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1272)
!1279 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1272, atomGroup: 5, atomRank: 2)
!1280 = !DILocation(line: 540, column: 13, scope: !1273, atomGroup: 15, atomRank: 2)
!1281 = !DILocation(line: 540, column: 13, scope: !1273, atomGroup: 15, atomRank: 1)
!1282 = !DILocation(line: 542, column: 20, scope: !1283)
!1283 = distinct !DILexicalBlock(scope: !1273, file: !24, line: 542, column: 20)
!1284 = !DILocation(line: 542, column: 20, scope: !1283, atomGroup: 17, atomRank: 2)
!1285 = !DILocation(line: 542, column: 20, scope: !1283, atomGroup: 17, atomRank: 1)
!1286 = !DILocation(line: 0, scope: !815, inlinedAt: !1287)
!1287 = distinct !DILocation(line: 547, column: 18, scope: !1239)
!1288 = !DILocation(line: 337, column: 9, scope: !821, inlinedAt: !1287)
!1289 = !DILocation(line: 337, column: 27, scope: !821, inlinedAt: !1287)
!1290 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1287)
!1291 = !DILocation(line: 337, column: 33, scope: !821, inlinedAt: !1287, atomGroup: 3, atomRank: 2)
!1292 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1287)
!1293 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1287, atomGroup: 5, atomRank: 2)
!1294 = !DILocation(line: 340, column: 9, scope: !826, inlinedAt: !1287, atomGroup: 5, atomRank: 1)
!1295 = !DILocation(line: 548, column: 9, scope: !1239, atomGroup: 21, atomRank: 1)
!1296 = !DILocation(line: 550, column: 5, scope: !1230, atomGroup: 23, atomRank: 1)
!1297 = distinct !DISubprogram(name: "BtlScene_IsEffectHidden", scope: !24, file: !24, line: 582, type: !746, scopeLine: 582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1298, keyInstructions: true)
!1298 = !{!1299, !1300, !1301}
!1299 = !DILocalVariable(name: "objId", arg: 1, scope: !1297, file: !24, line: 582, type: !5)
!1300 = !DILocalVariable(name: "kind", arg: 2, scope: !1297, file: !24, line: 582, type: !5)
!1301 = !DILocalVariable(name: "result", scope: !1297, file: !24, line: 583, type: !5)
!1302 = !DILocation(line: 0, scope: !1297)
!1303 = !DILocation(line: 587, column: 56, scope: !1304, atomGroup: 2, atomRank: 2)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !24, line: 587, column: 52)
!1305 = distinct !DILexicalBlock(scope: !1297, file: !24, line: 587, column: 5)
!1306 = !DILocation(line: 587, column: 59, scope: !1304, atomGroup: 2, atomRank: 1)
!1307 = !DILocation(line: 587, column: 61, scope: !1304)
!1308 = !DILocation(line: 587, column: 61, scope: !1304, atomGroup: 3, atomRank: 2)
!1309 = !DILocation(line: 587, column: 59, scope: !1304, atomGroup: 3, atomRank: 1)
!1310 = !DILocation(line: 590, column: 9, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1297, file: !24, line: 590, column: 9)
!1312 = !DILocation(line: 590, column: 9, scope: !1311, atomGroup: 5, atomRank: 2)
!1313 = !DILocation(line: 590, column: 9, scope: !1311, atomGroup: 5, atomRank: 1)
!1314 = !DILocation(line: 591, column: 9, scope: !1315, atomGroup: 6, atomRank: 1)
!1315 = distinct !DILexicalBlock(scope: !1311, file: !24, line: 590, column: 37)
!1316 = !DILocation(line: 593, column: 17, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1318, file: !24, line: 593, column: 17)
!1318 = distinct !DILexicalBlock(scope: !1315, file: !24, line: 591, column: 23)
!1319 = !DILocation(line: 593, column: 17, scope: !1317, atomGroup: 7, atomRank: 2)
!1320 = !DILocation(line: 593, column: 17, scope: !1317, atomGroup: 7, atomRank: 1)
!1321 = !DILocation(line: 598, column: 18, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1318, file: !24, line: 598, column: 17)
!1323 = !DILocation(line: 598, column: 18, scope: !1322, atomGroup: 10, atomRank: 2)
!1324 = !DILocation(line: 598, column: 17, scope: !1322, atomGroup: 10, atomRank: 1)
!1325 = !DILocation(line: 607, column: 17, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1318, file: !24, line: 607, column: 17)
!1327 = !DILocation(line: 607, column: 17, scope: !1326, atomGroup: 15, atomRank: 2)
!1328 = !DILocation(line: 610, column: 18, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1318, file: !24, line: 610, column: 17)
!1330 = !DILocation(line: 610, column: 18, scope: !1329, atomGroup: 17, atomRank: 2)
!1331 = !DILocation(line: 610, column: 17, scope: !1329, atomGroup: 17, atomRank: 1)
!1332 = !DILocation(line: 616, column: 14, scope: !1333, atomGroup: 20, atomRank: 2)
!1333 = distinct !DILexicalBlock(scope: !1297, file: !24, line: 616, column: 9)
!1334 = !DILocation(line: 616, column: 14, scope: !1333, atomGroup: 20, atomRank: 1)
!1335 = !DILocation(line: 617, column: 13, scope: !1336)
!1336 = distinct !DILexicalBlock(scope: !1337, file: !24, line: 617, column: 13)
!1337 = distinct !DILexicalBlock(scope: !1333, file: !24, line: 616, column: 20)
!1338 = !DILocation(line: 617, column: 13, scope: !1336, atomGroup: 21, atomRank: 2)
!1339 = !DILocation(line: 617, column: 13, scope: !1336, atomGroup: 21, atomRank: 1)
!1340 = !DILocation(line: 619, column: 20, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1336, file: !24, line: 619, column: 20)
!1342 = !DILocation(line: 619, column: 20, scope: !1341, atomGroup: 23, atomRank: 2)
!1343 = !DILocation(line: 619, column: 20, scope: !1341, atomGroup: 23, atomRank: 1)
!1344 = !DILocation(line: 623, column: 9, scope: !1345)
!1345 = distinct !DILexicalBlock(scope: !1297, file: !24, line: 623, column: 9)
!1346 = !DILocation(line: 623, column: 9, scope: !1345, atomGroup: 25, atomRank: 2)
!1347 = !DILocation(line: 623, column: 9, scope: !1345, atomGroup: 25, atomRank: 1)
!1348 = !DILocation(line: 633, column: 14, scope: !1349, atomGroup: 30, atomRank: 1)
!1349 = distinct !DILexicalBlock(scope: !1297, file: !24, line: 633, column: 9)
!1350 = !DILocation(line: 634, column: 13, scope: !1351)
!1351 = distinct !DILexicalBlock(scope: !1352, file: !24, line: 634, column: 13)
!1352 = distinct !DILexicalBlock(scope: !1349, file: !24, line: 633, column: 20)
!1353 = !DILocation(line: 634, column: 13, scope: !1351, atomGroup: 31, atomRank: 2)
!1354 = !DILocation(line: 634, column: 13, scope: !1351, atomGroup: 31, atomRank: 1)
!1355 = !DILocation(line: 636, column: 20, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1351, file: !24, line: 636, column: 20)
!1357 = !DILocation(line: 636, column: 39, scope: !1356, atomGroup: 33, atomRank: 2)
!1358 = !DILocation(line: 636, column: 39, scope: !1356, atomGroup: 33, atomRank: 1)
!1359 = !DILocation(line: 638, column: 22, scope: !1360, atomGroup: 34, atomRank: 2)
!1360 = distinct !DILexicalBlock(scope: !1356, file: !24, line: 636, column: 44)
!1361 = !DILocation(line: 639, column: 9, scope: !1360)
!1362 = !DILocation(line: 639, column: 20, scope: !1363)
!1363 = distinct !DILexicalBlock(scope: !1356, file: !24, line: 639, column: 20)
!1364 = !DILocation(line: 639, column: 20, scope: !1363, atomGroup: 35, atomRank: 2)
!1365 = !DILocation(line: 639, column: 20, scope: !1363, atomGroup: 35, atomRank: 1)
!1366 = !DILocation(line: 641, column: 20, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1363, file: !24, line: 641, column: 20)
!1368 = !DILocation(line: 641, column: 20, scope: !1367, atomGroup: 37, atomRank: 2)
!1369 = !DILocation(line: 641, column: 20, scope: !1367, atomGroup: 37, atomRank: 1)
!1370 = !DILocation(line: 646, column: 1, scope: !1297, atomGroup: 40, atomRank: 1)
!1371 = !DISubprogram(name: "Port_StoryChargeHandActive", scope: !24, file: !24, line: 587, type: !807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1372 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !24, file: !24, line: 111, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1373 = !DISubprogram(name: "BtlCharApi_IsChanging", scope: !24, file: !24, line: 115, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1374 = !DISubprogram(name: "BtlCharApi_AnyCamPriority", scope: !24, file: !24, line: 120, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1375 = distinct !DISubprogram(name: "BtlScene_RequestStageChange", scope: !24, file: !24, line: 651, type: !81, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1376 = !DILocation(line: 652, column: 5, scope: !1375)
!1377 = !DILocation(line: 652, column: 16, scope: !1375)
!1378 = !DILocation(line: 652, column: 22, scope: !1375)
!1379 = !DILocation(line: 652, column: 22, scope: !1375, atomGroup: 1, atomRank: 2)
!1380 = !DILocation(line: 652, column: 22, scope: !1375, atomGroup: 1, atomRank: 1)
!1381 = !DILocation(line: 653, column: 1, scope: !1375, atomGroup: 2, atomRank: 1)
!1382 = distinct !DISubprogram(name: "BtlScene_IsStageChangeRequested", scope: !24, file: !24, line: 656, type: !96, scopeLine: 656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1383 = !DILocation(line: 657, column: 9, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1382, file: !24, line: 657, column: 9)
!1385 = !DILocation(line: 657, column: 20, scope: !1384)
!1386 = !DILocation(line: 657, column: 26, scope: !1384)
!1387 = !DILocation(line: 661, column: 1, scope: !1382, atomGroup: 4, atomRank: 1)
!1388 = distinct !DISubprogram(name: "BtlScene_CheckStageChange", scope: !24, file: !24, line: 677, type: !81, scopeLine: 677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1389, keyInstructions: true)
!1389 = !{!1390, !1391, !1392, !1393, !1394, !1396, !1397, !1398}
!1390 = !DILocalVariable(name: "hit", scope: !1388, file: !24, line: 678, type: !5)
!1391 = !DILocalVariable(name: "target", scope: !1388, file: !24, line: 679, type: !5)
!1392 = !DILocalVariable(name: "found", scope: !1388, file: !24, line: 680, type: !5)
!1393 = !DILocalVariable(name: "list", scope: !1388, file: !24, line: 681, type: !443)
!1394 = !DILocalVariable(name: "rec", scope: !1388, file: !24, line: 682, type: !1395)
!1395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !449, size: 32)
!1396 = !DILocalVariable(name: "i", scope: !1388, file: !24, line: 683, type: !5)
!1397 = !DILocalVariable(name: "attr", scope: !1388, file: !24, line: 684, type: !5)
!1398 = !DILocalVariable(name: "mode", scope: !1388, file: !24, line: 685, type: !5)
!1399 = !DILocation(line: 0, scope: !1388)
!1400 = !DILocation(line: 681, column: 42, scope: !1388, atomGroup: 4, atomRank: 3)
!1401 = !DILocation(line: 681, column: 42, scope: !1388, atomGroup: 4, atomRank: 2)
!1402 = !DILocation(line: 687, column: 14, scope: !1403, atomGroup: 5, atomRank: 2)
!1403 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 687, column: 9)
!1404 = !DILocation(line: 687, column: 14, scope: !1403, atomGroup: 5, atomRank: 1)
!1405 = !DILocation(line: 690, column: 12, scope: !1388, atomGroup: 7, atomRank: 2)
!1406 = !DILocation(line: 691, column: 14, scope: !1407, atomGroup: 8, atomRank: 1)
!1407 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 691, column: 9)
!1408 = !DILocation(line: 696, column: 10, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 696, column: 9)
!1410 = !DILocation(line: 696, column: 10, scope: !1409, atomGroup: 11, atomRank: 2)
!1411 = !DILocation(line: 696, column: 34, scope: !1409, atomGroup: 11, atomRank: 1)
!1412 = !DILocation(line: 696, column: 37, scope: !1409)
!1413 = !DILocation(line: 696, column: 59, scope: !1409, atomGroup: 12, atomRank: 2)
!1414 = !DILocation(line: 696, column: 34, scope: !1409, atomGroup: 12, atomRank: 1)
!1415 = !DILocation(line: 699, column: 10, scope: !1416)
!1416 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 699, column: 9)
!1417 = !DILocation(line: 699, column: 10, scope: !1416, atomGroup: 14, atomRank: 2)
!1418 = !DILocation(line: 699, column: 9, scope: !1416, atomGroup: 14, atomRank: 1)
!1419 = !DILocation(line: 702, column: 27, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 702, column: 5)
!1421 = !DILocation(line: 702, column: 19, scope: !1420, atomGroup: 99, atomRank: 1)
!1422 = !DILocation(line: 702, column: 5, scope: !1388, atomGroup: 100, atomRank: 1)
!1423 = !DILocation(line: 703, column: 16, scope: !1424, atomGroup: 19, atomRank: 2)
!1424 = distinct !DILexicalBlock(scope: !1420, file: !24, line: 702, column: 39)
!1425 = !DILocation(line: 705, column: 51, scope: !1424)
!1426 = !DILocation(line: 705, column: 18, scope: !1424, atomGroup: 21, atomRank: 2)
!1427 = !DILocation(line: 706, column: 16, scope: !1424, atomGroup: 22, atomRank: 2)
!1428 = !DILocation(line: 707, column: 18, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !1424, file: !24, line: 707, column: 13)
!1430 = !DILocation(line: 707, column: 25, scope: !1429, atomGroup: 23, atomRank: 2)
!1431 = !DILocation(line: 707, column: 25, scope: !1429, atomGroup: 23, atomRank: 1)
!1432 = !DILocation(line: 708, column: 17, scope: !1433)
!1433 = distinct !DILexicalBlock(scope: !1434, file: !24, line: 708, column: 17)
!1434 = distinct !DILexicalBlock(scope: !1429, file: !24, line: 707, column: 31)
!1435 = !DILocation(line: 708, column: 17, scope: !1433, atomGroup: 24, atomRank: 2)
!1436 = !DILocation(line: 708, column: 39, scope: !1433, atomGroup: 24, atomRank: 1)
!1437 = !DILocation(line: 708, column: 66, scope: !1433)
!1438 = !DILocation(line: 708, column: 42, scope: !1433)
!1439 = !DILocation(line: 708, column: 42, scope: !1433, atomGroup: 25, atomRank: 2)
!1440 = !DILocation(line: 708, column: 71, scope: !1433, atomGroup: 25, atomRank: 1)
!1441 = !DILocation(line: 708, column: 110, scope: !1433)
!1442 = !DILocation(line: 708, column: 74, scope: !1433)
!1443 = !DILocation(line: 708, column: 74, scope: !1433, atomGroup: 26, atomRank: 2)
!1444 = !DILocation(line: 708, column: 71, scope: !1433, atomGroup: 26, atomRank: 1)
!1445 = !DILocation(line: 710, column: 59, scope: !1446)
!1446 = distinct !DILexicalBlock(scope: !1433, file: !24, line: 710, column: 24)
!1447 = !DILocation(line: 710, column: 24, scope: !1446)
!1448 = !DILocation(line: 710, column: 24, scope: !1446, atomGroup: 28, atomRank: 2)
!1449 = !DILocation(line: 710, column: 24, scope: !1446, atomGroup: 28, atomRank: 1)
!1450 = !DILocation(line: 712, column: 61, scope: !1451)
!1451 = distinct !DILexicalBlock(scope: !1452, file: !24, line: 712, column: 20)
!1452 = distinct !DILexicalBlock(scope: !1446, file: !24, line: 710, column: 75)
!1453 = !DILocation(line: 712, column: 20, scope: !1451)
!1454 = !DILocation(line: 712, column: 20, scope: !1451, atomGroup: 29, atomRank: 2)
!1455 = !DILocation(line: 712, column: 20, scope: !1451, atomGroup: 29, atomRank: 1)
!1456 = !DILocation(line: 718, column: 27, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1458, file: !24, line: 718, column: 21)
!1458 = distinct !DILexicalBlock(scope: !1459, file: !24, line: 717, column: 27)
!1459 = distinct !DILexicalBlock(scope: !1434, file: !24, line: 717, column: 17)
!1460 = !DILocation(line: 718, column: 32, scope: !1457, atomGroup: 34, atomRank: 2)
!1461 = !DILocation(line: 718, column: 32, scope: !1457, atomGroup: 34, atomRank: 1)
!1462 = !DILocation(line: 719, column: 30, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1464, file: !24, line: 719, column: 25)
!1464 = distinct !DILexicalBlock(scope: !1457, file: !24, line: 718, column: 38)
!1465 = !DILocation(line: 719, column: 30, scope: !1463, atomGroup: 35, atomRank: 2)
!1466 = !DILocation(line: 719, column: 30, scope: !1463, atomGroup: 35, atomRank: 1)
!1467 = !DILocation(line: 720, column: 34, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1469, file: !24, line: 720, column: 29)
!1469 = distinct !DILexicalBlock(scope: !1463, file: !24, line: 719, column: 40)
!1470 = !DILocation(line: 720, column: 40, scope: !1468)
!1471 = !DILocation(line: 720, column: 40, scope: !1468, atomGroup: 36, atomRank: 2)
!1472 = !DILocation(line: 720, column: 40, scope: !1468, atomGroup: 36, atomRank: 1)
!1473 = !DILocation(line: 722, column: 37, scope: !1474, atomGroup: 38, atomRank: 1)
!1474 = distinct !DILexicalBlock(scope: !1475, file: !24, line: 722, column: 33)
!1475 = distinct !DILexicalBlock(scope: !1468, file: !24, line: 720, column: 48)
!1476 = !DILocation(line: 724, column: 44, scope: !1477, atomGroup: 40, atomRank: 2)
!1477 = distinct !DILexicalBlock(scope: !1474, file: !24, line: 722, column: 43)
!1478 = !DILocation(line: 724, column: 44, scope: !1477, atomGroup: 40, atomRank: 1)
!1479 = !DILocation(line: 725, column: 29, scope: !1477)
!1480 = !DILocation(line: 730, column: 33, scope: !1481, atomGroup: 43, atomRank: 1)
!1481 = distinct !DILexicalBlock(scope: !1482, file: !24, line: 730, column: 29)
!1482 = distinct !DILexicalBlock(scope: !1463, file: !24, line: 728, column: 28)
!1483 = !DILocation(line: 731, column: 34, scope: !1484)
!1484 = distinct !DILexicalBlock(scope: !1481, file: !24, line: 730, column: 39)
!1485 = !DILocation(line: 731, column: 40, scope: !1484)
!1486 = !DILocation(line: 732, column: 40, scope: !1484, atomGroup: 45, atomRank: 2)
!1487 = !DILocation(line: 732, column: 40, scope: !1484, atomGroup: 45, atomRank: 1)
!1488 = !DILocation(line: 733, column: 25, scope: !1484)
!1489 = !DILocation(line: 0, scope: !1424)
!1490 = !DILocation(line: 702, column: 35, scope: !1420, atomGroup: 47, atomRank: 2)
!1491 = !DILocation(line: 702, column: 19, scope: !1420, atomGroup: 17, atomRank: 1)
!1492 = !DILocation(line: 702, column: 5, scope: !1388, atomGroup: 18, atomRank: 1)
!1493 = distinct !{!1493, !1494, !1495}
!1494 = !DILocation(line: 702, column: 5, scope: !1388)
!1495 = !DILocation(line: 739, column: 5, scope: !1388)
!1496 = !DILocation(line: 657, column: 9, scope: !1384, inlinedAt: !1497)
!1497 = distinct !DILocation(line: 740, column: 9, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 740, column: 9)
!1499 = !DILocation(line: 657, column: 20, scope: !1384, inlinedAt: !1497)
!1500 = !DILocation(line: 657, column: 26, scope: !1384, inlinedAt: !1497)
!1501 = !DILocation(line: 740, column: 9, scope: !1498, atomGroup: 49, atomRank: 2)
!1502 = !DILocation(line: 740, column: 9, scope: !1498, atomGroup: 49, atomRank: 1)
!1503 = !DILocation(line: 665, column: 22, scope: !291, inlinedAt: !1504, atomGroup: 1, atomRank: 2)
!1504 = distinct !DILocation(line: 741, column: 9, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1498, file: !24, line: 740, column: 44)
!1506 = !DILocation(line: 665, column: 22, scope: !291, inlinedAt: !1504, atomGroup: 1, atomRank: 1)
!1507 = !DILocation(line: 746, column: 17, scope: !1508, atomGroup: 53, atomRank: 1)
!1508 = distinct !DILexicalBlock(scope: !1509, file: !24, line: 746, column: 13)
!1509 = distinct !DILexicalBlock(scope: !1510, file: !24, line: 745, column: 16)
!1510 = distinct !DILexicalBlock(scope: !1388, file: !24, line: 745, column: 9)
!1511 = !DILocation(line: 745, column: 9, scope: !1510, atomGroup: 52, atomRank: 1)
!1512 = !DILocation(line: 747, column: 13, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1508, file: !24, line: 746, column: 23)
!1514 = !DILocation(line: 748, column: 9, scope: !1513)
!1515 = !DILocation(line: 749, column: 13, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1517, file: !24, line: 748, column: 30)
!1517 = distinct !DILexicalBlock(scope: !1508, file: !24, line: 748, column: 20)
!1518 = !DILocation(line: 750, column: 9, scope: !1516)
!1519 = !DILocation(line: 752, column: 1, scope: !1388, atomGroup: 55, atomRank: 1)
!1520 = !DISubprogram(name: "EftHit_GetList", scope: !24, file: !24, line: 81, type: !1521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{!1523}
!1523 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !444, size: 64)
!1524 = !DISubprogram(name: "Battle_GetMode", scope: !95, file: !95, line: 270, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1525 = !DISubprogram(name: "Battle_IsTimeLimitOff", scope: !1138, file: !1138, line: 157, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1526 = !DISubprogram(name: "Battle_GetTimeLimit", scope: !1138, file: !1138, line: 156, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1527 = !DISubprogram(name: "BtlGame_IsFighting", scope: !24, file: !24, line: 121, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1528 = !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !24, file: !24, line: 109, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1529 = !DISubprogram(name: "EftHit_GetTaskFlags", scope: !24, file: !24, line: 82, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1530 = !DISubprogram(name: "Battle_GetRuleUnk10", scope: !1138, file: !1138, line: 167, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1531 = !DISubprogram(name: "EftHit_HasDefFlag200000", scope: !24, file: !24, line: 84, type: !1532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1532 = !DISubroutineType(types: !1533)
!1533 = !{!5, !1534}
!1534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !449, size: 64)
!1535 = !DISubprogram(name: "BtlCharApi_IsTargetBelowHalfHp", scope: !24, file: !24, line: 117, type: !746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1536 = !DISubprogram(name: "BtlCharApi_CanTechniqueFinish", scope: !24, file: !24, line: 118, type: !746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1537 = !DISubprogram(name: "Port_PowerArmorProtectsObjectFinish", scope: !24, file: !24, line: 711, type: !1538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1538 = !DISubroutineType(types: !1539)
!1539 = !{!7, !7, !7}
!1540 = !DISubprogram(name: "BtlStage_RequestChange", scope: !24, file: !24, line: 122, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1541 = !DISubprogram(name: "BtlCharApi_SetHeldFlagAB", scope: !24, file: !24, line: 116, type: !25, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1542 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !104, file: !104, line: 49, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1543 = !DISubprogram(name: "BtlPool_Alloc", scope: !104, file: !104, line: 45, type: !1544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1544 = !DISubroutineType(types: !1545)
!1545 = !{!87, !5, !5}
!1546 = !DILocation(line: 0, scope: !134)
!1547 = !DILocation(line: 781, column: 13, scope: !157, atomGroup: 1, atomRank: 2)
!1548 = !DILocation(line: 781, column: 18, scope: !157, atomGroup: 1, atomRank: 1)
!1549 = !DILocation(line: 782, column: 17, scope: !159)
!1550 = !DILocation(line: 782, column: 28, scope: !159)
!1551 = !DILocation(line: 782, column: 17, scope: !159, atomGroup: 3, atomRank: 2)
!1552 = !DILocation(line: 783, column: 9, scope: !159)
!1553 = !DILocation(line: 783, column: 26, scope: !159, atomGroup: 4, atomRank: 1)
!1554 = !DILocation(line: 784, column: 5, scope: !159)
!1555 = !DILocation(line: 785, column: 1, scope: !134, atomGroup: 5, atomRank: 1)
!1556 = !DISubprogram(name: "BtlPool_Free", scope: !104, file: !104, line: 46, type: !1557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1557 = !DISubroutineType(types: !1558)
!1558 = !{null, !5, !87}
!1559 = distinct !DISubprogram(name: "BtlScene_GetCharRate", scope: !24, file: !24, line: 788, type: !1560, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1562, keyInstructions: true)
!1560 = !DISubroutineType(types: !1561)
!1561 = !{!13, !5, !5}
!1562 = !{!1563, !1564, !1565}
!1563 = !DILocalVariable(name: "idx", arg: 1, scope: !1559, file: !24, line: 788, type: !5)
!1564 = !DILocalVariable(name: "slot", arg: 2, scope: !1559, file: !24, line: 788, type: !5)
!1565 = !DILocalVariable(name: "rate", scope: !1559, file: !24, line: 789, type: !141)
!1566 = !DILocation(line: 0, scope: !1559)
!1567 = !DILocation(line: 791, column: 13, scope: !1568, atomGroup: 1, atomRank: 2)
!1568 = distinct !DILexicalBlock(scope: !1559, file: !24, line: 791, column: 9)
!1569 = !DILocation(line: 791, column: 17, scope: !1568, atomGroup: 1, atomRank: 1)
!1570 = !DILocation(line: 794, column: 13, scope: !1559)
!1571 = !DILocation(line: 794, column: 24, scope: !1559)
!1572 = !DILocation(line: 794, column: 13, scope: !1559, atomGroup: 4, atomRank: 2)
!1573 = !DILocation(line: 795, column: 12, scope: !1559)
!1574 = !DILocation(line: 795, column: 12, scope: !1559, atomGroup: 5, atomRank: 2)
!1575 = !DILocation(line: 795, column: 5, scope: !1559, atomGroup: 5, atomRank: 1)
!1576 = !DILocation(line: 796, column: 1, scope: !1559, atomGroup: 6, atomRank: 1)
!1577 = distinct !DISubprogram(name: "BtlScene_UpdateAllCharScales", scope: !24, file: !24, line: 799, type: !81, scopeLine: 799, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1578, keyInstructions: true)
!1578 = !{!1579, !1580}
!1579 = !DILocalVariable(name: "rate", scope: !1577, file: !24, line: 800, type: !141)
!1580 = !DILocalVariable(name: "i", scope: !1577, file: !24, line: 801, type: !5)
!1581 = !DILocation(line: 0, scope: !1577)
!1582 = !DILocation(line: 803, column: 21, scope: !1583)
!1583 = distinct !DILexicalBlock(scope: !1577, file: !24, line: 803, column: 5)
!1584 = !DILocation(line: 803, column: 19, scope: !1583, atomGroup: 101, atomRank: 1)
!1585 = !DILocation(line: 803, column: 5, scope: !1577, atomGroup: 102, atomRank: 1)
!1586 = !DILocation(line: 804, column: 17, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1583, file: !24, line: 803, column: 46)
!1588 = !DILocation(line: 804, column: 28, scope: !1587)
!1589 = !DILocation(line: 804, column: 17, scope: !1587, atomGroup: 4, atomRank: 2)
!1590 = !DILocation(line: 805, column: 23, scope: !1587)
!1591 = !DILocation(line: 805, column: 47, scope: !1587, atomGroup: 5, atomRank: 2)
!1592 = !DILocation(line: 805, column: 15, scope: !1587)
!1593 = !DILocation(line: 805, column: 21, scope: !1587, atomGroup: 5, atomRank: 1)
!1594 = !DILocation(line: 803, column: 42, scope: !1583, atomGroup: 6, atomRank: 2)
!1595 = !DILocation(line: 803, column: 19, scope: !1583, atomGroup: 2, atomRank: 1)
!1596 = !DILocation(line: 803, column: 5, scope: !1577, atomGroup: 3, atomRank: 1)
!1597 = distinct !{!1597, !1598, !1599}
!1598 = !DILocation(line: 803, column: 5, scope: !1577)
!1599 = !DILocation(line: 806, column: 5, scope: !1577)
!1600 = !DILocation(line: 807, column: 1, scope: !1577, atomGroup: 8, atomRank: 1)
!1601 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !24, file: !24, line: 107, type: !1602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1602 = !DISubroutineType(types: !1603)
!1603 = !{!13, !5}
!1604 = !DISubprogram(name: "BtlCharApi_IsFighter", scope: !24, file: !24, line: 108, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1605 = distinct !DISubprogram(name: "BtlScene_GetCharScale", scope: !24, file: !24, line: 825, type: !1602, scopeLine: 825, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1606, keyInstructions: true)
!1606 = !{!1607, !1608}
!1607 = !DILocalVariable(name: "idx", arg: 1, scope: !1605, file: !24, line: 825, type: !5)
!1608 = !DILocalVariable(name: "rate", scope: !1605, file: !24, line: 826, type: !141)
!1609 = !DILocation(line: 0, scope: !1605)
!1610 = !DILocation(line: 828, column: 13, scope: !1611, atomGroup: 1, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1605, file: !24, line: 828, column: 9)
!1612 = !DILocation(line: 828, column: 17, scope: !1611, atomGroup: 1, atomRank: 1)
!1613 = !DILocation(line: 831, column: 13, scope: !1605)
!1614 = !DILocation(line: 831, column: 24, scope: !1605)
!1615 = !DILocation(line: 831, column: 13, scope: !1605, atomGroup: 4, atomRank: 2)
!1616 = !DILocation(line: 832, column: 18, scope: !1605)
!1617 = !DILocation(line: 832, column: 18, scope: !1605, atomGroup: 5, atomRank: 2)
!1618 = !DILocation(line: 832, column: 5, scope: !1605, atomGroup: 5, atomRank: 1)
!1619 = !DILocation(line: 833, column: 1, scope: !1605, atomGroup: 6, atomRank: 1)
!1620 = distinct !DISubprogram(name: "BtlSceneRoot_Init", scope: !24, file: !24, line: 836, type: !200, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1621, keyInstructions: true)
!1621 = !{!1622}
!1622 = !DILocalVariable(name: "task", arg: 1, scope: !1620, file: !24, line: 836, type: !87)
!1623 = !DILocation(line: 0, scope: !1620)
!1624 = !DILocation(line: 837, column: 24, scope: !1620, atomGroup: 1, atomRank: 3)
!1625 = !DILocation(line: 837, column: 24, scope: !1620, atomGroup: 1, atomRank: 2)
!1626 = !DILocation(line: 837, column: 5, scope: !1620)
!1627 = !DILocation(line: 837, column: 16, scope: !1620)
!1628 = !DILocation(line: 837, column: 22, scope: !1620, atomGroup: 1, atomRank: 1)
!1629 = !DILocation(line: 838, column: 5, scope: !1620)
!1630 = !DILocation(line: 839, column: 1, scope: !1620, atomGroup: 2, atomRank: 1)
!1631 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !24, file: !24, line: 67, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1632 = distinct !DISubprogram(name: "BtlSceneRoot_Term", scope: !24, file: !24, line: 842, type: !81, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1633 = !DILocation(line: 843, column: 1, scope: !1632, atomGroup: 1, atomRank: 1)
!1634 = distinct !DISubprogram(name: "BtlSceneRoot_Update", scope: !24, file: !24, line: 846, type: !81, scopeLine: 846, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1635 = !DILocation(line: 847, column: 1, scope: !1634, atomGroup: 1, atomRank: 1)
!1636 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !24, file: !24, line: 72, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1637 = distinct !DISubprogram(name: "BtlScene_Rand", scope: !24, file: !24, line: 893, type: !96, scopeLine: 893, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1638, keyInstructions: true)
!1638 = !{!1639, !1640}
!1639 = !DILocalVariable(name: "state", scope: !1637, file: !24, line: 894, type: !921)
!1640 = !DILocalVariable(name: "next", scope: !1637, file: !24, line: 895, type: !5)
!1641 = !DILocation(line: 894, column: 17, scope: !1637)
!1642 = !DILocation(line: 894, column: 28, scope: !1637)
!1643 = !DILocation(line: 894, column: 28, scope: !1637, atomGroup: 1, atomRank: 3)
!1644 = !DILocation(line: 894, column: 17, scope: !1637, atomGroup: 1, atomRank: 2)
!1645 = !DILocation(line: 0, scope: !1637)
!1646 = !DILocation(line: 895, column: 23, scope: !1637)
!1647 = !DILocation(line: 895, column: 32, scope: !1637)
!1648 = !DILocation(line: 895, column: 42, scope: !1637, atomGroup: 2, atomRank: 3)
!1649 = !DILocation(line: 895, column: 16, scope: !1637, atomGroup: 2, atomRank: 2)
!1650 = !DILocation(line: 897, column: 10, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1637, file: !24, line: 897, column: 9)
!1652 = !DILocation(line: 897, column: 10, scope: !1651, atomGroup: 3, atomRank: 2)
!1653 = !DILocation(line: 897, column: 9, scope: !1651, atomGroup: 3, atomRank: 1)
!1654 = !DILocation(line: 898, column: 9, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1651, file: !24, line: 897, column: 36)
!1656 = !DILocation(line: 898, column: 20, scope: !1655)
!1657 = !DILocation(line: 898, column: 30, scope: !1655, atomGroup: 4, atomRank: 1)
!1658 = !DILocation(line: 899, column: 5, scope: !1655)
!1659 = !DILocation(line: 900, column: 5, scope: !1637, atomGroup: 6, atomRank: 1)
!1660 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !24, file: !24, line: 106, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1661 = distinct !DISubprogram(name: "BtlScene_RandF", scope: !24, file: !24, line: 904, type: !1662, scopeLine: 904, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1662 = !DISubroutineType(types: !1663)
!1663 = !{!13}
!1664 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1665)
!1665 = distinct !DILocation(line: 905, column: 22, scope: !1661)
!1666 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1665)
!1667 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1665, atomGroup: 1, atomRank: 3)
!1668 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1665, atomGroup: 1, atomRank: 2)
!1669 = !DILocation(line: 0, scope: !1637, inlinedAt: !1665)
!1670 = !DILocation(line: 895, column: 23, scope: !1637, inlinedAt: !1665)
!1671 = !DILocation(line: 895, column: 32, scope: !1637, inlinedAt: !1665)
!1672 = !DILocation(line: 895, column: 42, scope: !1637, inlinedAt: !1665, atomGroup: 2, atomRank: 3)
!1673 = !DILocation(line: 895, column: 16, scope: !1637, inlinedAt: !1665, atomGroup: 2, atomRank: 2)
!1674 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1665)
!1675 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1665, atomGroup: 3, atomRank: 2)
!1676 = !DILocation(line: 897, column: 9, scope: !1651, inlinedAt: !1665, atomGroup: 3, atomRank: 1)
!1677 = !DILocation(line: 898, column: 9, scope: !1655, inlinedAt: !1665)
!1678 = !DILocation(line: 898, column: 20, scope: !1655, inlinedAt: !1665)
!1679 = !DILocation(line: 898, column: 30, scope: !1655, inlinedAt: !1665, atomGroup: 4, atomRank: 1)
!1680 = !DILocation(line: 899, column: 5, scope: !1655, inlinedAt: !1665)
!1681 = !DILocation(line: 905, column: 12, scope: !1661)
!1682 = !DILocation(line: 905, column: 38, scope: !1661, atomGroup: 1, atomRank: 2)
!1683 = !DILocation(line: 905, column: 5, scope: !1661, atomGroup: 1, atomRank: 1)
!1684 = distinct !DISubprogram(name: "BtlScene_RandRangeF", scope: !24, file: !24, line: 909, type: !1685, scopeLine: 909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1687, keyInstructions: true)
!1685 = !DISubroutineType(types: !1686)
!1686 = !{!13, !13, !13}
!1687 = !{!1688, !1689, !1690}
!1688 = !DILocalVariable(name: "a", arg: 1, scope: !1684, file: !24, line: 909, type: !13)
!1689 = !DILocalVariable(name: "b", arg: 2, scope: !1684, file: !24, line: 909, type: !13)
!1690 = !DILocalVariable(name: "tmp", scope: !1684, file: !24, line: 910, type: !13)
!1691 = !DILocation(line: 0, scope: !1684)
!1692 = !DILocation(line: 912, column: 11, scope: !1693, atomGroup: 1, atomRank: 2)
!1693 = distinct !DILexicalBlock(scope: !1684, file: !24, line: 912, column: 9)
!1694 = !DILocation(line: 912, column: 11, scope: !1693, atomGroup: 1, atomRank: 1)
!1695 = !DILocation(line: 915, column: 11, scope: !1696, atomGroup: 3, atomRank: 2)
!1696 = distinct !DILexicalBlock(scope: !1684, file: !24, line: 915, column: 9)
!1697 = !DILocation(line: 915, column: 11, scope: !1696, atomGroup: 3, atomRank: 1)
!1698 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1699)
!1699 = distinct !DILocation(line: 905, column: 22, scope: !1661, inlinedAt: !1700)
!1700 = distinct !DILocation(line: 920, column: 16, scope: !1684)
!1701 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1699)
!1702 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1699, atomGroup: 1, atomRank: 3)
!1703 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1699, atomGroup: 1, atomRank: 2)
!1704 = !DILocation(line: 0, scope: !1637, inlinedAt: !1699)
!1705 = !DILocation(line: 895, column: 23, scope: !1637, inlinedAt: !1699)
!1706 = !DILocation(line: 895, column: 32, scope: !1637, inlinedAt: !1699)
!1707 = !DILocation(line: 895, column: 42, scope: !1637, inlinedAt: !1699, atomGroup: 2, atomRank: 3)
!1708 = !DILocation(line: 895, column: 16, scope: !1637, inlinedAt: !1699, atomGroup: 2, atomRank: 2)
!1709 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1699)
!1710 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1699, atomGroup: 3, atomRank: 2)
!1711 = !DILocation(line: 897, column: 9, scope: !1651, inlinedAt: !1699, atomGroup: 3, atomRank: 1)
!1712 = !DILocation(line: 898, column: 9, scope: !1655, inlinedAt: !1699)
!1713 = !DILocation(line: 898, column: 20, scope: !1655, inlinedAt: !1699)
!1714 = !DILocation(line: 898, column: 30, scope: !1655, inlinedAt: !1699, atomGroup: 4, atomRank: 1)
!1715 = !DILocation(line: 899, column: 5, scope: !1655, inlinedAt: !1699)
!1716 = !DILocation(line: 905, column: 12, scope: !1661, inlinedAt: !1700)
!1717 = !DILocation(line: 905, column: 38, scope: !1661, inlinedAt: !1700, atomGroup: 1, atomRank: 2)
!1718 = !DILocation(line: 920, column: 38, scope: !1684)
!1719 = !DILocation(line: 920, column: 33, scope: !1684)
!1720 = !DILocation(line: 920, column: 14, scope: !1684, atomGroup: 7, atomRank: 2)
!1721 = !DILocation(line: 920, column: 5, scope: !1684, atomGroup: 7, atomRank: 1)
!1722 = !DILocation(line: 921, column: 1, scope: !1684, atomGroup: 8, atomRank: 1)
!1723 = distinct !DISubprogram(name: "BtlScene_RandRange", scope: !24, file: !24, line: 924, type: !746, scopeLine: 924, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1724, keyInstructions: true)
!1724 = !{!1725, !1726, !1727}
!1725 = !DILocalVariable(name: "a", arg: 1, scope: !1723, file: !24, line: 924, type: !5)
!1726 = !DILocalVariable(name: "b", arg: 2, scope: !1723, file: !24, line: 924, type: !5)
!1727 = !DILocalVariable(name: "tmp", scope: !1723, file: !24, line: 925, type: !5)
!1728 = !DILocation(line: 0, scope: !1723)
!1729 = !DILocation(line: 927, column: 11, scope: !1730, atomGroup: 1, atomRank: 2)
!1730 = distinct !DILexicalBlock(scope: !1723, file: !24, line: 927, column: 9)
!1731 = !DILocation(line: 927, column: 11, scope: !1730, atomGroup: 1, atomRank: 1)
!1732 = !DILocation(line: 930, column: 11, scope: !1733, atomGroup: 3, atomRank: 1)
!1733 = distinct !DILexicalBlock(scope: !1723, file: !24, line: 930, column: 9)
!1734 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1735)
!1735 = distinct !DILocation(line: 935, column: 21, scope: !1723)
!1736 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1735)
!1737 = !DILocation(line: 894, column: 28, scope: !1637, inlinedAt: !1735, atomGroup: 1, atomRank: 3)
!1738 = !DILocation(line: 894, column: 17, scope: !1637, inlinedAt: !1735, atomGroup: 1, atomRank: 2)
!1739 = !DILocation(line: 0, scope: !1637, inlinedAt: !1735)
!1740 = !DILocation(line: 895, column: 23, scope: !1637, inlinedAt: !1735)
!1741 = !DILocation(line: 895, column: 32, scope: !1637, inlinedAt: !1735)
!1742 = !DILocation(line: 895, column: 42, scope: !1637, inlinedAt: !1735, atomGroup: 2, atomRank: 3)
!1743 = !DILocation(line: 895, column: 16, scope: !1637, inlinedAt: !1735, atomGroup: 2, atomRank: 2)
!1744 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1735)
!1745 = !DILocation(line: 897, column: 10, scope: !1651, inlinedAt: !1735, atomGroup: 3, atomRank: 2)
!1746 = !DILocation(line: 897, column: 9, scope: !1651, inlinedAt: !1735, atomGroup: 3, atomRank: 1)
!1747 = !DILocation(line: 898, column: 9, scope: !1655, inlinedAt: !1735)
!1748 = !DILocation(line: 898, column: 20, scope: !1655, inlinedAt: !1735)
!1749 = !DILocation(line: 898, column: 30, scope: !1655, inlinedAt: !1735, atomGroup: 4, atomRank: 1)
!1750 = !DILocation(line: 899, column: 5, scope: !1655, inlinedAt: !1735)
!1751 = !DILocation(line: 935, column: 51, scope: !1723)
!1752 = !DILocation(line: 935, column: 37, scope: !1723)
!1753 = !DILocation(line: 935, column: 14, scope: !1723, atomGroup: 7, atomRank: 2)
!1754 = !DILocation(line: 935, column: 5, scope: !1723, atomGroup: 7, atomRank: 1)
!1755 = !DILocation(line: 936, column: 1, scope: !1723, atomGroup: 8, atomRank: 1)
!1756 = !DISubprogram(name: "EftWater_UpdateBlast", scope: !24, file: !24, line: 95, type: !1757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1757 = !DISubroutineType(types: !1758)
!1758 = !{null, !1534}
!1759 = !DISubprogram(name: "EftBubble_OnBlastRecord", scope: !24, file: !24, line: 93, type: !1757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1760 = !DISubprogram(name: "Port_EftCamOwner", scope: !24, file: !24, line: 206, type: !96, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1761 = !DISubprogram(name: "DemoCam_Stop", scope: !24, file: !24, line: 207, type: !81, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
