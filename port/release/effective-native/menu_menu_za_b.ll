; ModuleID = '/src/src/menu/menu_za_b.c'
source_filename = "/src/src/menu/menu_za_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.ZaChrPass = type { i32, [8 x i32], i32, i32 }

@gPassWin = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gPassKeys = dso_local local_unnamed_addr global [4 x [14 x i8]] [[14 x i8] c"ABCDEFGHIJKLMN", [14 x i8] c"OPQRSTUVWXYZ\00\00", [14 x i8] c"#$%&@!?-+*()\00\00", [14 x i8] c"0123456789\00\00\00\00"], align 16, !dbg !25
@_ctype_ = external local_unnamed_addr global [0 x i8], align 1
@.str.3 = private unnamed_addr constant [22 x i8] c"mc_input_pass_%d_%02d\00", align 1, !dbg !47
@.str.4 = private unnamed_addr constant [15 x i8] c"fl_password_in\00", align 1, !dbg !52
@.str.5 = private unnamed_addr constant [16 x i8] c"fl_password_out\00", align 1, !dbg !57

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !95 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !109
    #dbg_assign(i1 poison, !101, !DIExpression(), !109, ptr %2, !DIExpression(), !110)
    #dbg_value(ptr %0, !100, !DIExpression(), !110)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !111
    #dbg_assign(ptr addrspace(271) null, !101, !DIExpression(), !112, ptr %2, !DIExpression(), !110)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 60, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !113
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !114
  store ptr addrspace(271) %4, ptr @gPassWin, align 4, !dbg !115
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 60) #5, !dbg !116
    #dbg_value(ptr %0, !117, !DIExpression(), !126)
    #dbg_value(i32 2, !124, !DIExpression(), !126)
    #dbg_value(ptr poison, !125, !DIExpression(), !126)
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !128
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !129
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !129
  %9 = and i32 %8, -4, !dbg !130
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !131
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !132
  store ptr addrspace(271) %10, ptr %2, align 4, !dbg !133, !DIAssignID !134
    #dbg_assign(ptr addrspace(271) %10, !101, !DIExpression(), !134, ptr %2, !DIExpression(), !110)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %11, ptr noundef %11) #5, !dbg !135
  %12 = load ptr addrspace(271), ptr %2, align 4, !dbg !136
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !137
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !137
  %15 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !138
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 44, !dbg !139
  store ptr addrspace(271) %14, ptr addrspace(271) %16, align 4, !dbg !140
  %17 = load ptr addrspace(271), ptr %2, align 4, !dbg !141
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !142
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !142
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !143
  %21 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !144
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !144
  store ptr addrspace(271) %20, ptr addrspace(271) %22, align 4, !dbg !145
  %23 = load ptr addrspace(271), ptr %2, align 4, !dbg !146
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !147
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !147
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !148
  %27 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !149
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 56, !dbg !149
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !150
    #dbg_value(ptr %0, !117, !DIExpression(), !151)
    #dbg_value(i32 3, !124, !DIExpression(), !151)
    #dbg_value(ptr poison, !125, !DIExpression(), !151)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !153
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !153
  %31 = and i32 %30, -4, !dbg !154
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %31, !dbg !155
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !156
  store ptr addrspace(271) %32, ptr %2, align 4, !dbg !157, !DIAssignID !158
    #dbg_assign(ptr addrspace(271) %32, !101, !DIExpression(), !158, ptr %2, !DIExpression(), !110)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %33, ptr noundef %33) #5, !dbg !159
  %34 = load ptr addrspace(271), ptr %2, align 4, !dbg !160
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !161
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !161
  %37 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !162
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 52, !dbg !162
  store ptr addrspace(271) %36, ptr addrspace(271) %38, align 4, !dbg !163
  %39 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !164
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 44, !dbg !165
    #dbg_value(ptr addrspace(271) %40, !102, !DIExpression(), !166)
    #dbg_value(ptr %0, !117, !DIExpression(), !167)
    #dbg_value(i32 1, !124, !DIExpression(), !167)
    #dbg_value(ptr poison, !125, !DIExpression(), !167)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !169
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !169
  %43 = and i32 %42, -4, !dbg !170
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %43, !dbg !171
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !172
    #dbg_value(ptr %45, !105, !DIExpression(), !166)
    #dbg_value(ptr addrspace(271) %39, !107, !DIExpression(), !166)
  %46 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !173
  %47 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !174
  call void @Flash_Create(ptr noundef %46, ptr noundef %45, ptr noundef %47) #5, !dbg !175
  %48 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !176
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !177
  call void @Flash_Play(ptr noundef %49, i32 noundef 1) #5, !dbg !178
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !179
  ret void, !dbg !180
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !185 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !188 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !195 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_Term() local_unnamed_addr #0 !dbg !198 {
    #dbg_value(i32 0, !202, !DIExpression(), !203)
    #dbg_value(i32 poison, !202, !DIExpression(), !203)
  %1 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !204
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !207
  tail call void @Flash_Destroy(ptr noundef %2) #5, !dbg !208
    #dbg_value(i32 poison, !202, !DIExpression(), !203)
  %3 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !209
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !211
  br i1 %4, label %7, label %5, !dbg !212

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !213
  tail call void @Heap_Free(ptr noundef %6) #5, !dbg !215
  store ptr addrspace(271) null, ptr @gPassWin, align 4, !dbg !216
  br label %7, !dbg !217

7:                                                ; preds = %5, %0
  ret void, !dbg !218
}

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !222 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PassWin_FindKey(i8 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #3 !dbg !225 {
    #dbg_value(i8 %0, !230, !DIExpression(), !239)
    #dbg_value(ptr %1, !231, !DIExpression(), !239)
    #dbg_value(ptr %2, !232, !DIExpression(), !239)
  %4 = add i8 %0, -97, !dbg !240
  %5 = icmp ult i8 %4, 26, !dbg !240
  br i1 %5, label %6, label %14, !dbg !240

6:                                                ; preds = %3
    #dbg_value(i8 %0, !235, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !241)
  %7 = zext nneg i8 %0 to i64, !dbg !242
  %8 = getelementptr inbounds nuw i8, ptr getelementptr inbounds nuw (i8, ptr @_ctype_, i64 1), i64 %7, !dbg !242
  %9 = load i8, ptr %8, align 1, !dbg !242
  %10 = and i8 %9, 2, !dbg !243
  %11 = icmp eq i8 %10, 0, !dbg !244
  %12 = add nsw i8 %0, -32, !dbg !245
  %13 = select i1 %11, i8 %0, i8 %12, !dbg !245
    #dbg_value(i8 %13, !230, !DIExpression(), !239)
  br label %14, !dbg !246

14:                                               ; preds = %6, %3
  %15 = phi i8 [ %13, %6 ], [ %0, %3 ]
    #dbg_value(i8 %15, !230, !DIExpression(), !239)
    #dbg_value(i32 0, !234, !DIExpression(), !239)
  br label %16, !dbg !247

16:                                               ; preds = %14, %76
  %17 = phi i64 [ 0, %14 ], [ %77, %76 ]
    #dbg_value(i64 %17, !234, !DIExpression(), !239)
  %18 = getelementptr inbounds nuw [14 x i8], ptr @gPassKeys, i64 %17
    #dbg_value(i64 0, !233, !DIExpression(), !239)
  %19 = load i8, ptr %18, align 2, !dbg !248
  %20 = icmp eq i8 %15, %19, !dbg !254
  br i1 %20, label %21, label %24, !dbg !255

21:                                               ; preds = %72, %68, %64, %60, %56, %52, %48, %44, %40, %36, %32, %28, %24, %16
  %22 = phi i32 [ 0, %16 ], [ 1, %24 ], [ 2, %28 ], [ 3, %32 ], [ 4, %36 ], [ 5, %40 ], [ 6, %44 ], [ 7, %48 ], [ 8, %52 ], [ 9, %56 ], [ 10, %60 ], [ 11, %64 ], [ 12, %68 ], [ 13, %72 ]
  %23 = trunc nuw nsw i64 %17 to i32
  store i32 %22, ptr %1, align 4, !dbg !256
  store i32 %23, ptr %2, align 4, !dbg !258
  br label %79, !dbg !259

24:                                               ; preds = %16
    #dbg_value(i64 1, !233, !DIExpression(), !239)
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !248
  %26 = load i8, ptr %25, align 1, !dbg !248
  %27 = icmp eq i8 %15, %26, !dbg !260
  br i1 %27, label %21, label %28, !dbg !261

28:                                               ; preds = %24
    #dbg_value(i64 2, !233, !DIExpression(), !239)
  %29 = getelementptr inbounds nuw i8, ptr %18, i64 2, !dbg !248
  %30 = load i8, ptr %29, align 2, !dbg !248
  %31 = icmp eq i8 %15, %30, !dbg !262
  br i1 %31, label %21, label %32, !dbg !263

32:                                               ; preds = %28
    #dbg_value(i64 3, !233, !DIExpression(), !239)
  %33 = getelementptr inbounds nuw i8, ptr %18, i64 3, !dbg !248
  %34 = load i8, ptr %33, align 1, !dbg !248
  %35 = icmp eq i8 %15, %34, !dbg !264
  br i1 %35, label %21, label %36, !dbg !265

36:                                               ; preds = %32
    #dbg_value(i64 4, !233, !DIExpression(), !239)
  %37 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !248
  %38 = load i8, ptr %37, align 2, !dbg !248
  %39 = icmp eq i8 %15, %38, !dbg !266
  br i1 %39, label %21, label %40, !dbg !267

40:                                               ; preds = %36
    #dbg_value(i64 5, !233, !DIExpression(), !239)
  %41 = getelementptr inbounds nuw i8, ptr %18, i64 5, !dbg !248
  %42 = load i8, ptr %41, align 1, !dbg !248
  %43 = icmp eq i8 %15, %42, !dbg !268
  br i1 %43, label %21, label %44, !dbg !269

44:                                               ; preds = %40
    #dbg_value(i64 6, !233, !DIExpression(), !239)
  %45 = getelementptr inbounds nuw i8, ptr %18, i64 6, !dbg !248
  %46 = load i8, ptr %45, align 2, !dbg !248
  %47 = icmp eq i8 %15, %46, !dbg !270
  br i1 %47, label %21, label %48, !dbg !271

48:                                               ; preds = %44
    #dbg_value(i64 7, !233, !DIExpression(), !239)
  %49 = getelementptr inbounds nuw i8, ptr %18, i64 7, !dbg !248
  %50 = load i8, ptr %49, align 1, !dbg !248
  %51 = icmp eq i8 %15, %50, !dbg !272
  br i1 %51, label %21, label %52, !dbg !273

52:                                               ; preds = %48
    #dbg_value(i64 8, !233, !DIExpression(), !239)
  %53 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !248
  %54 = load i8, ptr %53, align 2, !dbg !248
  %55 = icmp eq i8 %15, %54, !dbg !274
  br i1 %55, label %21, label %56, !dbg !275

56:                                               ; preds = %52
    #dbg_value(i64 9, !233, !DIExpression(), !239)
  %57 = getelementptr inbounds nuw i8, ptr %18, i64 9, !dbg !248
  %58 = load i8, ptr %57, align 1, !dbg !248
  %59 = icmp eq i8 %15, %58, !dbg !276
  br i1 %59, label %21, label %60, !dbg !277

60:                                               ; preds = %56
    #dbg_value(i64 10, !233, !DIExpression(), !239)
  %61 = getelementptr inbounds nuw i8, ptr %18, i64 10, !dbg !248
  %62 = load i8, ptr %61, align 2, !dbg !248
  %63 = icmp eq i8 %15, %62, !dbg !278
  br i1 %63, label %21, label %64, !dbg !279

64:                                               ; preds = %60
    #dbg_value(i64 11, !233, !DIExpression(), !239)
  %65 = getelementptr inbounds nuw i8, ptr %18, i64 11, !dbg !248
  %66 = load i8, ptr %65, align 1, !dbg !248
  %67 = icmp eq i8 %15, %66, !dbg !280
  br i1 %67, label %21, label %68, !dbg !281

68:                                               ; preds = %64
    #dbg_value(i64 12, !233, !DIExpression(), !239)
  %69 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !248
  %70 = load i8, ptr %69, align 2, !dbg !248
  %71 = icmp eq i8 %15, %70, !dbg !282
  br i1 %71, label %21, label %72, !dbg !283

72:                                               ; preds = %68
    #dbg_value(i64 13, !233, !DIExpression(), !239)
  %73 = getelementptr inbounds nuw i8, ptr %18, i64 13, !dbg !248
  %74 = load i8, ptr %73, align 1, !dbg !248
  %75 = icmp eq i8 %15, %74, !dbg !284
  br i1 %75, label %21, label %76, !dbg !285

76:                                               ; preds = %72
    #dbg_value(i64 14, !233, !DIExpression(), !239)
  %77 = add nuw nsw i64 %17, 1, !dbg !286
    #dbg_value(i64 %77, !234, !DIExpression(), !239)
  %78 = icmp eq i64 %77, 4, !dbg !287
  br i1 %78, label %79, label %16, !dbg !288, !llvm.loop !289

79:                                               ; preds = %76, %21
  ret void, !dbg !292
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_Draw() local_unnamed_addr #0 !dbg !293 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !315
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !316
    #dbg_assign(i1 poison, !295, !DIExpression(), !316, ptr %2, !DIExpression(), !317)
  %3 = alloca [256 x i8], align 16, !DIAssignID !318
    #dbg_assign(i1 poison, !304, !DIExpression(), !318, ptr %3, !DIExpression(), !317)
  %4 = alloca i32, align 4, !DIAssignID !319
    #dbg_assign(i1 poison, !308, !DIExpression(), !319, ptr %4, !DIExpression(), !317)
  %5 = alloca i32, align 4, !DIAssignID !320
    #dbg_assign(i1 poison, !309, !DIExpression(), !320, ptr %5, !DIExpression(), !317)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !321
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !322
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !323
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !324
    #dbg_value(i32 0, !312, !DIExpression(), !317)
  %6 = tail call ptr @ChrPass_GetText() #5, !dbg !325
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !326
    #dbg_value(ptr addrspace(271) %7, !310, !DIExpression(), !317)
  %8 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !327
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !328
  tail call void @Flash_Advance(ptr noundef %9) #5, !dbg !329
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %13, !dbg !330

13:                                               ; preds = %38, %0
  %14 = phi i32 [ 0, %0 ], [ %39, %38 ], !dbg !317
    #dbg_value(i32 %14, !312, !DIExpression(), !317)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %14, !dbg !331
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !331
  %17 = icmp eq i8 %16, 0, !dbg !332
  br i1 %17, label %43, label %18, !dbg !333

18:                                               ; preds = %13
    #dbg_value(i8 %16, !313, !DIExpression(), !334)
  call void @PassWin_FindKey(i8 noundef %16, ptr noundef nonnull %4, ptr noundef nonnull %5) #6, !dbg !335
  %19 = add i8 %16, -97, !dbg !336
  %20 = icmp ult i8 %19, 26, !dbg !336
  %21 = load i32, ptr %4, align 4, !dbg !338
  %22 = load i32, ptr %5, align 4, !dbg !338
    #dbg_value(ptr %2, !339, !DIExpression(), !349)
    #dbg_value(ptr %2, !339, !DIExpression(), !352)
    #dbg_value(i32 %21, !345, !DIExpression(), !349)
    #dbg_value(i32 %21, !345, !DIExpression(), !352)
    #dbg_value(i32 32, !347, !DIExpression(), !349)
    #dbg_value(i32 32, !347, !DIExpression(), !352)
    #dbg_value(i32 40, !348, !DIExpression(), !349)
    #dbg_value(i32 40, !348, !DIExpression(), !352)
  %23 = shl nsw i32 %21, 5, !dbg !355
  store i32 %23, ptr %2, align 4, !dbg !356, !DIAssignID !357
    #dbg_assign(i32 %23, !295, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !357, ptr %2, !DIExpression(), !317)
    #dbg_assign(i32 %23, !295, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !357, ptr %2, !DIExpression(), !317)
  %24 = add nsw i32 %23, 32, !dbg !358
  store i32 %24, ptr %10, align 4, !dbg !359, !DIAssignID !360
    #dbg_assign(i32 %24, !295, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !360, ptr %10, !DIExpression(), !317)
    #dbg_assign(i32 %24, !295, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !360, ptr %10, !DIExpression(), !317)
  %25 = mul i32 %22, 40, !dbg !361
  %26 = add i32 %25, 160, !dbg !336
  %27 = select i1 %20, i32 %26, i32 %25, !dbg !336
  %28 = select i1 %20, i32 200, i32 40, !dbg !336
  store i32 %27, ptr %11, align 4, !dbg !362, !DIAssignID !363
  %29 = add i32 %25, %28, !dbg !364
  store i32 %29, ptr %12, align 4, !dbg !365, !DIAssignID !366
  %30 = icmp samesign ult i32 %14, 17, !dbg !367
  br i1 %30, label %31, label %34, !dbg !369

31:                                               ; preds = %18
  %32 = add nuw nsw i32 %14, 1, !dbg !370
    #dbg_value(i32 %32, !312, !DIExpression(), !317)
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 1, i32 noundef %32) #5, !dbg !372
  br label %38, !dbg !373

34:                                               ; preds = %18
  %35 = add nsw i32 %14, -16, !dbg !374
  %36 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 2, i32 noundef %35) #5, !dbg !376
  %37 = add nuw nsw i32 %14, 1, !dbg !377
    #dbg_value(i32 %37, !312, !DIExpression(), !317)
  br label %38

38:                                               ; preds = %34, %31
  %39 = phi i32 [ %32, %31 ], [ %37, %34 ], !dbg !378
    #dbg_value(i32 %39, !312, !DIExpression(), !317)
  %40 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !379
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !380
    #dbg_assign(i1 poison, !381, !DIExpression(), !315, ptr %1, !DIExpression(), !396)
    #dbg_value(ptr %41, !387, !DIExpression(), !396)
    #dbg_value(ptr null, !388, !DIExpression(), !396)
    #dbg_value(ptr %3, !389, !DIExpression(), !396)
    #dbg_value(ptr %2, !390, !DIExpression(), !396)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !398
  call void @Flash_FindLabel(ptr noundef %41, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !399
  call void @Flash_ClipSetUv(ptr noundef %41, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !400
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !401
  %42 = icmp samesign ugt i32 %39, 34, !dbg !402
  br i1 %42, label %43, label %13

43:                                               ; preds = %38, %13
  %44 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !404
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !405
  call void @Flash_Draw(ptr noundef %45) #5, !dbg !406
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !407
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !407
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !407
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !407
  ret void, !dbg !408
}

; Function Attrs: noimplicitfloat
declare !dbg !409 dso_local ptr @ChrPass_GetText() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_Open(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !417 {
  %3 = alloca %struct.ZaChrPass, align 4, !DIAssignID !438
    #dbg_assign(i1 poison, !426, !DIExpression(), !438, ptr %3, !DIExpression(), !439)
    #dbg_value(ptr %0, !424, !DIExpression(), !439)
    #dbg_value(i32 %1, !425, !DIExpression(), !439)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !440
    #dbg_value(i32 0, !437, !DIExpression(), !439)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4
    #dbg_value(i32 0, !437, !DIExpression(), !439)
    #dbg_value(i64 0, !437, !DIExpression(), !439)
  %5 = load i16, ptr %0, align 2, !dbg !441
  %6 = zext i16 %5 to i32, !dbg !444
  store i32 %6, ptr %4, align 4, !dbg !445
    #dbg_value(i64 1, !437, !DIExpression(), !439)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !446
  %8 = load i16, ptr %7, align 2, !dbg !447
  %9 = zext i16 %8 to i32, !dbg !448
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !449
  store i32 %9, ptr %10, align 4, !dbg !450
    #dbg_value(i64 2, !437, !DIExpression(), !439)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !446
  %12 = load i16, ptr %11, align 2, !dbg !451
  %13 = zext i16 %12 to i32, !dbg !452
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !449
  store i32 %13, ptr %14, align 4, !dbg !453
    #dbg_value(i64 3, !437, !DIExpression(), !439)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !446
  %16 = load i16, ptr %15, align 2, !dbg !454
  %17 = zext i16 %16 to i32, !dbg !455
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !449
  store i32 %17, ptr %18, align 4, !dbg !456
    #dbg_value(i64 4, !437, !DIExpression(), !439)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !446
  %20 = load i16, ptr %19, align 2, !dbg !457
  %21 = zext i16 %20 to i32, !dbg !458
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !449
  store i32 %21, ptr %22, align 4, !dbg !459
    #dbg_value(i64 5, !437, !DIExpression(), !439)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !446
  %24 = load i16, ptr %23, align 2, !dbg !460
  %25 = zext i16 %24 to i32, !dbg !461
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !449
  store i32 %25, ptr %26, align 4, !dbg !462
    #dbg_value(i64 6, !437, !DIExpression(), !439)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !446
  %28 = load i16, ptr %27, align 2, !dbg !463
  %29 = zext i16 %28 to i32, !dbg !464
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !449
  store i32 %29, ptr %30, align 4, !dbg !465
    #dbg_value(i64 7, !437, !DIExpression(), !439)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !446
  %32 = load i16, ptr %31, align 2, !dbg !466
  %33 = zext i16 %32 to i32, !dbg !467
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !449
  store i32 %33, ptr %34, align 4, !dbg !468
    #dbg_value(i64 8, !437, !DIExpression(), !439)
  store i32 %1, ptr %3, align 4, !dbg !469, !DIAssignID !470
    #dbg_assign(i32 %1, !426, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !470, ptr %3, !DIExpression(), !439)
  %35 = call i32 @ChrPass_Encode(ptr noundef nonnull %3) #5, !dbg !471
  %36 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !472
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !473
  call void @Flash_GotoLabel(ptr noundef %37, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !474
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !475
  ret void, !dbg !476
}

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local i32 @ChrPass_Encode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_OpenEx(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !484 {
  %4 = alloca %struct.ZaChrPass, align 4, !DIAssignID !493
    #dbg_assign(i1 poison, !491, !DIExpression(), !493, ptr %4, !DIExpression(), !494)
    #dbg_value(ptr %0, !488, !DIExpression(), !494)
    #dbg_value(i32 %1, !489, !DIExpression(), !494)
    #dbg_value(i32 %2, !490, !DIExpression(), !494)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !495
    #dbg_value(i32 0, !492, !DIExpression(), !494)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 4
    #dbg_value(i32 0, !492, !DIExpression(), !494)
    #dbg_value(i64 0, !492, !DIExpression(), !494)
  %6 = load i16, ptr %0, align 2, !dbg !496
  %7 = zext i16 %6 to i32, !dbg !499
  store i32 %7, ptr %5, align 4, !dbg !500
    #dbg_value(i64 1, !492, !DIExpression(), !494)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !501
  %9 = load i16, ptr %8, align 2, !dbg !502
  %10 = zext i16 %9 to i32, !dbg !503
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !504
  store i32 %10, ptr %11, align 4, !dbg !505
    #dbg_value(i64 2, !492, !DIExpression(), !494)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !501
  %13 = load i16, ptr %12, align 2, !dbg !506
  %14 = zext i16 %13 to i32, !dbg !507
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !504
  store i32 %14, ptr %15, align 4, !dbg !508
    #dbg_value(i64 3, !492, !DIExpression(), !494)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !501
  %17 = load i16, ptr %16, align 2, !dbg !509
  %18 = zext i16 %17 to i32, !dbg !510
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !504
  store i32 %18, ptr %19, align 4, !dbg !511
    #dbg_value(i64 4, !492, !DIExpression(), !494)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !501
  %21 = load i16, ptr %20, align 2, !dbg !512
  %22 = zext i16 %21 to i32, !dbg !513
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !504
  store i32 %22, ptr %23, align 4, !dbg !514
    #dbg_value(i64 5, !492, !DIExpression(), !494)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !501
  %25 = load i16, ptr %24, align 2, !dbg !515
  %26 = zext i16 %25 to i32, !dbg !516
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !504
  store i32 %26, ptr %27, align 4, !dbg !517
    #dbg_value(i64 6, !492, !DIExpression(), !494)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !501
  %29 = load i16, ptr %28, align 2, !dbg !518
  %30 = zext i16 %29 to i32, !dbg !519
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !504
  store i32 %30, ptr %31, align 4, !dbg !520
    #dbg_value(i64 7, !492, !DIExpression(), !494)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !501
  %33 = load i16, ptr %32, align 2, !dbg !521
  %34 = zext i16 %33 to i32, !dbg !522
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !504
  store i32 %34, ptr %35, align 4, !dbg !523
    #dbg_value(i64 8, !492, !DIExpression(), !494)
  store i32 %1, ptr %4, align 4, !dbg !524, !DIAssignID !525
    #dbg_assign(i32 %1, !491, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !525, ptr %4, !DIExpression(), !494)
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !526
  store i32 %2, ptr %36, align 4, !dbg !527, !DIAssignID !528
    #dbg_assign(i32 %2, !491, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !528, ptr %36, !DIExpression(), !494)
  %37 = call i32 @ChrPass_Encode(ptr noundef nonnull %4) #5, !dbg !529
  %38 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !530
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !531
  call void @Flash_GotoLabel(ptr noundef %39, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !532
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !533
  ret void, !dbg !534
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PassWin_Close() local_unnamed_addr #0 !dbg !535 {
  %1 = load ptr addrspace(271), ptr @gPassWin, align 4, !dbg !536
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !537
  tail call void @Flash_GotoLabel(ptr noundef %2, ptr noundef nonnull @.str.5, i32 noundef 1) #5, !dbg !538
  ret void, !dbg !539
}

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !544 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!87, !88, !89, !90, !91, !92, !93}
!llvm.ident = !{!94}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPassWin", scope: !2, file: !27, line: 15, type: !62, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_za_b.c", directory: "/src")
!4 = !{!5, !18, !21}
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
!24 = !{!0, !25, !32, !37, !42, !47, !52, !57}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "gPassKeys", scope: !2, file: !27, line: 16, type: !28, isLocal: false, isDefinition: true)
!27 = !DIFile(filename: "src/menu/menu_za_b.c", directory: "/src")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 448, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !{!16, !31}
!31 = !DISubrange(count: 14)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !27, line: 51, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 384, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 48)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !27, line: 56, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 448, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 56)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !27, line: 59, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 352, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 44)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !27, line: 118, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 176, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 22)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !27, line: 141, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 120, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 15)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !27, line: 160, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 16)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "PassWin", file: !64, line: 84, baseType: !65)
!64 = !DIFile(filename: "include/menu/menu_za.h", directory: "/src")
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PassWin", file: !64, line: 81, size: 480, elements: !66)
!66 = !{!67, !85}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !65, file: !64, line: 82, baseType: !68, size: 352)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !69, size: 352, elements: !83)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !7, line: 27, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !7, line: 20, size: 352, elements: !71)
!71 = !{!72, !73, !76, !77, !78, !79}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !70, file: !7, line: 21, baseType: !18, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !70, file: !7, line: 22, baseType: !74, size: 32, offset: 32)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !70, file: !7, line: 23, baseType: !22, size: 32, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !70, file: !7, line: 24, baseType: !22, size: 32, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !70, file: !7, line: 25, baseType: !22, size: 32, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !70, file: !7, line: 26, baseType: !80, size: 192, offset: 160)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 192, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 6)
!83 = !{!84}
!84 = !DISubrange(count: 1)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !65, file: !64, line: 83, baseType: !86, size: 128, offset: 352)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !15)
!87 = !{i32 7, !"Dwarf Version", i32 4}
!88 = !{i32 2, !"Debug Info Version", i32 3}
!89 = !{i32 1, !"wchar_size", i32 2}
!90 = !{i32 8, !"PIC Level", i32 2}
!91 = !{i32 7, !"uwtable", i32 2}
!92 = !{i32 1, !"MaxTLSAlign", i32 65536}
!93 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!94 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!95 = distinct !DISubprogram(name: "PassWin_Init", scope: !27, file: !27, line: 46, type: !96, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !99, keyInstructions: true)
!96 = !DISubroutineType(types: !97)
!97 = !{null, !98}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!99 = !{!100, !101, !102, !105, !107}
!100 = !DILocalVariable(name: "pack", arg: 1, scope: !95, file: !27, line: 46, type: !98)
!101 = !DILocalVariable(name: "res", scope: !95, file: !27, line: 47, type: !5)
!102 = !DILocalVariable(name: "__r2l1", scope: !103, file: !27, line: 59, type: !104)
!103 = distinct !DILexicalBlock(scope: !95, file: !27, line: 59, column: 6)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!105 = !DILocalVariable(name: "__r2l2", scope: !103, file: !27, line: 59, type: !106)
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!107 = !DILocalVariable(name: "__r2l3", scope: !103, file: !27, line: 59, type: !108)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!109 = distinct !DIAssignID()
!110 = !DILocation(line: 0, scope: !95)
!111 = !DILocation(line: 47, column: 5, scope: !95)
!112 = distinct !DIAssignID()
!113 = !DILocation(line: 49, column: 16, scope: !95, atomGroup: 2, atomRank: 3)
!114 = !DILocation(line: 49, column: 16, scope: !95, atomGroup: 2, atomRank: 2)
!115 = !DILocation(line: 49, column: 14, scope: !95, atomGroup: 2, atomRank: 1)
!116 = !DILocation(line: 50, column: 5, scope: !95)
!117 = !DILocalVariable(name: "pack", arg: 1, scope: !118, file: !27, line: 25, type: !98)
!118 = distinct !DISubprogram(name: "PassWin_Section", scope: !27, file: !27, line: 25, type: !119, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !123, keyInstructions: true)
!119 = !DISubroutineType(types: !120)
!120 = !{!106, !98, !12, !121}
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!122 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!123 = !{!117, !124, !125}
!124 = !DILocalVariable(name: "n", arg: 2, scope: !118, file: !27, line: 25, type: !12)
!125 = !DILocalVariable(name: "host", arg: 3, scope: !118, file: !27, line: 25, type: !121)
!126 = !DILocation(line: 0, scope: !118, inlinedAt: !127)
!127 = distinct !DILocation(line: 51, column: 38, scope: !95)
!128 = !DILocation(line: 26, column: 13, scope: !118, inlinedAt: !127)
!129 = !DILocation(line: 26, column: 46, scope: !118, inlinedAt: !127)
!130 = !DILocation(line: 26, column: 87, scope: !118, inlinedAt: !127)
!131 = !DILocation(line: 26, column: 42, scope: !118, inlinedAt: !127, atomGroup: 1, atomRank: 3)
!132 = !DILocation(line: 26, column: 12, scope: !118, inlinedAt: !127, atomGroup: 1, atomRank: 2)
!133 = !DILocation(line: 51, column: 9, scope: !95, atomGroup: 3, atomRank: 1)
!134 = distinct !DIAssignID()
!135 = !DILocation(line: 52, column: 5, scope: !95)
!136 = !DILocation(line: 53, column: 26, scope: !95)
!137 = !DILocation(line: 53, column: 32, scope: !95)
!138 = !DILocation(line: 53, column: 5, scope: !95)
!139 = !DILocation(line: 53, column: 15, scope: !95)
!140 = !DILocation(line: 53, column: 22, scope: !95, atomGroup: 4, atomRank: 1)
!141 = !DILocation(line: 54, column: 26, scope: !95)
!142 = !DILocation(line: 54, column: 32, scope: !95)
!143 = !DILocation(line: 54, column: 36, scope: !95, atomGroup: 5, atomRank: 2)
!144 = !DILocation(line: 54, column: 5, scope: !95)
!145 = !DILocation(line: 54, column: 22, scope: !95, atomGroup: 5, atomRank: 1)
!146 = !DILocation(line: 55, column: 26, scope: !95)
!147 = !DILocation(line: 55, column: 32, scope: !95)
!148 = !DILocation(line: 55, column: 36, scope: !95, atomGroup: 6, atomRank: 2)
!149 = !DILocation(line: 55, column: 5, scope: !95)
!150 = !DILocation(line: 55, column: 22, scope: !95, atomGroup: 6, atomRank: 1)
!151 = !DILocation(line: 0, scope: !118, inlinedAt: !152)
!152 = distinct !DILocation(line: 56, column: 38, scope: !95)
!153 = !DILocation(line: 26, column: 46, scope: !118, inlinedAt: !152)
!154 = !DILocation(line: 26, column: 87, scope: !118, inlinedAt: !152)
!155 = !DILocation(line: 26, column: 42, scope: !118, inlinedAt: !152, atomGroup: 1, atomRank: 3)
!156 = !DILocation(line: 26, column: 12, scope: !118, inlinedAt: !152, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 56, column: 9, scope: !95, atomGroup: 7, atomRank: 1)
!158 = distinct !DIAssignID()
!159 = !DILocation(line: 57, column: 5, scope: !95)
!160 = !DILocation(line: 58, column: 26, scope: !95)
!161 = !DILocation(line: 58, column: 32, scope: !95)
!162 = !DILocation(line: 58, column: 5, scope: !95)
!163 = !DILocation(line: 58, column: 22, scope: !95, atomGroup: 8, atomRank: 1)
!164 = !DILocation(line: 59, column: 30, scope: !103)
!165 = !DILocation(line: 59, column: 40, scope: !103)
!166 = !DILocation(line: 0, scope: !103)
!167 = !DILocation(line: 0, scope: !118, inlinedAt: !168)
!168 = distinct !DILocation(line: 59, column: 68, scope: !103)
!169 = !DILocation(line: 26, column: 46, scope: !118, inlinedAt: !168)
!170 = !DILocation(line: 26, column: 87, scope: !118, inlinedAt: !168)
!171 = !DILocation(line: 26, column: 42, scope: !118, inlinedAt: !168, atomGroup: 1, atomRank: 3)
!172 = !DILocation(line: 26, column: 12, scope: !118, inlinedAt: !168, atomGroup: 1, atomRank: 2)
!173 = !DILocation(line: 59, column: 202, scope: !103)
!174 = !DILocation(line: 59, column: 218, scope: !103)
!175 = !DILocation(line: 59, column: 189, scope: !103)
!176 = !DILocation(line: 60, column: 17, scope: !95)
!177 = !DILocation(line: 60, column: 16, scope: !95)
!178 = !DILocation(line: 60, column: 5, scope: !95)
!179 = !DILocation(line: 61, column: 1, scope: !95)
!180 = !DILocation(line: 61, column: 1, scope: !95, atomGroup: 12, atomRank: 1)
!181 = !DISubprogram(name: "Heap_Alloc", scope: !7, file: !7, line: 90, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DISubroutineType(types: !183)
!183 = !{!184, !12, !22, !12, !12}
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!185 = !DISubprogram(name: "memset", scope: !7, file: !7, line: 88, type: !186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!186 = !DISubroutineType(types: !187)
!187 = !{!184, !184, !12, !22}
!188 = !DISubprogram(name: "Res_RelocateOffsets", scope: !7, file: !7, line: 94, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!189 = !DISubroutineType(types: !190)
!190 = !{null, !184, !184, !184}
!191 = !DISubprogram(name: "Flash_Create", scope: !7, file: !7, line: 99, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DISubroutineType(types: !193)
!193 = !{null, !194, !184, !184}
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!195 = !DISubprogram(name: "Flash_Play", scope: !7, file: !7, line: 103, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!196 = !DISubroutineType(types: !197)
!197 = !{null, !194, !12}
!198 = distinct !DISubprogram(name: "PassWin_Term", scope: !27, file: !27, line: 64, type: !199, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !201, keyInstructions: true)
!199 = !DISubroutineType(types: !200)
!200 = !{null}
!201 = !{!202}
!202 = !DILocalVariable(name: "i", scope: !198, file: !27, line: 65, type: !12)
!203 = !DILocation(line: 0, scope: !198)
!204 = !DILocation(line: 68, column: 24, scope: !205)
!205 = distinct !DILexicalBlock(scope: !206, file: !27, line: 67, column: 29)
!206 = distinct !DILexicalBlock(scope: !198, file: !27, line: 67, column: 5)
!207 = !DILocation(line: 68, column: 23, scope: !205)
!208 = !DILocation(line: 68, column: 9, scope: !205)
!209 = !DILocation(line: 70, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !198, file: !27, line: 70, column: 9)
!211 = !DILocation(line: 70, column: 18, scope: !210, atomGroup: 6, atomRank: 2)
!212 = !DILocation(line: 70, column: 18, scope: !210, atomGroup: 6, atomRank: 1)
!213 = !DILocation(line: 71, column: 19, scope: !214)
!214 = distinct !DILexicalBlock(scope: !210, file: !27, line: 70, column: 24)
!215 = !DILocation(line: 71, column: 9, scope: !214)
!216 = !DILocation(line: 72, column: 18, scope: !214, atomGroup: 7, atomRank: 1)
!217 = !DILocation(line: 73, column: 5, scope: !214)
!218 = !DILocation(line: 74, column: 1, scope: !198, atomGroup: 8, atomRank: 1)
!219 = !DISubprogram(name: "Flash_Destroy", scope: !7, file: !7, line: 100, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DISubroutineType(types: !221)
!221 = !{null, !194}
!222 = !DISubprogram(name: "Heap_Free", scope: !7, file: !7, line: 91, type: !223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !184}
!225 = distinct !DISubprogram(name: "PassWin_FindKey", scope: !27, file: !27, line: 77, type: !226, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !229, keyInstructions: true)
!226 = !DISubroutineType(types: !227)
!227 = !{null, !29, !228, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!229 = !{!230, !231, !232, !233, !234, !235}
!230 = !DILocalVariable(name: "c", arg: 1, scope: !225, file: !27, line: 77, type: !29)
!231 = !DILocalVariable(name: "col", arg: 2, scope: !225, file: !27, line: 77, type: !228)
!232 = !DILocalVariable(name: "row", arg: 3, scope: !225, file: !27, line: 77, type: !228)
!233 = !DILocalVariable(name: "i", scope: !225, file: !27, line: 78, type: !12)
!234 = !DILocalVariable(name: "j", scope: !225, file: !27, line: 79, type: !12)
!235 = !DILocalVariable(name: "x_", scope: !236, file: !27, line: 82, type: !12)
!236 = distinct !DILexicalBlock(scope: !237, file: !27, line: 82, column: 27)
!237 = distinct !DILexicalBlock(scope: !238, file: !27, line: 81, column: 31)
!238 = distinct !DILexicalBlock(scope: !225, file: !27, line: 81, column: 9)
!239 = !DILocation(line: 0, scope: !225)
!240 = !DILocation(line: 81, column: 18, scope: !238, atomGroup: 1, atomRank: 1)
!241 = !DILocation(line: 0, scope: !236)
!242 = !DILocation(line: 82, column: 43, scope: !236)
!243 = !DILocation(line: 82, column: 61, scope: !236)
!244 = !DILocation(line: 82, column: 61, scope: !236, atomGroup: 5, atomRank: 2)
!245 = !DILocation(line: 82, column: 43, scope: !236, atomGroup: 5, atomRank: 1)
!246 = !DILocation(line: 83, column: 5, scope: !237)
!247 = !DILocation(line: 84, column: 5, scope: !225, atomGroup: 25, atomRank: 1)
!248 = !DILocation(line: 86, column: 22, scope: !249)
!249 = distinct !DILexicalBlock(scope: !250, file: !27, line: 86, column: 17)
!250 = distinct !DILexicalBlock(scope: !251, file: !27, line: 85, column: 34)
!251 = distinct !DILexicalBlock(scope: !252, file: !27, line: 85, column: 9)
!252 = distinct !DILexicalBlock(scope: !253, file: !27, line: 84, column: 29)
!253 = distinct !DILexicalBlock(scope: !225, file: !27, line: 84, column: 5)
!254 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 12, atomRank: 2)
!255 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 12, atomRank: 1)
!256 = !DILocation(line: 87, column: 22, scope: !257, atomGroup: 13, atomRank: 1)
!257 = distinct !DILexicalBlock(scope: !249, file: !27, line: 86, column: 39)
!258 = !DILocation(line: 88, column: 22, scope: !257, atomGroup: 14, atomRank: 1)
!259 = !DILocation(line: 89, column: 17, scope: !257, atomGroup: 15, atomRank: 1)
!260 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 26, atomRank: 2)
!261 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 26, atomRank: 1)
!262 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 30, atomRank: 2)
!263 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 30, atomRank: 1)
!264 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 34, atomRank: 2)
!265 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 34, atomRank: 1)
!266 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 38, atomRank: 2)
!267 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 38, atomRank: 1)
!268 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 42, atomRank: 2)
!269 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 42, atomRank: 1)
!270 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 46, atomRank: 2)
!271 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 46, atomRank: 1)
!272 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 50, atomRank: 2)
!273 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 50, atomRank: 1)
!274 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 54, atomRank: 2)
!275 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 54, atomRank: 1)
!276 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 58, atomRank: 2)
!277 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 58, atomRank: 1)
!278 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 62, atomRank: 2)
!279 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 62, atomRank: 1)
!280 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 66, atomRank: 2)
!281 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 66, atomRank: 1)
!282 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 70, atomRank: 2)
!283 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 70, atomRank: 1)
!284 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 74, atomRank: 2)
!285 = !DILocation(line: 86, column: 19, scope: !249, atomGroup: 74, atomRank: 1)
!286 = !DILocation(line: 84, column: 25, scope: !253, atomGroup: 18, atomRank: 2)
!287 = !DILocation(line: 84, column: 19, scope: !253, atomGroup: 7, atomRank: 1)
!288 = !DILocation(line: 84, column: 5, scope: !225, atomGroup: 8, atomRank: 1)
!289 = distinct !{!289, !290, !291}
!290 = !DILocation(line: 84, column: 5, scope: !225)
!291 = !DILocation(line: 92, column: 5, scope: !225)
!292 = !DILocation(line: 93, column: 1, scope: !225, atomGroup: 20, atomRank: 1)
!293 = distinct !DISubprogram(name: "PassWin_Draw", scope: !27, file: !27, line: 96, type: !199, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !294, keyInstructions: true)
!294 = !{!295, !304, !308, !309, !310, !312, !313}
!295 = !DILocalVariable(name: "uv", scope: !293, file: !27, line: 97, type: !296)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !7, line: 44, baseType: !297)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !7, line: 38, size: 160, elements: !298)
!298 = !{!299, !300, !301, !302, !303}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !297, file: !7, line: 39, baseType: !12, size: 32)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !297, file: !7, line: 40, baseType: !12, size: 32, offset: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !297, file: !7, line: 41, baseType: !12, size: 32, offset: 64)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !297, file: !7, line: 42, baseType: !12, size: 32, offset: 96)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !297, file: !7, line: 43, baseType: !12, size: 32, offset: 128)
!304 = !DILocalVariable(name: "name", scope: !293, file: !27, line: 98, type: !305)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 2048, elements: !306)
!306 = !{!307}
!307 = !DISubrange(count: 256)
!308 = !DILocalVariable(name: "col", scope: !293, file: !27, line: 99, type: !12)
!309 = !DILocalVariable(name: "row", scope: !293, file: !27, line: 100, type: !12)
!310 = !DILocalVariable(name: "text", scope: !293, file: !27, line: 101, type: !311)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!312 = !DILocalVariable(name: "i", scope: !293, file: !27, line: 102, type: !12)
!313 = !DILocalVariable(name: "c", scope: !314, file: !27, line: 108, type: !29)
!314 = distinct !DILexicalBlock(scope: !293, file: !27, line: 107, column: 29)
!315 = distinct !DIAssignID()
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 0, scope: !293)
!318 = distinct !DIAssignID()
!319 = distinct !DIAssignID()
!320 = distinct !DIAssignID()
!321 = !DILocation(line: 97, column: 5, scope: !293)
!322 = !DILocation(line: 98, column: 5, scope: !293)
!323 = !DILocation(line: 99, column: 5, scope: !293)
!324 = !DILocation(line: 100, column: 5, scope: !293)
!325 = !DILocation(line: 105, column: 12, scope: !293, atomGroup: 2, atomRank: 3)
!326 = !DILocation(line: 105, column: 12, scope: !293, atomGroup: 2, atomRank: 2)
!327 = !DILocation(line: 106, column: 20, scope: !293)
!328 = !DILocation(line: 106, column: 19, scope: !293)
!329 = !DILocation(line: 106, column: 5, scope: !293)
!330 = !DILocation(line: 107, column: 5, scope: !293)
!331 = !DILocation(line: 107, column: 12, scope: !293)
!332 = !DILocation(line: 107, column: 20, scope: !293, atomGroup: 3, atomRank: 1)
!333 = !DILocation(line: 107, column: 5, scope: !293, atomGroup: 4, atomRank: 1)
!334 = !DILocation(line: 0, scope: !314)
!335 = !DILocation(line: 110, column: 9, scope: !314)
!336 = !DILocation(line: 111, column: 22, scope: !337, atomGroup: 6, atomRank: 1)
!337 = distinct !DILexicalBlock(scope: !314, file: !27, line: 111, column: 13)
!338 = !DILocation(line: 0, scope: !337)
!339 = !DILocalVariable(name: "uv", arg: 1, scope: !340, file: !27, line: 30, type: !343)
!340 = distinct !DISubprogram(name: "PassWin_SetCell", scope: !27, file: !27, line: 30, type: !341, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !344, keyInstructions: true)
!341 = !DISubroutineType(types: !342)
!342 = !{null, !343, !12, !12, !12, !12}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 64)
!344 = !{!339, !345, !346, !347, !348}
!345 = !DILocalVariable(name: "col", arg: 2, scope: !340, file: !27, line: 30, type: !12)
!346 = !DILocalVariable(name: "row", arg: 3, scope: !340, file: !27, line: 30, type: !12)
!347 = !DILocalVariable(name: "w", arg: 4, scope: !340, file: !27, line: 30, type: !12)
!348 = !DILocalVariable(name: "h", arg: 5, scope: !340, file: !27, line: 30, type: !12)
!349 = !DILocation(line: 0, scope: !340, inlinedAt: !350)
!350 = distinct !DILocation(line: 112, column: 13, scope: !351)
!351 = distinct !DILexicalBlock(scope: !337, file: !27, line: 111, column: 35)
!352 = !DILocation(line: 0, scope: !340, inlinedAt: !353)
!353 = distinct !DILocation(line: 114, column: 13, scope: !354)
!354 = distinct !DILexicalBlock(scope: !337, file: !27, line: 113, column: 16)
!355 = !DILocation(line: 31, column: 18, scope: !340, inlinedAt: !338, atomGroup: 79, atomRank: 1)
!356 = !DILocation(line: 31, column: 12, scope: !340, inlinedAt: !338, atomGroup: 80, atomRank: 1)
!357 = distinct !DIAssignID()
!358 = !DILocation(line: 32, column: 21, scope: !340, inlinedAt: !338, atomGroup: 81, atomRank: 1)
!359 = !DILocation(line: 32, column: 12, scope: !340, inlinedAt: !338, atomGroup: 82, atomRank: 1)
!360 = distinct !DIAssignID()
!361 = !DILocation(line: 33, column: 18, scope: !340, inlinedAt: !338, atomGroup: 83, atomRank: 1)
!362 = !DILocation(line: 33, column: 12, scope: !340, inlinedAt: !338, atomGroup: 85, atomRank: 1)
!363 = distinct !DIAssignID()
!364 = !DILocation(line: 34, column: 21, scope: !340, inlinedAt: !338, atomGroup: 84, atomRank: 1)
!365 = !DILocation(line: 34, column: 12, scope: !340, inlinedAt: !338, atomGroup: 78, atomRank: 1)
!366 = distinct !DIAssignID()
!367 = !DILocation(line: 116, column: 15, scope: !368, atomGroup: 8, atomRank: 2)
!368 = distinct !DILexicalBlock(scope: !314, file: !27, line: 116, column: 13)
!369 = !DILocation(line: 116, column: 15, scope: !368, atomGroup: 8, atomRank: 1)
!370 = !DILocation(line: 117, column: 14, scope: !371, atomGroup: 9, atomRank: 2)
!371 = distinct !DILexicalBlock(scope: !368, file: !27, line: 116, column: 24)
!372 = !DILocation(line: 118, column: 13, scope: !371)
!373 = !DILocation(line: 119, column: 9, scope: !371)
!374 = !DILocation(line: 120, column: 57, scope: !375)
!375 = distinct !DILexicalBlock(scope: !368, file: !27, line: 119, column: 16)
!376 = !DILocation(line: 120, column: 13, scope: !375)
!377 = !DILocation(line: 121, column: 14, scope: !375, atomGroup: 10, atomRank: 2)
!378 = !DILocation(line: 0, scope: !368)
!379 = !DILocation(line: 123, column: 24, scope: !314)
!380 = !DILocation(line: 123, column: 23, scope: !314)
!381 = !DILocalVariable(name: "ref", scope: !382, file: !27, line: 39, type: !391)
!382 = distinct !DISubprogram(name: "PassWin_SetUv", scope: !27, file: !27, line: 38, type: !383, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !386, keyInstructions: true)
!383 = !DISubroutineType(types: !384)
!384 = !{null, !194, !385, !385, !343}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!386 = !{!387, !388, !389, !390, !381}
!387 = !DILocalVariable(name: "flash", arg: 1, scope: !382, file: !27, line: 38, type: !194)
!388 = !DILocalVariable(name: "parent", arg: 2, scope: !382, file: !27, line: 38, type: !385)
!389 = !DILocalVariable(name: "name", arg: 3, scope: !382, file: !27, line: 38, type: !385)
!390 = !DILocalVariable(name: "uv", arg: 4, scope: !382, file: !27, line: 38, type: !343)
!391 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !7, line: 35, baseType: !392)
!392 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !7, line: 32, size: 64, elements: !393)
!393 = !{!394, !395}
!394 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !392, file: !7, line: 33, baseType: !12, size: 32)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !392, file: !7, line: 34, baseType: !12, size: 32, offset: 32)
!396 = !DILocation(line: 0, scope: !382, inlinedAt: !397)
!397 = distinct !DILocation(line: 123, column: 9, scope: !314)
!398 = !DILocation(line: 39, column: 5, scope: !382, inlinedAt: !397)
!399 = !DILocation(line: 41, column: 5, scope: !382, inlinedAt: !397)
!400 = !DILocation(line: 42, column: 5, scope: !382, inlinedAt: !397)
!401 = !DILocation(line: 43, column: 1, scope: !382, inlinedAt: !397)
!402 = !DILocation(line: 124, column: 15, scope: !403, atomGroup: 11, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !314, file: !27, line: 124, column: 13)
!404 = !DILocation(line: 128, column: 17, scope: !293)
!405 = !DILocation(line: 128, column: 16, scope: !293)
!406 = !DILocation(line: 128, column: 5, scope: !293)
!407 = !DILocation(line: 129, column: 1, scope: !293)
!408 = !DILocation(line: 129, column: 1, scope: !293, atomGroup: 13, atomRank: 1)
!409 = !DISubprogram(name: "ChrPass_GetText", scope: !64, file: !64, line: 75, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!410 = !DISubroutineType(types: !411)
!411 = !{!385}
!412 = !DISubprogram(name: "Flash_Advance", scope: !7, file: !7, line: 101, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = !DISubprogram(name: "sprintf", scope: !7, file: !7, line: 87, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DISubroutineType(types: !415)
!415 = !{!12, !385, !121, null}
!416 = !DISubprogram(name: "Flash_Draw", scope: !7, file: !7, line: 102, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = distinct !DISubprogram(name: "PassWin_Open", scope: !27, file: !27, line: 132, type: !418, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !423, keyInstructions: true)
!418 = !DISubroutineType(types: !419)
!419 = !{null, !420, !12}
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 64)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !13, line: 16, baseType: !422)
!422 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!423 = !{!424, !425, !426, !437}
!424 = !DILocalVariable(name: "items", arg: 1, scope: !417, file: !27, line: 132, type: !420)
!425 = !DILocalVariable(name: "chara", arg: 2, scope: !417, file: !27, line: 132, type: !12)
!426 = !DILocalVariable(name: "pass", scope: !417, file: !27, line: 133, type: !427)
!427 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaChrPass", file: !64, line: 72, baseType: !428)
!428 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaChrPass", file: !64, line: 67, size: 352, elements: !429)
!429 = !{!430, !431, !435, !436}
!430 = !DIDerivedType(tag: DW_TAG_member, name: "charId", scope: !428, file: !64, line: 68, baseType: !12, size: 32)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !428, file: !64, line: 69, baseType: !432, size: 256, offset: 32)
!432 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 256, elements: !433)
!433 = !{!434}
!434 = !DISubrange(count: 8)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "extraSlots", scope: !428, file: !64, line: 70, baseType: !12, size: 32, offset: 288)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !428, file: !64, line: 71, baseType: !12, size: 32, offset: 320)
!437 = !DILocalVariable(name: "i", scope: !417, file: !27, line: 134, type: !12)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 0, scope: !417)
!440 = !DILocation(line: 133, column: 5, scope: !417)
!441 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 4, atomRank: 3)
!442 = distinct !DILexicalBlock(scope: !443, file: !27, line: 136, column: 29)
!443 = distinct !DILexicalBlock(scope: !417, file: !27, line: 136, column: 5)
!444 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 4, atomRank: 2)
!445 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 4, atomRank: 1)
!446 = !DILocation(line: 137, column: 24, scope: !442)
!447 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 88, atomRank: 3)
!448 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 88, atomRank: 2)
!449 = !DILocation(line: 137, column: 9, scope: !442)
!450 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 88, atomRank: 1)
!451 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 92, atomRank: 3)
!452 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 92, atomRank: 2)
!453 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 92, atomRank: 1)
!454 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 96, atomRank: 3)
!455 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 96, atomRank: 2)
!456 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 96, atomRank: 1)
!457 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 100, atomRank: 3)
!458 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 100, atomRank: 2)
!459 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 100, atomRank: 1)
!460 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 104, atomRank: 3)
!461 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 104, atomRank: 2)
!462 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 104, atomRank: 1)
!463 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 108, atomRank: 3)
!464 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 108, atomRank: 2)
!465 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 108, atomRank: 1)
!466 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 112, atomRank: 3)
!467 = !DILocation(line: 137, column: 24, scope: !442, atomGroup: 112, atomRank: 2)
!468 = !DILocation(line: 137, column: 22, scope: !442, atomGroup: 112, atomRank: 1)
!469 = !DILocation(line: 139, column: 17, scope: !417, atomGroup: 7, atomRank: 1)
!470 = distinct !DIAssignID()
!471 = !DILocation(line: 140, column: 5, scope: !417)
!472 = !DILocation(line: 141, column: 22, scope: !417)
!473 = !DILocation(line: 141, column: 21, scope: !417)
!474 = !DILocation(line: 141, column: 5, scope: !417)
!475 = !DILocation(line: 142, column: 1, scope: !417)
!476 = !DILocation(line: 142, column: 1, scope: !417, atomGroup: 8, atomRank: 1)
!477 = !DISubprogram(name: "ChrPass_Encode", scope: !64, file: !64, line: 74, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{!12, !480}
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !427, size: 64)
!481 = !DISubprogram(name: "Flash_GotoLabel", scope: !7, file: !7, line: 104, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubroutineType(types: !483)
!483 = !{null, !194, !385, !12}
!484 = distinct !DISubprogram(name: "PassWin_OpenEx", scope: !27, file: !27, line: 145, type: !485, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !487, keyInstructions: true)
!485 = !DISubroutineType(types: !486)
!486 = !{null, !420, !12, !12}
!487 = !{!488, !489, !490, !491, !492}
!488 = !DILocalVariable(name: "items", arg: 1, scope: !484, file: !27, line: 145, type: !420)
!489 = !DILocalVariable(name: "chara", arg: 2, scope: !484, file: !27, line: 145, type: !12)
!490 = !DILocalVariable(name: "extraSlots", arg: 3, scope: !484, file: !27, line: 145, type: !12)
!491 = !DILocalVariable(name: "pass", scope: !484, file: !27, line: 146, type: !427)
!492 = !DILocalVariable(name: "i", scope: !484, file: !27, line: 147, type: !12)
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 0, scope: !484)
!495 = !DILocation(line: 146, column: 5, scope: !484)
!496 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 4, atomRank: 3)
!497 = distinct !DILexicalBlock(scope: !498, file: !27, line: 149, column: 29)
!498 = distinct !DILexicalBlock(scope: !484, file: !27, line: 149, column: 5)
!499 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 4, atomRank: 2)
!500 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 4, atomRank: 1)
!501 = !DILocation(line: 150, column: 24, scope: !497)
!502 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 118, atomRank: 3)
!503 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 118, atomRank: 2)
!504 = !DILocation(line: 150, column: 9, scope: !497)
!505 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 118, atomRank: 1)
!506 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 122, atomRank: 3)
!507 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 122, atomRank: 2)
!508 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 122, atomRank: 1)
!509 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 126, atomRank: 3)
!510 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 126, atomRank: 2)
!511 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 126, atomRank: 1)
!512 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 130, atomRank: 3)
!513 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 130, atomRank: 2)
!514 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 130, atomRank: 1)
!515 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 134, atomRank: 3)
!516 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 134, atomRank: 2)
!517 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 134, atomRank: 1)
!518 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 138, atomRank: 3)
!519 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 138, atomRank: 2)
!520 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 138, atomRank: 1)
!521 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 142, atomRank: 3)
!522 = !DILocation(line: 150, column: 24, scope: !497, atomGroup: 142, atomRank: 2)
!523 = !DILocation(line: 150, column: 22, scope: !497, atomGroup: 142, atomRank: 1)
!524 = !DILocation(line: 152, column: 17, scope: !484, atomGroup: 7, atomRank: 1)
!525 = distinct !DIAssignID()
!526 = !DILocation(line: 153, column: 10, scope: !484)
!527 = !DILocation(line: 153, column: 21, scope: !484, atomGroup: 8, atomRank: 1)
!528 = distinct !DIAssignID()
!529 = !DILocation(line: 154, column: 5, scope: !484)
!530 = !DILocation(line: 155, column: 22, scope: !484)
!531 = !DILocation(line: 155, column: 21, scope: !484)
!532 = !DILocation(line: 155, column: 5, scope: !484)
!533 = !DILocation(line: 156, column: 1, scope: !484)
!534 = !DILocation(line: 156, column: 1, scope: !484, atomGroup: 9, atomRank: 1)
!535 = distinct !DISubprogram(name: "PassWin_Close", scope: !27, file: !27, line: 159, type: !199, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!536 = !DILocation(line: 160, column: 22, scope: !535)
!537 = !DILocation(line: 160, column: 21, scope: !535)
!538 = !DILocation(line: 160, column: 5, scope: !535)
!539 = !DILocation(line: 161, column: 1, scope: !535, atomGroup: 1, atomRank: 1)
!540 = !DISubprogram(name: "Flash_FindLabel", scope: !7, file: !7, line: 105, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DISubroutineType(types: !542)
!542 = !{null, !194, !385, !385, !543}
!543 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !391, size: 64)
!544 = !DISubprogram(name: "Flash_ClipSetUv", scope: !7, file: !7, line: 108, type: !545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!545 = !DISubroutineType(types: !546)
!546 = !{null, !194, !543, !343}
