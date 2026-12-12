; ModuleID = '/src/src/menu/menu_b_c.c'
source_filename = "/src/src/menu/menu_b_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.SaveSlot = type { i32, [3 x i32] }
%struct.ModeMenuDescr = type { i32, i32, [6 x i32] }

@gHistOutro = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_%02d\00", align 1, !dbg !36
@gProgress = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [13 x i8] c"fl_right_out\00", align 1, !dbg !43
@.str.2 = private unnamed_addr constant [12 x i8] c"fl_right_in\00", align 1, !dbg !48
@.str.3 = private unnamed_addr constant [12 x i8] c"fl_left_out\00", align 1, !dbg !53
@.str.4 = private unnamed_addr constant [11 x i8] c"fl_left_in\00", align 1, !dbg !55
@gMenuArc2 = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [18 x i8] c"mc_guide_%02d_eye\00", align 1, !dbg !60
@.str.6 = private unnamed_addr constant [20 x i8] c"mc_guide_%02d_mouth\00", align 1, !dbg !65
@.str.7 = private unnamed_addr constant [19 x i8] c"mc_episode_text_%d\00", align 1, !dbg !70
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@switch.table.HistOutro_Init = private unnamed_addr constant [8 x i32] [i32 3, i32 4, i32 7, i32 5, i32 16, i32 5, i32 4, i32 4], align 4
@switch.table.HistOutro_Init.8 = private unnamed_addr constant [8 x i32] [i32 34103, i32 33827, i32 33716, i32 33755, i32 33924, i32 33856, i32 33794, i32 33894], align 4
@switch.table.HistOutro_Init.9 = private unnamed_addr constant [8 x i32] [i32 8, i32 4, i32 9, i32 10, i32 9, i32 10, i32 6, i32 8], align 4
@switch.table.HistOutro_Init.10 = private unnamed_addr constant [8 x i32] [i32 1, i32 2, i32 3, i32 5, i32 8, i32 6, i32 8, i32 8], align 4
@switch.table.HistOutro_Init.11 = private unnamed_addr constant [8 x i32] [i32 80, i32 92, i32 104, i32 120, i32 128, i32 140, i32 152, i32 164], align 4
@switch.table.HistOutro_Init.12 = private unnamed_addr constant [8 x i32] [i32 84, i32 96, i32 108, i32 116, i32 132, i32 144, i32 156, i32 168], align 4
@switch.table.HistOutro_Init.13 = private unnamed_addr constant [9 x i32] [i32 80, i32 92, i32 104, i32 120, i32 128, i32 140, i32 152, i32 164, i32 176], align 4
@switch.table.HistOutro_Init.14 = private unnamed_addr constant [9 x i32] [i32 84, i32 96, i32 108, i32 116, i32 132, i32 144, i32 156, i32 168, i32 180], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_GuideGoto(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !148 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !168
    #dbg_assign(i1 poison, !155, !DIExpression(), !168, ptr %4, !DIExpression(), !169)
  %5 = alloca [64 x i8], align 16, !DIAssignID !170
    #dbg_assign(i1 poison, !161, !DIExpression(), !170, ptr %5, !DIExpression(), !169)
  %6 = alloca [64 x i8], align 16, !DIAssignID !171
    #dbg_assign(i1 poison, !165, !DIExpression(), !171, ptr %6, !DIExpression(), !169)
    #dbg_value(i32 %0, !152, !DIExpression(), !169)
    #dbg_value(i32 %1, !153, !DIExpression(), !169)
    #dbg_value(i32 %2, !154, !DIExpression(), !169)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !172
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !173
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #3, !dbg !174
  %7 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !175
    #dbg_value(!DIArgList(ptr addrspace(271) %7, i32 %0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 28, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !169)
  %8 = icmp eq i32 %1, 0, !dbg !176
  br i1 %8, label %9, label %16, !dbg !178

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !179
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !181
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !181
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %12) #4, !dbg !182
  %14 = icmp eq i32 %2, 0, !dbg !183
  %15 = select i1 %14, ptr @.str.2, ptr @.str.1, !dbg !183
  br label %22, !dbg !184

16:                                               ; preds = %3
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 232, !dbg !185
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !185
  %19 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %18) #4, !dbg !187
  %20 = icmp eq i32 %2, 0, !dbg !188
  %21 = select i1 %20, ptr @.str.4, ptr @.str.3, !dbg !188
  br label %22

22:                                               ; preds = %16, %9
  %23 = phi ptr [ %21, %16 ], [ %15, %9 ]
  %24 = call ptr @strcpy(ptr noundef nonnull %6, ptr noundef nonnull %23) #4, !dbg !189
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !190
    #dbg_value(!DIArgList(ptr addrspace(271) %25, i32 %0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !169)
  %26 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %25, i32 %0, !dbg !191
    #dbg_value(ptr addrspace(271) %26, !166, !DIExpression(), !169)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !192
  call void @Flash_FindLabel(ptr noundef %27, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !193
  call void @Flash_ClipGotoLabel(ptr noundef %27, ptr noundef nonnull %4, ptr noundef nonnull %6) #4, !dbg !194
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #3, !dbg !195
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !195
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !195
  ret void, !dbg !196
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !197 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !203 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !206 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !211 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !214 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !230
    #dbg_assign(i1 poison, !219, !DIExpression(), !230, ptr %2, !DIExpression(), !231)
    #dbg_value(i32 %0, !218, !DIExpression(), !231)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !232
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !233, !DIAssignID !234
    #dbg_assign(ptr addrspace(271) null, !219, !DIExpression(), !234, ptr %2, !DIExpression(), !231)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 704, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !235
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !236
  store ptr addrspace(271) %4, ptr @gHistOutro, align 4, !dbg !237
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 704) #4, !dbg !238
  %6 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !239
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !240
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !240
  %9 = and i32 %8, -4, !dbg !241
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !242
  %11 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !243
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !244
  %12 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !245
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !246
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !245
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #4, !dbg !247
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !248
  %17 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !249
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !250
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !251
  %19 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !252
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !253
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !254
  %22 = icmp ult i32 %21, 8, !dbg !255
  br i1 %22, label %23, label %44, !dbg !255

23:                                               ; preds = %1
  %24 = zext nneg i32 %21 to i64, !dbg !255
  %25 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init, i64 %24, !dbg !255
  %26 = load i32, ptr %25, align 4, !dbg !255
  %27 = zext nneg i32 %21 to i64, !dbg !255
  %28 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.8, i64 %27, !dbg !255
  %29 = load i32, ptr %28, align 4, !dbg !255
  %30 = zext nneg i32 %21 to i64, !dbg !255
  %31 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.9, i64 %30, !dbg !255
  %32 = load i32, ptr %31, align 4, !dbg !255
  %33 = zext nneg i32 %21 to i64, !dbg !255
  %34 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.10, i64 %33, !dbg !255
  %35 = load i32, ptr %34, align 4, !dbg !255
  %36 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !256
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 260, !dbg !256
  store i32 %26, ptr addrspace(271) %37, align 4, !dbg !256
  %38 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !256
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 216, !dbg !256
  store i32 %29, ptr addrspace(271) %39, align 4, !dbg !256
  %40 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !256
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 220, !dbg !256
  store i32 %32, ptr addrspace(271) %41, align 4, !dbg !256
  %42 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !256
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 232, !dbg !256
  store i32 %35, ptr addrspace(271) %43, align 4, !dbg !256
  br label %44, !dbg !258

44:                                               ; preds = %1, %23
  %45 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !258
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !259
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !259
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 52, !dbg !260
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !260
  %50 = add i32 %47, 16, !dbg !261
  %51 = add i32 %50, %49, !dbg !262
  %52 = tail call ptr @File_LoadSync(i32 noundef %51, ptr noundef null, i32 noundef 0) #4, !dbg !263
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !264
  %54 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !265
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8, !dbg !266
  store ptr addrspace(271) %53, ptr addrspace(271) %55, align 4, !dbg !267
  %56 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !268
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !269
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !269
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !268
  %60 = tail call ptr @Sprite_Unpack(ptr noundef %59, ptr noundef null, ptr noundef null) #4, !dbg !270
  %61 = addrspacecast ptr %60 to ptr addrspace(271), !dbg !271
  %62 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !272
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !273
  store ptr addrspace(271) %61, ptr addrspace(271) %63, align 4, !dbg !274
  %64 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !275
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 12, !dbg !276
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !276
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !275
  tail call void @ModeBg_Init(ptr noundef %67) #4, !dbg !277
  %68 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !278
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 12, !dbg !279
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !279
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !280
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !280
  %73 = and i32 %72, -4, !dbg !281
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 %73, !dbg !282
  store ptr addrspace(271) %74, ptr %2, align 4, !dbg !283, !DIAssignID !284
    #dbg_assign(ptr addrspace(271) %74, !219, !DIExpression(), !284, ptr %2, !DIExpression(), !231)
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !285
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %75, ptr noundef %75) #4, !dbg !286
  %76 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !287
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 52, !dbg !288
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !289
  %79 = icmp ult i32 %78, 8, !dbg !290
  br i1 %79, label %80, label %106, !dbg !290

80:                                               ; preds = %44
  %81 = mul nuw nsw i32 %78, 12, !dbg !290
  %82 = zext nneg i32 %78 to i64, !dbg !290
  %83 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.11, i64 %82, !dbg !290
  %84 = load i32, ptr %83, align 4, !dbg !290
  %85 = zext nneg i32 %78 to i64, !dbg !290
  %86 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.12, i64 %85, !dbg !290
  %87 = load i32, ptr %86, align 4, !dbg !290
  %88 = load ptr addrspace(271), ptr %2, align 4, !dbg !291
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !291
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !291
  %91 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !291
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 %81, !dbg !291
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 76, !dbg !291
  store ptr addrspace(271) %90, ptr addrspace(271) %93, align 4, !dbg !291
  %94 = load ptr addrspace(271), ptr %2, align 4, !dbg !291
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !291
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !291
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 64, !dbg !291
  %98 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !291
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 %84, !dbg !291
  store ptr addrspace(271) %97, ptr addrspace(271) %99, align 4, !dbg !291
  %100 = load ptr addrspace(271), ptr %2, align 4, !dbg !291
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !291
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !291
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 192, !dbg !291
  %104 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !291
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 %87, !dbg !291
  store ptr addrspace(271) %103, ptr addrspace(271) %105, align 4, !dbg !291
  br label %106, !dbg !293

106:                                              ; preds = %44, %80
  %107 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !293
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 12, !dbg !294
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !294
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 32, !dbg !295
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !295
  %112 = and i32 %111, -4, !dbg !296
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 %112, !dbg !297
  store ptr addrspace(271) %113, ptr %2, align 4, !dbg !298, !DIAssignID !299
    #dbg_assign(ptr addrspace(271) %113, !219, !DIExpression(), !299, ptr %2, !DIExpression(), !231)
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !300
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %114, ptr noundef %114) #4, !dbg !301
  %115 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !302
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 232, !dbg !303
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !304
  %118 = icmp ult i32 %117, 9, !dbg !305
  br i1 %118, label %119, label %144, !dbg !305

119:                                              ; preds = %106
  %120 = mul nuw nsw i32 %117, 12, !dbg !305
  %121 = zext nneg i32 %117 to i64, !dbg !305
  %122 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.13, i64 %121, !dbg !305
  %123 = load i32, ptr %122, align 4, !dbg !305
  %124 = zext nneg i32 %117 to i64, !dbg !305
  %125 = getelementptr inbounds nuw i32, ptr @switch.table.HistOutro_Init.14, i64 %124, !dbg !305
  %126 = load i32, ptr %125, align 4, !dbg !305
  %127 = load ptr addrspace(271), ptr %2, align 4, !dbg !306
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 16, !dbg !306
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !306
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 %120, !dbg !306
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 76, !dbg !306
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !306
  %132 = load ptr addrspace(271), ptr %2, align 4, !dbg !306
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !306
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !306
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 64, !dbg !306
  %136 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !306
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 %123, !dbg !306
  store ptr addrspace(271) %135, ptr addrspace(271) %137, align 4, !dbg !306
  %138 = load ptr addrspace(271), ptr %2, align 4, !dbg !306
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 16, !dbg !306
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !306
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 192, !dbg !306
  %142 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !306
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 %126, !dbg !306
  store ptr addrspace(271) %141, ptr addrspace(271) %143, align 4, !dbg !306
  br label %144, !dbg !308

144:                                              ; preds = %106, %119
  %145 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !308
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 4, !dbg !309
  %147 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !309
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !310
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !310
  %150 = and i32 %149, -4, !dbg !311
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 %150, !dbg !312
  store ptr addrspace(271) %151, ptr %2, align 4, !dbg !313, !DIAssignID !314
    #dbg_assign(ptr addrspace(271) %151, !219, !DIExpression(), !314, ptr %2, !DIExpression(), !231)
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !315
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %152, ptr noundef %152) #4, !dbg !316
  %153 = load ptr addrspace(271), ptr %2, align 4, !dbg !317
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 16, !dbg !318
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !318
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 448, !dbg !319
  %157 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !320
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 188, !dbg !320
  store ptr addrspace(271) %156, ptr addrspace(271) %158, align 4, !dbg !321
  %159 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !322
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 12, !dbg !323
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 4, !dbg !323
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 8, !dbg !324
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !324
  %164 = and i32 %163, -4, !dbg !325
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 %164, !dbg !326
  store ptr addrspace(271) %165, ptr %2, align 4, !dbg !327, !DIAssignID !328
    #dbg_assign(ptr addrspace(271) %165, !219, !DIExpression(), !328, ptr %2, !DIExpression(), !231)
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !329
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %166, ptr noundef %166) #4, !dbg !330
  %167 = load ptr addrspace(271), ptr %2, align 4, !dbg !331
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 16, !dbg !332
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !332
  %170 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !333
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 192, !dbg !333
  store ptr addrspace(271) %169, ptr addrspace(271) %171, align 4, !dbg !334
  %172 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !335
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 12, !dbg !336
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !336
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 12, !dbg !337
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !337
  %177 = and i32 %176, -4, !dbg !338
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 %177, !dbg !339
  store ptr addrspace(271) %178, ptr %2, align 4, !dbg !340, !DIAssignID !341
    #dbg_assign(ptr addrspace(271) %178, !219, !DIExpression(), !341, ptr %2, !DIExpression(), !231)
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !342
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %179, ptr noundef %179) #4, !dbg !343
  %180 = load ptr addrspace(271), ptr %2, align 4, !dbg !344
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 16, !dbg !345
  %182 = load ptr addrspace(271), ptr addrspace(271) %181, align 4, !dbg !345
  %183 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !346
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 184, !dbg !346
  store ptr addrspace(271) %182, ptr addrspace(271) %184, align 4, !dbg !347
  %185 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !348
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 4, !dbg !349
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 4, !dbg !349
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 16, !dbg !350
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !350
  %190 = and i32 %189, -4, !dbg !351
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 %190, !dbg !352
  store ptr addrspace(271) %191, ptr %2, align 4, !dbg !353, !DIAssignID !354
    #dbg_assign(ptr addrspace(271) %191, !219, !DIExpression(), !354, ptr %2, !DIExpression(), !231)
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !355
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %192, ptr noundef %192) #4, !dbg !356
  %193 = load ptr addrspace(271), ptr %2, align 4, !dbg !357
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 16, !dbg !358
  %195 = load ptr addrspace(271), ptr addrspace(271) %194, align 4, !dbg !358
  %196 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !359
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 72, !dbg !360
  store ptr addrspace(271) %195, ptr addrspace(271) %197, align 4, !dbg !361
  %198 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !362
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 28, !dbg !363
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !364
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 4, !dbg !365
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !365
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 20, !dbg !366
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !366
  %205 = and i32 %204, -4, !dbg !367
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 %205, !dbg !368
  %207 = addrspacecast ptr addrspace(271) %206 to ptr, !dbg !369
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 72, !dbg !370
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !371
  call void @Flash_Create(ptr noundef %200, ptr noundef %207, ptr noundef %209) #4, !dbg !372
  %210 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !373
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 28, !dbg !374
  %212 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !375
  call void @Flash_Play(ptr noundef %212, i32 noundef 1) #4, !dbg !376
  %213 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !377
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 12, !dbg !378
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !378
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 16, !dbg !379
  %217 = load i32, ptr addrspace(271) %216, align 4, !dbg !379
  %218 = and i32 %217, -4, !dbg !380
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 %218, !dbg !381
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 16, !dbg !382
  store ptr addrspace(271) %219, ptr addrspace(271) %220, align 4, !dbg !383
  %221 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !384
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 12, !dbg !385
  %223 = load ptr addrspace(271), ptr addrspace(271) %222, align 4, !dbg !385
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 20, !dbg !386
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !386
  %226 = and i32 %225, -4, !dbg !387
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 %226, !dbg !388
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 20, !dbg !389
  store ptr addrspace(271) %227, ptr addrspace(271) %228, align 4, !dbg !390
  %229 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !391
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 4, !dbg !392
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !392
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 32, !dbg !393
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !393
  %234 = and i32 %233, -4, !dbg !394
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 %234, !dbg !395
  %236 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !396
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 16, !dbg !397
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !397
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !398
  call void @MsgWin_Init(ptr noundef %236, ptr noundef %239, i32 noundef 1, i32 noundef 0) #4, !dbg !399
  %240 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !400
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 4, !dbg !401
  %242 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !401
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 24, !dbg !402
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !402
  %245 = and i32 %244, -4, !dbg !403
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 %245, !dbg !404
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 24, !dbg !405
  store ptr addrspace(271) %246, ptr addrspace(271) %247, align 4, !dbg !406
  %248 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !407
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 12, !dbg !408
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !408
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 24, !dbg !409
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !409
  %253 = and i32 %252, -4, !dbg !410
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 %253, !dbg !411
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 700, !dbg !412
  store ptr addrspace(271) %254, ptr addrspace(271) %255, align 4, !dbg !413
  %256 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !414
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 228, !dbg !415
  store i32 -1, ptr addrspace(271) %257, align 4, !dbg !416
    #dbg_value(i32 0, !220, !DIExpression(), !231)
    #dbg_value(i32 0, !220, !DIExpression(), !231)
  %258 = call i32 @Rand_Range(i32 noundef 32) #4, !dbg !417
  %259 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !420
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 240, !dbg !421
  store i32 %258, ptr addrspace(271) %260, align 4, !dbg !422
    #dbg_value(i32 1, !220, !DIExpression(), !231)
  %261 = call i32 @Rand_Range(i32 noundef 32) #4, !dbg !423
  %262 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !420
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 244, !dbg !420
  store i32 %261, ptr addrspace(271) %263, align 4, !dbg !424
    #dbg_value(i32 2, !220, !DIExpression(), !231)
    #dbg_value(i32 0, !220, !DIExpression(), !231)
  %264 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !425
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 280, !dbg !428
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !429
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 24, !dbg !430
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !430
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !431
  call void @TextBox_Init(ptr noundef %266, ptr noundef %269, i32 noundef 0) #4, !dbg !432
  %270 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !433
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 280, !dbg !434
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !435
  call void @TextBox_SetUnk80(ptr noundef %272, i32 noundef 1) #4, !dbg !436
  %273 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !437
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 280, !dbg !438
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !439
  call void @TextBox_SetUnk50(ptr noundef %275, i32 noundef 1) #4, !dbg !440
    #dbg_value(i32 1, !220, !DIExpression(), !231)
  %276 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !425
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 420, !dbg !425
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !429
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 24, !dbg !430
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !430
  %281 = addrspacecast ptr addrspace(271) %280 to ptr, !dbg !431
  call void @TextBox_Init(ptr noundef %278, ptr noundef %281, i32 noundef 0) #4, !dbg !432
  %282 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !433
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 420, !dbg !433
  %284 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !435
  call void @TextBox_SetUnk80(ptr noundef %284, i32 noundef 1) #4, !dbg !436
  %285 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !437
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 420, !dbg !437
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !439
  call void @TextBox_SetUnk50(ptr noundef %287, i32 noundef 1) #4, !dbg !440
    #dbg_value(i32 2, !220, !DIExpression(), !231)
  %288 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !425
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 560, !dbg !425
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !429
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 24, !dbg !430
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !430
  %293 = addrspacecast ptr addrspace(271) %292 to ptr, !dbg !431
  call void @TextBox_Init(ptr noundef %290, ptr noundef %293, i32 noundef 0) #4, !dbg !432
  %294 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !433
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 560, !dbg !433
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !435
  call void @TextBox_SetUnk80(ptr noundef %296, i32 noundef 1) #4, !dbg !436
  %297 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !437
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 560, !dbg !437
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !439
  call void @TextBox_SetUnk50(ptr noundef %299, i32 noundef 1) #4, !dbg !440
    #dbg_value(i32 3, !220, !DIExpression(), !231)
  %300 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !441
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 52, !dbg !442
  %302 = load i32, ptr addrspace(271) %301, align 4, !dbg !443
  switch i32 %302, label %363 [
    i32 0, label %303
    i32 1, label %304
    i32 2, label %318
    i32 3, label %319
    i32 4, label %320
    i32 5, label %334
    i32 6, label %348
    i32 7, label %349
  ], !dbg !444

303:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !445
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68572) #4, !dbg !447
  br label %363, !dbg !448

304:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !449
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68573) #4, !dbg !450
  %305 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !451
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 32, !dbg !451
  %307 = load i32, ptr addrspace(271) %306, align 8, !dbg !453
  %308 = and i32 %307, 4, !dbg !454
  %309 = icmp eq i32 %308, 0, !dbg !455
  br i1 %309, label %310, label %363, !dbg !456

310:                                              ; preds = %304
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 4108, !dbg !457
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !459
  %313 = add nsw i32 %312, 1, !dbg !460
  store i32 %313, ptr addrspace(271) %311, align 4, !dbg !461
  %314 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !462
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 4104, !dbg !463
  %316 = load i32, ptr addrspace(271) %315, align 8, !dbg !464
  %317 = or i32 %316, 1, !dbg !465
  store i32 %317, ptr addrspace(271) %315, align 8, !dbg !466
  br label %363, !dbg !467

318:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !468
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68574) #4, !dbg !469
  br label %363, !dbg !470

319:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !471
  br label %363, !dbg !472

320:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !473
  %321 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !474
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 80, !dbg !474
  %323 = load i32, ptr addrspace(271) %322, align 8, !dbg !476
  %324 = and i32 %323, 4, !dbg !477
  %325 = icmp eq i32 %324, 0, !dbg !478
  br i1 %325, label %326, label %363, !dbg !479

326:                                              ; preds = %320
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 4108, !dbg !480
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !482
  %329 = add nsw i32 %328, 1, !dbg !483
  store i32 %329, ptr addrspace(271) %327, align 4, !dbg !484
  %330 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !485
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 4104, !dbg !486
  %332 = load i32, ptr addrspace(271) %331, align 8, !dbg !487
  %333 = or i32 %332, 1, !dbg !488
  store i32 %333, ptr addrspace(271) %331, align 8, !dbg !489
  br label %363, !dbg !490

334:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68382) #4, !dbg !491
  %335 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !492
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 96, !dbg !492
  %337 = load i32, ptr addrspace(271) %336, align 8, !dbg !494
  %338 = and i32 %337, 4, !dbg !495
  %339 = icmp eq i32 %338, 0, !dbg !496
  br i1 %339, label %340, label %363, !dbg !497

340:                                              ; preds = %334
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 4108, !dbg !498
  %342 = load i32, ptr addrspace(271) %341, align 4, !dbg !500
  %343 = add nsw i32 %342, 1, !dbg !501
  store i32 %343, ptr addrspace(271) %341, align 4, !dbg !502
  %344 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !503
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 4104, !dbg !504
  %346 = load i32, ptr addrspace(271) %345, align 8, !dbg !505
  %347 = or i32 %346, 1, !dbg !506
  store i32 %347, ptr addrspace(271) %345, align 8, !dbg !507
  br label %363, !dbg !508

348:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68392) #4, !dbg !509
  br label %363, !dbg !510

349:                                              ; preds = %144
  call void @Bgm_Play(i32 noundef 68380) #4, !dbg !511
  %350 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !512
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 128, !dbg !512
  %352 = load i32, ptr addrspace(271) %351, align 8, !dbg !514
  %353 = and i32 %352, 4, !dbg !515
  %354 = icmp eq i32 %353, 0, !dbg !516
  br i1 %354, label %355, label %363, !dbg !517

355:                                              ; preds = %349
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 4108, !dbg !518
  %357 = load i32, ptr addrspace(271) %356, align 4, !dbg !520
  %358 = add nsw i32 %357, 1, !dbg !521
  store i32 %358, ptr addrspace(271) %356, align 4, !dbg !522
  %359 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !523
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 4104, !dbg !524
  %361 = load i32, ptr addrspace(271) %360, align 8, !dbg !525
  %362 = or i32 %361, 1, !dbg !526
  store i32 %362, ptr addrspace(271) %360, align 8, !dbg !527
  br label %363, !dbg !528

363:                                              ; preds = %349, %355, %334, %340, %320, %326, %304, %310, %144, %348, %319, %318, %303
  %364 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !529
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 16, !dbg !530
    #dbg_value(ptr addrspace(271) %365, !221, !DIExpression(), !231)
  %366 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !531
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 52, !dbg !532
  %368 = load i32, ptr addrspace(271) %367, align 4, !dbg !532
  %369 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %365, i32 %368, !dbg !533
    #dbg_value(ptr addrspace(271) %369, !221, !DIExpression(), !231)
  %370 = load i32, ptr addrspace(271) %369, align 4, !dbg !534
  %371 = or i32 %370, 4, !dbg !535
  store i32 %371, ptr addrspace(271) %369, align 4, !dbg !536
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !537
  ret void, !dbg !538
}

; Function Attrs: noimplicitfloat
declare !dbg !539 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !553 dso_local void @ModeBg_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !569 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !572 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !576 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !579 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !580 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_Term() local_unnamed_addr #0 !dbg !584 {
  tail call void @ModeBg_Term() #4, !dbg !589
  tail call void @MsgWin_Term() #4, !dbg !590
    #dbg_value(i32 0, !588, !DIExpression(), !591)
    #dbg_value(i32 poison, !588, !DIExpression(), !591)
  %1 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !592
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !595
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !596
  tail call void @Flash_Destroy(ptr noundef %3) #4, !dbg !597
    #dbg_value(i32 poison, !588, !DIExpression(), !591)
  %4 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !598
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !600
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !600
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !601
  br i1 %7, label %13, label %8, !dbg !602

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !603
  tail call void @Heap_Free(ptr noundef %9) #4, !dbg !605
  %10 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !606
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !607
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !608
  %12 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !609
  br label %13, !dbg !611

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !609
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !612
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !612
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !613
  br i1 %17, label %23, label %18, !dbg !614

18:                                               ; preds = %13
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !615
  tail call void @Heap_Free(ptr noundef %19) #4, !dbg !617
  %20 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !618
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !619
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !620
  %22 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !621
  br label %23, !dbg !623

23:                                               ; preds = %18, %13
  %24 = phi ptr addrspace(271) [ %22, %18 ], [ %14, %13 ], !dbg !621
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !624
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !624
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !625
  br i1 %27, label %33, label %28, !dbg !626

28:                                               ; preds = %23
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !627
  tail call void @Heap_Free(ptr noundef %29) #4, !dbg !629
  %30 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !630
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !631
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 4, !dbg !632
  %32 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !633
  br label %33, !dbg !635

33:                                               ; preds = %28, %23
  %34 = phi ptr addrspace(271) [ %32, %28 ], [ %24, %23 ], !dbg !633
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !636
  br i1 %35, label %38, label %36, !dbg !637

36:                                               ; preds = %33
  %37 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !638
  tail call void @Heap_Free(ptr noundef %37) #4, !dbg !640
  store ptr addrspace(271) null, ptr @gHistOutro, align 4, !dbg !641
  br label %38, !dbg !642

38:                                               ; preds = %36, %33
  ret void, !dbg !643
}

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local void @ModeBg_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @MsgWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !649 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_Draw() local_unnamed_addr #0 !dbg !652 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !660
    #dbg_assign(i1 poison, !654, !DIExpression(), !660, ptr %1, !DIExpression(), !661)
  %2 = alloca [64 x i8], align 16, !DIAssignID !662
    #dbg_assign(i1 poison, !655, !DIExpression(), !662, ptr %2, !DIExpression(), !661)
  %3 = alloca [64 x i8], align 16, !DIAssignID !663
    #dbg_assign(i1 poison, !656, !DIExpression(), !663, ptr %3, !DIExpression(), !661)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !664
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !665
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !666
  tail call void @ModeBg_Draw() #4, !dbg !667
  %4 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !668
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !669
    #dbg_value(ptr addrspace(271) %5, !659, !DIExpression(), !661)
    #dbg_value(i32 0, !657, !DIExpression(), !661)
  %6 = addrspacecast ptr addrspace(271) %5 to ptr
    #dbg_value(i32 0, !657, !DIExpression(), !661)
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !670
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !670
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !674
    #dbg_value(i32 %9, !658, !DIExpression(), !661)
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str, i32 noundef %9) #4, !dbg !675
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.5, i32 noundef %9) #4, !dbg !676
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !677
  %12 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !678
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 240, !dbg !679
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !680
  call void @FlashAnim_Blink(ptr noundef %6, ptr noundef nonnull %1, ptr noundef %14, i32 noundef 0) #4, !dbg !681
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.6, i32 noundef %9) #4, !dbg !682
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !683
  %16 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !684
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 236, !dbg !686
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !686
  %19 = icmp eq i32 %18, 0, !dbg !687
  br i1 %19, label %20, label %23, !dbg !688

20:                                               ; preds = %0
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 248, !dbg !689
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !691
  call void @FlashAnim_Talk(ptr noundef %6, ptr noundef nonnull %1, ptr noundef %22, i32 noundef 0) #4, !dbg !692
  br label %24, !dbg !693

23:                                               ; preds = %0
  call void @FlashAnim_ShowNext2(ptr noundef %6, ptr noundef nonnull %1, i32 noundef 0) #4, !dbg !694
  br label %24

24:                                               ; preds = %20, %23
    #dbg_value(i32 1, !657, !DIExpression(), !661)
  %25 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !696
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 232, !dbg !696
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !674
    #dbg_value(i32 %27, !658, !DIExpression(), !661)
  %28 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str, i32 noundef %27) #4, !dbg !675
  %29 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.5, i32 noundef %27) #4, !dbg !676
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !677
  %30 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !678
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 244, !dbg !678
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !680
  call void @FlashAnim_Blink(ptr noundef %6, ptr noundef nonnull %1, ptr noundef %32, i32 noundef 0) #4, !dbg !681
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.6, i32 noundef %27) #4, !dbg !682
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !683
  %34 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !684
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 236, !dbg !686
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !686
  %37 = icmp eq i32 %36, 1, !dbg !697
  br i1 %37, label %39, label %38, !dbg !698

38:                                               ; preds = %24
  call void @FlashAnim_ShowNext2(ptr noundef %6, ptr noundef nonnull %1, i32 noundef 0) #4, !dbg !694
  br label %42

39:                                               ; preds = %24
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 252, !dbg !699
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !691
  call void @FlashAnim_Talk(ptr noundef %6, ptr noundef nonnull %1, ptr noundef %41, i32 noundef 0) #4, !dbg !692
  br label %42, !dbg !693

42:                                               ; preds = %39, %38
    #dbg_value(i32 2, !657, !DIExpression(), !661)
    #dbg_value(i32 0, !657, !DIExpression(), !661)
    #dbg_value(i32 0, !657, !DIExpression(), !661)
  %43 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.7, i32 noundef 1) #4, !dbg !700
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #4, !dbg !703
  %44 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !704
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 700, !dbg !706
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !706
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 260, !dbg !707
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !707
  %49 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %46, i32 %48, !dbg !704
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !708
  %51 = icmp sgt i32 %50, 0, !dbg !709
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 264, !dbg !710
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !710
  %54 = fptosi float %53 to i32, !dbg !710
  %55 = sub nsw i32 0, %54, !dbg !710
  br i1 %51, label %56, label %59, !dbg !711

56:                                               ; preds = %42
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !712
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !712
  br label %59

59:                                               ; preds = %42, %56
  %60 = phi i32 [ %58, %56 ], [ -1, %42 ]
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 280, !dbg !710
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !710
  call void @TextBox_AttachLine(ptr noundef %6, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %55, i32 noundef %60, ptr noundef %62) #4, !dbg !710
    #dbg_value(i32 1, !657, !DIExpression(), !661)
  %63 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.7, i32 noundef 2) #4, !dbg !700
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #4, !dbg !703
  %64 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !704
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 700, !dbg !706
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !706
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 260, !dbg !707
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !707
  %69 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %66, i32 %68, !dbg !704
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !708
  %71 = icmp sgt i32 %70, 1, !dbg !714
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 264, !dbg !710
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !710
  %74 = fptosi float %73 to i32, !dbg !710
  %75 = sub nsw i32 0, %74, !dbg !710
  br i1 %71, label %76, label %80, !dbg !715

76:                                               ; preds = %59
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !712
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !712
  %79 = add nsw i32 %78, 1, !dbg !716
  br label %80

80:                                               ; preds = %59, %76
  %81 = phi i32 [ %79, %76 ], [ -1, %59 ]
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 420, !dbg !710
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !710
  call void @TextBox_AttachLine(ptr noundef %6, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %75, i32 noundef %81, ptr noundef %83) #4, !dbg !710
    #dbg_value(i32 2, !657, !DIExpression(), !661)
  %84 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.7, i32 noundef 3) #4, !dbg !700
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #4, !dbg !703
  %85 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !704
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 700, !dbg !706
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !706
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 260, !dbg !707
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !707
  %90 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %87, i32 %89, !dbg !704
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !708
  %92 = icmp sgt i32 %91, 2, !dbg !717
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 264, !dbg !710
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !710
  br i1 %92, label %95, label %99, !dbg !718

95:                                               ; preds = %80
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !712
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !712
  %98 = add nsw i32 %97, 2, !dbg !716
  br label %99

99:                                               ; preds = %80, %95
  %100 = phi i32 [ %98, %95 ], [ -1, %80 ]
  %101 = fptosi float %94 to i32, !dbg !710
  %102 = sub nsw i32 0, %101, !dbg !710
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 560, !dbg !710
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !710
  call void @TextBox_AttachLine(ptr noundef %6, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %102, i32 noundef %100, ptr noundef %104) #4, !dbg !710
    #dbg_value(i32 3, !657, !DIExpression(), !661)
    #dbg_value(i32 poison, !657, !DIExpression(), !661)
  %105 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !719
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 28, !dbg !722
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !723
  call void @Flash_Draw(ptr noundef %107) #4, !dbg !724
  call void @Font_FlushAll() #4, !dbg !725
  %108 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !726
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 228, !dbg !727
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !727
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %110) #4, !dbg !728
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !729
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !729
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !729
  ret void, !dbg !730
}

; Function Attrs: noimplicitfloat
declare !dbg !731 dso_local void @ModeBg_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !732 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !743 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_Update() local_unnamed_addr #0 !dbg !745 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !748
    #dbg_assign(i1 poison, !155, !DIExpression(), !748, ptr %1, !DIExpression(), !749)
  %2 = alloca [64 x i8], align 16, !DIAssignID !754
    #dbg_assign(i1 poison, !161, !DIExpression(), !754, ptr %2, !DIExpression(), !749)
  %3 = alloca [64 x i8], align 16, !DIAssignID !755
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !756
    #dbg_assign(i1 poison, !155, !DIExpression(), !756, ptr %4, !DIExpression(), !757)
  %5 = alloca [64 x i8], align 16, !DIAssignID !759
    #dbg_assign(i1 poison, !161, !DIExpression(), !759, ptr %5, !DIExpression(), !757)
  %6 = alloca [64 x i8], align 16, !DIAssignID !760
  %7 = alloca %struct.MFlashRef, align 4, !DIAssignID !761
    #dbg_assign(i1 poison, !155, !DIExpression(), !761, ptr %7, !DIExpression(), !762)
  %8 = alloca [64 x i8], align 16, !DIAssignID !764
    #dbg_assign(i1 poison, !161, !DIExpression(), !764, ptr %8, !DIExpression(), !762)
  %9 = alloca [64 x i8], align 16, !DIAssignID !765
    #dbg_value(i32 0, !747, !DIExpression(), !766)
    #dbg_value(i32 poison, !747, !DIExpression(), !766)
  %10 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !767
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !770
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !771
  tail call void @Flash_Advance(ptr noundef %12) #4, !dbg !772
    #dbg_value(i32 poison, !747, !DIExpression(), !766)
  %13 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !773
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 200, !dbg !774
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !774
  %16 = and i32 %15, 4, !dbg !775
  %17 = icmp eq i32 %16, 0, !dbg !776
  br i1 %17, label %18, label %47, !dbg !777

18:                                               ; preds = %0
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 40, !dbg !778
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !778
  %21 = and i32 %20, 2, !dbg !779
  %22 = icmp eq i32 %21, 0, !dbg !780
  br i1 %22, label %47, label %23, !dbg !781

23:                                               ; preds = %18
  tail call void @MsgWin_Open() #4, !dbg !782
  %24 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !783
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52, !dbg !784
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !785
  switch i32 %26, label %41 [
    i32 4, label %27
    i32 7, label %33
  ], !dbg !786

27:                                               ; preds = %23
    #dbg_assign(i1 poison, !165, !DIExpression(), !765, ptr %9, !DIExpression(), !762)
    #dbg_value(i32 0, !152, !DIExpression(), !762)
    #dbg_value(i32 0, !153, !DIExpression(), !762)
    #dbg_value(i32 0, !154, !DIExpression(), !762)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #3, !dbg !787
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #3, !dbg !788
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #3, !dbg !789
  %28 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !790
    #dbg_value(!DIArgList(ptr addrspace(271) %28, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 28, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !762)
  %29 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %8, ptr noundef nonnull @.str, i32 noundef 4) #4, !dbg !791
  %30 = call ptr @strcpy(ptr noundef nonnull %9, ptr noundef nonnull @.str.2) #4, !dbg !792
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !793
    #dbg_value(!DIArgList(ptr addrspace(271) %31, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !762)
    #dbg_value(ptr addrspace(271) %31, !166, !DIExpression(), !762)
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !794
  call void @Flash_FindLabel(ptr noundef %32, ptr noundef null, ptr noundef nonnull %8, ptr noundef nonnull %7) #4, !dbg !795
  call void @Flash_ClipGotoLabel(ptr noundef %32, ptr noundef nonnull %7, ptr noundef nonnull %9) #4, !dbg !796
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #3, !dbg !797
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #3, !dbg !797
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #3, !dbg !797
  br label %33, !dbg !798

33:                                               ; preds = %23, %27
    #dbg_assign(i1 poison, !165, !DIExpression(), !760, ptr %6, !DIExpression(), !757)
    #dbg_value(i32 0, !152, !DIExpression(), !757)
    #dbg_value(i32 1, !153, !DIExpression(), !757)
    #dbg_value(i32 0, !154, !DIExpression(), !757)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !799
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !800
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #3, !dbg !801
  %34 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !802
    #dbg_value(!DIArgList(ptr addrspace(271) %34, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 28, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !757)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 232, !dbg !803
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !803
  %37 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %36) #4, !dbg !804
  %38 = call ptr @strcpy(ptr noundef nonnull %6, ptr noundef nonnull @.str.4) #4, !dbg !805
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 28, !dbg !806
    #dbg_value(!DIArgList(ptr addrspace(271) %39, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !757)
    #dbg_value(ptr addrspace(271) %39, !166, !DIExpression(), !757)
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !807
  call void @Flash_FindLabel(ptr noundef %40, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !808
  call void @Flash_ClipGotoLabel(ptr noundef %40, ptr noundef nonnull %4, ptr noundef nonnull %6) #4, !dbg !809
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #3, !dbg !810
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !810
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !810
  br label %47, !dbg !811

41:                                               ; preds = %23
    #dbg_assign(i1 poison, !165, !DIExpression(), !755, ptr %3, !DIExpression(), !749)
    #dbg_value(i32 0, !152, !DIExpression(), !749)
    #dbg_value(i32 0, !153, !DIExpression(), !749)
    #dbg_value(i32 0, !154, !DIExpression(), !749)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !812
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !813
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !814
  %42 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !815
    #dbg_value(!DIArgList(ptr addrspace(271) %42, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 28, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !749)
  %43 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str, i32 noundef %26) #4, !dbg !816
  %44 = call ptr @strcpy(ptr noundef nonnull %3, ptr noundef nonnull @.str.2) #4, !dbg !817
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 28, !dbg !818
    #dbg_value(!DIArgList(ptr addrspace(271) %45, i32 0), !166, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !749)
    #dbg_value(ptr addrspace(271) %45, !166, !DIExpression(), !749)
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !819
  call void @Flash_FindLabel(ptr noundef %46, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #4, !dbg !820
  call void @Flash_ClipGotoLabel(ptr noundef %46, ptr noundef nonnull %1, ptr noundef nonnull %3) #4, !dbg !821
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !822
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !822
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !822
  br label %47, !dbg !823

47:                                               ; preds = %33, %41, %18, %0
  %48 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !824
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 200, !dbg !826
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !826
  %51 = and i32 %50, 16, !dbg !827
  %52 = icmp eq i32 %51, 0, !dbg !828
  br i1 %52, label %68, label %53, !dbg !829

53:                                               ; preds = %47
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 264, !dbg !830
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !832
  %56 = fadd float %55, 0x3FD2AAAAA0000000, !dbg !833
  store float %56, ptr addrspace(271) %54, align 4, !dbg !834
  %57 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !835
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 264, !dbg !837
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !837
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 268, !dbg !838
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !838
  %62 = fcmp ult float %59, %61, !dbg !839
  br i1 %62, label %68, label %63, !dbg !840

63:                                               ; preds = %53
  store float %61, ptr addrspace(271) %58, align 4, !dbg !841
  %64 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !843
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 200, !dbg !844
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !845
  %67 = and i32 %66, -17, !dbg !846
  store i32 %67, ptr addrspace(271) %65, align 4, !dbg !847
  br label %68, !dbg !848

68:                                               ; preds = %53, %63, %47
  ret void, !dbg !849
}

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !851 dso_local void @MsgWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_Input(ptr readnone captures(none) %0) local_unnamed_addr #0 !dbg !852 {
    #dbg_value(ptr poison, !856, !DIExpression(), !857)
  %2 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !858
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !860
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !860
  %5 = and i32 %4, 2, !dbg !861
  %6 = icmp eq i32 %5, 0, !dbg !862
  br i1 %6, label %61, label %7, !dbg !863

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !864
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !864
  %10 = and i32 %9, 4, !dbg !866
  %11 = icmp eq i32 %10, 0, !dbg !867
  br i1 %11, label %12, label %15, !dbg !868

12:                                               ; preds = %7
  %13 = or disjoint i32 %9, 4, !dbg !869
  store i32 %13, ptr addrspace(271) %8, align 4, !dbg !871
  %14 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !872
  br label %15, !dbg !874

15:                                               ; preds = %12, %7
  %16 = phi ptr addrspace(271) [ %14, %12 ], [ %2, %7 ], !dbg !872
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 212, !dbg !875
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !875
  %19 = icmp eq i32 %18, 0, !dbg !876
  br i1 %19, label %20, label %61, !dbg !877

20:                                               ; preds = %15
  %21 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !878
  %22 = and i32 %21, 512, !dbg !880
  %23 = icmp eq i32 %22, 0, !dbg !881
  br i1 %23, label %46, label %24, !dbg !882

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 200, !dbg !883
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !883
  %27 = and i32 %26, 16, !dbg !886
  %28 = icmp eq i32 %27, 0, !dbg !887
  br i1 %28, label %38, label %29, !dbg !888

29:                                               ; preds = %24
  tail call void @Voice_StopWithLip() #4, !dbg !889
  %30 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !891
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 268, !dbg !892
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !893
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 264, !dbg !894
  store float %32, ptr addrspace(271) %33, align 4, !dbg !895
  %34 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !896
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 200, !dbg !897
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !898
  %37 = and i32 %36, -17, !dbg !899
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !900
  br label %59, !dbg !901

38:                                               ; preds = %24
  %39 = or i32 %26, 1, !dbg !902
  store i32 %39, ptr addrspace(271) %25, align 4, !dbg !904
  %40 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !905
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 200, !dbg !906
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !907
  %43 = or i32 %42, 2, !dbg !908
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !909
  %44 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !910
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 208, !dbg !911
  store i32 15, ptr addrspace(271) %45, align 4, !dbg !912
  br label %59

46:                                               ; preds = %20
  %47 = and i32 %21, 4096, !dbg !913
  %48 = icmp eq i32 %47, 0, !dbg !915
  br i1 %48, label %61, label %49, !dbg !916

49:                                               ; preds = %46
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 200, !dbg !917
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !919
  %52 = or i32 %51, 1, !dbg !920
  store i32 %52, ptr addrspace(271) %50, align 4, !dbg !921
  %53 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !922
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 200, !dbg !923
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !924
  %56 = or i32 %55, 2, !dbg !925
  store i32 %56, ptr addrspace(271) %54, align 4, !dbg !926
  %57 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !927
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 208, !dbg !928
  store i32 15, ptr addrspace(271) %58, align 4, !dbg !929
  br label %59, !dbg !930

59:                                               ; preds = %29, %38, %49
  %60 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !931
  br label %61, !dbg !932

61:                                               ; preds = %59, %46, %15, %1
  ret void, !dbg !932
}

; Function Attrs: noimplicitfloat
declare !dbg !933 dso_local void @Voice_StopWithLip() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !934 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistOutro_UpdateStep() local_unnamed_addr #0 !dbg !937 {
  %1 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !940
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 224, !dbg !942
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !942
  %4 = icmp eq i32 %3, 0, !dbg !943
  br i1 %4, label %804, label %5, !dbg !944

5:                                                ; preds = %0
  switch i32 %3, label %804 [
    i32 1, label %6
    i32 2, label %21
    i32 51, label %27
    i32 101, label %32
    i32 103, label %50
    i32 109, label %50
    i32 115, label %50
    i32 117, label %50
    i32 119, label %50
    i32 107, label %68
    i32 111, label %68
    i32 113, label %68
    i32 121, label %68
    i32 123, label %68
    i32 102, label %86
    i32 104, label %86
    i32 108, label %86
    i32 110, label %86
    i32 112, label %86
    i32 114, label %86
    i32 116, label %86
    i32 118, label %86
    i32 120, label %86
    i32 122, label %86
    i32 124, label %86
    i32 105, label %104
    i32 151, label %109
    i32 153, label %127
    i32 155, label %127
    i32 159, label %127
    i32 163, label %127
    i32 161, label %145
    i32 167, label %145
    i32 169, label %145
    i32 152, label %163
    i32 154, label %163
    i32 156, label %163
    i32 160, label %163
    i32 162, label %163
    i32 164, label %163
    i32 168, label %163
    i32 170, label %163
    i32 165, label %181
    i32 157, label %186
    i32 201, label %191
    i32 207, label %209
    i32 213, label %209
    i32 221, label %209
    i32 205, label %227
    i32 209, label %227
    i32 211, label %227
    i32 215, label %227
    i32 217, label %227
    i32 202, label %245
    i32 206, label %245
    i32 208, label %245
    i32 210, label %245
    i32 212, label %245
    i32 214, label %245
    i32 216, label %245
    i32 218, label %245
    i32 222, label %245
    i32 203, label %263
    i32 219, label %268
    i32 223, label %273
    i32 251, label %276
    i32 253, label %294
    i32 255, label %294
    i32 261, label %294
    i32 275, label %294
    i32 259, label %312
    i32 263, label %312
    i32 265, label %312
    i32 267, label %312
    i32 269, label %312
    i32 271, label %312
    i32 252, label %330
    i32 254, label %330
    i32 256, label %330
    i32 260, label %330
    i32 262, label %330
    i32 264, label %330
    i32 266, label %330
    i32 268, label %330
    i32 270, label %330
    i32 272, label %330
    i32 276, label %330
    i32 257, label %348
    i32 273, label %353
    i32 277, label %358
    i32 301, label %361
    i32 305, label %379
    i32 307, label %379
    i32 311, label %379
    i32 313, label %379
    i32 315, label %379
    i32 319, label %379
    i32 303, label %397
    i32 309, label %397
    i32 317, label %397
    i32 302, label %415
    i32 304, label %415
    i32 306, label %415
    i32 308, label %415
    i32 310, label %415
    i32 312, label %415
    i32 314, label %415
    i32 316, label %415
    i32 318, label %415
    i32 320, label %415
    i32 351, label %433
    i32 357, label %451
    i32 373, label %451
    i32 355, label %469
    i32 359, label %481
    i32 361, label %481
    i32 363, label %481
    i32 365, label %481
    i32 367, label %481
    i32 369, label %481
    i32 352, label %499
    i32 356, label %499
    i32 358, label %499
    i32 360, label %499
    i32 362, label %499
    i32 364, label %499
    i32 366, label %499
    i32 368, label %499
    i32 370, label %499
    i32 374, label %499
    i32 353, label %517
    i32 371, label %522
    i32 375, label %527
    i32 401, label %530
    i32 403, label %548
    i32 405, label %548
    i32 409, label %566
    i32 411, label %566
    i32 413, label %566
    i32 415, label %566
    i32 417, label %566
    i32 419, label %566
    i32 421, label %566
    i32 402, label %584
    i32 404, label %584
    i32 406, label %584
    i32 410, label %584
    i32 412, label %584
    i32 414, label %584
    i32 416, label %584
    i32 418, label %584
    i32 420, label %584
    i32 422, label %584
    i32 407, label %602
    i32 451, label %607
    i32 455, label %625
    i32 461, label %625
    i32 457, label %643
    i32 459, label %643
    i32 463, label %643
    i32 452, label %661
    i32 456, label %661
    i32 458, label %661
    i32 460, label %661
    i32 462, label %661
    i32 464, label %661
    i32 453, label %679
    i32 106, label %684
    i32 158, label %684
    i32 166, label %684
    i32 204, label %684
    i32 220, label %684
    i32 258, label %684
    i32 274, label %684
    i32 354, label %684
    i32 372, label %684
    i32 408, label %684
    i32 454, label %684
    i32 125, label %691
    i32 321, label %691
    i32 465, label %691
    i32 171, label %692
    i32 423, label %692
    i32 501, label %695
    i32 502, label %716
    i32 503, label %729
    i32 504, label %762
    i32 505, label %792
    i32 551, label %793
  ], !dbg !945

6:                                                ; preds = %5
  %7 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !946
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !948
    #dbg_value(ptr addrspace(271) %8, !939, !DIExpression(), !949)
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !950
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !951
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !951
  %12 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %8, i32 %11, !dbg !952
    #dbg_value(ptr addrspace(271) %12, !939, !DIExpression(), !949)
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !953
  %14 = or i32 %13, 16, !dbg !954
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !955
  %15 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !956
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 224, !dbg !957
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !958
  %18 = add nsw i32 %17, 1, !dbg !959
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !960
  %19 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !961
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 228, !dbg !962
  store i32 -1, ptr addrspace(271) %20, align 4, !dbg !963
  br label %804, !dbg !964

21:                                               ; preds = %5
  %22 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !965
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 52, !dbg !966
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !966
  %25 = mul nsw i32 %24, 50, !dbg !967
  %26 = add nsw i32 %25, 101, !dbg !968
  store i32 %26, ptr addrspace(271) %2, align 4, !dbg !969
  br label %804, !dbg !970

27:                                               ; preds = %5
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !971
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !972
  tail call void @Flash_StepFrames(ptr noundef %29, i32 noundef 1) #4, !dbg !973
  tail call void @MsgWin_Close() #4, !dbg !974
  %30 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !975
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 224, !dbg !976
  store i32 501, ptr addrspace(271) %31, align 4, !dbg !977
  br label %804, !dbg !978

32:                                               ; preds = %5
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !979
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !980
  %34 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !981
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 220, !dbg !982
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !983
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 228, !dbg !984
  store i32 %36, ptr addrspace(271) %37, align 4, !dbg !985
  %38 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !986
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20, !dbg !987
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !987
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !986
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 216, !dbg !988
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !988
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 228, !dbg !989
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !989
  tail call void @Voice_PlayWithSubtitle(ptr noundef %41, i32 noundef %43, i32 noundef %45) #4, !dbg !990
  %46 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !991
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 224, !dbg !992
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !993
  %49 = add nsw i32 %48, 1, !dbg !994
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !995
  br label %804, !dbg !996

50:                                               ; preds = %5, %5, %5, %5, %5
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !997
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !998
  %52 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !999
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 228, !dbg !1000
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1001
  %55 = add nsw i32 %54, 1, !dbg !1002
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !1003
  %56 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1004
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !1005
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !1005
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1004
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 216, !dbg !1006
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1006
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 228, !dbg !1007
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1007
  tail call void @Voice_PlayWithSubtitle(ptr noundef %59, i32 noundef %61, i32 noundef %63) #4, !dbg !1008
  %64 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1009
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 224, !dbg !1010
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1011
  %67 = add nsw i32 %66, 1, !dbg !1012
  store i32 %67, ptr addrspace(271) %65, align 4, !dbg !1013
  br label %804, !dbg !1014

68:                                               ; preds = %5, %5, %5, %5, %5
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1015
  store i32 1, ptr addrspace(271) %69, align 4, !dbg !1016
  %70 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1017
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 228, !dbg !1018
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1019
  %73 = add nsw i32 %72, 1, !dbg !1020
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !1021
  %74 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1022
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 20, !dbg !1023
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1023
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1022
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 216, !dbg !1024
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1024
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 228, !dbg !1025
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1025
  tail call void @Voice_PlayWithSubtitle(ptr noundef %77, i32 noundef %79, i32 noundef %81) #4, !dbg !1026
  %82 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1027
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 224, !dbg !1028
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1029
  %85 = add nsw i32 %84, 1, !dbg !1030
  store i32 %85, ptr addrspace(271) %83, align 4, !dbg !1031
  br label %804, !dbg !1032

86:                                               ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %87 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1033
  %88 = icmp eq i32 %87, 5, !dbg !1035
  br i1 %88, label %89, label %94, !dbg !1036

89:                                               ; preds = %86
  %90 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1037
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 224, !dbg !1039
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1040
  %93 = add nsw i32 %92, 1, !dbg !1041
  store i32 %93, ptr addrspace(271) %91, align 4, !dbg !1042
  br label %804, !dbg !1043

94:                                               ; preds = %86
  %95 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1044
  %96 = and i32 %95, 512, !dbg !1046
  %97 = icmp eq i32 %96, 0, !dbg !1047
  br i1 %97, label %804, label %98, !dbg !1048

98:                                               ; preds = %94
  %99 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1049
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 224, !dbg !1051
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1052
  %102 = add nsw i32 %101, 1, !dbg !1053
  store i32 %102, ptr addrspace(271) %100, align 4, !dbg !1054
  %103 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1055
  br label %804, !dbg !1056

104:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1057
  %105 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1058
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 224, !dbg !1059
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1060
  %108 = add nsw i32 %107, 1, !dbg !1061
  store i32 %108, ptr addrspace(271) %106, align 4, !dbg !1062
  br label %804, !dbg !1063

109:                                              ; preds = %5
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1064
  store i32 0, ptr addrspace(271) %110, align 4, !dbg !1065
  %111 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1066
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 220, !dbg !1067
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1068
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 228, !dbg !1069
  store i32 %113, ptr addrspace(271) %114, align 4, !dbg !1070
  %115 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1071
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 20, !dbg !1072
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !1072
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !1071
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 216, !dbg !1073
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1073
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 228, !dbg !1074
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1074
  tail call void @Voice_PlayWithSubtitle(ptr noundef %118, i32 noundef %120, i32 noundef %122) #4, !dbg !1075
  %123 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1076
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 224, !dbg !1077
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1078
  %126 = add nsw i32 %125, 1, !dbg !1079
  store i32 %126, ptr addrspace(271) %124, align 4, !dbg !1080
  br label %804, !dbg !1081

127:                                              ; preds = %5, %5, %5, %5
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1082
  store i32 0, ptr addrspace(271) %128, align 4, !dbg !1083
  %129 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1084
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 228, !dbg !1085
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1086
  %132 = add nsw i32 %131, 1, !dbg !1087
  store i32 %132, ptr addrspace(271) %130, align 4, !dbg !1088
  %133 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1089
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 20, !dbg !1090
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !1090
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !1089
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 216, !dbg !1091
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !1091
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 228, !dbg !1092
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1092
  tail call void @Voice_PlayWithSubtitle(ptr noundef %136, i32 noundef %138, i32 noundef %140) #4, !dbg !1093
  %141 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1094
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 224, !dbg !1095
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1096
  %144 = add nsw i32 %143, 1, !dbg !1097
  store i32 %144, ptr addrspace(271) %142, align 4, !dbg !1098
  br label %804, !dbg !1099

145:                                              ; preds = %5, %5, %5
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1100
  store i32 1, ptr addrspace(271) %146, align 4, !dbg !1101
  %147 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1102
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 228, !dbg !1103
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1104
  %150 = add nsw i32 %149, 1, !dbg !1105
  store i32 %150, ptr addrspace(271) %148, align 4, !dbg !1106
  %151 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1107
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 20, !dbg !1108
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !1108
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !1107
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 216, !dbg !1109
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1109
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 228, !dbg !1110
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !1110
  tail call void @Voice_PlayWithSubtitle(ptr noundef %154, i32 noundef %156, i32 noundef %158) #4, !dbg !1111
  %159 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1112
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 224, !dbg !1113
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1114
  %162 = add nsw i32 %161, 1, !dbg !1115
  store i32 %162, ptr addrspace(271) %160, align 4, !dbg !1116
  br label %804, !dbg !1117

163:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5
  %164 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1118
  %165 = icmp eq i32 %164, 5, !dbg !1120
  br i1 %165, label %166, label %171, !dbg !1121

166:                                              ; preds = %163
  %167 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1122
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 224, !dbg !1124
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1125
  %170 = add nsw i32 %169, 1, !dbg !1126
  store i32 %170, ptr addrspace(271) %168, align 4, !dbg !1127
  br label %804, !dbg !1128

171:                                              ; preds = %163
  %172 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1129
  %173 = and i32 %172, 512, !dbg !1131
  %174 = icmp eq i32 %173, 0, !dbg !1132
  br i1 %174, label %804, label %175, !dbg !1133

175:                                              ; preds = %171
  %176 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1134
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 224, !dbg !1136
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !1137
  %179 = add nsw i32 %178, 1, !dbg !1138
  store i32 %179, ptr addrspace(271) %177, align 4, !dbg !1139
  %180 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1140
  br label %804, !dbg !1141

181:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1142
  %182 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1143
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 224, !dbg !1144
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !1145
  %185 = add nsw i32 %184, 1, !dbg !1146
  store i32 %185, ptr addrspace(271) %183, align 4, !dbg !1147
  br label %804, !dbg !1148

186:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1149
  %187 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1150
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 224, !dbg !1151
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !1152
  %190 = add nsw i32 %189, 1, !dbg !1153
  store i32 %190, ptr addrspace(271) %188, align 4, !dbg !1154
  br label %804, !dbg !1155

191:                                              ; preds = %5
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1156
  store i32 0, ptr addrspace(271) %192, align 4, !dbg !1157
  %193 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1158
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 220, !dbg !1159
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1160
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 228, !dbg !1161
  store i32 %195, ptr addrspace(271) %196, align 4, !dbg !1162
  %197 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1163
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 20, !dbg !1164
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !1164
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !1163
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 216, !dbg !1165
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1165
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 228, !dbg !1166
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !1166
  tail call void @Voice_PlayWithSubtitle(ptr noundef %200, i32 noundef %202, i32 noundef %204) #4, !dbg !1167
  %205 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1168
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 224, !dbg !1169
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !1170
  %208 = add nsw i32 %207, 1, !dbg !1171
  store i32 %208, ptr addrspace(271) %206, align 4, !dbg !1172
  br label %804, !dbg !1173

209:                                              ; preds = %5, %5, %5
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1174
  store i32 0, ptr addrspace(271) %210, align 4, !dbg !1175
  %211 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1176
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 228, !dbg !1177
  %213 = load i32, ptr addrspace(271) %212, align 4, !dbg !1178
  %214 = add nsw i32 %213, 1, !dbg !1179
  store i32 %214, ptr addrspace(271) %212, align 4, !dbg !1180
  %215 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1181
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 20, !dbg !1182
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !1182
  %218 = addrspacecast ptr addrspace(271) %217 to ptr, !dbg !1181
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 216, !dbg !1183
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1183
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 228, !dbg !1184
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !1184
  tail call void @Voice_PlayWithSubtitle(ptr noundef %218, i32 noundef %220, i32 noundef %222) #4, !dbg !1185
  %223 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1186
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 224, !dbg !1187
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !1188
  %226 = add nsw i32 %225, 1, !dbg !1189
  store i32 %226, ptr addrspace(271) %224, align 4, !dbg !1190
  br label %804, !dbg !1191

227:                                              ; preds = %5, %5, %5, %5, %5
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1192
  store i32 1, ptr addrspace(271) %228, align 4, !dbg !1193
  %229 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1194
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 228, !dbg !1195
  %231 = load i32, ptr addrspace(271) %230, align 4, !dbg !1196
  %232 = add nsw i32 %231, 1, !dbg !1197
  store i32 %232, ptr addrspace(271) %230, align 4, !dbg !1198
  %233 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1199
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 20, !dbg !1200
  %235 = load ptr addrspace(271), ptr addrspace(271) %234, align 4, !dbg !1200
  %236 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !1199
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 216, !dbg !1201
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !1201
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 228, !dbg !1202
  %240 = load i32, ptr addrspace(271) %239, align 4, !dbg !1202
  tail call void @Voice_PlayWithSubtitle(ptr noundef %236, i32 noundef %238, i32 noundef %240) #4, !dbg !1203
  %241 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1204
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 224, !dbg !1205
  %243 = load i32, ptr addrspace(271) %242, align 4, !dbg !1206
  %244 = add nsw i32 %243, 1, !dbg !1207
  store i32 %244, ptr addrspace(271) %242, align 4, !dbg !1208
  br label %804, !dbg !1209

245:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5
  %246 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1210
  %247 = icmp eq i32 %246, 5, !dbg !1212
  br i1 %247, label %248, label %253, !dbg !1213

248:                                              ; preds = %245
  %249 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1214
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 224, !dbg !1216
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !1217
  %252 = add nsw i32 %251, 1, !dbg !1218
  store i32 %252, ptr addrspace(271) %250, align 4, !dbg !1219
  br label %804, !dbg !1220

253:                                              ; preds = %245
  %254 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1221
  %255 = and i32 %254, 512, !dbg !1223
  %256 = icmp eq i32 %255, 0, !dbg !1224
  br i1 %256, label %804, label %257, !dbg !1225

257:                                              ; preds = %253
  %258 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1226
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 224, !dbg !1228
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !1229
  %261 = add nsw i32 %260, 1, !dbg !1230
  store i32 %261, ptr addrspace(271) %259, align 4, !dbg !1231
  %262 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1232
  br label %804, !dbg !1233

263:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1234
  %264 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1235
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 224, !dbg !1236
  %266 = load i32, ptr addrspace(271) %265, align 4, !dbg !1237
  %267 = add nsw i32 %266, 1, !dbg !1238
  store i32 %267, ptr addrspace(271) %265, align 4, !dbg !1239
  br label %804, !dbg !1240

268:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 1) #5, !dbg !1241
  %269 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1242
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 224, !dbg !1243
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !1244
  %272 = add nsw i32 %271, 1, !dbg !1245
  store i32 %272, ptr addrspace(271) %270, align 4, !dbg !1246
  br label %804, !dbg !1247

273:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1248
  %274 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1249
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 224, !dbg !1250
  store i32 51, ptr addrspace(271) %275, align 4, !dbg !1251
  br label %804, !dbg !1252

276:                                              ; preds = %5
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1253
  store i32 0, ptr addrspace(271) %277, align 4, !dbg !1254
  %278 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1255
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 220, !dbg !1256
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1257
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 228, !dbg !1258
  store i32 %280, ptr addrspace(271) %281, align 4, !dbg !1259
  %282 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1260
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 20, !dbg !1261
  %284 = load ptr addrspace(271), ptr addrspace(271) %283, align 4, !dbg !1261
  %285 = addrspacecast ptr addrspace(271) %284 to ptr, !dbg !1260
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 216, !dbg !1262
  %287 = load i32, ptr addrspace(271) %286, align 4, !dbg !1262
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 228, !dbg !1263
  %289 = load i32, ptr addrspace(271) %288, align 4, !dbg !1263
  tail call void @Voice_PlayWithSubtitle(ptr noundef %285, i32 noundef %287, i32 noundef %289) #4, !dbg !1264
  %290 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1265
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 224, !dbg !1266
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !1267
  %293 = add nsw i32 %292, 1, !dbg !1268
  store i32 %293, ptr addrspace(271) %291, align 4, !dbg !1269
  br label %804, !dbg !1270

294:                                              ; preds = %5, %5, %5, %5
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1271
  store i32 0, ptr addrspace(271) %295, align 4, !dbg !1272
  %296 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1273
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 228, !dbg !1274
  %298 = load i32, ptr addrspace(271) %297, align 4, !dbg !1275
  %299 = add nsw i32 %298, 1, !dbg !1276
  store i32 %299, ptr addrspace(271) %297, align 4, !dbg !1277
  %300 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1278
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 20, !dbg !1279
  %302 = load ptr addrspace(271), ptr addrspace(271) %301, align 4, !dbg !1279
  %303 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !1278
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 216, !dbg !1280
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !1280
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 228, !dbg !1281
  %307 = load i32, ptr addrspace(271) %306, align 4, !dbg !1281
  tail call void @Voice_PlayWithSubtitle(ptr noundef %303, i32 noundef %305, i32 noundef %307) #4, !dbg !1282
  %308 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1283
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 224, !dbg !1284
  %310 = load i32, ptr addrspace(271) %309, align 4, !dbg !1285
  %311 = add nsw i32 %310, 1, !dbg !1286
  store i32 %311, ptr addrspace(271) %309, align 4, !dbg !1287
  br label %804, !dbg !1288

312:                                              ; preds = %5, %5, %5, %5, %5, %5
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1289
  store i32 1, ptr addrspace(271) %313, align 4, !dbg !1290
  %314 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1291
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 228, !dbg !1292
  %316 = load i32, ptr addrspace(271) %315, align 4, !dbg !1293
  %317 = add nsw i32 %316, 1, !dbg !1294
  store i32 %317, ptr addrspace(271) %315, align 4, !dbg !1295
  %318 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1296
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 20, !dbg !1297
  %320 = load ptr addrspace(271), ptr addrspace(271) %319, align 4, !dbg !1297
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !1296
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 216, !dbg !1298
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !1298
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 228, !dbg !1299
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !1299
  tail call void @Voice_PlayWithSubtitle(ptr noundef %321, i32 noundef %323, i32 noundef %325) #4, !dbg !1300
  %326 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1301
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 224, !dbg !1302
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !1303
  %329 = add nsw i32 %328, 1, !dbg !1304
  store i32 %329, ptr addrspace(271) %327, align 4, !dbg !1305
  br label %804, !dbg !1306

330:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %331 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1307
  %332 = icmp eq i32 %331, 5, !dbg !1309
  br i1 %332, label %333, label %338, !dbg !1310

333:                                              ; preds = %330
  %334 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1311
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %334, i32 224, !dbg !1313
  %336 = load i32, ptr addrspace(271) %335, align 4, !dbg !1314
  %337 = add nsw i32 %336, 1, !dbg !1315
  store i32 %337, ptr addrspace(271) %335, align 4, !dbg !1316
  br label %804, !dbg !1317

338:                                              ; preds = %330
  %339 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1318
  %340 = and i32 %339, 512, !dbg !1320
  %341 = icmp eq i32 %340, 0, !dbg !1321
  br i1 %341, label %804, label %342, !dbg !1322

342:                                              ; preds = %338
  %343 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1323
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 224, !dbg !1325
  %345 = load i32, ptr addrspace(271) %344, align 4, !dbg !1326
  %346 = add nsw i32 %345, 1, !dbg !1327
  store i32 %346, ptr addrspace(271) %344, align 4, !dbg !1328
  %347 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1329
  br label %804, !dbg !1330

348:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1331
  %349 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1332
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 224, !dbg !1333
  %351 = load i32, ptr addrspace(271) %350, align 4, !dbg !1334
  %352 = add nsw i32 %351, 1, !dbg !1335
  store i32 %352, ptr addrspace(271) %350, align 4, !dbg !1336
  br label %804, !dbg !1337

353:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 1) #5, !dbg !1338
  %354 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1339
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 224, !dbg !1340
  %356 = load i32, ptr addrspace(271) %355, align 4, !dbg !1341
  %357 = add nsw i32 %356, 1, !dbg !1342
  store i32 %357, ptr addrspace(271) %355, align 4, !dbg !1343
  br label %804, !dbg !1344

358:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1345
  %359 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1346
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 224, !dbg !1347
  store i32 51, ptr addrspace(271) %360, align 4, !dbg !1348
  br label %804, !dbg !1349

361:                                              ; preds = %5
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1350
  store i32 0, ptr addrspace(271) %362, align 4, !dbg !1351
  %363 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1352
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 220, !dbg !1353
  %365 = load i32, ptr addrspace(271) %364, align 4, !dbg !1354
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 228, !dbg !1355
  store i32 %365, ptr addrspace(271) %366, align 4, !dbg !1356
  %367 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1357
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 20, !dbg !1358
  %369 = load ptr addrspace(271), ptr addrspace(271) %368, align 4, !dbg !1358
  %370 = addrspacecast ptr addrspace(271) %369 to ptr, !dbg !1357
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 216, !dbg !1359
  %372 = load i32, ptr addrspace(271) %371, align 4, !dbg !1359
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 228, !dbg !1360
  %374 = load i32, ptr addrspace(271) %373, align 4, !dbg !1360
  tail call void @Voice_PlayWithSubtitle(ptr noundef %370, i32 noundef %372, i32 noundef %374) #4, !dbg !1361
  %375 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1362
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %375, i32 224, !dbg !1363
  %377 = load i32, ptr addrspace(271) %376, align 4, !dbg !1364
  %378 = add nsw i32 %377, 1, !dbg !1365
  store i32 %378, ptr addrspace(271) %376, align 4, !dbg !1366
  br label %804, !dbg !1367

379:                                              ; preds = %5, %5, %5, %5, %5, %5
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1368
  store i32 0, ptr addrspace(271) %380, align 4, !dbg !1369
  %381 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1370
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 228, !dbg !1371
  %383 = load i32, ptr addrspace(271) %382, align 4, !dbg !1372
  %384 = add nsw i32 %383, 1, !dbg !1373
  store i32 %384, ptr addrspace(271) %382, align 4, !dbg !1374
  %385 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1375
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 20, !dbg !1376
  %387 = load ptr addrspace(271), ptr addrspace(271) %386, align 4, !dbg !1376
  %388 = addrspacecast ptr addrspace(271) %387 to ptr, !dbg !1375
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 216, !dbg !1377
  %390 = load i32, ptr addrspace(271) %389, align 4, !dbg !1377
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 228, !dbg !1378
  %392 = load i32, ptr addrspace(271) %391, align 4, !dbg !1378
  tail call void @Voice_PlayWithSubtitle(ptr noundef %388, i32 noundef %390, i32 noundef %392) #4, !dbg !1379
  %393 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1380
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 224, !dbg !1381
  %395 = load i32, ptr addrspace(271) %394, align 4, !dbg !1382
  %396 = add nsw i32 %395, 1, !dbg !1383
  store i32 %396, ptr addrspace(271) %394, align 4, !dbg !1384
  br label %804, !dbg !1385

397:                                              ; preds = %5, %5, %5
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1386
  store i32 1, ptr addrspace(271) %398, align 4, !dbg !1387
  %399 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1388
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 228, !dbg !1389
  %401 = load i32, ptr addrspace(271) %400, align 4, !dbg !1390
  %402 = add nsw i32 %401, 1, !dbg !1391
  store i32 %402, ptr addrspace(271) %400, align 4, !dbg !1392
  %403 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1393
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 20, !dbg !1394
  %405 = load ptr addrspace(271), ptr addrspace(271) %404, align 4, !dbg !1394
  %406 = addrspacecast ptr addrspace(271) %405 to ptr, !dbg !1393
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 216, !dbg !1395
  %408 = load i32, ptr addrspace(271) %407, align 4, !dbg !1395
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 228, !dbg !1396
  %410 = load i32, ptr addrspace(271) %409, align 4, !dbg !1396
  tail call void @Voice_PlayWithSubtitle(ptr noundef %406, i32 noundef %408, i32 noundef %410) #4, !dbg !1397
  %411 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1398
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %411, i32 224, !dbg !1399
  %413 = load i32, ptr addrspace(271) %412, align 4, !dbg !1400
  %414 = add nsw i32 %413, 1, !dbg !1401
  store i32 %414, ptr addrspace(271) %412, align 4, !dbg !1402
  br label %804, !dbg !1403

415:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %416 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1404
  %417 = icmp eq i32 %416, 5, !dbg !1406
  br i1 %417, label %418, label %423, !dbg !1407

418:                                              ; preds = %415
  %419 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1408
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 224, !dbg !1410
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !1411
  %422 = add nsw i32 %421, 1, !dbg !1412
  store i32 %422, ptr addrspace(271) %420, align 4, !dbg !1413
  br label %804, !dbg !1414

423:                                              ; preds = %415
  %424 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1415
  %425 = and i32 %424, 512, !dbg !1417
  %426 = icmp eq i32 %425, 0, !dbg !1418
  br i1 %426, label %804, label %427, !dbg !1419

427:                                              ; preds = %423
  %428 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1420
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 224, !dbg !1422
  %430 = load i32, ptr addrspace(271) %429, align 4, !dbg !1423
  %431 = add nsw i32 %430, 1, !dbg !1424
  store i32 %431, ptr addrspace(271) %429, align 4, !dbg !1425
  %432 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1426
  br label %804, !dbg !1427

433:                                              ; preds = %5
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1428
  store i32 0, ptr addrspace(271) %434, align 4, !dbg !1429
  %435 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1430
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 220, !dbg !1431
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !1432
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 228, !dbg !1433
  store i32 %437, ptr addrspace(271) %438, align 4, !dbg !1434
  %439 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1435
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 20, !dbg !1436
  %441 = load ptr addrspace(271), ptr addrspace(271) %440, align 4, !dbg !1436
  %442 = addrspacecast ptr addrspace(271) %441 to ptr, !dbg !1435
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 216, !dbg !1437
  %444 = load i32, ptr addrspace(271) %443, align 4, !dbg !1437
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 228, !dbg !1438
  %446 = load i32, ptr addrspace(271) %445, align 4, !dbg !1438
  tail call void @Voice_PlayWithSubtitle(ptr noundef %442, i32 noundef %444, i32 noundef %446) #4, !dbg !1439
  %447 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1440
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 224, !dbg !1441
  %449 = load i32, ptr addrspace(271) %448, align 4, !dbg !1442
  %450 = add nsw i32 %449, 1, !dbg !1443
  store i32 %450, ptr addrspace(271) %448, align 4, !dbg !1444
  br label %804, !dbg !1445

451:                                              ; preds = %5, %5
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1446
  store i32 0, ptr addrspace(271) %452, align 4, !dbg !1447
  %453 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1448
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 228, !dbg !1449
  %455 = load i32, ptr addrspace(271) %454, align 4, !dbg !1450
  %456 = add nsw i32 %455, 1, !dbg !1451
  store i32 %456, ptr addrspace(271) %454, align 4, !dbg !1452
  %457 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1453
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 20, !dbg !1454
  %459 = load ptr addrspace(271), ptr addrspace(271) %458, align 4, !dbg !1454
  %460 = addrspacecast ptr addrspace(271) %459 to ptr, !dbg !1453
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 216, !dbg !1455
  %462 = load i32, ptr addrspace(271) %461, align 4, !dbg !1455
  %463 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 228, !dbg !1456
  %464 = load i32, ptr addrspace(271) %463, align 4, !dbg !1456
  tail call void @Voice_PlayWithSubtitle(ptr noundef %460, i32 noundef %462, i32 noundef %464) #4, !dbg !1457
  %465 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1458
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 224, !dbg !1459
  %467 = load i32, ptr addrspace(271) %466, align 4, !dbg !1460
  %468 = add nsw i32 %467, 1, !dbg !1461
  store i32 %468, ptr addrspace(271) %466, align 4, !dbg !1462
  br label %804, !dbg !1463

469:                                              ; preds = %5
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 228, !dbg !1464
  %471 = load i32, ptr addrspace(271) %470, align 4, !dbg !1465
  %472 = add nsw i32 %471, 1, !dbg !1466
  store i32 %472, ptr addrspace(271) %470, align 4, !dbg !1467
  %473 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1468
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 224, !dbg !1469
  %475 = load i32, ptr addrspace(271) %474, align 4, !dbg !1470
  %476 = add nsw i32 %475, 1, !dbg !1471
  store i32 %476, ptr addrspace(271) %474, align 4, !dbg !1472
  %477 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1473
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %477, i32 224, !dbg !1474
  %479 = load i32, ptr addrspace(271) %478, align 4, !dbg !1475
  %480 = add nsw i32 %479, 1, !dbg !1476
  store i32 %480, ptr addrspace(271) %478, align 4, !dbg !1477
  br label %804, !dbg !1478

481:                                              ; preds = %5, %5, %5, %5, %5, %5
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1479
  store i32 1, ptr addrspace(271) %482, align 4, !dbg !1480
  %483 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1481
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %483, i32 228, !dbg !1482
  %485 = load i32, ptr addrspace(271) %484, align 4, !dbg !1483
  %486 = add nsw i32 %485, 1, !dbg !1484
  store i32 %486, ptr addrspace(271) %484, align 4, !dbg !1485
  %487 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1486
  %488 = getelementptr inbounds nuw i8, ptr addrspace(271) %487, i32 20, !dbg !1487
  %489 = load ptr addrspace(271), ptr addrspace(271) %488, align 4, !dbg !1487
  %490 = addrspacecast ptr addrspace(271) %489 to ptr, !dbg !1486
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %487, i32 216, !dbg !1488
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !1488
  %493 = getelementptr inbounds nuw i8, ptr addrspace(271) %487, i32 228, !dbg !1489
  %494 = load i32, ptr addrspace(271) %493, align 4, !dbg !1489
  tail call void @Voice_PlayWithSubtitle(ptr noundef %490, i32 noundef %492, i32 noundef %494) #4, !dbg !1490
  %495 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1491
  %496 = getelementptr inbounds nuw i8, ptr addrspace(271) %495, i32 224, !dbg !1492
  %497 = load i32, ptr addrspace(271) %496, align 4, !dbg !1493
  %498 = add nsw i32 %497, 1, !dbg !1494
  store i32 %498, ptr addrspace(271) %496, align 4, !dbg !1495
  br label %804, !dbg !1496

499:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %500 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1497
  %501 = icmp eq i32 %500, 5, !dbg !1499
  br i1 %501, label %502, label %507, !dbg !1500

502:                                              ; preds = %499
  %503 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1501
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %503, i32 224, !dbg !1503
  %505 = load i32, ptr addrspace(271) %504, align 4, !dbg !1504
  %506 = add nsw i32 %505, 1, !dbg !1505
  store i32 %506, ptr addrspace(271) %504, align 4, !dbg !1506
  br label %804, !dbg !1507

507:                                              ; preds = %499
  %508 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1508
  %509 = and i32 %508, 512, !dbg !1510
  %510 = icmp eq i32 %509, 0, !dbg !1511
  br i1 %510, label %804, label %511, !dbg !1512

511:                                              ; preds = %507
  %512 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1513
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %512, i32 224, !dbg !1515
  %514 = load i32, ptr addrspace(271) %513, align 4, !dbg !1516
  %515 = add nsw i32 %514, 1, !dbg !1517
  store i32 %515, ptr addrspace(271) %513, align 4, !dbg !1518
  %516 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1519
  br label %804, !dbg !1520

517:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1521
  %518 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1522
  %519 = getelementptr inbounds nuw i8, ptr addrspace(271) %518, i32 224, !dbg !1523
  %520 = load i32, ptr addrspace(271) %519, align 4, !dbg !1524
  %521 = add nsw i32 %520, 1, !dbg !1525
  store i32 %521, ptr addrspace(271) %519, align 4, !dbg !1526
  br label %804, !dbg !1527

522:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 1) #5, !dbg !1528
  %523 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1529
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 224, !dbg !1530
  %525 = load i32, ptr addrspace(271) %524, align 4, !dbg !1531
  %526 = add nsw i32 %525, 1, !dbg !1532
  store i32 %526, ptr addrspace(271) %524, align 4, !dbg !1533
  br label %804, !dbg !1534

527:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1535
  %528 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1536
  %529 = getelementptr inbounds nuw i8, ptr addrspace(271) %528, i32 224, !dbg !1537
  store i32 51, ptr addrspace(271) %529, align 4, !dbg !1538
  br label %804, !dbg !1539

530:                                              ; preds = %5
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1540
  store i32 0, ptr addrspace(271) %531, align 4, !dbg !1541
  %532 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1542
  %533 = getelementptr inbounds nuw i8, ptr addrspace(271) %532, i32 220, !dbg !1543
  %534 = load i32, ptr addrspace(271) %533, align 4, !dbg !1544
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %532, i32 228, !dbg !1545
  store i32 %534, ptr addrspace(271) %535, align 4, !dbg !1546
  %536 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1547
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 20, !dbg !1548
  %538 = load ptr addrspace(271), ptr addrspace(271) %537, align 4, !dbg !1548
  %539 = addrspacecast ptr addrspace(271) %538 to ptr, !dbg !1547
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 216, !dbg !1549
  %541 = load i32, ptr addrspace(271) %540, align 4, !dbg !1549
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 228, !dbg !1550
  %543 = load i32, ptr addrspace(271) %542, align 4, !dbg !1550
  tail call void @Voice_PlayWithSubtitle(ptr noundef %539, i32 noundef %541, i32 noundef %543) #4, !dbg !1551
  %544 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1552
  %545 = getelementptr inbounds nuw i8, ptr addrspace(271) %544, i32 224, !dbg !1553
  %546 = load i32, ptr addrspace(271) %545, align 4, !dbg !1554
  %547 = add nsw i32 %546, 1, !dbg !1555
  store i32 %547, ptr addrspace(271) %545, align 4, !dbg !1556
  br label %804, !dbg !1557

548:                                              ; preds = %5, %5
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1558
  store i32 0, ptr addrspace(271) %549, align 4, !dbg !1559
  %550 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1560
  %551 = getelementptr inbounds nuw i8, ptr addrspace(271) %550, i32 228, !dbg !1561
  %552 = load i32, ptr addrspace(271) %551, align 4, !dbg !1562
  %553 = add nsw i32 %552, 1, !dbg !1563
  store i32 %553, ptr addrspace(271) %551, align 4, !dbg !1564
  %554 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1565
  %555 = getelementptr inbounds nuw i8, ptr addrspace(271) %554, i32 20, !dbg !1566
  %556 = load ptr addrspace(271), ptr addrspace(271) %555, align 4, !dbg !1566
  %557 = addrspacecast ptr addrspace(271) %556 to ptr, !dbg !1565
  %558 = getelementptr inbounds nuw i8, ptr addrspace(271) %554, i32 216, !dbg !1567
  %559 = load i32, ptr addrspace(271) %558, align 4, !dbg !1567
  %560 = getelementptr inbounds nuw i8, ptr addrspace(271) %554, i32 228, !dbg !1568
  %561 = load i32, ptr addrspace(271) %560, align 4, !dbg !1568
  tail call void @Voice_PlayWithSubtitle(ptr noundef %557, i32 noundef %559, i32 noundef %561) #4, !dbg !1569
  %562 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1570
  %563 = getelementptr inbounds nuw i8, ptr addrspace(271) %562, i32 224, !dbg !1571
  %564 = load i32, ptr addrspace(271) %563, align 4, !dbg !1572
  %565 = add nsw i32 %564, 1, !dbg !1573
  store i32 %565, ptr addrspace(271) %563, align 4, !dbg !1574
  br label %804, !dbg !1575

566:                                              ; preds = %5, %5, %5, %5, %5, %5, %5
  %567 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1576
  store i32 1, ptr addrspace(271) %567, align 4, !dbg !1577
  %568 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1578
  %569 = getelementptr inbounds nuw i8, ptr addrspace(271) %568, i32 228, !dbg !1579
  %570 = load i32, ptr addrspace(271) %569, align 4, !dbg !1580
  %571 = add nsw i32 %570, 1, !dbg !1581
  store i32 %571, ptr addrspace(271) %569, align 4, !dbg !1582
  %572 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1583
  %573 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 20, !dbg !1584
  %574 = load ptr addrspace(271), ptr addrspace(271) %573, align 4, !dbg !1584
  %575 = addrspacecast ptr addrspace(271) %574 to ptr, !dbg !1583
  %576 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 216, !dbg !1585
  %577 = load i32, ptr addrspace(271) %576, align 4, !dbg !1585
  %578 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 228, !dbg !1586
  %579 = load i32, ptr addrspace(271) %578, align 4, !dbg !1586
  tail call void @Voice_PlayWithSubtitle(ptr noundef %575, i32 noundef %577, i32 noundef %579) #4, !dbg !1587
  %580 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1588
  %581 = getelementptr inbounds nuw i8, ptr addrspace(271) %580, i32 224, !dbg !1589
  %582 = load i32, ptr addrspace(271) %581, align 4, !dbg !1590
  %583 = add nsw i32 %582, 1, !dbg !1591
  store i32 %583, ptr addrspace(271) %581, align 4, !dbg !1592
  br label %804, !dbg !1593

584:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %585 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1594
  %586 = icmp eq i32 %585, 5, !dbg !1596
  br i1 %586, label %587, label %592, !dbg !1597

587:                                              ; preds = %584
  %588 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1598
  %589 = getelementptr inbounds nuw i8, ptr addrspace(271) %588, i32 224, !dbg !1600
  %590 = load i32, ptr addrspace(271) %589, align 4, !dbg !1601
  %591 = add nsw i32 %590, 1, !dbg !1602
  store i32 %591, ptr addrspace(271) %589, align 4, !dbg !1603
  br label %804, !dbg !1604

592:                                              ; preds = %584
  %593 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1605
  %594 = and i32 %593, 512, !dbg !1607
  %595 = icmp eq i32 %594, 0, !dbg !1608
  br i1 %595, label %804, label %596, !dbg !1609

596:                                              ; preds = %592
  %597 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1610
  %598 = getelementptr inbounds nuw i8, ptr addrspace(271) %597, i32 224, !dbg !1612
  %599 = load i32, ptr addrspace(271) %598, align 4, !dbg !1613
  %600 = add nsw i32 %599, 1, !dbg !1614
  store i32 %600, ptr addrspace(271) %598, align 4, !dbg !1615
  %601 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1616
  br label %804, !dbg !1617

602:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1618
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 0) #5, !dbg !1619
  %603 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1620
  %604 = getelementptr inbounds nuw i8, ptr addrspace(271) %603, i32 224, !dbg !1621
  %605 = load i32, ptr addrspace(271) %604, align 4, !dbg !1622
  %606 = add nsw i32 %605, 1, !dbg !1623
  store i32 %606, ptr addrspace(271) %604, align 4, !dbg !1624
  br label %804, !dbg !1625

607:                                              ; preds = %5
  %608 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1626
  store i32 1, ptr addrspace(271) %608, align 4, !dbg !1627
  %609 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1628
  %610 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 220, !dbg !1629
  %611 = load i32, ptr addrspace(271) %610, align 4, !dbg !1630
  %612 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 228, !dbg !1631
  store i32 %611, ptr addrspace(271) %612, align 4, !dbg !1632
  %613 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1633
  %614 = getelementptr inbounds nuw i8, ptr addrspace(271) %613, i32 20, !dbg !1634
  %615 = load ptr addrspace(271), ptr addrspace(271) %614, align 4, !dbg !1634
  %616 = addrspacecast ptr addrspace(271) %615 to ptr, !dbg !1633
  %617 = getelementptr inbounds nuw i8, ptr addrspace(271) %613, i32 216, !dbg !1635
  %618 = load i32, ptr addrspace(271) %617, align 4, !dbg !1635
  %619 = getelementptr inbounds nuw i8, ptr addrspace(271) %613, i32 228, !dbg !1636
  %620 = load i32, ptr addrspace(271) %619, align 4, !dbg !1636
  tail call void @Voice_PlayWithSubtitle(ptr noundef %616, i32 noundef %618, i32 noundef %620) #4, !dbg !1637
  %621 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1638
  %622 = getelementptr inbounds nuw i8, ptr addrspace(271) %621, i32 224, !dbg !1639
  %623 = load i32, ptr addrspace(271) %622, align 4, !dbg !1640
  %624 = add nsw i32 %623, 1, !dbg !1641
  store i32 %624, ptr addrspace(271) %622, align 4, !dbg !1642
  br label %804, !dbg !1643

625:                                              ; preds = %5, %5
  %626 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1644
  store i32 0, ptr addrspace(271) %626, align 4, !dbg !1645
  %627 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1646
  %628 = getelementptr inbounds nuw i8, ptr addrspace(271) %627, i32 228, !dbg !1647
  %629 = load i32, ptr addrspace(271) %628, align 4, !dbg !1648
  %630 = add nsw i32 %629, 1, !dbg !1649
  store i32 %630, ptr addrspace(271) %628, align 4, !dbg !1650
  %631 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1651
  %632 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 20, !dbg !1652
  %633 = load ptr addrspace(271), ptr addrspace(271) %632, align 4, !dbg !1652
  %634 = addrspacecast ptr addrspace(271) %633 to ptr, !dbg !1651
  %635 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 216, !dbg !1653
  %636 = load i32, ptr addrspace(271) %635, align 4, !dbg !1653
  %637 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 228, !dbg !1654
  %638 = load i32, ptr addrspace(271) %637, align 4, !dbg !1654
  tail call void @Voice_PlayWithSubtitle(ptr noundef %634, i32 noundef %636, i32 noundef %638) #4, !dbg !1655
  %639 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1656
  %640 = getelementptr inbounds nuw i8, ptr addrspace(271) %639, i32 224, !dbg !1657
  %641 = load i32, ptr addrspace(271) %640, align 4, !dbg !1658
  %642 = add nsw i32 %641, 1, !dbg !1659
  store i32 %642, ptr addrspace(271) %640, align 4, !dbg !1660
  br label %804, !dbg !1661

643:                                              ; preds = %5, %5, %5
  %644 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !1662
  store i32 1, ptr addrspace(271) %644, align 4, !dbg !1663
  %645 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1664
  %646 = getelementptr inbounds nuw i8, ptr addrspace(271) %645, i32 228, !dbg !1665
  %647 = load i32, ptr addrspace(271) %646, align 4, !dbg !1666
  %648 = add nsw i32 %647, 1, !dbg !1667
  store i32 %648, ptr addrspace(271) %646, align 4, !dbg !1668
  %649 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1669
  %650 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 20, !dbg !1670
  %651 = load ptr addrspace(271), ptr addrspace(271) %650, align 4, !dbg !1670
  %652 = addrspacecast ptr addrspace(271) %651 to ptr, !dbg !1669
  %653 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 216, !dbg !1671
  %654 = load i32, ptr addrspace(271) %653, align 4, !dbg !1671
  %655 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 228, !dbg !1672
  %656 = load i32, ptr addrspace(271) %655, align 4, !dbg !1672
  tail call void @Voice_PlayWithSubtitle(ptr noundef %652, i32 noundef %654, i32 noundef %656) #4, !dbg !1673
  %657 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1674
  %658 = getelementptr inbounds nuw i8, ptr addrspace(271) %657, i32 224, !dbg !1675
  %659 = load i32, ptr addrspace(271) %658, align 4, !dbg !1676
  %660 = add nsw i32 %659, 1, !dbg !1677
  store i32 %660, ptr addrspace(271) %658, align 4, !dbg !1678
  br label %804, !dbg !1679

661:                                              ; preds = %5, %5, %5, %5, %5, %5
  %662 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1680
  %663 = icmp eq i32 %662, 5, !dbg !1682
  br i1 %663, label %664, label %669, !dbg !1683

664:                                              ; preds = %661
  %665 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1684
  %666 = getelementptr inbounds nuw i8, ptr addrspace(271) %665, i32 224, !dbg !1686
  %667 = load i32, ptr addrspace(271) %666, align 4, !dbg !1687
  %668 = add nsw i32 %667, 1, !dbg !1688
  store i32 %668, ptr addrspace(271) %666, align 4, !dbg !1689
  br label %804, !dbg !1690

669:                                              ; preds = %661
  %670 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1691
  %671 = and i32 %670, 512, !dbg !1693
  %672 = icmp eq i32 %671, 0, !dbg !1694
  br i1 %672, label %804, label %673, !dbg !1695

673:                                              ; preds = %669
  %674 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1696
  %675 = getelementptr inbounds nuw i8, ptr addrspace(271) %674, i32 224, !dbg !1698
  %676 = load i32, ptr addrspace(271) %675, align 4, !dbg !1699
  %677 = add nsw i32 %676, 1, !dbg !1700
  store i32 %677, ptr addrspace(271) %675, align 4, !dbg !1701
  %678 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1702
  br label %804, !dbg !1703

679:                                              ; preds = %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !1704
  %680 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1705
  %681 = getelementptr inbounds nuw i8, ptr addrspace(271) %680, i32 224, !dbg !1706
  %682 = load i32, ptr addrspace(271) %681, align 4, !dbg !1707
  %683 = add nsw i32 %682, 1, !dbg !1708
  store i32 %683, ptr addrspace(271) %681, align 4, !dbg !1709
  br label %804, !dbg !1710

684:                                              ; preds = %5, %5, %5, %5, %5, %5, %5, %5, %5, %5, %5
  %685 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1711
  %686 = load i32, ptr addrspace(271) %685, align 4, !dbg !1711
  %687 = and i32 %686, 4, !dbg !1713
  %688 = icmp eq i32 %687, 0, !dbg !1714
  br i1 %688, label %804, label %689, !dbg !1715

689:                                              ; preds = %684
  %690 = add nuw nsw i32 %3, 1, !dbg !1716
  store i32 %690, ptr addrspace(271) %2, align 4, !dbg !1718
  br label %804, !dbg !1719

691:                                              ; preds = %5, %5, %5
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 0, i32 noundef 1) #5, !dbg !1720
  br label %692, !dbg !1720

692:                                              ; preds = %5, %5, %691
  tail call void @HistOutro_GuideGoto(i32 noundef 0, i32 noundef 1, i32 noundef 1) #5, !dbg !1721
  %693 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1722
  %694 = getelementptr inbounds nuw i8, ptr addrspace(271) %693, i32 224, !dbg !1723
  store i32 51, ptr addrspace(271) %694, align 4, !dbg !1724
  br label %804, !dbg !1725

695:                                              ; preds = %5
  %696 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 264, !dbg !1726
  store float 0.000000e+00, ptr addrspace(271) %696, align 4, !dbg !1727
  %697 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1728
  %698 = getelementptr inbounds nuw i8, ptr addrspace(271) %697, i32 700, !dbg !1729
  %699 = load ptr addrspace(271), ptr addrspace(271) %698, align 4, !dbg !1729
  %700 = getelementptr inbounds nuw i8, ptr addrspace(271) %697, i32 260, !dbg !1730
  %701 = load i32, ptr addrspace(271) %700, align 4, !dbg !1730
  %702 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %699, i32 %701, !dbg !1728
  %703 = load i32, ptr addrspace(271) %702, align 4, !dbg !1731
  %704 = sitofp i32 %703 to float, !dbg !1728
  %705 = fmul float %704, 4.000000e+01, !dbg !1732
  %706 = fadd float %705, 2.300000e+02, !dbg !1733
  %707 = getelementptr inbounds nuw i8, ptr addrspace(271) %697, i32 268, !dbg !1734
  store float %706, ptr addrspace(271) %707, align 4, !dbg !1735
  %708 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1736
  %709 = getelementptr inbounds nuw i8, ptr addrspace(271) %708, i32 272, !dbg !1737
  store i32 0, ptr addrspace(271) %709, align 4, !dbg !1738
  %710 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1739
  %711 = getelementptr inbounds nuw i8, ptr addrspace(271) %710, i32 276, !dbg !1740
  store i32 0, ptr addrspace(271) %711, align 4, !dbg !1741
  %712 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1742
  %713 = getelementptr inbounds nuw i8, ptr addrspace(271) %712, i32 224, !dbg !1743
  %714 = load i32, ptr addrspace(271) %713, align 4, !dbg !1744
  %715 = add nsw i32 %714, 1, !dbg !1745
  store i32 %715, ptr addrspace(271) %713, align 4, !dbg !1746
  br label %804, !dbg !1747

716:                                              ; preds = %5
  %717 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1748
  %718 = load i32, ptr addrspace(271) %717, align 4, !dbg !1748
  %719 = and i32 %718, 1, !dbg !1750
  %720 = icmp eq i32 %719, 0, !dbg !1751
  br i1 %720, label %804, label %721, !dbg !1752

721:                                              ; preds = %716
  %722 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 200, !dbg !1753
  %723 = load i32, ptr addrspace(271) %722, align 4, !dbg !1755
  %724 = or i32 %723, 16, !dbg !1756
  store i32 %724, ptr addrspace(271) %722, align 4, !dbg !1757
  %725 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1758
  %726 = getelementptr inbounds nuw i8, ptr addrspace(271) %725, i32 224, !dbg !1759
  %727 = load i32, ptr addrspace(271) %726, align 4, !dbg !1760
  %728 = add nsw i32 %727, 1, !dbg !1761
  store i32 %728, ptr addrspace(271) %726, align 4, !dbg !1762
  br label %804, !dbg !1763

729:                                              ; preds = %5
  %730 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 700, !dbg !1764
  %731 = load ptr addrspace(271), ptr addrspace(271) %730, align 4, !dbg !1764
  %732 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 260, !dbg !1766
  %733 = load i32, ptr addrspace(271) %732, align 4, !dbg !1766
  %734 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %731, i32 %733, !dbg !1767
  %735 = getelementptr inbounds nuw i8, ptr addrspace(271) %734, i32 8, !dbg !1768
  %736 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 276, !dbg !1769
  %737 = load i32, ptr addrspace(271) %736, align 4, !dbg !1769
  %738 = getelementptr inbounds i32, ptr addrspace(271) %735, i32 %737, !dbg !1767
  %739 = load i32, ptr addrspace(271) %738, align 4, !dbg !1767
  %740 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 272, !dbg !1770
  %741 = load i32, ptr addrspace(271) %740, align 4, !dbg !1771
  %742 = add nsw i32 %741, 1, !dbg !1772
  store i32 %742, ptr addrspace(271) %740, align 4, !dbg !1773
  %743 = icmp sgt i32 %739, %741, !dbg !1774
  br i1 %743, label %804, label %744, !dbg !1775

744:                                              ; preds = %729
  %745 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1776
  %746 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 700, !dbg !1778
  %747 = load ptr addrspace(271), ptr addrspace(271) %746, align 4, !dbg !1778
  %748 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 260, !dbg !1779
  %749 = load i32, ptr addrspace(271) %748, align 4, !dbg !1779
  %750 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %747, i32 %749, !dbg !1776
  %751 = getelementptr inbounds nuw i8, ptr addrspace(271) %750, i32 4, !dbg !1780
  %752 = load i32, ptr addrspace(271) %751, align 4, !dbg !1780
  %753 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 276, !dbg !1781
  %754 = load i32, ptr addrspace(271) %753, align 4, !dbg !1781
  %755 = add nsw i32 %754, %752, !dbg !1782
  tail call void @Voice_PlayWithSubtitle(ptr noundef null, i32 noundef 33974, i32 noundef %755) #4, !dbg !1783
  %756 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1784
  %757 = getelementptr inbounds nuw i8, ptr addrspace(271) %756, i32 272, !dbg !1785
  store i32 0, ptr addrspace(271) %757, align 4, !dbg !1786
  %758 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1787
  %759 = getelementptr inbounds nuw i8, ptr addrspace(271) %758, i32 224, !dbg !1788
  %760 = load i32, ptr addrspace(271) %759, align 4, !dbg !1789
  %761 = add nsw i32 %760, 1, !dbg !1790
  store i32 %761, ptr addrspace(271) %759, align 4, !dbg !1791
  br label %804, !dbg !1792

762:                                              ; preds = %5
  %763 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1793
  %764 = icmp eq i32 %763, 5, !dbg !1795
  br i1 %764, label %765, label %784, !dbg !1796

765:                                              ; preds = %762
  %766 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1797
  %767 = getelementptr inbounds nuw i8, ptr addrspace(271) %766, i32 700, !dbg !1800
  %768 = load ptr addrspace(271), ptr addrspace(271) %767, align 4, !dbg !1800
  %769 = getelementptr inbounds nuw i8, ptr addrspace(271) %766, i32 260, !dbg !1801
  %770 = load i32, ptr addrspace(271) %769, align 4, !dbg !1801
  %771 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %768, i32 %770, !dbg !1797
  %772 = load i32, ptr addrspace(271) %771, align 4, !dbg !1802
  %773 = getelementptr inbounds nuw i8, ptr addrspace(271) %766, i32 276, !dbg !1803
  %774 = load i32, ptr addrspace(271) %773, align 4, !dbg !1804
  %775 = add nsw i32 %774, 1, !dbg !1805
  store i32 %775, ptr addrspace(271) %773, align 4, !dbg !1806
  %776 = icmp sgt i32 %772, %775, !dbg !1807
  %777 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1808
  %778 = getelementptr inbounds nuw i8, ptr addrspace(271) %777, i32 224, !dbg !1808
  %779 = load i32, ptr addrspace(271) %778, align 4, !dbg !1808
  br i1 %776, label %782, label %780, !dbg !1809

780:                                              ; preds = %765
  %781 = add nsw i32 %779, 1, !dbg !1810
  store i32 %781, ptr addrspace(271) %778, align 4, !dbg !1812
  br label %804, !dbg !1813

782:                                              ; preds = %765
  %783 = add nsw i32 %779, -1, !dbg !1814
  store i32 %783, ptr addrspace(271) %778, align 4, !dbg !1816
  br label %804

784:                                              ; preds = %762
  %785 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1817
  %786 = and i32 %785, 4096, !dbg !1819
  %787 = icmp eq i32 %786, 0, !dbg !1820
  br i1 %787, label %804, label %788, !dbg !1821

788:                                              ; preds = %784
  %789 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1822
  %790 = getelementptr inbounds nuw i8, ptr addrspace(271) %789, i32 224, !dbg !1824
  store i32 551, ptr addrspace(271) %790, align 4, !dbg !1825
  %791 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1826
  br label %804, !dbg !1827

792:                                              ; preds = %5
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1828
  br label %804, !dbg !1829

793:                                              ; preds = %5
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1830
  %794 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1831
  %795 = getelementptr inbounds nuw i8, ptr addrspace(271) %794, i32 200, !dbg !1832
  %796 = load i32, ptr addrspace(271) %795, align 4, !dbg !1833
  %797 = or i32 %796, 1, !dbg !1834
  store i32 %797, ptr addrspace(271) %795, align 4, !dbg !1835
  %798 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1836
  %799 = getelementptr inbounds nuw i8, ptr addrspace(271) %798, i32 200, !dbg !1837
  %800 = load i32, ptr addrspace(271) %799, align 4, !dbg !1838
  %801 = or i32 %800, 2, !dbg !1839
  store i32 %801, ptr addrspace(271) %799, align 4, !dbg !1840
  %802 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1841
  %803 = getelementptr inbounds nuw i8, ptr addrspace(271) %802, i32 208, !dbg !1842
  store i32 15, ptr addrspace(271) %803, align 4, !dbg !1843
  br label %804, !dbg !1844

804:                                              ; preds = %6, %21, %27, %32, %50, %68, %104, %109, %127, %145, %181, %186, %191, %209, %227, %263, %268, %273, %276, %294, %312, %348, %353, %358, %361, %379, %397, %433, %451, %469, %481, %517, %522, %527, %530, %548, %566, %602, %607, %625, %643, %679, %692, %695, %792, %793, %5, %94, %98, %89, %171, %175, %166, %253, %257, %248, %338, %342, %333, %423, %427, %418, %507, %511, %502, %592, %596, %587, %669, %673, %664, %689, %684, %721, %716, %744, %729, %784, %788, %780, %782, %0
  ret void, !dbg !1845
}

; Function Attrs: noimplicitfloat
declare !dbg !1846 dso_local void @Flash_StepFrames(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1847 dso_local void @MsgWin_Close() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1848 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1851 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @HistOutro_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1854 {
    #dbg_assign(i1 poison, !1857, !DIExpression(), !1858, ptr poison, !DIExpression(), !1859)
    #dbg_value(i32 %0, !1856, !DIExpression(), !1859)
    #dbg_assign(i32 1, !1857, !DIExpression(), !1860, ptr poison, !DIExpression(), !1859)
  tail call void @HistOutro_Init(i32 noundef %0) #5, !dbg !1861
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1862
  br label %2, !dbg !1863

2:                                                ; preds = %52, %1
  tail call void @Gfx_BeginFrame() #4, !dbg !1864
  tail call void @Pad_Update() #4, !dbg !1866
  tail call void @Snd_Update() #4, !dbg !1867
  tail call void @ColorFade_Update() #4, !dbg !1868
  %3 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1869
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1871
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1871
  %6 = and i32 %5, 256, !dbg !1872
  %7 = icmp eq i32 %6, 0, !dbg !1873
  br i1 %7, label %8, label %9, !dbg !1874

8:                                                ; preds = %2
  tail call void @HistOutro_Update() #5, !dbg !1875
  tail call void @HistOutro_UpdateStep() #5, !dbg !1877
  br label %9, !dbg !1878

9:                                                ; preds = %8, %2
  tail call void @HistOutro_Draw() #5, !dbg !1879
  tail call void @ColorFade_Draw() #4, !dbg !1880
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !1881
  tail call void @Dma_Flush() #4, !dbg !1882
  tail call void @File_Stub264D90() #4, !dbg !1883
  %10 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1884
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1886
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1886
  %13 = and i32 %12, 256, !dbg !1887
  %14 = icmp eq i32 %13, 0, !dbg !1888
  br i1 %14, label %15, label %52, !dbg !1889

15:                                               ; preds = %9
  %16 = tail call i32 @ColorFade_IsInDone() #4, !dbg !1890
  %17 = icmp eq i32 %16, 0, !dbg !1892
  br i1 %17, label %33, label %18, !dbg !1893

18:                                               ; preds = %15
  %19 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1894
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 200, !dbg !1897
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1897
  %22 = and i32 %21, 8, !dbg !1898
  %23 = icmp eq i32 %22, 0, !dbg !1899
  br i1 %23, label %24, label %33, !dbg !1900

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !1901
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1901
  %27 = and i32 %26, 2, !dbg !1902
  %28 = icmp eq i32 %27, 0, !dbg !1903
  br i1 %28, label %33, label %29, !dbg !1904

29:                                               ; preds = %24
  %30 = or disjoint i32 %21, 8, !dbg !1905
  store i32 %30, ptr addrspace(271) %20, align 4, !dbg !1907
  %31 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1908
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 224, !dbg !1909
  store i32 1, ptr addrspace(271) %32, align 4, !dbg !1910
  br label %33, !dbg !1911

33:                                               ; preds = %18, %24, %29, %15
  %34 = tail call i32 @ColorFade_IsFadingOut() #4, !dbg !1912
  %35 = icmp eq i32 %34, 0, !dbg !1914
  br i1 %35, label %37, label %36, !dbg !1915

36:                                               ; preds = %33
  tail call void @Voice_FadeOutStep(i32 noundef 0) #4, !dbg !1916
  tail call void @Bgm_FadeOutStep() #4, !dbg !1918
  tail call void @StreamSe_FadeOutStep(i32 noundef 0) #4, !dbg !1919
  br label %52, !dbg !1920

37:                                               ; preds = %33
  %38 = tail call i32 @ColorFade_IsOutDone() #4, !dbg !1921
  %39 = icmp eq i32 %38, 0, !dbg !1923
  br i1 %39, label %40, label %58, !dbg !1924

40:                                               ; preds = %37
  %41 = load ptr addrspace(271), ptr @gHistOutro, align 4, !dbg !1925
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 200, !dbg !1927
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1927
  %44 = and i32 %43, 2, !dbg !1928
  %45 = icmp eq i32 %44, 0, !dbg !1929
  br i1 %45, label %53, label %46, !dbg !1930

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 208, !dbg !1931
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1934
  %49 = add nsw i32 %48, -1, !dbg !1935
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !1936
  %50 = icmp eq i32 %48, 0, !dbg !1937
  br i1 %50, label %51, label %52, !dbg !1938

51:                                               ; preds = %46
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1939
  br label %52, !dbg !1941

52:                                               ; preds = %51, %46, %57, %53, %36, %9
  br label %2, !dbg !1864

53:                                               ; preds = %40
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 224, !dbg !1942
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1942
  %56 = icmp eq i32 %55, 0, !dbg !1944
  br i1 %56, label %57, label %52, !dbg !1945

57:                                               ; preds = %53
  tail call void @HistOutro_Input(ptr nonnull poison) #5, !dbg !1946
  br label %52, !dbg !1948

58:                                               ; preds = %37
  %59 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1949
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 52, !dbg !1951
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1951
  %62 = icmp eq i32 %61, 6, !dbg !1952
  br i1 %62, label %63, label %69, !dbg !1953

63:                                               ; preds = %58
  %64 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1954
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 144, !dbg !1954
  %66 = load i32, ptr addrspace(271) %65, align 8, !dbg !1955
  %67 = and i32 %66, 1, !dbg !1956
  %68 = icmp eq i32 %67, 0, !dbg !1957
  br i1 %68, label %70, label %69, !dbg !1958

69:                                               ; preds = %63, %58
    #dbg_assign(i32 0, !1857, !DIExpression(), !1959, ptr poison, !DIExpression(), !1859)
  br label %70

70:                                               ; preds = %63, %69
  %71 = phi i32 [ 0, %69 ], [ 1, %63 ], !dbg !1960
  tail call void @HistOutro_Term() #5, !dbg !1961
  tail call void @Dma_ResetBuffers() #4, !dbg !1962
  ret i32 %71, !dbg !1963
}

; Function Attrs: noimplicitfloat
declare !dbg !1964 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1967 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1968 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1970 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1971 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1972 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1973 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1974 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1975 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1976 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1979 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1980 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1981 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1982 dso_local void @StreamSe_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1983 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1984 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Hist_Main() local_unnamed_addr #0 !dbg !1986 {
    #dbg_value(i32 0, !1988, !DIExpression(), !1992)
    #dbg_value(i32 1, !1989, !DIExpression(), !1992)
  %1 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !1993
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1995
  br i1 %2, label %3, label %10, !dbg !1996

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1997
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1999
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1999
  %7 = add nsw i32 %6, 12, !dbg !2000
  %8 = tail call ptr @File_LoadSync(i32 noundef %7, ptr noundef null, i32 noundef 0) #4, !dbg !2001
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2002
  store ptr addrspace(271) %9, ptr @gMenuArc2, align 4, !dbg !2003
  br label %10, !dbg !2004

10:                                               ; preds = %3, %0
  br label %11, !dbg !2005

11:                                               ; preds = %10, %118
    #dbg_value(i32 1, !1989, !DIExpression(), !1992)
    #dbg_value(i32 0, !1988, !DIExpression(), !1992)
  %12 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2006
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 24, !dbg !2008
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2009
  switch i32 %14, label %118 [
    i32 6, label %15
    i32 7, label %30
    i32 8, label %37
    i32 9, label %52
    i32 10, label %63
    i32 3, label %75
  ], !dbg !2010

15:                                               ; preds = %11
  tail call void @Bgm_Play(i32 noundef 68376) #4, !dbg !2011
  %16 = tail call i32 @HistSel_Run(i32 noundef 1) #4, !dbg !2013
    #dbg_value(i32 %16, !1990, !DIExpression(), !1992)
  tail call void @Adx_StopAll() #4, !dbg !2014
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2015
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !2016
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2017
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 28, !dbg !2018
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !2019
  switch i32 %16, label %118 [
    i32 0, label %21
    i32 1, label %24
    i32 2, label %27
  ], !dbg !2020

21:                                               ; preds = %15
  %22 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2021
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !2023
  store i32 4, ptr addrspace(271) %23, align 4, !dbg !2024
    #dbg_value(i32 0, !1989, !DIExpression(), !1992)
    #dbg_value(i32 1, !1988, !DIExpression(), !1992)
  br label %120, !dbg !2025

24:                                               ; preds = %15
  %25 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2026
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 24, !dbg !2027
  store i32 7, ptr addrspace(271) %26, align 4, !dbg !2028
  br label %118, !dbg !2029

27:                                               ; preds = %15
  %28 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2030
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 24, !dbg !2031
  store i32 3, ptr addrspace(271) %29, align 4, !dbg !2032
  br label %118, !dbg !2033

30:                                               ; preds = %11
  %31 = tail call i32 @ModeMenu_Run(i32 noundef 2) #4, !dbg !2034
  %32 = icmp eq i32 %31, 0, !dbg !2036
  tail call void @Adx_StopAll() #4, !dbg !2037
  %33 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2037
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !2037
  br i1 %32, label %36, label %35, !dbg !2038

35:                                               ; preds = %30
  store i32 8, ptr addrspace(271) %34, align 4, !dbg !2039
    #dbg_value(i32 1, !1988, !DIExpression(), !1992)
  br label %120, !dbg !2041

36:                                               ; preds = %30
  store i32 6, ptr addrspace(271) %34, align 4, !dbg !2042
  br label %118

37:                                               ; preds = %11
    #dbg_value(i32 1, !1991, !DIExpression(), !1992)
  %38 = tail call i32 @HistResult_Run(i32 noundef 3) #4, !dbg !2044
    #dbg_value(i32 %38, !1990, !DIExpression(), !1992)
  tail call void @Adx_StopAll() #4, !dbg !2045
  %39 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2045
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 24, !dbg !2045
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2045
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 28, !dbg !2045
  store i32 %41, ptr addrspace(271) %42, align 4, !dbg !2045
  switch i32 %38, label %118 [
    i32 0, label %49
    i32 1, label %43
    i32 2, label %46
  ], !dbg !2047

43:                                               ; preds = %37
  %44 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2048
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !2051
  store i32 10, ptr addrspace(271) %45, align 4, !dbg !2052
  br label %118, !dbg !2053

46:                                               ; preds = %37
  %47 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2054
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 24, !dbg !2055
  store i32 9, ptr addrspace(271) %48, align 4, !dbg !2056
  br label %118, !dbg !2057

49:                                               ; preds = %37
  %50 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2058
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 24, !dbg !2060
  store i32 7, ptr addrspace(271) %51, align 4, !dbg !2061
  br label %118

52:                                               ; preds = %11
    #dbg_value(i32 1, !1991, !DIExpression(), !1992)
  %53 = tail call i32 @HistOutro_Run(i32 noundef 2) #5, !dbg !2062
    #dbg_value(i32 %53, !1990, !DIExpression(), !1992)
  tail call void @Adx_StopAll() #4, !dbg !2063
  %54 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2064
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !2065
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2066
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 28, !dbg !2067
  store i32 %56, ptr addrspace(271) %57, align 4, !dbg !2068
  %58 = icmp eq i32 %53, 0, !dbg !2069
  %59 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2070
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 24, !dbg !2070
  br i1 %58, label %61, label %62, !dbg !2069

61:                                               ; preds = %52
  store i32 10, ptr addrspace(271) %60, align 4, !dbg !2072
  br label %118, !dbg !2073

62:                                               ; preds = %52
  store i32 3, ptr addrspace(271) %60, align 4, !dbg !2074
  br label %118, !dbg !2075

63:                                               ; preds = %11
    #dbg_value(i32 1, !1991, !DIExpression(), !1992)
  %64 = tail call i32 @HistSave_Run(i32 noundef 4) #4, !dbg !2076
    #dbg_value(i32 %64, !1990, !DIExpression(), !1992)
  tail call void @Adx_StopAll() #4, !dbg !2077
  %65 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2078
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 24, !dbg !2079
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !2080
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 28, !dbg !2081
  store i32 %67, ptr addrspace(271) %68, align 4, !dbg !2082
  switch i32 %64, label %118 [
    i32 0, label %69
    i32 1, label %72
  ], !dbg !2083

69:                                               ; preds = %63
  %70 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2084
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 24, !dbg !2086
  store i32 6, ptr addrspace(271) %71, align 4, !dbg !2087
  br label %118, !dbg !2088

72:                                               ; preds = %63
  %73 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2089
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !2090
  store i32 7, ptr addrspace(271) %74, align 4, !dbg !2091
  br label %118, !dbg !2092

75:                                               ; preds = %11
  %76 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !2093
  %77 = icmp eq ptr addrspace(271) %76, null, !dbg !2095
  br i1 %77, label %80, label %78, !dbg !2096

78:                                               ; preds = %75
  %79 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2097
  tail call void @Heap_Free(ptr noundef %79) #4, !dbg !2099
  store ptr addrspace(271) null, ptr @gMenuArc2, align 4, !dbg !2100
  br label %80, !dbg !2101

80:                                               ; preds = %78, %75
  tail call void @PadWatch_SetEnabled(i32 noundef 0) #4, !dbg !2102
  tail call void @Movie_PlayEnding() #4, !dbg !2103
  tail call void @PadWatch_SetEnabled(i32 noundef 1) #4, !dbg !2104
  tail call void @Adx_StopAll() #4, !dbg !2105
  %81 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2106
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 144, !dbg !2106
  %83 = load i32, ptr addrspace(271) %82, align 8, !dbg !2107
  %84 = or i32 %83, 1, !dbg !2108
  store i32 %84, ptr addrspace(271) %82, align 8, !dbg !2109
  %85 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2110
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 3120, !dbg !2111
  %87 = load i32, ptr addrspace(271) %86, align 8, !dbg !2112
  %88 = or i32 %87, 128, !dbg !2113
  store i32 %88, ptr addrspace(271) %86, align 8, !dbg !2114
  %89 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2115
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 28, !dbg !2116
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !2117
  switch i32 %91, label %108 [
    i32 6, label %92
    i32 9, label %95
  ], !dbg !2118

92:                                               ; preds = %80
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 24, !dbg !2119
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !2121
  store i32 %94, ptr addrspace(271) %90, align 4, !dbg !2122
  br label %104, !dbg !2123

95:                                               ; preds = %80
  %96 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2124
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 144, !dbg !2124
  %98 = load i32, ptr addrspace(271) %97, align 8, !dbg !2125
  %99 = or i32 %98, 2, !dbg !2126
  store i32 %99, ptr addrspace(271) %97, align 8, !dbg !2127
  %100 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2128
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 24, !dbg !2129
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !2130
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 28, !dbg !2131
  store i32 %102, ptr addrspace(271) %103, align 4, !dbg !2132
  br label %104, !dbg !2133

104:                                              ; preds = %92, %95
  %105 = phi i32 [ 10, %95 ], [ 6, %92 ]
  %106 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2134
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 24, !dbg !2134
  store i32 %105, ptr addrspace(271) %107, align 4, !dbg !2134
  br label %108, !dbg !2135

108:                                              ; preds = %104, %80
  %109 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !2135
  %110 = icmp eq ptr addrspace(271) %109, null, !dbg !2137
  br i1 %110, label %111, label %118, !dbg !2138

111:                                              ; preds = %108
  %112 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2139
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 4, !dbg !2141
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !2141
  %115 = add nsw i32 %114, 12, !dbg !2142
  %116 = tail call ptr @File_LoadSync(i32 noundef %115, ptr noundef null, i32 noundef 0) #4, !dbg !2143
  %117 = addrspacecast ptr %116 to ptr addrspace(271), !dbg !2144
  store ptr addrspace(271) %117, ptr @gMenuArc2, align 4, !dbg !2145
  br label %118, !dbg !2146

118:                                              ; preds = %37, %108, %111, %69, %72, %63, %61, %62, %49, %46, %43, %36, %24, %27, %15, %11
    #dbg_value(i32 1, !1989, !DIExpression(), !1992)
    #dbg_value(i32 0, !1988, !DIExpression(), !1992)
  %119 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #4, !dbg !2147
  br label %11, !dbg !2148, !llvm.loop !2149

120:                                              ; preds = %21, %35
  %121 = phi i32 [ 1, %35 ], [ 0, %21 ]
    #dbg_value(i32 %121, !1989, !DIExpression(), !1992)
    #dbg_value(i32 1, !1988, !DIExpression(), !1992)
  %122 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #4, !dbg !2147
  %123 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !2151
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !2153
  br i1 %124, label %127, label %125, !dbg !2154

125:                                              ; preds = %120
  %126 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !2155
  tail call void @Heap_Free(ptr noundef %126) #4, !dbg !2157
  store ptr addrspace(271) null, ptr @gMenuArc2, align 4, !dbg !2158
  br label %127, !dbg !2159

127:                                              ; preds = %125, %120
  ret i32 %121, !dbg !2160
}

; Function Attrs: noimplicitfloat
declare !dbg !2161 dso_local i32 @HistSel_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2162 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2163 dso_local i32 @ModeMenu_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2164 dso_local i32 @HistResult_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2165 dso_local i32 @HistSave_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2166 dso_local void @PadWatch_SetEnabled(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2167 dso_local void @Movie_PlayEnding() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2168 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!140, !141, !142, !143, !144, !145, !146}
!llvm.ident = !{!147}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHistOutro", scope: !2, file: !38, line: 6, type: !75, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !35, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_b_c.c", directory: "/src")
!4 = !{!5, !9, !12, !24, !19}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !14, line: 47, size: 160, elements: !16)
!16 = !{!17, !23}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 48, baseType: !18, size: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !15, file: !14, line: 49, baseType: !9, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "ModeMenuDescr", file: !26, line: 25, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_b.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ModeMenuDescr", file: !26, line: 21, size: 256, elements: !28)
!28 = !{!29, !30, !31}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !27, file: !26, line: 22, baseType: !19, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !27, file: !26, line: 23, baseType: !19, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !27, file: !26, line: 24, baseType: !32, size: 192, offset: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 6)
!35 = !{!0, !36, !43, !48, !53, !55, !60, !65, !70}
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !38, line: 36, type: !39, isLocal: true, isDefinition: true)
!38 = !DIFile(filename: "src/menu/menu_b_c.c", directory: "/src")
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 112, elements: !41)
!40 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!41 = !{!42}
!42 = !DISubrange(count: 14)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !38, line: 37, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 104, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 13)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !38, line: 37, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 12)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !38, line: 40, type: !50, isLocal: true, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !38, line: 40, type: !57, isLocal: true, isDefinition: true)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 88, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 11)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !38, line: 268, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 144, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 18)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !38, line: 271, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 160, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 20)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !38, line: 280, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 152, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 19)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistOutro", file: !26, line: 146, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistOutro", file: !26, line: 116, size: 5632, elements: !78)
!78 = !{!79, !80, !81, !83, !84, !85, !86, !87, !101, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !119, !120, !121, !122, !125, !126, !127, !128, !139}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !77, file: !26, line: 117, baseType: !5, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !77, file: !26, line: 118, baseType: !5, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !77, file: !26, line: 119, baseType: !82, size: 32, offset: 64)
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "fileRes", scope: !77, file: !26, line: 120, baseType: !5, size: 32, offset: 96)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !77, file: !26, line: 121, baseType: !82, size: 32, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !77, file: !26, line: 122, baseType: !82, size: 32, offset: 160)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !77, file: !26, line: 123, baseType: !82, size: 32, offset: 192)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !77, file: !26, line: 124, baseType: !88, size: 352, offset: 224)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 352, elements: !99)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !90)
!90 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !91)
!91 = !{!92, !93, !95, !96, !97, !98}
!92 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !90, file: !14, line: 21, baseType: !9, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !90, file: !14, line: 22, baseType: !94, size: 32, offset: 32)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !90, file: !14, line: 23, baseType: !6, size: 32, offset: 64)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !90, file: !14, line: 24, baseType: !6, size: 32, offset: 96)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !90, file: !14, line: 25, baseType: !6, size: 32, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !90, file: !14, line: 26, baseType: !32, size: 192, offset: 160)
!99 = !{!100}
!100 = !DISubrange(count: 1)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !77, file: !26, line: 125, baseType: !102, size: 1024, offset: 576)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 1024, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !77, file: !26, line: 126, baseType: !19, size: 32, offset: 1600)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unkCC", scope: !77, file: !26, line: 127, baseType: !19, size: 32, offset: 1632)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !77, file: !26, line: 128, baseType: !19, size: 32, offset: 1664)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "focus", scope: !77, file: !26, line: 129, baseType: !19, size: 32, offset: 1696)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "voiceBase", scope: !77, file: !26, line: 130, baseType: !19, size: 32, offset: 1728)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "lineBase", scope: !77, file: !26, line: 131, baseType: !19, size: 32, offset: 1760)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !77, file: !26, line: 132, baseType: !19, size: 32, offset: 1792)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !77, file: !26, line: 133, baseType: !19, size: 32, offset: 1824)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "partner", scope: !77, file: !26, line: 134, baseType: !19, size: 32, offset: 1856)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !77, file: !26, line: 135, baseType: !19, size: 32, offset: 1888)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !77, file: !26, line: 136, baseType: !116, size: 64, offset: 1920)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 2)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !77, file: !26, line: 137, baseType: !116, size: 64, offset: 1984)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !77, file: !26, line: 138, baseType: !19, size: 32, offset: 2048)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "itemMax", scope: !77, file: !26, line: 139, baseType: !19, size: 32, offset: 2080)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !77, file: !26, line: 140, baseType: !123, size: 32, offset: 2112)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !124)
!124 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "scrollMax", scope: !77, file: !26, line: 141, baseType: !123, size: 32, offset: 2144)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "narrWait", scope: !77, file: !26, line: 142, baseType: !19, size: 32, offset: 2176)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "narrLine", scope: !77, file: !26, line: 143, baseType: !19, size: 32, offset: 2208)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !77, file: !26, line: 144, baseType: !129, size: 3360, offset: 2240)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 3360, elements: !137)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !14, line: 270, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !14, line: 268, size: 1120, elements: !132)
!132 = !{!133}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !131, file: !14, line: 269, baseType: !134, size: 1120)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1120, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 140)
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "descr", scope: !77, file: !26, line: 145, baseType: !24, size: 32, offset: 5600)
!140 = !{i32 7, !"Dwarf Version", i32 4}
!141 = !{i32 2, !"Debug Info Version", i32 3}
!142 = !{i32 1, !"wchar_size", i32 2}
!143 = !{i32 8, !"PIC Level", i32 2}
!144 = !{i32 7, !"uwtable", i32 2}
!145 = !{i32 1, !"MaxTLSAlign", i32 65536}
!146 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!147 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!148 = distinct !DISubprogram(name: "HistOutro_GuideGoto", scope: !38, file: !38, line: 29, type: !149, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !151, keyInstructions: true)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !19, !19, !19}
!151 = !{!152, !153, !154, !155, !161, !165, !166}
!152 = !DILocalVariable(name: "movie", arg: 1, scope: !148, file: !38, line: 29, type: !19)
!153 = !DILocalVariable(name: "side", arg: 2, scope: !148, file: !38, line: 29, type: !19)
!154 = !DILocalVariable(name: "out", arg: 3, scope: !148, file: !38, line: 29, type: !19)
!155 = !DILocalVariable(name: "ref", scope: !148, file: !38, line: 30, type: !156)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !157)
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !158)
!158 = !{!159, !160}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !157, file: !14, line: 33, baseType: !19, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !157, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!161 = !DILocalVariable(name: "name", scope: !148, file: !38, line: 31, type: !162)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 512, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 64)
!165 = !DILocalVariable(name: "label", scope: !148, file: !38, line: 32, type: !162)
!166 = !DILocalVariable(name: "flash", scope: !148, file: !38, line: 33, type: !167)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!168 = distinct !DIAssignID()
!169 = !DILocation(line: 0, scope: !148)
!170 = distinct !DIAssignID()
!171 = distinct !DIAssignID()
!172 = !DILocation(line: 30, column: 5, scope: !148)
!173 = !DILocation(line: 31, column: 5, scope: !148)
!174 = !DILocation(line: 32, column: 5, scope: !148)
!175 = !DILocation(line: 33, column: 38, scope: !148)
!176 = !DILocation(line: 35, column: 14, scope: !177, atomGroup: 2, atomRank: 2)
!177 = distinct !DILexicalBlock(scope: !148, file: !38, line: 35, column: 9)
!178 = !DILocation(line: 35, column: 14, scope: !177, atomGroup: 2, atomRank: 1)
!179 = !DILocation(line: 36, column: 40, scope: !180)
!180 = distinct !DILexicalBlock(scope: !177, file: !38, line: 35, column: 20)
!181 = !DILocation(line: 36, column: 51, scope: !180)
!182 = !DILocation(line: 36, column: 9, scope: !180)
!183 = !DILocation(line: 37, column: 23, scope: !180)
!184 = !DILocation(line: 38, column: 5, scope: !180)
!185 = !DILocation(line: 39, column: 52, scope: !186)
!186 = distinct !DILexicalBlock(scope: !177, file: !38, line: 38, column: 12)
!187 = !DILocation(line: 39, column: 9, scope: !186)
!188 = !DILocation(line: 40, column: 23, scope: !186)
!189 = !DILocation(line: 0, scope: !177)
!190 = !DILocation(line: 33, column: 50, scope: !148)
!191 = !DILocation(line: 33, column: 38, scope: !148, atomGroup: 1, atomRank: 2)
!192 = !DILocation(line: 42, column: 21, scope: !148)
!193 = !DILocation(line: 42, column: 5, scope: !148)
!194 = !DILocation(line: 43, column: 5, scope: !148)
!195 = !DILocation(line: 44, column: 1, scope: !148)
!196 = !DILocation(line: 44, column: 1, scope: !148, atomGroup: 3, atomRank: 1)
!197 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!198 = !DISubroutineType(types: !199)
!199 = !{!19, !200, !201, null}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 64)
!202 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !40)
!203 = !DISubprogram(name: "strcpy", scope: !38, file: !38, line: 15, type: !204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!204 = !DISubroutineType(types: !205)
!205 = !{!200, !200, !201}
!206 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !209, !200, !200, !210}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 64)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!211 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!212 = !DISubroutineType(types: !213)
!213 = !{null, !209, !210, !200}
!214 = distinct !DISubprogram(name: "HistOutro_Init", scope: !38, file: !38, line: 71, type: !215, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !217, keyInstructions: true)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !19}
!217 = !{!218, !219, !220, !221}
!218 = !DILocalVariable(name: "section", arg: 1, scope: !214, file: !38, line: 71, type: !19)
!219 = !DILocalVariable(name: "res", scope: !214, file: !38, line: 72, type: !12)
!220 = !DILocalVariable(name: "i", scope: !214, file: !38, line: 73, type: !19)
!221 = !DILocalVariable(name: "slot", scope: !214, file: !38, line: 74, type: !222)
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !224, line: 62, baseType: !225)
!224 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !224, line: 59, size: 128, elements: !226)
!226 = !{!227, !228}
!227 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !225, file: !224, line: 60, baseType: !19, size: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !225, file: !224, line: 61, baseType: !229, size: 96, offset: 32)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !137)
!230 = distinct !DIAssignID()
!231 = !DILocation(line: 0, scope: !214)
!232 = !DILocation(line: 72, column: 5, scope: !214)
!233 = !DILocation(line: 72, column: 30, scope: !214, atomGroup: 1, atomRank: 1)
!234 = distinct !DIAssignID()
!235 = !DILocation(line: 76, column: 18, scope: !214, atomGroup: 2, atomRank: 3)
!236 = !DILocation(line: 76, column: 18, scope: !214, atomGroup: 2, atomRank: 2)
!237 = !DILocation(line: 76, column: 16, scope: !214, atomGroup: 2, atomRank: 1)
!238 = !DILocation(line: 77, column: 5, scope: !214)
!239 = !DILocation(line: 78, column: 71, scope: !214)
!240 = !DILocation(line: 78, column: 86, scope: !214)
!241 = !DILocation(line: 78, column: 138, scope: !214)
!242 = !DILocation(line: 78, column: 82, scope: !214, atomGroup: 3, atomRank: 2)
!243 = !DILocation(line: 78, column: 5, scope: !214)
!244 = !DILocation(line: 78, column: 22, scope: !214, atomGroup: 3, atomRank: 1)
!245 = !DILocation(line: 79, column: 37, scope: !214)
!246 = !DILocation(line: 79, column: 49, scope: !214)
!247 = !DILocation(line: 79, column: 23, scope: !214, atomGroup: 4, atomRank: 3)
!248 = !DILocation(line: 79, column: 23, scope: !214, atomGroup: 4, atomRank: 2)
!249 = !DILocation(line: 79, column: 5, scope: !214)
!250 = !DILocation(line: 79, column: 17, scope: !214)
!251 = !DILocation(line: 79, column: 21, scope: !214, atomGroup: 4, atomRank: 1)
!252 = !DILocation(line: 80, column: 13, scope: !214)
!253 = !DILocation(line: 80, column: 24, scope: !214)
!254 = !DILocation(line: 80, column: 24, scope: !214, atomGroup: 5, atomRank: 2)
!255 = !DILocation(line: 80, column: 5, scope: !214, atomGroup: 5, atomRank: 1)
!256 = !DILocation(line: 0, scope: !257)
!257 = distinct !DILexicalBlock(scope: !214, file: !38, line: 80, column: 33)
!258 = !DILocation(line: 106, column: 38, scope: !214)
!259 = !DILocation(line: 106, column: 49, scope: !214)
!260 = !DILocation(line: 106, column: 71, scope: !214)
!261 = !DILocation(line: 106, column: 58, scope: !214)
!262 = !DILocation(line: 106, column: 79, scope: !214)
!263 = !DILocation(line: 106, column: 24, scope: !214, atomGroup: 46, atomRank: 3)
!264 = !DILocation(line: 106, column: 24, scope: !214, atomGroup: 46, atomRank: 2)
!265 = !DILocation(line: 106, column: 5, scope: !214)
!266 = !DILocation(line: 106, column: 17, scope: !214)
!267 = !DILocation(line: 106, column: 22, scope: !214, atomGroup: 46, atomRank: 1)
!268 = !DILocation(line: 107, column: 41, scope: !214)
!269 = !DILocation(line: 107, column: 53, scope: !214)
!270 = !DILocation(line: 107, column: 27, scope: !214, atomGroup: 47, atomRank: 3)
!271 = !DILocation(line: 107, column: 27, scope: !214, atomGroup: 47, atomRank: 2)
!272 = !DILocation(line: 107, column: 5, scope: !214)
!273 = !DILocation(line: 107, column: 17, scope: !214)
!274 = !DILocation(line: 107, column: 25, scope: !214, atomGroup: 47, atomRank: 1)
!275 = !DILocation(line: 108, column: 17, scope: !214)
!276 = !DILocation(line: 108, column: 29, scope: !214)
!277 = !DILocation(line: 108, column: 5, scope: !214)
!278 = !DILocation(line: 109, column: 62, scope: !214)
!279 = !DILocation(line: 109, column: 74, scope: !214)
!280 = !DILocation(line: 109, column: 87, scope: !214)
!281 = !DILocation(line: 109, column: 143, scope: !214)
!282 = !DILocation(line: 109, column: 83, scope: !214, atomGroup: 48, atomRank: 2)
!283 = !DILocation(line: 109, column: 9, scope: !214, atomGroup: 48, atomRank: 1)
!284 = distinct !DIAssignID()
!285 = !DILocation(line: 109, column: 177, scope: !214)
!286 = !DILocation(line: 109, column: 151, scope: !214)
!287 = !DILocation(line: 110, column: 13, scope: !214)
!288 = !DILocation(line: 110, column: 24, scope: !214)
!289 = !DILocation(line: 110, column: 24, scope: !214, atomGroup: 49, atomRank: 2)
!290 = !DILocation(line: 110, column: 5, scope: !214, atomGroup: 49, atomRank: 1)
!291 = !DILocation(line: 0, scope: !292)
!292 = distinct !DILexicalBlock(scope: !214, file: !38, line: 110, column: 33)
!293 = !DILocation(line: 136, column: 62, scope: !214)
!294 = !DILocation(line: 136, column: 74, scope: !214)
!295 = !DILocation(line: 136, column: 87, scope: !214)
!296 = !DILocation(line: 136, column: 143, scope: !214)
!297 = !DILocation(line: 136, column: 83, scope: !214, atomGroup: 82, atomRank: 2)
!298 = !DILocation(line: 136, column: 9, scope: !214, atomGroup: 82, atomRank: 1)
!299 = distinct !DIAssignID()
!300 = !DILocation(line: 136, column: 177, scope: !214)
!301 = !DILocation(line: 136, column: 151, scope: !214)
!302 = !DILocation(line: 137, column: 13, scope: !214)
!303 = !DILocation(line: 137, column: 25, scope: !214)
!304 = !DILocation(line: 137, column: 25, scope: !214, atomGroup: 83, atomRank: 2)
!305 = !DILocation(line: 137, column: 5, scope: !214, atomGroup: 83, atomRank: 1)
!306 = !DILocation(line: 0, scope: !307)
!307 = distinct !DILexicalBlock(scope: !214, file: !38, line: 137, column: 34)
!308 = !DILocation(line: 166, column: 62, scope: !214)
!309 = !DILocation(line: 166, column: 74, scope: !214)
!310 = !DILocation(line: 166, column: 83, scope: !214)
!311 = !DILocation(line: 166, column: 135, scope: !214)
!312 = !DILocation(line: 166, column: 79, scope: !214, atomGroup: 120, atomRank: 2)
!313 = !DILocation(line: 166, column: 9, scope: !214, atomGroup: 120, atomRank: 1)
!314 = distinct !DIAssignID()
!315 = !DILocation(line: 166, column: 169, scope: !214)
!316 = !DILocation(line: 166, column: 143, scope: !214)
!317 = !DILocation(line: 167, column: 29, scope: !214)
!318 = !DILocation(line: 167, column: 35, scope: !214)
!319 = !DILocation(line: 167, column: 39, scope: !214, atomGroup: 121, atomRank: 2)
!320 = !DILocation(line: 167, column: 5, scope: !214)
!321 = !DILocation(line: 167, column: 25, scope: !214, atomGroup: 121, atomRank: 1)
!322 = !DILocation(line: 168, column: 62, scope: !214)
!323 = !DILocation(line: 168, column: 74, scope: !214)
!324 = !DILocation(line: 168, column: 87, scope: !214)
!325 = !DILocation(line: 168, column: 143, scope: !214)
!326 = !DILocation(line: 168, column: 83, scope: !214, atomGroup: 122, atomRank: 2)
!327 = !DILocation(line: 168, column: 9, scope: !214, atomGroup: 122, atomRank: 1)
!328 = distinct !DIAssignID()
!329 = !DILocation(line: 168, column: 177, scope: !214)
!330 = !DILocation(line: 168, column: 151, scope: !214)
!331 = !DILocation(line: 169, column: 29, scope: !214)
!332 = !DILocation(line: 169, column: 35, scope: !214)
!333 = !DILocation(line: 169, column: 5, scope: !214)
!334 = !DILocation(line: 169, column: 25, scope: !214, atomGroup: 123, atomRank: 1)
!335 = !DILocation(line: 170, column: 62, scope: !214)
!336 = !DILocation(line: 170, column: 74, scope: !214)
!337 = !DILocation(line: 170, column: 87, scope: !214)
!338 = !DILocation(line: 170, column: 143, scope: !214)
!339 = !DILocation(line: 170, column: 83, scope: !214, atomGroup: 124, atomRank: 2)
!340 = !DILocation(line: 170, column: 9, scope: !214, atomGroup: 124, atomRank: 1)
!341 = distinct !DIAssignID()
!342 = !DILocation(line: 170, column: 177, scope: !214)
!343 = !DILocation(line: 170, column: 151, scope: !214)
!344 = !DILocation(line: 171, column: 29, scope: !214)
!345 = !DILocation(line: 171, column: 35, scope: !214)
!346 = !DILocation(line: 171, column: 5, scope: !214)
!347 = !DILocation(line: 171, column: 25, scope: !214, atomGroup: 125, atomRank: 1)
!348 = !DILocation(line: 172, column: 62, scope: !214)
!349 = !DILocation(line: 172, column: 74, scope: !214)
!350 = !DILocation(line: 172, column: 83, scope: !214)
!351 = !DILocation(line: 172, column: 135, scope: !214)
!352 = !DILocation(line: 172, column: 79, scope: !214, atomGroup: 126, atomRank: 2)
!353 = !DILocation(line: 172, column: 9, scope: !214, atomGroup: 126, atomRank: 1)
!354 = distinct !DIAssignID()
!355 = !DILocation(line: 172, column: 169, scope: !214)
!356 = !DILocation(line: 172, column: 143, scope: !214)
!357 = !DILocation(line: 173, column: 28, scope: !214)
!358 = !DILocation(line: 173, column: 34, scope: !214)
!359 = !DILocation(line: 173, column: 5, scope: !214)
!360 = !DILocation(line: 173, column: 17, scope: !214)
!361 = !DILocation(line: 173, column: 24, scope: !214, atomGroup: 127, atomRank: 1)
!362 = !DILocation(line: 174, column: 19, scope: !214)
!363 = !DILocation(line: 174, column: 31, scope: !214)
!364 = !DILocation(line: 174, column: 18, scope: !214)
!365 = !DILocation(line: 174, column: 77, scope: !214)
!366 = !DILocation(line: 174, column: 86, scope: !214)
!367 = !DILocation(line: 174, column: 138, scope: !214)
!368 = !DILocation(line: 174, column: 82, scope: !214)
!369 = !DILocation(line: 174, column: 41, scope: !214)
!370 = !DILocation(line: 174, column: 158, scope: !214)
!371 = !DILocation(line: 174, column: 146, scope: !214)
!372 = !DILocation(line: 174, column: 5, scope: !214)
!373 = !DILocation(line: 175, column: 17, scope: !214)
!374 = !DILocation(line: 175, column: 29, scope: !214)
!375 = !DILocation(line: 175, column: 16, scope: !214)
!376 = !DILocation(line: 175, column: 5, scope: !214)
!377 = !DILocation(line: 176, column: 51, scope: !214)
!378 = !DILocation(line: 176, column: 63, scope: !214)
!379 = !DILocation(line: 176, column: 76, scope: !214)
!380 = !DILocation(line: 176, column: 132, scope: !214)
!381 = !DILocation(line: 176, column: 72, scope: !214, atomGroup: 128, atomRank: 2)
!382 = !DILocation(line: 176, column: 17, scope: !214)
!383 = !DILocation(line: 176, column: 25, scope: !214, atomGroup: 128, atomRank: 1)
!384 = !DILocation(line: 177, column: 53, scope: !214)
!385 = !DILocation(line: 177, column: 65, scope: !214)
!386 = !DILocation(line: 177, column: 78, scope: !214)
!387 = !DILocation(line: 177, column: 134, scope: !214)
!388 = !DILocation(line: 177, column: 74, scope: !214, atomGroup: 129, atomRank: 2)
!389 = !DILocation(line: 177, column: 17, scope: !214)
!390 = !DILocation(line: 177, column: 27, scope: !214, atomGroup: 129, atomRank: 1)
!391 = !DILocation(line: 178, column: 41, scope: !214)
!392 = !DILocation(line: 178, column: 53, scope: !214)
!393 = !DILocation(line: 178, column: 62, scope: !214)
!394 = !DILocation(line: 178, column: 114, scope: !214)
!395 = !DILocation(line: 178, column: 58, scope: !214)
!396 = !DILocation(line: 178, column: 17, scope: !214)
!397 = !DILocation(line: 178, column: 134, scope: !214)
!398 = !DILocation(line: 178, column: 122, scope: !214)
!399 = !DILocation(line: 178, column: 5, scope: !214)
!400 = !DILocation(line: 179, column: 48, scope: !214)
!401 = !DILocation(line: 179, column: 60, scope: !214)
!402 = !DILocation(line: 179, column: 69, scope: !214)
!403 = !DILocation(line: 179, column: 121, scope: !214)
!404 = !DILocation(line: 179, column: 65, scope: !214, atomGroup: 130, atomRank: 2)
!405 = !DILocation(line: 179, column: 17, scope: !214)
!406 = !DILocation(line: 179, column: 22, scope: !214, atomGroup: 130, atomRank: 1)
!407 = !DILocation(line: 180, column: 82, scope: !214)
!408 = !DILocation(line: 180, column: 94, scope: !214)
!409 = !DILocation(line: 180, column: 107, scope: !214)
!410 = !DILocation(line: 180, column: 163, scope: !214)
!411 = !DILocation(line: 180, column: 103, scope: !214, atomGroup: 131, atomRank: 2)
!412 = !DILocation(line: 180, column: 17, scope: !214)
!413 = !DILocation(line: 180, column: 23, scope: !214, atomGroup: 131, atomRank: 1)
!414 = !DILocation(line: 181, column: 5, scope: !214)
!415 = !DILocation(line: 181, column: 17, scope: !214)
!416 = !DILocation(line: 181, column: 27, scope: !214, atomGroup: 132, atomRank: 1)
!417 = !DILocation(line: 183, column: 32, scope: !418, atomGroup: 136, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !419, file: !38, line: 182, column: 29)
!419 = distinct !DILexicalBlock(scope: !214, file: !38, line: 182, column: 5)
!420 = !DILocation(line: 183, column: 9, scope: !418)
!421 = !DILocation(line: 183, column: 21, scope: !418)
!422 = !DILocation(line: 183, column: 30, scope: !418, atomGroup: 136, atomRank: 1)
!423 = !DILocation(line: 183, column: 32, scope: !418, atomGroup: 222, atomRank: 2)
!424 = !DILocation(line: 183, column: 30, scope: !418, atomGroup: 222, atomRank: 1)
!425 = !DILocation(line: 186, column: 23, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !38, line: 185, column: 29)
!427 = distinct !DILexicalBlock(scope: !214, file: !38, line: 185, column: 5)
!428 = !DILocation(line: 186, column: 35, scope: !426)
!429 = !DILocation(line: 186, column: 22, scope: !426)
!430 = !DILocation(line: 186, column: 55, scope: !426)
!431 = !DILocation(line: 186, column: 43, scope: !426)
!432 = !DILocation(line: 186, column: 9, scope: !426)
!433 = !DILocation(line: 187, column: 27, scope: !426)
!434 = !DILocation(line: 187, column: 39, scope: !426)
!435 = !DILocation(line: 187, column: 26, scope: !426)
!436 = !DILocation(line: 187, column: 9, scope: !426)
!437 = !DILocation(line: 188, column: 27, scope: !426)
!438 = !DILocation(line: 188, column: 39, scope: !426)
!439 = !DILocation(line: 188, column: 26, scope: !426)
!440 = !DILocation(line: 188, column: 9, scope: !426)
!441 = !DILocation(line: 191, column: 13, scope: !214)
!442 = !DILocation(line: 191, column: 24, scope: !214)
!443 = !DILocation(line: 191, column: 24, scope: !214, atomGroup: 144, atomRank: 2)
!444 = !DILocation(line: 191, column: 5, scope: !214, atomGroup: 144, atomRank: 1)
!445 = !DILocation(line: 193, column: 9, scope: !446)
!446 = distinct !DILexicalBlock(scope: !214, file: !38, line: 191, column: 33)
!447 = !DILocation(line: 194, column: 9, scope: !446)
!448 = !DILocation(line: 195, column: 9, scope: !446, atomGroup: 145, atomRank: 1)
!449 = !DILocation(line: 197, column: 9, scope: !446)
!450 = !DILocation(line: 198, column: 9, scope: !446)
!451 = !DILocation(line: 199, column: 15, scope: !452)
!452 = distinct !DILexicalBlock(scope: !446, file: !38, line: 199, column: 13)
!453 = !DILocation(line: 199, column: 34, scope: !452)
!454 = !DILocation(line: 199, column: 40, scope: !452)
!455 = !DILocation(line: 199, column: 40, scope: !452, atomGroup: 146, atomRank: 2)
!456 = !DILocation(line: 199, column: 13, scope: !452, atomGroup: 146, atomRank: 1)
!457 = !DILocation(line: 199, column: 59, scope: !458)
!458 = distinct !DILexicalBlock(scope: !452, file: !38, line: 199, column: 46)
!459 = !DILocation(line: 199, column: 66, scope: !458)
!460 = !DILocation(line: 199, column: 66, scope: !458, atomGroup: 147, atomRank: 2)
!461 = !DILocation(line: 199, column: 66, scope: !458, atomGroup: 147, atomRank: 1)
!462 = !DILocation(line: 199, column: 70, scope: !458)
!463 = !DILocation(line: 199, column: 81, scope: !458)
!464 = !DILocation(line: 199, column: 89, scope: !458)
!465 = !DILocation(line: 199, column: 89, scope: !458, atomGroup: 148, atomRank: 2)
!466 = !DILocation(line: 199, column: 89, scope: !458, atomGroup: 148, atomRank: 1)
!467 = !DILocation(line: 199, column: 95, scope: !458)
!468 = !DILocation(line: 202, column: 9, scope: !446)
!469 = !DILocation(line: 203, column: 9, scope: !446)
!470 = !DILocation(line: 204, column: 9, scope: !446, atomGroup: 150, atomRank: 1)
!471 = !DILocation(line: 206, column: 9, scope: !446)
!472 = !DILocation(line: 207, column: 9, scope: !446, atomGroup: 151, atomRank: 1)
!473 = !DILocation(line: 209, column: 9, scope: !446)
!474 = !DILocation(line: 210, column: 15, scope: !475)
!475 = distinct !DILexicalBlock(scope: !446, file: !38, line: 210, column: 13)
!476 = !DILocation(line: 210, column: 34, scope: !475)
!477 = !DILocation(line: 210, column: 40, scope: !475)
!478 = !DILocation(line: 210, column: 40, scope: !475, atomGroup: 152, atomRank: 2)
!479 = !DILocation(line: 210, column: 13, scope: !475, atomGroup: 152, atomRank: 1)
!480 = !DILocation(line: 210, column: 59, scope: !481)
!481 = distinct !DILexicalBlock(scope: !475, file: !38, line: 210, column: 46)
!482 = !DILocation(line: 210, column: 66, scope: !481)
!483 = !DILocation(line: 210, column: 66, scope: !481, atomGroup: 153, atomRank: 2)
!484 = !DILocation(line: 210, column: 66, scope: !481, atomGroup: 153, atomRank: 1)
!485 = !DILocation(line: 210, column: 70, scope: !481)
!486 = !DILocation(line: 210, column: 81, scope: !481)
!487 = !DILocation(line: 210, column: 89, scope: !481)
!488 = !DILocation(line: 210, column: 89, scope: !481, atomGroup: 154, atomRank: 2)
!489 = !DILocation(line: 210, column: 89, scope: !481, atomGroup: 154, atomRank: 1)
!490 = !DILocation(line: 210, column: 95, scope: !481)
!491 = !DILocation(line: 213, column: 9, scope: !446)
!492 = !DILocation(line: 214, column: 15, scope: !493)
!493 = distinct !DILexicalBlock(scope: !446, file: !38, line: 214, column: 13)
!494 = !DILocation(line: 214, column: 34, scope: !493)
!495 = !DILocation(line: 214, column: 40, scope: !493)
!496 = !DILocation(line: 214, column: 40, scope: !493, atomGroup: 156, atomRank: 2)
!497 = !DILocation(line: 214, column: 13, scope: !493, atomGroup: 156, atomRank: 1)
!498 = !DILocation(line: 214, column: 59, scope: !499)
!499 = distinct !DILexicalBlock(scope: !493, file: !38, line: 214, column: 46)
!500 = !DILocation(line: 214, column: 66, scope: !499)
!501 = !DILocation(line: 214, column: 66, scope: !499, atomGroup: 157, atomRank: 2)
!502 = !DILocation(line: 214, column: 66, scope: !499, atomGroup: 157, atomRank: 1)
!503 = !DILocation(line: 214, column: 70, scope: !499)
!504 = !DILocation(line: 214, column: 81, scope: !499)
!505 = !DILocation(line: 214, column: 89, scope: !499)
!506 = !DILocation(line: 214, column: 89, scope: !499, atomGroup: 158, atomRank: 2)
!507 = !DILocation(line: 214, column: 89, scope: !499, atomGroup: 158, atomRank: 1)
!508 = !DILocation(line: 214, column: 95, scope: !499)
!509 = !DILocation(line: 217, column: 9, scope: !446)
!510 = !DILocation(line: 218, column: 9, scope: !446, atomGroup: 160, atomRank: 1)
!511 = !DILocation(line: 220, column: 9, scope: !446)
!512 = !DILocation(line: 221, column: 15, scope: !513)
!513 = distinct !DILexicalBlock(scope: !446, file: !38, line: 221, column: 13)
!514 = !DILocation(line: 221, column: 34, scope: !513)
!515 = !DILocation(line: 221, column: 40, scope: !513)
!516 = !DILocation(line: 221, column: 40, scope: !513, atomGroup: 161, atomRank: 2)
!517 = !DILocation(line: 221, column: 13, scope: !513, atomGroup: 161, atomRank: 1)
!518 = !DILocation(line: 221, column: 59, scope: !519)
!519 = distinct !DILexicalBlock(scope: !513, file: !38, line: 221, column: 46)
!520 = !DILocation(line: 221, column: 66, scope: !519)
!521 = !DILocation(line: 221, column: 66, scope: !519, atomGroup: 162, atomRank: 2)
!522 = !DILocation(line: 221, column: 66, scope: !519, atomGroup: 162, atomRank: 1)
!523 = !DILocation(line: 221, column: 70, scope: !519)
!524 = !DILocation(line: 221, column: 81, scope: !519)
!525 = !DILocation(line: 221, column: 89, scope: !519)
!526 = !DILocation(line: 221, column: 89, scope: !519, atomGroup: 163, atomRank: 2)
!527 = !DILocation(line: 221, column: 89, scope: !519, atomGroup: 163, atomRank: 1)
!528 = !DILocation(line: 221, column: 95, scope: !519)
!529 = !DILocation(line: 224, column: 12, scope: !214)
!530 = !DILocation(line: 224, column: 23, scope: !214)
!531 = !DILocation(line: 225, column: 13, scope: !214)
!532 = !DILocation(line: 225, column: 24, scope: !214)
!533 = !DILocation(line: 225, column: 10, scope: !214, atomGroup: 166, atomRank: 2)
!534 = !DILocation(line: 226, column: 17, scope: !214)
!535 = !DILocation(line: 226, column: 17, scope: !214, atomGroup: 167, atomRank: 2)
!536 = !DILocation(line: 226, column: 17, scope: !214, atomGroup: 167, atomRank: 1)
!537 = !DILocation(line: 227, column: 1, scope: !214)
!538 = !DILocation(line: 227, column: 1, scope: !214, atomGroup: 168, atomRank: 1)
!539 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!540 = !DISubroutineType(types: !541)
!541 = !{!542, !19, !6, !19, !19}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!543 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubroutineType(types: !545)
!545 = !{!542, !542, !19, !6}
!546 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubroutineType(types: !548)
!548 = !{!542, !542, !542, !549}
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!550 = !DISubprogram(name: "File_LoadSync", scope: !14, file: !14, line: 89, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubroutineType(types: !552)
!552 = !{!542, !19, !542, !19}
!553 = !DISubprogram(name: "ModeBg_Init", scope: !26, file: !26, line: 108, type: !554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubroutineType(types: !555)
!555 = !{null, !556}
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!557 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !542, !542, !542}
!560 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !209, !542, !542}
!563 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{null, !209, !19}
!566 = !DISubprogram(name: "MsgWin_Init", scope: !14, file: !14, line: 116, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !542, !542, !19, !19}
!569 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!570 = !DISubroutineType(types: !571)
!571 = !{!6, !6}
!572 = !DISubprogram(name: "TextBox_Init", scope: !38, file: !38, line: 16, type: !573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!573 = !DISubroutineType(types: !574)
!574 = !{null, !575, !542, !6}
!575 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!576 = !DISubprogram(name: "TextBox_SetUnk80", scope: !38, file: !38, line: 17, type: !577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!577 = !DISubroutineType(types: !578)
!578 = !{null, !575, !19}
!579 = !DISubprogram(name: "TextBox_SetUnk50", scope: !38, file: !38, line: 18, type: !577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!580 = !DISubprogram(name: "Bgm_Play", scope: !14, file: !14, line: 163, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!581 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !14, file: !14, line: 165, type: !582, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = !DISubroutineType(types: !583)
!583 = !{null, !19, !19}
!584 = distinct !DISubprogram(name: "HistOutro_Term", scope: !38, file: !38, line: 236, type: !585, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !587, keyInstructions: true)
!585 = !DISubroutineType(types: !586)
!586 = !{null}
!587 = !{!588}
!588 = !DILocalVariable(name: "i", scope: !584, file: !38, line: 237, type: !19)
!589 = !DILocation(line: 239, column: 5, scope: !584)
!590 = !DILocation(line: 240, column: 5, scope: !584)
!591 = !DILocation(line: 0, scope: !584)
!592 = !DILocation(line: 242, column: 24, scope: !593)
!593 = distinct !DILexicalBlock(scope: !594, file: !38, line: 241, column: 29)
!594 = distinct !DILexicalBlock(scope: !584, file: !38, line: 241, column: 5)
!595 = !DILocation(line: 242, column: 36, scope: !593)
!596 = !DILocation(line: 242, column: 23, scope: !593)
!597 = !DILocation(line: 242, column: 9, scope: !593)
!598 = !DILocation(line: 244, column: 10, scope: !599)
!599 = distinct !DILexicalBlock(scope: !584, file: !38, line: 244, column: 9)
!600 = !DILocation(line: 244, column: 22, scope: !599)
!601 = !DILocation(line: 244, column: 31, scope: !599, atomGroup: 6, atomRank: 2)
!602 = !DILocation(line: 244, column: 31, scope: !599, atomGroup: 6, atomRank: 1)
!603 = !DILocation(line: 244, column: 49, scope: !604)
!604 = distinct !DILexicalBlock(scope: !599, file: !38, line: 244, column: 37)
!605 = !DILocation(line: 244, column: 39, scope: !604)
!606 = !DILocation(line: 244, column: 72, scope: !604)
!607 = !DILocation(line: 244, column: 84, scope: !604)
!608 = !DILocation(line: 244, column: 93, scope: !604, atomGroup: 7, atomRank: 1)
!609 = !DILocation(line: 245, column: 10, scope: !610)
!610 = distinct !DILexicalBlock(scope: !584, file: !38, line: 245, column: 9)
!611 = !DILocation(line: 244, column: 98, scope: !604)
!612 = !DILocation(line: 245, column: 22, scope: !610)
!613 = !DILocation(line: 245, column: 28, scope: !610, atomGroup: 8, atomRank: 2)
!614 = !DILocation(line: 245, column: 28, scope: !610, atomGroup: 8, atomRank: 1)
!615 = !DILocation(line: 245, column: 46, scope: !616)
!616 = distinct !DILexicalBlock(scope: !610, file: !38, line: 245, column: 34)
!617 = !DILocation(line: 245, column: 36, scope: !616)
!618 = !DILocation(line: 245, column: 66, scope: !616)
!619 = !DILocation(line: 245, column: 78, scope: !616)
!620 = !DILocation(line: 245, column: 84, scope: !616, atomGroup: 9, atomRank: 1)
!621 = !DILocation(line: 246, column: 10, scope: !622)
!622 = distinct !DILexicalBlock(scope: !584, file: !38, line: 246, column: 9)
!623 = !DILocation(line: 245, column: 89, scope: !616)
!624 = !DILocation(line: 246, column: 22, scope: !622)
!625 = !DILocation(line: 246, column: 27, scope: !622, atomGroup: 10, atomRank: 2)
!626 = !DILocation(line: 246, column: 27, scope: !622, atomGroup: 10, atomRank: 1)
!627 = !DILocation(line: 246, column: 45, scope: !628)
!628 = distinct !DILexicalBlock(scope: !622, file: !38, line: 246, column: 33)
!629 = !DILocation(line: 246, column: 35, scope: !628)
!630 = !DILocation(line: 246, column: 64, scope: !628)
!631 = !DILocation(line: 246, column: 76, scope: !628)
!632 = !DILocation(line: 246, column: 81, scope: !628, atomGroup: 11, atomRank: 1)
!633 = !DILocation(line: 247, column: 10, scope: !634)
!634 = distinct !DILexicalBlock(scope: !584, file: !38, line: 247, column: 9)
!635 = !DILocation(line: 246, column: 86, scope: !628)
!636 = !DILocation(line: 247, column: 22, scope: !634, atomGroup: 12, atomRank: 2)
!637 = !DILocation(line: 247, column: 22, scope: !634, atomGroup: 12, atomRank: 1)
!638 = !DILocation(line: 247, column: 40, scope: !639)
!639 = distinct !DILexicalBlock(scope: !634, file: !38, line: 247, column: 28)
!640 = !DILocation(line: 247, column: 30, scope: !639)
!641 = !DILocation(line: 247, column: 66, scope: !639, atomGroup: 13, atomRank: 1)
!642 = !DILocation(line: 247, column: 71, scope: !639)
!643 = !DILocation(line: 248, column: 1, scope: !584, atomGroup: 14, atomRank: 1)
!644 = !DISubprogram(name: "ModeBg_Term", scope: !26, file: !26, line: 109, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubprogram(name: "MsgWin_Term", scope: !14, file: !14, line: 117, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!647 = !DISubroutineType(types: !648)
!648 = !{null, !209}
!649 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!650 = !DISubroutineType(types: !651)
!651 = !{null, !542}
!652 = distinct !DISubprogram(name: "HistOutro_Draw", scope: !38, file: !38, line: 251, type: !585, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !653, keyInstructions: true)
!653 = !{!654, !655, !656, !657, !658, !659}
!654 = !DILocalVariable(name: "ref", scope: !652, file: !38, line: 252, type: !156)
!655 = !DILocalVariable(name: "name", scope: !652, file: !38, line: 253, type: !162)
!656 = !DILocalVariable(name: "sub", scope: !652, file: !38, line: 254, type: !162)
!657 = !DILocalVariable(name: "i", scope: !652, file: !38, line: 255, type: !19)
!658 = !DILocalVariable(name: "guide", scope: !652, file: !38, line: 256, type: !19)
!659 = !DILocalVariable(name: "flash", scope: !652, file: !38, line: 257, type: !167)
!660 = distinct !DIAssignID()
!661 = !DILocation(line: 0, scope: !652)
!662 = distinct !DIAssignID()
!663 = distinct !DIAssignID()
!664 = !DILocation(line: 252, column: 5, scope: !652)
!665 = !DILocation(line: 253, column: 5, scope: !652)
!666 = !DILocation(line: 254, column: 5, scope: !652)
!667 = !DILocation(line: 259, column: 5, scope: !652)
!668 = !DILocation(line: 260, column: 14, scope: !652)
!669 = !DILocation(line: 260, column: 26, scope: !652)
!670 = !DILocation(line: 262, column: 15, scope: !671, atomGroup: 5, atomRank: 1)
!671 = distinct !DILexicalBlock(scope: !672, file: !38, line: 262, column: 13)
!672 = distinct !DILexicalBlock(scope: !673, file: !38, line: 261, column: 29)
!673 = distinct !DILexicalBlock(scope: !652, file: !38, line: 261, column: 5)
!674 = !DILocation(line: 0, scope: !671)
!675 = !DILocation(line: 267, column: 9, scope: !672)
!676 = !DILocation(line: 268, column: 9, scope: !672)
!677 = !DILocation(line: 269, column: 9, scope: !672)
!678 = !DILocation(line: 270, column: 39, scope: !672)
!679 = !DILocation(line: 270, column: 51, scope: !672)
!680 = !DILocation(line: 270, column: 38, scope: !672)
!681 = !DILocation(line: 270, column: 9, scope: !672)
!682 = !DILocation(line: 271, column: 9, scope: !672)
!683 = !DILocation(line: 272, column: 9, scope: !672)
!684 = !DILocation(line: 273, column: 13, scope: !685)
!685 = distinct !DILexicalBlock(scope: !672, file: !38, line: 273, column: 13)
!686 = !DILocation(line: 273, column: 25, scope: !685)
!687 = !DILocation(line: 273, column: 33, scope: !685, atomGroup: 8, atomRank: 2)
!688 = !DILocation(line: 273, column: 33, scope: !685, atomGroup: 8, atomRank: 1)
!689 = !DILocation(line: 274, column: 54, scope: !690)
!690 = distinct !DILexicalBlock(scope: !685, file: !38, line: 273, column: 39)
!691 = !DILocation(line: 274, column: 41, scope: !690)
!692 = !DILocation(line: 274, column: 13, scope: !690)
!693 = !DILocation(line: 275, column: 9, scope: !690)
!694 = !DILocation(line: 276, column: 13, scope: !695)
!695 = distinct !DILexicalBlock(scope: !685, file: !38, line: 275, column: 16)
!696 = !DILocation(line: 262, column: 15, scope: !671, atomGroup: 238, atomRank: 1)
!697 = !DILocation(line: 273, column: 33, scope: !685, atomGroup: 239, atomRank: 2)
!698 = !DILocation(line: 273, column: 33, scope: !685, atomGroup: 239, atomRank: 1)
!699 = !DILocation(line: 274, column: 42, scope: !690)
!700 = !DILocation(line: 280, column: 9, scope: !701)
!701 = distinct !DILexicalBlock(scope: !702, file: !38, line: 279, column: 29)
!702 = distinct !DILexicalBlock(scope: !652, file: !38, line: 279, column: 5)
!703 = !DILocation(line: 281, column: 9, scope: !701)
!704 = !DILocation(line: 282, column: 18, scope: !705)
!705 = distinct !DILexicalBlock(scope: !701, file: !38, line: 282, column: 13)
!706 = !DILocation(line: 282, column: 30, scope: !705)
!707 = !DILocation(line: 282, column: 48, scope: !705)
!708 = !DILocation(line: 282, column: 57, scope: !705)
!709 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 14, atomRank: 2)
!710 = !DILocation(line: 0, scope: !705)
!711 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 14, atomRank: 1)
!712 = !DILocation(line: 286, column: 71, scope: !713)
!713 = distinct !DILexicalBlock(scope: !705, file: !38, line: 284, column: 16)
!714 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 243, atomRank: 2)
!715 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 243, atomRank: 1)
!716 = !DILocation(line: 286, column: 76, scope: !713)
!717 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 246, atomRank: 2)
!718 = !DILocation(line: 282, column: 15, scope: !705, atomGroup: 246, atomRank: 1)
!719 = !DILocation(line: 290, column: 21, scope: !720)
!720 = distinct !DILexicalBlock(scope: !721, file: !38, line: 289, column: 29)
!721 = distinct !DILexicalBlock(scope: !652, file: !38, line: 289, column: 5)
!722 = !DILocation(line: 290, column: 33, scope: !720)
!723 = !DILocation(line: 290, column: 20, scope: !720)
!724 = !DILocation(line: 290, column: 9, scope: !720)
!725 = !DILocation(line: 292, column: 5, scope: !652)
!726 = !DILocation(line: 293, column: 23, scope: !652)
!727 = !DILocation(line: 293, column: 35, scope: !652)
!728 = !DILocation(line: 293, column: 5, scope: !652)
!729 = !DILocation(line: 294, column: 1, scope: !652)
!730 = !DILocation(line: 294, column: 1, scope: !652, atomGroup: 22, atomRank: 1)
!731 = !DISubprogram(name: "ModeBg_Draw", scope: !26, file: !26, line: 110, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!732 = !DISubprogram(name: "FlashAnim_Blink", scope: !14, file: !14, line: 110, type: !733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!733 = !DISubroutineType(types: !734)
!734 = !{null, !209, !210, !549, !19}
!735 = !DISubprogram(name: "FlashAnim_Talk", scope: !14, file: !14, line: 111, type: !733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !14, file: !14, line: 112, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{null, !209, !210, !19}
!739 = !DISubprogram(name: "TextBox_AttachLine", scope: !38, file: !38, line: 19, type: !740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubroutineType(types: !741)
!741 = !{null, !209, !210, !19, !19, !19, !575}
!742 = !DISubprogram(name: "Flash_Draw", scope: !14, file: !14, line: 102, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DISubprogram(name: "Font_FlushAll", scope: !14, file: !14, line: 169, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!744 = !DISubprogram(name: "MsgWin_Draw", scope: !14, file: !14, line: 118, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = distinct !DISubprogram(name: "HistOutro_Update", scope: !38, file: !38, line: 297, type: !585, scopeLine: 297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !746, keyInstructions: true)
!746 = !{!747}
!747 = !DILocalVariable(name: "i", scope: !745, file: !38, line: 298, type: !19)
!748 = distinct !DIAssignID()
!749 = !DILocation(line: 0, scope: !148, inlinedAt: !750)
!750 = distinct !DILocation(line: 312, column: 13, scope: !751)
!751 = distinct !DILexicalBlock(scope: !752, file: !38, line: 305, column: 37)
!752 = distinct !DILexicalBlock(scope: !753, file: !38, line: 303, column: 70)
!753 = distinct !DILexicalBlock(scope: !745, file: !38, line: 303, column: 9)
!754 = distinct !DIAssignID()
!755 = distinct !DIAssignID()
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 0, scope: !148, inlinedAt: !758)
!758 = distinct !DILocation(line: 309, column: 13, scope: !751)
!759 = distinct !DIAssignID()
!760 = distinct !DIAssignID()
!761 = distinct !DIAssignID()
!762 = !DILocation(line: 0, scope: !148, inlinedAt: !763)
!763 = distinct !DILocation(line: 307, column: 13, scope: !751)
!764 = distinct !DIAssignID()
!765 = distinct !DIAssignID()
!766 = !DILocation(line: 0, scope: !745)
!767 = !DILocation(line: 301, column: 24, scope: !768)
!768 = distinct !DILexicalBlock(scope: !769, file: !38, line: 300, column: 29)
!769 = distinct !DILexicalBlock(scope: !745, file: !38, line: 300, column: 5)
!770 = !DILocation(line: 301, column: 36, scope: !768)
!771 = !DILocation(line: 301, column: 23, scope: !768)
!772 = !DILocation(line: 301, column: 9, scope: !768)
!773 = !DILocation(line: 303, column: 11, scope: !753)
!774 = !DILocation(line: 303, column: 23, scope: !753)
!775 = !DILocation(line: 303, column: 29, scope: !753)
!776 = !DILocation(line: 303, column: 29, scope: !753, atomGroup: 6, atomRank: 2)
!777 = !DILocation(line: 303, column: 34, scope: !753, atomGroup: 6, atomRank: 1)
!778 = !DILocation(line: 303, column: 59, scope: !753)
!779 = !DILocation(line: 303, column: 64, scope: !753)
!780 = !DILocation(line: 303, column: 64, scope: !753, atomGroup: 7, atomRank: 2)
!781 = !DILocation(line: 303, column: 34, scope: !753, atomGroup: 7, atomRank: 1)
!782 = !DILocation(line: 304, column: 9, scope: !752)
!783 = !DILocation(line: 305, column: 17, scope: !752)
!784 = !DILocation(line: 305, column: 28, scope: !752)
!785 = !DILocation(line: 305, column: 28, scope: !752, atomGroup: 8, atomRank: 2)
!786 = !DILocation(line: 305, column: 9, scope: !752, atomGroup: 8, atomRank: 1)
!787 = !DILocation(line: 30, column: 5, scope: !148, inlinedAt: !763)
!788 = !DILocation(line: 31, column: 5, scope: !148, inlinedAt: !763)
!789 = !DILocation(line: 32, column: 5, scope: !148, inlinedAt: !763)
!790 = !DILocation(line: 33, column: 38, scope: !148, inlinedAt: !763)
!791 = !DILocation(line: 36, column: 9, scope: !180, inlinedAt: !763)
!792 = !DILocation(line: 0, scope: !177, inlinedAt: !763)
!793 = !DILocation(line: 33, column: 50, scope: !148, inlinedAt: !763)
!794 = !DILocation(line: 42, column: 21, scope: !148, inlinedAt: !763)
!795 = !DILocation(line: 42, column: 5, scope: !148, inlinedAt: !763)
!796 = !DILocation(line: 43, column: 5, scope: !148, inlinedAt: !763)
!797 = !DILocation(line: 44, column: 1, scope: !148, inlinedAt: !763)
!798 = !DILocation(line: 307, column: 13, scope: !751)
!799 = !DILocation(line: 30, column: 5, scope: !148, inlinedAt: !758)
!800 = !DILocation(line: 31, column: 5, scope: !148, inlinedAt: !758)
!801 = !DILocation(line: 32, column: 5, scope: !148, inlinedAt: !758)
!802 = !DILocation(line: 33, column: 38, scope: !148, inlinedAt: !758)
!803 = !DILocation(line: 39, column: 52, scope: !186, inlinedAt: !758)
!804 = !DILocation(line: 39, column: 9, scope: !186, inlinedAt: !758)
!805 = !DILocation(line: 0, scope: !177, inlinedAt: !758)
!806 = !DILocation(line: 33, column: 50, scope: !148, inlinedAt: !758)
!807 = !DILocation(line: 42, column: 21, scope: !148, inlinedAt: !758)
!808 = !DILocation(line: 42, column: 5, scope: !148, inlinedAt: !758)
!809 = !DILocation(line: 43, column: 5, scope: !148, inlinedAt: !758)
!810 = !DILocation(line: 44, column: 1, scope: !148, inlinedAt: !758)
!811 = !DILocation(line: 310, column: 13, scope: !751, atomGroup: 9, atomRank: 1)
!812 = !DILocation(line: 30, column: 5, scope: !148, inlinedAt: !750)
!813 = !DILocation(line: 31, column: 5, scope: !148, inlinedAt: !750)
!814 = !DILocation(line: 32, column: 5, scope: !148, inlinedAt: !750)
!815 = !DILocation(line: 33, column: 38, scope: !148, inlinedAt: !750)
!816 = !DILocation(line: 36, column: 9, scope: !180, inlinedAt: !750)
!817 = !DILocation(line: 0, scope: !177, inlinedAt: !750)
!818 = !DILocation(line: 33, column: 50, scope: !148, inlinedAt: !750)
!819 = !DILocation(line: 42, column: 21, scope: !148, inlinedAt: !750)
!820 = !DILocation(line: 42, column: 5, scope: !148, inlinedAt: !750)
!821 = !DILocation(line: 43, column: 5, scope: !148, inlinedAt: !750)
!822 = !DILocation(line: 44, column: 1, scope: !148, inlinedAt: !750)
!823 = !DILocation(line: 313, column: 13, scope: !751, atomGroup: 10, atomRank: 1)
!824 = !DILocation(line: 316, column: 9, scope: !825)
!825 = distinct !DILexicalBlock(scope: !745, file: !38, line: 316, column: 9)
!826 = !DILocation(line: 316, column: 21, scope: !825)
!827 = !DILocation(line: 316, column: 27, scope: !825)
!828 = !DILocation(line: 316, column: 27, scope: !825, atomGroup: 11, atomRank: 2)
!829 = !DILocation(line: 316, column: 27, scope: !825, atomGroup: 11, atomRank: 1)
!830 = !DILocation(line: 317, column: 21, scope: !831)
!831 = distinct !DILexicalBlock(scope: !825, file: !38, line: 316, column: 35)
!832 = !DILocation(line: 317, column: 28, scope: !831)
!833 = !DILocation(line: 317, column: 28, scope: !831, atomGroup: 12, atomRank: 2)
!834 = !DILocation(line: 317, column: 28, scope: !831, atomGroup: 12, atomRank: 1)
!835 = !DILocation(line: 318, column: 13, scope: !836)
!836 = distinct !DILexicalBlock(scope: !831, file: !38, line: 318, column: 13)
!837 = !DILocation(line: 318, column: 25, scope: !836)
!838 = !DILocation(line: 318, column: 47, scope: !836)
!839 = !DILocation(line: 318, column: 32, scope: !836, atomGroup: 13, atomRank: 2)
!840 = !DILocation(line: 318, column: 32, scope: !836, atomGroup: 13, atomRank: 1)
!841 = !DILocation(line: 319, column: 32, scope: !842, atomGroup: 14, atomRank: 1)
!842 = distinct !DILexicalBlock(scope: !836, file: !38, line: 318, column: 58)
!843 = !DILocation(line: 320, column: 13, scope: !842)
!844 = !DILocation(line: 320, column: 25, scope: !842)
!845 = !DILocation(line: 320, column: 31, scope: !842)
!846 = !DILocation(line: 320, column: 31, scope: !842, atomGroup: 15, atomRank: 2)
!847 = !DILocation(line: 320, column: 31, scope: !842, atomGroup: 15, atomRank: 1)
!848 = !DILocation(line: 321, column: 9, scope: !842)
!849 = !DILocation(line: 323, column: 1, scope: !745, atomGroup: 16, atomRank: 1)
!850 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubprogram(name: "MsgWin_Open", scope: !14, file: !14, line: 119, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!852 = distinct !DISubprogram(name: "HistOutro_Input", scope: !38, file: !38, line: 326, type: !853, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !855, keyInstructions: true)
!853 = !DISubroutineType(types: !854)
!854 = !{null, !549}
!855 = !{!856}
!856 = !DILocalVariable(name: "result", arg: 1, scope: !852, file: !38, line: 326, type: !549)
!857 = !DILocation(line: 0, scope: !852)
!858 = !DILocation(line: 327, column: 11, scope: !859)
!859 = distinct !DILexicalBlock(scope: !852, file: !38, line: 327, column: 9)
!860 = !DILocation(line: 327, column: 32, scope: !859)
!861 = !DILocation(line: 327, column: 38, scope: !859)
!862 = !DILocation(line: 327, column: 38, scope: !859, atomGroup: 1, atomRank: 2)
!863 = !DILocation(line: 327, column: 9, scope: !859, atomGroup: 1, atomRank: 1)
!864 = !DILocation(line: 330, column: 23, scope: !865)
!865 = distinct !DILexicalBlock(scope: !852, file: !38, line: 330, column: 9)
!866 = !DILocation(line: 330, column: 29, scope: !865)
!867 = !DILocation(line: 330, column: 29, scope: !865, atomGroup: 3, atomRank: 2)
!868 = !DILocation(line: 330, column: 9, scope: !865, atomGroup: 3, atomRank: 1)
!869 = !DILocation(line: 331, column: 27, scope: !870, atomGroup: 4, atomRank: 2)
!870 = distinct !DILexicalBlock(scope: !865, file: !38, line: 330, column: 35)
!871 = !DILocation(line: 331, column: 27, scope: !870, atomGroup: 4, atomRank: 1)
!872 = !DILocation(line: 333, column: 9, scope: !873)
!873 = distinct !DILexicalBlock(scope: !852, file: !38, line: 333, column: 9)
!874 = !DILocation(line: 332, column: 5, scope: !870)
!875 = !DILocation(line: 333, column: 21, scope: !873)
!876 = !DILocation(line: 333, column: 27, scope: !873, atomGroup: 5, atomRank: 2)
!877 = !DILocation(line: 333, column: 27, scope: !873, atomGroup: 5, atomRank: 1)
!878 = !DILocation(line: 336, column: 17, scope: !879)
!879 = distinct !DILexicalBlock(scope: !852, file: !38, line: 336, column: 9)
!880 = !DILocation(line: 336, column: 29, scope: !879)
!881 = !DILocation(line: 336, column: 29, scope: !879, atomGroup: 7, atomRank: 2)
!882 = !DILocation(line: 336, column: 29, scope: !879, atomGroup: 7, atomRank: 1)
!883 = !DILocation(line: 337, column: 25, scope: !884)
!884 = distinct !DILexicalBlock(scope: !885, file: !38, line: 337, column: 13)
!885 = distinct !DILexicalBlock(scope: !879, file: !38, line: 336, column: 38)
!886 = !DILocation(line: 337, column: 31, scope: !884)
!887 = !DILocation(line: 337, column: 31, scope: !884, atomGroup: 8, atomRank: 2)
!888 = !DILocation(line: 337, column: 31, scope: !884, atomGroup: 8, atomRank: 1)
!889 = !DILocation(line: 338, column: 13, scope: !890)
!890 = distinct !DILexicalBlock(scope: !884, file: !38, line: 337, column: 39)
!891 = !DILocation(line: 339, column: 34, scope: !890)
!892 = !DILocation(line: 339, column: 46, scope: !890)
!893 = !DILocation(line: 339, column: 46, scope: !890, atomGroup: 9, atomRank: 2)
!894 = !DILocation(line: 339, column: 25, scope: !890)
!895 = !DILocation(line: 339, column: 32, scope: !890, atomGroup: 9, atomRank: 1)
!896 = !DILocation(line: 340, column: 13, scope: !890)
!897 = !DILocation(line: 340, column: 25, scope: !890)
!898 = !DILocation(line: 340, column: 31, scope: !890)
!899 = !DILocation(line: 340, column: 31, scope: !890, atomGroup: 10, atomRank: 2)
!900 = !DILocation(line: 340, column: 31, scope: !890, atomGroup: 10, atomRank: 1)
!901 = !DILocation(line: 341, column: 9, scope: !890)
!902 = !DILocation(line: 342, column: 31, scope: !903, atomGroup: 11, atomRank: 2)
!903 = distinct !DILexicalBlock(scope: !884, file: !38, line: 341, column: 16)
!904 = !DILocation(line: 342, column: 31, scope: !903, atomGroup: 11, atomRank: 1)
!905 = !DILocation(line: 343, column: 13, scope: !903)
!906 = !DILocation(line: 343, column: 25, scope: !903)
!907 = !DILocation(line: 343, column: 31, scope: !903)
!908 = !DILocation(line: 343, column: 31, scope: !903, atomGroup: 12, atomRank: 2)
!909 = !DILocation(line: 343, column: 31, scope: !903, atomGroup: 12, atomRank: 1)
!910 = !DILocation(line: 344, column: 13, scope: !903)
!911 = !DILocation(line: 344, column: 25, scope: !903)
!912 = !DILocation(line: 344, column: 31, scope: !903, atomGroup: 13, atomRank: 1)
!913 = !DILocation(line: 347, column: 36, scope: !914)
!914 = distinct !DILexicalBlock(scope: !879, file: !38, line: 347, column: 16)
!915 = !DILocation(line: 347, column: 36, scope: !914, atomGroup: 14, atomRank: 2)
!916 = !DILocation(line: 347, column: 36, scope: !914, atomGroup: 14, atomRank: 1)
!917 = !DILocation(line: 348, column: 21, scope: !918)
!918 = distinct !DILexicalBlock(scope: !914, file: !38, line: 347, column: 46)
!919 = !DILocation(line: 348, column: 27, scope: !918)
!920 = !DILocation(line: 348, column: 27, scope: !918, atomGroup: 15, atomRank: 2)
!921 = !DILocation(line: 348, column: 27, scope: !918, atomGroup: 15, atomRank: 1)
!922 = !DILocation(line: 349, column: 9, scope: !918)
!923 = !DILocation(line: 349, column: 21, scope: !918)
!924 = !DILocation(line: 349, column: 27, scope: !918)
!925 = !DILocation(line: 349, column: 27, scope: !918, atomGroup: 16, atomRank: 2)
!926 = !DILocation(line: 349, column: 27, scope: !918, atomGroup: 16, atomRank: 1)
!927 = !DILocation(line: 350, column: 9, scope: !918)
!928 = !DILocation(line: 350, column: 21, scope: !918)
!929 = !DILocation(line: 350, column: 27, scope: !918, atomGroup: 17, atomRank: 1)
!930 = !DILocation(line: 352, column: 5, scope: !918)
!931 = !DILocation(line: 0, scope: !879)
!932 = !DILocation(line: 353, column: 1, scope: !852, atomGroup: 18, atomRank: 1)
!933 = !DISubprogram(name: "Voice_StopWithLip", scope: !38, file: !38, line: 21, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!934 = !DISubprogram(name: "Snd_PlaySe", scope: !14, file: !14, line: 130, type: !935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!935 = !DISubroutineType(types: !936)
!936 = !{!19, !6, !19}
!937 = distinct !DISubprogram(name: "HistOutro_UpdateStep", scope: !38, file: !38, line: 393, type: !585, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !938, keyInstructions: true)
!938 = !{!939}
!939 = !DILocalVariable(name: "slot", scope: !937, file: !38, line: 394, type: !222)
!940 = !DILocation(line: 396, column: 9, scope: !941)
!941 = distinct !DILexicalBlock(scope: !937, file: !38, line: 396, column: 9)
!942 = !DILocation(line: 396, column: 21, scope: !941)
!943 = !DILocation(line: 396, column: 26, scope: !941, atomGroup: 1, atomRank: 2)
!944 = !DILocation(line: 396, column: 26, scope: !941, atomGroup: 1, atomRank: 1)
!945 = !DILocation(line: 399, column: 5, scope: !937, atomGroup: 3, atomRank: 1)
!946 = !DILocation(line: 401, column: 16, scope: !947)
!947 = distinct !DILexicalBlock(scope: !937, file: !38, line: 399, column: 31)
!948 = !DILocation(line: 401, column: 27, scope: !947)
!949 = !DILocation(line: 0, scope: !937)
!950 = !DILocation(line: 402, column: 17, scope: !947)
!951 = !DILocation(line: 402, column: 28, scope: !947)
!952 = !DILocation(line: 402, column: 14, scope: !947, atomGroup: 5, atomRank: 2)
!953 = !DILocation(line: 403, column: 21, scope: !947)
!954 = !DILocation(line: 403, column: 21, scope: !947, atomGroup: 6, atomRank: 2)
!955 = !DILocation(line: 403, column: 21, scope: !947, atomGroup: 6, atomRank: 1)
!956 = !DILocation(line: 404, column: 9, scope: !947)
!957 = !DILocation(line: 404, column: 21, scope: !947)
!958 = !DILocation(line: 404, column: 25, scope: !947)
!959 = !DILocation(line: 404, column: 25, scope: !947, atomGroup: 7, atomRank: 2)
!960 = !DILocation(line: 404, column: 25, scope: !947, atomGroup: 7, atomRank: 1)
!961 = !DILocation(line: 405, column: 9, scope: !947)
!962 = !DILocation(line: 405, column: 21, scope: !947)
!963 = !DILocation(line: 405, column: 31, scope: !947, atomGroup: 8, atomRank: 1)
!964 = !DILocation(line: 406, column: 9, scope: !947, atomGroup: 9, atomRank: 1)
!965 = !DILocation(line: 408, column: 28, scope: !947)
!966 = !DILocation(line: 408, column: 39, scope: !947)
!967 = !DILocation(line: 408, column: 47, scope: !947)
!968 = !DILocation(line: 408, column: 52, scope: !947, atomGroup: 10, atomRank: 2)
!969 = !DILocation(line: 408, column: 26, scope: !947, atomGroup: 10, atomRank: 1)
!970 = !DILocation(line: 409, column: 9, scope: !947, atomGroup: 11, atomRank: 1)
!971 = !DILocation(line: 411, column: 39, scope: !947)
!972 = !DILocation(line: 411, column: 26, scope: !947)
!973 = !DILocation(line: 411, column: 9, scope: !947)
!974 = !DILocation(line: 412, column: 9, scope: !947)
!975 = !DILocation(line: 413, column: 9, scope: !947)
!976 = !DILocation(line: 413, column: 21, scope: !947)
!977 = !DILocation(line: 413, column: 26, scope: !947, atomGroup: 12, atomRank: 1)
!978 = !DILocation(line: 414, column: 9, scope: !947, atomGroup: 13, atomRank: 1)
!979 = !DILocation(line: 417, column: 21, scope: !947)
!980 = !DILocation(line: 417, column: 29, scope: !947, atomGroup: 14, atomRank: 1)
!981 = !DILocation(line: 417, column: 60, scope: !947)
!982 = !DILocation(line: 417, column: 72, scope: !947)
!983 = !DILocation(line: 417, column: 72, scope: !947, atomGroup: 15, atomRank: 2)
!984 = !DILocation(line: 417, column: 48, scope: !947)
!985 = !DILocation(line: 417, column: 58, scope: !947, atomGroup: 15, atomRank: 1)
!986 = !DILocation(line: 417, column: 105, scope: !947)
!987 = !DILocation(line: 417, column: 117, scope: !947)
!988 = !DILocation(line: 417, column: 140, scope: !947)
!989 = !DILocation(line: 417, column: 163, scope: !947)
!990 = !DILocation(line: 417, column: 82, scope: !947)
!991 = !DILocation(line: 417, column: 175, scope: !947)
!992 = !DILocation(line: 417, column: 187, scope: !947)
!993 = !DILocation(line: 417, column: 191, scope: !947)
!994 = !DILocation(line: 417, column: 191, scope: !947, atomGroup: 16, atomRank: 2)
!995 = !DILocation(line: 417, column: 191, scope: !947, atomGroup: 16, atomRank: 1)
!996 = !DILocation(line: 418, column: 9, scope: !947, atomGroup: 17, atomRank: 1)
!997 = !DILocation(line: 424, column: 21, scope: !947)
!998 = !DILocation(line: 424, column: 29, scope: !947, atomGroup: 18, atomRank: 1)
!999 = !DILocation(line: 424, column: 36, scope: !947)
!1000 = !DILocation(line: 424, column: 48, scope: !947)
!1001 = !DILocation(line: 424, column: 57, scope: !947)
!1002 = !DILocation(line: 424, column: 57, scope: !947, atomGroup: 19, atomRank: 2)
!1003 = !DILocation(line: 424, column: 57, scope: !947, atomGroup: 19, atomRank: 1)
!1004 = !DILocation(line: 424, column: 84, scope: !947)
!1005 = !DILocation(line: 424, column: 96, scope: !947)
!1006 = !DILocation(line: 424, column: 119, scope: !947)
!1007 = !DILocation(line: 424, column: 142, scope: !947)
!1008 = !DILocation(line: 424, column: 61, scope: !947)
!1009 = !DILocation(line: 424, column: 154, scope: !947)
!1010 = !DILocation(line: 424, column: 166, scope: !947)
!1011 = !DILocation(line: 424, column: 170, scope: !947)
!1012 = !DILocation(line: 424, column: 170, scope: !947, atomGroup: 20, atomRank: 2)
!1013 = !DILocation(line: 424, column: 170, scope: !947, atomGroup: 20, atomRank: 1)
!1014 = !DILocation(line: 425, column: 9, scope: !947, atomGroup: 21, atomRank: 1)
!1015 = !DILocation(line: 431, column: 21, scope: !947)
!1016 = !DILocation(line: 431, column: 29, scope: !947, atomGroup: 22, atomRank: 1)
!1017 = !DILocation(line: 431, column: 36, scope: !947)
!1018 = !DILocation(line: 431, column: 48, scope: !947)
!1019 = !DILocation(line: 431, column: 57, scope: !947)
!1020 = !DILocation(line: 431, column: 57, scope: !947, atomGroup: 23, atomRank: 2)
!1021 = !DILocation(line: 431, column: 57, scope: !947, atomGroup: 23, atomRank: 1)
!1022 = !DILocation(line: 431, column: 84, scope: !947)
!1023 = !DILocation(line: 431, column: 96, scope: !947)
!1024 = !DILocation(line: 431, column: 119, scope: !947)
!1025 = !DILocation(line: 431, column: 142, scope: !947)
!1026 = !DILocation(line: 431, column: 61, scope: !947)
!1027 = !DILocation(line: 431, column: 154, scope: !947)
!1028 = !DILocation(line: 431, column: 166, scope: !947)
!1029 = !DILocation(line: 431, column: 170, scope: !947)
!1030 = !DILocation(line: 431, column: 170, scope: !947, atomGroup: 24, atomRank: 2)
!1031 = !DILocation(line: 431, column: 170, scope: !947, atomGroup: 24, atomRank: 1)
!1032 = !DILocation(line: 432, column: 9, scope: !947, atomGroup: 25, atomRank: 1)
!1033 = !DILocation(line: 444, column: 13, scope: !1034)
!1034 = distinct !DILexicalBlock(scope: !947, file: !38, line: 444, column: 13)
!1035 = !DILocation(line: 444, column: 30, scope: !1034, atomGroup: 26, atomRank: 2)
!1036 = !DILocation(line: 444, column: 30, scope: !1034, atomGroup: 26, atomRank: 1)
!1037 = !DILocation(line: 444, column: 38, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1034, file: !38, line: 444, column: 36)
!1039 = !DILocation(line: 444, column: 50, scope: !1038)
!1040 = !DILocation(line: 444, column: 54, scope: !1038)
!1041 = !DILocation(line: 444, column: 54, scope: !1038, atomGroup: 27, atomRank: 2)
!1042 = !DILocation(line: 444, column: 54, scope: !1038, atomGroup: 27, atomRank: 1)
!1043 = !DILocation(line: 444, column: 58, scope: !1038)
!1044 = !DILocation(line: 444, column: 77, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1034, file: !38, line: 444, column: 69)
!1046 = !DILocation(line: 444, column: 89, scope: !1045)
!1047 = !DILocation(line: 444, column: 89, scope: !1045, atomGroup: 28, atomRank: 2)
!1048 = !DILocation(line: 444, column: 89, scope: !1045, atomGroup: 28, atomRank: 1)
!1049 = !DILocation(line: 444, column: 100, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1045, file: !38, line: 444, column: 98)
!1051 = !DILocation(line: 444, column: 112, scope: !1050)
!1052 = !DILocation(line: 444, column: 116, scope: !1050)
!1053 = !DILocation(line: 444, column: 116, scope: !1050, atomGroup: 29, atomRank: 2)
!1054 = !DILocation(line: 444, column: 116, scope: !1050, atomGroup: 29, atomRank: 1)
!1055 = !DILocation(line: 444, column: 120, scope: !1050)
!1056 = !DILocation(line: 444, column: 138, scope: !1050)
!1057 = !DILocation(line: 447, column: 9, scope: !947)
!1058 = !DILocation(line: 448, column: 9, scope: !947)
!1059 = !DILocation(line: 448, column: 21, scope: !947)
!1060 = !DILocation(line: 448, column: 25, scope: !947)
!1061 = !DILocation(line: 448, column: 25, scope: !947, atomGroup: 31, atomRank: 2)
!1062 = !DILocation(line: 448, column: 25, scope: !947, atomGroup: 31, atomRank: 1)
!1063 = !DILocation(line: 449, column: 9, scope: !947, atomGroup: 32, atomRank: 1)
!1064 = !DILocation(line: 452, column: 21, scope: !947)
!1065 = !DILocation(line: 452, column: 29, scope: !947, atomGroup: 33, atomRank: 1)
!1066 = !DILocation(line: 452, column: 60, scope: !947)
!1067 = !DILocation(line: 452, column: 72, scope: !947)
!1068 = !DILocation(line: 452, column: 72, scope: !947, atomGroup: 34, atomRank: 2)
!1069 = !DILocation(line: 452, column: 48, scope: !947)
!1070 = !DILocation(line: 452, column: 58, scope: !947, atomGroup: 34, atomRank: 1)
!1071 = !DILocation(line: 452, column: 105, scope: !947)
!1072 = !DILocation(line: 452, column: 117, scope: !947)
!1073 = !DILocation(line: 452, column: 140, scope: !947)
!1074 = !DILocation(line: 452, column: 163, scope: !947)
!1075 = !DILocation(line: 452, column: 82, scope: !947)
!1076 = !DILocation(line: 452, column: 175, scope: !947)
!1077 = !DILocation(line: 452, column: 187, scope: !947)
!1078 = !DILocation(line: 452, column: 191, scope: !947)
!1079 = !DILocation(line: 452, column: 191, scope: !947, atomGroup: 35, atomRank: 2)
!1080 = !DILocation(line: 452, column: 191, scope: !947, atomGroup: 35, atomRank: 1)
!1081 = !DILocation(line: 453, column: 9, scope: !947, atomGroup: 36, atomRank: 1)
!1082 = !DILocation(line: 458, column: 21, scope: !947)
!1083 = !DILocation(line: 458, column: 29, scope: !947, atomGroup: 37, atomRank: 1)
!1084 = !DILocation(line: 458, column: 36, scope: !947)
!1085 = !DILocation(line: 458, column: 48, scope: !947)
!1086 = !DILocation(line: 458, column: 57, scope: !947)
!1087 = !DILocation(line: 458, column: 57, scope: !947, atomGroup: 38, atomRank: 2)
!1088 = !DILocation(line: 458, column: 57, scope: !947, atomGroup: 38, atomRank: 1)
!1089 = !DILocation(line: 458, column: 84, scope: !947)
!1090 = !DILocation(line: 458, column: 96, scope: !947)
!1091 = !DILocation(line: 458, column: 119, scope: !947)
!1092 = !DILocation(line: 458, column: 142, scope: !947)
!1093 = !DILocation(line: 458, column: 61, scope: !947)
!1094 = !DILocation(line: 458, column: 154, scope: !947)
!1095 = !DILocation(line: 458, column: 166, scope: !947)
!1096 = !DILocation(line: 458, column: 170, scope: !947)
!1097 = !DILocation(line: 458, column: 170, scope: !947, atomGroup: 39, atomRank: 2)
!1098 = !DILocation(line: 458, column: 170, scope: !947, atomGroup: 39, atomRank: 1)
!1099 = !DILocation(line: 459, column: 9, scope: !947, atomGroup: 40, atomRank: 1)
!1100 = !DILocation(line: 463, column: 21, scope: !947)
!1101 = !DILocation(line: 463, column: 29, scope: !947, atomGroup: 41, atomRank: 1)
!1102 = !DILocation(line: 463, column: 36, scope: !947)
!1103 = !DILocation(line: 463, column: 48, scope: !947)
!1104 = !DILocation(line: 463, column: 57, scope: !947)
!1105 = !DILocation(line: 463, column: 57, scope: !947, atomGroup: 42, atomRank: 2)
!1106 = !DILocation(line: 463, column: 57, scope: !947, atomGroup: 42, atomRank: 1)
!1107 = !DILocation(line: 463, column: 84, scope: !947)
!1108 = !DILocation(line: 463, column: 96, scope: !947)
!1109 = !DILocation(line: 463, column: 119, scope: !947)
!1110 = !DILocation(line: 463, column: 142, scope: !947)
!1111 = !DILocation(line: 463, column: 61, scope: !947)
!1112 = !DILocation(line: 463, column: 154, scope: !947)
!1113 = !DILocation(line: 463, column: 166, scope: !947)
!1114 = !DILocation(line: 463, column: 170, scope: !947)
!1115 = !DILocation(line: 463, column: 170, scope: !947, atomGroup: 43, atomRank: 2)
!1116 = !DILocation(line: 463, column: 170, scope: !947, atomGroup: 43, atomRank: 1)
!1117 = !DILocation(line: 464, column: 9, scope: !947, atomGroup: 44, atomRank: 1)
!1118 = !DILocation(line: 473, column: 13, scope: !1119)
!1119 = distinct !DILexicalBlock(scope: !947, file: !38, line: 473, column: 13)
!1120 = !DILocation(line: 473, column: 30, scope: !1119, atomGroup: 45, atomRank: 2)
!1121 = !DILocation(line: 473, column: 30, scope: !1119, atomGroup: 45, atomRank: 1)
!1122 = !DILocation(line: 473, column: 38, scope: !1123)
!1123 = distinct !DILexicalBlock(scope: !1119, file: !38, line: 473, column: 36)
!1124 = !DILocation(line: 473, column: 50, scope: !1123)
!1125 = !DILocation(line: 473, column: 54, scope: !1123)
!1126 = !DILocation(line: 473, column: 54, scope: !1123, atomGroup: 46, atomRank: 2)
!1127 = !DILocation(line: 473, column: 54, scope: !1123, atomGroup: 46, atomRank: 1)
!1128 = !DILocation(line: 473, column: 58, scope: !1123)
!1129 = !DILocation(line: 473, column: 77, scope: !1130)
!1130 = distinct !DILexicalBlock(scope: !1119, file: !38, line: 473, column: 69)
!1131 = !DILocation(line: 473, column: 89, scope: !1130)
!1132 = !DILocation(line: 473, column: 89, scope: !1130, atomGroup: 47, atomRank: 2)
!1133 = !DILocation(line: 473, column: 89, scope: !1130, atomGroup: 47, atomRank: 1)
!1134 = !DILocation(line: 473, column: 100, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1130, file: !38, line: 473, column: 98)
!1136 = !DILocation(line: 473, column: 112, scope: !1135)
!1137 = !DILocation(line: 473, column: 116, scope: !1135)
!1138 = !DILocation(line: 473, column: 116, scope: !1135, atomGroup: 48, atomRank: 2)
!1139 = !DILocation(line: 473, column: 116, scope: !1135, atomGroup: 48, atomRank: 1)
!1140 = !DILocation(line: 473, column: 120, scope: !1135)
!1141 = !DILocation(line: 473, column: 138, scope: !1135)
!1142 = !DILocation(line: 476, column: 9, scope: !947)
!1143 = !DILocation(line: 477, column: 9, scope: !947)
!1144 = !DILocation(line: 477, column: 21, scope: !947)
!1145 = !DILocation(line: 477, column: 25, scope: !947)
!1146 = !DILocation(line: 477, column: 25, scope: !947, atomGroup: 50, atomRank: 2)
!1147 = !DILocation(line: 477, column: 25, scope: !947, atomGroup: 50, atomRank: 1)
!1148 = !DILocation(line: 478, column: 9, scope: !947, atomGroup: 51, atomRank: 1)
!1149 = !DILocation(line: 480, column: 9, scope: !947)
!1150 = !DILocation(line: 481, column: 9, scope: !947)
!1151 = !DILocation(line: 481, column: 21, scope: !947)
!1152 = !DILocation(line: 481, column: 25, scope: !947)
!1153 = !DILocation(line: 481, column: 25, scope: !947, atomGroup: 52, atomRank: 2)
!1154 = !DILocation(line: 481, column: 25, scope: !947, atomGroup: 52, atomRank: 1)
!1155 = !DILocation(line: 482, column: 9, scope: !947, atomGroup: 53, atomRank: 1)
!1156 = !DILocation(line: 485, column: 21, scope: !947)
!1157 = !DILocation(line: 485, column: 29, scope: !947, atomGroup: 54, atomRank: 1)
!1158 = !DILocation(line: 485, column: 60, scope: !947)
!1159 = !DILocation(line: 485, column: 72, scope: !947)
!1160 = !DILocation(line: 485, column: 72, scope: !947, atomGroup: 55, atomRank: 2)
!1161 = !DILocation(line: 485, column: 48, scope: !947)
!1162 = !DILocation(line: 485, column: 58, scope: !947, atomGroup: 55, atomRank: 1)
!1163 = !DILocation(line: 485, column: 105, scope: !947)
!1164 = !DILocation(line: 485, column: 117, scope: !947)
!1165 = !DILocation(line: 485, column: 140, scope: !947)
!1166 = !DILocation(line: 485, column: 163, scope: !947)
!1167 = !DILocation(line: 485, column: 82, scope: !947)
!1168 = !DILocation(line: 485, column: 175, scope: !947)
!1169 = !DILocation(line: 485, column: 187, scope: !947)
!1170 = !DILocation(line: 485, column: 191, scope: !947)
!1171 = !DILocation(line: 485, column: 191, scope: !947, atomGroup: 56, atomRank: 2)
!1172 = !DILocation(line: 485, column: 191, scope: !947, atomGroup: 56, atomRank: 1)
!1173 = !DILocation(line: 486, column: 9, scope: !947, atomGroup: 57, atomRank: 1)
!1174 = !DILocation(line: 490, column: 21, scope: !947)
!1175 = !DILocation(line: 490, column: 29, scope: !947, atomGroup: 58, atomRank: 1)
!1176 = !DILocation(line: 490, column: 36, scope: !947)
!1177 = !DILocation(line: 490, column: 48, scope: !947)
!1178 = !DILocation(line: 490, column: 57, scope: !947)
!1179 = !DILocation(line: 490, column: 57, scope: !947, atomGroup: 59, atomRank: 2)
!1180 = !DILocation(line: 490, column: 57, scope: !947, atomGroup: 59, atomRank: 1)
!1181 = !DILocation(line: 490, column: 84, scope: !947)
!1182 = !DILocation(line: 490, column: 96, scope: !947)
!1183 = !DILocation(line: 490, column: 119, scope: !947)
!1184 = !DILocation(line: 490, column: 142, scope: !947)
!1185 = !DILocation(line: 490, column: 61, scope: !947)
!1186 = !DILocation(line: 490, column: 154, scope: !947)
!1187 = !DILocation(line: 490, column: 166, scope: !947)
!1188 = !DILocation(line: 490, column: 170, scope: !947)
!1189 = !DILocation(line: 490, column: 170, scope: !947, atomGroup: 60, atomRank: 2)
!1190 = !DILocation(line: 490, column: 170, scope: !947, atomGroup: 60, atomRank: 1)
!1191 = !DILocation(line: 491, column: 9, scope: !947, atomGroup: 61, atomRank: 1)
!1192 = !DILocation(line: 497, column: 21, scope: !947)
!1193 = !DILocation(line: 497, column: 29, scope: !947, atomGroup: 62, atomRank: 1)
!1194 = !DILocation(line: 497, column: 36, scope: !947)
!1195 = !DILocation(line: 497, column: 48, scope: !947)
!1196 = !DILocation(line: 497, column: 57, scope: !947)
!1197 = !DILocation(line: 497, column: 57, scope: !947, atomGroup: 63, atomRank: 2)
!1198 = !DILocation(line: 497, column: 57, scope: !947, atomGroup: 63, atomRank: 1)
!1199 = !DILocation(line: 497, column: 84, scope: !947)
!1200 = !DILocation(line: 497, column: 96, scope: !947)
!1201 = !DILocation(line: 497, column: 119, scope: !947)
!1202 = !DILocation(line: 497, column: 142, scope: !947)
!1203 = !DILocation(line: 497, column: 61, scope: !947)
!1204 = !DILocation(line: 497, column: 154, scope: !947)
!1205 = !DILocation(line: 497, column: 166, scope: !947)
!1206 = !DILocation(line: 497, column: 170, scope: !947)
!1207 = !DILocation(line: 497, column: 170, scope: !947, atomGroup: 64, atomRank: 2)
!1208 = !DILocation(line: 497, column: 170, scope: !947, atomGroup: 64, atomRank: 1)
!1209 = !DILocation(line: 498, column: 9, scope: !947, atomGroup: 65, atomRank: 1)
!1210 = !DILocation(line: 508, column: 13, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !947, file: !38, line: 508, column: 13)
!1212 = !DILocation(line: 508, column: 30, scope: !1211, atomGroup: 66, atomRank: 2)
!1213 = !DILocation(line: 508, column: 30, scope: !1211, atomGroup: 66, atomRank: 1)
!1214 = !DILocation(line: 508, column: 38, scope: !1215)
!1215 = distinct !DILexicalBlock(scope: !1211, file: !38, line: 508, column: 36)
!1216 = !DILocation(line: 508, column: 50, scope: !1215)
!1217 = !DILocation(line: 508, column: 54, scope: !1215)
!1218 = !DILocation(line: 508, column: 54, scope: !1215, atomGroup: 67, atomRank: 2)
!1219 = !DILocation(line: 508, column: 54, scope: !1215, atomGroup: 67, atomRank: 1)
!1220 = !DILocation(line: 508, column: 58, scope: !1215)
!1221 = !DILocation(line: 508, column: 77, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1211, file: !38, line: 508, column: 69)
!1223 = !DILocation(line: 508, column: 89, scope: !1222)
!1224 = !DILocation(line: 508, column: 89, scope: !1222, atomGroup: 68, atomRank: 2)
!1225 = !DILocation(line: 508, column: 89, scope: !1222, atomGroup: 68, atomRank: 1)
!1226 = !DILocation(line: 508, column: 100, scope: !1227)
!1227 = distinct !DILexicalBlock(scope: !1222, file: !38, line: 508, column: 98)
!1228 = !DILocation(line: 508, column: 112, scope: !1227)
!1229 = !DILocation(line: 508, column: 116, scope: !1227)
!1230 = !DILocation(line: 508, column: 116, scope: !1227, atomGroup: 69, atomRank: 2)
!1231 = !DILocation(line: 508, column: 116, scope: !1227, atomGroup: 69, atomRank: 1)
!1232 = !DILocation(line: 508, column: 120, scope: !1227)
!1233 = !DILocation(line: 508, column: 138, scope: !1227)
!1234 = !DILocation(line: 511, column: 9, scope: !947)
!1235 = !DILocation(line: 512, column: 9, scope: !947)
!1236 = !DILocation(line: 512, column: 21, scope: !947)
!1237 = !DILocation(line: 512, column: 25, scope: !947)
!1238 = !DILocation(line: 512, column: 25, scope: !947, atomGroup: 71, atomRank: 2)
!1239 = !DILocation(line: 512, column: 25, scope: !947, atomGroup: 71, atomRank: 1)
!1240 = !DILocation(line: 513, column: 9, scope: !947, atomGroup: 72, atomRank: 1)
!1241 = !DILocation(line: 515, column: 9, scope: !947)
!1242 = !DILocation(line: 516, column: 9, scope: !947)
!1243 = !DILocation(line: 516, column: 21, scope: !947)
!1244 = !DILocation(line: 516, column: 25, scope: !947)
!1245 = !DILocation(line: 516, column: 25, scope: !947, atomGroup: 73, atomRank: 2)
!1246 = !DILocation(line: 516, column: 25, scope: !947, atomGroup: 73, atomRank: 1)
!1247 = !DILocation(line: 517, column: 9, scope: !947, atomGroup: 74, atomRank: 1)
!1248 = !DILocation(line: 519, column: 9, scope: !947)
!1249 = !DILocation(line: 520, column: 9, scope: !947)
!1250 = !DILocation(line: 520, column: 21, scope: !947)
!1251 = !DILocation(line: 520, column: 26, scope: !947, atomGroup: 75, atomRank: 1)
!1252 = !DILocation(line: 521, column: 9, scope: !947, atomGroup: 76, atomRank: 1)
!1253 = !DILocation(line: 524, column: 21, scope: !947)
!1254 = !DILocation(line: 524, column: 29, scope: !947, atomGroup: 77, atomRank: 1)
!1255 = !DILocation(line: 524, column: 60, scope: !947)
!1256 = !DILocation(line: 524, column: 72, scope: !947)
!1257 = !DILocation(line: 524, column: 72, scope: !947, atomGroup: 78, atomRank: 2)
!1258 = !DILocation(line: 524, column: 48, scope: !947)
!1259 = !DILocation(line: 524, column: 58, scope: !947, atomGroup: 78, atomRank: 1)
!1260 = !DILocation(line: 524, column: 105, scope: !947)
!1261 = !DILocation(line: 524, column: 117, scope: !947)
!1262 = !DILocation(line: 524, column: 140, scope: !947)
!1263 = !DILocation(line: 524, column: 163, scope: !947)
!1264 = !DILocation(line: 524, column: 82, scope: !947)
!1265 = !DILocation(line: 524, column: 175, scope: !947)
!1266 = !DILocation(line: 524, column: 187, scope: !947)
!1267 = !DILocation(line: 524, column: 191, scope: !947)
!1268 = !DILocation(line: 524, column: 191, scope: !947, atomGroup: 79, atomRank: 2)
!1269 = !DILocation(line: 524, column: 191, scope: !947, atomGroup: 79, atomRank: 1)
!1270 = !DILocation(line: 525, column: 9, scope: !947, atomGroup: 80, atomRank: 1)
!1271 = !DILocation(line: 530, column: 21, scope: !947)
!1272 = !DILocation(line: 530, column: 29, scope: !947, atomGroup: 81, atomRank: 1)
!1273 = !DILocation(line: 530, column: 36, scope: !947)
!1274 = !DILocation(line: 530, column: 48, scope: !947)
!1275 = !DILocation(line: 530, column: 57, scope: !947)
!1276 = !DILocation(line: 530, column: 57, scope: !947, atomGroup: 82, atomRank: 2)
!1277 = !DILocation(line: 530, column: 57, scope: !947, atomGroup: 82, atomRank: 1)
!1278 = !DILocation(line: 530, column: 84, scope: !947)
!1279 = !DILocation(line: 530, column: 96, scope: !947)
!1280 = !DILocation(line: 530, column: 119, scope: !947)
!1281 = !DILocation(line: 530, column: 142, scope: !947)
!1282 = !DILocation(line: 530, column: 61, scope: !947)
!1283 = !DILocation(line: 530, column: 154, scope: !947)
!1284 = !DILocation(line: 530, column: 166, scope: !947)
!1285 = !DILocation(line: 530, column: 170, scope: !947)
!1286 = !DILocation(line: 530, column: 170, scope: !947, atomGroup: 83, atomRank: 2)
!1287 = !DILocation(line: 530, column: 170, scope: !947, atomGroup: 83, atomRank: 1)
!1288 = !DILocation(line: 531, column: 9, scope: !947, atomGroup: 84, atomRank: 1)
!1289 = !DILocation(line: 538, column: 21, scope: !947)
!1290 = !DILocation(line: 538, column: 29, scope: !947, atomGroup: 85, atomRank: 1)
!1291 = !DILocation(line: 538, column: 36, scope: !947)
!1292 = !DILocation(line: 538, column: 48, scope: !947)
!1293 = !DILocation(line: 538, column: 57, scope: !947)
!1294 = !DILocation(line: 538, column: 57, scope: !947, atomGroup: 86, atomRank: 2)
!1295 = !DILocation(line: 538, column: 57, scope: !947, atomGroup: 86, atomRank: 1)
!1296 = !DILocation(line: 538, column: 84, scope: !947)
!1297 = !DILocation(line: 538, column: 96, scope: !947)
!1298 = !DILocation(line: 538, column: 119, scope: !947)
!1299 = !DILocation(line: 538, column: 142, scope: !947)
!1300 = !DILocation(line: 538, column: 61, scope: !947)
!1301 = !DILocation(line: 538, column: 154, scope: !947)
!1302 = !DILocation(line: 538, column: 166, scope: !947)
!1303 = !DILocation(line: 538, column: 170, scope: !947)
!1304 = !DILocation(line: 538, column: 170, scope: !947, atomGroup: 87, atomRank: 2)
!1305 = !DILocation(line: 538, column: 170, scope: !947, atomGroup: 87, atomRank: 1)
!1306 = !DILocation(line: 539, column: 9, scope: !947, atomGroup: 88, atomRank: 1)
!1307 = !DILocation(line: 551, column: 13, scope: !1308)
!1308 = distinct !DILexicalBlock(scope: !947, file: !38, line: 551, column: 13)
!1309 = !DILocation(line: 551, column: 30, scope: !1308, atomGroup: 89, atomRank: 2)
!1310 = !DILocation(line: 551, column: 30, scope: !1308, atomGroup: 89, atomRank: 1)
!1311 = !DILocation(line: 551, column: 38, scope: !1312)
!1312 = distinct !DILexicalBlock(scope: !1308, file: !38, line: 551, column: 36)
!1313 = !DILocation(line: 551, column: 50, scope: !1312)
!1314 = !DILocation(line: 551, column: 54, scope: !1312)
!1315 = !DILocation(line: 551, column: 54, scope: !1312, atomGroup: 90, atomRank: 2)
!1316 = !DILocation(line: 551, column: 54, scope: !1312, atomGroup: 90, atomRank: 1)
!1317 = !DILocation(line: 551, column: 58, scope: !1312)
!1318 = !DILocation(line: 551, column: 77, scope: !1319)
!1319 = distinct !DILexicalBlock(scope: !1308, file: !38, line: 551, column: 69)
!1320 = !DILocation(line: 551, column: 89, scope: !1319)
!1321 = !DILocation(line: 551, column: 89, scope: !1319, atomGroup: 91, atomRank: 2)
!1322 = !DILocation(line: 551, column: 89, scope: !1319, atomGroup: 91, atomRank: 1)
!1323 = !DILocation(line: 551, column: 100, scope: !1324)
!1324 = distinct !DILexicalBlock(scope: !1319, file: !38, line: 551, column: 98)
!1325 = !DILocation(line: 551, column: 112, scope: !1324)
!1326 = !DILocation(line: 551, column: 116, scope: !1324)
!1327 = !DILocation(line: 551, column: 116, scope: !1324, atomGroup: 92, atomRank: 2)
!1328 = !DILocation(line: 551, column: 116, scope: !1324, atomGroup: 92, atomRank: 1)
!1329 = !DILocation(line: 551, column: 120, scope: !1324)
!1330 = !DILocation(line: 551, column: 138, scope: !1324)
!1331 = !DILocation(line: 554, column: 9, scope: !947)
!1332 = !DILocation(line: 555, column: 9, scope: !947)
!1333 = !DILocation(line: 555, column: 21, scope: !947)
!1334 = !DILocation(line: 555, column: 25, scope: !947)
!1335 = !DILocation(line: 555, column: 25, scope: !947, atomGroup: 94, atomRank: 2)
!1336 = !DILocation(line: 555, column: 25, scope: !947, atomGroup: 94, atomRank: 1)
!1337 = !DILocation(line: 556, column: 9, scope: !947, atomGroup: 95, atomRank: 1)
!1338 = !DILocation(line: 558, column: 9, scope: !947)
!1339 = !DILocation(line: 559, column: 9, scope: !947)
!1340 = !DILocation(line: 559, column: 21, scope: !947)
!1341 = !DILocation(line: 559, column: 25, scope: !947)
!1342 = !DILocation(line: 559, column: 25, scope: !947, atomGroup: 96, atomRank: 2)
!1343 = !DILocation(line: 559, column: 25, scope: !947, atomGroup: 96, atomRank: 1)
!1344 = !DILocation(line: 560, column: 9, scope: !947, atomGroup: 97, atomRank: 1)
!1345 = !DILocation(line: 562, column: 9, scope: !947)
!1346 = !DILocation(line: 563, column: 9, scope: !947)
!1347 = !DILocation(line: 563, column: 21, scope: !947)
!1348 = !DILocation(line: 563, column: 26, scope: !947, atomGroup: 98, atomRank: 1)
!1349 = !DILocation(line: 564, column: 9, scope: !947, atomGroup: 99, atomRank: 1)
!1350 = !DILocation(line: 567, column: 21, scope: !947)
!1351 = !DILocation(line: 567, column: 29, scope: !947, atomGroup: 100, atomRank: 1)
!1352 = !DILocation(line: 567, column: 60, scope: !947)
!1353 = !DILocation(line: 567, column: 72, scope: !947)
!1354 = !DILocation(line: 567, column: 72, scope: !947, atomGroup: 101, atomRank: 2)
!1355 = !DILocation(line: 567, column: 48, scope: !947)
!1356 = !DILocation(line: 567, column: 58, scope: !947, atomGroup: 101, atomRank: 1)
!1357 = !DILocation(line: 567, column: 105, scope: !947)
!1358 = !DILocation(line: 567, column: 117, scope: !947)
!1359 = !DILocation(line: 567, column: 140, scope: !947)
!1360 = !DILocation(line: 567, column: 163, scope: !947)
!1361 = !DILocation(line: 567, column: 82, scope: !947)
!1362 = !DILocation(line: 567, column: 175, scope: !947)
!1363 = !DILocation(line: 567, column: 187, scope: !947)
!1364 = !DILocation(line: 567, column: 191, scope: !947)
!1365 = !DILocation(line: 567, column: 191, scope: !947, atomGroup: 102, atomRank: 2)
!1366 = !DILocation(line: 567, column: 191, scope: !947, atomGroup: 102, atomRank: 1)
!1367 = !DILocation(line: 568, column: 9, scope: !947, atomGroup: 103, atomRank: 1)
!1368 = !DILocation(line: 575, column: 21, scope: !947)
!1369 = !DILocation(line: 575, column: 29, scope: !947, atomGroup: 104, atomRank: 1)
!1370 = !DILocation(line: 575, column: 36, scope: !947)
!1371 = !DILocation(line: 575, column: 48, scope: !947)
!1372 = !DILocation(line: 575, column: 57, scope: !947)
!1373 = !DILocation(line: 575, column: 57, scope: !947, atomGroup: 105, atomRank: 2)
!1374 = !DILocation(line: 575, column: 57, scope: !947, atomGroup: 105, atomRank: 1)
!1375 = !DILocation(line: 575, column: 84, scope: !947)
!1376 = !DILocation(line: 575, column: 96, scope: !947)
!1377 = !DILocation(line: 575, column: 119, scope: !947)
!1378 = !DILocation(line: 575, column: 142, scope: !947)
!1379 = !DILocation(line: 575, column: 61, scope: !947)
!1380 = !DILocation(line: 575, column: 154, scope: !947)
!1381 = !DILocation(line: 575, column: 166, scope: !947)
!1382 = !DILocation(line: 575, column: 170, scope: !947)
!1383 = !DILocation(line: 575, column: 170, scope: !947, atomGroup: 106, atomRank: 2)
!1384 = !DILocation(line: 575, column: 170, scope: !947, atomGroup: 106, atomRank: 1)
!1385 = !DILocation(line: 576, column: 9, scope: !947, atomGroup: 107, atomRank: 1)
!1386 = !DILocation(line: 580, column: 21, scope: !947)
!1387 = !DILocation(line: 580, column: 29, scope: !947, atomGroup: 108, atomRank: 1)
!1388 = !DILocation(line: 580, column: 36, scope: !947)
!1389 = !DILocation(line: 580, column: 48, scope: !947)
!1390 = !DILocation(line: 580, column: 57, scope: !947)
!1391 = !DILocation(line: 580, column: 57, scope: !947, atomGroup: 109, atomRank: 2)
!1392 = !DILocation(line: 580, column: 57, scope: !947, atomGroup: 109, atomRank: 1)
!1393 = !DILocation(line: 580, column: 84, scope: !947)
!1394 = !DILocation(line: 580, column: 96, scope: !947)
!1395 = !DILocation(line: 580, column: 119, scope: !947)
!1396 = !DILocation(line: 580, column: 142, scope: !947)
!1397 = !DILocation(line: 580, column: 61, scope: !947)
!1398 = !DILocation(line: 580, column: 154, scope: !947)
!1399 = !DILocation(line: 580, column: 166, scope: !947)
!1400 = !DILocation(line: 580, column: 170, scope: !947)
!1401 = !DILocation(line: 580, column: 170, scope: !947, atomGroup: 110, atomRank: 2)
!1402 = !DILocation(line: 580, column: 170, scope: !947, atomGroup: 110, atomRank: 1)
!1403 = !DILocation(line: 581, column: 9, scope: !947, atomGroup: 111, atomRank: 1)
!1404 = !DILocation(line: 592, column: 13, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !947, file: !38, line: 592, column: 13)
!1406 = !DILocation(line: 592, column: 30, scope: !1405, atomGroup: 112, atomRank: 2)
!1407 = !DILocation(line: 592, column: 30, scope: !1405, atomGroup: 112, atomRank: 1)
!1408 = !DILocation(line: 592, column: 38, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1405, file: !38, line: 592, column: 36)
!1410 = !DILocation(line: 592, column: 50, scope: !1409)
!1411 = !DILocation(line: 592, column: 54, scope: !1409)
!1412 = !DILocation(line: 592, column: 54, scope: !1409, atomGroup: 113, atomRank: 2)
!1413 = !DILocation(line: 592, column: 54, scope: !1409, atomGroup: 113, atomRank: 1)
!1414 = !DILocation(line: 592, column: 58, scope: !1409)
!1415 = !DILocation(line: 592, column: 77, scope: !1416)
!1416 = distinct !DILexicalBlock(scope: !1405, file: !38, line: 592, column: 69)
!1417 = !DILocation(line: 592, column: 89, scope: !1416)
!1418 = !DILocation(line: 592, column: 89, scope: !1416, atomGroup: 114, atomRank: 2)
!1419 = !DILocation(line: 592, column: 89, scope: !1416, atomGroup: 114, atomRank: 1)
!1420 = !DILocation(line: 592, column: 100, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1416, file: !38, line: 592, column: 98)
!1422 = !DILocation(line: 592, column: 112, scope: !1421)
!1423 = !DILocation(line: 592, column: 116, scope: !1421)
!1424 = !DILocation(line: 592, column: 116, scope: !1421, atomGroup: 115, atomRank: 2)
!1425 = !DILocation(line: 592, column: 116, scope: !1421, atomGroup: 115, atomRank: 1)
!1426 = !DILocation(line: 592, column: 120, scope: !1421)
!1427 = !DILocation(line: 592, column: 138, scope: !1421)
!1428 = !DILocation(line: 596, column: 21, scope: !947)
!1429 = !DILocation(line: 596, column: 29, scope: !947, atomGroup: 117, atomRank: 1)
!1430 = !DILocation(line: 596, column: 60, scope: !947)
!1431 = !DILocation(line: 596, column: 72, scope: !947)
!1432 = !DILocation(line: 596, column: 72, scope: !947, atomGroup: 118, atomRank: 2)
!1433 = !DILocation(line: 596, column: 48, scope: !947)
!1434 = !DILocation(line: 596, column: 58, scope: !947, atomGroup: 118, atomRank: 1)
!1435 = !DILocation(line: 596, column: 105, scope: !947)
!1436 = !DILocation(line: 596, column: 117, scope: !947)
!1437 = !DILocation(line: 596, column: 140, scope: !947)
!1438 = !DILocation(line: 596, column: 163, scope: !947)
!1439 = !DILocation(line: 596, column: 82, scope: !947)
!1440 = !DILocation(line: 596, column: 175, scope: !947)
!1441 = !DILocation(line: 596, column: 187, scope: !947)
!1442 = !DILocation(line: 596, column: 191, scope: !947)
!1443 = !DILocation(line: 596, column: 191, scope: !947, atomGroup: 119, atomRank: 2)
!1444 = !DILocation(line: 596, column: 191, scope: !947, atomGroup: 119, atomRank: 1)
!1445 = !DILocation(line: 597, column: 9, scope: !947, atomGroup: 120, atomRank: 1)
!1446 = !DILocation(line: 600, column: 21, scope: !947)
!1447 = !DILocation(line: 600, column: 29, scope: !947, atomGroup: 121, atomRank: 1)
!1448 = !DILocation(line: 600, column: 36, scope: !947)
!1449 = !DILocation(line: 600, column: 48, scope: !947)
!1450 = !DILocation(line: 600, column: 57, scope: !947)
!1451 = !DILocation(line: 600, column: 57, scope: !947, atomGroup: 122, atomRank: 2)
!1452 = !DILocation(line: 600, column: 57, scope: !947, atomGroup: 122, atomRank: 1)
!1453 = !DILocation(line: 600, column: 84, scope: !947)
!1454 = !DILocation(line: 600, column: 96, scope: !947)
!1455 = !DILocation(line: 600, column: 119, scope: !947)
!1456 = !DILocation(line: 600, column: 142, scope: !947)
!1457 = !DILocation(line: 600, column: 61, scope: !947)
!1458 = !DILocation(line: 600, column: 154, scope: !947)
!1459 = !DILocation(line: 600, column: 166, scope: !947)
!1460 = !DILocation(line: 600, column: 170, scope: !947)
!1461 = !DILocation(line: 600, column: 170, scope: !947, atomGroup: 123, atomRank: 2)
!1462 = !DILocation(line: 600, column: 170, scope: !947, atomGroup: 123, atomRank: 1)
!1463 = !DILocation(line: 601, column: 9, scope: !947, atomGroup: 124, atomRank: 1)
!1464 = !DILocation(line: 603, column: 21, scope: !947)
!1465 = !DILocation(line: 603, column: 30, scope: !947)
!1466 = !DILocation(line: 603, column: 30, scope: !947, atomGroup: 125, atomRank: 2)
!1467 = !DILocation(line: 603, column: 30, scope: !947, atomGroup: 125, atomRank: 1)
!1468 = !DILocation(line: 603, column: 34, scope: !947)
!1469 = !DILocation(line: 603, column: 46, scope: !947)
!1470 = !DILocation(line: 603, column: 50, scope: !947)
!1471 = !DILocation(line: 603, column: 50, scope: !947, atomGroup: 126, atomRank: 2)
!1472 = !DILocation(line: 603, column: 50, scope: !947, atomGroup: 126, atomRank: 1)
!1473 = !DILocation(line: 603, column: 54, scope: !947)
!1474 = !DILocation(line: 603, column: 66, scope: !947)
!1475 = !DILocation(line: 603, column: 70, scope: !947)
!1476 = !DILocation(line: 603, column: 70, scope: !947, atomGroup: 127, atomRank: 2)
!1477 = !DILocation(line: 603, column: 70, scope: !947, atomGroup: 127, atomRank: 1)
!1478 = !DILocation(line: 604, column: 9, scope: !947, atomGroup: 128, atomRank: 1)
!1479 = !DILocation(line: 611, column: 21, scope: !947)
!1480 = !DILocation(line: 611, column: 29, scope: !947, atomGroup: 129, atomRank: 1)
!1481 = !DILocation(line: 611, column: 36, scope: !947)
!1482 = !DILocation(line: 611, column: 48, scope: !947)
!1483 = !DILocation(line: 611, column: 57, scope: !947)
!1484 = !DILocation(line: 611, column: 57, scope: !947, atomGroup: 130, atomRank: 2)
!1485 = !DILocation(line: 611, column: 57, scope: !947, atomGroup: 130, atomRank: 1)
!1486 = !DILocation(line: 611, column: 84, scope: !947)
!1487 = !DILocation(line: 611, column: 96, scope: !947)
!1488 = !DILocation(line: 611, column: 119, scope: !947)
!1489 = !DILocation(line: 611, column: 142, scope: !947)
!1490 = !DILocation(line: 611, column: 61, scope: !947)
!1491 = !DILocation(line: 611, column: 154, scope: !947)
!1492 = !DILocation(line: 611, column: 166, scope: !947)
!1493 = !DILocation(line: 611, column: 170, scope: !947)
!1494 = !DILocation(line: 611, column: 170, scope: !947, atomGroup: 131, atomRank: 2)
!1495 = !DILocation(line: 611, column: 170, scope: !947, atomGroup: 131, atomRank: 1)
!1496 = !DILocation(line: 612, column: 9, scope: !947, atomGroup: 132, atomRank: 1)
!1497 = !DILocation(line: 623, column: 13, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !947, file: !38, line: 623, column: 13)
!1499 = !DILocation(line: 623, column: 30, scope: !1498, atomGroup: 133, atomRank: 2)
!1500 = !DILocation(line: 623, column: 30, scope: !1498, atomGroup: 133, atomRank: 1)
!1501 = !DILocation(line: 623, column: 38, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1498, file: !38, line: 623, column: 36)
!1503 = !DILocation(line: 623, column: 50, scope: !1502)
!1504 = !DILocation(line: 623, column: 54, scope: !1502)
!1505 = !DILocation(line: 623, column: 54, scope: !1502, atomGroup: 134, atomRank: 2)
!1506 = !DILocation(line: 623, column: 54, scope: !1502, atomGroup: 134, atomRank: 1)
!1507 = !DILocation(line: 623, column: 58, scope: !1502)
!1508 = !DILocation(line: 623, column: 77, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1498, file: !38, line: 623, column: 69)
!1510 = !DILocation(line: 623, column: 89, scope: !1509)
!1511 = !DILocation(line: 623, column: 89, scope: !1509, atomGroup: 135, atomRank: 2)
!1512 = !DILocation(line: 623, column: 89, scope: !1509, atomGroup: 135, atomRank: 1)
!1513 = !DILocation(line: 623, column: 100, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1509, file: !38, line: 623, column: 98)
!1515 = !DILocation(line: 623, column: 112, scope: !1514)
!1516 = !DILocation(line: 623, column: 116, scope: !1514)
!1517 = !DILocation(line: 623, column: 116, scope: !1514, atomGroup: 136, atomRank: 2)
!1518 = !DILocation(line: 623, column: 116, scope: !1514, atomGroup: 136, atomRank: 1)
!1519 = !DILocation(line: 623, column: 120, scope: !1514)
!1520 = !DILocation(line: 623, column: 138, scope: !1514)
!1521 = !DILocation(line: 626, column: 9, scope: !947)
!1522 = !DILocation(line: 627, column: 9, scope: !947)
!1523 = !DILocation(line: 627, column: 21, scope: !947)
!1524 = !DILocation(line: 627, column: 25, scope: !947)
!1525 = !DILocation(line: 627, column: 25, scope: !947, atomGroup: 138, atomRank: 2)
!1526 = !DILocation(line: 627, column: 25, scope: !947, atomGroup: 138, atomRank: 1)
!1527 = !DILocation(line: 628, column: 9, scope: !947, atomGroup: 139, atomRank: 1)
!1528 = !DILocation(line: 630, column: 9, scope: !947)
!1529 = !DILocation(line: 631, column: 9, scope: !947)
!1530 = !DILocation(line: 631, column: 21, scope: !947)
!1531 = !DILocation(line: 631, column: 25, scope: !947)
!1532 = !DILocation(line: 631, column: 25, scope: !947, atomGroup: 140, atomRank: 2)
!1533 = !DILocation(line: 631, column: 25, scope: !947, atomGroup: 140, atomRank: 1)
!1534 = !DILocation(line: 632, column: 9, scope: !947, atomGroup: 141, atomRank: 1)
!1535 = !DILocation(line: 634, column: 9, scope: !947)
!1536 = !DILocation(line: 635, column: 9, scope: !947)
!1537 = !DILocation(line: 635, column: 21, scope: !947)
!1538 = !DILocation(line: 635, column: 26, scope: !947, atomGroup: 142, atomRank: 1)
!1539 = !DILocation(line: 636, column: 9, scope: !947, atomGroup: 143, atomRank: 1)
!1540 = !DILocation(line: 639, column: 21, scope: !947)
!1541 = !DILocation(line: 639, column: 29, scope: !947, atomGroup: 144, atomRank: 1)
!1542 = !DILocation(line: 639, column: 60, scope: !947)
!1543 = !DILocation(line: 639, column: 72, scope: !947)
!1544 = !DILocation(line: 639, column: 72, scope: !947, atomGroup: 145, atomRank: 2)
!1545 = !DILocation(line: 639, column: 48, scope: !947)
!1546 = !DILocation(line: 639, column: 58, scope: !947, atomGroup: 145, atomRank: 1)
!1547 = !DILocation(line: 639, column: 105, scope: !947)
!1548 = !DILocation(line: 639, column: 117, scope: !947)
!1549 = !DILocation(line: 639, column: 140, scope: !947)
!1550 = !DILocation(line: 639, column: 163, scope: !947)
!1551 = !DILocation(line: 639, column: 82, scope: !947)
!1552 = !DILocation(line: 639, column: 175, scope: !947)
!1553 = !DILocation(line: 639, column: 187, scope: !947)
!1554 = !DILocation(line: 639, column: 191, scope: !947)
!1555 = !DILocation(line: 639, column: 191, scope: !947, atomGroup: 146, atomRank: 2)
!1556 = !DILocation(line: 639, column: 191, scope: !947, atomGroup: 146, atomRank: 1)
!1557 = !DILocation(line: 640, column: 9, scope: !947, atomGroup: 147, atomRank: 1)
!1558 = !DILocation(line: 643, column: 21, scope: !947)
!1559 = !DILocation(line: 643, column: 29, scope: !947, atomGroup: 148, atomRank: 1)
!1560 = !DILocation(line: 643, column: 36, scope: !947)
!1561 = !DILocation(line: 643, column: 48, scope: !947)
!1562 = !DILocation(line: 643, column: 57, scope: !947)
!1563 = !DILocation(line: 643, column: 57, scope: !947, atomGroup: 149, atomRank: 2)
!1564 = !DILocation(line: 643, column: 57, scope: !947, atomGroup: 149, atomRank: 1)
!1565 = !DILocation(line: 643, column: 84, scope: !947)
!1566 = !DILocation(line: 643, column: 96, scope: !947)
!1567 = !DILocation(line: 643, column: 119, scope: !947)
!1568 = !DILocation(line: 643, column: 142, scope: !947)
!1569 = !DILocation(line: 643, column: 61, scope: !947)
!1570 = !DILocation(line: 643, column: 154, scope: !947)
!1571 = !DILocation(line: 643, column: 166, scope: !947)
!1572 = !DILocation(line: 643, column: 170, scope: !947)
!1573 = !DILocation(line: 643, column: 170, scope: !947, atomGroup: 150, atomRank: 2)
!1574 = !DILocation(line: 643, column: 170, scope: !947, atomGroup: 150, atomRank: 1)
!1575 = !DILocation(line: 644, column: 9, scope: !947, atomGroup: 151, atomRank: 1)
!1576 = !DILocation(line: 652, column: 21, scope: !947)
!1577 = !DILocation(line: 652, column: 29, scope: !947, atomGroup: 152, atomRank: 1)
!1578 = !DILocation(line: 652, column: 36, scope: !947)
!1579 = !DILocation(line: 652, column: 48, scope: !947)
!1580 = !DILocation(line: 652, column: 57, scope: !947)
!1581 = !DILocation(line: 652, column: 57, scope: !947, atomGroup: 153, atomRank: 2)
!1582 = !DILocation(line: 652, column: 57, scope: !947, atomGroup: 153, atomRank: 1)
!1583 = !DILocation(line: 652, column: 84, scope: !947)
!1584 = !DILocation(line: 652, column: 96, scope: !947)
!1585 = !DILocation(line: 652, column: 119, scope: !947)
!1586 = !DILocation(line: 652, column: 142, scope: !947)
!1587 = !DILocation(line: 652, column: 61, scope: !947)
!1588 = !DILocation(line: 652, column: 154, scope: !947)
!1589 = !DILocation(line: 652, column: 166, scope: !947)
!1590 = !DILocation(line: 652, column: 170, scope: !947)
!1591 = !DILocation(line: 652, column: 170, scope: !947, atomGroup: 154, atomRank: 2)
!1592 = !DILocation(line: 652, column: 170, scope: !947, atomGroup: 154, atomRank: 1)
!1593 = !DILocation(line: 653, column: 9, scope: !947, atomGroup: 155, atomRank: 1)
!1594 = !DILocation(line: 664, column: 13, scope: !1595)
!1595 = distinct !DILexicalBlock(scope: !947, file: !38, line: 664, column: 13)
!1596 = !DILocation(line: 664, column: 30, scope: !1595, atomGroup: 156, atomRank: 2)
!1597 = !DILocation(line: 664, column: 30, scope: !1595, atomGroup: 156, atomRank: 1)
!1598 = !DILocation(line: 664, column: 38, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1595, file: !38, line: 664, column: 36)
!1600 = !DILocation(line: 664, column: 50, scope: !1599)
!1601 = !DILocation(line: 664, column: 54, scope: !1599)
!1602 = !DILocation(line: 664, column: 54, scope: !1599, atomGroup: 157, atomRank: 2)
!1603 = !DILocation(line: 664, column: 54, scope: !1599, atomGroup: 157, atomRank: 1)
!1604 = !DILocation(line: 664, column: 58, scope: !1599)
!1605 = !DILocation(line: 664, column: 77, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1595, file: !38, line: 664, column: 69)
!1607 = !DILocation(line: 664, column: 89, scope: !1606)
!1608 = !DILocation(line: 664, column: 89, scope: !1606, atomGroup: 158, atomRank: 2)
!1609 = !DILocation(line: 664, column: 89, scope: !1606, atomGroup: 158, atomRank: 1)
!1610 = !DILocation(line: 664, column: 100, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1606, file: !38, line: 664, column: 98)
!1612 = !DILocation(line: 664, column: 112, scope: !1611)
!1613 = !DILocation(line: 664, column: 116, scope: !1611)
!1614 = !DILocation(line: 664, column: 116, scope: !1611, atomGroup: 159, atomRank: 2)
!1615 = !DILocation(line: 664, column: 116, scope: !1611, atomGroup: 159, atomRank: 1)
!1616 = !DILocation(line: 664, column: 120, scope: !1611)
!1617 = !DILocation(line: 664, column: 138, scope: !1611)
!1618 = !DILocation(line: 667, column: 9, scope: !947)
!1619 = !DILocation(line: 668, column: 9, scope: !947)
!1620 = !DILocation(line: 669, column: 9, scope: !947)
!1621 = !DILocation(line: 669, column: 21, scope: !947)
!1622 = !DILocation(line: 669, column: 25, scope: !947)
!1623 = !DILocation(line: 669, column: 25, scope: !947, atomGroup: 161, atomRank: 2)
!1624 = !DILocation(line: 669, column: 25, scope: !947, atomGroup: 161, atomRank: 1)
!1625 = !DILocation(line: 670, column: 9, scope: !947, atomGroup: 162, atomRank: 1)
!1626 = !DILocation(line: 673, column: 21, scope: !947)
!1627 = !DILocation(line: 673, column: 29, scope: !947, atomGroup: 163, atomRank: 1)
!1628 = !DILocation(line: 673, column: 60, scope: !947)
!1629 = !DILocation(line: 673, column: 72, scope: !947)
!1630 = !DILocation(line: 673, column: 72, scope: !947, atomGroup: 164, atomRank: 2)
!1631 = !DILocation(line: 673, column: 48, scope: !947)
!1632 = !DILocation(line: 673, column: 58, scope: !947, atomGroup: 164, atomRank: 1)
!1633 = !DILocation(line: 673, column: 105, scope: !947)
!1634 = !DILocation(line: 673, column: 117, scope: !947)
!1635 = !DILocation(line: 673, column: 140, scope: !947)
!1636 = !DILocation(line: 673, column: 163, scope: !947)
!1637 = !DILocation(line: 673, column: 82, scope: !947)
!1638 = !DILocation(line: 673, column: 175, scope: !947)
!1639 = !DILocation(line: 673, column: 187, scope: !947)
!1640 = !DILocation(line: 673, column: 191, scope: !947)
!1641 = !DILocation(line: 673, column: 191, scope: !947, atomGroup: 165, atomRank: 2)
!1642 = !DILocation(line: 673, column: 191, scope: !947, atomGroup: 165, atomRank: 1)
!1643 = !DILocation(line: 674, column: 9, scope: !947, atomGroup: 166, atomRank: 1)
!1644 = !DILocation(line: 677, column: 21, scope: !947)
!1645 = !DILocation(line: 677, column: 29, scope: !947, atomGroup: 167, atomRank: 1)
!1646 = !DILocation(line: 677, column: 36, scope: !947)
!1647 = !DILocation(line: 677, column: 48, scope: !947)
!1648 = !DILocation(line: 677, column: 57, scope: !947)
!1649 = !DILocation(line: 677, column: 57, scope: !947, atomGroup: 168, atomRank: 2)
!1650 = !DILocation(line: 677, column: 57, scope: !947, atomGroup: 168, atomRank: 1)
!1651 = !DILocation(line: 677, column: 84, scope: !947)
!1652 = !DILocation(line: 677, column: 96, scope: !947)
!1653 = !DILocation(line: 677, column: 119, scope: !947)
!1654 = !DILocation(line: 677, column: 142, scope: !947)
!1655 = !DILocation(line: 677, column: 61, scope: !947)
!1656 = !DILocation(line: 677, column: 154, scope: !947)
!1657 = !DILocation(line: 677, column: 166, scope: !947)
!1658 = !DILocation(line: 677, column: 170, scope: !947)
!1659 = !DILocation(line: 677, column: 170, scope: !947, atomGroup: 169, atomRank: 2)
!1660 = !DILocation(line: 677, column: 170, scope: !947, atomGroup: 169, atomRank: 1)
!1661 = !DILocation(line: 678, column: 9, scope: !947, atomGroup: 170, atomRank: 1)
!1662 = !DILocation(line: 682, column: 21, scope: !947)
!1663 = !DILocation(line: 682, column: 29, scope: !947, atomGroup: 171, atomRank: 1)
!1664 = !DILocation(line: 682, column: 36, scope: !947)
!1665 = !DILocation(line: 682, column: 48, scope: !947)
!1666 = !DILocation(line: 682, column: 57, scope: !947)
!1667 = !DILocation(line: 682, column: 57, scope: !947, atomGroup: 172, atomRank: 2)
!1668 = !DILocation(line: 682, column: 57, scope: !947, atomGroup: 172, atomRank: 1)
!1669 = !DILocation(line: 682, column: 84, scope: !947)
!1670 = !DILocation(line: 682, column: 96, scope: !947)
!1671 = !DILocation(line: 682, column: 119, scope: !947)
!1672 = !DILocation(line: 682, column: 142, scope: !947)
!1673 = !DILocation(line: 682, column: 61, scope: !947)
!1674 = !DILocation(line: 682, column: 154, scope: !947)
!1675 = !DILocation(line: 682, column: 166, scope: !947)
!1676 = !DILocation(line: 682, column: 170, scope: !947)
!1677 = !DILocation(line: 682, column: 170, scope: !947, atomGroup: 173, atomRank: 2)
!1678 = !DILocation(line: 682, column: 170, scope: !947, atomGroup: 173, atomRank: 1)
!1679 = !DILocation(line: 683, column: 9, scope: !947, atomGroup: 174, atomRank: 1)
!1680 = !DILocation(line: 690, column: 13, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !947, file: !38, line: 690, column: 13)
!1682 = !DILocation(line: 690, column: 30, scope: !1681, atomGroup: 175, atomRank: 2)
!1683 = !DILocation(line: 690, column: 30, scope: !1681, atomGroup: 175, atomRank: 1)
!1684 = !DILocation(line: 690, column: 38, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1681, file: !38, line: 690, column: 36)
!1686 = !DILocation(line: 690, column: 50, scope: !1685)
!1687 = !DILocation(line: 690, column: 54, scope: !1685)
!1688 = !DILocation(line: 690, column: 54, scope: !1685, atomGroup: 176, atomRank: 2)
!1689 = !DILocation(line: 690, column: 54, scope: !1685, atomGroup: 176, atomRank: 1)
!1690 = !DILocation(line: 690, column: 58, scope: !1685)
!1691 = !DILocation(line: 690, column: 77, scope: !1692)
!1692 = distinct !DILexicalBlock(scope: !1681, file: !38, line: 690, column: 69)
!1693 = !DILocation(line: 690, column: 89, scope: !1692)
!1694 = !DILocation(line: 690, column: 89, scope: !1692, atomGroup: 177, atomRank: 2)
!1695 = !DILocation(line: 690, column: 89, scope: !1692, atomGroup: 177, atomRank: 1)
!1696 = !DILocation(line: 690, column: 100, scope: !1697)
!1697 = distinct !DILexicalBlock(scope: !1692, file: !38, line: 690, column: 98)
!1698 = !DILocation(line: 690, column: 112, scope: !1697)
!1699 = !DILocation(line: 690, column: 116, scope: !1697)
!1700 = !DILocation(line: 690, column: 116, scope: !1697, atomGroup: 178, atomRank: 2)
!1701 = !DILocation(line: 690, column: 116, scope: !1697, atomGroup: 178, atomRank: 1)
!1702 = !DILocation(line: 690, column: 120, scope: !1697)
!1703 = !DILocation(line: 690, column: 138, scope: !1697)
!1704 = !DILocation(line: 693, column: 9, scope: !947)
!1705 = !DILocation(line: 694, column: 9, scope: !947)
!1706 = !DILocation(line: 694, column: 21, scope: !947)
!1707 = !DILocation(line: 694, column: 25, scope: !947)
!1708 = !DILocation(line: 694, column: 25, scope: !947, atomGroup: 180, atomRank: 2)
!1709 = !DILocation(line: 694, column: 25, scope: !947, atomGroup: 180, atomRank: 1)
!1710 = !DILocation(line: 695, column: 9, scope: !947, atomGroup: 181, atomRank: 1)
!1711 = !DILocation(line: 708, column: 34, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !947, file: !38, line: 708, column: 13)
!1713 = !DILocation(line: 708, column: 39, scope: !1712)
!1714 = !DILocation(line: 708, column: 39, scope: !1712, atomGroup: 182, atomRank: 2)
!1715 = !DILocation(line: 708, column: 39, scope: !1712, atomGroup: 182, atomRank: 1)
!1716 = !DILocation(line: 708, column: 62, scope: !1717, atomGroup: 183, atomRank: 2)
!1717 = distinct !DILexicalBlock(scope: !1712, file: !38, line: 708, column: 44)
!1718 = !DILocation(line: 708, column: 62, scope: !1717, atomGroup: 183, atomRank: 1)
!1719 = !DILocation(line: 708, column: 66, scope: !1717)
!1720 = !DILocation(line: 713, column: 9, scope: !947)
!1721 = !DILocation(line: 717, column: 9, scope: !947)
!1722 = !DILocation(line: 718, column: 9, scope: !947)
!1723 = !DILocation(line: 718, column: 21, scope: !947)
!1724 = !DILocation(line: 718, column: 26, scope: !947, atomGroup: 185, atomRank: 1)
!1725 = !DILocation(line: 719, column: 9, scope: !947, atomGroup: 186, atomRank: 1)
!1726 = !DILocation(line: 721, column: 21, scope: !947)
!1727 = !DILocation(line: 721, column: 28, scope: !947, atomGroup: 187, atomRank: 1)
!1728 = !DILocation(line: 722, column: 33, scope: !947)
!1729 = !DILocation(line: 722, column: 45, scope: !947)
!1730 = !DILocation(line: 722, column: 63, scope: !947)
!1731 = !DILocation(line: 722, column: 72, scope: !947)
!1732 = !DILocation(line: 722, column: 78, scope: !947)
!1733 = !DILocation(line: 722, column: 94, scope: !947, atomGroup: 188, atomRank: 2)
!1734 = !DILocation(line: 722, column: 21, scope: !947)
!1735 = !DILocation(line: 722, column: 31, scope: !947, atomGroup: 188, atomRank: 1)
!1736 = !DILocation(line: 723, column: 9, scope: !947)
!1737 = !DILocation(line: 723, column: 21, scope: !947)
!1738 = !DILocation(line: 723, column: 30, scope: !947, atomGroup: 189, atomRank: 1)
!1739 = !DILocation(line: 724, column: 9, scope: !947)
!1740 = !DILocation(line: 724, column: 21, scope: !947)
!1741 = !DILocation(line: 724, column: 30, scope: !947, atomGroup: 190, atomRank: 1)
!1742 = !DILocation(line: 725, column: 9, scope: !947)
!1743 = !DILocation(line: 725, column: 21, scope: !947)
!1744 = !DILocation(line: 725, column: 25, scope: !947)
!1745 = !DILocation(line: 725, column: 25, scope: !947, atomGroup: 191, atomRank: 2)
!1746 = !DILocation(line: 725, column: 25, scope: !947, atomGroup: 191, atomRank: 1)
!1747 = !DILocation(line: 726, column: 9, scope: !947, atomGroup: 192, atomRank: 1)
!1748 = !DILocation(line: 728, column: 34, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !947, file: !38, line: 728, column: 13)
!1750 = !DILocation(line: 728, column: 39, scope: !1749)
!1751 = !DILocation(line: 728, column: 39, scope: !1749, atomGroup: 193, atomRank: 2)
!1752 = !DILocation(line: 728, column: 39, scope: !1749, atomGroup: 193, atomRank: 1)
!1753 = !DILocation(line: 729, column: 25, scope: !1754)
!1754 = distinct !DILexicalBlock(scope: !1749, file: !38, line: 728, column: 44)
!1755 = !DILocation(line: 729, column: 31, scope: !1754)
!1756 = !DILocation(line: 729, column: 31, scope: !1754, atomGroup: 194, atomRank: 2)
!1757 = !DILocation(line: 729, column: 31, scope: !1754, atomGroup: 194, atomRank: 1)
!1758 = !DILocation(line: 730, column: 13, scope: !1754)
!1759 = !DILocation(line: 730, column: 25, scope: !1754)
!1760 = !DILocation(line: 730, column: 29, scope: !1754)
!1761 = !DILocation(line: 730, column: 29, scope: !1754, atomGroup: 195, atomRank: 2)
!1762 = !DILocation(line: 730, column: 29, scope: !1754, atomGroup: 195, atomRank: 1)
!1763 = !DILocation(line: 731, column: 9, scope: !1754)
!1764 = !DILocation(line: 734, column: 25, scope: !1765)
!1765 = distinct !DILexicalBlock(scope: !947, file: !38, line: 734, column: 13)
!1766 = !DILocation(line: 734, column: 43, scope: !1765)
!1767 = !DILocation(line: 734, column: 13, scope: !1765)
!1768 = !DILocation(line: 734, column: 52, scope: !1765)
!1769 = !DILocation(line: 734, column: 70, scope: !1765)
!1770 = !DILocation(line: 734, column: 95, scope: !1765)
!1771 = !DILocation(line: 734, column: 103, scope: !1765)
!1772 = !DILocation(line: 734, column: 103, scope: !1765, atomGroup: 197, atomRank: 2)
!1773 = !DILocation(line: 734, column: 103, scope: !1765, atomGroup: 197, atomRank: 1)
!1774 = !DILocation(line: 734, column: 80, scope: !1765, atomGroup: 198, atomRank: 2)
!1775 = !DILocation(line: 734, column: 80, scope: !1765, atomGroup: 198, atomRank: 1)
!1776 = !DILocation(line: 736, column: 36, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1765, file: !38, line: 734, column: 107)
!1778 = !DILocation(line: 736, column: 48, scope: !1777)
!1779 = !DILocation(line: 736, column: 66, scope: !1777)
!1780 = !DILocation(line: 736, column: 75, scope: !1777)
!1781 = !DILocation(line: 736, column: 94, scope: !1777)
!1782 = !DILocation(line: 736, column: 80, scope: !1777)
!1783 = !DILocation(line: 735, column: 13, scope: !1777)
!1784 = !DILocation(line: 737, column: 13, scope: !1777)
!1785 = !DILocation(line: 737, column: 25, scope: !1777)
!1786 = !DILocation(line: 737, column: 34, scope: !1777, atomGroup: 199, atomRank: 1)
!1787 = !DILocation(line: 738, column: 13, scope: !1777)
!1788 = !DILocation(line: 738, column: 25, scope: !1777)
!1789 = !DILocation(line: 738, column: 29, scope: !1777)
!1790 = !DILocation(line: 738, column: 29, scope: !1777, atomGroup: 200, atomRank: 2)
!1791 = !DILocation(line: 738, column: 29, scope: !1777, atomGroup: 200, atomRank: 1)
!1792 = !DILocation(line: 739, column: 9, scope: !1777)
!1793 = !DILocation(line: 742, column: 13, scope: !1794)
!1794 = distinct !DILexicalBlock(scope: !947, file: !38, line: 742, column: 13)
!1795 = !DILocation(line: 742, column: 30, scope: !1794, atomGroup: 202, atomRank: 2)
!1796 = !DILocation(line: 742, column: 30, scope: !1794, atomGroup: 202, atomRank: 1)
!1797 = !DILocation(line: 743, column: 17, scope: !1798)
!1798 = distinct !DILexicalBlock(scope: !1799, file: !38, line: 743, column: 17)
!1799 = distinct !DILexicalBlock(scope: !1794, file: !38, line: 742, column: 36)
!1800 = !DILocation(line: 743, column: 29, scope: !1798)
!1801 = !DILocation(line: 743, column: 47, scope: !1798)
!1802 = !DILocation(line: 743, column: 56, scope: !1798)
!1803 = !DILocation(line: 743, column: 79, scope: !1798)
!1804 = !DILocation(line: 743, column: 65, scope: !1798)
!1805 = !DILocation(line: 743, column: 65, scope: !1798, atomGroup: 203, atomRank: 2)
!1806 = !DILocation(line: 743, column: 65, scope: !1798, atomGroup: 203, atomRank: 1)
!1807 = !DILocation(line: 743, column: 62, scope: !1798, atomGroup: 204, atomRank: 2)
!1808 = !DILocation(line: 0, scope: !1798)
!1809 = !DILocation(line: 743, column: 62, scope: !1798, atomGroup: 204, atomRank: 1)
!1810 = !DILocation(line: 744, column: 33, scope: !1811, atomGroup: 205, atomRank: 2)
!1811 = distinct !DILexicalBlock(scope: !1798, file: !38, line: 743, column: 89)
!1812 = !DILocation(line: 744, column: 33, scope: !1811, atomGroup: 205, atomRank: 1)
!1813 = !DILocation(line: 745, column: 13, scope: !1811)
!1814 = !DILocation(line: 746, column: 33, scope: !1815, atomGroup: 206, atomRank: 2)
!1815 = distinct !DILexicalBlock(scope: !1798, file: !38, line: 745, column: 20)
!1816 = !DILocation(line: 746, column: 33, scope: !1815, atomGroup: 206, atomRank: 1)
!1817 = !DILocation(line: 748, column: 28, scope: !1818)
!1818 = distinct !DILexicalBlock(scope: !1794, file: !38, line: 748, column: 20)
!1819 = !DILocation(line: 748, column: 40, scope: !1818)
!1820 = !DILocation(line: 748, column: 40, scope: !1818, atomGroup: 207, atomRank: 2)
!1821 = !DILocation(line: 748, column: 40, scope: !1818, atomGroup: 207, atomRank: 1)
!1822 = !DILocation(line: 749, column: 13, scope: !1823)
!1823 = distinct !DILexicalBlock(scope: !1818, file: !38, line: 748, column: 50)
!1824 = !DILocation(line: 749, column: 25, scope: !1823)
!1825 = !DILocation(line: 749, column: 30, scope: !1823, atomGroup: 208, atomRank: 1)
!1826 = !DILocation(line: 750, column: 13, scope: !1823)
!1827 = !DILocation(line: 751, column: 9, scope: !1823)
!1828 = !DILocation(line: 754, column: 26, scope: !947, atomGroup: 210, atomRank: 1)
!1829 = !DILocation(line: 755, column: 9, scope: !947, atomGroup: 211, atomRank: 1)
!1830 = !DILocation(line: 757, column: 26, scope: !947, atomGroup: 212, atomRank: 1)
!1831 = !DILocation(line: 758, column: 9, scope: !947)
!1832 = !DILocation(line: 758, column: 21, scope: !947)
!1833 = !DILocation(line: 758, column: 27, scope: !947)
!1834 = !DILocation(line: 758, column: 27, scope: !947, atomGroup: 213, atomRank: 2)
!1835 = !DILocation(line: 758, column: 27, scope: !947, atomGroup: 213, atomRank: 1)
!1836 = !DILocation(line: 759, column: 9, scope: !947)
!1837 = !DILocation(line: 759, column: 21, scope: !947)
!1838 = !DILocation(line: 759, column: 27, scope: !947)
!1839 = !DILocation(line: 759, column: 27, scope: !947, atomGroup: 214, atomRank: 2)
!1840 = !DILocation(line: 759, column: 27, scope: !947, atomGroup: 214, atomRank: 1)
!1841 = !DILocation(line: 760, column: 9, scope: !947)
!1842 = !DILocation(line: 760, column: 21, scope: !947)
!1843 = !DILocation(line: 760, column: 27, scope: !947, atomGroup: 215, atomRank: 1)
!1844 = !DILocation(line: 761, column: 9, scope: !947, atomGroup: 216, atomRank: 1)
!1845 = !DILocation(line: 763, column: 1, scope: !937, atomGroup: 217, atomRank: 1)
!1846 = !DISubprogram(name: "Flash_StepFrames", scope: !38, file: !38, line: 20, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1847 = !DISubprogram(name: "MsgWin_Close", scope: !14, file: !14, line: 120, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1848 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !1849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1849 = !DISubroutineType(types: !1850)
!1850 = !{null, !542, !19, !19}
!1851 = !DISubprogram(name: "Voice_GetStat", scope: !14, file: !14, line: 126, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1852 = !DISubroutineType(types: !1853)
!1853 = !{!19, !19}
!1854 = distinct !DISubprogram(name: "HistOutro_Run", scope: !38, file: !38, line: 766, type: !1852, scopeLine: 766, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1855, keyInstructions: true)
!1855 = !{!1856, !1857}
!1856 = !DILocalVariable(name: "section", arg: 1, scope: !1854, file: !38, line: 766, type: !19)
!1857 = !DILocalVariable(name: "result", scope: !1854, file: !38, line: 767, type: !19)
!1858 = distinct !DIAssignID()
!1859 = !DILocation(line: 0, scope: !1854)
!1860 = distinct !DIAssignID()
!1861 = !DILocation(line: 769, column: 5, scope: !1854)
!1862 = !DILocation(line: 770, column: 5, scope: !1854)
!1863 = !DILocation(line: 771, column: 5, scope: !1854)
!1864 = !DILocation(line: 772, column: 9, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1854, file: !38, line: 771, column: 15)
!1866 = !DILocation(line: 773, column: 9, scope: !1865)
!1867 = !DILocation(line: 774, column: 9, scope: !1865)
!1868 = !DILocation(line: 775, column: 9, scope: !1865)
!1869 = !DILocation(line: 776, column: 15, scope: !1870)
!1870 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 776, column: 13)
!1871 = !DILocation(line: 776, column: 26, scope: !1870)
!1872 = !DILocation(line: 776, column: 32, scope: !1870)
!1873 = !DILocation(line: 776, column: 32, scope: !1870, atomGroup: 2, atomRank: 2)
!1874 = !DILocation(line: 776, column: 13, scope: !1870, atomGroup: 2, atomRank: 1)
!1875 = !DILocation(line: 777, column: 13, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1870, file: !38, line: 776, column: 42)
!1877 = !DILocation(line: 778, column: 13, scope: !1876)
!1878 = !DILocation(line: 779, column: 9, scope: !1876)
!1879 = !DILocation(line: 780, column: 9, scope: !1865)
!1880 = !DILocation(line: 781, column: 9, scope: !1865)
!1881 = !DILocation(line: 782, column: 9, scope: !1865)
!1882 = !DILocation(line: 783, column: 9, scope: !1865)
!1883 = !DILocation(line: 784, column: 9, scope: !1865)
!1884 = !DILocation(line: 785, column: 13, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 785, column: 13)
!1886 = !DILocation(line: 785, column: 24, scope: !1885)
!1887 = !DILocation(line: 785, column: 30, scope: !1885)
!1888 = !DILocation(line: 785, column: 30, scope: !1885, atomGroup: 3, atomRank: 2)
!1889 = !DILocation(line: 785, column: 30, scope: !1885, atomGroup: 3, atomRank: 1)
!1890 = !DILocation(line: 788, column: 13, scope: !1891)
!1891 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 788, column: 13)
!1892 = !DILocation(line: 788, column: 13, scope: !1891, atomGroup: 5, atomRank: 2)
!1893 = !DILocation(line: 788, column: 13, scope: !1891, atomGroup: 5, atomRank: 1)
!1894 = !DILocation(line: 789, column: 19, scope: !1895)
!1895 = distinct !DILexicalBlock(scope: !1896, file: !38, line: 789, column: 17)
!1896 = distinct !DILexicalBlock(scope: !1891, file: !38, line: 788, column: 35)
!1897 = !DILocation(line: 789, column: 31, scope: !1895)
!1898 = !DILocation(line: 789, column: 37, scope: !1895)
!1899 = !DILocation(line: 789, column: 37, scope: !1895, atomGroup: 6, atomRank: 2)
!1900 = !DILocation(line: 789, column: 42, scope: !1895, atomGroup: 6, atomRank: 1)
!1901 = !DILocation(line: 789, column: 67, scope: !1895)
!1902 = !DILocation(line: 789, column: 73, scope: !1895)
!1903 = !DILocation(line: 789, column: 73, scope: !1895, atomGroup: 7, atomRank: 2)
!1904 = !DILocation(line: 789, column: 42, scope: !1895, atomGroup: 7, atomRank: 1)
!1905 = !DILocation(line: 790, column: 35, scope: !1906, atomGroup: 8, atomRank: 2)
!1906 = distinct !DILexicalBlock(scope: !1895, file: !38, line: 789, column: 79)
!1907 = !DILocation(line: 790, column: 35, scope: !1906, atomGroup: 8, atomRank: 1)
!1908 = !DILocation(line: 791, column: 17, scope: !1906)
!1909 = !DILocation(line: 791, column: 29, scope: !1906)
!1910 = !DILocation(line: 791, column: 34, scope: !1906, atomGroup: 9, atomRank: 1)
!1911 = !DILocation(line: 792, column: 13, scope: !1906)
!1912 = !DILocation(line: 794, column: 13, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 794, column: 13)
!1914 = !DILocation(line: 794, column: 13, scope: !1913, atomGroup: 10, atomRank: 2)
!1915 = !DILocation(line: 794, column: 13, scope: !1913, atomGroup: 10, atomRank: 1)
!1916 = !DILocation(line: 795, column: 13, scope: !1917)
!1917 = distinct !DILexicalBlock(scope: !1913, file: !38, line: 794, column: 38)
!1918 = !DILocation(line: 796, column: 13, scope: !1917)
!1919 = !DILocation(line: 797, column: 13, scope: !1917)
!1920 = !DILocation(line: 798, column: 13, scope: !1917, atomGroup: 11, atomRank: 1)
!1921 = !DILocation(line: 800, column: 13, scope: !1922)
!1922 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 800, column: 13)
!1923 = !DILocation(line: 800, column: 13, scope: !1922, atomGroup: 12, atomRank: 2)
!1924 = !DILocation(line: 800, column: 13, scope: !1922, atomGroup: 12, atomRank: 1)
!1925 = !DILocation(line: 803, column: 13, scope: !1926)
!1926 = distinct !DILexicalBlock(scope: !1865, file: !38, line: 803, column: 13)
!1927 = !DILocation(line: 803, column: 25, scope: !1926)
!1928 = !DILocation(line: 803, column: 31, scope: !1926)
!1929 = !DILocation(line: 803, column: 31, scope: !1926, atomGroup: 14, atomRank: 2)
!1930 = !DILocation(line: 803, column: 31, scope: !1926, atomGroup: 14, atomRank: 1)
!1931 = !DILocation(line: 804, column: 31, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1933, file: !38, line: 804, column: 17)
!1933 = distinct !DILexicalBlock(scope: !1926, file: !38, line: 803, column: 36)
!1934 = !DILocation(line: 804, column: 17, scope: !1932)
!1935 = !DILocation(line: 804, column: 17, scope: !1932, atomGroup: 15, atomRank: 2)
!1936 = !DILocation(line: 804, column: 17, scope: !1932, atomGroup: 15, atomRank: 1)
!1937 = !DILocation(line: 804, column: 37, scope: !1932, atomGroup: 16, atomRank: 2)
!1938 = !DILocation(line: 804, column: 37, scope: !1932, atomGroup: 16, atomRank: 1)
!1939 = !DILocation(line: 805, column: 17, scope: !1940)
!1940 = distinct !DILexicalBlock(scope: !1932, file: !38, line: 804, column: 44)
!1941 = !DILocation(line: 806, column: 13, scope: !1940)
!1942 = !DILocation(line: 807, column: 32, scope: !1943)
!1943 = distinct !DILexicalBlock(scope: !1926, file: !38, line: 807, column: 20)
!1944 = !DILocation(line: 807, column: 37, scope: !1943, atomGroup: 17, atomRank: 2)
!1945 = !DILocation(line: 807, column: 37, scope: !1943, atomGroup: 17, atomRank: 1)
!1946 = !DILocation(line: 808, column: 13, scope: !1947)
!1947 = distinct !DILexicalBlock(scope: !1943, file: !38, line: 807, column: 43)
!1948 = !DILocation(line: 809, column: 9, scope: !1947)
!1949 = !DILocation(line: 811, column: 9, scope: !1950)
!1950 = distinct !DILexicalBlock(scope: !1854, file: !38, line: 811, column: 9)
!1951 = !DILocation(line: 811, column: 20, scope: !1950)
!1952 = !DILocation(line: 811, column: 28, scope: !1950, atomGroup: 18, atomRank: 2)
!1953 = !DILocation(line: 811, column: 33, scope: !1950, atomGroup: 18, atomRank: 1)
!1954 = !DILocation(line: 811, column: 38, scope: !1950)
!1955 = !DILocation(line: 811, column: 57, scope: !1950)
!1956 = !DILocation(line: 811, column: 63, scope: !1950)
!1957 = !DILocation(line: 811, column: 63, scope: !1950, atomGroup: 19, atomRank: 2)
!1958 = !DILocation(line: 811, column: 33, scope: !1950, atomGroup: 19, atomRank: 1)
!1959 = distinct !DIAssignID()
!1960 = !DILocation(line: 0, scope: !1950)
!1961 = !DILocation(line: 816, column: 5, scope: !1854)
!1962 = !DILocation(line: 817, column: 5, scope: !1854)
!1963 = !DILocation(line: 818, column: 5, scope: !1854, atomGroup: 23, atomRank: 1)
!1964 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 139, type: !1965, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1965 = !DISubroutineType(types: !1966)
!1966 = !{null, !19, !19, !19, !19}
!1967 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1968 = !DISubprogram(name: "Pad_Update", scope: !1969, file: !1969, line: 145, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1969 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!1970 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1971 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 141, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1972 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 142, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1973 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1974 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1975 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1976 = !DISubprogram(name: "ColorFade_IsInDone", scope: !14, file: !14, line: 143, type: !1977, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1977 = !DISubroutineType(types: !1978)
!1978 = !{!19}
!1979 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !14, file: !14, line: 145, type: !1977, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1980 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1981 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1982 = !DISubprogram(name: "StreamSe_FadeOutStep", scope: !38, file: !38, line: 22, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1983 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !14, file: !14, line: 144, type: !1977, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1984 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 140, type: !1965, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1985 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = distinct !DISubprogram(name: "Hist_Main", scope: !38, file: !38, line: 832, type: !1977, scopeLine: 832, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1987, keyInstructions: true)
!1987 = !{!1988, !1989, !1990, !1991}
!1988 = !DILocalVariable(name: "done", scope: !1986, file: !38, line: 833, type: !19)
!1989 = !DILocalVariable(name: "result", scope: !1986, file: !38, line: 834, type: !19)
!1990 = !DILocalVariable(name: "r", scope: !1986, file: !38, line: 835, type: !19)
!1991 = !DILocalVariable(name: "played", scope: !1986, file: !38, line: 836, type: !19)
!1992 = !DILocation(line: 0, scope: !1986)
!1993 = !DILocation(line: 838, column: 9, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1986, file: !38, line: 838, column: 9)
!1995 = !DILocation(line: 838, column: 19, scope: !1994, atomGroup: 3, atomRank: 2)
!1996 = !DILocation(line: 838, column: 19, scope: !1994, atomGroup: 3, atomRank: 1)
!1997 = !DILocation(line: 838, column: 53, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1994, file: !38, line: 838, column: 25)
!1999 = !DILocation(line: 838, column: 64, scope: !1998)
!2000 = !DILocation(line: 838, column: 73, scope: !1998)
!2001 = !DILocation(line: 838, column: 39, scope: !1998, atomGroup: 4, atomRank: 3)
!2002 = !DILocation(line: 838, column: 39, scope: !1998, atomGroup: 4, atomRank: 2)
!2003 = !DILocation(line: 838, column: 37, scope: !1998, atomGroup: 4, atomRank: 1)
!2004 = !DILocation(line: 838, column: 87, scope: !1998)
!2005 = !DILocation(line: 839, column: 5, scope: !1986)
!2006 = !DILocation(line: 840, column: 17, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !1986, file: !38, line: 839, column: 8)
!2008 = !DILocation(line: 840, column: 28, scope: !2007)
!2009 = !DILocation(line: 840, column: 28, scope: !2007, atomGroup: 5, atomRank: 2)
!2010 = !DILocation(line: 840, column: 9, scope: !2007, atomGroup: 5, atomRank: 1)
!2011 = !DILocation(line: 842, column: 13, scope: !2012)
!2012 = distinct !DILexicalBlock(scope: !2007, file: !38, line: 840, column: 34)
!2013 = !DILocation(line: 843, column: 17, scope: !2012, atomGroup: 6, atomRank: 2)
!2014 = !DILocation(line: 844, column: 13, scope: !2012)
!2015 = !DILocation(line: 845, column: 35, scope: !2012)
!2016 = !DILocation(line: 845, column: 46, scope: !2012)
!2017 = !DILocation(line: 845, column: 46, scope: !2012, atomGroup: 7, atomRank: 2)
!2018 = !DILocation(line: 845, column: 24, scope: !2012)
!2019 = !DILocation(line: 845, column: 33, scope: !2012, atomGroup: 7, atomRank: 1)
!2020 = !DILocation(line: 846, column: 13, scope: !2012, atomGroup: 8, atomRank: 1)
!2021 = !DILocation(line: 848, column: 17, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 846, column: 24)
!2023 = !DILocation(line: 848, column: 28, scope: !2022)
!2024 = !DILocation(line: 848, column: 33, scope: !2022, atomGroup: 9, atomRank: 1)
!2025 = !DILocation(line: 851, column: 17, scope: !2022, atomGroup: 12, atomRank: 1)
!2026 = !DILocation(line: 853, column: 17, scope: !2022)
!2027 = !DILocation(line: 853, column: 28, scope: !2022)
!2028 = !DILocation(line: 853, column: 33, scope: !2022, atomGroup: 13, atomRank: 1)
!2029 = !DILocation(line: 854, column: 17, scope: !2022, atomGroup: 14, atomRank: 1)
!2030 = !DILocation(line: 856, column: 17, scope: !2022)
!2031 = !DILocation(line: 856, column: 28, scope: !2022)
!2032 = !DILocation(line: 856, column: 33, scope: !2022, atomGroup: 15, atomRank: 1)
!2033 = !DILocation(line: 857, column: 17, scope: !2022, atomGroup: 16, atomRank: 1)
!2034 = !DILocation(line: 861, column: 17, scope: !2035)
!2035 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 861, column: 17)
!2036 = !DILocation(line: 861, column: 17, scope: !2035, atomGroup: 18, atomRank: 2)
!2037 = !DILocation(line: 0, scope: !2035)
!2038 = !DILocation(line: 861, column: 17, scope: !2035, atomGroup: 18, atomRank: 1)
!2039 = !DILocation(line: 863, column: 33, scope: !2040, atomGroup: 19, atomRank: 1)
!2040 = distinct !DILexicalBlock(scope: !2035, file: !38, line: 861, column: 34)
!2041 = !DILocation(line: 865, column: 13, scope: !2040)
!2042 = !DILocation(line: 867, column: 33, scope: !2043, atomGroup: 21, atomRank: 1)
!2043 = distinct !DILexicalBlock(scope: !2035, file: !38, line: 865, column: 20)
!2044 = !DILocation(line: 872, column: 17, scope: !2012, atomGroup: 24, atomRank: 2)
!2045 = !DILocation(line: 0, scope: !2046)
!2046 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 873, column: 17)
!2047 = !DILocation(line: 873, column: 17, scope: !2046, atomGroup: 25, atomRank: 1)
!2048 = !DILocation(line: 878, column: 21, scope: !2049)
!2049 = distinct !DILexicalBlock(scope: !2050, file: !38, line: 876, column: 28)
!2050 = distinct !DILexicalBlock(scope: !2046, file: !38, line: 873, column: 20)
!2051 = !DILocation(line: 878, column: 32, scope: !2049)
!2052 = !DILocation(line: 878, column: 37, scope: !2049, atomGroup: 28, atomRank: 1)
!2053 = !DILocation(line: 879, column: 21, scope: !2049, atomGroup: 29, atomRank: 1)
!2054 = !DILocation(line: 881, column: 21, scope: !2049)
!2055 = !DILocation(line: 881, column: 32, scope: !2049)
!2056 = !DILocation(line: 881, column: 37, scope: !2049, atomGroup: 30, atomRank: 1)
!2057 = !DILocation(line: 882, column: 21, scope: !2049, atomGroup: 31, atomRank: 1)
!2058 = !DILocation(line: 886, column: 56, scope: !2059)
!2059 = distinct !DILexicalBlock(scope: !2046, file: !38, line: 884, column: 20)
!2060 = !DILocation(line: 886, column: 67, scope: !2059)
!2061 = !DILocation(line: 886, column: 72, scope: !2059, atomGroup: 33, atomRank: 1)
!2062 = !DILocation(line: 891, column: 17, scope: !2012, atomGroup: 36, atomRank: 2)
!2063 = !DILocation(line: 892, column: 13, scope: !2012)
!2064 = !DILocation(line: 893, column: 35, scope: !2012)
!2065 = !DILocation(line: 893, column: 46, scope: !2012)
!2066 = !DILocation(line: 893, column: 46, scope: !2012, atomGroup: 37, atomRank: 2)
!2067 = !DILocation(line: 893, column: 24, scope: !2012)
!2068 = !DILocation(line: 893, column: 33, scope: !2012, atomGroup: 37, atomRank: 1)
!2069 = !DILocation(line: 894, column: 13, scope: !2012, atomGroup: 38, atomRank: 1)
!2070 = !DILocation(line: 0, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 894, column: 24)
!2072 = !DILocation(line: 896, column: 33, scope: !2071, atomGroup: 39, atomRank: 1)
!2073 = !DILocation(line: 897, column: 17, scope: !2071, atomGroup: 40, atomRank: 1)
!2074 = !DILocation(line: 899, column: 33, scope: !2071, atomGroup: 41, atomRank: 1)
!2075 = !DILocation(line: 900, column: 17, scope: !2071, atomGroup: 42, atomRank: 1)
!2076 = !DILocation(line: 905, column: 17, scope: !2012, atomGroup: 45, atomRank: 2)
!2077 = !DILocation(line: 906, column: 13, scope: !2012)
!2078 = !DILocation(line: 907, column: 35, scope: !2012)
!2079 = !DILocation(line: 907, column: 46, scope: !2012)
!2080 = !DILocation(line: 907, column: 46, scope: !2012, atomGroup: 46, atomRank: 2)
!2081 = !DILocation(line: 907, column: 24, scope: !2012)
!2082 = !DILocation(line: 907, column: 33, scope: !2012, atomGroup: 46, atomRank: 1)
!2083 = !DILocation(line: 908, column: 13, scope: !2012, atomGroup: 47, atomRank: 1)
!2084 = !DILocation(line: 910, column: 17, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 908, column: 24)
!2086 = !DILocation(line: 910, column: 28, scope: !2085)
!2087 = !DILocation(line: 910, column: 33, scope: !2085, atomGroup: 48, atomRank: 1)
!2088 = !DILocation(line: 911, column: 17, scope: !2085, atomGroup: 49, atomRank: 1)
!2089 = !DILocation(line: 913, column: 17, scope: !2085)
!2090 = !DILocation(line: 913, column: 28, scope: !2085)
!2091 = !DILocation(line: 913, column: 33, scope: !2085, atomGroup: 50, atomRank: 1)
!2092 = !DILocation(line: 914, column: 17, scope: !2085, atomGroup: 51, atomRank: 1)
!2093 = !DILocation(line: 918, column: 18, scope: !2094)
!2094 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 918, column: 17)
!2095 = !DILocation(line: 918, column: 29, scope: !2094, atomGroup: 53, atomRank: 2)
!2096 = !DILocation(line: 918, column: 29, scope: !2094, atomGroup: 53, atomRank: 1)
!2097 = !DILocation(line: 918, column: 47, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2094, file: !38, line: 918, column: 35)
!2099 = !DILocation(line: 918, column: 37, scope: !2098)
!2100 = !DILocation(line: 918, column: 71, scope: !2098, atomGroup: 54, atomRank: 1)
!2101 = !DILocation(line: 918, column: 76, scope: !2098)
!2102 = !DILocation(line: 919, column: 13, scope: !2012)
!2103 = !DILocation(line: 920, column: 13, scope: !2012)
!2104 = !DILocation(line: 921, column: 13, scope: !2012)
!2105 = !DILocation(line: 922, column: 13, scope: !2012)
!2106 = !DILocation(line: 923, column: 13, scope: !2012)
!2107 = !DILocation(line: 923, column: 38, scope: !2012)
!2108 = !DILocation(line: 923, column: 38, scope: !2012, atomGroup: 55, atomRank: 2)
!2109 = !DILocation(line: 923, column: 38, scope: !2012, atomGroup: 55, atomRank: 1)
!2110 = !DILocation(line: 924, column: 13, scope: !2012)
!2111 = !DILocation(line: 924, column: 24, scope: !2012)
!2112 = !DILocation(line: 924, column: 32, scope: !2012)
!2113 = !DILocation(line: 924, column: 32, scope: !2012, atomGroup: 56, atomRank: 2)
!2114 = !DILocation(line: 924, column: 32, scope: !2012, atomGroup: 56, atomRank: 1)
!2115 = !DILocation(line: 925, column: 21, scope: !2012)
!2116 = !DILocation(line: 925, column: 32, scope: !2012)
!2117 = !DILocation(line: 925, column: 32, scope: !2012, atomGroup: 57, atomRank: 2)
!2118 = !DILocation(line: 925, column: 13, scope: !2012, atomGroup: 57, atomRank: 1)
!2119 = !DILocation(line: 927, column: 50, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 925, column: 42)
!2121 = !DILocation(line: 927, column: 50, scope: !2120, atomGroup: 58, atomRank: 2)
!2122 = !DILocation(line: 927, column: 37, scope: !2120, atomGroup: 58, atomRank: 1)
!2123 = !DILocation(line: 928, column: 17, scope: !2120, atomGroup: 60, atomRank: 1)
!2124 = !DILocation(line: 930, column: 17, scope: !2120)
!2125 = !DILocation(line: 930, column: 42, scope: !2120)
!2126 = !DILocation(line: 930, column: 42, scope: !2120, atomGroup: 61, atomRank: 2)
!2127 = !DILocation(line: 930, column: 42, scope: !2120, atomGroup: 61, atomRank: 1)
!2128 = !DILocation(line: 931, column: 39, scope: !2120)
!2129 = !DILocation(line: 931, column: 50, scope: !2120)
!2130 = !DILocation(line: 931, column: 50, scope: !2120, atomGroup: 62, atomRank: 2)
!2131 = !DILocation(line: 931, column: 28, scope: !2120)
!2132 = !DILocation(line: 931, column: 37, scope: !2120, atomGroup: 62, atomRank: 1)
!2133 = !DILocation(line: 932, column: 17, scope: !2120, atomGroup: 64, atomRank: 1)
!2134 = !DILocation(line: 0, scope: !2120)
!2135 = !DILocation(line: 934, column: 17, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2012, file: !38, line: 934, column: 17)
!2137 = !DILocation(line: 934, column: 27, scope: !2136, atomGroup: 65, atomRank: 2)
!2138 = !DILocation(line: 934, column: 27, scope: !2136, atomGroup: 65, atomRank: 1)
!2139 = !DILocation(line: 934, column: 61, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2136, file: !38, line: 934, column: 33)
!2141 = !DILocation(line: 934, column: 72, scope: !2140)
!2142 = !DILocation(line: 934, column: 81, scope: !2140)
!2143 = !DILocation(line: 934, column: 47, scope: !2140, atomGroup: 66, atomRank: 3)
!2144 = !DILocation(line: 934, column: 47, scope: !2140, atomGroup: 66, atomRank: 2)
!2145 = !DILocation(line: 934, column: 45, scope: !2140, atomGroup: 66, atomRank: 1)
!2146 = !DILocation(line: 934, column: 95, scope: !2140)
!2147 = !DILocation(line: 937, column: 9, scope: !2007)
!2148 = !DILocation(line: 938, column: 5, scope: !2007, atomGroup: 69, atomRank: 1)
!2149 = distinct !{!2149, !2005, !2150}
!2150 = !DILocation(line: 938, column: 19, scope: !1986)
!2151 = !DILocation(line: 939, column: 10, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !1986, file: !38, line: 939, column: 9)
!2153 = !DILocation(line: 939, column: 21, scope: !2152, atomGroup: 70, atomRank: 2)
!2154 = !DILocation(line: 939, column: 21, scope: !2152, atomGroup: 70, atomRank: 1)
!2155 = !DILocation(line: 939, column: 39, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2152, file: !38, line: 939, column: 27)
!2157 = !DILocation(line: 939, column: 29, scope: !2156)
!2158 = !DILocation(line: 939, column: 63, scope: !2156, atomGroup: 71, atomRank: 1)
!2159 = !DILocation(line: 939, column: 68, scope: !2156)
!2160 = !DILocation(line: 940, column: 5, scope: !1986, atomGroup: 73, atomRank: 1)
!2161 = !DISubprogram(name: "HistSel_Run", scope: !38, file: !38, line: 24, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2162 = !DISubprogram(name: "Adx_StopAll", scope: !14, file: !14, line: 164, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2163 = !DISubprogram(name: "ModeMenu_Run", scope: !26, file: !26, line: 94, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2164 = !DISubprogram(name: "HistResult_Run", scope: !38, file: !38, line: 25, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2165 = !DISubprogram(name: "HistSave_Run", scope: !38, file: !38, line: 26, type: !1852, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2166 = !DISubprogram(name: "PadWatch_SetEnabled", scope: !14, file: !14, line: 157, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2167 = !DISubprogram(name: "Movie_PlayEnding", scope: !38, file: !38, line: 23, type: !585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2168 = !DISubprogram(name: "sceGsSyncPath", scope: !14, file: !14, line: 138, type: !2169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2169 = !DISubroutineType(types: !2170)
!2170 = !{!19, !19, !2171}
!2171 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !2172)
!2172 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
