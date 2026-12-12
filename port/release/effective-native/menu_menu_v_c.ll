; ModuleID = '/src/src/menu/menu_v_c.c'
source_filename = "/src/src/menu/menu_v_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.VItemEntry = type { i8, i8, i8, i8, [4 x i8], i32, [8 x i8], i32, [16 x i8] }

@gItemHelp = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gCommonRes = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [16 x i8] c"mc_dammy_text_1\00", align 1, !dbg !46
@.str.1 = private unnamed_addr constant [16 x i8] c"mc_dammy_text_2\00", align 1, !dbg !51
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_icon_item_potara\00", align 1, !dbg !53
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_icon_item_cost\00", align 1, !dbg !58
@.str.4 = private unnamed_addr constant [21 x i8] c"mc_item_details_icon\00", align 1, !dbg !63
@.str.5 = private unnamed_addr constant [16 x i8] c"mc_item_details\00", align 1, !dbg !68
@.str.6 = private unnamed_addr constant [14 x i8] c"fl_details_in\00", align 1, !dbg !70
@.str.7 = private unnamed_addr constant [15 x i8] c"fl_details_out\00", align 1, !dbg !75

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemHelp_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !126 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !135
    #dbg_assign(i1 poison, !132, !DIExpression(), !135, ptr %2, !DIExpression(), !136)
    #dbg_value(ptr %0, !131, !DIExpression(), !136)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !137
    #dbg_assign(ptr addrspace(271) null, !132, !DIExpression(), !138, ptr %2, !DIExpression(), !136)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 384, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !139
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !140
  store ptr addrspace(271) %4, ptr @gItemHelp, align 4, !dbg !141
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 384) #4, !dbg !142
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !143
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !144
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !144
  %9 = and i32 %8, -4, !dbg !145
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !146
  store ptr addrspace(271) %10, ptr %2, align 4, !dbg !147, !DIAssignID !148
    #dbg_assign(ptr addrspace(271) %10, !132, !DIExpression(), !148, ptr %2, !DIExpression(), !136)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !149
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %11) #4, !dbg !150
  %12 = load ptr addrspace(271), ptr %2, align 4, !dbg !151
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !152
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !152
  %15 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !153
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !153
  store ptr addrspace(271) %14, ptr addrspace(271) %16, align 4, !dbg !154
  %17 = load ptr addrspace(271), ptr %2, align 4, !dbg !155
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !156
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !156
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 256, !dbg !157
  %21 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !158
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 60, !dbg !158
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !159
  %23 = load ptr addrspace(271), ptr %2, align 4, !dbg !160
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !161
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !161
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 512, !dbg !162
  %27 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !163
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 64, !dbg !163
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !164
  %29 = load ptr addrspace(271), ptr %2, align 4, !dbg !165
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !166
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !166
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 576, !dbg !167
  %33 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !168
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 52, !dbg !169
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !170
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !171
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !171
  %37 = and i32 %36, -4, !dbg !172
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %37, !dbg !173
  store ptr addrspace(271) %38, ptr %2, align 4, !dbg !174, !DIAssignID !175
    #dbg_assign(ptr addrspace(271) %38, !132, !DIExpression(), !175, ptr %2, !DIExpression(), !136)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !176
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %39, ptr noundef %39) #4, !dbg !177
  %40 = load ptr addrspace(271), ptr %2, align 4, !dbg !178
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !179
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !179
  %43 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !180
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 76, !dbg !180
  store ptr addrspace(271) %42, ptr addrspace(271) %44, align 4, !dbg !181
  %45 = load ptr addrspace(271), ptr %2, align 4, !dbg !182
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !183
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !183
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 64, !dbg !184
  %49 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !185
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 72, !dbg !185
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !186
  %51 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !187
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !188
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !189
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !190
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !190
  %56 = and i32 %55, -4, !dbg !191
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %56, !dbg !192
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !193
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 52, !dbg !194
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !195
  call void @Flash_Create(ptr noundef %53, ptr noundef %58, ptr noundef %60) #4, !dbg !196
  %61 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !197
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !198
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !199
  call void @Flash_Play(ptr noundef %63, i32 noundef 1) #4, !dbg !200
  %64 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !201
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 12, !dbg !201
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !201
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !202
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !202
  %69 = and i32 %68, -4, !dbg !203
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 %69, !dbg !204
  %71 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !205
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 100, !dbg !206
  store ptr addrspace(271) %70, ptr addrspace(271) %72, align 4, !dbg !207
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !208
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !208
  %75 = and i32 %74, -4, !dbg !209
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %75, !dbg !210
  %77 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !211
  store ptr addrspace(271) %76, ptr addrspace(271) %77, align 4, !dbg !212
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !213
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !213
  %80 = and i32 %79, -4, !dbg !214
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %80, !dbg !215
  %82 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !216
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 4, !dbg !217
  store ptr addrspace(271) %81, ptr addrspace(271) %83, align 4, !dbg !218
  %84 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !219
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 104, !dbg !220
    #dbg_value(ptr addrspace(271) %85, !133, !DIExpression(), !136)
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !221
  %87 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !222
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !223
  call void @TextBox_Init(ptr noundef %86, ptr noundef %88, i32 noundef 6) #4, !dbg !224
  call void @TextBox_SetUnk80(ptr noundef %86, i32 noundef 1) #4, !dbg !225
  %89 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !226
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 244, !dbg !227
    #dbg_value(ptr addrspace(271) %90, !133, !DIExpression(), !136)
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !228
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !229
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !229
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !230
  call void @TextBox_Init(ptr noundef %91, ptr noundef %94, i32 noundef 0) #4, !dbg !231
  call void @TextBox_SetUnk50(ptr noundef %91, i32 noundef 0) #4, !dbg !232
  call void @TextBox_SetUnk80(ptr noundef %91, i32 noundef 1) #4, !dbg !233
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !234
  ret void, !dbg !235
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !236 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !240 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !243 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !246 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !250 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemHelp_Term() local_unnamed_addr #0 !dbg !261 {
    #dbg_value(i32 0, !265, !DIExpression(), !266)
    #dbg_value(i32 poison, !265, !DIExpression(), !266)
  %1 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !267
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !270
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !271
  tail call void @Flash_Destroy(ptr noundef %3) #4, !dbg !272
    #dbg_value(i32 poison, !265, !DIExpression(), !266)
  %4 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !273
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !275
  br i1 %5, label %8, label %6, !dbg !276

6:                                                ; preds = %0
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !277
  tail call void @Heap_Free(ptr noundef %7) #4, !dbg !279
  store ptr addrspace(271) null, ptr @gItemHelp, align 4, !dbg !280
  br label %8, !dbg !281

8:                                                ; preds = %6, %0
  ret void, !dbg !282
}

; Function Attrs: noimplicitfloat
declare !dbg !283 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !286 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemHelp_Draw(i32 noundef %0) local_unnamed_addr #0 !dbg !289 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !312
    #dbg_assign(i1 poison, !294, !DIExpression(), !312, ptr %2, !DIExpression(), !313)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !314
    #dbg_assign(i1 poison, !300, !DIExpression(), !314, ptr %3, !DIExpression(), !313)
    #dbg_value(i32 %0, !293, !DIExpression(), !313)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !315
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !316
    #dbg_value(i32 0, !311, !DIExpression(), !313)
    #dbg_value(i32 poison, !311, !DIExpression(), !313)
  %4 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !317
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !320
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !321
  tail call void @Flash_Advance(ptr noundef %6) #4, !dbg !322
    #dbg_value(i32 poison, !311, !DIExpression(), !313)
  %7 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !323
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !324
    #dbg_value(ptr addrspace(271) %8, !309, !DIExpression(), !313)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !325
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #4, !dbg !326
  %10 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !327
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 104, !dbg !328
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !329
  call void @TextBox_AttachLine(ptr noundef %9, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %0, ptr noundef %12) #4, !dbg !330
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str.1, ptr noundef nonnull %2) #4, !dbg !331
  %13 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !332
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 244, !dbg !333
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !334
  call void @TextBox_AttachLine(ptr noundef %9, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %0, ptr noundef %15) #4, !dbg !335
  %16 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !336
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 100, !dbg !337
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !337
  %19 = getelementptr inbounds %struct.VItemEntry, ptr addrspace(271) %18, i32 %0, !dbg !336
  %20 = load i8, ptr addrspace(271) %19, align 4, !dbg !338
  %21 = zext i8 %20 to i32, !dbg !336
  %22 = shl nuw nsw i32 %21, 6, !dbg !339
  store i32 %22, ptr %3, align 4, !dbg !340, !DIAssignID !341
    #dbg_assign(i32 %22, !300, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !341, ptr %3, !DIExpression(), !313)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !342
  store i32 0, ptr %23, align 4, !dbg !343, !DIAssignID !344
    #dbg_assign(i32 0, !300, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !344, ptr %23, !DIExpression(), !313)
  %24 = add nuw nsw i32 %22, 64, !dbg !345
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !346
  store i32 %24, ptr %25, align 4, !dbg !347, !DIAssignID !348
    #dbg_assign(i32 %24, !300, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !348, ptr %25, !DIExpression(), !313)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !349
  store i32 64, ptr %26, align 4, !dbg !350, !DIAssignID !351
    #dbg_assign(i32 64, !300, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !351, ptr %26, !DIExpression(), !313)
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #4, !dbg !352
  call void @Flash_ClipSetUv(ptr noundef %9, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !353
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %2) #4, !dbg !354
  %27 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !355
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 100, !dbg !357
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !357
  %30 = getelementptr inbounds %struct.VItemEntry, ptr addrspace(271) %29, i32 %0, !dbg !355
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 3, !dbg !358
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !358
  %33 = icmp eq i8 %32, 0, !dbg !359
  br i1 %33, label %45, label %34, !dbg !360

34:                                               ; preds = %1
  %35 = zext i8 %32 to i32, !dbg !355
  %36 = shl nuw nsw i32 %35, 5, !dbg !361
  %37 = add nsw i32 %36, -32, !dbg !363
  store i32 %37, ptr %3, align 4, !dbg !364, !DIAssignID !365
    #dbg_assign(i32 %37, !300, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !365, ptr %3, !DIExpression(), !313)
  %38 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !366
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !367
  %40 = call i32 @ItemTbl_GetClass(i32 noundef %0, ptr noundef %39) #4, !dbg !368
  %41 = mul nsw i32 %40, 42, !dbg !369
  store i32 %41, ptr %23, align 4, !dbg !370, !DIAssignID !371
    #dbg_assign(i32 %41, !300, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !371, ptr %23, !DIExpression(), !313)
  %42 = load i32, ptr %3, align 4, !dbg !372
  %43 = add nsw i32 %42, 32, !dbg !373
  store i32 %43, ptr %25, align 4, !dbg !374, !DIAssignID !375
    #dbg_assign(i32 %43, !300, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !375, ptr %25, !DIExpression(), !313)
  %44 = add nsw i32 %41, 42, !dbg !376
  store i32 %44, ptr %26, align 4, !dbg !377, !DIAssignID !378
    #dbg_assign(i32 %44, !300, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !378, ptr %26, !DIExpression(), !313)
  call void @Flash_ClipSetUv(ptr noundef %9, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !379
  br label %45, !dbg !380

45:                                               ; preds = %1, %34
  %46 = phi i32 [ 1, %34 ], [ 0, %1 ]
  call void @Flash_ClipSetFlags(ptr noundef %9, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %46) #4, !dbg !381
  %47 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !382
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 100, !dbg !383
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !383
  %50 = getelementptr inbounds %struct.VItemEntry, ptr addrspace(271) %49, i32 %0, !dbg !382
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 2, !dbg !384
  %52 = load i8, ptr addrspace(271) %51, align 2, !dbg !384
  %53 = shl i8 %52, 6, !dbg !385
  %54 = and i8 %53, 64, !dbg !385
  %55 = zext nneg i8 %54 to i32, !dbg !385
  store i32 %55, ptr %3, align 4, !dbg !386, !DIAssignID !387
    #dbg_assign(i32 %55, !300, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !387, ptr %3, !DIExpression(), !313)
  %56 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !388
  %57 = getelementptr inbounds %struct.VItemEntry, ptr addrspace(271) %56, i32 %0, !dbg !389
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 2, !dbg !390
  %59 = load i8, ptr addrspace(271) %58, align 2, !dbg !390
  %60 = lshr i8 %59, 1, !dbg !391
  %61 = zext nneg i8 %60 to i32, !dbg !391
  %62 = shl nuw nsw i32 %61, 6, !dbg !392
  store i32 %62, ptr %23, align 4, !dbg !393, !DIAssignID !394
    #dbg_assign(i32 %62, !300, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !394, ptr %23, !DIExpression(), !313)
  %63 = add nuw nsw i32 %55, 64, !dbg !395
  store i32 %63, ptr %25, align 4, !dbg !396, !DIAssignID !397
    #dbg_assign(i32 %63, !300, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !397, ptr %25, !DIExpression(), !313)
  %64 = add nuw nsw i32 %62, 64, !dbg !398
  store i32 %64, ptr %26, align 4, !dbg !399, !DIAssignID !400
    #dbg_assign(i32 %64, !300, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !400, ptr %26, !DIExpression(), !313)
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str.4, ptr noundef nonnull %2) #4, !dbg !401
  call void @Flash_ClipSetUv(ptr noundef %9, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !402
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #4, !dbg !403
  %65 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !404
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 100, !dbg !405
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !405
  %68 = getelementptr inbounds %struct.VItemEntry, ptr addrspace(271) %67, i32 %0, !dbg !404
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 2, !dbg !406
  %70 = load i8, ptr addrspace(271) %69, align 2, !dbg !406
  %71 = zext i8 %70 to i32, !dbg !404
  call void @Flash_ClipSetTex(ptr noundef %9, ptr noundef nonnull %2, i32 noundef %71) #4, !dbg !407
  %72 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !408
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !409
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !410
  call void @Flash_Draw(ptr noundef %74) #4, !dbg !411
  call void @Font_FlushAll() #4, !dbg !412
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !413
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !413
  ret void, !dbg !414
}

; Function Attrs: noimplicitfloat
declare !dbg !415 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local i32 @ItemTbl_GetClass(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !439 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemHelp_Open() local_unnamed_addr #0 !dbg !440 {
  %1 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !441
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !442
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !443
  tail call void @Flash_GotoLabel(ptr noundef %3, ptr noundef nonnull @.str.6, i32 noundef 1) #4, !dbg !444
  ret void, !dbg !445
}

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ItemHelp_Close() local_unnamed_addr #0 !dbg !449 {
  %1 = load ptr addrspace(271), ptr @gItemHelp, align 4, !dbg !450
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !451
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !452
  tail call void @Flash_GotoLabel(ptr noundef %3, ptr noundef nonnull @.str.7, i32 noundef 1) #4, !dbg !453
  ret void, !dbg !454
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!118, !119, !120, !121, !122, !123, !124}
!llvm.ident = !{!125}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gItemHelp", scope: !2, file: !48, line: 5, type: !80, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !45, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_v_c.c", directory: "/src")
!4 = !{!5, !18, !21, !24}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !7, line: 50, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !7, line: 47, size: 160, elements: !9)
!9 = !{!10, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 48, baseType: !11, size: 128)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !15)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !{!16}
!16 = !DISubrange(count: 4)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !8, file: !7, line: 49, baseType: !18, size: 32, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !20)
!20 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !23)
!23 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "VItemEntry", file: !26, line: 40, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_v.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "VItemEntry", file: !26, line: 30, size: 320, elements: !28)
!28 = !{!29, !30, !31, !32, !33, !35, !36, !40, !41}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !27, file: !26, line: 31, baseType: !19, size: 8)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !27, file: !26, line: 32, baseType: !19, size: 8, offset: 8)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "picture", scope: !27, file: !26, line: 33, baseType: !19, size: 8, offset: 16)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !27, file: !26, line: 34, baseType: !19, size: 8, offset: 24)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !27, file: !26, line: 35, baseType: !34, size: 32, offset: 32)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 32, elements: !15)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "stockLevel", scope: !27, file: !26, line: 36, baseType: !22, size: 32, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !27, file: !26, line: 37, baseType: !37, size: 64, offset: 96)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 8)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !27, file: !26, line: 38, baseType: !12, size: 32, offset: 160)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !27, file: !26, line: 39, baseType: !42, size: 128, offset: 192)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 16)
!45 = !{!0, !46, !51, !53, !58, !63, !68, !70, !75}
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !48, line: 75, type: !49, isLocal: true, isDefinition: true)
!48 = !DIFile(filename: "src/menu/menu_v_c.c", directory: "/src")
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 128, elements: !43)
!50 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !48, line: 77, type: !49, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !48, line: 84, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 160, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 20)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !48, line: 87, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 144, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 18)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !48, line: 103, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 168, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 21)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !48, line: 106, type: !49, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !48, line: 115, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 112, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 14)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !48, line: 120, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 120, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 15)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemHelp", file: !26, line: 281, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemHelp", file: !26, line: 273, size: 3072, elements: !83)
!83 = !{!84, !86, !87, !104, !108, !109, !117}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "nameText", scope: !82, file: !26, line: 274, baseType: !85, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "descText", scope: !82, file: !26, line: 275, baseType: !85, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !82, file: !26, line: 276, baseType: !88, size: 352, offset: 64)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 352, elements: !102)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !7, line: 27, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !7, line: 20, size: 352, elements: !91)
!91 = !{!92, !93, !95, !96, !97, !98}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !90, file: !7, line: 21, baseType: !18, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !90, file: !7, line: 22, baseType: !94, size: 32, offset: 32)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !90, file: !7, line: 23, baseType: !22, size: 32, offset: 64)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !90, file: !7, line: 24, baseType: !22, size: 32, offset: 96)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !90, file: !7, line: 25, baseType: !22, size: 32, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !90, file: !7, line: 26, baseType: !99, size: 192, offset: 160)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 192, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 6)
!102 = !{!103}
!103 = !DISubrange(count: 1)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !82, file: !26, line: 277, baseType: !105, size: 384, offset: 416)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 384, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 12)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !82, file: !26, line: 278, baseType: !24, size: 32, offset: 800)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !82, file: !26, line: 279, baseType: !110, size: 1120, offset: 832)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !7, line: 270, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !7, line: 268, size: 1120, elements: !112)
!112 = !{!113}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !111, file: !7, line: 269, baseType: !114, size: 1120)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1120, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 140)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "desc", scope: !82, file: !26, line: 280, baseType: !110, size: 1120, offset: 1952)
!118 = !{i32 7, !"Dwarf Version", i32 4}
!119 = !{i32 2, !"Debug Info Version", i32 3}
!120 = !{i32 1, !"wchar_size", i32 2}
!121 = !{i32 8, !"PIC Level", i32 2}
!122 = !{i32 7, !"uwtable", i32 2}
!123 = !{i32 1, !"MaxTLSAlign", i32 65536}
!124 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!125 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!126 = distinct !DISubprogram(name: "ItemHelp_Init", scope: !48, file: !48, line: 14, type: !127, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !130, keyInstructions: true)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !129}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!130 = !{!131, !132, !133}
!131 = !DILocalVariable(name: "pack", arg: 1, scope: !126, file: !48, line: 14, type: !129)
!132 = !DILocalVariable(name: "res", scope: !126, file: !48, line: 15, type: !5)
!133 = !DILocalVariable(name: "box", scope: !126, file: !48, line: 16, type: !134)
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!135 = distinct !DIAssignID()
!136 = !DILocation(line: 0, scope: !126)
!137 = !DILocation(line: 15, column: 5, scope: !126)
!138 = distinct !DIAssignID()
!139 = !DILocation(line: 18, column: 17, scope: !126, atomGroup: 2, atomRank: 3)
!140 = !DILocation(line: 18, column: 17, scope: !126, atomGroup: 2, atomRank: 2)
!141 = !DILocation(line: 18, column: 15, scope: !126, atomGroup: 2, atomRank: 1)
!142 = !DILocation(line: 19, column: 5, scope: !126)
!143 = !DILocation(line: 21, column: 39, scope: !126)
!144 = !DILocation(line: 21, column: 72, scope: !126)
!145 = !DILocation(line: 21, column: 113, scope: !126)
!146 = !DILocation(line: 21, column: 68, scope: !126, atomGroup: 3, atomRank: 2)
!147 = !DILocation(line: 21, column: 9, scope: !126, atomGroup: 3, atomRank: 1)
!148 = distinct !DIAssignID()
!149 = !DILocation(line: 22, column: 31, scope: !126)
!150 = !DILocation(line: 22, column: 5, scope: !126)
!151 = !DILocation(line: 23, column: 27, scope: !126)
!152 = !DILocation(line: 23, column: 33, scope: !126)
!153 = !DILocation(line: 23, column: 5, scope: !126)
!154 = !DILocation(line: 23, column: 23, scope: !126, atomGroup: 4, atomRank: 1)
!155 = !DILocation(line: 24, column: 27, scope: !126)
!156 = !DILocation(line: 24, column: 33, scope: !126)
!157 = !DILocation(line: 24, column: 37, scope: !126, atomGroup: 5, atomRank: 2)
!158 = !DILocation(line: 24, column: 5, scope: !126)
!159 = !DILocation(line: 24, column: 23, scope: !126, atomGroup: 5, atomRank: 1)
!160 = !DILocation(line: 25, column: 27, scope: !126)
!161 = !DILocation(line: 25, column: 33, scope: !126)
!162 = !DILocation(line: 25, column: 37, scope: !126, atomGroup: 6, atomRank: 2)
!163 = !DILocation(line: 25, column: 5, scope: !126)
!164 = !DILocation(line: 25, column: 23, scope: !126, atomGroup: 6, atomRank: 1)
!165 = !DILocation(line: 26, column: 27, scope: !126)
!166 = !DILocation(line: 26, column: 33, scope: !126)
!167 = !DILocation(line: 26, column: 37, scope: !126, atomGroup: 7, atomRank: 2)
!168 = !DILocation(line: 26, column: 5, scope: !126)
!169 = !DILocation(line: 26, column: 16, scope: !126)
!170 = !DILocation(line: 26, column: 23, scope: !126, atomGroup: 7, atomRank: 1)
!171 = !DILocation(line: 28, column: 72, scope: !126)
!172 = !DILocation(line: 28, column: 113, scope: !126)
!173 = !DILocation(line: 28, column: 68, scope: !126, atomGroup: 8, atomRank: 2)
!174 = !DILocation(line: 28, column: 9, scope: !126, atomGroup: 8, atomRank: 1)
!175 = distinct !DIAssignID()
!176 = !DILocation(line: 29, column: 31, scope: !126)
!177 = !DILocation(line: 29, column: 5, scope: !126)
!178 = !DILocation(line: 30, column: 27, scope: !126)
!179 = !DILocation(line: 30, column: 33, scope: !126)
!180 = !DILocation(line: 30, column: 5, scope: !126)
!181 = !DILocation(line: 30, column: 23, scope: !126, atomGroup: 9, atomRank: 1)
!182 = !DILocation(line: 31, column: 27, scope: !126)
!183 = !DILocation(line: 31, column: 33, scope: !126)
!184 = !DILocation(line: 31, column: 37, scope: !126, atomGroup: 10, atomRank: 2)
!185 = !DILocation(line: 31, column: 5, scope: !126)
!186 = !DILocation(line: 31, column: 23, scope: !126, atomGroup: 10, atomRank: 1)
!187 = !DILocation(line: 33, column: 19, scope: !126)
!188 = !DILocation(line: 33, column: 30, scope: !126)
!189 = !DILocation(line: 33, column: 18, scope: !126)
!190 = !DILocation(line: 33, column: 74, scope: !126)
!191 = !DILocation(line: 33, column: 115, scope: !126)
!192 = !DILocation(line: 33, column: 70, scope: !126)
!193 = !DILocation(line: 33, column: 40, scope: !126)
!194 = !DILocation(line: 33, column: 134, scope: !126)
!195 = !DILocation(line: 33, column: 123, scope: !126)
!196 = !DILocation(line: 33, column: 5, scope: !126)
!197 = !DILocation(line: 34, column: 17, scope: !126)
!198 = !DILocation(line: 34, column: 28, scope: !126)
!199 = !DILocation(line: 34, column: 16, scope: !126)
!200 = !DILocation(line: 34, column: 5, scope: !126)
!201 = !DILocation(line: 36, column: 78, scope: !126)
!202 = !DILocation(line: 36, column: 103, scope: !126)
!203 = !DILocation(line: 36, column: 159, scope: !126)
!204 = !DILocation(line: 36, column: 99, scope: !126, atomGroup: 11, atomRank: 2)
!205 = !DILocation(line: 36, column: 5, scope: !126)
!206 = !DILocation(line: 36, column: 16, scope: !126)
!207 = !DILocation(line: 36, column: 22, scope: !126, atomGroup: 11, atomRank: 1)
!208 = !DILocation(line: 37, column: 61, scope: !126)
!209 = !DILocation(line: 37, column: 102, scope: !126)
!210 = !DILocation(line: 37, column: 57, scope: !126, atomGroup: 12, atomRank: 2)
!211 = !DILocation(line: 37, column: 5, scope: !126)
!212 = !DILocation(line: 37, column: 25, scope: !126, atomGroup: 12, atomRank: 1)
!213 = !DILocation(line: 38, column: 61, scope: !126)
!214 = !DILocation(line: 38, column: 102, scope: !126)
!215 = !DILocation(line: 38, column: 57, scope: !126, atomGroup: 13, atomRank: 2)
!216 = !DILocation(line: 38, column: 5, scope: !126)
!217 = !DILocation(line: 38, column: 16, scope: !126)
!218 = !DILocation(line: 38, column: 25, scope: !126, atomGroup: 13, atomRank: 1)
!219 = !DILocation(line: 40, column: 12, scope: !126)
!220 = !DILocation(line: 40, column: 23, scope: !126, atomGroup: 14, atomRank: 2)
!221 = !DILocation(line: 41, column: 18, scope: !126)
!222 = !DILocation(line: 41, column: 34, scope: !126)
!223 = !DILocation(line: 41, column: 23, scope: !126)
!224 = !DILocation(line: 41, column: 5, scope: !126)
!225 = !DILocation(line: 42, column: 5, scope: !126)
!226 = !DILocation(line: 44, column: 12, scope: !126)
!227 = !DILocation(line: 44, column: 23, scope: !126, atomGroup: 15, atomRank: 2)
!228 = !DILocation(line: 45, column: 18, scope: !126)
!229 = !DILocation(line: 45, column: 34, scope: !126)
!230 = !DILocation(line: 45, column: 23, scope: !126)
!231 = !DILocation(line: 45, column: 5, scope: !126)
!232 = !DILocation(line: 46, column: 5, scope: !126)
!233 = !DILocation(line: 47, column: 5, scope: !126)
!234 = !DILocation(line: 48, column: 1, scope: !126)
!235 = !DILocation(line: 48, column: 1, scope: !126, atomGroup: 16, atomRank: 1)
!236 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !237, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!237 = !DISubroutineType(types: !238)
!238 = !{!239, !12, !22, !12, !12}
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!240 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !241, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!241 = !DISubroutineType(types: !242)
!242 = !{!239, !239, !12, !22}
!243 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!244 = !DISubroutineType(types: !245)
!245 = !{null, !239, !239, !239}
!246 = !DISubprogram(name: "Flash_Create", scope: !7, file: !7, line: 99, type: !247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249, !239, !239}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 64)
!250 = !DISubprogram(name: "Flash_Play", scope: !7, file: !7, line: 103, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !249, !12}
!253 = !DISubprogram(name: "TextBox_Init", scope: !26, file: !26, line: 47, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !256, !239, !22}
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!257 = !DISubprogram(name: "TextBox_SetUnk80", scope: !26, file: !26, line: 49, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{null, !256, !12}
!260 = !DISubprogram(name: "TextBox_SetUnk50", scope: !26, file: !26, line: 48, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = distinct !DISubprogram(name: "ItemHelp_Term", scope: !48, file: !48, line: 51, type: !262, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !264, keyInstructions: true)
!262 = !DISubroutineType(types: !263)
!263 = !{null}
!264 = !{!265}
!265 = !DILocalVariable(name: "i", scope: !261, file: !48, line: 52, type: !12)
!266 = !DILocation(line: 0, scope: !261)
!267 = !DILocation(line: 55, column: 24, scope: !268)
!268 = distinct !DILexicalBlock(scope: !269, file: !48, line: 54, column: 29)
!269 = distinct !DILexicalBlock(scope: !261, file: !48, line: 54, column: 5)
!270 = !DILocation(line: 55, column: 35, scope: !268)
!271 = !DILocation(line: 55, column: 23, scope: !268)
!272 = !DILocation(line: 55, column: 9, scope: !268)
!273 = !DILocation(line: 57, column: 9, scope: !274)
!274 = distinct !DILexicalBlock(scope: !261, file: !48, line: 57, column: 9)
!275 = !DILocation(line: 57, column: 19, scope: !274, atomGroup: 6, atomRank: 2)
!276 = !DILocation(line: 57, column: 19, scope: !274, atomGroup: 6, atomRank: 1)
!277 = !DILocation(line: 58, column: 19, scope: !278)
!278 = distinct !DILexicalBlock(scope: !274, file: !48, line: 57, column: 25)
!279 = !DILocation(line: 58, column: 9, scope: !278)
!280 = !DILocation(line: 59, column: 19, scope: !278, atomGroup: 7, atomRank: 1)
!281 = !DILocation(line: 60, column: 5, scope: !278)
!282 = !DILocation(line: 61, column: 1, scope: !261, atomGroup: 8, atomRank: 1)
!283 = !DISubprogram(name: "Flash_Destroy", scope: !7, file: !7, line: 100, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!284 = !DISubroutineType(types: !285)
!285 = !{null, !249}
!286 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!287 = !DISubroutineType(types: !288)
!288 = !{null, !239}
!289 = distinct !DISubprogram(name: "ItemHelp_Draw", scope: !48, file: !48, line: 64, type: !290, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !292, keyInstructions: true)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !12}
!292 = !{!293, !294, !300, !309, !311}
!293 = !DILocalVariable(name: "item", arg: 1, scope: !289, file: !48, line: 64, type: !12)
!294 = !DILocalVariable(name: "ref", scope: !289, file: !48, line: 65, type: !295)
!295 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !7, line: 35, baseType: !296)
!296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !7, line: 32, size: 64, elements: !297)
!297 = !{!298, !299}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !296, file: !7, line: 33, baseType: !12, size: 32)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !296, file: !7, line: 34, baseType: !12, size: 32, offset: 32)
!300 = !DILocalVariable(name: "uv", scope: !289, file: !48, line: 66, type: !301)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !7, line: 44, baseType: !302)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !7, line: 38, size: 160, elements: !303)
!303 = !{!304, !305, !306, !307, !308}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !302, file: !7, line: 39, baseType: !12, size: 32)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !302, file: !7, line: 40, baseType: !12, size: 32, offset: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !302, file: !7, line: 41, baseType: !12, size: 32, offset: 64)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !302, file: !7, line: 42, baseType: !12, size: 32, offset: 96)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !302, file: !7, line: 43, baseType: !12, size: 32, offset: 128)
!309 = !DILocalVariable(name: "flash", scope: !289, file: !48, line: 67, type: !310)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!311 = !DILocalVariable(name: "i", scope: !289, file: !48, line: 68, type: !12)
!312 = distinct !DIAssignID()
!313 = !DILocation(line: 0, scope: !289)
!314 = distinct !DIAssignID()
!315 = !DILocation(line: 65, column: 5, scope: !289)
!316 = !DILocation(line: 66, column: 5, scope: !289)
!317 = !DILocation(line: 71, column: 24, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !48, line: 70, column: 29)
!319 = distinct !DILexicalBlock(scope: !289, file: !48, line: 70, column: 5)
!320 = !DILocation(line: 71, column: 35, scope: !318)
!321 = !DILocation(line: 71, column: 23, scope: !318)
!322 = !DILocation(line: 71, column: 9, scope: !318)
!323 = !DILocation(line: 73, column: 14, scope: !289)
!324 = !DILocation(line: 73, column: 25, scope: !289)
!325 = !DILocation(line: 75, column: 21, scope: !289)
!326 = !DILocation(line: 75, column: 5, scope: !289)
!327 = !DILocation(line: 76, column: 50, scope: !289)
!328 = !DILocation(line: 76, column: 61, scope: !289)
!329 = !DILocation(line: 76, column: 49, scope: !289)
!330 = !DILocation(line: 76, column: 5, scope: !289)
!331 = !DILocation(line: 77, column: 5, scope: !289)
!332 = !DILocation(line: 78, column: 50, scope: !289)
!333 = !DILocation(line: 78, column: 61, scope: !289)
!334 = !DILocation(line: 78, column: 49, scope: !289)
!335 = !DILocation(line: 78, column: 5, scope: !289)
!336 = !DILocation(line: 80, column: 13, scope: !289)
!337 = !DILocation(line: 80, column: 24, scope: !289)
!338 = !DILocation(line: 80, column: 36, scope: !289)
!339 = !DILocation(line: 80, column: 41, scope: !289, atomGroup: 7, atomRank: 2)
!340 = !DILocation(line: 80, column: 11, scope: !289, atomGroup: 7, atomRank: 1)
!341 = distinct !DIAssignID()
!342 = !DILocation(line: 81, column: 8, scope: !289)
!343 = !DILocation(line: 81, column: 11, scope: !289, atomGroup: 8, atomRank: 1)
!344 = distinct !DIAssignID()
!345 = !DILocation(line: 82, column: 19, scope: !289, atomGroup: 9, atomRank: 2)
!346 = !DILocation(line: 82, column: 8, scope: !289)
!347 = !DILocation(line: 82, column: 11, scope: !289, atomGroup: 9, atomRank: 1)
!348 = distinct !DIAssignID()
!349 = !DILocation(line: 83, column: 8, scope: !289)
!350 = !DILocation(line: 83, column: 11, scope: !289, atomGroup: 10, atomRank: 1)
!351 = distinct !DIAssignID()
!352 = !DILocation(line: 84, column: 5, scope: !289)
!353 = !DILocation(line: 85, column: 5, scope: !289)
!354 = !DILocation(line: 87, column: 5, scope: !289)
!355 = !DILocation(line: 88, column: 9, scope: !356)
!356 = distinct !DILexicalBlock(scope: !289, file: !48, line: 88, column: 9)
!357 = !DILocation(line: 88, column: 20, scope: !356)
!358 = !DILocation(line: 88, column: 32, scope: !356)
!359 = !DILocation(line: 88, column: 38, scope: !356, atomGroup: 11, atomRank: 2)
!360 = !DILocation(line: 88, column: 38, scope: !356, atomGroup: 11, atomRank: 1)
!361 = !DILocation(line: 89, column: 46, scope: !362)
!362 = distinct !DILexicalBlock(scope: !356, file: !48, line: 88, column: 44)
!363 = !DILocation(line: 89, column: 53, scope: !362, atomGroup: 12, atomRank: 2)
!364 = !DILocation(line: 89, column: 15, scope: !362, atomGroup: 12, atomRank: 1)
!365 = distinct !DIAssignID()
!366 = !DILocation(line: 90, column: 51, scope: !362)
!367 = !DILocation(line: 90, column: 40, scope: !362)
!368 = !DILocation(line: 90, column: 17, scope: !362)
!369 = !DILocation(line: 90, column: 58, scope: !362, atomGroup: 13, atomRank: 2)
!370 = !DILocation(line: 90, column: 15, scope: !362, atomGroup: 13, atomRank: 1)
!371 = distinct !DIAssignID()
!372 = !DILocation(line: 91, column: 20, scope: !362)
!373 = !DILocation(line: 91, column: 23, scope: !362, atomGroup: 14, atomRank: 2)
!374 = !DILocation(line: 91, column: 15, scope: !362, atomGroup: 14, atomRank: 1)
!375 = distinct !DIAssignID()
!376 = !DILocation(line: 92, column: 23, scope: !362, atomGroup: 15, atomRank: 2)
!377 = !DILocation(line: 92, column: 15, scope: !362, atomGroup: 15, atomRank: 1)
!378 = distinct !DIAssignID()
!379 = !DILocation(line: 93, column: 9, scope: !362)
!380 = !DILocation(line: 95, column: 5, scope: !362)
!381 = !DILocation(line: 0, scope: !356)
!382 = !DILocation(line: 99, column: 14, scope: !289)
!383 = !DILocation(line: 99, column: 25, scope: !289)
!384 = !DILocation(line: 99, column: 37, scope: !289)
!385 = !DILocation(line: 99, column: 50, scope: !289, atomGroup: 16, atomRank: 2)
!386 = !DILocation(line: 99, column: 11, scope: !289, atomGroup: 16, atomRank: 1)
!387 = distinct !DIAssignID()
!388 = !DILocation(line: 100, column: 25, scope: !289)
!389 = !DILocation(line: 100, column: 14, scope: !289)
!390 = !DILocation(line: 100, column: 37, scope: !289)
!391 = !DILocation(line: 100, column: 45, scope: !289)
!392 = !DILocation(line: 100, column: 51, scope: !289, atomGroup: 17, atomRank: 2)
!393 = !DILocation(line: 100, column: 11, scope: !289, atomGroup: 17, atomRank: 1)
!394 = distinct !DIAssignID()
!395 = !DILocation(line: 101, column: 19, scope: !289, atomGroup: 18, atomRank: 2)
!396 = !DILocation(line: 101, column: 11, scope: !289, atomGroup: 18, atomRank: 1)
!397 = distinct !DIAssignID()
!398 = !DILocation(line: 102, column: 19, scope: !289, atomGroup: 19, atomRank: 2)
!399 = !DILocation(line: 102, column: 11, scope: !289, atomGroup: 19, atomRank: 1)
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 103, column: 5, scope: !289)
!402 = !DILocation(line: 104, column: 5, scope: !289)
!403 = !DILocation(line: 106, column: 5, scope: !289)
!404 = !DILocation(line: 107, column: 35, scope: !289)
!405 = !DILocation(line: 107, column: 46, scope: !289)
!406 = !DILocation(line: 107, column: 58, scope: !289)
!407 = !DILocation(line: 107, column: 5, scope: !289)
!408 = !DILocation(line: 109, column: 17, scope: !289)
!409 = !DILocation(line: 109, column: 28, scope: !289)
!410 = !DILocation(line: 109, column: 16, scope: !289)
!411 = !DILocation(line: 109, column: 5, scope: !289)
!412 = !DILocation(line: 110, column: 5, scope: !289)
!413 = !DILocation(line: 111, column: 1, scope: !289)
!414 = !DILocation(line: 111, column: 1, scope: !289, atomGroup: 20, atomRank: 1)
!415 = !DISubprogram(name: "Flash_Advance", scope: !7, file: !7, line: 101, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!416 = !DISubprogram(name: "Flash_FindLabel", scope: !7, file: !7, line: 105, type: !417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !249, !419, !419, !420}
!419 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !295, size: 64)
!421 = !DISubprogram(name: "TextBox_AttachLine", scope: !26, file: !26, line: 50, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{null, !249, !420, !12, !12, !12, !256}
!424 = !DISubprogram(name: "Flash_ClipSetUv", scope: !7, file: !7, line: 108, type: !425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubroutineType(types: !426)
!426 = !{null, !249, !420, !427}
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 64)
!428 = !DISubprogram(name: "ItemTbl_GetClass", scope: !26, file: !26, line: 51, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubroutineType(types: !430)
!430 = !{!12, !12, !431}
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!432 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !7, file: !7, line: 107, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !249, !420, !12, !12}
!435 = !DISubprogram(name: "Flash_ClipSetTex", scope: !7, file: !7, line: 109, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{null, !249, !420, !12}
!438 = !DISubprogram(name: "Flash_Draw", scope: !7, file: !7, line: 102, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubprogram(name: "Font_FlushAll", scope: !7, file: !7, line: 169, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!440 = distinct !DISubprogram(name: "ItemHelp_Open", scope: !48, file: !48, line: 114, type: !262, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!441 = !DILocation(line: 115, column: 22, scope: !440)
!442 = !DILocation(line: 115, column: 33, scope: !440)
!443 = !DILocation(line: 115, column: 21, scope: !440)
!444 = !DILocation(line: 115, column: 5, scope: !440)
!445 = !DILocation(line: 116, column: 1, scope: !440, atomGroup: 1, atomRank: 1)
!446 = !DISubprogram(name: "Flash_GotoLabel", scope: !7, file: !7, line: 104, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubroutineType(types: !448)
!448 = !{null, !249, !419, !12}
!449 = distinct !DISubprogram(name: "ItemHelp_Close", scope: !48, file: !48, line: 119, type: !262, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!450 = !DILocation(line: 120, column: 22, scope: !449)
!451 = !DILocation(line: 120, column: 33, scope: !449)
!452 = !DILocation(line: 120, column: 21, scope: !449)
!453 = !DILocation(line: 120, column: 5, scope: !449)
!454 = !DILocation(line: 121, column: 1, scope: !449, atomGroup: 1, atomRank: 1)
