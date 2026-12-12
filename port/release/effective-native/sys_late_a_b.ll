; ModuleID = '/src/src/sys/late_a_b.c'
source_filename = "/src/src/sys/late_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.FlashRef = type { i32, i32 }
%struct.FlashUv = type { i32, i32, i32, i32, i32 }

@gShenCfm = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.4 = private unnamed_addr constant [21 x i8] c"mc_reconfir_plate_%d\00", align 1, !dbg !39
@.str.5 = private unnamed_addr constant [20 x i8] c"mc_reconfir_text_on\00", align 1, !dbg !44
@.str.6 = private unnamed_addr constant [21 x i8] c"mc_reconfir_text_off\00", align 1, !dbg !49
@.str.7 = private unnamed_addr constant [13 x i8] c"fl_window_in\00", align 1, !dbg !51
@.str.8 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !56
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.9 = private unnamed_addr constant [14 x i8] c"fl_window_out\00", align 1, !dbg !61
@.str.10 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !66
@.str.11 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !71

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !112 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !128
    #dbg_assign(i1 poison, !118, !DIExpression(), !128, ptr %2, !DIExpression(), !129)
    #dbg_value(ptr %0, !117, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !130
    #dbg_assign(ptr addrspace(271) null, !118, !DIExpression(), !131, ptr %2, !DIExpression(), !129)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 88, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !132
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !133
  store ptr addrspace(271) %4, ptr @gShenCfm, align 4, !dbg !134
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 88) #5, !dbg !135
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !136
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !137
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !137
  %9 = and i32 %8, -4, !dbg !138
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !139
  store ptr addrspace(271) %10, ptr %2, align 4, !dbg !140, !DIAssignID !141
    #dbg_assign(ptr addrspace(271) %10, !118, !DIExpression(), !141, ptr %2, !DIExpression(), !129)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !142
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %11) #5, !dbg !143
  %12 = load ptr addrspace(271), ptr %2, align 4, !dbg !144
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !145
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !146
  %15 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !147
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 44, !dbg !148
  store ptr addrspace(271) %14, ptr addrspace(271) %16, align 4, !dbg !149
  %17 = load ptr addrspace(271), ptr %2, align 4, !dbg !150
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !151
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !151
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !152
  %21 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !153
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !153
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !154
  %23 = load ptr addrspace(271), ptr %2, align 4, !dbg !155
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !156
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !156
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !157
  %27 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !158
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 52, !dbg !158
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !159
  %29 = load ptr addrspace(271), ptr %2, align 4, !dbg !160
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !161
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !161
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 192, !dbg !162
  %33 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !163
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 60, !dbg !163
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !164
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !165
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !165
  %37 = and i32 %36, -4, !dbg !166
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %37, !dbg !167
  store ptr addrspace(271) %38, ptr %2, align 4, !dbg !168, !DIAssignID !169
    #dbg_assign(ptr addrspace(271) %38, !118, !DIExpression(), !169, ptr %2, !DIExpression(), !129)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !170
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %39, ptr noundef %39) #5, !dbg !171
  %40 = load ptr addrspace(271), ptr %2, align 4, !dbg !172
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !173
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !174
  %43 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !175
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 56, !dbg !175
  store ptr addrspace(271) %42, ptr addrspace(271) %44, align 4, !dbg !176
  %45 = load ptr addrspace(271), ptr %2, align 4, !dbg !177
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !178
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !178
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 64, !dbg !179
  %49 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !180
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 64, !dbg !180
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !181
  %51 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !182
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !182
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !183
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !183
  %55 = and i32 %54, -4, !dbg !184
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %55, !dbg !185
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !186
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 44, !dbg !187
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !188
  call void @Flash_Create(ptr noundef %52, ptr noundef %57, ptr noundef %59) #5, !dbg !189
  %60 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !190
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !190
  call void @Flash_Play(ptr noundef %61, i32 noundef 1) #5, !dbg !191
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !192
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !192
  %64 = and i32 %63, -4, !dbg !193
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %64, !dbg !194
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !195
  call void @ItemHelp_Init(ptr noundef %66) #5, !dbg !196
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !197
  ret void, !dbg !198
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !204 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !207 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !210 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !214 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !217 dso_local void @ItemHelp_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_Term() local_unnamed_addr #0 !dbg !220 {
    #dbg_value(i32 0, !224, !DIExpression(), !225)
    #dbg_value(i32 poison, !224, !DIExpression(), !225)
  %1 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !226
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !229
  tail call void @Flash_Destroy(ptr noundef %2) #5, !dbg !230
    #dbg_value(i32 poison, !224, !DIExpression(), !225)
  tail call void @ItemHelp_Term() #5, !dbg !231
  %3 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !232
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !234
  br i1 %4, label %7, label %5, !dbg !235

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !236
  tail call void @Heap_Free(ptr noundef %6) #5, !dbg !238
  store ptr addrspace(271) null, ptr @gShenCfm, align 4, !dbg !239
  br label %7, !dbg !240

7:                                                ; preds = %5, %0
  ret void, !dbg !241
}

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !245 dso_local void @ItemHelp_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !246 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ShenCfm_IsOwned(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !247 {
    #dbg_value(ptr %0, !252, !DIExpression(), !253)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !254
  %3 = load i32, ptr %2, align 4, !dbg !255
  switch i32 %3, label %36 [
    i32 0, label %4
    i32 1, label %13
    i32 2, label %23
  ], !dbg !256

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !257
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 11976, !dbg !259
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !260
  %8 = load i32, ptr %7, align 4, !dbg !260
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !257
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !257
  %11 = and i8 %10, 1, !dbg !261
  %12 = zext nneg i8 %11 to i32, !dbg !261
  br label %36, !dbg !262

13:                                               ; preds = %1
  %14 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !263
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3112, !dbg !264
  %16 = load i64, ptr addrspace(271) %15, align 8, !dbg !264
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !265
  %18 = load i32, ptr %17, align 4, !dbg !265
  %19 = zext nneg i32 %18 to i64, !dbg !266
  %20 = lshr i64 %16, %19, !dbg !266
  %21 = trunc i64 %20 to i32, !dbg !267
  %22 = and i32 %21, 1, !dbg !267
  br label %36, !dbg !268

23:                                               ; preds = %1
  %24 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !269
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 3088, !dbg !270
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !271
  %27 = load i32, ptr %26, align 4, !dbg !271
  %28 = sdiv i32 %27, 64, !dbg !272
  %29 = getelementptr inbounds i64, ptr addrspace(271) %25, i32 %28, !dbg !273
  %30 = load i64, ptr addrspace(271) %29, align 8, !dbg !273
  %31 = srem i32 %27, 64, !dbg !274
  %32 = zext nneg i32 %31 to i64, !dbg !275
  %33 = lshr i64 %30, %32, !dbg !275
  %34 = trunc i64 %33 to i32, !dbg !276
  %35 = and i32 %34, 1, !dbg !276
  br label %36, !dbg !277

36:                                               ; preds = %1, %23, %13, %4
  %37 = phi i32 [ %35, %23 ], [ %12, %4 ], [ %22, %13 ], [ 0, %1 ], !dbg !253
  ret i32 %37, !dbg !278
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_Draw() local_unnamed_addr #0 !dbg !279 {
  %1 = alloca %struct.FlashRef, align 4, !DIAssignID !308
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !309
  %3 = alloca %struct.FlashUv, align 4, !DIAssignID !310
    #dbg_assign(i1 poison, !281, !DIExpression(), !310, ptr %3, !DIExpression(), !311)
  %4 = alloca [256 x i8], align 16, !DIAssignID !312
    #dbg_assign(i1 poison, !290, !DIExpression(), !312, ptr %4, !DIExpression(), !311)
  %5 = alloca [256 x i8], align 16, !DIAssignID !313
    #dbg_assign(i1 poison, !295, !DIExpression(), !313, ptr %5, !DIExpression(), !314)
  %6 = alloca %struct.FlashRef, align 4, !DIAssignID !315
    #dbg_assign(i1 poison, !298, !DIExpression(), !315, ptr %6, !DIExpression(), !314)
  %7 = alloca [256 x i8], align 16, !DIAssignID !316
    #dbg_assign(i1 poison, !304, !DIExpression(), !316, ptr %7, !DIExpression(), !317)
  %8 = alloca %struct.FlashRef, align 4, !DIAssignID !318
    #dbg_assign(i1 poison, !307, !DIExpression(), !318, ptr %8, !DIExpression(), !317)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !319
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !320
    #dbg_value(i32 0, !294, !DIExpression(), !311)
    #dbg_value(i32 poison, !294, !DIExpression(), !311)
  %9 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !321
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !324
  tail call void @Flash_Advance(ptr noundef %10) #5, !dbg !325
    #dbg_value(i32 poison, !294, !DIExpression(), !311)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 12
    #dbg_value(i32 0, !294, !DIExpression(), !311)
    #dbg_value(i32 0, !294, !DIExpression(), !311)
  store i32 0, ptr %3, align 4, !dbg !326, !DIAssignID !329
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !329, ptr %3, !DIExpression(), !311)
  store i32 0, ptr %11, align 4, !dbg !330, !DIAssignID !331
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !331, ptr %11, !DIExpression(), !311)
  store i32 256, ptr %12, align 4, !dbg !332, !DIAssignID !333
    #dbg_assign(i32 256, !281, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !333, ptr %12, !DIExpression(), !311)
  store i32 32, ptr %13, align 4, !dbg !334, !DIAssignID !335
    #dbg_assign(i32 32, !281, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !335, ptr %13, !DIExpression(), !311)
  %14 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !336
  %15 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !337
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !337
    #dbg_assign(i1 poison, !338, !DIExpression(), !309, ptr %2, !DIExpression(), !349)
    #dbg_value(ptr %16, !345, !DIExpression(), !349)
    #dbg_value(ptr %4, !346, !DIExpression(), !349)
    #dbg_value(ptr @.str.5, !347, !DIExpression(), !349)
    #dbg_value(ptr %3, !348, !DIExpression(), !349)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !351
  call void @Flash_FindLabel(ptr noundef %16, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #5, !dbg !352
  call void @Flash_ClipSetUv(ptr noundef %16, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !354
  %17 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !355
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !355
    #dbg_assign(i1 poison, !338, !DIExpression(), !308, ptr %1, !DIExpression(), !356)
    #dbg_value(ptr %18, !345, !DIExpression(), !356)
    #dbg_value(ptr %4, !346, !DIExpression(), !356)
    #dbg_value(ptr @.str.6, !347, !DIExpression(), !356)
    #dbg_value(ptr %3, !348, !DIExpression(), !356)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !358
  call void @Flash_FindLabel(ptr noundef %18, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !359
  call void @Flash_ClipSetUv(ptr noundef %18, ptr noundef nonnull %1, ptr noundef nonnull %3) #5, !dbg !360
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !361
    #dbg_value(i32 1, !294, !DIExpression(), !311)
  store i32 0, ptr %3, align 4, !dbg !362, !DIAssignID !329
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !329, ptr %3, !DIExpression(), !311)
  store i32 32, ptr %11, align 4, !dbg !363, !DIAssignID !331
    #dbg_assign(i32 32, !281, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !331, ptr %11, !DIExpression(), !311)
  store i32 256, ptr %12, align 4, !dbg !364, !DIAssignID !333
    #dbg_assign(i32 256, !281, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !333, ptr %12, !DIExpression(), !311)
  store i32 64, ptr %13, align 4, !dbg !365, !DIAssignID !335
    #dbg_assign(i32 64, !281, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !335, ptr %13, !DIExpression(), !311)
  %19 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef 2) #5, !dbg !336
  %20 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !337
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !337
    #dbg_assign(i1 poison, !338, !DIExpression(), !309, ptr %2, !DIExpression(), !349)
    #dbg_value(ptr %21, !345, !DIExpression(), !349)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !351
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #5, !dbg !352
  call void @Flash_ClipSetUv(ptr noundef %21, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !354
  %22 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !355
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !355
    #dbg_assign(i1 poison, !338, !DIExpression(), !308, ptr %1, !DIExpression(), !356)
    #dbg_value(ptr %23, !345, !DIExpression(), !356)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !358
  call void @Flash_FindLabel(ptr noundef %23, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !359
  call void @Flash_ClipSetUv(ptr noundef %23, ptr noundef nonnull %1, ptr noundef nonnull %3) #5, !dbg !360
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !361
    #dbg_value(i32 2, !294, !DIExpression(), !311)
  store i32 0, ptr %3, align 4, !dbg !366, !DIAssignID !329
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !329, ptr %3, !DIExpression(), !311)
  store i32 64, ptr %11, align 4, !dbg !367, !DIAssignID !331
    #dbg_assign(i32 64, !281, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !331, ptr %11, !DIExpression(), !311)
  store i32 256, ptr %12, align 4, !dbg !368, !DIAssignID !333
    #dbg_assign(i32 256, !281, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !333, ptr %12, !DIExpression(), !311)
  store i32 96, ptr %13, align 4, !dbg !369, !DIAssignID !335
    #dbg_assign(i32 96, !281, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !335, ptr %13, !DIExpression(), !311)
  %24 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef 3) #5, !dbg !336
  %25 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !337
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !337
    #dbg_assign(i1 poison, !338, !DIExpression(), !309, ptr %2, !DIExpression(), !349)
    #dbg_value(ptr %26, !345, !DIExpression(), !349)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !351
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #5, !dbg !352
  call void @Flash_ClipSetUv(ptr noundef %26, ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !353
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !354
  %27 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !355
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !355
    #dbg_assign(i1 poison, !338, !DIExpression(), !308, ptr %1, !DIExpression(), !356)
    #dbg_value(ptr %28, !345, !DIExpression(), !356)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !358
  call void @Flash_FindLabel(ptr noundef %28, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !359
  call void @Flash_ClipSetUv(ptr noundef %28, ptr noundef nonnull %1, ptr noundef nonnull %3) #5, !dbg !360
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !361
    #dbg_value(i32 3, !294, !DIExpression(), !311)
  %29 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !370
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 84, !dbg !371
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !371
  %32 = icmp eq i32 %31, 0, !dbg !372
  br i1 %32, label %33, label %40, !dbg !373

33:                                               ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !374
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !375
  %34 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.4, i32 noundef 3) #5, !dbg !376
  %35 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !377
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !377
  call void @Flash_FindLabel(ptr noundef %36, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %6) #5, !dbg !378
  %37 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !379
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !379
  call void @Flash_ClipSetColor(ptr noundef %38, ptr noundef nonnull %6, float noundef 5.000000e-01) #5, !dbg !380
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !381
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !381
  %39 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !382
  br label %40, !dbg !383

40:                                               ; preds = %33, %0
  %41 = phi ptr addrspace(271) [ %39, %33 ], [ %29, %0 ], !dbg !382
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !382
    #dbg_value(ptr %42, !252, !DIExpression(), !384)
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 76, !dbg !386
  %44 = load i32, ptr %43, align 4, !dbg !387
  switch i32 %44, label %88 [
    i32 0, label %45
    i32 1, label %54
    i32 2, label %64
  ], !dbg !388

45:                                               ; preds = %40
  %46 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !389
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 11976, !dbg !390
  %48 = getelementptr inbounds nuw i8, ptr %42, i64 80, !dbg !391
  %49 = load i32, ptr %48, align 4, !dbg !391
  %50 = getelementptr inbounds i8, ptr addrspace(271) %47, i32 %49, !dbg !389
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !389
  %52 = and i8 %51, 1, !dbg !392
  %53 = zext nneg i8 %52 to i32, !dbg !392
  br label %77, !dbg !393

54:                                               ; preds = %40
  %55 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !394
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 3112, !dbg !395
  %57 = load i64, ptr addrspace(271) %56, align 8, !dbg !395
  %58 = getelementptr inbounds nuw i8, ptr %42, i64 80, !dbg !396
  %59 = load i32, ptr %58, align 4, !dbg !396
  %60 = zext nneg i32 %59 to i64, !dbg !397
  %61 = lshr i64 %57, %60, !dbg !397
  %62 = trunc i64 %61 to i32, !dbg !398
  %63 = and i32 %62, 1, !dbg !398
  br label %77, !dbg !399

64:                                               ; preds = %40
  %65 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !400
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 3088, !dbg !401
  %67 = getelementptr inbounds nuw i8, ptr %42, i64 80, !dbg !402
  %68 = load i32, ptr %67, align 4, !dbg !402
  %69 = sdiv i32 %68, 64, !dbg !403
  %70 = getelementptr inbounds i64, ptr addrspace(271) %66, i32 %69, !dbg !404
  %71 = load i64, ptr addrspace(271) %70, align 8, !dbg !404
  %72 = srem i32 %68, 64, !dbg !405
  %73 = zext nneg i32 %72 to i64, !dbg !406
  %74 = lshr i64 %71, %73, !dbg !406
  %75 = trunc i64 %74 to i32, !dbg !407
  %76 = and i32 %75, 1, !dbg !407
  br label %77, !dbg !408

77:                                               ; preds = %45, %54, %64
  %78 = phi i32 [ %76, %64 ], [ %53, %45 ], [ %63, %54 ], !dbg !384
  %79 = icmp eq i32 %78, 0, !dbg !409
  br i1 %79, label %88, label %80, !dbg !410

80:                                               ; preds = %77
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !411
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !412
  %81 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !413
  %82 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !414
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !414
  call void @Flash_FindLabel(ptr noundef %83, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %8) #5, !dbg !415
  %84 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !416
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !416
  call void @Flash_ClipSetColor(ptr noundef %85, ptr noundef nonnull %8, float noundef 5.000000e-01) #5, !dbg !417
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !418
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !418
  %86 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !419
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !422
  br label %88, !dbg !423

88:                                               ; preds = %77, %80, %40
  %89 = phi ptr [ %42, %77 ], [ %87, %80 ], [ %42, %40 ], !dbg !422
    #dbg_value(i32 0, !294, !DIExpression(), !311)
    #dbg_value(i32 poison, !294, !DIExpression(), !311)
  call void @Flash_Draw(ptr noundef %89) #5, !dbg !424
    #dbg_value(i32 poison, !294, !DIExpression(), !311)
  %90 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !425
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 76, !dbg !427
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !427
  %93 = icmp eq i32 %92, 0, !dbg !428
  br i1 %93, label %94, label %97, !dbg !429

94:                                               ; preds = %88
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 80, !dbg !430
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !430
  call void @ItemHelp_Draw(i32 noundef %96) #5, !dbg !432
  br label %97, !dbg !433

97:                                               ; preds = %94, %88
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !434
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !434
  ret void, !dbg !435
}

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !437 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !442 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !451 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local void @ItemHelp_Draw(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_Open(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !455 {
  %3 = alloca %struct.FlashRef, align 4, !DIAssignID !461
    #dbg_assign(i1 poison, !462, !DIExpression(), !461, ptr %3, !DIExpression(), !470)
  %4 = alloca [256 x i8], align 16, !DIAssignID !472
  %5 = alloca %struct.FlashRef, align 4, !DIAssignID !473
    #dbg_assign(i1 poison, !462, !DIExpression(), !473, ptr %5, !DIExpression(), !474)
  %6 = alloca [256 x i8], align 16, !DIAssignID !476
    #dbg_value(i32 %0, !459, !DIExpression(), !477)
    #dbg_value(i32 %1, !460, !DIExpression(), !477)
  %7 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !478
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !479
  store i32 %1, ptr addrspace(271) %8, align 4, !dbg !480
  %9 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !481
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !482
  store i32 %0, ptr addrspace(271) %10, align 4, !dbg !483
  %11 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !484
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !484
    #dbg_assign(i1 poison, !469, !DIExpression(), !476, ptr %6, !DIExpression(), !474)
    #dbg_value(ptr %12, !467, !DIExpression(), !474)
    #dbg_value(i32 0, !468, !DIExpression(), !474)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !485
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !486
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 68, !dbg !487
  %14 = load i32, ptr %13, align 4, !dbg !487
  %15 = add nsw i32 %14, 1, !dbg !488
  %16 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.4, i32 noundef %15) #5, !dbg !489
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %5) #5, !dbg !490
    #dbg_value(ptr %12, !491, !DIExpression(), !498)
    #dbg_value(ptr %5, !496, !DIExpression(), !498)
    #dbg_value(i32 0, !497, !DIExpression(), !498)
  call void @Flash_ClipGotoLabel(ptr noundef %12, ptr noundef nonnull %5, ptr noundef nonnull @.str.11) #5, !dbg !500
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !502
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !502
  %17 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !503
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !504
  store i32 1, ptr addrspace(271) %18, align 4, !dbg !505
  %19 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !506
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !506
    #dbg_assign(i1 poison, !469, !DIExpression(), !472, ptr %4, !DIExpression(), !470)
    #dbg_value(ptr %20, !467, !DIExpression(), !470)
    #dbg_value(i32 1, !468, !DIExpression(), !470)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !507
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !508
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 68, !dbg !509
  %22 = load i32, ptr %21, align 4, !dbg !509
  %23 = add nsw i32 %22, 1, !dbg !510
  %24 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef %23) #5, !dbg !511
  call void @Flash_FindLabel(ptr noundef %20, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #5, !dbg !512
    #dbg_value(ptr %20, !491, !DIExpression(), !513)
    #dbg_value(ptr %3, !496, !DIExpression(), !513)
    #dbg_value(i32 1, !497, !DIExpression(), !513)
  call void @Flash_ClipGotoLabel(ptr noundef %20, ptr noundef nonnull %3, ptr noundef nonnull @.str.10) #5, !dbg !515
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !516
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !516
  %25 = icmp eq i32 %0, 0, !dbg !517
  %26 = zext i1 %25 to i32, !dbg !518
  %27 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !519
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 84, !dbg !520
  store i32 %26, ptr addrspace(271) %28, align 4, !dbg !521
  %29 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !522
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !522
  call void @Flash_GotoLabel(ptr noundef %30, ptr noundef nonnull @.str.7, i32 noundef 1) #5, !dbg !523
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat
declare !dbg !525 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_MoveCursor(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !528 {
  %3 = alloca %struct.FlashRef, align 4, !DIAssignID !532
    #dbg_assign(i1 poison, !462, !DIExpression(), !532, ptr %3, !DIExpression(), !533)
  %4 = alloca [256 x i8], align 16, !DIAssignID !535
  %5 = alloca %struct.FlashRef, align 4, !DIAssignID !536
    #dbg_assign(i1 poison, !462, !DIExpression(), !536, ptr %5, !DIExpression(), !537)
  %6 = alloca [256 x i8], align 16, !DIAssignID !539
    #dbg_value(ptr %0, !530, !DIExpression(), !540)
    #dbg_value(i32 %1, !531, !DIExpression(), !540)
    #dbg_assign(i1 poison, !469, !DIExpression(), !539, ptr %6, !DIExpression(), !537)
    #dbg_value(ptr %0, !467, !DIExpression(), !537)
    #dbg_value(i32 0, !468, !DIExpression(), !537)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !541
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !542
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !543
  %8 = load i32, ptr %7, align 4, !dbg !543
  %9 = add nsw i32 %8, 1, !dbg !544
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.4, i32 noundef %9) #5, !dbg !545
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %6, ptr noundef nonnull %5) #5, !dbg !546
    #dbg_value(ptr %0, !491, !DIExpression(), !547)
    #dbg_value(ptr %5, !496, !DIExpression(), !547)
    #dbg_value(i32 0, !497, !DIExpression(), !547)
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.11) #5, !dbg !549
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !550
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !550
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !551
  store i32 0, ptr %11, align 4, !dbg !552
  %12 = load i32, ptr %7, align 4, !dbg !553
  %13 = add nsw i32 %12, %1, !dbg !554
  store i32 %13, ptr %7, align 4, !dbg !555
    #dbg_value(ptr %7, !556, !DIExpression(), !563)
    #dbg_value(i32 2, !562, !DIExpression(), !563)
  %14 = icmp slt i32 %13, 0, !dbg !565
  br i1 %14, label %17, label %15, !dbg !567

15:                                               ; preds = %2
  %16 = icmp samesign ugt i32 %13, 2, !dbg !568
  br i1 %16, label %17, label %19, !dbg !570

17:                                               ; preds = %15, %2
  %18 = phi i32 [ 2, %2 ], [ 0, %15 ]
  store i32 %18, ptr %7, align 4, !dbg !571
  br label %19, !dbg !572

19:                                               ; preds = %15, %17
  %20 = phi i32 [ %13, %15 ], [ %18, %17 ], !dbg !573
    #dbg_assign(i1 poison, !469, !DIExpression(), !535, ptr %4, !DIExpression(), !533)
    #dbg_value(ptr %0, !467, !DIExpression(), !533)
    #dbg_value(i32 1, !468, !DIExpression(), !533)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !574
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !575
  %21 = add nuw nsw i32 %20, 1, !dbg !576
  %22 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef %21) #5, !dbg !577
  call void @Flash_FindLabel(ptr noundef nonnull %0, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #5, !dbg !578
    #dbg_value(ptr %0, !491, !DIExpression(), !579)
    #dbg_value(ptr %3, !496, !DIExpression(), !579)
    #dbg_value(i32 1, !497, !DIExpression(), !579)
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %0, ptr noundef nonnull %3, ptr noundef nonnull @.str.10) #5, !dbg !581
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !582
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !582
  %23 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !583
  ret void, !dbg !584
}

; Function Attrs: noimplicitfloat
declare !dbg !585 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_PlayPlateOk(ptr noundef %0) local_unnamed_addr #0 !dbg !589 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !596
    #dbg_assign(i1 poison, !594, !DIExpression(), !596, ptr %2, !DIExpression(), !597)
  %3 = alloca [256 x i8], align 16, !DIAssignID !598
    #dbg_assign(i1 poison, !595, !DIExpression(), !598, ptr %3, !DIExpression(), !597)
    #dbg_value(ptr %0, !593, !DIExpression(), !597)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !599
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !600
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !601
  %5 = load i32, ptr %4, align 4, !dbg !601
  %6 = add nsw i32 %5, 1, !dbg !602
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef %6) #5, !dbg !603
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !604
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @.str.8) #5, !dbg !605
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !606
  ret void, !dbg !607
}

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ShenCfm_Update(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !611 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !616
    #dbg_assign(i1 poison, !594, !DIExpression(), !616, ptr %2, !DIExpression(), !617)
  %3 = alloca [256 x i8], align 16, !DIAssignID !624
    #dbg_value(ptr %0, !615, !DIExpression(), !625)
  %4 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !626
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !627
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !628
  switch i32 %6, label %100 [
    i32 0, label %7
    i32 1, label %95
  ], !dbg !629

7:                                                ; preds = %1
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !630
  %9 = and i32 %8, 8, !dbg !631
  %10 = icmp eq i32 %9, 0, !dbg !632
  br i1 %10, label %13, label %11, !dbg !633

11:                                               ; preds = %7
  %12 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !634
  tail call void @ShenCfm_MoveCursor(ptr noundef %12, i32 noundef -1) #6, !dbg !636
  br label %100, !dbg !637

13:                                               ; preds = %7
  %14 = and i32 %8, 4, !dbg !638
  %15 = icmp eq i32 %14, 0, !dbg !639
  br i1 %15, label %18, label %16, !dbg !640

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !641
  tail call void @ShenCfm_MoveCursor(ptr noundef %17, i32 noundef 1) #6, !dbg !643
  br label %100, !dbg !644

18:                                               ; preds = %13
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !645
  %20 = and i32 %19, 512, !dbg !646
  %21 = icmp eq i32 %20, 0, !dbg !647
  br i1 %21, label %90, label %22, !dbg !648

22:                                               ; preds = %18
  %23 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !649
    #dbg_assign(i1 poison, !595, !DIExpression(), !624, ptr %3, !DIExpression(), !617)
    #dbg_value(ptr %23, !593, !DIExpression(), !617)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !650
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !651
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 68, !dbg !652
  %25 = load i32, ptr %24, align 4, !dbg !652
  %26 = add nsw i32 %25, 1, !dbg !653
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef %26) #5, !dbg !654
  call void @Flash_FindLabel(ptr noundef %23, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !655
  call void @Flash_ClipGotoLabel(ptr noundef %23, ptr noundef nonnull %2, ptr noundef nonnull @.str.8) #5, !dbg !656
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !657
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !657
  %28 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !658
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 84, !dbg !660
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !660
  %31 = icmp eq i32 %30, 0, !dbg !661
  br i1 %31, label %32, label %36, !dbg !662

32:                                               ; preds = %22
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 68, !dbg !663
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !663
  %35 = icmp eq i32 %34, 2, !dbg !664
  br i1 %35, label %79, label %36, !dbg !665

36:                                               ; preds = %32, %22
  %37 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !666
    #dbg_value(ptr %37, !252, !DIExpression(), !667)
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 76, !dbg !669
  %39 = load i32, ptr %38, align 4, !dbg !670
  switch i32 %39, label %81 [
    i32 0, label %40
    i32 1, label %49
    i32 2, label %59
  ], !dbg !671

40:                                               ; preds = %36
  %41 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !672
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 11976, !dbg !673
  %43 = getelementptr inbounds nuw i8, ptr %37, i64 80, !dbg !674
  %44 = load i32, ptr %43, align 4, !dbg !674
  %45 = getelementptr inbounds i8, ptr addrspace(271) %42, i32 %44, !dbg !672
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !672
  %47 = and i8 %46, 1, !dbg !675
  %48 = zext nneg i8 %47 to i32, !dbg !675
  br label %72, !dbg !676

49:                                               ; preds = %36
  %50 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !677
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 3112, !dbg !678
  %52 = load i64, ptr addrspace(271) %51, align 8, !dbg !678
  %53 = getelementptr inbounds nuw i8, ptr %37, i64 80, !dbg !679
  %54 = load i32, ptr %53, align 4, !dbg !679
  %55 = zext nneg i32 %54 to i64, !dbg !680
  %56 = lshr i64 %52, %55, !dbg !680
  %57 = trunc i64 %56 to i32, !dbg !681
  %58 = and i32 %57, 1, !dbg !681
  br label %72, !dbg !682

59:                                               ; preds = %36
  %60 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !683
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 3088, !dbg !684
  %62 = getelementptr inbounds nuw i8, ptr %37, i64 80, !dbg !685
  %63 = load i32, ptr %62, align 4, !dbg !685
  %64 = sdiv i32 %63, 64, !dbg !686
  %65 = getelementptr inbounds i64, ptr addrspace(271) %61, i32 %64, !dbg !687
  %66 = load i64, ptr addrspace(271) %65, align 8, !dbg !687
  %67 = srem i32 %63, 64, !dbg !688
  %68 = zext nneg i32 %67 to i64, !dbg !689
  %69 = lshr i64 %66, %68, !dbg !689
  %70 = trunc i64 %69 to i32, !dbg !690
  %71 = and i32 %70, 1, !dbg !690
  br label %72, !dbg !691

72:                                               ; preds = %40, %49, %59
  %73 = phi i32 [ %71, %59 ], [ %48, %40 ], [ %58, %49 ], !dbg !667
  %74 = icmp eq i32 %73, 0, !dbg !692
  br i1 %74, label %81, label %75, !dbg !693

75:                                               ; preds = %72
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 68, !dbg !694
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !694
  %78 = icmp eq i32 %77, 0, !dbg !695
  br i1 %78, label %79, label %81, !dbg !696

79:                                               ; preds = %75, %32
  %80 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #5, !dbg !697
  br label %100, !dbg !699

81:                                               ; preds = %36, %75, %72
  %82 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !700
  %83 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !702
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 68, !dbg !704
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !704
  %86 = icmp eq i32 %85, 2, !dbg !705
  br i1 %86, label %87, label %89, !dbg !706

87:                                               ; preds = %81
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 72, !dbg !707
  store i32 1, ptr addrspace(271) %88, align 4, !dbg !709
  call void @ItemHelp_Open() #5, !dbg !710
  br label %100

89:                                               ; preds = %81
  store i32 %85, ptr %0, align 4, !dbg !711
  br label %100, !dbg !713

90:                                               ; preds = %18
  %91 = and i32 %19, 1024, !dbg !714
  %92 = icmp eq i32 %91, 0, !dbg !716
  br i1 %92, label %100, label %93, !dbg !717

93:                                               ; preds = %90
  store i32 1, ptr %0, align 4, !dbg !718
  %94 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !720
  br label %100, !dbg !721

95:                                               ; preds = %1
  %96 = load i64, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 392) to ptr addrspace(271)), align 8, !dbg !722
  %97 = and i64 %96, 6597069766656, !dbg !724
  %98 = icmp eq i64 %97, 0, !dbg !725
  br i1 %98, label %100, label %99, !dbg !726

99:                                               ; preds = %95
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !727
  tail call void @ItemHelp_Close() #5, !dbg !729
  br label %100, !dbg !730

100:                                              ; preds = %1, %16, %90, %79, %87, %11, %99, %95, %93, %89
  %101 = phi i32 [ 1, %93 ], [ 1, %89 ], [ 0, %95 ], [ 0, %99 ], [ 0, %11 ], [ 0, %87 ], [ 0, %79 ], [ 0, %90 ], [ 0, %16 ], [ 0, %1 ], !dbg !625
  ret i32 %101, !dbg !731
}

; Function Attrs: noimplicitfloat
declare !dbg !732 dso_local void @ItemHelp_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !733 dso_local void @ItemHelp_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ShenCfm_Close() local_unnamed_addr #0 !dbg !734 {
  %1 = load ptr addrspace(271), ptr @gShenCfm, align 4, !dbg !735
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !735
  tail call void @Flash_GotoLabel(ptr noundef %2, ptr noundef nonnull @.str.9, i32 noundef 1) #5, !dbg !736
  ret void, !dbg !737
}

; Function Attrs: noimplicitfloat
declare !dbg !738 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!104, !105, !106, !107, !108, !109, !110}
!llvm.ident = !{!111}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gShenCfm", scope: !2, file: !19, line: 40, type: !73, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/sys/late_a_b.c", directory: "/src")
!4 = !{!5, !6, !10, !13, !14}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !8, line: 20, baseType: !15)
!15 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!16 = !{!0, !17, !24, !29, !34, !39, !44, !49, !51, !56, !61, !66, !71}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 62, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "src/sys/late_a_b.c", directory: "/src")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 488, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!22 = !{!23}
!23 = !DISubrange(count: 61)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 70, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 520, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 65)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 76, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 432, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 54)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !19, line: 80, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 512, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 64)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !19, line: 138, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 168, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 21)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !19, line: 139, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 160, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 20)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !19, line: 140, type: !41, isLocal: true, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !19, line: 184, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 104, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 13)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !19, line: 215, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 48, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 6)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !19, line: 261, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 112, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 14)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !19, line: 49, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 12)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !19, line: 51, type: !53, isLocal: true, isDefinition: true)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "ShenCfm", file: !75, line: 135, baseType: !76)
!75 = !DIFile(filename: "include/sys/late_a.h", directory: "/src")
!76 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ShenCfm", file: !75, line: 127, size: 704, elements: !77)
!77 = !{!78, !97, !99, !100, !101, !102, !103}
!78 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !76, file: !75, line: 128, baseType: !79, size: 352)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 352, elements: !95)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !81, line: 30, baseType: !82)
!81 = !DIFile(filename: "include/battle/view_a.h", directory: "/src")
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !81, line: 26, size: 352, elements: !83)
!83 = !{!84, !90, !91}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !82, file: !81, line: 27, baseType: !85, size: 96)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 96, elements: !88)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !87)
!87 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!88 = !{!89}
!89 = !DISubrange(count: 3)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !82, file: !81, line: 28, baseType: !86, size: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !82, file: !81, line: 29, baseType: !92, size: 224, offset: 128)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 224, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 7)
!95 = !{!96}
!96 = !DISubrange(count: 1)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !76, file: !75, line: 129, baseType: !98, size: 192, offset: 352)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 192, elements: !59)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !76, file: !75, line: 130, baseType: !86, size: 32, offset: 544)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !76, file: !75, line: 131, baseType: !86, size: 32, offset: 576)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !76, file: !75, line: 132, baseType: !86, size: 32, offset: 608)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !76, file: !75, line: 133, baseType: !86, size: 32, offset: 640)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "hasDetail", scope: !76, file: !75, line: 134, baseType: !86, size: 32, offset: 672)
!104 = !{i32 7, !"Dwarf Version", i32 4}
!105 = !{i32 2, !"Debug Info Version", i32 3}
!106 = !{i32 1, !"wchar_size", i32 2}
!107 = !{i32 8, !"PIC Level", i32 2}
!108 = !{i32 7, !"uwtable", i32 2}
!109 = !{i32 1, !"MaxTLSAlign", i32 65536}
!110 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!111 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!112 = distinct !DISubprogram(name: "ShenCfm_Init", scope: !19, file: !19, line: 56, type: !113, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !116, keyInstructions: true)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "pack", arg: 1, scope: !112, file: !19, line: 56, type: !115)
!118 = !DILocalVariable(name: "res", scope: !112, file: !19, line: 57, type: !119)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTexRes", file: !81, line: 55, baseType: !121)
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTexRes", file: !81, line: 52, size: 160, elements: !122)
!122 = !{!123, !127}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !121, file: !81, line: 53, baseType: !124, size: 128)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 128, elements: !125)
!125 = !{!126}
!126 = !DISubrange(count: 4)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !121, file: !81, line: 54, baseType: !6, size: 32, offset: 128)
!128 = distinct !DIAssignID()
!129 = !DILocation(line: 0, scope: !112)
!130 = !DILocation(line: 57, column: 5, scope: !112)
!131 = distinct !DIAssignID()
!132 = !DILocation(line: 59, column: 16, scope: !112, atomGroup: 2, atomRank: 3)
!133 = !DILocation(line: 59, column: 16, scope: !112, atomGroup: 2, atomRank: 2)
!134 = !DILocation(line: 59, column: 14, scope: !112, atomGroup: 2, atomRank: 1)
!135 = !DILocation(line: 60, column: 5, scope: !112)
!136 = !DILocation(line: 63, column: 37, scope: !112)
!137 = !DILocation(line: 63, column: 70, scope: !112)
!138 = !DILocation(line: 63, column: 111, scope: !112)
!139 = !DILocation(line: 63, column: 66, scope: !112, atomGroup: 3, atomRank: 2)
!140 = !DILocation(line: 63, column: 9, scope: !112, atomGroup: 3, atomRank: 1)
!141 = distinct !DIAssignID()
!142 = !DILocation(line: 64, column: 31, scope: !112)
!143 = !DILocation(line: 64, column: 5, scope: !112)
!144 = !DILocation(line: 65, column: 24, scope: !112)
!145 = !DILocation(line: 65, column: 29, scope: !112)
!146 = !DILocation(line: 65, column: 29, scope: !112, atomGroup: 4, atomRank: 2)
!147 = !DILocation(line: 65, column: 5, scope: !112)
!148 = !DILocation(line: 65, column: 15, scope: !112)
!149 = !DILocation(line: 65, column: 22, scope: !112, atomGroup: 4, atomRank: 1)
!150 = !DILocation(line: 66, column: 24, scope: !112)
!151 = !DILocation(line: 66, column: 29, scope: !112)
!152 = !DILocation(line: 66, column: 33, scope: !112, atomGroup: 5, atomRank: 2)
!153 = !DILocation(line: 66, column: 5, scope: !112)
!154 = !DILocation(line: 66, column: 22, scope: !112, atomGroup: 5, atomRank: 1)
!155 = !DILocation(line: 67, column: 24, scope: !112)
!156 = !DILocation(line: 67, column: 29, scope: !112)
!157 = !DILocation(line: 67, column: 33, scope: !112, atomGroup: 6, atomRank: 2)
!158 = !DILocation(line: 67, column: 5, scope: !112)
!159 = !DILocation(line: 67, column: 22, scope: !112, atomGroup: 6, atomRank: 1)
!160 = !DILocation(line: 68, column: 24, scope: !112)
!161 = !DILocation(line: 68, column: 29, scope: !112)
!162 = !DILocation(line: 68, column: 33, scope: !112, atomGroup: 7, atomRank: 2)
!163 = !DILocation(line: 68, column: 5, scope: !112)
!164 = !DILocation(line: 68, column: 22, scope: !112, atomGroup: 7, atomRank: 1)
!165 = !DILocation(line: 71, column: 70, scope: !112)
!166 = !DILocation(line: 71, column: 111, scope: !112)
!167 = !DILocation(line: 71, column: 66, scope: !112, atomGroup: 8, atomRank: 2)
!168 = !DILocation(line: 71, column: 9, scope: !112, atomGroup: 8, atomRank: 1)
!169 = distinct !DIAssignID()
!170 = !DILocation(line: 72, column: 31, scope: !112)
!171 = !DILocation(line: 72, column: 5, scope: !112)
!172 = !DILocation(line: 73, column: 24, scope: !112)
!173 = !DILocation(line: 73, column: 29, scope: !112)
!174 = !DILocation(line: 73, column: 29, scope: !112, atomGroup: 9, atomRank: 2)
!175 = !DILocation(line: 73, column: 5, scope: !112)
!176 = !DILocation(line: 73, column: 22, scope: !112, atomGroup: 9, atomRank: 1)
!177 = !DILocation(line: 74, column: 24, scope: !112)
!178 = !DILocation(line: 74, column: 29, scope: !112)
!179 = !DILocation(line: 74, column: 33, scope: !112, atomGroup: 10, atomRank: 2)
!180 = !DILocation(line: 74, column: 5, scope: !112)
!181 = !DILocation(line: 74, column: 22, scope: !112, atomGroup: 10, atomRank: 1)
!182 = !DILocation(line: 77, column: 18, scope: !112)
!183 = !DILocation(line: 77, column: 94, scope: !112)
!184 = !DILocation(line: 77, column: 135, scope: !112)
!185 = !DILocation(line: 77, column: 90, scope: !112)
!186 = !DILocation(line: 77, column: 35, scope: !112)
!187 = !DILocation(line: 77, column: 154, scope: !112)
!188 = !DILocation(line: 77, column: 144, scope: !112)
!189 = !DILocation(line: 77, column: 5, scope: !112)
!190 = !DILocation(line: 78, column: 16, scope: !112)
!191 = !DILocation(line: 78, column: 5, scope: !112)
!192 = !DILocation(line: 81, column: 78, scope: !112)
!193 = !DILocation(line: 81, column: 119, scope: !112)
!194 = !DILocation(line: 81, column: 74, scope: !112)
!195 = !DILocation(line: 81, column: 19, scope: !112)
!196 = !DILocation(line: 81, column: 5, scope: !112)
!197 = !DILocation(line: 82, column: 1, scope: !112)
!198 = !DILocation(line: 82, column: 1, scope: !112, atomGroup: 11, atomRank: 1)
!199 = !DISubprogram(name: "Heap_Alloc", scope: !200, file: !200, line: 23, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!201 = !DISubroutineType(types: !202)
!202 = !{!203, !86, !11, !86, !86}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!204 = !DISubprogram(name: "memset", scope: !19, file: !19, line: 17, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!205 = !DISubroutineType(types: !206)
!206 = !{!203, !203, !86, !11}
!207 = !DISubprogram(name: "Res_RelocateOffsets", scope: !19, file: !19, line: 20, type: !208, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !203, !203, !203}
!210 = !DISubprogram(name: "Flash_Create", scope: !19, file: !19, line: 21, type: !211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!211 = !DISubroutineType(types: !212)
!212 = !{null, !213, !203, !203}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!214 = !DISubprogram(name: "Flash_Play", scope: !19, file: !19, line: 25, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !213, !86}
!217 = !DISubprogram(name: "ItemHelp_Init", scope: !19, file: !19, line: 33, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!218 = !DISubroutineType(types: !219)
!219 = !{null, !203}
!220 = distinct !DISubprogram(name: "ShenCfm_Term", scope: !19, file: !19, line: 85, type: !221, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !223, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{null}
!223 = !{!224}
!224 = !DILocalVariable(name: "i", scope: !220, file: !19, line: 86, type: !86)
!225 = !DILocation(line: 0, scope: !220)
!226 = !DILocation(line: 89, column: 24, scope: !227)
!227 = distinct !DILexicalBlock(scope: !228, file: !19, line: 88, column: 29)
!228 = distinct !DILexicalBlock(scope: !220, file: !19, line: 88, column: 5)
!229 = !DILocation(line: 89, column: 23, scope: !227)
!230 = !DILocation(line: 89, column: 9, scope: !227)
!231 = !DILocation(line: 91, column: 5, scope: !220)
!232 = !DILocation(line: 92, column: 9, scope: !233)
!233 = distinct !DILexicalBlock(scope: !220, file: !19, line: 92, column: 9)
!234 = !DILocation(line: 92, column: 18, scope: !233, atomGroup: 6, atomRank: 2)
!235 = !DILocation(line: 92, column: 18, scope: !233, atomGroup: 6, atomRank: 1)
!236 = !DILocation(line: 93, column: 19, scope: !237)
!237 = distinct !DILexicalBlock(scope: !233, file: !19, line: 92, column: 24)
!238 = !DILocation(line: 93, column: 9, scope: !237)
!239 = !DILocation(line: 94, column: 18, scope: !237, atomGroup: 7, atomRank: 1)
!240 = !DILocation(line: 95, column: 5, scope: !237)
!241 = !DILocation(line: 96, column: 1, scope: !220, atomGroup: 8, atomRank: 1)
!242 = !DISubprogram(name: "Flash_Destroy", scope: !19, file: !19, line: 22, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = !DISubroutineType(types: !244)
!244 = !{null, !213}
!245 = !DISubprogram(name: "ItemHelp_Term", scope: !19, file: !19, line: 34, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!246 = !DISubprogram(name: "Heap_Free", scope: !200, file: !200, line: 24, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!247 = distinct !DISubprogram(name: "ShenCfm_IsOwned", scope: !19, file: !19, line: 99, type: !248, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !251, keyInstructions: true)
!248 = !DISubroutineType(types: !249)
!249 = !{!86, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!251 = !{!252}
!252 = !DILocalVariable(name: "cfm", arg: 1, scope: !247, file: !19, line: 99, type: !250)
!253 = !DILocation(line: 0, scope: !247)
!254 = !DILocation(line: 100, column: 18, scope: !247)
!255 = !DILocation(line: 100, column: 18, scope: !247, atomGroup: 1, atomRank: 2)
!256 = !DILocation(line: 100, column: 5, scope: !247, atomGroup: 1, atomRank: 1)
!257 = !DILocation(line: 102, column: 16, scope: !258)
!258 = distinct !DILexicalBlock(scope: !247, file: !19, line: 100, column: 24)
!259 = !DILocation(line: 102, column: 27, scope: !258)
!260 = !DILocation(line: 102, column: 37, scope: !258)
!261 = !DILocation(line: 102, column: 41, scope: !258, atomGroup: 2, atomRank: 2)
!262 = !DILocation(line: 102, column: 9, scope: !258, atomGroup: 2, atomRank: 1)
!263 = !DILocation(line: 104, column: 17, scope: !258)
!264 = !DILocation(line: 104, column: 28, scope: !258)
!265 = !DILocation(line: 104, column: 46, scope: !258)
!266 = !DILocation(line: 104, column: 38, scope: !258)
!267 = !DILocation(line: 104, column: 16, scope: !258, atomGroup: 3, atomRank: 2)
!268 = !DILocation(line: 104, column: 9, scope: !258, atomGroup: 3, atomRank: 1)
!269 = !DILocation(line: 106, column: 21, scope: !258)
!270 = !DILocation(line: 106, column: 33, scope: !258)
!271 = !DILocation(line: 106, column: 51, scope: !258)
!272 = !DILocation(line: 106, column: 55, scope: !258)
!273 = !DILocation(line: 106, column: 18, scope: !258)
!274 = !DILocation(line: 106, column: 74, scope: !258)
!275 = !DILocation(line: 106, column: 62, scope: !258)
!276 = !DILocation(line: 106, column: 16, scope: !258, atomGroup: 4, atomRank: 2)
!277 = !DILocation(line: 106, column: 9, scope: !258, atomGroup: 4, atomRank: 1)
!278 = !DILocation(line: 111, column: 1, scope: !247, atomGroup: 7, atomRank: 1)
!279 = distinct !DISubprogram(name: "ShenCfm_Draw", scope: !19, file: !19, line: 125, type: !221, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !280, keyInstructions: true)
!280 = !{!281, !290, !294, !295, !298, !304, !307}
!281 = !DILocalVariable(name: "uv", scope: !279, file: !19, line: 126, type: !282)
!282 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashUv", file: !81, line: 45, baseType: !283)
!283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashUv", file: !81, line: 39, size: 160, elements: !284)
!284 = !{!285, !286, !287, !288, !289}
!285 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !283, file: !81, line: 40, baseType: !86, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !283, file: !81, line: 41, baseType: !86, size: 32, offset: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !283, file: !81, line: 42, baseType: !86, size: 32, offset: 64)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !283, file: !81, line: 43, baseType: !86, size: 32, offset: 96)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !283, file: !81, line: 44, baseType: !86, size: 32, offset: 128)
!290 = !DILocalVariable(name: "name", scope: !279, file: !19, line: 127, type: !291)
!291 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 2048, elements: !292)
!292 = !{!293}
!293 = !DISubrange(count: 256)
!294 = !DILocalVariable(name: "i", scope: !279, file: !19, line: 128, type: !86)
!295 = !DILocalVariable(name: "name2", scope: !296, file: !19, line: 143, type: !291)
!296 = distinct !DILexicalBlock(scope: !297, file: !19, line: 142, column: 31)
!297 = distinct !DILexicalBlock(scope: !279, file: !19, line: 142, column: 9)
!298 = !DILocalVariable(name: "ref", scope: !296, file: !19, line: 144, type: !299)
!299 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !81, line: 36, baseType: !300)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !81, line: 33, size: 64, elements: !301)
!301 = !{!302, !303}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !300, file: !81, line: 34, baseType: !86, size: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !300, file: !81, line: 35, baseType: !86, size: 32, offset: 32)
!304 = !DILocalVariable(name: "name2", scope: !305, file: !19, line: 151, type: !291)
!305 = distinct !DILexicalBlock(scope: !306, file: !19, line: 150, column: 36)
!306 = distinct !DILexicalBlock(scope: !279, file: !19, line: 150, column: 9)
!307 = !DILocalVariable(name: "ref", scope: !305, file: !19, line: 152, type: !299)
!308 = distinct !DIAssignID()
!309 = distinct !DIAssignID()
!310 = distinct !DIAssignID()
!311 = !DILocation(line: 0, scope: !279)
!312 = distinct !DIAssignID()
!313 = distinct !DIAssignID()
!314 = !DILocation(line: 0, scope: !296)
!315 = distinct !DIAssignID()
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 0, scope: !305)
!318 = distinct !DIAssignID()
!319 = !DILocation(line: 126, column: 5, scope: !279)
!320 = !DILocation(line: 127, column: 5, scope: !279)
!321 = !DILocation(line: 131, column: 24, scope: !322)
!322 = distinct !DILexicalBlock(scope: !323, file: !19, line: 130, column: 29)
!323 = distinct !DILexicalBlock(scope: !279, file: !19, line: 130, column: 5)
!324 = !DILocation(line: 131, column: 23, scope: !322)
!325 = !DILocation(line: 131, column: 9, scope: !322)
!326 = !DILocation(line: 134, column: 15, scope: !327, atomGroup: 9, atomRank: 1)
!327 = distinct !DILexicalBlock(scope: !328, file: !19, line: 133, column: 29)
!328 = distinct !DILexicalBlock(scope: !279, file: !19, line: 133, column: 5)
!329 = distinct !DIAssignID()
!330 = !DILocation(line: 135, column: 15, scope: !327, atomGroup: 10, atomRank: 1)
!331 = distinct !DIAssignID()
!332 = !DILocation(line: 136, column: 15, scope: !327, atomGroup: 11, atomRank: 1)
!333 = distinct !DIAssignID()
!334 = !DILocation(line: 137, column: 15, scope: !327, atomGroup: 12, atomRank: 1)
!335 = distinct !DIAssignID()
!336 = !DILocation(line: 138, column: 9, scope: !327)
!337 = !DILocation(line: 139, column: 27, scope: !327)
!338 = !DILocalVariable(name: "ref", scope: !339, file: !19, line: 115, type: !299)
!339 = distinct !DISubprogram(name: "ShenCfm_SetClipUv", scope: !19, file: !19, line: 114, type: !340, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !344, keyInstructions: true)
!340 = !DISubroutineType(types: !341)
!341 = !{null, !213, !342, !342, !343}
!342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !282, size: 64)
!344 = !{!345, !346, !347, !348, !338}
!345 = !DILocalVariable(name: "flash", arg: 1, scope: !339, file: !19, line: 114, type: !213)
!346 = !DILocalVariable(name: "parent", arg: 2, scope: !339, file: !19, line: 114, type: !342)
!347 = !DILocalVariable(name: "name", arg: 3, scope: !339, file: !19, line: 114, type: !342)
!348 = !DILocalVariable(name: "uv", arg: 4, scope: !339, file: !19, line: 114, type: !343)
!349 = !DILocation(line: 0, scope: !339, inlinedAt: !350)
!350 = distinct !DILocation(line: 139, column: 9, scope: !327)
!351 = !DILocation(line: 115, column: 5, scope: !339, inlinedAt: !350)
!352 = !DILocation(line: 117, column: 5, scope: !339, inlinedAt: !350)
!353 = !DILocation(line: 118, column: 5, scope: !339, inlinedAt: !350)
!354 = !DILocation(line: 119, column: 1, scope: !339, inlinedAt: !350)
!355 = !DILocation(line: 140, column: 27, scope: !327)
!356 = !DILocation(line: 0, scope: !339, inlinedAt: !357)
!357 = distinct !DILocation(line: 140, column: 9, scope: !327)
!358 = !DILocation(line: 115, column: 5, scope: !339, inlinedAt: !357)
!359 = !DILocation(line: 117, column: 5, scope: !339, inlinedAt: !357)
!360 = !DILocation(line: 118, column: 5, scope: !339, inlinedAt: !357)
!361 = !DILocation(line: 119, column: 1, scope: !339, inlinedAt: !357)
!362 = !DILocation(line: 134, column: 15, scope: !327, atomGroup: 30, atomRank: 1)
!363 = !DILocation(line: 135, column: 15, scope: !327, atomGroup: 31, atomRank: 1)
!364 = !DILocation(line: 136, column: 15, scope: !327, atomGroup: 32, atomRank: 1)
!365 = !DILocation(line: 137, column: 15, scope: !327, atomGroup: 33, atomRank: 1)
!366 = !DILocation(line: 134, column: 15, scope: !327, atomGroup: 36, atomRank: 1)
!367 = !DILocation(line: 135, column: 15, scope: !327, atomGroup: 37, atomRank: 1)
!368 = !DILocation(line: 136, column: 15, scope: !327, atomGroup: 38, atomRank: 1)
!369 = !DILocation(line: 137, column: 15, scope: !327, atomGroup: 39, atomRank: 1)
!370 = !DILocation(line: 142, column: 10, scope: !297)
!371 = !DILocation(line: 142, column: 20, scope: !297)
!372 = !DILocation(line: 142, column: 10, scope: !297, atomGroup: 15, atomRank: 2)
!373 = !DILocation(line: 142, column: 9, scope: !297, atomGroup: 15, atomRank: 1)
!374 = !DILocation(line: 143, column: 9, scope: !296)
!375 = !DILocation(line: 144, column: 9, scope: !296)
!376 = !DILocation(line: 146, column: 9, scope: !296)
!377 = !DILocation(line: 147, column: 25, scope: !296)
!378 = !DILocation(line: 147, column: 9, scope: !296)
!379 = !DILocation(line: 148, column: 28, scope: !296)
!380 = !DILocation(line: 148, column: 9, scope: !296)
!381 = !DILocation(line: 149, column: 5, scope: !297)
!382 = !DILocation(line: 150, column: 25, scope: !306)
!383 = !DILocation(line: 149, column: 5, scope: !296)
!384 = !DILocation(line: 0, scope: !247, inlinedAt: !385)
!385 = distinct !DILocation(line: 150, column: 9, scope: !306)
!386 = !DILocation(line: 100, column: 18, scope: !247, inlinedAt: !385)
!387 = !DILocation(line: 100, column: 18, scope: !247, inlinedAt: !385, atomGroup: 1, atomRank: 2)
!388 = !DILocation(line: 100, column: 5, scope: !247, inlinedAt: !385, atomGroup: 1, atomRank: 1)
!389 = !DILocation(line: 102, column: 16, scope: !258, inlinedAt: !385)
!390 = !DILocation(line: 102, column: 27, scope: !258, inlinedAt: !385)
!391 = !DILocation(line: 102, column: 37, scope: !258, inlinedAt: !385)
!392 = !DILocation(line: 102, column: 41, scope: !258, inlinedAt: !385, atomGroup: 2, atomRank: 2)
!393 = !DILocation(line: 102, column: 9, scope: !258, inlinedAt: !385, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 104, column: 17, scope: !258, inlinedAt: !385)
!395 = !DILocation(line: 104, column: 28, scope: !258, inlinedAt: !385)
!396 = !DILocation(line: 104, column: 46, scope: !258, inlinedAt: !385)
!397 = !DILocation(line: 104, column: 38, scope: !258, inlinedAt: !385)
!398 = !DILocation(line: 104, column: 16, scope: !258, inlinedAt: !385, atomGroup: 3, atomRank: 2)
!399 = !DILocation(line: 104, column: 9, scope: !258, inlinedAt: !385, atomGroup: 3, atomRank: 1)
!400 = !DILocation(line: 106, column: 21, scope: !258, inlinedAt: !385)
!401 = !DILocation(line: 106, column: 33, scope: !258, inlinedAt: !385)
!402 = !DILocation(line: 106, column: 51, scope: !258, inlinedAt: !385)
!403 = !DILocation(line: 106, column: 55, scope: !258, inlinedAt: !385)
!404 = !DILocation(line: 106, column: 18, scope: !258, inlinedAt: !385)
!405 = !DILocation(line: 106, column: 74, scope: !258, inlinedAt: !385)
!406 = !DILocation(line: 106, column: 62, scope: !258, inlinedAt: !385)
!407 = !DILocation(line: 106, column: 16, scope: !258, inlinedAt: !385, atomGroup: 4, atomRank: 2)
!408 = !DILocation(line: 106, column: 9, scope: !258, inlinedAt: !385, atomGroup: 4, atomRank: 1)
!409 = !DILocation(line: 150, column: 9, scope: !306, atomGroup: 16, atomRank: 2)
!410 = !DILocation(line: 150, column: 9, scope: !306, atomGroup: 16, atomRank: 1)
!411 = !DILocation(line: 151, column: 9, scope: !305)
!412 = !DILocation(line: 152, column: 9, scope: !305)
!413 = !DILocation(line: 154, column: 9, scope: !305)
!414 = !DILocation(line: 155, column: 25, scope: !305)
!415 = !DILocation(line: 155, column: 9, scope: !305)
!416 = !DILocation(line: 156, column: 28, scope: !305)
!417 = !DILocation(line: 156, column: 9, scope: !305)
!418 = !DILocation(line: 157, column: 5, scope: !306)
!419 = !DILocation(line: 159, column: 21, scope: !420)
!420 = distinct !DILexicalBlock(scope: !421, file: !19, line: 158, column: 29)
!421 = distinct !DILexicalBlock(scope: !279, file: !19, line: 158, column: 5)
!422 = !DILocation(line: 159, column: 20, scope: !420)
!423 = !DILocation(line: 157, column: 5, scope: !305)
!424 = !DILocation(line: 159, column: 9, scope: !420)
!425 = !DILocation(line: 161, column: 9, scope: !426)
!426 = distinct !DILexicalBlock(scope: !279, file: !19, line: 161, column: 9)
!427 = !DILocation(line: 161, column: 19, scope: !426)
!428 = !DILocation(line: 161, column: 24, scope: !426, atomGroup: 22, atomRank: 2)
!429 = !DILocation(line: 161, column: 24, scope: !426, atomGroup: 22, atomRank: 1)
!430 = !DILocation(line: 162, column: 33, scope: !431)
!431 = distinct !DILexicalBlock(scope: !426, file: !19, line: 161, column: 30)
!432 = !DILocation(line: 162, column: 9, scope: !431)
!433 = !DILocation(line: 163, column: 5, scope: !431)
!434 = !DILocation(line: 164, column: 1, scope: !279)
!435 = !DILocation(line: 164, column: 1, scope: !279, atomGroup: 23, atomRank: 1)
!436 = !DISubprogram(name: "Flash_Advance", scope: !19, file: !19, line: 23, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = !DISubprogram(name: "sprintf", scope: !19, file: !19, line: 18, type: !438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = !DISubroutineType(types: !439)
!439 = !{!86, !342, !440, null}
!440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !441, size: 64)
!441 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!442 = !DISubprogram(name: "Flash_FindLabel", scope: !19, file: !19, line: 27, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!443 = !DISubroutineType(types: !444)
!444 = !{null, !213, !342, !342, !445}
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !299, size: 64)
!446 = !DISubprogram(name: "Flash_ClipSetColor", scope: !19, file: !19, line: 29, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubroutineType(types: !448)
!448 = !{null, !213, !445, !449}
!449 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !8, line: 21, baseType: !450)
!450 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!451 = !DISubprogram(name: "Flash_Draw", scope: !19, file: !19, line: 24, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!452 = !DISubprogram(name: "ItemHelp_Draw", scope: !19, file: !19, line: 35, type: !453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!453 = !DISubroutineType(types: !454)
!454 = !{null, !86}
!455 = distinct !DISubprogram(name: "ShenCfm_Open", scope: !19, file: !19, line: 177, type: !456, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !458, keyInstructions: true)
!456 = !DISubroutineType(types: !457)
!457 = !{null, !86, !86}
!458 = !{!459, !460}
!459 = !DILocalVariable(name: "kind", arg: 1, scope: !455, file: !19, line: 177, type: !86)
!460 = !DILocalVariable(name: "id", arg: 2, scope: !455, file: !19, line: 177, type: !86)
!461 = distinct !DIAssignID()
!462 = !DILocalVariable(name: "ref", scope: !463, file: !19, line: 168, type: !299)
!463 = distinct !DISubprogram(name: "ShenCfm_SetPlate", scope: !19, file: !19, line: 167, type: !464, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !466, keyInstructions: true)
!464 = !DISubroutineType(types: !465)
!465 = !{null, !250, !86}
!466 = !{!467, !468, !462, !469}
!467 = !DILocalVariable(name: "cfm", arg: 1, scope: !463, file: !19, line: 167, type: !250)
!468 = !DILocalVariable(name: "on", arg: 2, scope: !463, file: !19, line: 167, type: !86)
!469 = !DILocalVariable(name: "name", scope: !463, file: !19, line: 169, type: !291)
!470 = !DILocation(line: 0, scope: !463, inlinedAt: !471)
!471 = distinct !DILocation(line: 182, column: 5, scope: !455)
!472 = distinct !DIAssignID()
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 0, scope: !463, inlinedAt: !475)
!475 = distinct !DILocation(line: 180, column: 5, scope: !455)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 0, scope: !455)
!478 = !DILocation(line: 178, column: 5, scope: !455)
!479 = !DILocation(line: 178, column: 15, scope: !455)
!480 = !DILocation(line: 178, column: 18, scope: !455, atomGroup: 1, atomRank: 1)
!481 = !DILocation(line: 179, column: 5, scope: !455)
!482 = !DILocation(line: 179, column: 15, scope: !455)
!483 = !DILocation(line: 179, column: 20, scope: !455, atomGroup: 2, atomRank: 1)
!484 = !DILocation(line: 180, column: 22, scope: !455)
!485 = !DILocation(line: 168, column: 5, scope: !463, inlinedAt: !475)
!486 = !DILocation(line: 169, column: 5, scope: !463, inlinedAt: !475)
!487 = !DILocation(line: 171, column: 48, scope: !463, inlinedAt: !475)
!488 = !DILocation(line: 171, column: 55, scope: !463, inlinedAt: !475)
!489 = !DILocation(line: 171, column: 5, scope: !463, inlinedAt: !475)
!490 = !DILocation(line: 172, column: 5, scope: !463, inlinedAt: !475)
!491 = !DILocalVariable(name: "flash", arg: 1, scope: !492, file: !19, line: 47, type: !213)
!492 = distinct !DISubprogram(name: "ShenCfm_PlatePlay", scope: !19, file: !19, line: 47, type: !493, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !495, keyInstructions: true)
!493 = !DISubroutineType(types: !494)
!494 = !{null, !213, !445, !86}
!495 = !{!491, !496, !497}
!496 = !DILocalVariable(name: "ref", arg: 2, scope: !492, file: !19, line: 47, type: !445)
!497 = !DILocalVariable(name: "on", arg: 3, scope: !492, file: !19, line: 47, type: !86)
!498 = !DILocation(line: 0, scope: !492, inlinedAt: !499)
!499 = distinct !DILocation(line: 173, column: 5, scope: !463, inlinedAt: !475)
!500 = !DILocation(line: 0, scope: !501, inlinedAt: !499)
!501 = distinct !DILexicalBlock(scope: !492, file: !19, line: 48, column: 9)
!502 = !DILocation(line: 174, column: 1, scope: !463, inlinedAt: !475)
!503 = !DILocation(line: 181, column: 5, scope: !455)
!504 = !DILocation(line: 181, column: 15, scope: !455)
!505 = !DILocation(line: 181, column: 22, scope: !455, atomGroup: 3, atomRank: 1)
!506 = !DILocation(line: 182, column: 22, scope: !455)
!507 = !DILocation(line: 168, column: 5, scope: !463, inlinedAt: !471)
!508 = !DILocation(line: 169, column: 5, scope: !463, inlinedAt: !471)
!509 = !DILocation(line: 171, column: 48, scope: !463, inlinedAt: !471)
!510 = !DILocation(line: 171, column: 55, scope: !463, inlinedAt: !471)
!511 = !DILocation(line: 171, column: 5, scope: !463, inlinedAt: !471)
!512 = !DILocation(line: 172, column: 5, scope: !463, inlinedAt: !471)
!513 = !DILocation(line: 0, scope: !492, inlinedAt: !514)
!514 = distinct !DILocation(line: 173, column: 5, scope: !463, inlinedAt: !471)
!515 = !DILocation(line: 0, scope: !501, inlinedAt: !514)
!516 = !DILocation(line: 174, column: 1, scope: !463, inlinedAt: !471)
!517 = !DILocation(line: 183, column: 32, scope: !455, atomGroup: 4, atomRank: 3)
!518 = !DILocation(line: 183, column: 32, scope: !455, atomGroup: 4, atomRank: 2)
!519 = !DILocation(line: 183, column: 5, scope: !455)
!520 = !DILocation(line: 183, column: 15, scope: !455)
!521 = !DILocation(line: 183, column: 25, scope: !455, atomGroup: 4, atomRank: 1)
!522 = !DILocation(line: 184, column: 21, scope: !455)
!523 = !DILocation(line: 184, column: 5, scope: !455)
!524 = !DILocation(line: 185, column: 1, scope: !455, atomGroup: 5, atomRank: 1)
!525 = !DISubprogram(name: "Flash_GotoLabel", scope: !19, file: !19, line: 26, type: !526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!526 = !DISubroutineType(types: !527)
!527 = !{null, !213, !342, !86}
!528 = distinct !DISubprogram(name: "ShenCfm_MoveCursor", scope: !19, file: !19, line: 199, type: !464, scopeLine: 199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !529, keyInstructions: true)
!529 = !{!530, !531}
!530 = !DILocalVariable(name: "cfm", arg: 1, scope: !528, file: !19, line: 199, type: !250)
!531 = !DILocalVariable(name: "dir", arg: 2, scope: !528, file: !19, line: 199, type: !86)
!532 = distinct !DIAssignID()
!533 = !DILocation(line: 0, scope: !463, inlinedAt: !534)
!534 = distinct !DILocation(line: 204, column: 5, scope: !528)
!535 = distinct !DIAssignID()
!536 = distinct !DIAssignID()
!537 = !DILocation(line: 0, scope: !463, inlinedAt: !538)
!538 = distinct !DILocation(line: 200, column: 5, scope: !528)
!539 = distinct !DIAssignID()
!540 = !DILocation(line: 0, scope: !528)
!541 = !DILocation(line: 168, column: 5, scope: !463, inlinedAt: !538)
!542 = !DILocation(line: 169, column: 5, scope: !463, inlinedAt: !538)
!543 = !DILocation(line: 171, column: 48, scope: !463, inlinedAt: !538)
!544 = !DILocation(line: 171, column: 55, scope: !463, inlinedAt: !538)
!545 = !DILocation(line: 171, column: 5, scope: !463, inlinedAt: !538)
!546 = !DILocation(line: 172, column: 5, scope: !463, inlinedAt: !538)
!547 = !DILocation(line: 0, scope: !492, inlinedAt: !548)
!548 = distinct !DILocation(line: 173, column: 5, scope: !463, inlinedAt: !538)
!549 = !DILocation(line: 0, scope: !501, inlinedAt: !548)
!550 = !DILocation(line: 174, column: 1, scope: !463, inlinedAt: !538)
!551 = !DILocation(line: 201, column: 10, scope: !528)
!552 = !DILocation(line: 201, column: 17, scope: !528, atomGroup: 1, atomRank: 1)
!553 = !DILocation(line: 202, column: 17, scope: !528)
!554 = !DILocation(line: 202, column: 17, scope: !528, atomGroup: 2, atomRank: 2)
!555 = !DILocation(line: 202, column: 17, scope: !528, atomGroup: 2, atomRank: 1)
!556 = !DILocalVariable(name: "cursor", arg: 1, scope: !557, file: !19, line: 188, type: !560)
!557 = distinct !DISubprogram(name: "ShenCfm_WrapCursor", scope: !19, file: !19, line: 188, type: !558, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !561, keyInstructions: true)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !560}
!560 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 64)
!561 = !{!556, !562}
!562 = !DILocalVariable(name: "max", scope: !557, file: !19, line: 189, type: !86)
!563 = !DILocation(line: 0, scope: !557, inlinedAt: !564)
!564 = distinct !DILocation(line: 203, column: 5, scope: !528)
!565 = !DILocation(line: 191, column: 17, scope: !566, inlinedAt: !564, atomGroup: 2, atomRank: 2)
!566 = distinct !DILexicalBlock(scope: !557, file: !19, line: 191, column: 9)
!567 = !DILocation(line: 191, column: 17, scope: !566, inlinedAt: !564, atomGroup: 2, atomRank: 1)
!568 = !DILocation(line: 193, column: 24, scope: !569, inlinedAt: !564, atomGroup: 4, atomRank: 2)
!569 = distinct !DILexicalBlock(scope: !566, file: !19, line: 193, column: 16)
!570 = !DILocation(line: 193, column: 24, scope: !569, inlinedAt: !564, atomGroup: 4, atomRank: 1)
!571 = !DILocation(line: 0, scope: !566, inlinedAt: !564)
!572 = !DILocation(line: 196, column: 1, scope: !557, inlinedAt: !564, atomGroup: 6, atomRank: 1)
!573 = !DILocation(line: 171, column: 48, scope: !463, inlinedAt: !534)
!574 = !DILocation(line: 168, column: 5, scope: !463, inlinedAt: !534)
!575 = !DILocation(line: 169, column: 5, scope: !463, inlinedAt: !534)
!576 = !DILocation(line: 171, column: 55, scope: !463, inlinedAt: !534)
!577 = !DILocation(line: 171, column: 5, scope: !463, inlinedAt: !534)
!578 = !DILocation(line: 172, column: 5, scope: !463, inlinedAt: !534)
!579 = !DILocation(line: 0, scope: !492, inlinedAt: !580)
!580 = distinct !DILocation(line: 173, column: 5, scope: !463, inlinedAt: !534)
!581 = !DILocation(line: 0, scope: !501, inlinedAt: !580)
!582 = !DILocation(line: 174, column: 1, scope: !463, inlinedAt: !534)
!583 = !DILocation(line: 205, column: 5, scope: !528)
!584 = !DILocation(line: 206, column: 1, scope: !528, atomGroup: 3, atomRank: 1)
!585 = !DISubprogram(name: "Snd_PlaySe", scope: !586, file: !586, line: 199, type: !587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!586 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!587 = !DISubroutineType(types: !588)
!588 = !{!86, !11, !86}
!589 = distinct !DISubprogram(name: "ShenCfm_PlayPlateOk", scope: !19, file: !19, line: 209, type: !590, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !592, keyInstructions: true)
!590 = !DISubroutineType(types: !591)
!591 = !{null, !250}
!592 = !{!593, !594, !595}
!593 = !DILocalVariable(name: "cfm", arg: 1, scope: !589, file: !19, line: 209, type: !250)
!594 = !DILocalVariable(name: "ref", scope: !589, file: !19, line: 210, type: !299)
!595 = !DILocalVariable(name: "name", scope: !589, file: !19, line: 211, type: !291)
!596 = distinct !DIAssignID()
!597 = !DILocation(line: 0, scope: !589)
!598 = distinct !DIAssignID()
!599 = !DILocation(line: 210, column: 5, scope: !589)
!600 = !DILocation(line: 211, column: 5, scope: !589)
!601 = !DILocation(line: 213, column: 48, scope: !589)
!602 = !DILocation(line: 213, column: 55, scope: !589)
!603 = !DILocation(line: 213, column: 5, scope: !589)
!604 = !DILocation(line: 214, column: 5, scope: !589)
!605 = !DILocation(line: 215, column: 5, scope: !589)
!606 = !DILocation(line: 216, column: 1, scope: !589)
!607 = !DILocation(line: 216, column: 1, scope: !589, atomGroup: 1, atomRank: 1)
!608 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !19, file: !19, line: 28, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !213, !445, !342}
!611 = distinct !DISubprogram(name: "ShenCfm_Update", scope: !19, file: !19, line: 222, type: !612, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !614, keyInstructions: true)
!612 = !DISubroutineType(types: !613)
!613 = !{!86, !560}
!614 = !{!615}
!615 = !DILocalVariable(name: "answer", arg: 1, scope: !611, file: !19, line: 222, type: !560)
!616 = distinct !DIAssignID()
!617 = !DILocation(line: 0, scope: !589, inlinedAt: !618)
!618 = distinct !DILocation(line: 230, column: 13, scope: !619)
!619 = distinct !DILexicalBlock(scope: !620, file: !19, line: 229, column: 54)
!620 = distinct !DILexicalBlock(scope: !621, file: !19, line: 229, column: 20)
!621 = distinct !DILexicalBlock(scope: !622, file: !19, line: 227, column: 20)
!622 = distinct !DILexicalBlock(scope: !623, file: !19, line: 225, column: 13)
!623 = distinct !DILexicalBlock(scope: !611, file: !19, line: 223, column: 31)
!624 = distinct !DIAssignID()
!625 = !DILocation(line: 0, scope: !611)
!626 = !DILocation(line: 223, column: 13, scope: !611)
!627 = !DILocation(line: 223, column: 23, scope: !611)
!628 = !DILocation(line: 223, column: 23, scope: !611, atomGroup: 1, atomRank: 2)
!629 = !DILocation(line: 223, column: 5, scope: !611, atomGroup: 1, atomRank: 1)
!630 = !DILocation(line: 225, column: 21, scope: !622)
!631 = !DILocation(line: 225, column: 32, scope: !622)
!632 = !DILocation(line: 225, column: 32, scope: !622, atomGroup: 2, atomRank: 2)
!633 = !DILocation(line: 225, column: 32, scope: !622, atomGroup: 2, atomRank: 1)
!634 = !DILocation(line: 226, column: 32, scope: !635)
!635 = distinct !DILexicalBlock(scope: !622, file: !19, line: 225, column: 46)
!636 = !DILocation(line: 226, column: 13, scope: !635)
!637 = !DILocation(line: 227, column: 9, scope: !635)
!638 = !DILocation(line: 227, column: 39, scope: !621)
!639 = !DILocation(line: 227, column: 39, scope: !621, atomGroup: 3, atomRank: 2)
!640 = !DILocation(line: 227, column: 39, scope: !621, atomGroup: 3, atomRank: 1)
!641 = !DILocation(line: 228, column: 32, scope: !642)
!642 = distinct !DILexicalBlock(scope: !621, file: !19, line: 227, column: 53)
!643 = !DILocation(line: 228, column: 13, scope: !642)
!644 = !DILocation(line: 229, column: 9, scope: !642)
!645 = !DILocation(line: 229, column: 28, scope: !620)
!646 = !DILocation(line: 229, column: 40, scope: !620)
!647 = !DILocation(line: 229, column: 40, scope: !620, atomGroup: 4, atomRank: 2)
!648 = !DILocation(line: 229, column: 40, scope: !620, atomGroup: 4, atomRank: 1)
!649 = !DILocation(line: 230, column: 33, scope: !619)
!650 = !DILocation(line: 210, column: 5, scope: !589, inlinedAt: !618)
!651 = !DILocation(line: 211, column: 5, scope: !589, inlinedAt: !618)
!652 = !DILocation(line: 213, column: 48, scope: !589, inlinedAt: !618)
!653 = !DILocation(line: 213, column: 55, scope: !589, inlinedAt: !618)
!654 = !DILocation(line: 213, column: 5, scope: !589, inlinedAt: !618)
!655 = !DILocation(line: 214, column: 5, scope: !589, inlinedAt: !618)
!656 = !DILocation(line: 215, column: 5, scope: !589, inlinedAt: !618)
!657 = !DILocation(line: 216, column: 1, scope: !589, inlinedAt: !618)
!658 = !DILocation(line: 231, column: 19, scope: !659)
!659 = distinct !DILexicalBlock(scope: !619, file: !19, line: 231, column: 17)
!660 = !DILocation(line: 231, column: 29, scope: !659)
!661 = !DILocation(line: 231, column: 19, scope: !659, atomGroup: 5, atomRank: 2)
!662 = !DILocation(line: 231, column: 39, scope: !659, atomGroup: 5, atomRank: 1)
!663 = !DILocation(line: 231, column: 52, scope: !659)
!664 = !DILocation(line: 231, column: 59, scope: !659, atomGroup: 6, atomRank: 2)
!665 = !DILocation(line: 231, column: 65, scope: !659, atomGroup: 6, atomRank: 1)
!666 = !DILocation(line: 231, column: 85, scope: !659)
!667 = !DILocation(line: 0, scope: !247, inlinedAt: !668)
!668 = distinct !DILocation(line: 231, column: 69, scope: !659)
!669 = !DILocation(line: 100, column: 18, scope: !247, inlinedAt: !668)
!670 = !DILocation(line: 100, column: 18, scope: !247, inlinedAt: !668, atomGroup: 1, atomRank: 2)
!671 = !DILocation(line: 100, column: 5, scope: !247, inlinedAt: !668, atomGroup: 1, atomRank: 1)
!672 = !DILocation(line: 102, column: 16, scope: !258, inlinedAt: !668)
!673 = !DILocation(line: 102, column: 27, scope: !258, inlinedAt: !668)
!674 = !DILocation(line: 102, column: 37, scope: !258, inlinedAt: !668)
!675 = !DILocation(line: 102, column: 41, scope: !258, inlinedAt: !668, atomGroup: 2, atomRank: 2)
!676 = !DILocation(line: 102, column: 9, scope: !258, inlinedAt: !668, atomGroup: 2, atomRank: 1)
!677 = !DILocation(line: 104, column: 17, scope: !258, inlinedAt: !668)
!678 = !DILocation(line: 104, column: 28, scope: !258, inlinedAt: !668)
!679 = !DILocation(line: 104, column: 46, scope: !258, inlinedAt: !668)
!680 = !DILocation(line: 104, column: 38, scope: !258, inlinedAt: !668)
!681 = !DILocation(line: 104, column: 16, scope: !258, inlinedAt: !668, atomGroup: 3, atomRank: 2)
!682 = !DILocation(line: 104, column: 9, scope: !258, inlinedAt: !668, atomGroup: 3, atomRank: 1)
!683 = !DILocation(line: 106, column: 21, scope: !258, inlinedAt: !668)
!684 = !DILocation(line: 106, column: 33, scope: !258, inlinedAt: !668)
!685 = !DILocation(line: 106, column: 51, scope: !258, inlinedAt: !668)
!686 = !DILocation(line: 106, column: 55, scope: !258, inlinedAt: !668)
!687 = !DILocation(line: 106, column: 18, scope: !258, inlinedAt: !668)
!688 = !DILocation(line: 106, column: 74, scope: !258, inlinedAt: !668)
!689 = !DILocation(line: 106, column: 62, scope: !258, inlinedAt: !668)
!690 = !DILocation(line: 106, column: 16, scope: !258, inlinedAt: !668, atomGroup: 4, atomRank: 2)
!691 = !DILocation(line: 106, column: 9, scope: !258, inlinedAt: !668, atomGroup: 4, atomRank: 1)
!692 = !DILocation(line: 231, column: 69, scope: !659, atomGroup: 7, atomRank: 2)
!693 = !DILocation(line: 231, column: 95, scope: !659, atomGroup: 7, atomRank: 1)
!694 = !DILocation(line: 231, column: 108, scope: !659)
!695 = !DILocation(line: 231, column: 115, scope: !659, atomGroup: 8, atomRank: 2)
!696 = !DILocation(line: 231, column: 65, scope: !659, atomGroup: 8, atomRank: 1)
!697 = !DILocation(line: 232, column: 17, scope: !698)
!698 = distinct !DILexicalBlock(scope: !659, file: !19, line: 231, column: 122)
!699 = !DILocation(line: 233, column: 13, scope: !698)
!700 = !DILocation(line: 234, column: 17, scope: !701)
!701 = distinct !DILexicalBlock(scope: !659, file: !19, line: 233, column: 20)
!702 = !DILocation(line: 235, column: 21, scope: !703)
!703 = distinct !DILexicalBlock(scope: !701, file: !19, line: 235, column: 21)
!704 = !DILocation(line: 235, column: 31, scope: !703)
!705 = !DILocation(line: 235, column: 38, scope: !703, atomGroup: 9, atomRank: 2)
!706 = !DILocation(line: 235, column: 38, scope: !703, atomGroup: 9, atomRank: 1)
!707 = !DILocation(line: 236, column: 31, scope: !708)
!708 = distinct !DILexicalBlock(scope: !703, file: !19, line: 235, column: 44)
!709 = !DILocation(line: 236, column: 38, scope: !708, atomGroup: 10, atomRank: 1)
!710 = !DILocation(line: 237, column: 21, scope: !708)
!711 = !DILocation(line: 239, column: 29, scope: !712, atomGroup: 11, atomRank: 1)
!712 = distinct !DILexicalBlock(scope: !703, file: !19, line: 238, column: 24)
!713 = !DILocation(line: 240, column: 21, scope: !712, atomGroup: 12, atomRank: 1)
!714 = !DILocation(line: 243, column: 40, scope: !715)
!715 = distinct !DILexicalBlock(scope: !620, file: !19, line: 243, column: 20)
!716 = !DILocation(line: 243, column: 40, scope: !715, atomGroup: 13, atomRank: 2)
!717 = !DILocation(line: 243, column: 40, scope: !715, atomGroup: 13, atomRank: 1)
!718 = !DILocation(line: 244, column: 21, scope: !719, atomGroup: 14, atomRank: 1)
!719 = distinct !DILexicalBlock(scope: !715, file: !19, line: 243, column: 54)
!720 = !DILocation(line: 245, column: 13, scope: !719)
!721 = !DILocation(line: 246, column: 13, scope: !719, atomGroup: 15, atomRank: 1)
!722 = !DILocation(line: 250, column: 14, scope: !723)
!723 = distinct !DILexicalBlock(scope: !623, file: !19, line: 250, column: 13)
!724 = !DILocation(line: 250, column: 56, scope: !723)
!725 = !DILocation(line: 250, column: 56, scope: !723, atomGroup: 17, atomRank: 2)
!726 = !DILocation(line: 250, column: 13, scope: !723, atomGroup: 17, atomRank: 1)
!727 = !DILocation(line: 251, column: 30, scope: !728, atomGroup: 18, atomRank: 1)
!728 = distinct !DILexicalBlock(scope: !723, file: !19, line: 250, column: 99)
!729 = !DILocation(line: 252, column: 13, scope: !728)
!730 = !DILocation(line: 253, column: 9, scope: !728)
!731 = !DILocation(line: 257, column: 1, scope: !611, atomGroup: 21, atomRank: 1)
!732 = !DISubprogram(name: "ItemHelp_Open", scope: !19, file: !19, line: 36, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!733 = !DISubprogram(name: "ItemHelp_Close", scope: !19, file: !19, line: 37, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!734 = distinct !DISubprogram(name: "ShenCfm_Close", scope: !19, file: !19, line: 260, type: !221, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!735 = !DILocation(line: 261, column: 21, scope: !734)
!736 = !DILocation(line: 261, column: 5, scope: !734)
!737 = !DILocation(line: 262, column: 1, scope: !734, atomGroup: 1, atomRank: 1)
!738 = !DISubprogram(name: "Flash_ClipSetUv", scope: !19, file: !19, line: 30, type: !739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!739 = !DISubroutineType(types: !740)
!740 = !{null, !213, !445, !343}
