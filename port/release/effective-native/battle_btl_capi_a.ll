; ModuleID = '/src/src/battle/btl_capi_a.c'
source_filename = "/src/src/battle/btl_capi_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Quat = type { float, float, float, float }
%struct.Vec4 = type { float, float, float, float }

@gBtlChars = external local_unnamed_addr global i32, align 4
@switch.table.BtlCharApi_IsInRushSequence = private unnamed_addr constant [15 x i32] [i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1], align 4
@switch.table.BtlCharApi_IsChanging = private unnamed_addr constant [25 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetChara(i32 noundef %0) local_unnamed_addr #0 !dbg !29 {
    #dbg_value(i32 %0, !34, !DIExpression(), !141)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !142
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !143
    #dbg_value(ptr addrspace(271) %3, !35, !DIExpression(), !141)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !144
  br i1 %4, label %8, label %5, !dbg !146

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !147
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !149
  br label %8, !dbg !150

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !141
  ret i32 %9, !dbg !151
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !152 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetHeight(i32 noundef %0) local_unnamed_addr #0 !dbg !156 {
    #dbg_value(i32 %0, !160, !DIExpression(), !162)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !163
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !164
    #dbg_value(ptr addrspace(271) %3, !161, !DIExpression(), !162)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !165
  br i1 %4, label %8, label %5, !dbg !167

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4084, !dbg !168
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !170
  br label %8, !dbg !171

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 1.000000e+01, %1 ], !dbg !162
  ret float %9, !dbg !172
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetBodyUnkFF8(i32 noundef %0) local_unnamed_addr #0 !dbg !173 {
    #dbg_value(i32 %0, !175, !DIExpression(), !177)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !178
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !179
    #dbg_value(ptr addrspace(271) %3, !176, !DIExpression(), !177)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !180
  br i1 %4, label %8, label %5, !dbg !182

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4088, !dbg !183
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !185
  br label %8, !dbg !186

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 1.000000e+01, %1 ], !dbg !177
  ret float %9, !dbg !187
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetCenterHeight(i32 noundef %0) local_unnamed_addr #0 !dbg !188 {
    #dbg_value(i32 %0, !190, !DIExpression(), !192)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !193
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !194
    #dbg_value(ptr addrspace(271) %3, !191, !DIExpression(), !192)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !195
  br i1 %4, label %8, label %5, !dbg !197

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4092, !dbg !198
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !200
  br label %8, !dbg !201

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 5.000000e+00, %1 ], !dbg !192
  ret float %9, !dbg !202
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetBodyUnk1000(i32 noundef %0) local_unnamed_addr #0 !dbg !203 {
    #dbg_value(i32 %0, !205, !DIExpression(), !207)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !208
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !209
    #dbg_value(ptr addrspace(271) %3, !206, !DIExpression(), !207)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !210
  br i1 %4, label %8, label %5, !dbg !212

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4096, !dbg !213
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !215
  br label %8, !dbg !216

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 5.000000e+00, %1 ], !dbg !207
  ret float %9, !dbg !217
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 65536) i32 @BtlCharApi_ObjGetParamFlags0(i32 noundef %0) local_unnamed_addr #0 !dbg !218 {
    #dbg_value(i32 %0, !220, !DIExpression(), !222)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !223
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !224
    #dbg_value(ptr addrspace(271) %3, !221, !DIExpression(), !222)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !225
  br i1 %4, label %10, label %5, !dbg !227

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !228
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !228
  %8 = load i16, ptr addrspace(271) %7, align 4, !dbg !230
  %9 = zext i16 %8 to i32, !dbg !231
  br label %10, !dbg !232

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !222
  ret i32 %11, !dbg !233
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_ObjGetParamFlags(i32 noundef %0) local_unnamed_addr #0 !dbg !234 {
    #dbg_value(i32 %0, !236, !DIExpression(), !238)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !239
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !240
    #dbg_value(ptr addrspace(271) %3, !237, !DIExpression(), !238)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !241
  br i1 %4, label %10, label %5, !dbg !243

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !244
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !244
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !246
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !247
  br label %10, !dbg !248

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !238
  ret i32 %11, !dbg !249
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetAuraType(i32 noundef %0) local_unnamed_addr #0 !dbg !250 {
    #dbg_value(i32 %0, !252, !DIExpression(), !331)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !332
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !333
    #dbg_value(ptr addrspace(271) %3, !253, !DIExpression(), !331)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !334
  br i1 %4, label %13, label %5, !dbg !336

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #5, !dbg !337
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2624, !dbg !340
  %8 = load i32, ptr %7, align 8, !dbg !341
  %9 = and i32 %8, 262144, !dbg !342
  %10 = icmp eq i32 %9, 0, !dbg !343
  br i1 %10, label %11, label %30, !dbg !344

11:                                               ; preds = %5
  %12 = tail call i32 @BtlParam_GetAuraKind(ptr noundef %2) #5, !dbg !345
  br label %30, !dbg !346

13:                                               ; preds = %1
  %14 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !347
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !348
    #dbg_value(ptr addrspace(271) %15, !330, !DIExpression(), !331)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !349
  br i1 %16, label %30, label %17, !dbg !351

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2332, !dbg !352
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !352
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !355
  br i1 %20, label %30, label %21, !dbg !356

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2624, !dbg !357
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !359
  %24 = and i32 %23, 262144, !dbg !360
  %25 = icmp eq i32 %24, 0, !dbg !361
  br i1 %25, label %26, label %30, !dbg !362

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 3, !dbg !363
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !364
  %29 = sext i8 %28 to i32, !dbg !365
  br label %30, !dbg !366

30:                                               ; preds = %13, %21, %17, %5, %26, %11
  %31 = phi i32 [ 3, %21 ], [ %12, %11 ], [ 3, %5 ], [ 0, %17 ], [ %29, %26 ], [ 0, %13 ], !dbg !331
  ret i32 %31, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local i32 @BtlParam_GetAuraKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetParamUnkC8(i32 noundef %0) local_unnamed_addr #0 !dbg !378 {
    #dbg_value(i32 %0, !380, !DIExpression(), !382)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !383
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !384
    #dbg_value(ptr addrspace(271) %3, !381, !DIExpression(), !382)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !385
  br i1 %4, label %12, label %5, !dbg !387

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !388
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !388
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !389
  br i1 %8, label %12, label %9, !dbg !390

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !391
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !393
  br label %12, !dbg !394

12:                                               ; preds = %1, %5, %9
  %13 = phi float [ %11, %9 ], [ 0.000000e+00, %5 ], [ 0.000000e+00, %1 ], !dbg !382
  ret float %13, !dbg !395
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetCostume(i32 noundef %0) local_unnamed_addr #0 !dbg !396 {
    #dbg_value(i32 %0, !398, !DIExpression(), !400)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !401
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !402
    #dbg_value(ptr addrspace(271) %3, !399, !DIExpression(), !400)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !403
  br i1 %4, label %10, label %5, !dbg !405

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActive(ptr noundef %2) #5, !dbg !406
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !408
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !409
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !410
  br label %10, !dbg !411

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !400
  ret i32 %11, !dbg !412
}

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasKiBlastType2(i32 noundef %0) local_unnamed_addr #0 !dbg !417 {
    #dbg_value(i32 %0, !419, !DIExpression(), !423)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !424
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !425
    #dbg_value(ptr addrspace(271) %3, !420, !DIExpression(), !423)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !426
  br i1 %4, label %62, label %5, !dbg !428

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2340, !dbg !429
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !430
    #dbg_value(ptr addrspace(271) %7, !421, !DIExpression(), !423)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !431
  br i1 %8, label %62, label %9, !dbg !433

9:                                                ; preds = %5
    #dbg_value(i32 0, !422, !DIExpression(), !423)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !434
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !434
  %12 = icmp eq i8 %11, 2, !dbg !438
    #dbg_value(i32 0, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %12, label %62, label %13, !dbg !439

13:                                               ; preds = %9
    #dbg_value(i32 1, !422, !DIExpression(), !423)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 54, !dbg !434
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !434
  %16 = icmp eq i8 %15, 2, !dbg !440
    #dbg_value(i32 1, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %16, label %62, label %17, !dbg !441

17:                                               ; preds = %13
    #dbg_value(i32 2, !422, !DIExpression(), !423)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 106, !dbg !434
  %19 = load i8, ptr addrspace(271) %18, align 1, !dbg !434
  %20 = icmp eq i8 %19, 2, !dbg !442
    #dbg_value(i32 2, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %20, label %62, label %21, !dbg !443

21:                                               ; preds = %17
    #dbg_value(i32 3, !422, !DIExpression(), !423)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 158, !dbg !434
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !434
  %24 = icmp eq i8 %23, 2, !dbg !444
    #dbg_value(i32 3, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %24, label %62, label %25, !dbg !445

25:                                               ; preds = %21
    #dbg_value(i32 4, !422, !DIExpression(), !423)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 210, !dbg !434
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !434
  %28 = icmp eq i8 %27, 2, !dbg !446
    #dbg_value(i32 4, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %28, label %62, label %29, !dbg !447

29:                                               ; preds = %25
    #dbg_value(i32 5, !422, !DIExpression(), !423)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 262, !dbg !434
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !434
  %32 = icmp eq i8 %31, 2, !dbg !448
    #dbg_value(i32 5, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %32, label %62, label %33, !dbg !449

33:                                               ; preds = %29
    #dbg_value(i32 6, !422, !DIExpression(), !423)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 314, !dbg !434
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !434
  %36 = icmp eq i8 %35, 2, !dbg !450
    #dbg_value(i32 6, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %36, label %62, label %37, !dbg !451

37:                                               ; preds = %33
    #dbg_value(i32 7, !422, !DIExpression(), !423)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 366, !dbg !434
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !434
  %40 = icmp eq i8 %39, 2, !dbg !452
    #dbg_value(i32 7, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %40, label %62, label %41, !dbg !453

41:                                               ; preds = %37
    #dbg_value(i32 8, !422, !DIExpression(), !423)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 418, !dbg !434
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !434
  %44 = icmp eq i8 %43, 2, !dbg !454
    #dbg_value(i32 8, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %44, label %62, label %45, !dbg !455

45:                                               ; preds = %41
    #dbg_value(i32 9, !422, !DIExpression(), !423)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 470, !dbg !434
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !434
  %48 = icmp eq i8 %47, 2, !dbg !456
    #dbg_value(i32 9, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %48, label %62, label %49, !dbg !457

49:                                               ; preds = %45
    #dbg_value(i32 10, !422, !DIExpression(), !423)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 522, !dbg !434
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !434
  %52 = icmp eq i8 %51, 2, !dbg !458
    #dbg_value(i32 10, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %52, label %62, label %53, !dbg !459

53:                                               ; preds = %49
    #dbg_value(i32 11, !422, !DIExpression(), !423)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 574, !dbg !434
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !434
  %56 = icmp eq i8 %55, 2, !dbg !460
    #dbg_value(i32 11, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  br i1 %56, label %62, label %57, !dbg !461

57:                                               ; preds = %53
    #dbg_value(i32 12, !422, !DIExpression(), !423)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 626, !dbg !434
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !434
  %60 = icmp eq i8 %59, 2, !dbg !462
    #dbg_value(i32 12, !422, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !423)
  %61 = zext i1 %60 to i32, !dbg !463
  br label %62, !dbg !463

62:                                               ; preds = %57, %9, %13, %17, %21, %25, %29, %33, %37, %41, %45, %49, %53, %5, %1
  %63 = phi i32 [ 0, %5 ], [ 0, %1 ], [ 1, %9 ], [ 1, %41 ], [ 1, %13 ], [ %61, %57 ], [ 1, %17 ], [ 1, %37 ], [ 1, %21 ], [ 1, %53 ], [ 1, %25 ], [ 1, %45 ], [ 1, %29 ], [ 1, %49 ], [ 1, %33 ], !dbg !423
  ret i32 %63, !dbg !464
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasKiBlastType3(i32 noundef %0) local_unnamed_addr #0 !dbg !465 {
    #dbg_value(i32 %0, !467, !DIExpression(), !471)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !472
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !473
    #dbg_value(ptr addrspace(271) %3, !468, !DIExpression(), !471)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !474
  br i1 %4, label %62, label %5, !dbg !476

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2340, !dbg !477
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !478
    #dbg_value(ptr addrspace(271) %7, !469, !DIExpression(), !471)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !479
  br i1 %8, label %62, label %9, !dbg !481

9:                                                ; preds = %5
    #dbg_value(i32 0, !470, !DIExpression(), !471)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !482
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !482
  %12 = icmp eq i8 %11, 3, !dbg !486
    #dbg_value(i32 0, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %12, label %62, label %13, !dbg !487

13:                                               ; preds = %9
    #dbg_value(i32 1, !470, !DIExpression(), !471)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 54, !dbg !482
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !482
  %16 = icmp eq i8 %15, 3, !dbg !488
    #dbg_value(i32 1, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %16, label %62, label %17, !dbg !489

17:                                               ; preds = %13
    #dbg_value(i32 2, !470, !DIExpression(), !471)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 106, !dbg !482
  %19 = load i8, ptr addrspace(271) %18, align 1, !dbg !482
  %20 = icmp eq i8 %19, 3, !dbg !490
    #dbg_value(i32 2, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %20, label %62, label %21, !dbg !491

21:                                               ; preds = %17
    #dbg_value(i32 3, !470, !DIExpression(), !471)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 158, !dbg !482
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !482
  %24 = icmp eq i8 %23, 3, !dbg !492
    #dbg_value(i32 3, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %24, label %62, label %25, !dbg !493

25:                                               ; preds = %21
    #dbg_value(i32 4, !470, !DIExpression(), !471)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 210, !dbg !482
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !482
  %28 = icmp eq i8 %27, 3, !dbg !494
    #dbg_value(i32 4, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %28, label %62, label %29, !dbg !495

29:                                               ; preds = %25
    #dbg_value(i32 5, !470, !DIExpression(), !471)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 262, !dbg !482
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !482
  %32 = icmp eq i8 %31, 3, !dbg !496
    #dbg_value(i32 5, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %32, label %62, label %33, !dbg !497

33:                                               ; preds = %29
    #dbg_value(i32 6, !470, !DIExpression(), !471)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 314, !dbg !482
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !482
  %36 = icmp eq i8 %35, 3, !dbg !498
    #dbg_value(i32 6, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %36, label %62, label %37, !dbg !499

37:                                               ; preds = %33
    #dbg_value(i32 7, !470, !DIExpression(), !471)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 366, !dbg !482
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !482
  %40 = icmp eq i8 %39, 3, !dbg !500
    #dbg_value(i32 7, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %40, label %62, label %41, !dbg !501

41:                                               ; preds = %37
    #dbg_value(i32 8, !470, !DIExpression(), !471)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 418, !dbg !482
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !482
  %44 = icmp eq i8 %43, 3, !dbg !502
    #dbg_value(i32 8, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %44, label %62, label %45, !dbg !503

45:                                               ; preds = %41
    #dbg_value(i32 9, !470, !DIExpression(), !471)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 470, !dbg !482
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !482
  %48 = icmp eq i8 %47, 3, !dbg !504
    #dbg_value(i32 9, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %48, label %62, label %49, !dbg !505

49:                                               ; preds = %45
    #dbg_value(i32 10, !470, !DIExpression(), !471)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 522, !dbg !482
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !482
  %52 = icmp eq i8 %51, 3, !dbg !506
    #dbg_value(i32 10, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %52, label %62, label %53, !dbg !507

53:                                               ; preds = %49
    #dbg_value(i32 11, !470, !DIExpression(), !471)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 574, !dbg !482
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !482
  %56 = icmp eq i8 %55, 3, !dbg !508
    #dbg_value(i32 11, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  br i1 %56, label %62, label %57, !dbg !509

57:                                               ; preds = %53
    #dbg_value(i32 12, !470, !DIExpression(), !471)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 626, !dbg !482
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !482
  %60 = icmp eq i8 %59, 3, !dbg !510
    #dbg_value(i32 12, !470, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !471)
  %61 = zext i1 %60 to i32, !dbg !511
  br label %62, !dbg !511

62:                                               ; preds = %57, %9, %13, %17, %21, %25, %29, %33, %37, %41, %45, %49, %53, %5, %1
  %63 = phi i32 [ 0, %5 ], [ 0, %1 ], [ 1, %9 ], [ 1, %41 ], [ 1, %13 ], [ %61, %57 ], [ 1, %17 ], [ 1, %37 ], [ 1, %21 ], [ 1, %53 ], [ 1, %25 ], [ 1, %45 ], [ 1, %29 ], [ 1, %49 ], [ 1, %33 ], !dbg !471
  ret i32 %63, !dbg !512
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsFighter(i32 noundef %0) local_unnamed_addr #0 !dbg !513 {
    #dbg_value(i32 %0, !515, !DIExpression(), !516)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !517
  %3 = icmp ne ptr %2, null, !dbg !518
  %4 = zext i1 %3 to i32, !dbg !519
  ret i32 %4, !dbg !520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetObjIdOfPlayer(i32 noundef %0) local_unnamed_addr #0 !dbg !521 {
    #dbg_value(i32 %0, !523, !DIExpression(), !525)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #5, !dbg !526
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !527
    #dbg_value(ptr addrspace(271) %3, !524, !DIExpression(), !525)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !528
  br i1 %4, label %8, label %5, !dbg !530

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !531
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !533
  br label %8, !dbg !534

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ %0, %1 ], !dbg !525
  ret i32 %9, !dbg !535
}

; Function Attrs: noimplicitfloat
declare !dbg !536 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetPlayer(i32 noundef %0) local_unnamed_addr #0 !dbg !537 {
    #dbg_value(i32 %0, !539, !DIExpression(), !541)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !542
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !543
    #dbg_value(ptr addrspace(271) %3, !540, !DIExpression(), !541)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !544
  br i1 %4, label %7, label %5, !dbg !546

5:                                                ; preds = %1
  %6 = load i32, ptr addrspace(271) %3, align 4, !dbg !547
  br label %7, !dbg !549

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ -1, %1 ], !dbg !541
  ret i32 %8, !dbg !550
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetOpponentObjId(i32 noundef %0) local_unnamed_addr #0 !dbg !551 {
    #dbg_value(i32 %0, !553, !DIExpression(), !555)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !556
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !557
    #dbg_value(ptr addrspace(271) %3, !554, !DIExpression(), !555)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !558
  br i1 %4, label %7, label %5, !dbg !560

5:                                                ; preds = %1
  %6 = tail call i32 @BtlOpp_GetObjId(ptr noundef %2) #5, !dbg !561
  br label %7, !dbg !563

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !555
  ret i32 %8, !dbg !564
}

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local i32 @BtlOpp_GetObjId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetPartnerObjId(i32 noundef %0) local_unnamed_addr #0 !dbg !566 {
    #dbg_value(i32 %0, !568, !DIExpression(), !570)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !571
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !572
    #dbg_value(ptr addrspace(271) %3, !569, !DIExpression(), !570)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !573
  br i1 %4, label %12, label %5, !dbg !575

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4912, !dbg !576
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !576
  %8 = icmp eq i32 %7, 0, !dbg !578
  br i1 %8, label %12, label %9, !dbg !579

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4920, !dbg !580
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !581
  br label %12, !dbg !582

12:                                               ; preds = %5, %1, %9
  %13 = phi i32 [ %11, %9 ], [ %0, %1 ], [ %0, %5 ], !dbg !570
  ret i32 %13, !dbg !583
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetPlayerObjUnk9C(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !584 {
    #dbg_value(i32 %0, !588, !DIExpression(), !592)
    #dbg_value(i32 %1, !589, !DIExpression(), !592)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #5, !dbg !593
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !594
    #dbg_value(ptr addrspace(271) %4, !590, !DIExpression(), !592)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !595
  br i1 %5, label %16, label %6, !dbg !597

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %3) #5, !dbg !598
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !600
    #dbg_value(ptr addrspace(271) %8, !591, !DIExpression(), !592)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !601
  %10 = icmp ugt i32 %1, 4
  %11 = or i1 %10, %9, !dbg !603
  br i1 %11, label %16, label %12, !dbg !603

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 156, !dbg !604
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %13, i32 %1, !dbg !606
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !607
  br label %16, !dbg !608

16:                                               ; preds = %2, %6, %12
  %17 = phi i32 [ 0, %6 ], [ %15, %12 ], [ 0, %2 ], !dbg !592
  ret i32 %17, !dbg !609
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlCharApi_GetPlayerSuperData(i32 noundef %0) local_unnamed_addr #0 !dbg !610 {
    #dbg_value(i32 %0, !614, !DIExpression(), !617)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #5, !dbg !618
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !619
    #dbg_value(ptr addrspace(271) %3, !615, !DIExpression(), !617)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !620
  br i1 %4, label %13, label %5, !dbg !622

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #5, !dbg !623
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !625
    #dbg_value(ptr addrspace(271) %7, !616, !DIExpression(), !617)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !626
  br i1 %8, label %13, label %9, !dbg !628

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2348, !dbg !629
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !631
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !632
  br label %13, !dbg !633

13:                                               ; preds = %1, %5, %9
  %14 = phi ptr [ %12, %9 ], [ null, %5 ], [ null, %1 ], !dbg !617
  ret ptr %14, !dbg !634
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlCharApi_GetPlayerSkillData(i32 noundef %0) local_unnamed_addr #0 !dbg !635 {
    #dbg_value(i32 %0, !637, !DIExpression(), !640)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #5, !dbg !641
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !642
    #dbg_value(ptr addrspace(271) %3, !638, !DIExpression(), !640)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !643
  br i1 %4, label %13, label %5, !dbg !645

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #5, !dbg !646
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !648
    #dbg_value(ptr addrspace(271) %7, !639, !DIExpression(), !640)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !649
  br i1 %8, label %13, label %9, !dbg !651

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2352, !dbg !652
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 8, !dbg !654
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !655
  br label %13, !dbg !656

13:                                               ; preds = %1, %5, %9
  %14 = phi ptr [ %12, %9 ], [ null, %5 ], [ null, %1 ], !dbg !640
  ret ptr %14, !dbg !657
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetPlayerObjUnk58(i32 noundef %0) local_unnamed_addr #0 !dbg !658 {
    #dbg_value(i32 %0, !660, !DIExpression(), !663)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #5, !dbg !664
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !665
    #dbg_value(ptr addrspace(271) %3, !661, !DIExpression(), !663)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !666
  br i1 %4, label %12, label %5, !dbg !668

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #5, !dbg !669
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !671
    #dbg_value(ptr addrspace(271) %7, !662, !DIExpression(), !663)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !672
  br i1 %8, label %12, label %9, !dbg !674

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !675
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !677
  br label %12, !dbg !678

12:                                               ; preds = %1, %5, %9
  %13 = phi i32 [ %11, %9 ], [ 0, %5 ], [ 0, %1 ], !dbg !663
  ret i32 %13, !dbg !679
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !680 {
    #dbg_value(i32 %0, !685, !DIExpression(), !695)
    #dbg_value(ptr %1, !686, !DIExpression(), !695)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !696
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !697
    #dbg_value(ptr addrspace(271) %4, !687, !DIExpression(), !695)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !698
  br i1 %5, label %10, label %6, !dbg !699

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !700
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !701
    #dbg_value(ptr %8, !689, !DIExpression(), !702)
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !703
    #dbg_value(ptr %9, !693, !DIExpression(), !702)
    #dbg_value(ptr %1, !694, !DIExpression(), !702)
  tail call void @Vec4_Add(ptr noundef %1, ptr noundef %9, ptr noundef nonnull %8) #5, !dbg !704
  br label %18, !dbg !705

10:                                               ; preds = %2
  %11 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !706
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !707
    #dbg_value(ptr addrspace(271) %12, !688, !DIExpression(), !695)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !708
  br i1 %13, label %17, label %14, !dbg !710

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 2416, !dbg !711
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !713
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %16) #5, !dbg !714
  br label %18, !dbg !715

17:                                               ; preds = %10
  tail call void @Vec4_SetZeroW1(ptr noundef %1) #5, !dbg !716
  br label %18, !dbg !717

18:                                               ; preds = %17, %14, %6
  ret void, !dbg !718
}

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !729 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetBasePos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !732 {
    #dbg_value(i32 %0, !734, !DIExpression(), !743)
    #dbg_value(ptr %1, !735, !DIExpression(), !743)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !744
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !745
    #dbg_value(ptr addrspace(271) %4, !736, !DIExpression(), !743)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !746
  br i1 %5, label %8, label %6, !dbg !747

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !748
    #dbg_value(ptr %7, !738, !DIExpression(), !749)
    #dbg_value(ptr %1, !742, !DIExpression(), !749)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %7) #5, !dbg !750
  br label %16, !dbg !751

8:                                                ; preds = %2
  %9 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !752
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !753
    #dbg_value(ptr addrspace(271) %10, !737, !DIExpression(), !743)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !754
  br i1 %11, label %15, label %12, !dbg !756

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2416, !dbg !757
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !759
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %14) #5, !dbg !760
  br label %16, !dbg !761

15:                                               ; preds = %8
  tail call void @Vec4_SetZeroW1(ptr noundef %1) #5, !dbg !762
  br label %16, !dbg !763

16:                                               ; preds = %15, %12, %6
  ret void, !dbg !764
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !765 {
    #dbg_value(i32 %0, !767, !DIExpression(), !776)
    #dbg_value(ptr %1, !768, !DIExpression(), !776)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !777
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !778
    #dbg_value(ptr addrspace(271) %4, !769, !DIExpression(), !776)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !779
  br i1 %5, label %9, label %6, !dbg !780

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !781
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !782
    #dbg_value(ptr %8, !771, !DIExpression(), !783)
    #dbg_value(ptr %1, !775, !DIExpression(), !783)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %8) #5, !dbg !784
  br label %17, !dbg !785

9:                                                ; preds = %2
  %10 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !786
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !787
    #dbg_value(ptr addrspace(271) %11, !770, !DIExpression(), !776)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !788
  br i1 %12, label %16, label %13, !dbg !790

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2400, !dbg !791
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !793
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %15) #5, !dbg !794
  br label %17, !dbg !795

16:                                               ; preds = %9
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !796
  br label %17, !dbg !797

17:                                               ; preds = %16, %13, %6
  ret void, !dbg !798
}

; Function Attrs: noimplicitfloat
declare !dbg !799 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetModelRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !800 {
  %3 = alloca %struct.Quat, align 4, !DIAssignID !840
    #dbg_assign(i1 poison, !804, !DIExpression(), !840, ptr %3, !DIExpression(), !841)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !842
    #dbg_assign(i1 poison, !812, !DIExpression(), !842, ptr %4, !DIExpression(), !841)
    #dbg_value(i32 %0, !802, !DIExpression(), !841)
    #dbg_value(ptr %1, !803, !DIExpression(), !841)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !843
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !844
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !845
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !846
    #dbg_value(ptr addrspace(271) %6, !813, !DIExpression(), !841)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !847
  br i1 %7, label %13, label %8, !dbg !848

8:                                                ; preds = %2
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #5, !dbg !849
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !850
    #dbg_value(ptr %10, !831, !DIExpression(), !851)
    #dbg_value(ptr %1, !835, !DIExpression(), !851)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %10) #5, !dbg !852
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #5, !dbg !853
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !854
    #dbg_value(ptr %12, !836, !DIExpression(), !855)
    #dbg_value(ptr %1, !838, !DIExpression(), !855)
    #dbg_value(ptr %1, !839, !DIExpression(), !855)
  tail call void @Vec4_Add(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %12) #5, !dbg !856
  tail call void @BtlUtil_WrapAngles(ptr noundef %1, ptr noundef %1) #5, !dbg !857
  br label %27, !dbg !858

13:                                               ; preds = %2
  %14 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !859
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !861
    #dbg_value(ptr addrspace(271) %15, !814, !DIExpression(), !841)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !862
  br i1 %16, label %26, label %17, !dbg !864

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2400, !dbg !865
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !867
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %19) #5, !dbg !868
  %20 = tail call ptr @BtlObj_GetNode(ptr noundef %14, i32 noundef 0) #5, !dbg !869
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !870
    #dbg_value(ptr addrspace(271) %21, !815, !DIExpression(), !841)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !871
  br i1 %22, label %27, label %23, !dbg !873

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 160, !dbg !874
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !876
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %25) #5, !dbg !877
  call void @Quat_ToEuler(ptr noundef nonnull %4, ptr noundef nonnull %3) #5, !dbg !878
  call void @Vec4_Add(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %4) #5, !dbg !879
  call void @BtlUtil_WrapAngles(ptr noundef %1, ptr noundef %1) #5, !dbg !880
  br label %27, !dbg !881

26:                                               ; preds = %13
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !882
  br label %27

27:                                               ; preds = %26, %23, %17, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !884
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !884
  ret void, !dbg !885
}

; Function Attrs: noimplicitfloat
declare !dbg !886 dso_local void @BtlUtil_WrapAngles(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !887 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local void @Quat_ToEuler(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetYaw(i32 noundef %0) local_unnamed_addr #0 !dbg !895 {
    #dbg_value(i32 %0, !897, !DIExpression(), !900)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !901
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !902
    #dbg_value(ptr addrspace(271) %3, !898, !DIExpression(), !900)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !903
  br i1 %4, label %9, label %5, !dbg !905

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %2) #5, !dbg !906
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 148, !dbg !908
  %8 = load float, ptr %7, align 4, !dbg !909
  br label %16, !dbg !910

9:                                                ; preds = %1
  %10 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !911
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !912
    #dbg_value(ptr addrspace(271) %11, !899, !DIExpression(), !900)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !913
  br i1 %12, label %16, label %13, !dbg !915

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2404, !dbg !916
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !918
  br label %16, !dbg !919

16:                                               ; preds = %9, %13, %5
  %17 = phi float [ %8, %5 ], [ %15, %13 ], [ 0.000000e+00, %9 ], !dbg !900
  ret float %17, !dbg !920
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetVelocity(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !921 {
    #dbg_value(i32 %0, !923, !DIExpression(), !931)
    #dbg_value(ptr %1, !924, !DIExpression(), !931)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !932
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !933
    #dbg_value(ptr addrspace(271) %4, !925, !DIExpression(), !931)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !934
  br i1 %5, label %9, label %6, !dbg !935

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !936
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !937
    #dbg_value(ptr %8, !926, !DIExpression(), !938)
    #dbg_value(ptr %1, !930, !DIExpression(), !938)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %8) #5, !dbg !939
  br label %10, !dbg !940

9:                                                ; preds = %2
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !941
  br label %10, !dbg !942

10:                                               ; preds = %9, %6
  ret void, !dbg !943
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetFrameMove(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !944 {
    #dbg_value(i32 %0, !946, !DIExpression(), !954)
    #dbg_value(ptr %1, !947, !DIExpression(), !954)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !955
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !956
    #dbg_value(ptr addrspace(271) %4, !948, !DIExpression(), !954)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !957
  br i1 %5, label %9, label %6, !dbg !958

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !959
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 64, !dbg !960
    #dbg_value(ptr %8, !949, !DIExpression(), !961)
    #dbg_value(ptr %1, !953, !DIExpression(), !961)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %8) #5, !dbg !962
  br label %10, !dbg !963

9:                                                ; preds = %2
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !964
  br label %10, !dbg !965

10:                                               ; preds = %9, %6
  ret void, !dbg !966
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetDir(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !967 {
    #dbg_value(i32 %0, !969, !DIExpression(), !977)
    #dbg_value(ptr %1, !970, !DIExpression(), !977)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !978
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !979
    #dbg_value(ptr addrspace(271) %4, !971, !DIExpression(), !977)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !980
  br i1 %5, label %9, label %6, !dbg !981

6:                                                ; preds = %2
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !982
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 128, !dbg !983
    #dbg_value(ptr %8, !972, !DIExpression(), !984)
    #dbg_value(ptr %1, !976, !DIExpression(), !984)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %8) #5, !dbg !985
  br label %10, !dbg !986

9:                                                ; preds = %2
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !987
  br label %10, !dbg !988

10:                                               ; preds = %9, %6
  ret void, !dbg !989
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetSpeed(i32 noundef %0) local_unnamed_addr #0 !dbg !990 {
    #dbg_value(i32 %0, !992, !DIExpression(), !994)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !995
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !996
    #dbg_value(ptr addrspace(271) %3, !993, !DIExpression(), !994)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !997
  br i1 %4, label %9, label %5, !dbg !999

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %2) #5, !dbg !1000
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 152, !dbg !1002
  %8 = load float, ptr %7, align 4, !dbg !1003
  br label %9, !dbg !1004

9:                                                ; preds = %1, %5
  %10 = phi float [ %8, %5 ], [ 0.000000e+00, %1 ], !dbg !994
  ret float %10, !dbg !1005
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetFallSpeed(i32 noundef %0) local_unnamed_addr #0 !dbg !1006 {
    #dbg_value(i32 %0, !1008, !DIExpression(), !1010)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1011
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1012
    #dbg_value(ptr addrspace(271) %3, !1009, !DIExpression(), !1010)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1013
  br i1 %4, label %9, label %5, !dbg !1015

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %2) #5, !dbg !1016
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !1018
  %8 = load float, ptr %7, align 4, !dbg !1019
  br label %9, !dbg !1020

9:                                                ; preds = %1, %5
  %10 = phi float [ %8, %5 ], [ 0.000000e+00, %1 ], !dbg !1010
  ret float %10, !dbg !1021
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetGroundY(i32 noundef %0) local_unnamed_addr #0 !dbg !1022 {
    #dbg_value(i32 %0, !1024, !DIExpression(), !1026)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1027
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1028
    #dbg_value(ptr addrspace(271) %3, !1025, !DIExpression(), !1026)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1029
  br i1 %4, label %9, label %5, !dbg !1031

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %2) #5, !dbg !1032
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 180, !dbg !1034
  %8 = load float, ptr %7, align 4, !dbg !1035
  br label %9, !dbg !1036

9:                                                ; preds = %1, %5
  %10 = phi float [ %8, %5 ], [ 0.000000e+00, %1 ], !dbg !1026
  ret float %10, !dbg !1037
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetAltitude(i32 noundef %0) local_unnamed_addr #0 !dbg !1038 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1042
    #dbg_assign(i1 poison, !1041, !DIExpression(), !1042, ptr %2, !DIExpression(), !1043)
    #dbg_value(i32 %0, !1040, !DIExpression(), !1043)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1044
  call void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef nonnull %2) #7, !dbg !1045
    #dbg_value(i32 %0, !1024, !DIExpression(), !1046)
  %3 = call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1048
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1049
    #dbg_value(ptr addrspace(271) %4, !1025, !DIExpression(), !1046)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1050
  br i1 %5, label %10, label %6, !dbg !1051

6:                                                ; preds = %1
  %7 = call ptr @BtlChar_GetPos(ptr noundef %3) #5, !dbg !1052
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 180, !dbg !1053
  %9 = load float, ptr %8, align 4, !dbg !1054
  br label %10, !dbg !1055

10:                                               ; preds = %1, %6
  %11 = phi float [ %9, %6 ], [ 0.000000e+00, %1 ], !dbg !1046
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1056
  %13 = load float, ptr %12, align 4, !dbg !1056
  %14 = fsub float %11, %13, !dbg !1057
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1058
  ret float %14, !dbg !1059
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1060 {
    #dbg_value(i32 %0, !1064, !DIExpression(), !1069)
    #dbg_value(i32 %1, !1065, !DIExpression(), !1069)
    #dbg_value(ptr %2, !1066, !DIExpression(), !1069)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1070
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1071
    #dbg_value(ptr addrspace(271) %5, !1067, !DIExpression(), !1069)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1072
  br i1 %6, label %20, label %7, !dbg !1072

7:                                                ; preds = %3
  %8 = tail call ptr @BtlObj_GetNode(ptr noundef %4, i32 noundef %1) #5, !dbg !1074
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1076
    #dbg_value(ptr addrspace(271) %9, !1068, !DIExpression(), !1069)
  %10 = tail call fastcc i32 @Port_ImportedMuzzle(ptr noundef %4, i32 noundef %1, ptr noundef %8, ptr noundef %2) #7, !dbg !1077
  %11 = icmp eq i32 %10, 0, !dbg !1079
  br i1 %11, label %12, label %21, !dbg !1080

12:                                               ; preds = %7
  %13 = icmp eq ptr addrspace(271) %9, null, !dbg !1081
  br i1 %13, label %17, label %14, !dbg !1083

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !1084
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1086
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %16) #5, !dbg !1087
  br label %21, !dbg !1088

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2416, !dbg !1089
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1090
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %19) #5, !dbg !1091
  br label %21, !dbg !1092

20:                                               ; preds = %3
  tail call void @Vec4_SetZeroW1(ptr noundef %2) #5, !dbg !1094
  br label %21, !dbg !1096

21:                                               ; preds = %17, %7, %20, %14
  ret void, !dbg !1097
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Port_ImportedMuzzle(ptr noundef %0, i32 noundef %1, ptr noundef readonly captures(address) %2, ptr noundef writeonly captures(none) %3) unnamed_addr #0 !dbg !1098 {
    #dbg_value(ptr %0, !1102, !DIExpression(), !1108)
    #dbg_value(i32 %1, !1103, !DIExpression(), !1108)
    #dbg_value(ptr %2, !1104, !DIExpression(), !1108)
    #dbg_value(ptr %3, !1105, !DIExpression(), !1108)
  %5 = icmp eq ptr %0, null, !dbg !1109
  br i1 %5, label %96, label %6, !dbg !1111

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1112
  %8 = load i32, ptr %7, align 4, !dbg !1112
  %9 = icmp eq i32 %8, 213, !dbg !1113
  br i1 %9, label %14, label %10, !dbg !1114

10:                                               ; preds = %6
  %11 = icmp ne i32 %8, 245, !dbg !1115
  %12 = icmp ne i32 %1, 54
  %13 = or i1 %12, %11, !dbg !1116
  br i1 %13, label %96, label %16, !dbg !1116

14:                                               ; preds = %6
  %15 = icmp eq i32 %1, 54, !dbg !1117
  br i1 %15, label %16, label %96, !dbg !1118

16:                                               ; preds = %10, %14
  %17 = tail call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 21) #5, !dbg !1119
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1120
    #dbg_value(ptr addrspace(271) %18, !1106, !DIExpression(), !1108)
  %19 = tail call ptr @BtlObj_GetNode(ptr noundef nonnull %0, i32 noundef 35) #5, !dbg !1121
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !1122
    #dbg_value(ptr addrspace(271) %20, !1107, !DIExpression(), !1108)
  %21 = load i32, ptr %7, align 4, !dbg !1123
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !1124
  %23 = load float, ptr %22, align 4, !dbg !1124
  %24 = icmp eq ptr %2, null, !dbg !1125
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !1126
  %26 = select i1 %24, ptr addrspacecast (ptr addrspace(271) null to ptr), ptr %25, !dbg !1126
  %27 = icmp eq ptr addrspace(271) %18, null, !dbg !1127
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 64, !dbg !1128
  %29 = select i1 %27, ptr addrspace(271) null, ptr addrspace(271) %28, !dbg !1128
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1129
  %31 = icmp eq ptr addrspace(271) %20, null, !dbg !1130
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !1131
  %33 = select i1 %31, ptr addrspace(271) null, ptr addrspace(271) %32, !dbg !1131
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1132
    #dbg_value(i32 %21, !1133, !DIExpression(), !1150)
    #dbg_value(i32 %1, !1142, !DIExpression(), !1150)
    #dbg_value(float %23, !1143, !DIExpression(), !1150)
    #dbg_value(ptr %26, !1144, !DIExpression(), !1150)
    #dbg_value(ptr %30, !1145, !DIExpression(), !1150)
    #dbg_value(ptr %34, !1146, !DIExpression(), !1150)
    #dbg_value(ptr %3, !1147, !DIExpression(), !1150)
  %35 = and i32 %21, -33, !dbg !1152
  %36 = icmp eq i32 %35, 213, !dbg !1152
  %37 = icmp ne ptr %30, null
  %38 = and i1 %36, %37, !dbg !1152
  %39 = icmp ne ptr %34, null
  %40 = and i1 %38, %39, !dbg !1152
  br i1 %40, label %41, label %96, !dbg !1152

41:                                               ; preds = %16
    #dbg_value(i64 0, !1148, !DIExpression(), !1150)
  %42 = load float, ptr %30, align 4, !dbg !1154
  %43 = tail call float @llvm.fabs.f32(float %42), !dbg !1157
  %44 = fcmp olt float %43, 1.000000e+05, !dbg !1157
  br i1 %44, label %70, label %96, !dbg !1157

45:                                               ; preds = %70
    #dbg_value(i64 1, !1148, !DIExpression(), !1150)
  %46 = getelementptr inbounds nuw i8, ptr %30, i64 4, !dbg !1154
  %47 = load float, ptr %46, align 4, !dbg !1154
  %48 = tail call float @llvm.fabs.f32(float %47), !dbg !1158
  %49 = fcmp olt float %48, 1.000000e+05, !dbg !1158
  br i1 %49, label %50, label %96, !dbg !1158

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr %34, i64 4, !dbg !1159
  %52 = load float, ptr %51, align 4, !dbg !1159
  %53 = tail call float @llvm.fabs.f32(float %52), !dbg !1160
  %54 = fcmp olt float %53, 1.000000e+05, !dbg !1160
    #dbg_value(i64 1, !1148, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1150)
  br i1 %54, label %55, label %96, !dbg !1160

55:                                               ; preds = %50
    #dbg_value(i64 2, !1148, !DIExpression(), !1150)
  %56 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !1154
  %57 = load float, ptr %56, align 4, !dbg !1154
  %58 = tail call float @llvm.fabs.f32(float %57), !dbg !1161
  %59 = fcmp olt float %58, 1.000000e+05, !dbg !1161
  br i1 %59, label %60, label %96, !dbg !1161

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr %34, i64 8, !dbg !1159
  %62 = load float, ptr %61, align 4, !dbg !1159
  %63 = tail call float @llvm.fabs.f32(float %62), !dbg !1162
  %64 = fcmp olt float %63, 1.000000e+05, !dbg !1162
    #dbg_value(i64 2, !1148, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1150)
  br i1 %64, label %65, label %96, !dbg !1162

65:                                               ; preds = %60
    #dbg_value(i64 3, !1148, !DIExpression(), !1150)
  %66 = fadd float %47, %52, !dbg !1163
  %67 = fmul float %66, 5.000000e-01, !dbg !1164
    #dbg_value(float %67, !1149, !DIExpression(), !1150)
  %68 = fsub float %23, %67, !dbg !1165
  %69 = fcmp ogt float %68, 5.000000e-01, !dbg !1167
  br i1 %69, label %74, label %96, !dbg !1168

70:                                               ; preds = %41
  %71 = load float, ptr %34, align 4, !dbg !1159
  %72 = tail call float @llvm.fabs.f32(float %71), !dbg !1169
  %73 = fcmp olt float %72, 1.000000e+05, !dbg !1169
    #dbg_value(i64 0, !1148, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1150)
  br i1 %73, label %45, label %96, !dbg !1169

74:                                               ; preds = %65
  %75 = icmp eq ptr %26, null, !dbg !1170
  br i1 %75, label %82, label %76, !dbg !1171

76:                                               ; preds = %74
  %77 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !1172
  %78 = load float, ptr %77, align 4, !dbg !1172
  %79 = fadd float %23, %67, !dbg !1173
  %80 = fmul float %79, 5.000000e-01, !dbg !1174
  %81 = fcmp olt float %78, %80, !dbg !1175
  br i1 %81, label %96, label %82, !dbg !1176

82:                                               ; preds = %76, %74
    #dbg_value(i64 0, !1148, !DIExpression(), !1150)
  %83 = fadd float %42, %71, !dbg !1177
  %84 = fmul float %83, 5.000000e-01, !dbg !1179
  store float %84, ptr %3, align 4, !dbg !1180
    #dbg_value(i64 1, !1148, !DIExpression(), !1150)
  %85 = load float, ptr %46, align 4, !dbg !1181
  %86 = load float, ptr %51, align 4, !dbg !1182
  %87 = fadd float %85, %86, !dbg !1177
  %88 = fmul float %87, 5.000000e-01, !dbg !1183
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1184
  store float %88, ptr %89, align 4, !dbg !1185
    #dbg_value(i64 2, !1148, !DIExpression(), !1150)
  %90 = load float, ptr %56, align 4, !dbg !1181
  %91 = load float, ptr %61, align 4, !dbg !1182
  %92 = fadd float %90, %91, !dbg !1177
  %93 = fmul float %92, 5.000000e-01, !dbg !1186
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1184
  store float %93, ptr %94, align 4, !dbg !1187
    #dbg_value(i64 3, !1148, !DIExpression(), !1150)
  %95 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1188
  store float 1.000000e+00, ptr %95, align 4, !dbg !1189
  br label %96, !dbg !1190

96:                                               ; preds = %82, %76, %70, %65, %60, %55, %50, %45, %41, %16, %4, %10, %14
  %97 = phi i32 [ 0, %4 ], [ 0, %14 ], [ 0, %10 ], [ 0, %16 ], [ 0, %76 ], [ 1, %82 ], [ 0, %65 ], [ 0, %60 ], [ 0, %55 ], [ 0, %50 ], [ 0, %45 ], [ 0, %70 ], [ 0, %41 ], !dbg !1108
  ret i32 %97, !dbg !1191
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodeUnk90(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1192 {
    #dbg_value(i32 %0, !1194, !DIExpression(), !1199)
    #dbg_value(i32 %1, !1195, !DIExpression(), !1199)
    #dbg_value(ptr %2, !1196, !DIExpression(), !1199)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1200
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1201
    #dbg_value(ptr addrspace(271) %5, !1197, !DIExpression(), !1199)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1202
  br i1 %6, label %17, label %7, !dbg !1202

7:                                                ; preds = %3
  %8 = tail call ptr @BtlObj_GetNode(ptr noundef %4, i32 noundef %1) #5, !dbg !1204
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1206
    #dbg_value(ptr addrspace(271) %9, !1198, !DIExpression(), !1199)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1207
  br i1 %10, label %14, label %11, !dbg !1209

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 144, !dbg !1210
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1212
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %13) #5, !dbg !1213
  br label %18, !dbg !1214

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2416, !dbg !1215
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1216
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %16) #5, !dbg !1217
  br label %18, !dbg !1218

17:                                               ; preds = %3
  tail call void @Vec4_SetZeroW1(ptr noundef %2) #5, !dbg !1220
  br label %18, !dbg !1222

18:                                               ; preds = %14, %17, %11
  ret void, !dbg !1223
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodeMtx(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1224 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1242
    #dbg_assign(i1 poison, !1234, !DIExpression(), !1242, ptr %4, !DIExpression(), !1243)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1244
    #dbg_assign(i1 poison, !1240, !DIExpression(), !1244, ptr %5, !DIExpression(), !1245)
    #dbg_value(i32 %0, !1229, !DIExpression(), !1246)
    #dbg_value(i32 %1, !1230, !DIExpression(), !1246)
    #dbg_value(ptr %2, !1231, !DIExpression(), !1246)
  %6 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1247
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1248
    #dbg_value(ptr addrspace(271) %7, !1232, !DIExpression(), !1246)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1249
  br i1 %8, label %27, label %9, !dbg !1249

9:                                                ; preds = %3
  %10 = tail call ptr @BtlObj_GetNode(ptr noundef %6, i32 noundef %1) #5, !dbg !1250
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1251
    #dbg_value(ptr addrspace(271) %11, !1233, !DIExpression(), !1246)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1252
  br i1 %12, label %21, label %13, !dbg !1253

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1254
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1255
  tail call void @Mtx_Copy(ptr noundef %2, ptr noundef %15) #5, !dbg !1256
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1257
  %16 = call fastcc i32 @Port_ImportedMuzzle(ptr noundef %6, i32 noundef %1, ptr noundef %10, ptr noundef nonnull %4) #7, !dbg !1258
  %17 = icmp eq i32 %16, 0, !dbg !1260
  br i1 %17, label %20, label %18, !dbg !1261

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1262
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef nonnull %4) #5, !dbg !1263
  br label %20, !dbg !1263

20:                                               ; preds = %18, %13
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1264
  br label %28, !dbg !1265

21:                                               ; preds = %9
  tail call void @Mtx_StoreIdentity(ptr noundef %2) #5, !dbg !1266
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1267
  %22 = call fastcc i32 @Port_ImportedMuzzle(ptr noundef %6, i32 noundef %1, ptr noundef null, ptr noundef nonnull %5) #7, !dbg !1268
  %23 = icmp eq i32 %22, 0, !dbg !1270
  br i1 %23, label %26, label %24, !dbg !1271

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1272
  call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef nonnull %5) #5, !dbg !1273
  br label %26, !dbg !1273

26:                                               ; preds = %24, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1274
  br label %28, !dbg !1275

27:                                               ; preds = %3
  tail call void @Mtx_StoreIdentity(ptr noundef %2) #5, !dbg !1277
  br label %28, !dbg !1279

28:                                               ; preds = %26, %27, %20
  ret void, !dbg !1280
}

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodeMtx50(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1287 {
    #dbg_value(i32 %0, !1289, !DIExpression(), !1294)
    #dbg_value(i32 %1, !1290, !DIExpression(), !1294)
    #dbg_value(ptr %2, !1291, !DIExpression(), !1294)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1295
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1296
    #dbg_value(ptr addrspace(271) %5, !1292, !DIExpression(), !1294)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1297
  br i1 %6, label %15, label %7, !dbg !1297

7:                                                ; preds = %3
  %8 = tail call ptr @BtlObj_GetNode(ptr noundef %4, i32 noundef %1) #5, !dbg !1299
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1301
    #dbg_value(ptr addrspace(271) %9, !1293, !DIExpression(), !1294)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1302
  br i1 %10, label %14, label %11, !dbg !1304

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1305
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1307
  tail call void @Mtx_Copy(ptr noundef %2, ptr noundef %13) #5, !dbg !1308
  br label %16, !dbg !1309

14:                                               ; preds = %7
  tail call void @Mtx_StoreIdentity(ptr noundef %2) #5, !dbg !1310
  br label %16, !dbg !1311

15:                                               ; preds = %3
  tail call void @Mtx_StoreIdentity(ptr noundef %2) #5, !dbg !1313
  br label %16, !dbg !1315

16:                                               ; preds = %14, %15, %11
  ret void, !dbg !1316
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodeRot(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1317 {
    #dbg_value(i32 %0, !1319, !DIExpression(), !1323)
    #dbg_value(i32 %1, !1320, !DIExpression(), !1323)
    #dbg_value(ptr %2, !1321, !DIExpression(), !1323)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1324
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1325
    #dbg_value(ptr addrspace(271) %5, !1322, !DIExpression(), !1323)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1326
  br i1 %6, label %8, label %7, !dbg !1328

7:                                                ; preds = %3
  tail call void @BtlObj_GetNodeVelocity(ptr noundef %4, i32 noundef %1, ptr noundef %2) #5, !dbg !1329
  br label %9, !dbg !1331

8:                                                ; preds = %3
  tail call void @Vec4_SetZero(ptr noundef %2) #5, !dbg !1332
  br label %9, !dbg !1333

9:                                                ; preds = %8, %7
  ret void, !dbg !1334
}

; Function Attrs: noimplicitfloat
declare !dbg !1335 dso_local void @BtlObj_GetNodeVelocity(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetNodeQuat(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1338 {
    #dbg_value(i32 %0, !1342, !DIExpression(), !1347)
    #dbg_value(i32 %1, !1343, !DIExpression(), !1347)
    #dbg_value(ptr %2, !1344, !DIExpression(), !1347)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1348
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1349
    #dbg_value(ptr addrspace(271) %5, !1345, !DIExpression(), !1347)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1350
  br i1 %6, label %15, label %7, !dbg !1350

7:                                                ; preds = %3
  %8 = tail call ptr @BtlObj_GetNode(ptr noundef %4, i32 noundef %1) #5, !dbg !1352
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1354
    #dbg_value(ptr addrspace(271) %9, !1346, !DIExpression(), !1347)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1355
  br i1 %10, label %14, label %11, !dbg !1357

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 160, !dbg !1358
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1360
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %13) #5, !dbg !1361
  br label %16, !dbg !1362

14:                                               ; preds = %7
  tail call void @Quat_SetIdentity(ptr noundef %2) #5, !dbg !1363
  br label %16, !dbg !1364

15:                                               ; preds = %3
  tail call void @Quat_SetIdentity(ptr noundef %2) #5, !dbg !1366
  br label %16, !dbg !1368

16:                                               ; preds = %14, %15, %11
  ret void, !dbg !1369
}

; Function Attrs: noimplicitfloat
declare !dbg !1370 dso_local void @Quat_SetIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetPartUnk5C(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1373 {
    #dbg_value(i32 %0, !1377, !DIExpression(), !1390)
    #dbg_value(i32 %1, !1378, !DIExpression(), !1390)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1391
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1392
    #dbg_value(ptr addrspace(271) %4, !1379, !DIExpression(), !1390)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1393
  br i1 %5, label %13, label %6, !dbg !1395

6:                                                ; preds = %2
  %7 = tail call ptr @BtlObj_FindBound(ptr noundef %3, i32 noundef %1) #5, !dbg !1396
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1398
    #dbg_value(ptr addrspace(271) %8, !1380, !DIExpression(), !1390)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1399
  br i1 %9, label %13, label %10, !dbg !1401

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 92, !dbg !1402
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1404
  br label %13, !dbg !1405

13:                                               ; preds = %2, %6, %10
  %14 = phi float [ %12, %10 ], [ 1.000000e+00, %6 ], [ 1.000000e+00, %2 ], !dbg !1390
  ret float %14, !dbg !1406
}

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local ptr @BtlObj_FindBound(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetCloseRange(i32 noundef %0) local_unnamed_addr #0 !dbg !1411 {
    #dbg_value(i32 %0, !1413, !DIExpression(), !1415)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1416
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1417
    #dbg_value(ptr addrspace(271) %3, !1414, !DIExpression(), !1415)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1418
  br i1 %4, label %7, label %5, !dbg !1420

5:                                                ; preds = %1
  %6 = tail call float @BtlChar_GetSpacing(ptr noundef %2, i32 noundef 0) #5, !dbg !1421
  br label %7, !dbg !1422

7:                                                ; preds = %1, %5
  %8 = phi float [ %6, %5 ], [ 0.000000e+00, %1 ], !dbg !1415
  ret float %8, !dbg !1423
}

; Function Attrs: noimplicitfloat
declare !dbg !1424 dso_local float @BtlChar_GetSpacing(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_ObjExistsF(i32 noundef %0) local_unnamed_addr #0 !dbg !1427 {
    #dbg_value(i32 %0, !1429, !DIExpression(), !1430)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1431
  %3 = icmp eq ptr %2, null, !dbg !1433
  %4 = select i1 %3, float 0.000000e+00, float 1.000000e+00, !dbg !1430
  ret float %4, !dbg !1434
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsClose(i32 noundef %0) local_unnamed_addr #0 !dbg !1435 {
    #dbg_value(i32 %0, !1437, !DIExpression(), !1439)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1440
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1441
    #dbg_value(ptr addrspace(271) %3, !1438, !DIExpression(), !1439)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1442
  br i1 %4, label %7, label %5, !dbg !1444

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 19) #5, !dbg !1445
  br label %7, !dbg !1447

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1439
  ret i32 %8, !dbg !1448
}

; Function Attrs: noimplicitfloat
declare !dbg !1449 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsSightBlocked(i32 noundef %0) local_unnamed_addr #0 !dbg !1452 {
    #dbg_value(i32 %0, !1454, !DIExpression(), !1456)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1457
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1458
    #dbg_value(ptr addrspace(271) %3, !1455, !DIExpression(), !1456)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1459
  br i1 %4, label %7, label %5, !dbg !1461

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 186) #5, !dbg !1462
  br label %7, !dbg !1464

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1456
  ret i32 %8, !dbg !1465
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsOnGround(i32 noundef %0) local_unnamed_addr #0 !dbg !1466 {
    #dbg_value(i32 %0, !1468, !DIExpression(), !1470)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1471
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1472
    #dbg_value(ptr addrspace(271) %3, !1469, !DIExpression(), !1470)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1473
  br i1 %4, label %7, label %5, !dbg !1475

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 15) #5, !dbg !1476
  br label %7, !dbg !1478

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1470
  ret i32 %8, !dbg !1479
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsInWater(i32 noundef %0) local_unnamed_addr #0 !dbg !1480 {
    #dbg_value(i32 %0, !1482, !DIExpression(), !1484)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1485
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1486
    #dbg_value(ptr addrspace(271) %3, !1483, !DIExpression(), !1484)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1487
  br i1 %4, label %7, label %5, !dbg !1489

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 17) #5, !dbg !1490
  br label %7, !dbg !1492

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1484
  ret i32 %8, !dbg !1493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsHidden(i32 noundef %0) local_unnamed_addr #0 !dbg !1494 {
    #dbg_value(i32 %0, !1496, !DIExpression(), !1498)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1499
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1500
    #dbg_value(ptr addrspace(271) %3, !1497, !DIExpression(), !1498)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1501
  br i1 %4, label %11, label %5, !dbg !1503

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !1504
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !1506
  %8 = lshr i32 %7, 1, !dbg !1507
  %9 = and i32 %8, 1, !dbg !1507
  %10 = xor i32 %9, 1, !dbg !1507
  br label %11, !dbg !1508

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !1498
  ret i32 %12, !dbg !1509
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsFrozen(i32 noundef %0) local_unnamed_addr #0 !dbg !1510 {
    #dbg_value(i32 %0, !1512, !DIExpression(), !1514)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1515
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1516
    #dbg_value(ptr addrspace(271) %3, !1513, !DIExpression(), !1514)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1517
  br i1 %4, label %7, label %5, !dbg !1519

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_IsFrozen(ptr noundef %2) #5, !dbg !1520
  br label %7, !dbg !1522

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1514
  ret i32 %8, !dbg !1523
}

; Function Attrs: noimplicitfloat
declare !dbg !1524 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_AnyFrozen() local_unnamed_addr #0 !dbg !1525 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1530
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1532
  br i1 %2, label %15, label %3, !dbg !1533

3:                                                ; preds = %0
    #dbg_value(i32 0, !1529, !DIExpression(), !1534)
  %4 = tail call i32 @BtlChar_GetCount() #5, !dbg !1535
  %5 = icmp sgt i32 %4, 0, !dbg !1538
  br i1 %5, label %10, label %15, !dbg !1539

6:                                                ; preds = %10
  %7 = add nuw nsw i32 %11, 1, !dbg !1540
    #dbg_value(i32 %7, !1529, !DIExpression(), !1534)
  %8 = tail call i32 @BtlChar_GetCount() #5, !dbg !1535
  %9 = icmp slt i32 %7, %8, !dbg !1541
  br i1 %9, label %10, label %15, !dbg !1542, !llvm.loop !1543

10:                                               ; preds = %3, %6
  %11 = phi i32 [ %7, %6 ], [ 0, %3 ]
    #dbg_value(i32 %11, !1529, !DIExpression(), !1534)
  %12 = tail call ptr @BtlChar_Get(i32 noundef %11) #5, !dbg !1546
  %13 = tail call i32 @BtlChar_IsFrozen(ptr noundef %12) #5, !dbg !1549
  %14 = icmp eq i32 %13, 0, !dbg !1550
    #dbg_value(i32 %11, !1529, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1534)
  br i1 %14, label %6, label %15, !dbg !1551

15:                                               ; preds = %10, %6, %3, %0
  %16 = phi i32 [ 0, %0 ], [ 0, %3 ], [ 1, %10 ], [ 0, %6 ], !dbg !1534
  ret i32 %16, !dbg !1552
}

; Function Attrs: noimplicitfloat
declare !dbg !1553 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestStageBreakA(i32 noundef %0) local_unnamed_addr #0 !dbg !1554 {
    #dbg_value(i32 %0, !1556, !DIExpression(), !1558)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1559
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1560
    #dbg_value(ptr addrspace(271) %3, !1557, !DIExpression(), !1558)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1561
  br i1 %4, label %14, label %5, !dbg !1563

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetFlags(ptr noundef %2) #5, !dbg !1564
  %7 = and i32 %6, 2048, !dbg !1567
  %8 = icmp eq i32 %7, 0, !dbg !1568
  br i1 %8, label %12, label %9, !dbg !1569

9:                                                ; preds = %5
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 10) #5, !dbg !1570
  %11 = icmp eq i32 %10, 0, !dbg !1571
  br i1 %11, label %14, label %12, !dbg !1572

12:                                               ; preds = %9, %5
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 9) #5, !dbg !1573
  br label %14, !dbg !1574

14:                                               ; preds = %1, %9, %12
  %15 = phi i32 [ %13, %12 ], [ 1, %9 ], [ 0, %1 ], !dbg !1558
  ret i32 %15, !dbg !1575
}

; Function Attrs: noimplicitfloat
declare !dbg !1576 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestStageBreakB(i32 noundef %0) local_unnamed_addr #0 !dbg !1577 {
    #dbg_value(i32 %0, !1579, !DIExpression(), !1581)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1582
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1583
    #dbg_value(ptr addrspace(271) %3, !1580, !DIExpression(), !1581)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1584
  br i1 %4, label %13, label %5, !dbg !1586

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 33) #5, !dbg !1587
  %7 = icmp eq i32 %6, 0, !dbg !1590
  br i1 %7, label %8, label %13, !dbg !1591

8:                                                ; preds = %5
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 34) #5, !dbg !1592
  %10 = icmp eq i32 %9, 0, !dbg !1594
  br i1 %10, label %11, label %13, !dbg !1595

11:                                               ; preds = %8
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 10) #5, !dbg !1596
  br label %13, !dbg !1597

13:                                               ; preds = %1, %8, %5, %11
  %14 = phi i32 [ 0, %8 ], [ 0, %5 ], [ %12, %11 ], [ 0, %1 ], !dbg !1581
  ret i32 %14, !dbg !1598
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetChargeRate(i32 noundef %0) local_unnamed_addr #0 !dbg !1599 {
    #dbg_value(i32 %0, !1601, !DIExpression(), !1604)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1605
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1606
    #dbg_value(ptr addrspace(271) %3, !1602, !DIExpression(), !1604)
    #dbg_value(float 0.000000e+00, !1603, !DIExpression(), !1604)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1607
  br i1 %4, label %14, label %5, !dbg !1609

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3448, !dbg !1610
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1610
  %8 = fcmp ogt float %7, 0.000000e+00, !dbg !1612
  %9 = select i1 %8, float %7, float 0.000000e+00, !dbg !1613
    #dbg_value(float %9, !1603, !DIExpression(), !1604)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3564, !dbg !1614
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !1614
  %12 = fcmp ogt float %11, %9, !dbg !1616
  %13 = select i1 %12, float %11, float %9, !dbg !1617
    #dbg_value(float %13, !1603, !DIExpression(), !1604)
  br label %14, !dbg !1618

14:                                               ; preds = %1, %5
  %15 = phi float [ %13, %5 ], [ 0.000000e+00, %1 ], !dbg !1604
  ret float %15, !dbg !1619
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 6) i32 @BtlCharApi_GetActionFxKind(i32 noundef %0) local_unnamed_addr #0 !dbg !1620 {
    #dbg_value(i32 %0, !1622, !DIExpression(), !1624)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1625
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1626
    #dbg_value(ptr addrspace(271) %3, !1623, !DIExpression(), !1624)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1627
  br i1 %4, label %10, label %5, !dbg !1629

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !1630
  switch i32 %6, label %9 [
    i32 187, label %10
    i32 23, label %7
    i32 24, label %10
    i32 243, label %7
    i32 301, label %8
    i32 302, label %8
    i32 303, label %8
  ], !dbg !1632

7:                                                ; preds = %5, %5
  br label %10, !dbg !1633

8:                                                ; preds = %5, %5, %5
  br label %10, !dbg !1635

9:                                                ; preds = %5
  br label %10, !dbg !1636

10:                                               ; preds = %1, %5, %5, %9, %8, %7
  %11 = phi i32 [ 1, %9 ], [ 5, %8 ], [ 3, %7 ], [ 4, %5 ], [ 4, %5 ], [ 0, %1 ], !dbg !1624
  ret i32 %11, !dbg !1637
}

; Function Attrs: noimplicitfloat
declare !dbg !1638 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @BtlCharApi_GetClashBias() local_unnamed_addr #3 !dbg !1639 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1642
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1644
  br i1 %2, label %6, label %3, !dbg !1645

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 92, !dbg !1646
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !1648
  br label %6, !dbg !1649

6:                                                ; preds = %0, %3
  %7 = phi float [ %5, %3 ], [ 0.000000e+00, %0 ], !dbg !1650
  ret float %7, !dbg !1651
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetBlindRatio(i32 noundef %0) local_unnamed_addr #0 !dbg !1652 {
    #dbg_value(i32 %0, !1654, !DIExpression(), !1656)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1657
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1658
    #dbg_value(ptr addrspace(271) %3, !1655, !DIExpression(), !1656)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1659
  br i1 %4, label %11, label %5, !dbg !1661

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4092, !dbg !1662
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1662
  %8 = sitofp i32 %7 to float, !dbg !1663
  %9 = fdiv float %8, 9.000000e+01, !dbg !1664
  %10 = tail call float @BtlUtil_ClampF(float noundef %9, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1665
  br label %11, !dbg !1666

11:                                               ; preds = %1, %5
  %12 = phi float [ %10, %5 ], [ 0.000000e+00, %1 ], !dbg !1656
  ret float %12, !dbg !1667
}

; Function Attrs: noimplicitfloat
declare !dbg !1668 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 3) i32 @BtlCharApi_GetRushFinishPhase(i32 noundef %0) local_unnamed_addr #0 !dbg !1671 {
    #dbg_value(i32 %0, !1673, !DIExpression(), !1679)
    #dbg_value(i32 -1, !1674, !DIExpression(), !1679)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1680
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1681
    #dbg_value(ptr addrspace(271) %3, !1675, !DIExpression(), !1679)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1682
  br i1 %4, label %39, label %5, !dbg !1684

5:                                                ; preds = %1
    #dbg_value(i32 %0, !1685, !DIExpression(), !1689)
  %6 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1692
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1693
    #dbg_value(ptr addrspace(271) %7, !1688, !DIExpression(), !1689)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1694
  br i1 %8, label %39, label %9, !dbg !1696

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #5, !dbg !1697
  switch i32 %10, label %39 [
    i32 301, label %11
    i32 302, label %11
    i32 303, label %11
    i32 313, label %11
    i32 314, label %11
    i32 315, label %11
  ], !dbg !1699

11:                                               ; preds = %9, %9, %9, %9, %9, %9
  %12 = load i32, ptr addrspace(271) %3, align 4, !dbg !1700
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3732, !dbg !1702
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1702
  %15 = icmp eq i32 %12, %14, !dbg !1703
  br i1 %15, label %16, label %24, !dbg !1704

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3800, !dbg !1705
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1705
  %19 = icmp eq i32 %18, 0, !dbg !1708
  br i1 %19, label %39, label %20, !dbg !1709

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3744, !dbg !1710
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1710
  %23 = add nsw i32 %22, -1, !dbg !1712
    #dbg_value(i32 %23, !1674, !DIExpression(), !1679)
  br label %31, !dbg !1713

24:                                               ; preds = %11
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3804, !dbg !1714
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1714
  %27 = icmp eq i32 %26, 0, !dbg !1717
  br i1 %27, label %39, label %28, !dbg !1718

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3756, !dbg !1719
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1721
    #dbg_value(i32 %30, !1674, !DIExpression(), !1679)
  br label %31, !dbg !1722

31:                                               ; preds = %28, %20
  %32 = phi i32 [ %23, %20 ], [ %30, %28 ], !dbg !1679
    #dbg_value(i32 %32, !1674, !DIExpression(), !1679)
  %33 = icmp slt i32 %32, 0, !dbg !1723
  br i1 %33, label %39, label %34, !dbg !1725

34:                                               ; preds = %31
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #5, !dbg !1726
    #dbg_value(i32 %35, !1676, !DIExpression(), !1727)
    #dbg_value(ptr addrspace(271) %3, !1678, !DIExpression(), !1727)
  %36 = tail call i32 @BtlAct_GetMotionLevel(ptr noundef %2, i32 noundef %35) #5, !dbg !1728
  %37 = icmp slt i32 %36, %32, !dbg !1729
  %38 = select i1 %37, i32 2, i32 1, !dbg !1730
  br label %39, !dbg !1731

39:                                               ; preds = %24, %16, %9, %5, %31, %1, %34
  %40 = phi i32 [ -1, %1 ], [ -1, %9 ], [ %38, %34 ], [ 0, %31 ], [ -1, %5 ], [ 0, %16 ], [ 0, %24 ], !dbg !1679
  ret i32 %40, !dbg !1732
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsInRushSequence(i32 noundef %0) local_unnamed_addr #0 !dbg !1686 {
    #dbg_value(i32 %0, !1685, !DIExpression(), !1733)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1734
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1735
    #dbg_value(ptr addrspace(271) %3, !1688, !DIExpression(), !1733)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1736
  br i1 %4, label %13, label %5, !dbg !1737

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !1738
  %7 = add i32 %6, -301, !dbg !1739
  %8 = icmp ult i32 %7, 15, !dbg !1739
  br i1 %8, label %9, label %13, !dbg !1739

9:                                                ; preds = %5
  %10 = zext nneg i32 %7 to i64, !dbg !1739
  %11 = getelementptr inbounds nuw i32, ptr @switch.table.BtlCharApi_IsInRushSequence, i64 %10, !dbg !1739
  %12 = load i32, ptr %11, align 4, !dbg !1739
  br label %13, !dbg !1739

13:                                               ; preds = %5, %9, %1
  %14 = phi i32 [ 0, %1 ], [ %12, %9 ], [ 0, %5 ], !dbg !1733
  ret i32 %14, !dbg !1740
}

; Function Attrs: noimplicitfloat
declare !dbg !1741 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1742 dso_local i32 @BtlAct_GetMotionLevel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ObjPushYaw(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1743 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1753
    #dbg_assign(i1 poison, !1751, !DIExpression(), !1753, ptr %5, !DIExpression(), !1754)
    #dbg_value(i32 %0, !1747, !DIExpression(), !1754)
    #dbg_value(float %1, !1748, !DIExpression(), !1754)
    #dbg_value(float %2, !1749, !DIExpression(), !1754)
    #dbg_value(float %3, !1750, !DIExpression(), !1754)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1755
  %6 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1756
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1757
    #dbg_value(ptr addrspace(271) %7, !1752, !DIExpression(), !1754)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1758
  br i1 %8, label %17, label %9, !dbg !1760

9:                                                ; preds = %4
  %10 = tail call float @Mathf_Sin(float noundef %1) #5, !dbg !1761
  %11 = fmul float %2, %10, !dbg !1763
  store float %11, ptr %5, align 4, !dbg !1764, !DIAssignID !1765
    #dbg_assign(float %11, !1751, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1765, ptr %5, !DIExpression(), !1754)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1766
  store float 0.000000e+00, ptr %12, align 4, !dbg !1767, !DIAssignID !1768
    #dbg_assign(float 0.000000e+00, !1751, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1768, ptr %12, !DIExpression(), !1754)
  %13 = tail call float @Mathf_Cos(float noundef %1) #5, !dbg !1769
  %14 = fmul float %2, %13, !dbg !1770
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1771
  store float %14, ptr %15, align 4, !dbg !1772, !DIAssignID !1773
    #dbg_assign(float %14, !1751, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1773, ptr %15, !DIExpression(), !1754)
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1774
  store float 0.000000e+00, ptr %16, align 4, !dbg !1775, !DIAssignID !1776
    #dbg_assign(float 0.000000e+00, !1751, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1776, ptr %16, !DIExpression(), !1754)
  call void @BtlObj_AddPush(ptr noundef %6, ptr noundef nonnull %5, float noundef %3) #5, !dbg !1777
  br label %17, !dbg !1778

17:                                               ; preds = %9, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1779
  ret void, !dbg !1780
}

; Function Attrs: noimplicitfloat
declare !dbg !1781 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1784 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1785 dso_local void @BtlObj_AddPush(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ObjPushDir(i32 noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1788 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1799
    #dbg_assign(i1 poison, !1796, !DIExpression(), !1799, ptr %5, !DIExpression(), !1800)
    #dbg_value(i32 %0, !1792, !DIExpression(), !1800)
    #dbg_value(ptr %1, !1793, !DIExpression(), !1800)
    #dbg_value(float %2, !1794, !DIExpression(), !1800)
    #dbg_value(float %3, !1795, !DIExpression(), !1800)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1801
  %6 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1802
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1803
    #dbg_value(ptr addrspace(271) %7, !1797, !DIExpression(), !1800)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1804
  br i1 %8, label %14, label %9, !dbg !1806

9:                                                ; preds = %4
  %10 = tail call float @Vec3_Length(ptr noundef %1) #5, !dbg !1807
    #dbg_value(float %10, !1798, !DIExpression(), !1800)
  %11 = fcmp olt float %10, 0x3F1A36E2E0000000, !dbg !1809
  br i1 %11, label %14, label %12, !dbg !1811

12:                                               ; preds = %9
  %13 = fdiv float 1.000000e+00, %10, !dbg !1812
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef %1, float noundef %13) #5, !dbg !1813
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %2) #5, !dbg !1814
  call void @BtlObj_AddPush(ptr noundef %6, ptr noundef nonnull %5, float noundef %3) #5, !dbg !1815
  br label %14, !dbg !1816

14:                                               ; preds = %4, %12, %9
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1817
  ret void, !dbg !1818
}

; Function Attrs: noimplicitfloat
declare !dbg !1819 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1822 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetRadius(i32 noundef %0) local_unnamed_addr #0 !dbg !1825 {
    #dbg_value(i32 %0, !1827, !DIExpression(), !1830)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1831
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1832
    #dbg_value(ptr addrspace(271) %3, !1828, !DIExpression(), !1830)
    #dbg_value(float -1.000000e+00, !1829, !DIExpression(), !1830)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1833
  br i1 %4, label %23, label %5, !dbg !1835

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !1836
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1836
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1839
  br i1 %8, label %19, label %9, !dbg !1840

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1841
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !1843
    #dbg_value(float %11, !1829, !DIExpression(), !1830)
  %12 = fcmp ogt float %11, 0.000000e+00, !dbg !1844
  br i1 %12, label %13, label %16, !dbg !1846

13:                                               ; preds = %9
  %14 = tail call float @Port_GiantScale(ptr noundef %2) #5, !dbg !1847
  %15 = fmul float %11, %14, !dbg !1849
    #dbg_value(float %15, !1829, !DIExpression(), !1830)
  br label %16, !dbg !1850

16:                                               ; preds = %9, %13
  %17 = phi float [ %15, %13 ], [ %11, %9 ], !dbg !1830
    #dbg_value(float %17, !1829, !DIExpression(), !1830)
  %18 = fcmp ugt float %17, 0.000000e+00, !dbg !1851
  br i1 %18, label %23, label %19, !dbg !1853

19:                                               ; preds = %5, %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4080, !dbg !1854
  %21 = load float, ptr addrspace(271) %20, align 8, !dbg !1854
  %22 = fmul float %21, 0x3FFCCCCCC0000000, !dbg !1856
    #dbg_value(float %22, !1829, !DIExpression(), !1830)
  br label %23, !dbg !1857

23:                                               ; preds = %1, %16, %19
  %24 = phi float [ %17, %16 ], [ %22, %19 ], [ 0.000000e+00, %1 ], !dbg !1830
  ret float %24, !dbg !1858
}

; Function Attrs: noimplicitfloat
declare !dbg !1859 dso_local float @Port_GiantScale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetBodyPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1864 {
    #dbg_value(i32 %0, !1866, !DIExpression(), !1869)
    #dbg_value(ptr %1, !1867, !DIExpression(), !1869)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1870
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1871
    #dbg_value(ptr addrspace(271) %4, !1868, !DIExpression(), !1869)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1872
  br i1 %5, label %10, label %6, !dbg !1874

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4000, !dbg !1875
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !1875
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1877
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %9) #5, !dbg !1878
  br label %10, !dbg !1879

10:                                               ; preds = %6, %2
  ret void, !dbg !1880
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_CalcAimDir(i32 noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !1881 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1923
    #dbg_assign(i1 poison, !1891, !DIExpression(), !1923, ptr %7, !DIExpression(), !1924)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1925
    #dbg_assign(i1 poison, !1892, !DIExpression(), !1925, ptr %8, !DIExpression(), !1924)
    #dbg_value(i32 %0, !1885, !DIExpression(), !1924)
    #dbg_value(i32 %1, !1886, !DIExpression(), !1924)
    #dbg_value(ptr %2, !1887, !DIExpression(), !1924)
    #dbg_value(ptr %3, !1888, !DIExpression(), !1924)
    #dbg_value(float %4, !1889, !DIExpression(), !1924)
    #dbg_value(float %5, !1890, !DIExpression(), !1924)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1926
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1927
  %9 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1928
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1929
    #dbg_value(ptr addrspace(271) %10, !1893, !DIExpression(), !1924)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1930
  br i1 %11, label %12, label %13, !dbg !1932

12:                                               ; preds = %6
  tail call void @Vec4_SetZero(ptr noundef %3) #5, !dbg !1933
  br label %127, !dbg !1935

13:                                               ; preds = %6
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef %9) #5, !dbg !1936
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1937
    #dbg_value(ptr addrspace(271) %15, !1894, !DIExpression(), !1924)
  call void @BtlOpp_GetNodePos(ptr noundef %9, i32 noundef %1, ptr noundef nonnull %7) #5, !dbg !1938
  call void @Vec4_Sub(ptr noundef %3, ptr noundef nonnull %7, ptr noundef %2) #5, !dbg !1939
    #dbg_value(i32 %0, !1940, !DIExpression(), !1944)
  %16 = call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1946
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1947
    #dbg_value(ptr addrspace(271) %17, !1943, !DIExpression(), !1944)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1948
  br i1 %18, label %38, label %19, !dbg !1950

19:                                               ; preds = %13
  %20 = call i32 @BtlAct_GetCurrent(ptr noundef %16) #5, !dbg !1951
  %21 = call i32 @BtlAct_IsTechniqueId(i32 noundef %20) #5, !dbg !1953
  %22 = icmp eq i32 %21, 0, !dbg !1954
  br i1 %22, label %38, label %23, !dbg !1955

23:                                               ; preds = %19
  %24 = call i32 @BtlAct_GetCurrentClass(ptr noundef %9) #5, !dbg !1956
    #dbg_value(i32 %24, !1899, !DIExpression(), !1957)
    #dbg_value(ptr addrspace(271) %10, !1904, !DIExpression(), !1957)
  %25 = call i32 @BtlSuper_GetFlags(ptr noundef %9, i32 noundef %24) #5, !dbg !1958
  %26 = and i32 %25, 262144, !dbg !1959
  %27 = icmp eq i32 %26, 0, !dbg !1960
  br i1 %27, label %38, label %28, !dbg !1961

28:                                               ; preds = %23
  %29 = call float @BtlUtil_LengthXZ(ptr noundef %3) #5, !dbg !1962
    #dbg_value(float %29, !1896, !DIExpression(), !1924)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !1964
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !1964
  %32 = call float @Mathf_Sin(float noundef %31) #5, !dbg !1965
  %33 = fmul float %29, %32, !dbg !1966
  store float %33, ptr %3, align 4, !dbg !1967
  %34 = load float, ptr addrspace(271) %30, align 4, !dbg !1968
  %35 = call float @Mathf_Cos(float noundef %34) #5, !dbg !1969
  %36 = fmul float %29, %35, !dbg !1970
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1971
  store float %36, ptr %37, align 4, !dbg !1972
  br label %38, !dbg !1973

38:                                               ; preds = %13, %23, %28, %19
  %39 = call float @Vec3_Length(ptr noundef %3) #5, !dbg !1974
    #dbg_value(float %39, !1896, !DIExpression(), !1924)
  %40 = fcmp olt float %39, 0x3F1A36E2E0000000, !dbg !1975
  br i1 %40, label %41, label %50, !dbg !1977

41:                                               ; preds = %38
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !1978
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1978
  %44 = call float @Mathf_Sin(float noundef %43) #5, !dbg !1980
  store float %44, ptr %3, align 4, !dbg !1981
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1982
  store float 0.000000e+00, ptr %45, align 4, !dbg !1983
  %46 = load float, ptr addrspace(271) %42, align 4, !dbg !1984
  %47 = call float @Mathf_Cos(float noundef %46) #5, !dbg !1985
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1986
  store float %47, ptr %48, align 4, !dbg !1987
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1988
  store float 0.000000e+00, ptr %49, align 4, !dbg !1989
  br label %127, !dbg !1990

50:                                               ; preds = %38
  %51 = fdiv float 1.000000e+00, %39, !dbg !1991
  call void @Vec4_Scale(ptr noundef %3, ptr noundef %3, float noundef %51) #5, !dbg !1992
  call void @BtlOpp_GetDelta(ptr noundef %9, ptr noundef nonnull %8) #5, !dbg !1993
  %52 = load float, ptr %3, align 4, !dbg !1994
  %53 = load float, ptr %8, align 4, !dbg !1996
  %54 = fmul float %52, %53, !dbg !1997
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1998
  %56 = load float, ptr %55, align 4, !dbg !1998
  %57 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1999
  %58 = load float, ptr %57, align 4, !dbg !1999
  %59 = fmul float %56, %58, !dbg !2000
  %60 = fadd float %54, %59, !dbg !2001
  %61 = fcmp olt float %60, 0.000000e+00, !dbg !2002
  br i1 %61, label %62, label %65, !dbg !2003

62:                                               ; preds = %50
  %63 = fneg float %52, !dbg !2004
  store float %63, ptr %3, align 4, !dbg !2006
  %64 = fneg float %56, !dbg !2007
  store float %64, ptr %55, align 4, !dbg !2008
  br label %65, !dbg !2009

65:                                               ; preds = %62, %50
  %66 = call float @Mathf_Sin(float noundef %4) #5, !dbg !2010
    #dbg_value(float %66, !1897, !DIExpression(), !1924)
  %67 = call float @Mathf_Sin(float noundef %5) #5, !dbg !2011
    #dbg_value(float %67, !1898, !DIExpression(), !1924)
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2012
  %69 = load float, ptr %68, align 4, !dbg !2012
  %70 = fcmp olt float %69, %66, !dbg !2013
  br i1 %70, label %71, label %96, !dbg !2014

71:                                               ; preds = %65
  %72 = call float @llvm.fabs.f32(float %69), !dbg !2015
  %73 = fcmp olt float %72, 0x3FEFF7CEC0000000, !dbg !2016
  %74 = fmul float %66, %66, !dbg !2017
  %75 = fsub float 1.000000e+00, %74, !dbg !2017
  %76 = call float @Port_sqrtf(float noundef %75) #5, !dbg !2017
  br i1 %73, label %77, label %87, !dbg !2018

77:                                               ; preds = %71
    #dbg_value(float %76, !1905, !DIExpression(), !2019)
  %78 = load float, ptr %68, align 4, !dbg !2020
  %79 = fmul float %78, %78, !dbg !2021
  %80 = fsub float 1.000000e+00, %79, !dbg !2022
  %81 = call float @Port_sqrtf(float noundef %80) #5, !dbg !2023
  %82 = fdiv float %76, %81, !dbg !2024
    #dbg_value(float %82, !1910, !DIExpression(), !2019)
  store float %66, ptr %68, align 4, !dbg !2025
  %83 = load float, ptr %3, align 4, !dbg !2026
  %84 = fmul float %82, %83, !dbg !2027
  store float %84, ptr %3, align 4, !dbg !2028
  %85 = load float, ptr %55, align 4, !dbg !2029
  %86 = fmul float %82, %85, !dbg !2030
  store float %86, ptr %55, align 4, !dbg !2031
  br label %96, !dbg !2032

87:                                               ; preds = %71
    #dbg_value(float %76, !1911, !DIExpression(), !2033)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !2034
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !2034
  %90 = call float @Mathf_Sin(float noundef %89) #5, !dbg !2035
    #dbg_value(float %90, !1913, !DIExpression(), !2033)
  store float %66, ptr %68, align 4, !dbg !2036
  %91 = fmul float %76, %90, !dbg !2037
  store float %91, ptr %3, align 4, !dbg !2038
  %92 = load float, ptr addrspace(271) %88, align 4, !dbg !2039
  %93 = call float @Mathf_Cos(float noundef %92) #5, !dbg !2040
  %94 = fmul float %76, %93, !dbg !2041
  store float %94, ptr %55, align 4, !dbg !2042
  %95 = load float, ptr %68, align 4, !dbg !2043
  br label %96

96:                                               ; preds = %77, %87, %65
  %97 = phi float [ %66, %77 ], [ %95, %87 ], [ %69, %65 ], !dbg !2043
  %98 = fcmp olt float %67, %97, !dbg !2044
  br i1 %98, label %99, label %125, !dbg !2045

99:                                               ; preds = %96
  %100 = call float @llvm.fabs.f32(float %97), !dbg !2046
  %101 = fcmp olt float %100, 0x3FEFF7CEC0000000, !dbg !2047
  %102 = fmul float %67, %67, !dbg !2048
  %103 = fsub float 1.000000e+00, %102, !dbg !2048
  %104 = call float @Port_sqrtf(float noundef %103) #5, !dbg !2048
  br i1 %101, label %105, label %115, !dbg !2049

105:                                              ; preds = %99
    #dbg_value(float %104, !1914, !DIExpression(), !2050)
  %106 = load float, ptr %68, align 4, !dbg !2051
  %107 = fmul float %106, %106, !dbg !2052
  %108 = fsub float 1.000000e+00, %107, !dbg !2053
  %109 = call float @Port_sqrtf(float noundef %108) #5, !dbg !2054
  %110 = fdiv float %104, %109, !dbg !2055
    #dbg_value(float %110, !1919, !DIExpression(), !2050)
  store float %67, ptr %68, align 4, !dbg !2056
  %111 = load float, ptr %3, align 4, !dbg !2057
  %112 = fmul float %110, %111, !dbg !2058
  store float %112, ptr %3, align 4, !dbg !2059
  %113 = load float, ptr %55, align 4, !dbg !2060
  %114 = fmul float %110, %113, !dbg !2061
  br label %123, !dbg !2062

115:                                              ; preds = %99
    #dbg_value(float %104, !1920, !DIExpression(), !2063)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !2064
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2064
  %118 = call float @Mathf_Sin(float noundef %117) #5, !dbg !2065
    #dbg_value(float %118, !1922, !DIExpression(), !2063)
  store float %67, ptr %68, align 4, !dbg !2066
  %119 = fmul float %104, %118, !dbg !2067
  store float %119, ptr %3, align 4, !dbg !2068
  %120 = load float, ptr addrspace(271) %116, align 4, !dbg !2069
  %121 = call float @Mathf_Cos(float noundef %120) #5, !dbg !2070
  %122 = fmul float %104, %121, !dbg !2071
  br label %123

123:                                              ; preds = %115, %105
  %124 = phi float [ %114, %105 ], [ %122, %115 ]
  store float %124, ptr %55, align 4, !dbg !2048
  br label %125, !dbg !2072

125:                                              ; preds = %123, %96
  %126 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2072
  store float 0.000000e+00, ptr %126, align 4, !dbg !2073
  br label %127, !dbg !2074

127:                                              ; preds = %125, %41, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2074
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2074
  ret void, !dbg !2075
}

; Function Attrs: noimplicitfloat
declare !dbg !2076 dso_local void @BtlOpp_GetNodePos(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2079 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef %0) local_unnamed_addr #0 !dbg !1941 {
    #dbg_value(i32 %0, !1940, !DIExpression(), !2080)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2081
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2082
    #dbg_value(ptr addrspace(271) %3, !1943, !DIExpression(), !2080)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2083
  br i1 %4, label %8, label %5, !dbg !2084

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2085
  %7 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %6) #5, !dbg !2086
  br label %8, !dbg !2087

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !2080
  ret i32 %9, !dbg !2088
}

; Function Attrs: noimplicitfloat
declare !dbg !2089 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2090 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2091 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2092 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #4

; Function Attrs: noimplicitfloat
declare !dbg !2095 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_CalcAimDir45(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !2098 {
    #dbg_value(i32 %0, !2102, !DIExpression(), !2105)
    #dbg_value(ptr %1, !2103, !DIExpression(), !2105)
    #dbg_value(ptr %2, !2104, !DIExpression(), !2105)
  tail call void @BtlCharApi_CalcAimDir(i32 noundef %0, i32 noundef 17, ptr noundef %1, ptr noundef %2, float noundef 0xBFE921FB40000000, float noundef 0x3FE921FB40000000) #7, !dbg !2106
  ret void, !dbg !2107
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetDeflectDir(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2108 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2168
    #dbg_assign(i1 poison, !2112, !DIExpression(), !2168, ptr %3, !DIExpression(), !2169)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2170
    #dbg_assign(i1 poison, !2113, !DIExpression(), !2170, ptr %4, !DIExpression(), !2169)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2171
    #dbg_assign(i1 poison, !2114, !DIExpression(), !2171, ptr %5, !DIExpression(), !2169)
    #dbg_value(i32 %0, !2110, !DIExpression(), !2169)
    #dbg_value(ptr %1, !2111, !DIExpression(), !2169)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2172
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !2173
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2174
  %6 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2175
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2176
    #dbg_value(ptr addrspace(271) %7, !2115, !DIExpression(), !2169)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2177
  br i1 %8, label %9, label %10, !dbg !2179

9:                                                ; preds = %2
  tail call void @Vec4_SetZero(ptr noundef %1) #5, !dbg !2180
  br label %68, !dbg !2182

10:                                               ; preds = %2
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef %6) #5, !dbg !2183
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !2184
  %13 = load float, ptr %12, align 4, !dbg !2184
  %14 = tail call float @Mathf_Sin(float noundef %13) #5, !dbg !2185
  store float %14, ptr %5, align 4, !dbg !2186, !DIAssignID !2187
    #dbg_assign(float %14, !2114, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2187, ptr %5, !DIExpression(), !2169)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2188
  store float 0.000000e+00, ptr %15, align 4, !dbg !2189, !DIAssignID !2190
    #dbg_assign(float 0.000000e+00, !2114, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2190, ptr %15, !DIExpression(), !2169)
  %16 = tail call ptr @BtlChar_GetPos(ptr noundef %6) #5, !dbg !2191
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !2192
  %18 = load float, ptr %17, align 4, !dbg !2192
  %19 = tail call float @Mathf_Cos(float noundef %18) #5, !dbg !2193
    #dbg_value(float %19, !2116, !DIExpression(), !2169)
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2194
  store float %19, ptr %20, align 4, !dbg !2195, !DIAssignID !2196
    #dbg_assign(float %19, !2114, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2196, ptr %20, !DIExpression(), !2169)
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2197
  store float 0.000000e+00, ptr %21, align 4, !dbg !2198, !DIAssignID !2199
    #dbg_assign(float 0.000000e+00, !2114, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2199, ptr %21, !DIExpression(), !2169)
  store float %19, ptr %4, align 4, !dbg !2200, !DIAssignID !2201
    #dbg_assign(float %19, !2113, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2201, ptr %4, !DIExpression(), !2169)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2202
  store float 0.000000e+00, ptr %22, align 4, !dbg !2203, !DIAssignID !2204
    #dbg_assign(float 0.000000e+00, !2113, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2204, ptr %22, !DIExpression(), !2169)
  %23 = fneg float %14, !dbg !2205
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2206
  store float %23, ptr %24, align 4, !dbg !2207, !DIAssignID !2208
    #dbg_assign(float %23, !2113, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2208, ptr %24, !DIExpression(), !2169)
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2209
  store float 0.000000e+00, ptr %25, align 4, !dbg !2210, !DIAssignID !2211
    #dbg_assign(float 0.000000e+00, !2113, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2211, ptr %25, !DIExpression(), !2169)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !2212
  %26 = call i32 @BtlAnim_GetId(ptr noundef %6) #5, !dbg !2213
  switch i32 %26, label %56 [
    i32 249, label %27
    i32 250, label %35
    i32 25, label %42
    i32 251, label %42
    i32 252, label %49
  ], !dbg !2214

27:                                               ; preds = %10
  %28 = call float @BtlChar_RandF() #5, !dbg !2215
  %29 = fmul float %28, 0x3FD3333320000000, !dbg !2216
  %30 = fadd float %29, 0x3FD3333320000000, !dbg !2217
    #dbg_value(float %30, !2117, !DIExpression(), !2218)
    #dbg_value(ptr %4, !2120, !DIExpression(), !2218)
    #dbg_value(ptr %3, !2121, !DIExpression(), !2218)
    #dbg_value(ptr %3, !2122, !DIExpression(), !2218)
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %30) #5, !dbg !2219
  %31 = call float @BtlChar_RandF() #5, !dbg !2220
  %32 = fmul float %31, 0x3FE9999980000000, !dbg !2221
  %33 = fadd float %32, 5.000000e-01, !dbg !2222
  %34 = fneg float %33, !dbg !2223
    #dbg_value(float %34, !2123, !DIExpression(), !2224)
    #dbg_value(ptr %5, !2125, !DIExpression(), !2224)
    #dbg_value(ptr %3, !2126, !DIExpression(), !2224)
    #dbg_value(ptr %3, !2127, !DIExpression(), !2224)
  br label %66, !dbg !2225

35:                                               ; preds = %10
  %36 = call float @BtlChar_RandF() #5, !dbg !2226
  %37 = fmul float %36, 0x3FD3333320000000, !dbg !2227
  %38 = fadd float %37, 0x3FD3333320000000, !dbg !2228
    #dbg_value(float %38, !2128, !DIExpression(), !2229)
    #dbg_value(ptr %4, !2130, !DIExpression(), !2229)
    #dbg_value(ptr %3, !2131, !DIExpression(), !2229)
    #dbg_value(ptr %3, !2132, !DIExpression(), !2229)
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %38) #5, !dbg !2230
  %39 = call float @BtlChar_RandF() #5, !dbg !2231
  %40 = fmul float %39, 0x3FE9999980000000, !dbg !2232
  %41 = fadd float %40, 5.000000e-01, !dbg !2233
    #dbg_value(float %41, !2133, !DIExpression(), !2234)
    #dbg_value(ptr %5, !2135, !DIExpression(), !2234)
    #dbg_value(ptr %3, !2136, !DIExpression(), !2234)
    #dbg_value(ptr %3, !2137, !DIExpression(), !2234)
  br label %66, !dbg !2235

42:                                               ; preds = %10, %10
  %43 = call float @BtlChar_RandF() #5, !dbg !2236
  %44 = fmul float %43, 5.000000e-01, !dbg !2237
  %45 = fadd float %44, 2.500000e+00, !dbg !2238
    #dbg_value(float %45, !2138, !DIExpression(), !2239)
    #dbg_value(ptr %4, !2140, !DIExpression(), !2239)
    #dbg_value(ptr %3, !2141, !DIExpression(), !2239)
    #dbg_value(ptr %3, !2142, !DIExpression(), !2239)
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %45) #5, !dbg !2240
  %46 = call float @BtlChar_RandF() #5, !dbg !2241
  %47 = fmul float %46, 0x3FFCCCCCC0000000, !dbg !2242
  %48 = fadd float %47, 0xBFECCCCCC0000000, !dbg !2243
    #dbg_value(float %48, !2143, !DIExpression(), !2244)
    #dbg_value(ptr %5, !2145, !DIExpression(), !2244)
    #dbg_value(ptr %3, !2146, !DIExpression(), !2244)
    #dbg_value(ptr %3, !2147, !DIExpression(), !2244)
  br label %66, !dbg !2245

49:                                               ; preds = %10
  %50 = call float @BtlChar_RandF() #5, !dbg !2246
  %51 = fmul float %50, 0x3FD3333320000000, !dbg !2247
  %52 = fadd float %51, 0x3FD3333320000000, !dbg !2248
    #dbg_value(float %52, !2148, !DIExpression(), !2249)
    #dbg_value(ptr %4, !2150, !DIExpression(), !2249)
    #dbg_value(ptr %3, !2151, !DIExpression(), !2249)
    #dbg_value(ptr %3, !2152, !DIExpression(), !2249)
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %52) #5, !dbg !2250
  %53 = call float @BtlChar_RandF() #5, !dbg !2251
  %54 = fmul float %53, 0x3FF3333320000000, !dbg !2252
  %55 = fadd float %54, 0xBFE3333320000000, !dbg !2253
    #dbg_value(float %55, !2153, !DIExpression(), !2254)
    #dbg_value(ptr %5, !2155, !DIExpression(), !2254)
    #dbg_value(ptr %3, !2156, !DIExpression(), !2254)
    #dbg_value(ptr %3, !2157, !DIExpression(), !2254)
  br label %66, !dbg !2255

56:                                               ; preds = %10
  call void @BtlOpp_GetDelta(ptr noundef %6, ptr noundef nonnull %5) #5, !dbg !2256
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #5, !dbg !2257
  %57 = load float, ptr %20, align 4, !dbg !2258
  store float %57, ptr %4, align 4, !dbg !2259, !DIAssignID !2260
    #dbg_assign(float %57, !2113, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2260, ptr %4, !DIExpression(), !2169)
  store float 0.000000e+00, ptr %22, align 4, !dbg !2261, !DIAssignID !2262
    #dbg_assign(float 0.000000e+00, !2113, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2262, ptr %22, !DIExpression(), !2169)
  store float 0.000000e+00, ptr %25, align 4, !dbg !2263, !DIAssignID !2264
    #dbg_assign(float 0.000000e+00, !2113, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2264, ptr %25, !DIExpression(), !2169)
  %58 = load float, ptr %5, align 4, !dbg !2265
  %59 = fneg float %58, !dbg !2266
  store float %59, ptr %24, align 4, !dbg !2267, !DIAssignID !2268
    #dbg_assign(float %59, !2113, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2268, ptr %24, !DIExpression(), !2169)
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #5, !dbg !2269
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !2270
  %60 = call float @BtlChar_RandF() #5, !dbg !2271
  %61 = fmul float %60, 0x3FE3333320000000, !dbg !2272
  %62 = fadd float %61, 0xBFD3333320000000, !dbg !2273
    #dbg_value(float %62, !2158, !DIExpression(), !2274)
    #dbg_value(ptr %4, !2160, !DIExpression(), !2274)
    #dbg_value(ptr %3, !2161, !DIExpression(), !2274)
    #dbg_value(ptr %3, !2162, !DIExpression(), !2274)
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %62) #5, !dbg !2275
  %63 = call float @BtlChar_RandF() #5, !dbg !2276
  %64 = fmul float %63, 0x401921FB40000000, !dbg !2277
  %65 = fadd float %64, 0xC00921FB40000000, !dbg !2278
    #dbg_value(float %65, !2163, !DIExpression(), !2279)
    #dbg_value(ptr %5, !2165, !DIExpression(), !2279)
    #dbg_value(ptr %3, !2166, !DIExpression(), !2279)
    #dbg_value(ptr %3, !2167, !DIExpression(), !2279)
  br label %66, !dbg !2280

66:                                               ; preds = %56, %49, %42, %35, %27
  %67 = phi float [ %65, %56 ], [ %55, %49 ], [ %48, %42 ], [ %41, %35 ], [ %34, %27 ]
  call void @Vec3_RotateAxis(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %5, float noundef %67) #5, !dbg !2281
  call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %3) #5, !dbg !2282
  br label %68, !dbg !2283

68:                                               ; preds = %66, %9
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2283
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !2283
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2283
  ret void, !dbg !2284
}

; Function Attrs: noimplicitfloat
declare !dbg !2285 dso_local float @BtlChar_RandF() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2286 dso_local void @Vec3_RotateAxis(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2289 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsLockedOn(i32 noundef %0) local_unnamed_addr #0 !dbg !2290 {
    #dbg_value(i32 %0, !2292, !DIExpression(), !2294)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2295
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2296
    #dbg_value(ptr addrspace(271) %3, !2293, !DIExpression(), !2294)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2297
  br i1 %4, label %7, label %5, !dbg !2299

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 5) #5, !dbg !2300
  br label %7, !dbg !2302

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2294
  ret i32 %8, !dbg !2303
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsChargingKiBlast(i32 noundef %0) local_unnamed_addr #0 !dbg !2304 {
    #dbg_value(i32 %0, !2306, !DIExpression(), !2308)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2309
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2310
    #dbg_value(ptr addrspace(271) %3, !2307, !DIExpression(), !2308)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2311
  br i1 %4, label %7, label %5, !dbg !2313

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 142) #5, !dbg !2314
  br label %7, !dbg !2316

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2308
  ret i32 %8, !dbg !2317
}

; Function Attrs: noimplicitfloat
declare !dbg !2318 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_EnteredTechnique(i32 noundef %0) local_unnamed_addr #0 !dbg !2319 {
    #dbg_value(i32 %0, !2321, !DIExpression(), !2323)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2324
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2325
    #dbg_value(ptr addrspace(271) %3, !2322, !DIExpression(), !2323)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2326
  br i1 %4, label %14, label %5, !dbg !2328

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2329
  %7 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %6) #5, !dbg !2332
  %8 = icmp eq i32 %7, 0, !dbg !2333
  br i1 %8, label %13, label %9, !dbg !2334

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAct_GetPrev(ptr noundef %2) #5, !dbg !2335
  %11 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %10) #5, !dbg !2336
  %12 = icmp eq i32 %11, 0, !dbg !2337
  br i1 %12, label %14, label %13, !dbg !2338

13:                                               ; preds = %9, %5
  br label %14, !dbg !2339

14:                                               ; preds = %1, %9, %13
  %15 = phi i32 [ 0, %13 ], [ 1, %9 ], [ 0, %1 ], !dbg !2323
  ret i32 %15, !dbg !2340
}

; Function Attrs: noimplicitfloat
declare !dbg !2341 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsRushConnected(i32 noundef %0) local_unnamed_addr #0 !dbg !2342 {
    #dbg_value(i32 %0, !2344, !DIExpression(), !2346)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2347
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2348
    #dbg_value(ptr addrspace(271) %3, !2345, !DIExpression(), !2346)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2349
  br i1 %4, label %7, label %5, !dbg !2351

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 161) #5, !dbg !2352
  br label %7, !dbg !2354

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2346
  ret i32 %8, !dbg !2355
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsInSkill(i32 noundef %0) local_unnamed_addr #0 !dbg !2356 {
    #dbg_value(i32 %0, !2358, !DIExpression(), !2360)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2361
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2362
    #dbg_value(ptr addrspace(271) %3, !2359, !DIExpression(), !2360)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2363
  br i1 %4, label %10, label %5, !dbg !2365

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2366
  %7 = add nsw i32 %6, -253, !dbg !2368
  %8 = icmp ult i32 %7, 6, !dbg !2369
  %9 = zext i1 %8 to i32, !dbg !2370
  br label %10, !dbg !2371

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !2360
  ret i32 %11, !dbg !2372
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsSkillStart(i32 noundef %0) local_unnamed_addr #0 !dbg !2373 {
    #dbg_value(i32 %0, !2375, !DIExpression(), !2377)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2378
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2379
    #dbg_value(ptr addrspace(271) %3, !2376, !DIExpression(), !2377)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2380
  br i1 %4, label %15, label %5, !dbg !2382

5:                                                ; preds = %1
    #dbg_value(i32 %0, !2358, !DIExpression(), !2383)
  %6 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2387
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2388
    #dbg_value(ptr addrspace(271) %7, !2359, !DIExpression(), !2383)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2389
  br i1 %8, label %15, label %9, !dbg !2390

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAct_GetCurrent(ptr noundef %6) #5, !dbg !2391
  %11 = add i32 %10, -259, !dbg !2392
  %12 = icmp ult i32 %11, -6, !dbg !2392
  br i1 %12, label %15, label %13, !dbg !2393

13:                                               ; preds = %9
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 8) #5, !dbg !2394
  br label %15, !dbg !2396

15:                                               ; preds = %5, %1, %9, %13
  %16 = phi i32 [ %14, %13 ], [ 0, %9 ], [ 0, %1 ], [ 0, %5 ], !dbg !2377
  ret i32 %16, !dbg !2397
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsSkillApplied(i32 noundef %0) local_unnamed_addr #0 !dbg !2398 {
    #dbg_value(i32 %0, !2400, !DIExpression(), !2402)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2403
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2404
    #dbg_value(ptr addrspace(271) %3, !2401, !DIExpression(), !2402)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2405
  br i1 %4, label %7, label %5, !dbg !2407

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 154) #5, !dbg !2408
  br label %7, !dbg !2410

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2402
  ret i32 %8, !dbg !2411
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsInClashA(i32 noundef %0) local_unnamed_addr #0 !dbg !2412 {
    #dbg_value(i32 %0, !2414, !DIExpression(), !2416)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2417
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2418
    #dbg_value(ptr addrspace(271) %3, !2415, !DIExpression(), !2416)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2419
  br i1 %4, label %10, label %5, !dbg !2421

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2422
  %7 = add i32 %6, -304, !dbg !2424
  %8 = icmp ult i32 %7, 3, !dbg !2424
  %9 = zext i1 %8 to i32, !dbg !2425
  br label %10, !dbg !2425

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !2416
  ret i32 %11, !dbg !2426
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsInClashBC(i32 noundef %0) local_unnamed_addr #0 !dbg !2427 {
    #dbg_value(i32 %0, !2429, !DIExpression(), !2432)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2433
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2434
    #dbg_value(ptr addrspace(271) %3, !2430, !DIExpression(), !2432)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2435
  br i1 %4, label %11, label %5, !dbg !2437

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2438
    #dbg_value(i32 %6, !2431, !DIExpression(), !2432)
  %7 = add i32 %6, -250, !dbg !2440
  %8 = and i32 %7, -3, !dbg !2440
  %9 = icmp eq i32 %8, 0, !dbg !2440
  %10 = zext i1 %9 to i32, !dbg !2440
  br label %11, !dbg !2440

11:                                               ; preds = %5, %1
  %12 = phi i32 [ 0, %1 ], [ %10, %5 ], !dbg !2432
  ret i32 %12, !dbg !2442
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsChargingKi(i32 noundef %0) local_unnamed_addr #0 !dbg !2443 {
    #dbg_value(i32 %0, !2445, !DIExpression(), !2447)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2448
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2449
    #dbg_value(ptr addrspace(271) %3, !2446, !DIExpression(), !2447)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2450
  br i1 %4, label %7, label %5, !dbg !2452

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 12) #5, !dbg !2453
  br label %7, !dbg !2455

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2447
  ret i32 %8, !dbg !2456
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsMaxPowerStart(i32 noundef %0) local_unnamed_addr #0 !dbg !2457 {
    #dbg_value(i32 %0, !2459, !DIExpression(), !2461)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2462
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2463
    #dbg_value(ptr addrspace(271) %3, !2460, !DIExpression(), !2461)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2464
  br i1 %4, label %7, label %5, !dbg !2466

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 13) #5, !dbg !2467
  br label %7, !dbg !2469

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2461
  ret i32 %8, !dbg !2470
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsChanging(i32 noundef %0) local_unnamed_addr #0 !dbg !2471 {
    #dbg_value(i32 %0, !2473, !DIExpression(), !2475)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2476
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2477
    #dbg_value(ptr addrspace(271) %3, !2474, !DIExpression(), !2475)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2478
  br i1 %4, label %13, label %5, !dbg !2480

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2481
  %7 = add i32 %6, -236, !dbg !2483
  %8 = icmp ult i32 %7, 25, !dbg !2483
  br i1 %8, label %9, label %13, !dbg !2483

9:                                                ; preds = %5
  %10 = zext nneg i32 %7 to i64, !dbg !2483
  %11 = getelementptr inbounds nuw i32, ptr @switch.table.BtlCharApi_IsChanging, i64 %10, !dbg !2483
  %12 = load i32, ptr %11, align 4, !dbg !2483
  br label %13, !dbg !2483

13:                                               ; preds = %5, %9, %1
  %14 = phi i32 [ 0, %1 ], [ %12, %9 ], [ 0, %5 ], !dbg !2475
  ret i32 %14, !dbg !2484
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_TestAnimFlag10(i32 noundef %0) local_unnamed_addr #0 !dbg !2485 {
    #dbg_value(i32 %0, !2487, !DIExpression(), !2489)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2490
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2491
    #dbg_value(ptr addrspace(271) %3, !2488, !DIExpression(), !2489)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2492
  br i1 %4, label %10, label %5, !dbg !2494

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #5, !dbg !2495
  %7 = tail call i32 @BtlAnim_GetFlags(i32 noundef %6) #5, !dbg !2497
  %8 = lshr i32 %7, 4, !dbg !2498
  %9 = and i32 %8, 1, !dbg !2499
  br label %10, !dbg !2500

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !2489
  ret i32 %11, !dbg !2501
}

; Function Attrs: noimplicitfloat
declare !dbg !2502 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsCircleDash(i32 noundef %0) local_unnamed_addr #0 !dbg !2503 {
    #dbg_value(i32 %0, !2505, !DIExpression(), !2507)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2508
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2509
    #dbg_value(ptr addrspace(271) %3, !2506, !DIExpression(), !2507)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2510
  br i1 %4, label %9, label %5, !dbg !2512

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !2513
  %7 = icmp eq i32 %6, 51, !dbg !2515
  %8 = zext i1 %7 to i32, !dbg !2516
  br label %9, !dbg !2517

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !2507
  ret i32 %10, !dbg !2518
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsModelNew(i32 noundef %0) local_unnamed_addr #0 !dbg !2519 {
    #dbg_value(i32 %0, !2521, !DIExpression(), !2523)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !2524
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2525
    #dbg_value(ptr addrspace(271) %3, !2522, !DIExpression(), !2523)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2526
  br i1 %4, label %7, label %5, !dbg !2528

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 299) #5, !dbg !2529
  br label %7, !dbg !2531

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !2523
  ret i32 %8, !dbg !2532
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasWeaponOut(i32 noundef %0) local_unnamed_addr #0 !dbg !2533 {
    #dbg_value(i32 %0, !2535, !DIExpression(), !2537)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !2538
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2539
    #dbg_value(ptr addrspace(271) %3, !2536, !DIExpression(), !2537)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2540
  br i1 %4, label %28, label %5, !dbg !2542

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !2543
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2543
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2546
  br i1 %8, label %28, label %9, !dbg !2547

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2548
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2548
  %12 = and i32 %11, 64, !dbg !2550
  %13 = icmp eq i32 %12, 0, !dbg !2551
  br i1 %13, label %19, label %14, !dbg !2552

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !2553
  %16 = load i64, ptr addrspace(271) %15, align 8, !dbg !2554
  %17 = and i64 %16, 34, !dbg !2555
  %18 = icmp eq i64 %17, 34, !dbg !2556
  br i1 %18, label %28, label %19, !dbg !2557

19:                                               ; preds = %14, %9
  %20 = and i32 %11, 128, !dbg !2558
  %21 = icmp eq i32 %20, 0, !dbg !2560
  br i1 %21, label %27, label %22, !dbg !2561

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !2562
  %24 = load i64, ptr addrspace(271) %23, align 8, !dbg !2563
  %25 = and i64 %24, 66, !dbg !2564
  %26 = icmp eq i64 %25, 66, !dbg !2565
  br i1 %26, label %28, label %27, !dbg !2566

27:                                               ; preds = %22, %19
  br label %28, !dbg !2567

28:                                               ; preds = %1, %22, %14, %5, %27
  %29 = phi i32 [ 1, %22 ], [ 0, %5 ], [ 1, %14 ], [ 0, %27 ], [ 0, %1 ], !dbg !2537
  ret i32 %29, !dbg !2568
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_capi_a.c", directory: "/src")
!2 = !{!3, !7, !17, !18, !20}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !9, line: 13, baseType: !10)
!9 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !9, line: 8, size: 128, elements: !11)
!11 = !{!12, !14, !15, !16}
!12 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !10, file: !9, line: 9, baseType: !13, size: 32)
!13 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !10, file: !9, line: 10, baseType: !13, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !10, file: !9, line: 11, baseType: !13, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !10, file: !9, line: 12, baseType: !13, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !5, line: 21, baseType: !13)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !19)
!19 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "BtlCharApi_GetChara", scope: !30, file: !30, line: 77, type: !31, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !33, keyInstructions: true)
!30 = !DIFile(filename: "src/battle/btl_capi_a.c", directory: "/src")
!31 = !DISubroutineType(types: !32)
!32 = !{!4, !4}
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "objId", arg: 1, scope: !29, file: !30, line: 77, type: !4)
!35 = !DILocalVariable(name: "obj", scope: !29, file: !30, line: 78, type: !36)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiObj", file: !38, line: 139, baseType: !39)
!38 = !DIFile(filename: "include/battle/btl_capi_a.h", directory: "/src")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiObj", file: !38, line: 109, size: 32832, elements: !40)
!40 = !{!41, !47, !48, !52, !53, !57, !61, !65, !88, !92, !106, !107, !109, !110, !114, !115, !116, !120, !127, !131, !132, !136, !137, !138, !139, !140}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !39, file: !38, line: 110, baseType: !42, size: 96)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 96, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 12)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !39, file: !38, line: 111, baseType: !4, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !39, file: !38, line: 112, baseType: !49, size: 576, offset: 128)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 576, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 72)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !39, file: !38, line: 113, baseType: !4, size: 32, offset: 704)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !39, file: !38, line: 114, baseType: !54, size: 512, offset: 736)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 512, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !39, file: !38, line: 115, baseType: !58, size: 160, offset: 1248)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 5)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !39, file: !38, line: 116, baseType: !62, size: 17248, offset: 1408)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 17248, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 2156)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !39, file: !38, line: 117, baseType: !66, size: 32, offset: 18656)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiParam", file: !38, line: 84, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiParam", file: !38, line: 75, size: 1632, elements: !69)
!69 = !{!70, !73, !74, !77, !81, !82, !83, !87}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "flags0", scope: !68, file: !38, line: 76, baseType: !71, size: 16)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !72)
!72 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !68, file: !38, line: 77, baseType: !43, size: 8, offset: 16)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "auraType", scope: !68, file: !38, line: 78, baseType: !75, size: 8, offset: 24)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !5, line: 13, baseType: !76)
!76 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !68, file: !38, line: 79, baseType: !78, size: 64, offset: 32)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 8)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !68, file: !38, line: 80, baseType: !17, size: 32, offset: 96)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !68, file: !38, line: 81, baseType: !4, size: 32, offset: 128)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !68, file: !38, line: 82, baseType: !84, size: 1440, offset: 160)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1440, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 180)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !68, file: !38, line: 83, baseType: !17, size: 32, offset: 1600)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk920", scope: !39, file: !38, line: 118, baseType: !89, size: 32, offset: 18688)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 32, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 4)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "kiBlasts", scope: !39, file: !38, line: 119, baseType: !93, size: 32, offset: 18720)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiKiBlast", file: !38, line: 91, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiKiBlast", file: !38, line: 87, size: 416, elements: !96)
!96 = !{!97, !101, !102}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !95, file: !38, line: 88, baseType: !98, size: 16)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 16, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 2)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !95, file: !38, line: 89, baseType: !75, size: 8, offset: 16)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !95, file: !38, line: 90, baseType: !103, size: 392, offset: 24)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 392, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 49)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk928", scope: !39, file: !38, line: 120, baseType: !89, size: 32, offset: 18752)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "supers", scope: !39, file: !38, line: 121, baseType: !108, size: 32, offset: 18784)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "skills", scope: !39, file: !38, line: 122, baseType: !108, size: 32, offset: 18816)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk934", scope: !39, file: !38, line: 123, baseType: !111, size: 352, offset: 18848)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 352, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 44)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !39, file: !38, line: 124, baseType: !8, size: 128, offset: 19200)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !39, file: !38, line: 125, baseType: !8, size: 128, offset: 19328)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !39, file: !38, line: 126, baseType: !117, size: 1536, offset: 19456)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1536, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 192)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !39, file: !38, line: 130, baseType: !121, size: 64, offset: 20992)
!121 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !39, file: !38, line: 127, size: 64, elements: !122)
!122 = !{!123, !126}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "flags64", scope: !121, file: !38, line: 128, baseType: !124, size: 64)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !125)
!125 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !121, file: !38, line: 129, baseType: !4, size: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unkA48", scope: !39, file: !38, line: 131, baseType: !128, size: 10944, offset: 21056)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 10944, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 1368)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "bodyPos", scope: !39, file: !38, line: 132, baseType: !7, size: 32, offset: 32000)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA4", scope: !39, file: !38, line: 133, baseType: !133, size: 608, offset: 32032)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 608, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 76)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !39, file: !38, line: 134, baseType: !17, size: 32, offset: 32640)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !39, file: !38, line: 135, baseType: !17, size: 32, offset: 32672)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !39, file: !38, line: 136, baseType: !17, size: 32, offset: 32704)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "centerHeight", scope: !39, file: !38, line: 137, baseType: !17, size: 32, offset: 32736)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk1000", scope: !39, file: !38, line: 138, baseType: !17, size: 32, offset: 32768)
!141 = !DILocation(line: 0, scope: !29)
!142 = !DILocation(line: 78, column: 39, scope: !29, atomGroup: 1, atomRank: 3)
!143 = !DILocation(line: 78, column: 39, scope: !29, atomGroup: 1, atomRank: 2)
!144 = !DILocation(line: 80, column: 13, scope: !145, atomGroup: 2, atomRank: 2)
!145 = distinct !DILexicalBlock(scope: !29, file: !30, line: 80, column: 9)
!146 = !DILocation(line: 80, column: 13, scope: !145, atomGroup: 2, atomRank: 1)
!147 = !DILocation(line: 81, column: 21, scope: !148)
!148 = distinct !DILexicalBlock(scope: !145, file: !30, line: 80, column: 19)
!149 = !DILocation(line: 81, column: 21, scope: !148, atomGroup: 3, atomRank: 2)
!150 = !DILocation(line: 81, column: 9, scope: !148, atomGroup: 3, atomRank: 1)
!151 = !DILocation(line: 84, column: 1, scope: !29, atomGroup: 5, atomRank: 1)
!152 = !DISubprogram(name: "BtlObj_Get", scope: !30, file: !30, line: 31, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!153 = !DISubroutineType(types: !154)
!154 = !{!155, !4}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!156 = distinct !DISubprogram(name: "BtlCharApi_GetHeight", scope: !30, file: !30, line: 87, type: !157, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !159, keyInstructions: true)
!157 = !DISubroutineType(types: !158)
!158 = !{!17, !4}
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "objId", arg: 1, scope: !156, file: !30, line: 87, type: !4)
!161 = !DILocalVariable(name: "obj", scope: !156, file: !30, line: 88, type: !36)
!162 = !DILocation(line: 0, scope: !156)
!163 = !DILocation(line: 88, column: 39, scope: !156, atomGroup: 1, atomRank: 3)
!164 = !DILocation(line: 88, column: 39, scope: !156, atomGroup: 1, atomRank: 2)
!165 = !DILocation(line: 90, column: 13, scope: !166, atomGroup: 2, atomRank: 2)
!166 = distinct !DILexicalBlock(scope: !156, file: !30, line: 90, column: 9)
!167 = !DILocation(line: 90, column: 13, scope: !166, atomGroup: 2, atomRank: 1)
!168 = !DILocation(line: 91, column: 21, scope: !169)
!169 = distinct !DILexicalBlock(scope: !166, file: !30, line: 90, column: 19)
!170 = !DILocation(line: 91, column: 21, scope: !169, atomGroup: 3, atomRank: 2)
!171 = !DILocation(line: 91, column: 9, scope: !169, atomGroup: 3, atomRank: 1)
!172 = !DILocation(line: 94, column: 1, scope: !156, atomGroup: 5, atomRank: 1)
!173 = distinct !DISubprogram(name: "BtlCharApi_GetBodyUnkFF8", scope: !30, file: !30, line: 97, type: !157, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !174, keyInstructions: true)
!174 = !{!175, !176}
!175 = !DILocalVariable(name: "objId", arg: 1, scope: !173, file: !30, line: 97, type: !4)
!176 = !DILocalVariable(name: "obj", scope: !173, file: !30, line: 98, type: !36)
!177 = !DILocation(line: 0, scope: !173)
!178 = !DILocation(line: 98, column: 39, scope: !173, atomGroup: 1, atomRank: 3)
!179 = !DILocation(line: 98, column: 39, scope: !173, atomGroup: 1, atomRank: 2)
!180 = !DILocation(line: 100, column: 13, scope: !181, atomGroup: 2, atomRank: 2)
!181 = distinct !DILexicalBlock(scope: !173, file: !30, line: 100, column: 9)
!182 = !DILocation(line: 100, column: 13, scope: !181, atomGroup: 2, atomRank: 1)
!183 = !DILocation(line: 101, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !181, file: !30, line: 100, column: 19)
!185 = !DILocation(line: 101, column: 21, scope: !184, atomGroup: 3, atomRank: 2)
!186 = !DILocation(line: 101, column: 9, scope: !184, atomGroup: 3, atomRank: 1)
!187 = !DILocation(line: 104, column: 1, scope: !173, atomGroup: 5, atomRank: 1)
!188 = distinct !DISubprogram(name: "BtlCharApi_GetCenterHeight", scope: !30, file: !30, line: 108, type: !157, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !189, keyInstructions: true)
!189 = !{!190, !191}
!190 = !DILocalVariable(name: "objId", arg: 1, scope: !188, file: !30, line: 108, type: !4)
!191 = !DILocalVariable(name: "obj", scope: !188, file: !30, line: 109, type: !36)
!192 = !DILocation(line: 0, scope: !188)
!193 = !DILocation(line: 109, column: 39, scope: !188, atomGroup: 1, atomRank: 3)
!194 = !DILocation(line: 109, column: 39, scope: !188, atomGroup: 1, atomRank: 2)
!195 = !DILocation(line: 111, column: 13, scope: !196, atomGroup: 2, atomRank: 2)
!196 = distinct !DILexicalBlock(scope: !188, file: !30, line: 111, column: 9)
!197 = !DILocation(line: 111, column: 13, scope: !196, atomGroup: 2, atomRank: 1)
!198 = !DILocation(line: 112, column: 21, scope: !199)
!199 = distinct !DILexicalBlock(scope: !196, file: !30, line: 111, column: 19)
!200 = !DILocation(line: 112, column: 21, scope: !199, atomGroup: 3, atomRank: 2)
!201 = !DILocation(line: 112, column: 9, scope: !199, atomGroup: 3, atomRank: 1)
!202 = !DILocation(line: 115, column: 1, scope: !188, atomGroup: 5, atomRank: 1)
!203 = distinct !DISubprogram(name: "BtlCharApi_GetBodyUnk1000", scope: !30, file: !30, line: 118, type: !157, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !204, keyInstructions: true)
!204 = !{!205, !206}
!205 = !DILocalVariable(name: "objId", arg: 1, scope: !203, file: !30, line: 118, type: !4)
!206 = !DILocalVariable(name: "obj", scope: !203, file: !30, line: 119, type: !36)
!207 = !DILocation(line: 0, scope: !203)
!208 = !DILocation(line: 119, column: 39, scope: !203, atomGroup: 1, atomRank: 3)
!209 = !DILocation(line: 119, column: 39, scope: !203, atomGroup: 1, atomRank: 2)
!210 = !DILocation(line: 121, column: 13, scope: !211, atomGroup: 2, atomRank: 2)
!211 = distinct !DILexicalBlock(scope: !203, file: !30, line: 121, column: 9)
!212 = !DILocation(line: 121, column: 13, scope: !211, atomGroup: 2, atomRank: 1)
!213 = !DILocation(line: 122, column: 21, scope: !214)
!214 = distinct !DILexicalBlock(scope: !211, file: !30, line: 121, column: 19)
!215 = !DILocation(line: 122, column: 21, scope: !214, atomGroup: 3, atomRank: 2)
!216 = !DILocation(line: 122, column: 9, scope: !214, atomGroup: 3, atomRank: 1)
!217 = !DILocation(line: 125, column: 1, scope: !203, atomGroup: 5, atomRank: 1)
!218 = distinct !DISubprogram(name: "BtlCharApi_ObjGetParamFlags0", scope: !30, file: !30, line: 128, type: !31, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !219, keyInstructions: true)
!219 = !{!220, !221}
!220 = !DILocalVariable(name: "objId", arg: 1, scope: !218, file: !30, line: 128, type: !4)
!221 = !DILocalVariable(name: "obj", scope: !218, file: !30, line: 129, type: !36)
!222 = !DILocation(line: 0, scope: !218)
!223 = !DILocation(line: 129, column: 39, scope: !218, atomGroup: 1, atomRank: 3)
!224 = !DILocation(line: 129, column: 39, scope: !218, atomGroup: 1, atomRank: 2)
!225 = !DILocation(line: 131, column: 13, scope: !226, atomGroup: 2, atomRank: 2)
!226 = distinct !DILexicalBlock(scope: !218, file: !30, line: 131, column: 9)
!227 = !DILocation(line: 131, column: 13, scope: !226, atomGroup: 2, atomRank: 1)
!228 = !DILocation(line: 132, column: 21, scope: !229)
!229 = distinct !DILexicalBlock(scope: !226, file: !30, line: 131, column: 19)
!230 = !DILocation(line: 132, column: 28, scope: !229, atomGroup: 3, atomRank: 3)
!231 = !DILocation(line: 132, column: 16, scope: !229, atomGroup: 3, atomRank: 2)
!232 = !DILocation(line: 132, column: 9, scope: !229, atomGroup: 3, atomRank: 1)
!233 = !DILocation(line: 135, column: 1, scope: !218, atomGroup: 5, atomRank: 1)
!234 = distinct !DISubprogram(name: "BtlCharApi_ObjGetParamFlags", scope: !30, file: !30, line: 138, type: !31, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !235, keyInstructions: true)
!235 = !{!236, !237}
!236 = !DILocalVariable(name: "objId", arg: 1, scope: !234, file: !30, line: 138, type: !4)
!237 = !DILocalVariable(name: "obj", scope: !234, file: !30, line: 139, type: !36)
!238 = !DILocation(line: 0, scope: !234)
!239 = !DILocation(line: 139, column: 39, scope: !234, atomGroup: 1, atomRank: 3)
!240 = !DILocation(line: 139, column: 39, scope: !234, atomGroup: 1, atomRank: 2)
!241 = !DILocation(line: 141, column: 13, scope: !242, atomGroup: 2, atomRank: 2)
!242 = distinct !DILexicalBlock(scope: !234, file: !30, line: 141, column: 9)
!243 = !DILocation(line: 141, column: 13, scope: !242, atomGroup: 2, atomRank: 1)
!244 = !DILocation(line: 142, column: 21, scope: !245)
!245 = distinct !DILexicalBlock(scope: !242, file: !30, line: 141, column: 19)
!246 = !DILocation(line: 142, column: 28, scope: !245)
!247 = !DILocation(line: 142, column: 28, scope: !245, atomGroup: 3, atomRank: 2)
!248 = !DILocation(line: 142, column: 9, scope: !245, atomGroup: 3, atomRank: 1)
!249 = !DILocation(line: 145, column: 1, scope: !234, atomGroup: 5, atomRank: 1)
!250 = distinct !DISubprogram(name: "BtlCharApi_GetAuraType", scope: !30, file: !30, line: 149, type: !31, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !251, keyInstructions: true)
!251 = !{!252, !253, !330}
!252 = !DILocalVariable(name: "objId", arg: 1, scope: !250, file: !30, line: 149, type: !4)
!253 = !DILocalVariable(name: "chr", scope: !250, file: !30, line: 150, type: !254)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !255, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiChr", file: !38, line: 72, baseType: !256)
!256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiChr", file: !38, line: 44, size: 45056, elements: !257)
!257 = !{!258, !259, !260, !261, !262, !288, !292, !293, !297, !298, !302, !303, !304, !305, !306, !307, !308, !312, !313, !314, !318, !319, !323, !324, !325, !326}
!258 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !256, file: !38, line: 45, baseType: !4, size: 32)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !256, file: !38, line: 46, baseType: !4, size: 32, offset: 32)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !256, file: !38, line: 47, baseType: !4, size: 32, offset: 64)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !256, file: !38, line: 48, baseType: !4, size: 32, offset: 96)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !256, file: !38, line: 49, baseType: !263, size: 1920, offset: 128)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiPose", file: !38, line: 41, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiPose", file: !38, line: 24, size: 1920, elements: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !283, !284}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !264, file: !38, line: 25, baseType: !8, size: 128)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !264, file: !38, line: 26, baseType: !8, size: 128, offset: 128)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "dispOfs", scope: !264, file: !38, line: 27, baseType: !8, size: 128, offset: 256)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !264, file: !38, line: 28, baseType: !8, size: 128, offset: 384)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !264, file: !38, line: 29, baseType: !8, size: 128, offset: 512)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "rootPos", scope: !264, file: !38, line: 30, baseType: !8, size: 128, offset: 640)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "rootRot", scope: !264, file: !38, line: 31, baseType: !8, size: 128, offset: 768)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "impulse", scope: !264, file: !38, line: 32, baseType: !8, size: 128, offset: 896)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !264, file: !38, line: 33, baseType: !8, size: 128, offset: 1024)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !264, file: !38, line: 34, baseType: !17, size: 32, offset: 1152)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !264, file: !38, line: 35, baseType: !17, size: 32, offset: 1184)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !264, file: !38, line: 36, baseType: !17, size: 32, offset: 1216)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "fallSpeed", scope: !264, file: !38, line: 37, baseType: !17, size: 32, offset: 1248)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !264, file: !38, line: 38, baseType: !280, size: 128, offset: 1280)
!280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !281)
!281 = !{!282}
!282 = !DISubrange(count: 16)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !264, file: !38, line: 39, baseType: !8, size: 128, offset: 1408)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !264, file: !38, line: 40, baseType: !285, size: 384, offset: 1536)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 384, elements: !286)
!286 = !{!287}
!287 = !DISubrange(count: 48)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !256, file: !38, line: 50, baseType: !289, size: 25536, offset: 2048)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 25536, elements: !290)
!290 = !{!291}
!291 = !DISubrange(count: 3192)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "charge", scope: !256, file: !38, line: 51, baseType: !17, size: 32, offset: 27584)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unkD7C", scope: !256, file: !38, line: 52, baseType: !294, size: 896, offset: 27616)
!294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 896, elements: !295)
!295 = !{!296}
!296 = !DISubrange(count: 112)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "blastCharge", scope: !256, file: !38, line: 53, baseType: !17, size: 32, offset: 28512)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF0", scope: !256, file: !38, line: 54, baseType: !299, size: 1280, offset: 28544)
!299 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1280, elements: !300)
!300 = !{!301}
!301 = !DISubrange(count: 160)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "thrTech", scope: !256, file: !38, line: 55, baseType: !4, size: 32, offset: 29824)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "thrAtkSide", scope: !256, file: !38, line: 56, baseType: !4, size: 32, offset: 29856)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "unkE98", scope: !256, file: !38, line: 57, baseType: !78, size: 64, offset: 29888)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "thrUnk10", scope: !256, file: !38, line: 58, baseType: !4, size: 32, offset: 29952)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "unkEA4", scope: !256, file: !38, line: 59, baseType: !78, size: 64, offset: 29984)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "thrUnk1C", scope: !256, file: !38, line: 60, baseType: !4, size: 32, offset: 30048)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unkEB0", scope: !256, file: !38, line: 61, baseType: !309, size: 320, offset: 30080)
!309 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 320, elements: !310)
!310 = !{!311}
!311 = !DISubrange(count: 40)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "thrUnk48", scope: !256, file: !38, line: 62, baseType: !4, size: 32, offset: 30400)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "thrUnk4C", scope: !256, file: !38, line: 63, baseType: !4, size: 32, offset: 30432)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE0", scope: !256, file: !38, line: 64, baseType: !315, size: 2272, offset: 30464)
!315 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2272, elements: !316)
!316 = !{!317}
!317 = !DISubrange(count: 284)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unkFFC", scope: !256, file: !38, line: 65, baseType: !4, size: 32, offset: 32736)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk1000", scope: !256, file: !38, line: 67, baseType: !320, size: 6528, offset: 32768)
!320 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 6528, elements: !321)
!321 = !{!322}
!322 = !DISubrange(count: 816)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "partnerOn", scope: !256, file: !38, line: 68, baseType: !4, size: 32, offset: 39296)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "unk1334", scope: !256, file: !38, line: 69, baseType: !89, size: 32, offset: 39328)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "partnerObjId", scope: !256, file: !38, line: 70, baseType: !4, size: 32, offset: 39360)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk133C", scope: !256, file: !38, line: 71, baseType: !327, size: 5664, offset: 39392)
!327 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 5664, elements: !328)
!328 = !{!329}
!329 = !DISubrange(count: 708)
!330 = !DILocalVariable(name: "obj", scope: !250, file: !30, line: 151, type: !36)
!331 = !DILocation(line: 0, scope: !250)
!332 = !DILocation(line: 150, column: 39, scope: !250, atomGroup: 1, atomRank: 3)
!333 = !DILocation(line: 150, column: 39, scope: !250, atomGroup: 1, atomRank: 2)
!334 = !DILocation(line: 153, column: 13, scope: !335, atomGroup: 2, atomRank: 2)
!335 = distinct !DILexicalBlock(scope: !250, file: !30, line: 153, column: 9)
!336 = !DILocation(line: 153, column: 13, scope: !335, atomGroup: 2, atomRank: 1)
!337 = !DILocation(line: 154, column: 13, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !30, line: 154, column: 13)
!339 = distinct !DILexicalBlock(scope: !335, file: !30, line: 153, column: 19)
!340 = !DILocation(line: 154, column: 34, scope: !338)
!341 = !DILocation(line: 154, column: 36, scope: !338)
!342 = !DILocation(line: 154, column: 42, scope: !338)
!343 = !DILocation(line: 154, column: 42, scope: !338, atomGroup: 3, atomRank: 2)
!344 = !DILocation(line: 154, column: 42, scope: !338, atomGroup: 3, atomRank: 1)
!345 = !DILocation(line: 157, column: 16, scope: !339, atomGroup: 5, atomRank: 2)
!346 = !DILocation(line: 157, column: 9, scope: !339, atomGroup: 5, atomRank: 1)
!347 = !DILocation(line: 159, column: 11, scope: !250, atomGroup: 6, atomRank: 3)
!348 = !DILocation(line: 159, column: 11, scope: !250, atomGroup: 6, atomRank: 2)
!349 = !DILocation(line: 160, column: 13, scope: !350, atomGroup: 7, atomRank: 2)
!350 = distinct !DILexicalBlock(scope: !250, file: !30, line: 160, column: 9)
!351 = !DILocation(line: 160, column: 13, scope: !350, atomGroup: 7, atomRank: 1)
!352 = !DILocation(line: 161, column: 18, scope: !353)
!353 = distinct !DILexicalBlock(scope: !354, file: !30, line: 161, column: 13)
!354 = distinct !DILexicalBlock(scope: !350, file: !30, line: 160, column: 19)
!355 = !DILocation(line: 161, column: 24, scope: !353, atomGroup: 8, atomRank: 2)
!356 = !DILocation(line: 161, column: 24, scope: !353, atomGroup: 8, atomRank: 1)
!357 = !DILocation(line: 164, column: 18, scope: !358)
!358 = distinct !DILexicalBlock(scope: !354, file: !30, line: 164, column: 13)
!359 = !DILocation(line: 164, column: 20, scope: !358)
!360 = !DILocation(line: 164, column: 26, scope: !358)
!361 = !DILocation(line: 164, column: 26, scope: !358, atomGroup: 10, atomRank: 2)
!362 = !DILocation(line: 164, column: 26, scope: !358, atomGroup: 10, atomRank: 1)
!363 = !DILocation(line: 167, column: 28, scope: !354)
!364 = !DILocation(line: 167, column: 28, scope: !354, atomGroup: 12, atomRank: 3)
!365 = !DILocation(line: 167, column: 16, scope: !354, atomGroup: 12, atomRank: 2)
!366 = !DILocation(line: 167, column: 9, scope: !354, atomGroup: 12, atomRank: 1)
!367 = !DILocation(line: 170, column: 1, scope: !250, atomGroup: 14, atomRank: 1)
!368 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !30, file: !30, line: 30, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{!371, !4}
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !255, size: 64)
!372 = !DISubprogram(name: "BtlChar_GetObj", scope: !30, file: !30, line: 32, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{!155, !371}
!375 = !DISubprogram(name: "BtlParam_GetAuraKind", scope: !30, file: !30, line: 50, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{!4, !371}
!378 = distinct !DISubprogram(name: "BtlCharApi_GetParamUnkC8", scope: !30, file: !30, line: 173, type: !157, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !379, keyInstructions: true)
!379 = !{!380, !381}
!380 = !DILocalVariable(name: "objId", arg: 1, scope: !378, file: !30, line: 173, type: !4)
!381 = !DILocalVariable(name: "obj", scope: !378, file: !30, line: 174, type: !36)
!382 = !DILocation(line: 0, scope: !378)
!383 = !DILocation(line: 174, column: 39, scope: !378, atomGroup: 1, atomRank: 3)
!384 = !DILocation(line: 174, column: 39, scope: !378, atomGroup: 1, atomRank: 2)
!385 = !DILocation(line: 176, column: 13, scope: !386, atomGroup: 2, atomRank: 2)
!386 = distinct !DILexicalBlock(scope: !378, file: !30, line: 176, column: 9)
!387 = !DILocation(line: 176, column: 18, scope: !386, atomGroup: 2, atomRank: 1)
!388 = !DILocation(line: 176, column: 26, scope: !386)
!389 = !DILocation(line: 176, column: 32, scope: !386, atomGroup: 3, atomRank: 2)
!390 = !DILocation(line: 176, column: 18, scope: !386, atomGroup: 3, atomRank: 1)
!391 = !DILocation(line: 177, column: 28, scope: !392)
!392 = distinct !DILexicalBlock(scope: !386, file: !30, line: 176, column: 38)
!393 = !DILocation(line: 177, column: 28, scope: !392, atomGroup: 4, atomRank: 2)
!394 = !DILocation(line: 177, column: 9, scope: !392, atomGroup: 4, atomRank: 1)
!395 = !DILocation(line: 180, column: 1, scope: !378, atomGroup: 6, atomRank: 1)
!396 = distinct !DISubprogram(name: "BtlCharApi_GetCostume", scope: !30, file: !30, line: 183, type: !31, scopeLine: 183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !397, keyInstructions: true)
!397 = !{!398, !399}
!398 = !DILocalVariable(name: "objId", arg: 1, scope: !396, file: !30, line: 183, type: !4)
!399 = !DILocalVariable(name: "chr", scope: !396, file: !30, line: 184, type: !254)
!400 = !DILocation(line: 0, scope: !396)
!401 = !DILocation(line: 184, column: 39, scope: !396, atomGroup: 1, atomRank: 3)
!402 = !DILocation(line: 184, column: 39, scope: !396, atomGroup: 1, atomRank: 2)
!403 = !DILocation(line: 186, column: 13, scope: !404, atomGroup: 2, atomRank: 2)
!404 = distinct !DILexicalBlock(scope: !396, file: !30, line: 186, column: 9)
!405 = !DILocation(line: 186, column: 13, scope: !404, atomGroup: 2, atomRank: 1)
!406 = !DILocation(line: 187, column: 40, scope: !407)
!407 = distinct !DILexicalBlock(scope: !404, file: !30, line: 186, column: 19)
!408 = !DILocation(line: 187, column: 17, scope: !407)
!409 = !DILocation(line: 187, column: 16, scope: !407)
!410 = !DILocation(line: 187, column: 16, scope: !407, atomGroup: 3, atomRank: 2)
!411 = !DILocation(line: 187, column: 9, scope: !407, atomGroup: 3, atomRank: 1)
!412 = !DILocation(line: 190, column: 1, scope: !396, atomGroup: 5, atomRank: 1)
!413 = !DISubprogram(name: "BtlMember_GetActive", scope: !30, file: !30, line: 38, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DISubroutineType(types: !415)
!415 = !{!416, !371}
!416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!417 = distinct !DISubprogram(name: "BtlCharApi_HasKiBlastType2", scope: !30, file: !30, line: 197, type: !31, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !418, keyInstructions: true)
!418 = !{!419, !420, !421, !422}
!419 = !DILocalVariable(name: "objId", arg: 1, scope: !417, file: !30, line: 197, type: !4)
!420 = !DILocalVariable(name: "obj", scope: !417, file: !30, line: 198, type: !36)
!421 = !DILocalVariable(name: "e", scope: !417, file: !30, line: 199, type: !93)
!422 = !DILocalVariable(name: "i", scope: !417, file: !30, line: 200, type: !4)
!423 = !DILocation(line: 0, scope: !417)
!424 = !DILocation(line: 198, column: 39, scope: !417, atomGroup: 1, atomRank: 3)
!425 = !DILocation(line: 198, column: 39, scope: !417, atomGroup: 1, atomRank: 2)
!426 = !DILocation(line: 202, column: 13, scope: !427, atomGroup: 2, atomRank: 2)
!427 = distinct !DILexicalBlock(scope: !417, file: !30, line: 202, column: 9)
!428 = !DILocation(line: 202, column: 13, scope: !427, atomGroup: 2, atomRank: 1)
!429 = !DILocation(line: 205, column: 14, scope: !417)
!430 = !DILocation(line: 205, column: 14, scope: !417, atomGroup: 4, atomRank: 2)
!431 = !DILocation(line: 206, column: 11, scope: !432, atomGroup: 5, atomRank: 2)
!432 = distinct !DILexicalBlock(scope: !417, file: !30, line: 206, column: 9)
!433 = !DILocation(line: 206, column: 11, scope: !432, atomGroup: 5, atomRank: 1)
!434 = !DILocation(line: 210, column: 18, scope: !435)
!435 = distinct !DILexicalBlock(scope: !436, file: !30, line: 210, column: 13)
!436 = distinct !DILexicalBlock(scope: !437, file: !30, line: 209, column: 30)
!437 = distinct !DILexicalBlock(scope: !417, file: !30, line: 209, column: 5)
!438 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 10, atomRank: 2)
!439 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 10, atomRank: 1)
!440 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 66, atomRank: 2)
!441 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 66, atomRank: 1)
!442 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 70, atomRank: 2)
!443 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 70, atomRank: 1)
!444 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 74, atomRank: 2)
!445 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 74, atomRank: 1)
!446 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 78, atomRank: 2)
!447 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 78, atomRank: 1)
!448 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 82, atomRank: 2)
!449 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 82, atomRank: 1)
!450 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 86, atomRank: 2)
!451 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 86, atomRank: 1)
!452 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 90, atomRank: 2)
!453 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 90, atomRank: 1)
!454 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 94, atomRank: 2)
!455 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 94, atomRank: 1)
!456 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 98, atomRank: 2)
!457 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 98, atomRank: 1)
!458 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 102, atomRank: 2)
!459 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 102, atomRank: 1)
!460 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 106, atomRank: 2)
!461 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 106, atomRank: 1)
!462 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 110, atomRank: 2)
!463 = !DILocation(line: 210, column: 23, scope: !435, atomGroup: 110, atomRank: 1)
!464 = !DILocation(line: 215, column: 1, scope: !417, atomGroup: 15, atomRank: 1)
!465 = distinct !DISubprogram(name: "BtlCharApi_HasKiBlastType3", scope: !30, file: !30, line: 218, type: !31, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !466, keyInstructions: true)
!466 = !{!467, !468, !469, !470}
!467 = !DILocalVariable(name: "objId", arg: 1, scope: !465, file: !30, line: 218, type: !4)
!468 = !DILocalVariable(name: "obj", scope: !465, file: !30, line: 219, type: !36)
!469 = !DILocalVariable(name: "e", scope: !465, file: !30, line: 220, type: !93)
!470 = !DILocalVariable(name: "i", scope: !465, file: !30, line: 221, type: !4)
!471 = !DILocation(line: 0, scope: !465)
!472 = !DILocation(line: 219, column: 39, scope: !465, atomGroup: 1, atomRank: 3)
!473 = !DILocation(line: 219, column: 39, scope: !465, atomGroup: 1, atomRank: 2)
!474 = !DILocation(line: 223, column: 13, scope: !475, atomGroup: 2, atomRank: 2)
!475 = distinct !DILexicalBlock(scope: !465, file: !30, line: 223, column: 9)
!476 = !DILocation(line: 223, column: 13, scope: !475, atomGroup: 2, atomRank: 1)
!477 = !DILocation(line: 226, column: 14, scope: !465)
!478 = !DILocation(line: 226, column: 14, scope: !465, atomGroup: 4, atomRank: 2)
!479 = !DILocation(line: 227, column: 11, scope: !480, atomGroup: 5, atomRank: 2)
!480 = distinct !DILexicalBlock(scope: !465, file: !30, line: 227, column: 9)
!481 = !DILocation(line: 227, column: 11, scope: !480, atomGroup: 5, atomRank: 1)
!482 = !DILocation(line: 231, column: 18, scope: !483)
!483 = distinct !DILexicalBlock(scope: !484, file: !30, line: 231, column: 13)
!484 = distinct !DILexicalBlock(scope: !485, file: !30, line: 230, column: 30)
!485 = distinct !DILexicalBlock(scope: !465, file: !30, line: 230, column: 5)
!486 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 10, atomRank: 2)
!487 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 10, atomRank: 1)
!488 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 116, atomRank: 2)
!489 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 116, atomRank: 1)
!490 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 120, atomRank: 2)
!491 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 120, atomRank: 1)
!492 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 124, atomRank: 2)
!493 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 124, atomRank: 1)
!494 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 128, atomRank: 2)
!495 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 128, atomRank: 1)
!496 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 132, atomRank: 2)
!497 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 132, atomRank: 1)
!498 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 136, atomRank: 2)
!499 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 136, atomRank: 1)
!500 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 140, atomRank: 2)
!501 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 140, atomRank: 1)
!502 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 144, atomRank: 2)
!503 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 144, atomRank: 1)
!504 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 148, atomRank: 2)
!505 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 148, atomRank: 1)
!506 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 152, atomRank: 2)
!507 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 152, atomRank: 1)
!508 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 156, atomRank: 2)
!509 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 156, atomRank: 1)
!510 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 160, atomRank: 2)
!511 = !DILocation(line: 231, column: 23, scope: !483, atomGroup: 160, atomRank: 1)
!512 = !DILocation(line: 236, column: 1, scope: !465, atomGroup: 15, atomRank: 1)
!513 = distinct !DISubprogram(name: "BtlCharApi_IsFighter", scope: !30, file: !30, line: 239, type: !31, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !514, keyInstructions: true)
!514 = !{!515}
!515 = !DILocalVariable(name: "objId", arg: 1, scope: !513, file: !30, line: 239, type: !4)
!516 = !DILocation(line: 0, scope: !513)
!517 = !DILocation(line: 240, column: 12, scope: !513)
!518 = !DILocation(line: 240, column: 39, scope: !513, atomGroup: 1, atomRank: 3)
!519 = !DILocation(line: 240, column: 39, scope: !513, atomGroup: 1, atomRank: 2)
!520 = !DILocation(line: 240, column: 5, scope: !513, atomGroup: 1, atomRank: 1)
!521 = distinct !DISubprogram(name: "BtlCharApi_GetObjIdOfPlayer", scope: !30, file: !30, line: 244, type: !31, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !522, keyInstructions: true)
!522 = !{!523, !524}
!523 = !DILocalVariable(name: "player", arg: 1, scope: !521, file: !30, line: 244, type: !4)
!524 = !DILocalVariable(name: "chr", scope: !521, file: !30, line: 245, type: !254)
!525 = !DILocation(line: 0, scope: !521)
!526 = !DILocation(line: 245, column: 39, scope: !521, atomGroup: 1, atomRank: 3)
!527 = !DILocation(line: 245, column: 39, scope: !521, atomGroup: 1, atomRank: 2)
!528 = !DILocation(line: 247, column: 13, scope: !529, atomGroup: 2, atomRank: 2)
!529 = distinct !DILexicalBlock(scope: !521, file: !30, line: 247, column: 9)
!530 = !DILocation(line: 247, column: 13, scope: !529, atomGroup: 2, atomRank: 1)
!531 = !DILocation(line: 248, column: 21, scope: !532)
!532 = distinct !DILexicalBlock(scope: !529, file: !30, line: 247, column: 19)
!533 = !DILocation(line: 248, column: 21, scope: !532, atomGroup: 3, atomRank: 2)
!534 = !DILocation(line: 248, column: 9, scope: !532, atomGroup: 3, atomRank: 1)
!535 = !DILocation(line: 251, column: 1, scope: !521, atomGroup: 5, atomRank: 1)
!536 = !DISubprogram(name: "BtlChar_Get", scope: !30, file: !30, line: 29, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!537 = distinct !DISubprogram(name: "BtlCharApi_GetPlayer", scope: !30, file: !30, line: 254, type: !31, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !538, keyInstructions: true)
!538 = !{!539, !540}
!539 = !DILocalVariable(name: "objId", arg: 1, scope: !537, file: !30, line: 254, type: !4)
!540 = !DILocalVariable(name: "chr", scope: !537, file: !30, line: 255, type: !254)
!541 = !DILocation(line: 0, scope: !537)
!542 = !DILocation(line: 255, column: 39, scope: !537, atomGroup: 1, atomRank: 3)
!543 = !DILocation(line: 255, column: 39, scope: !537, atomGroup: 1, atomRank: 2)
!544 = !DILocation(line: 257, column: 13, scope: !545, atomGroup: 2, atomRank: 2)
!545 = distinct !DILexicalBlock(scope: !537, file: !30, line: 257, column: 9)
!546 = !DILocation(line: 257, column: 13, scope: !545, atomGroup: 2, atomRank: 1)
!547 = !DILocation(line: 258, column: 21, scope: !548, atomGroup: 3, atomRank: 2)
!548 = distinct !DILexicalBlock(scope: !545, file: !30, line: 257, column: 19)
!549 = !DILocation(line: 258, column: 9, scope: !548, atomGroup: 3, atomRank: 1)
!550 = !DILocation(line: 261, column: 1, scope: !537, atomGroup: 5, atomRank: 1)
!551 = distinct !DISubprogram(name: "BtlCharApi_GetOpponentObjId", scope: !30, file: !30, line: 264, type: !31, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !552, keyInstructions: true)
!552 = !{!553, !554}
!553 = !DILocalVariable(name: "objId", arg: 1, scope: !551, file: !30, line: 264, type: !4)
!554 = !DILocalVariable(name: "chr", scope: !551, file: !30, line: 265, type: !254)
!555 = !DILocation(line: 0, scope: !551)
!556 = !DILocation(line: 265, column: 39, scope: !551, atomGroup: 1, atomRank: 3)
!557 = !DILocation(line: 265, column: 39, scope: !551, atomGroup: 1, atomRank: 2)
!558 = !DILocation(line: 267, column: 13, scope: !559, atomGroup: 2, atomRank: 2)
!559 = distinct !DILexicalBlock(scope: !551, file: !30, line: 267, column: 9)
!560 = !DILocation(line: 267, column: 13, scope: !559, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 268, column: 16, scope: !562, atomGroup: 3, atomRank: 2)
!562 = distinct !DILexicalBlock(scope: !559, file: !30, line: 267, column: 19)
!563 = !DILocation(line: 268, column: 9, scope: !562, atomGroup: 3, atomRank: 1)
!564 = !DILocation(line: 271, column: 1, scope: !551, atomGroup: 5, atomRank: 1)
!565 = !DISubprogram(name: "BtlOpp_GetObjId", scope: !30, file: !30, line: 39, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = distinct !DISubprogram(name: "BtlCharApi_GetPartnerObjId", scope: !30, file: !30, line: 274, type: !31, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !567, keyInstructions: true)
!567 = !{!568, !569}
!568 = !DILocalVariable(name: "objId", arg: 1, scope: !566, file: !30, line: 274, type: !4)
!569 = !DILocalVariable(name: "chr", scope: !566, file: !30, line: 275, type: !254)
!570 = !DILocation(line: 0, scope: !566)
!571 = !DILocation(line: 275, column: 39, scope: !566, atomGroup: 1, atomRank: 3)
!572 = !DILocation(line: 275, column: 39, scope: !566, atomGroup: 1, atomRank: 2)
!573 = !DILocation(line: 278, column: 13, scope: !574, atomGroup: 2, atomRank: 2)
!574 = distinct !DILexicalBlock(scope: !566, file: !30, line: 278, column: 9)
!575 = !DILocation(line: 278, column: 13, scope: !574, atomGroup: 2, atomRank: 1)
!576 = !DILocation(line: 281, column: 14, scope: !577)
!577 = distinct !DILexicalBlock(scope: !566, file: !30, line: 281, column: 9)
!578 = !DILocation(line: 281, column: 24, scope: !577, atomGroup: 4, atomRank: 2)
!579 = !DILocation(line: 281, column: 24, scope: !577, atomGroup: 4, atomRank: 1)
!580 = !DILocation(line: 284, column: 17, scope: !566)
!581 = !DILocation(line: 284, column: 17, scope: !566, atomGroup: 6, atomRank: 2)
!582 = !DILocation(line: 284, column: 5, scope: !566, atomGroup: 6, atomRank: 1)
!583 = !DILocation(line: 285, column: 1, scope: !566, atomGroup: 7, atomRank: 1)
!584 = distinct !DISubprogram(name: "BtlCharApi_GetPlayerObjUnk9C", scope: !30, file: !30, line: 288, type: !585, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !587, keyInstructions: true)
!585 = !DISubroutineType(types: !586)
!586 = !{!4, !4, !18}
!587 = !{!588, !589, !590, !591}
!588 = !DILocalVariable(name: "player", arg: 1, scope: !584, file: !30, line: 288, type: !4)
!589 = !DILocalVariable(name: "n", arg: 2, scope: !584, file: !30, line: 288, type: !18)
!590 = !DILocalVariable(name: "chr", scope: !584, file: !30, line: 289, type: !254)
!591 = !DILocalVariable(name: "obj", scope: !584, file: !30, line: 290, type: !36)
!592 = !DILocation(line: 0, scope: !584)
!593 = !DILocation(line: 289, column: 39, scope: !584, atomGroup: 1, atomRank: 3)
!594 = !DILocation(line: 289, column: 39, scope: !584, atomGroup: 1, atomRank: 2)
!595 = !DILocation(line: 292, column: 13, scope: !596, atomGroup: 2, atomRank: 2)
!596 = distinct !DILexicalBlock(scope: !584, file: !30, line: 292, column: 9)
!597 = !DILocation(line: 292, column: 13, scope: !596, atomGroup: 2, atomRank: 1)
!598 = !DILocation(line: 293, column: 15, scope: !599, atomGroup: 3, atomRank: 3)
!599 = distinct !DILexicalBlock(scope: !596, file: !30, line: 292, column: 19)
!600 = !DILocation(line: 293, column: 15, scope: !599, atomGroup: 3, atomRank: 2)
!601 = !DILocation(line: 294, column: 17, scope: !602, atomGroup: 4, atomRank: 2)
!602 = distinct !DILexicalBlock(scope: !599, file: !30, line: 294, column: 13)
!603 = !DILocation(line: 294, column: 17, scope: !602, atomGroup: 4, atomRank: 1)
!604 = !DILocation(line: 298, column: 25, scope: !605)
!605 = distinct !DILexicalBlock(scope: !602, file: !30, line: 294, column: 23)
!606 = !DILocation(line: 298, column: 20, scope: !605)
!607 = !DILocation(line: 298, column: 20, scope: !605, atomGroup: 7, atomRank: 2)
!608 = !DILocation(line: 298, column: 13, scope: !605, atomGroup: 7, atomRank: 1)
!609 = !DILocation(line: 303, column: 1, scope: !584, atomGroup: 10, atomRank: 1)
!610 = distinct !DISubprogram(name: "BtlCharApi_GetPlayerSuperData", scope: !30, file: !30, line: 306, type: !611, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !613, keyInstructions: true)
!611 = !DISubroutineType(types: !612)
!612 = !{!416, !4}
!613 = !{!614, !615, !616}
!614 = !DILocalVariable(name: "player", arg: 1, scope: !610, file: !30, line: 306, type: !4)
!615 = !DILocalVariable(name: "chr", scope: !610, file: !30, line: 307, type: !254)
!616 = !DILocalVariable(name: "obj", scope: !610, file: !30, line: 308, type: !36)
!617 = !DILocation(line: 0, scope: !610)
!618 = !DILocation(line: 307, column: 39, scope: !610, atomGroup: 1, atomRank: 3)
!619 = !DILocation(line: 307, column: 39, scope: !610, atomGroup: 1, atomRank: 2)
!620 = !DILocation(line: 310, column: 13, scope: !621, atomGroup: 2, atomRank: 2)
!621 = distinct !DILexicalBlock(scope: !610, file: !30, line: 310, column: 9)
!622 = !DILocation(line: 310, column: 13, scope: !621, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 311, column: 15, scope: !624, atomGroup: 3, atomRank: 3)
!624 = distinct !DILexicalBlock(scope: !621, file: !30, line: 310, column: 19)
!625 = !DILocation(line: 311, column: 15, scope: !624, atomGroup: 3, atomRank: 2)
!626 = !DILocation(line: 312, column: 17, scope: !627, atomGroup: 4, atomRank: 2)
!627 = distinct !DILexicalBlock(scope: !624, file: !30, line: 312, column: 13)
!628 = !DILocation(line: 312, column: 17, scope: !627, atomGroup: 4, atomRank: 1)
!629 = !DILocation(line: 313, column: 25, scope: !630)
!630 = distinct !DILexicalBlock(scope: !627, file: !30, line: 312, column: 23)
!631 = !DILocation(line: 313, column: 25, scope: !630, atomGroup: 5, atomRank: 3)
!632 = !DILocation(line: 313, column: 20, scope: !630, atomGroup: 5, atomRank: 2)
!633 = !DILocation(line: 313, column: 13, scope: !630, atomGroup: 5, atomRank: 1)
!634 = !DILocation(line: 318, column: 1, scope: !610, atomGroup: 8, atomRank: 1)
!635 = distinct !DISubprogram(name: "BtlCharApi_GetPlayerSkillData", scope: !30, file: !30, line: 321, type: !611, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !636, keyInstructions: true)
!636 = !{!637, !638, !639}
!637 = !DILocalVariable(name: "player", arg: 1, scope: !635, file: !30, line: 321, type: !4)
!638 = !DILocalVariable(name: "chr", scope: !635, file: !30, line: 322, type: !254)
!639 = !DILocalVariable(name: "obj", scope: !635, file: !30, line: 323, type: !36)
!640 = !DILocation(line: 0, scope: !635)
!641 = !DILocation(line: 322, column: 39, scope: !635, atomGroup: 1, atomRank: 3)
!642 = !DILocation(line: 322, column: 39, scope: !635, atomGroup: 1, atomRank: 2)
!643 = !DILocation(line: 325, column: 13, scope: !644, atomGroup: 2, atomRank: 2)
!644 = distinct !DILexicalBlock(scope: !635, file: !30, line: 325, column: 9)
!645 = !DILocation(line: 325, column: 13, scope: !644, atomGroup: 2, atomRank: 1)
!646 = !DILocation(line: 326, column: 15, scope: !647, atomGroup: 3, atomRank: 3)
!647 = distinct !DILexicalBlock(scope: !644, file: !30, line: 325, column: 19)
!648 = !DILocation(line: 326, column: 15, scope: !647, atomGroup: 3, atomRank: 2)
!649 = !DILocation(line: 327, column: 17, scope: !650, atomGroup: 4, atomRank: 2)
!650 = distinct !DILexicalBlock(scope: !647, file: !30, line: 327, column: 13)
!651 = !DILocation(line: 327, column: 17, scope: !650, atomGroup: 4, atomRank: 1)
!652 = !DILocation(line: 328, column: 25, scope: !653)
!653 = distinct !DILexicalBlock(scope: !650, file: !30, line: 327, column: 23)
!654 = !DILocation(line: 328, column: 25, scope: !653, atomGroup: 5, atomRank: 3)
!655 = !DILocation(line: 328, column: 20, scope: !653, atomGroup: 5, atomRank: 2)
!656 = !DILocation(line: 328, column: 13, scope: !653, atomGroup: 5, atomRank: 1)
!657 = !DILocation(line: 333, column: 1, scope: !635, atomGroup: 8, atomRank: 1)
!658 = distinct !DISubprogram(name: "BtlCharApi_GetPlayerObjUnk58", scope: !30, file: !30, line: 336, type: !31, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !659, keyInstructions: true)
!659 = !{!660, !661, !662}
!660 = !DILocalVariable(name: "player", arg: 1, scope: !658, file: !30, line: 336, type: !4)
!661 = !DILocalVariable(name: "chr", scope: !658, file: !30, line: 337, type: !254)
!662 = !DILocalVariable(name: "obj", scope: !658, file: !30, line: 338, type: !36)
!663 = !DILocation(line: 0, scope: !658)
!664 = !DILocation(line: 337, column: 39, scope: !658, atomGroup: 1, atomRank: 3)
!665 = !DILocation(line: 337, column: 39, scope: !658, atomGroup: 1, atomRank: 2)
!666 = !DILocation(line: 340, column: 13, scope: !667, atomGroup: 2, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !658, file: !30, line: 340, column: 9)
!668 = !DILocation(line: 340, column: 13, scope: !667, atomGroup: 2, atomRank: 1)
!669 = !DILocation(line: 341, column: 15, scope: !670, atomGroup: 3, atomRank: 3)
!670 = distinct !DILexicalBlock(scope: !667, file: !30, line: 340, column: 19)
!671 = !DILocation(line: 341, column: 15, scope: !670, atomGroup: 3, atomRank: 2)
!672 = !DILocation(line: 342, column: 17, scope: !673, atomGroup: 4, atomRank: 2)
!673 = distinct !DILexicalBlock(scope: !670, file: !30, line: 342, column: 13)
!674 = !DILocation(line: 342, column: 17, scope: !673, atomGroup: 4, atomRank: 1)
!675 = !DILocation(line: 343, column: 25, scope: !676)
!676 = distinct !DILexicalBlock(scope: !673, file: !30, line: 342, column: 23)
!677 = !DILocation(line: 343, column: 25, scope: !676, atomGroup: 5, atomRank: 2)
!678 = !DILocation(line: 343, column: 13, scope: !676, atomGroup: 5, atomRank: 1)
!679 = !DILocation(line: 348, column: 1, scope: !658, atomGroup: 8, atomRank: 1)
!680 = distinct !DISubprogram(name: "BtlCharApi_GetPos", scope: !30, file: !30, line: 351, type: !681, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !684, keyInstructions: true)
!681 = !DISubroutineType(types: !682)
!682 = !{null, !4, !683}
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!684 = !{!685, !686, !687, !688, !689, !693, !694}
!685 = !DILocalVariable(name: "objId", arg: 1, scope: !680, file: !30, line: 351, type: !4)
!686 = !DILocalVariable(name: "out", arg: 2, scope: !680, file: !30, line: 351, type: !683)
!687 = !DILocalVariable(name: "chr", scope: !680, file: !30, line: 352, type: !254)
!688 = !DILocalVariable(name: "obj", scope: !680, file: !30, line: 353, type: !36)
!689 = !DILocalVariable(name: "__r2l1", scope: !690, file: !30, line: 356, type: !683)
!690 = distinct !DILexicalBlock(scope: !691, file: !30, line: 356, column: 10)
!691 = distinct !DILexicalBlock(scope: !692, file: !30, line: 355, column: 19)
!692 = distinct !DILexicalBlock(scope: !680, file: !30, line: 355, column: 9)
!693 = !DILocalVariable(name: "__r2l2", scope: !690, file: !30, line: 356, type: !683)
!694 = !DILocalVariable(name: "__r2l3", scope: !690, file: !30, line: 356, type: !683)
!695 = !DILocation(line: 0, scope: !680)
!696 = !DILocation(line: 352, column: 39, scope: !680, atomGroup: 1, atomRank: 3)
!697 = !DILocation(line: 352, column: 39, scope: !680, atomGroup: 1, atomRank: 2)
!698 = !DILocation(line: 355, column: 13, scope: !692, atomGroup: 2, atomRank: 2)
!699 = !DILocation(line: 355, column: 13, scope: !692, atomGroup: 2, atomRank: 1)
!700 = !DILocation(line: 356, column: 35, scope: !690)
!701 = !DILocation(line: 356, column: 56, scope: !690, atomGroup: 3, atomRank: 2)
!702 = !DILocation(line: 0, scope: !690)
!703 = !DILocation(line: 356, column: 89, scope: !690)
!704 = !DILocation(line: 356, column: 144, scope: !690)
!705 = !DILocation(line: 357, column: 9, scope: !691, atomGroup: 6, atomRank: 1)
!706 = !DILocation(line: 359, column: 11, scope: !680, atomGroup: 7, atomRank: 3)
!707 = !DILocation(line: 359, column: 11, scope: !680, atomGroup: 7, atomRank: 2)
!708 = !DILocation(line: 360, column: 13, scope: !709, atomGroup: 8, atomRank: 2)
!709 = distinct !DILexicalBlock(scope: !680, file: !30, line: 360, column: 9)
!710 = !DILocation(line: 360, column: 13, scope: !709, atomGroup: 8, atomRank: 1)
!711 = !DILocation(line: 361, column: 30, scope: !712)
!712 = distinct !DILexicalBlock(scope: !709, file: !30, line: 360, column: 19)
!713 = !DILocation(line: 361, column: 24, scope: !712)
!714 = !DILocation(line: 361, column: 9, scope: !712)
!715 = !DILocation(line: 362, column: 9, scope: !712, atomGroup: 9, atomRank: 1)
!716 = !DILocation(line: 364, column: 5, scope: !680)
!717 = !DILocation(line: 365, column: 1, scope: !680)
!718 = !DILocation(line: 365, column: 1, scope: !680, atomGroup: 10, atomRank: 1)
!719 = !DISubprogram(name: "BtlChar_GetPos", scope: !30, file: !30, line: 33, type: !720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubroutineType(types: !721)
!721 = !{!722, !371}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64)
!723 = !DISubprogram(name: "Vec4_Add", scope: !30, file: !30, line: 58, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DISubroutineType(types: !725)
!725 = !{null, !683, !683, !683}
!726 = !DISubprogram(name: "Vec4_Copy", scope: !30, file: !30, line: 57, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!727 = !DISubroutineType(types: !728)
!728 = !{null, !683, !683}
!729 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !30, file: !30, line: 63, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DISubroutineType(types: !731)
!731 = !{null, !683}
!732 = distinct !DISubprogram(name: "BtlCharApi_GetBasePos", scope: !30, file: !30, line: 368, type: !681, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !733, keyInstructions: true)
!733 = !{!734, !735, !736, !737, !738, !742}
!734 = !DILocalVariable(name: "objId", arg: 1, scope: !732, file: !30, line: 368, type: !4)
!735 = !DILocalVariable(name: "out", arg: 2, scope: !732, file: !30, line: 368, type: !683)
!736 = !DILocalVariable(name: "chr", scope: !732, file: !30, line: 369, type: !254)
!737 = !DILocalVariable(name: "obj", scope: !732, file: !30, line: 370, type: !36)
!738 = !DILocalVariable(name: "__r2l4", scope: !739, file: !30, line: 373, type: !683)
!739 = distinct !DILexicalBlock(scope: !740, file: !30, line: 373, column: 10)
!740 = distinct !DILexicalBlock(scope: !741, file: !30, line: 372, column: 19)
!741 = distinct !DILexicalBlock(scope: !732, file: !30, line: 372, column: 9)
!742 = !DILocalVariable(name: "__r2l5", scope: !739, file: !30, line: 373, type: !683)
!743 = !DILocation(line: 0, scope: !732)
!744 = !DILocation(line: 369, column: 39, scope: !732, atomGroup: 1, atomRank: 3)
!745 = !DILocation(line: 369, column: 39, scope: !732, atomGroup: 1, atomRank: 2)
!746 = !DILocation(line: 372, column: 13, scope: !741, atomGroup: 2, atomRank: 2)
!747 = !DILocation(line: 372, column: 13, scope: !741, atomGroup: 2, atomRank: 1)
!748 = !DILocation(line: 373, column: 35, scope: !739)
!749 = !DILocation(line: 0, scope: !739)
!750 = !DILocation(line: 373, column: 90, scope: !739)
!751 = !DILocation(line: 374, column: 9, scope: !740, atomGroup: 5, atomRank: 1)
!752 = !DILocation(line: 376, column: 11, scope: !732, atomGroup: 6, atomRank: 3)
!753 = !DILocation(line: 376, column: 11, scope: !732, atomGroup: 6, atomRank: 2)
!754 = !DILocation(line: 377, column: 13, scope: !755, atomGroup: 7, atomRank: 2)
!755 = distinct !DILexicalBlock(scope: !732, file: !30, line: 377, column: 9)
!756 = !DILocation(line: 377, column: 13, scope: !755, atomGroup: 7, atomRank: 1)
!757 = !DILocation(line: 378, column: 30, scope: !758)
!758 = distinct !DILexicalBlock(scope: !755, file: !30, line: 377, column: 19)
!759 = !DILocation(line: 378, column: 24, scope: !758)
!760 = !DILocation(line: 378, column: 9, scope: !758)
!761 = !DILocation(line: 379, column: 9, scope: !758, atomGroup: 8, atomRank: 1)
!762 = !DILocation(line: 381, column: 5, scope: !732)
!763 = !DILocation(line: 382, column: 1, scope: !732)
!764 = !DILocation(line: 382, column: 1, scope: !732, atomGroup: 9, atomRank: 1)
!765 = distinct !DISubprogram(name: "BtlCharApi_GetRot", scope: !30, file: !30, line: 385, type: !681, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !766, keyInstructions: true)
!766 = !{!767, !768, !769, !770, !771, !775}
!767 = !DILocalVariable(name: "objId", arg: 1, scope: !765, file: !30, line: 385, type: !4)
!768 = !DILocalVariable(name: "out", arg: 2, scope: !765, file: !30, line: 385, type: !683)
!769 = !DILocalVariable(name: "chr", scope: !765, file: !30, line: 386, type: !254)
!770 = !DILocalVariable(name: "obj", scope: !765, file: !30, line: 387, type: !36)
!771 = !DILocalVariable(name: "__r2l6", scope: !772, file: !30, line: 390, type: !683)
!772 = distinct !DILexicalBlock(scope: !773, file: !30, line: 390, column: 10)
!773 = distinct !DILexicalBlock(scope: !774, file: !30, line: 389, column: 19)
!774 = distinct !DILexicalBlock(scope: !765, file: !30, line: 389, column: 9)
!775 = !DILocalVariable(name: "__r2l7", scope: !772, file: !30, line: 390, type: !683)
!776 = !DILocation(line: 0, scope: !765)
!777 = !DILocation(line: 386, column: 39, scope: !765, atomGroup: 1, atomRank: 3)
!778 = !DILocation(line: 386, column: 39, scope: !765, atomGroup: 1, atomRank: 2)
!779 = !DILocation(line: 389, column: 13, scope: !774, atomGroup: 2, atomRank: 2)
!780 = !DILocation(line: 389, column: 13, scope: !774, atomGroup: 2, atomRank: 1)
!781 = !DILocation(line: 390, column: 35, scope: !772)
!782 = !DILocation(line: 390, column: 56, scope: !772, atomGroup: 3, atomRank: 2)
!783 = !DILocation(line: 0, scope: !772)
!784 = !DILocation(line: 390, column: 90, scope: !772)
!785 = !DILocation(line: 391, column: 9, scope: !773, atomGroup: 5, atomRank: 1)
!786 = !DILocation(line: 393, column: 11, scope: !765, atomGroup: 6, atomRank: 3)
!787 = !DILocation(line: 393, column: 11, scope: !765, atomGroup: 6, atomRank: 2)
!788 = !DILocation(line: 394, column: 13, scope: !789, atomGroup: 7, atomRank: 2)
!789 = distinct !DILexicalBlock(scope: !765, file: !30, line: 394, column: 9)
!790 = !DILocation(line: 394, column: 13, scope: !789, atomGroup: 7, atomRank: 1)
!791 = !DILocation(line: 395, column: 30, scope: !792)
!792 = distinct !DILexicalBlock(scope: !789, file: !30, line: 394, column: 19)
!793 = !DILocation(line: 395, column: 24, scope: !792)
!794 = !DILocation(line: 395, column: 9, scope: !792)
!795 = !DILocation(line: 396, column: 9, scope: !792, atomGroup: 8, atomRank: 1)
!796 = !DILocation(line: 398, column: 5, scope: !765)
!797 = !DILocation(line: 399, column: 1, scope: !765)
!798 = !DILocation(line: 399, column: 1, scope: !765, atomGroup: 9, atomRank: 1)
!799 = !DISubprogram(name: "Vec4_SetZero", scope: !30, file: !30, line: 64, type: !730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!800 = distinct !DISubprogram(name: "BtlCharApi_GetModelRot", scope: !30, file: !30, line: 403, type: !681, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !801, keyInstructions: true)
!801 = !{!802, !803, !804, !812, !813, !814, !815, !831, !835, !836, !838, !839}
!802 = !DILocalVariable(name: "objId", arg: 1, scope: !800, file: !30, line: 403, type: !4)
!803 = !DILocalVariable(name: "out", arg: 2, scope: !800, file: !30, line: 403, type: !683)
!804 = !DILocalVariable(name: "q", scope: !800, file: !30, line: 404, type: !805)
!805 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !9, line: 21, baseType: !806)
!806 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !9, line: 16, size: 128, elements: !807)
!807 = !{!808, !809, !810, !811}
!808 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !806, file: !9, line: 17, baseType: !13, size: 32)
!809 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !806, file: !9, line: 18, baseType: !13, size: 32, offset: 32)
!810 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !806, file: !9, line: 19, baseType: !13, size: 32, offset: 64)
!811 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !806, file: !9, line: 20, baseType: !13, size: 32, offset: 96)
!812 = !DILocalVariable(name: "euler", scope: !800, file: !30, line: 405, type: !8)
!813 = !DILocalVariable(name: "chr", scope: !800, file: !30, line: 406, type: !254)
!814 = !DILocalVariable(name: "obj", scope: !800, file: !30, line: 407, type: !36)
!815 = !DILocalVariable(name: "node", scope: !800, file: !30, line: 408, type: !816)
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !817, size: 32)
!817 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiNode", file: !38, line: 100, baseType: !818)
!818 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiNode", file: !38, line: 94, size: 1408, elements: !819)
!819 = !{!820, !821, !828, !829, !830}
!820 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !818, file: !38, line: 95, baseType: !280, size: 128)
!821 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !818, file: !38, line: 96, baseType: !822, size: 512, offset: 128)
!822 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !9, line: 27, baseType: !823)
!823 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !9, line: 25, size: 512, elements: !824)
!824 = !{!825}
!825 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !823, file: !9, line: 26, baseType: !826, size: 512)
!826 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !827)
!827 = !{!91, !91}
!828 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !818, file: !38, line: 97, baseType: !822, size: 512, offset: 640)
!829 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !818, file: !38, line: 98, baseType: !8, size: 128, offset: 1152)
!830 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !818, file: !38, line: 99, baseType: !805, size: 128, offset: 1280)
!831 = !DILocalVariable(name: "__r2l8", scope: !832, file: !30, line: 411, type: !683)
!832 = distinct !DILexicalBlock(scope: !833, file: !30, line: 411, column: 10)
!833 = distinct !DILexicalBlock(scope: !834, file: !30, line: 410, column: 19)
!834 = distinct !DILexicalBlock(scope: !800, file: !30, line: 410, column: 9)
!835 = !DILocalVariable(name: "__r2l9", scope: !832, file: !30, line: 411, type: !683)
!836 = !DILocalVariable(name: "__r2l10", scope: !837, file: !30, line: 412, type: !683)
!837 = distinct !DILexicalBlock(scope: !833, file: !30, line: 412, column: 10)
!838 = !DILocalVariable(name: "__r2l11", scope: !837, file: !30, line: 412, type: !683)
!839 = !DILocalVariable(name: "__r2l12", scope: !837, file: !30, line: 412, type: !683)
!840 = distinct !DIAssignID()
!841 = !DILocation(line: 0, scope: !800)
!842 = distinct !DIAssignID()
!843 = !DILocation(line: 404, column: 5, scope: !800)
!844 = !DILocation(line: 405, column: 5, scope: !800)
!845 = !DILocation(line: 406, column: 39, scope: !800, atomGroup: 1, atomRank: 3)
!846 = !DILocation(line: 406, column: 39, scope: !800, atomGroup: 1, atomRank: 2)
!847 = !DILocation(line: 410, column: 13, scope: !834, atomGroup: 2, atomRank: 2)
!848 = !DILocation(line: 410, column: 13, scope: !834, atomGroup: 2, atomRank: 1)
!849 = !DILocation(line: 411, column: 35, scope: !832)
!850 = !DILocation(line: 411, column: 56, scope: !832, atomGroup: 3, atomRank: 2)
!851 = !DILocation(line: 0, scope: !832)
!852 = !DILocation(line: 411, column: 90, scope: !832)
!853 = !DILocation(line: 412, column: 36, scope: !837)
!854 = !DILocation(line: 412, column: 57, scope: !837, atomGroup: 5, atomRank: 2)
!855 = !DILocation(line: 0, scope: !837)
!856 = !DILocation(line: 412, column: 125, scope: !837)
!857 = !DILocation(line: 413, column: 9, scope: !833)
!858 = !DILocation(line: 414, column: 5, scope: !833)
!859 = !DILocation(line: 415, column: 15, scope: !860, atomGroup: 8, atomRank: 3)
!860 = distinct !DILexicalBlock(scope: !834, file: !30, line: 414, column: 12)
!861 = !DILocation(line: 415, column: 15, scope: !860, atomGroup: 8, atomRank: 2)
!862 = !DILocation(line: 416, column: 17, scope: !863, atomGroup: 9, atomRank: 2)
!863 = distinct !DILexicalBlock(scope: !860, file: !30, line: 416, column: 13)
!864 = !DILocation(line: 416, column: 17, scope: !863, atomGroup: 9, atomRank: 1)
!865 = !DILocation(line: 417, column: 34, scope: !866)
!866 = distinct !DILexicalBlock(scope: !863, file: !30, line: 416, column: 23)
!867 = !DILocation(line: 417, column: 28, scope: !866)
!868 = !DILocation(line: 417, column: 13, scope: !866)
!869 = !DILocation(line: 418, column: 20, scope: !866, atomGroup: 10, atomRank: 3)
!870 = !DILocation(line: 418, column: 20, scope: !866, atomGroup: 10, atomRank: 2)
!871 = !DILocation(line: 419, column: 22, scope: !872, atomGroup: 11, atomRank: 2)
!872 = distinct !DILexicalBlock(scope: !866, file: !30, line: 419, column: 17)
!873 = !DILocation(line: 419, column: 22, scope: !872, atomGroup: 11, atomRank: 1)
!874 = !DILocation(line: 420, column: 86, scope: !875)
!875 = distinct !DILexicalBlock(scope: !872, file: !30, line: 419, column: 28)
!876 = !DILocation(line: 420, column: 55, scope: !875)
!877 = !DILocation(line: 420, column: 17, scope: !875)
!878 = !DILocation(line: 421, column: 17, scope: !875)
!879 = !DILocation(line: 422, column: 17, scope: !875)
!880 = !DILocation(line: 423, column: 17, scope: !875)
!881 = !DILocation(line: 424, column: 13, scope: !875)
!882 = !DILocation(line: 426, column: 13, scope: !883)
!883 = distinct !DILexicalBlock(scope: !863, file: !30, line: 425, column: 16)
!884 = !DILocation(line: 429, column: 1, scope: !800)
!885 = !DILocation(line: 429, column: 1, scope: !800, atomGroup: 12, atomRank: 1)
!886 = !DISubprogram(name: "BtlUtil_WrapAngles", scope: !30, file: !30, line: 72, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!887 = !DISubprogram(name: "BtlObj_GetNode", scope: !30, file: !30, line: 52, type: !888, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!888 = !DISubroutineType(types: !889)
!889 = !{!890, !155, !4}
!890 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !817, size: 64)
!891 = !DISubprogram(name: "Quat_ToEuler", scope: !30, file: !30, line: 73, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{null, !683, !894}
!894 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !805, size: 64)
!895 = distinct !DISubprogram(name: "BtlCharApi_GetYaw", scope: !30, file: !30, line: 432, type: !157, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !896, keyInstructions: true)
!896 = !{!897, !898, !899}
!897 = !DILocalVariable(name: "objId", arg: 1, scope: !895, file: !30, line: 432, type: !4)
!898 = !DILocalVariable(name: "chr", scope: !895, file: !30, line: 433, type: !254)
!899 = !DILocalVariable(name: "obj", scope: !895, file: !30, line: 434, type: !36)
!900 = !DILocation(line: 0, scope: !895)
!901 = !DILocation(line: 433, column: 39, scope: !895, atomGroup: 1, atomRank: 3)
!902 = !DILocation(line: 433, column: 39, scope: !895, atomGroup: 1, atomRank: 2)
!903 = !DILocation(line: 436, column: 13, scope: !904, atomGroup: 2, atomRank: 2)
!904 = distinct !DILexicalBlock(scope: !895, file: !30, line: 436, column: 9)
!905 = !DILocation(line: 436, column: 13, scope: !904, atomGroup: 2, atomRank: 1)
!906 = !DILocation(line: 437, column: 16, scope: !907)
!907 = distinct !DILexicalBlock(scope: !904, file: !30, line: 436, column: 19)
!908 = !DILocation(line: 437, column: 37, scope: !907)
!909 = !DILocation(line: 437, column: 37, scope: !907, atomGroup: 3, atomRank: 2)
!910 = !DILocation(line: 437, column: 9, scope: !907, atomGroup: 3, atomRank: 1)
!911 = !DILocation(line: 439, column: 11, scope: !895, atomGroup: 4, atomRank: 3)
!912 = !DILocation(line: 439, column: 11, scope: !895, atomGroup: 4, atomRank: 2)
!913 = !DILocation(line: 440, column: 13, scope: !914, atomGroup: 5, atomRank: 2)
!914 = distinct !DILexicalBlock(scope: !895, file: !30, line: 440, column: 9)
!915 = !DILocation(line: 440, column: 13, scope: !914, atomGroup: 5, atomRank: 1)
!916 = !DILocation(line: 441, column: 25, scope: !917)
!917 = distinct !DILexicalBlock(scope: !914, file: !30, line: 440, column: 19)
!918 = !DILocation(line: 441, column: 25, scope: !917, atomGroup: 6, atomRank: 2)
!919 = !DILocation(line: 441, column: 9, scope: !917, atomGroup: 6, atomRank: 1)
!920 = !DILocation(line: 444, column: 1, scope: !895, atomGroup: 8, atomRank: 1)
!921 = distinct !DISubprogram(name: "BtlCharApi_GetVelocity", scope: !30, file: !30, line: 447, type: !681, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !922, keyInstructions: true)
!922 = !{!923, !924, !925, !926, !930}
!923 = !DILocalVariable(name: "objId", arg: 1, scope: !921, file: !30, line: 447, type: !4)
!924 = !DILocalVariable(name: "out", arg: 2, scope: !921, file: !30, line: 447, type: !683)
!925 = !DILocalVariable(name: "chr", scope: !921, file: !30, line: 448, type: !254)
!926 = !DILocalVariable(name: "__r2l13", scope: !927, file: !30, line: 451, type: !683)
!927 = distinct !DILexicalBlock(scope: !928, file: !30, line: 451, column: 10)
!928 = distinct !DILexicalBlock(scope: !929, file: !30, line: 450, column: 19)
!929 = distinct !DILexicalBlock(scope: !921, file: !30, line: 450, column: 9)
!930 = !DILocalVariable(name: "__r2l14", scope: !927, file: !30, line: 451, type: !683)
!931 = !DILocation(line: 0, scope: !921)
!932 = !DILocation(line: 448, column: 39, scope: !921, atomGroup: 1, atomRank: 3)
!933 = !DILocation(line: 448, column: 39, scope: !921, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 450, column: 13, scope: !929, atomGroup: 2, atomRank: 2)
!935 = !DILocation(line: 450, column: 13, scope: !929, atomGroup: 2, atomRank: 1)
!936 = !DILocation(line: 451, column: 36, scope: !927)
!937 = !DILocation(line: 451, column: 57, scope: !927, atomGroup: 3, atomRank: 2)
!938 = !DILocation(line: 0, scope: !927)
!939 = !DILocation(line: 451, column: 92, scope: !927)
!940 = !DILocation(line: 452, column: 9, scope: !928, atomGroup: 5, atomRank: 1)
!941 = !DILocation(line: 454, column: 5, scope: !921)
!942 = !DILocation(line: 455, column: 1, scope: !921)
!943 = !DILocation(line: 455, column: 1, scope: !921, atomGroup: 6, atomRank: 1)
!944 = distinct !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !30, file: !30, line: 458, type: !681, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !945, keyInstructions: true)
!945 = !{!946, !947, !948, !949, !953}
!946 = !DILocalVariable(name: "objId", arg: 1, scope: !944, file: !30, line: 458, type: !4)
!947 = !DILocalVariable(name: "out", arg: 2, scope: !944, file: !30, line: 458, type: !683)
!948 = !DILocalVariable(name: "chr", scope: !944, file: !30, line: 459, type: !254)
!949 = !DILocalVariable(name: "__r2l15", scope: !950, file: !30, line: 462, type: !683)
!950 = distinct !DILexicalBlock(scope: !951, file: !30, line: 462, column: 10)
!951 = distinct !DILexicalBlock(scope: !952, file: !30, line: 461, column: 19)
!952 = distinct !DILexicalBlock(scope: !944, file: !30, line: 461, column: 9)
!953 = !DILocalVariable(name: "__r2l16", scope: !950, file: !30, line: 462, type: !683)
!954 = !DILocation(line: 0, scope: !944)
!955 = !DILocation(line: 459, column: 39, scope: !944, atomGroup: 1, atomRank: 3)
!956 = !DILocation(line: 459, column: 39, scope: !944, atomGroup: 1, atomRank: 2)
!957 = !DILocation(line: 461, column: 13, scope: !952, atomGroup: 2, atomRank: 2)
!958 = !DILocation(line: 461, column: 13, scope: !952, atomGroup: 2, atomRank: 1)
!959 = !DILocation(line: 462, column: 36, scope: !950)
!960 = !DILocation(line: 462, column: 57, scope: !950, atomGroup: 3, atomRank: 2)
!961 = !DILocation(line: 0, scope: !950)
!962 = !DILocation(line: 462, column: 93, scope: !950)
!963 = !DILocation(line: 463, column: 9, scope: !951, atomGroup: 5, atomRank: 1)
!964 = !DILocation(line: 465, column: 5, scope: !944)
!965 = !DILocation(line: 466, column: 1, scope: !944)
!966 = !DILocation(line: 466, column: 1, scope: !944, atomGroup: 6, atomRank: 1)
!967 = distinct !DISubprogram(name: "BtlCharApi_GetDir", scope: !30, file: !30, line: 469, type: !681, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !968, keyInstructions: true)
!968 = !{!969, !970, !971, !972, !976}
!969 = !DILocalVariable(name: "objId", arg: 1, scope: !967, file: !30, line: 469, type: !4)
!970 = !DILocalVariable(name: "out", arg: 2, scope: !967, file: !30, line: 469, type: !683)
!971 = !DILocalVariable(name: "chr", scope: !967, file: !30, line: 470, type: !254)
!972 = !DILocalVariable(name: "__r2l17", scope: !973, file: !30, line: 473, type: !683)
!973 = distinct !DILexicalBlock(scope: !974, file: !30, line: 473, column: 10)
!974 = distinct !DILexicalBlock(scope: !975, file: !30, line: 472, column: 19)
!975 = distinct !DILexicalBlock(scope: !967, file: !30, line: 472, column: 9)
!976 = !DILocalVariable(name: "__r2l18", scope: !973, file: !30, line: 473, type: !683)
!977 = !DILocation(line: 0, scope: !967)
!978 = !DILocation(line: 470, column: 39, scope: !967, atomGroup: 1, atomRank: 3)
!979 = !DILocation(line: 470, column: 39, scope: !967, atomGroup: 1, atomRank: 2)
!980 = !DILocation(line: 472, column: 13, scope: !975, atomGroup: 2, atomRank: 2)
!981 = !DILocation(line: 472, column: 13, scope: !975, atomGroup: 2, atomRank: 1)
!982 = !DILocation(line: 473, column: 36, scope: !973)
!983 = !DILocation(line: 473, column: 57, scope: !973, atomGroup: 3, atomRank: 2)
!984 = !DILocation(line: 0, scope: !973)
!985 = !DILocation(line: 473, column: 92, scope: !973)
!986 = !DILocation(line: 474, column: 9, scope: !974, atomGroup: 5, atomRank: 1)
!987 = !DILocation(line: 476, column: 5, scope: !967)
!988 = !DILocation(line: 477, column: 1, scope: !967)
!989 = !DILocation(line: 477, column: 1, scope: !967, atomGroup: 6, atomRank: 1)
!990 = distinct !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !30, file: !30, line: 480, type: !157, scopeLine: 480, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !991, keyInstructions: true)
!991 = !{!992, !993}
!992 = !DILocalVariable(name: "objId", arg: 1, scope: !990, file: !30, line: 480, type: !4)
!993 = !DILocalVariable(name: "chr", scope: !990, file: !30, line: 481, type: !254)
!994 = !DILocation(line: 0, scope: !990)
!995 = !DILocation(line: 481, column: 39, scope: !990, atomGroup: 1, atomRank: 3)
!996 = !DILocation(line: 481, column: 39, scope: !990, atomGroup: 1, atomRank: 2)
!997 = !DILocation(line: 483, column: 13, scope: !998, atomGroup: 2, atomRank: 2)
!998 = distinct !DILexicalBlock(scope: !990, file: !30, line: 483, column: 9)
!999 = !DILocation(line: 483, column: 13, scope: !998, atomGroup: 2, atomRank: 1)
!1000 = !DILocation(line: 484, column: 16, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !998, file: !30, line: 483, column: 19)
!1002 = !DILocation(line: 484, column: 37, scope: !1001)
!1003 = !DILocation(line: 484, column: 37, scope: !1001, atomGroup: 3, atomRank: 2)
!1004 = !DILocation(line: 484, column: 9, scope: !1001, atomGroup: 3, atomRank: 1)
!1005 = !DILocation(line: 487, column: 1, scope: !990, atomGroup: 5, atomRank: 1)
!1006 = distinct !DISubprogram(name: "BtlCharApi_GetFallSpeed", scope: !30, file: !30, line: 490, type: !157, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1007, keyInstructions: true)
!1007 = !{!1008, !1009}
!1008 = !DILocalVariable(name: "objId", arg: 1, scope: !1006, file: !30, line: 490, type: !4)
!1009 = !DILocalVariable(name: "chr", scope: !1006, file: !30, line: 491, type: !254)
!1010 = !DILocation(line: 0, scope: !1006)
!1011 = !DILocation(line: 491, column: 39, scope: !1006, atomGroup: 1, atomRank: 3)
!1012 = !DILocation(line: 491, column: 39, scope: !1006, atomGroup: 1, atomRank: 2)
!1013 = !DILocation(line: 493, column: 13, scope: !1014, atomGroup: 2, atomRank: 2)
!1014 = distinct !DILexicalBlock(scope: !1006, file: !30, line: 493, column: 9)
!1015 = !DILocation(line: 493, column: 13, scope: !1014, atomGroup: 2, atomRank: 1)
!1016 = !DILocation(line: 494, column: 16, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1014, file: !30, line: 493, column: 19)
!1018 = !DILocation(line: 494, column: 37, scope: !1017)
!1019 = !DILocation(line: 494, column: 37, scope: !1017, atomGroup: 3, atomRank: 2)
!1020 = !DILocation(line: 494, column: 9, scope: !1017, atomGroup: 3, atomRank: 1)
!1021 = !DILocation(line: 497, column: 1, scope: !1006, atomGroup: 5, atomRank: 1)
!1022 = distinct !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !30, file: !30, line: 500, type: !157, scopeLine: 500, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1023, keyInstructions: true)
!1023 = !{!1024, !1025}
!1024 = !DILocalVariable(name: "objId", arg: 1, scope: !1022, file: !30, line: 500, type: !4)
!1025 = !DILocalVariable(name: "chr", scope: !1022, file: !30, line: 501, type: !254)
!1026 = !DILocation(line: 0, scope: !1022)
!1027 = !DILocation(line: 501, column: 39, scope: !1022, atomGroup: 1, atomRank: 3)
!1028 = !DILocation(line: 501, column: 39, scope: !1022, atomGroup: 1, atomRank: 2)
!1029 = !DILocation(line: 503, column: 13, scope: !1030, atomGroup: 2, atomRank: 2)
!1030 = distinct !DILexicalBlock(scope: !1022, file: !30, line: 503, column: 9)
!1031 = !DILocation(line: 503, column: 13, scope: !1030, atomGroup: 2, atomRank: 1)
!1032 = !DILocation(line: 504, column: 16, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1030, file: !30, line: 503, column: 19)
!1034 = !DILocation(line: 504, column: 44, scope: !1033)
!1035 = !DILocation(line: 504, column: 44, scope: !1033, atomGroup: 3, atomRank: 2)
!1036 = !DILocation(line: 504, column: 9, scope: !1033, atomGroup: 3, atomRank: 1)
!1037 = !DILocation(line: 507, column: 1, scope: !1022, atomGroup: 5, atomRank: 1)
!1038 = distinct !DISubprogram(name: "BtlCharApi_GetAltitude", scope: !30, file: !30, line: 510, type: !157, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1039, keyInstructions: true)
!1039 = !{!1040, !1041}
!1040 = !DILocalVariable(name: "objId", arg: 1, scope: !1038, file: !30, line: 510, type: !4)
!1041 = !DILocalVariable(name: "pos", scope: !1038, file: !30, line: 511, type: !8)
!1042 = distinct !DIAssignID()
!1043 = !DILocation(line: 0, scope: !1038)
!1044 = !DILocation(line: 511, column: 5, scope: !1038)
!1045 = !DILocation(line: 513, column: 5, scope: !1038)
!1046 = !DILocation(line: 0, scope: !1022, inlinedAt: !1047)
!1047 = distinct !DILocation(line: 514, column: 12, scope: !1038)
!1048 = !DILocation(line: 501, column: 39, scope: !1022, inlinedAt: !1047, atomGroup: 1, atomRank: 3)
!1049 = !DILocation(line: 501, column: 39, scope: !1022, inlinedAt: !1047, atomGroup: 1, atomRank: 2)
!1050 = !DILocation(line: 503, column: 13, scope: !1030, inlinedAt: !1047, atomGroup: 2, atomRank: 2)
!1051 = !DILocation(line: 503, column: 13, scope: !1030, inlinedAt: !1047, atomGroup: 2, atomRank: 1)
!1052 = !DILocation(line: 504, column: 16, scope: !1033, inlinedAt: !1047)
!1053 = !DILocation(line: 504, column: 44, scope: !1033, inlinedAt: !1047)
!1054 = !DILocation(line: 504, column: 44, scope: !1033, inlinedAt: !1047, atomGroup: 3, atomRank: 2)
!1055 = !DILocation(line: 504, column: 9, scope: !1033, inlinedAt: !1047, atomGroup: 3, atomRank: 1)
!1056 = !DILocation(line: 514, column: 47, scope: !1038)
!1057 = !DILocation(line: 514, column: 41, scope: !1038, atomGroup: 2, atomRank: 2)
!1058 = !DILocation(line: 515, column: 1, scope: !1038)
!1059 = !DILocation(line: 514, column: 5, scope: !1038, atomGroup: 2, atomRank: 1)
!1060 = distinct !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !30, file: !30, line: 526, type: !1061, scopeLine: 526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1063, keyInstructions: true)
!1061 = !DISubroutineType(types: !1062)
!1062 = !{null, !4, !4, !683}
!1063 = !{!1064, !1065, !1066, !1067, !1068}
!1064 = !DILocalVariable(name: "objId", arg: 1, scope: !1060, file: !30, line: 526, type: !4)
!1065 = !DILocalVariable(name: "node", arg: 2, scope: !1060, file: !30, line: 526, type: !4)
!1066 = !DILocalVariable(name: "out", arg: 3, scope: !1060, file: !30, line: 526, type: !683)
!1067 = !DILocalVariable(name: "obj", scope: !1060, file: !30, line: 527, type: !36)
!1068 = !DILocalVariable(name: "n", scope: !1060, file: !30, line: 528, type: !816)
!1069 = !DILocation(line: 0, scope: !1060)
!1070 = !DILocation(line: 527, column: 39, scope: !1060, atomGroup: 1, atomRank: 3)
!1071 = !DILocation(line: 527, column: 39, scope: !1060, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 530, column: 13, scope: !1073, atomGroup: 2, atomRank: 1)
!1073 = distinct !DILexicalBlock(scope: !1060, file: !30, line: 530, column: 9)
!1074 = !DILocation(line: 531, column: 13, scope: !1075, atomGroup: 3, atomRank: 3)
!1075 = distinct !DILexicalBlock(scope: !1073, file: !30, line: 530, column: 19)
!1076 = !DILocation(line: 531, column: 13, scope: !1075, atomGroup: 3, atomRank: 2)
!1077 = !DILocation(line: 533, column: 12, scope: !1078)
!1078 = distinct !DILexicalBlock(scope: !1075, file: !30, line: 533, column: 12)
!1079 = !DILocation(line: 533, column: 12, scope: !1078, atomGroup: 4, atomRank: 2)
!1080 = !DILocation(line: 533, column: 12, scope: !1078, atomGroup: 4, atomRank: 1)
!1081 = !DILocation(line: 535, column: 15, scope: !1082, atomGroup: 6, atomRank: 2)
!1082 = distinct !DILexicalBlock(scope: !1075, file: !30, line: 535, column: 13)
!1083 = !DILocation(line: 535, column: 15, scope: !1082, atomGroup: 6, atomRank: 1)
!1084 = !DILocation(line: 536, column: 53, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !1082, file: !30, line: 535, column: 21)
!1086 = !DILocation(line: 536, column: 28, scope: !1085)
!1087 = !DILocation(line: 536, column: 13, scope: !1085)
!1088 = !DILocation(line: 537, column: 13, scope: !1085, atomGroup: 7, atomRank: 1)
!1089 = !DILocation(line: 539, column: 30, scope: !1075)
!1090 = !DILocation(line: 539, column: 24, scope: !1075)
!1091 = !DILocation(line: 539, column: 9, scope: !1075)
!1092 = !DILocation(line: 541, column: 13, scope: !1093, atomGroup: 8, atomRank: 1)
!1093 = distinct !DILexicalBlock(scope: !1060, file: !30, line: 541, column: 9)
!1094 = !DILocation(line: 542, column: 9, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1093, file: !30, line: 541, column: 19)
!1096 = !DILocation(line: 543, column: 9, scope: !1095, atomGroup: 9, atomRank: 1)
!1097 = !DILocation(line: 545, column: 1, scope: !1060, atomGroup: 10, atomRank: 1)
!1098 = distinct !DISubprogram(name: "Port_ImportedMuzzle", scope: !30, file: !30, line: 519, type: !1099, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1101, keyInstructions: true)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{!6, !155, !6, !890, !683}
!1101 = !{!1102, !1103, !1104, !1105, !1106, !1107}
!1102 = !DILocalVariable(name: "obj", arg: 1, scope: !1098, file: !30, line: 519, type: !155)
!1103 = !DILocalVariable(name: "node", arg: 2, scope: !1098, file: !30, line: 519, type: !6)
!1104 = !DILocalVariable(name: "n", arg: 3, scope: !1098, file: !30, line: 519, type: !890)
!1105 = !DILocalVariable(name: "out", arg: 4, scope: !1098, file: !30, line: 519, type: !683)
!1106 = !DILocalVariable(name: "l", scope: !1098, file: !30, line: 520, type: !816)
!1107 = !DILocalVariable(name: "r", scope: !1098, file: !30, line: 520, type: !816)
!1108 = !DILocation(line: 0, scope: !1098)
!1109 = !DILocation(line: 520, column: 55, scope: !1110, atomGroup: 1, atomRank: 2)
!1110 = distinct !DILexicalBlock(scope: !1098, file: !30, line: 520, column: 54)
!1111 = !DILocation(line: 520, column: 58, scope: !1110, atomGroup: 1, atomRank: 1)
!1112 = !DILocation(line: 520, column: 66, scope: !1110)
!1113 = !DILocation(line: 520, column: 71, scope: !1110, atomGroup: 2, atomRank: 2)
!1114 = !DILocation(line: 520, column: 76, scope: !1110, atomGroup: 2, atomRank: 1)
!1115 = !DILocation(line: 520, column: 88, scope: !1110, atomGroup: 3, atomRank: 2)
!1116 = !DILocation(line: 520, column: 94, scope: !1110, atomGroup: 3, atomRank: 1)
!1117 = !DILocation(line: 520, column: 100, scope: !1110, atomGroup: 4, atomRank: 2)
!1118 = !DILocation(line: 520, column: 94, scope: !1110, atomGroup: 4, atomRank: 1)
!1119 = !DILocation(line: 521, column: 4, scope: !1098, atomGroup: 6, atomRank: 3)
!1120 = !DILocation(line: 521, column: 4, scope: !1098, atomGroup: 6, atomRank: 2)
!1121 = !DILocation(line: 521, column: 31, scope: !1098, atomGroup: 7, atomRank: 3)
!1122 = !DILocation(line: 521, column: 31, scope: !1098, atomGroup: 7, atomRank: 2)
!1123 = !DILocation(line: 522, column: 25, scope: !1098)
!1124 = !DILocation(line: 522, column: 45, scope: !1098)
!1125 = !DILocation(line: 522, column: 47, scope: !1098, atomGroup: 9, atomRank: 2)
!1126 = !DILocation(line: 522, column: 47, scope: !1098, atomGroup: 9, atomRank: 1)
!1127 = !DILocation(line: 522, column: 88, scope: !1098, atomGroup: 10, atomRank: 2)
!1128 = !DILocation(line: 522, column: 88, scope: !1098, atomGroup: 10, atomRank: 1)
!1129 = !DILocation(line: 522, column: 88, scope: !1098)
!1130 = !DILocation(line: 522, column: 129, scope: !1098, atomGroup: 11, atomRank: 2)
!1131 = !DILocation(line: 522, column: 129, scope: !1098, atomGroup: 11, atomRank: 1)
!1132 = !DILocation(line: 522, column: 129, scope: !1098)
!1133 = !DILocalVariable(name: "chara", arg: 1, scope: !1134, file: !1135, line: 5, type: !6)
!1134 = distinct !DISubprogram(name: "MIM_Repair", scope: !1135, file: !1135, line: 5, type: !1136, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1141, keyInstructions: true)
!1135 = !DIFile(filename: "port/include/mod_imported_muzzle.h", directory: "/src")
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!6, !6, !6, !13, !1138, !1138, !1138, !1140}
!1138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1139, size: 64)
!1139 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!1140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!1141 = !{!1133, !1142, !1143, !1144, !1145, !1146, !1147, !1148, !1149}
!1142 = !DILocalVariable(name: "node", arg: 2, scope: !1134, file: !1135, line: 5, type: !6)
!1143 = !DILocalVariable(name: "rootY", arg: 3, scope: !1134, file: !1135, line: 5, type: !13)
!1144 = !DILocalVariable(name: "anchor", arg: 4, scope: !1134, file: !1135, line: 5, type: !1138)
!1145 = !DILocalVariable(name: "left", arg: 5, scope: !1134, file: !1135, line: 5, type: !1138)
!1146 = !DILocalVariable(name: "right", arg: 6, scope: !1134, file: !1135, line: 5, type: !1138)
!1147 = !DILocalVariable(name: "out", arg: 7, scope: !1134, file: !1135, line: 5, type: !1140)
!1148 = !DILocalVariable(name: "i", scope: !1134, file: !1135, line: 6, type: !6)
!1149 = !DILocalVariable(name: "y", scope: !1134, file: !1135, line: 6, type: !13)
!1150 = !DILocation(line: 0, scope: !1134, inlinedAt: !1151)
!1151 = distinct !DILocation(line: 522, column: 9, scope: !1098)
!1152 = !DILocation(line: 6, column: 30, scope: !1153, inlinedAt: !1151, atomGroup: 1, atomRank: 1)
!1153 = distinct !DILexicalBlock(scope: !1134, file: !1135, line: 6, column: 19)
!1154 = !DILocation(line: 7, column: 23, scope: !1155, inlinedAt: !1151)
!1155 = distinct !DILexicalBlock(scope: !1156, file: !1135, line: 7, column: 21)
!1156 = distinct !DILexicalBlock(scope: !1134, file: !1135, line: 7, column: 2)
!1157 = !DILocation(line: 7, column: 38, scope: !1155, inlinedAt: !1151, atomGroup: 10, atomRank: 1)
!1158 = !DILocation(line: 7, column: 38, scope: !1155, inlinedAt: !1151, atomGroup: 168, atomRank: 1)
!1159 = !DILocation(line: 7, column: 56, scope: !1155, inlinedAt: !1151)
!1160 = !DILocation(line: 7, column: 72, scope: !1155, inlinedAt: !1151, atomGroup: 169, atomRank: 1)
!1161 = !DILocation(line: 7, column: 38, scope: !1155, inlinedAt: !1151, atomGroup: 173, atomRank: 1)
!1162 = !DILocation(line: 7, column: 72, scope: !1155, inlinedAt: !1151, atomGroup: 174, atomRank: 1)
!1163 = !DILocation(line: 8, column: 12, scope: !1134, inlinedAt: !1151)
!1164 = !DILocation(line: 8, column: 22, scope: !1134, inlinedAt: !1151, atomGroup: 17, atomRank: 2)
!1165 = !DILocation(line: 8, column: 47, scope: !1166, inlinedAt: !1151)
!1166 = distinct !DILexicalBlock(scope: !1134, file: !1135, line: 8, column: 40)
!1167 = !DILocation(line: 8, column: 49, scope: !1166, inlinedAt: !1151, atomGroup: 18, atomRank: 2)
!1168 = !DILocation(line: 8, column: 64, scope: !1166, inlinedAt: !1151, atomGroup: 18, atomRank: 1)
!1169 = !DILocation(line: 7, column: 72, scope: !1155, inlinedAt: !1151, atomGroup: 12, atomRank: 1)
!1170 = !DILocation(line: 8, column: 68, scope: !1166, inlinedAt: !1151, atomGroup: 19, atomRank: 2)
!1171 = !DILocation(line: 8, column: 74, scope: !1166, inlinedAt: !1151, atomGroup: 19, atomRank: 1)
!1172 = !DILocation(line: 8, column: 76, scope: !1166, inlinedAt: !1151)
!1173 = !DILocation(line: 8, column: 92, scope: !1166, inlinedAt: !1151)
!1174 = !DILocation(line: 8, column: 95, scope: !1166, inlinedAt: !1151)
!1175 = !DILocation(line: 8, column: 85, scope: !1166, inlinedAt: !1151, atomGroup: 20, atomRank: 2)
!1176 = !DILocation(line: 8, column: 64, scope: !1166, inlinedAt: !1151, atomGroup: 20, atomRank: 1)
!1177 = !DILocation(line: 9, column: 33, scope: !1178, inlinedAt: !1151)
!1178 = distinct !DILexicalBlock(scope: !1134, file: !1135, line: 9, column: 2)
!1179 = !DILocation(line: 9, column: 43, scope: !1178, inlinedAt: !1151, atomGroup: 25, atomRank: 2)
!1180 = !DILocation(line: 9, column: 24, scope: !1178, inlinedAt: !1151, atomGroup: 25, atomRank: 1)
!1181 = !DILocation(line: 9, column: 26, scope: !1178, inlinedAt: !1151)
!1182 = !DILocation(line: 9, column: 34, scope: !1178, inlinedAt: !1151)
!1183 = !DILocation(line: 9, column: 43, scope: !1178, inlinedAt: !1151, atomGroup: 178, atomRank: 2)
!1184 = !DILocation(line: 9, column: 18, scope: !1178, inlinedAt: !1151)
!1185 = !DILocation(line: 9, column: 24, scope: !1178, inlinedAt: !1151, atomGroup: 178, atomRank: 1)
!1186 = !DILocation(line: 9, column: 43, scope: !1178, inlinedAt: !1151, atomGroup: 182, atomRank: 2)
!1187 = !DILocation(line: 9, column: 24, scope: !1178, inlinedAt: !1151, atomGroup: 182, atomRank: 1)
!1188 = !DILocation(line: 9, column: 58, scope: !1134, inlinedAt: !1151)
!1189 = !DILocation(line: 9, column: 64, scope: !1134, inlinedAt: !1151, atomGroup: 28, atomRank: 1)
!1190 = !DILocation(line: 9, column: 67, scope: !1134, inlinedAt: !1151, atomGroup: 29, atomRank: 1)
!1191 = !DILocation(line: 523, column: 1, scope: !1098, atomGroup: 12, atomRank: 1)
!1192 = distinct !DISubprogram(name: "BtlCharApi_GetNodeUnk90", scope: !30, file: !30, line: 548, type: !1061, scopeLine: 548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1193, keyInstructions: true)
!1193 = !{!1194, !1195, !1196, !1197, !1198}
!1194 = !DILocalVariable(name: "objId", arg: 1, scope: !1192, file: !30, line: 548, type: !4)
!1195 = !DILocalVariable(name: "node", arg: 2, scope: !1192, file: !30, line: 548, type: !4)
!1196 = !DILocalVariable(name: "out", arg: 3, scope: !1192, file: !30, line: 548, type: !683)
!1197 = !DILocalVariable(name: "obj", scope: !1192, file: !30, line: 549, type: !36)
!1198 = !DILocalVariable(name: "n", scope: !1192, file: !30, line: 550, type: !816)
!1199 = !DILocation(line: 0, scope: !1192)
!1200 = !DILocation(line: 549, column: 39, scope: !1192, atomGroup: 1, atomRank: 3)
!1201 = !DILocation(line: 549, column: 39, scope: !1192, atomGroup: 1, atomRank: 2)
!1202 = !DILocation(line: 552, column: 13, scope: !1203, atomGroup: 2, atomRank: 1)
!1203 = distinct !DILexicalBlock(scope: !1192, file: !30, line: 552, column: 9)
!1204 = !DILocation(line: 553, column: 13, scope: !1205, atomGroup: 3, atomRank: 3)
!1205 = distinct !DILexicalBlock(scope: !1203, file: !30, line: 552, column: 19)
!1206 = !DILocation(line: 553, column: 13, scope: !1205, atomGroup: 3, atomRank: 2)
!1207 = !DILocation(line: 554, column: 15, scope: !1208, atomGroup: 4, atomRank: 2)
!1208 = distinct !DILexicalBlock(scope: !1205, file: !30, line: 554, column: 13)
!1209 = !DILocation(line: 554, column: 15, scope: !1208, atomGroup: 4, atomRank: 1)
!1210 = !DILocation(line: 555, column: 32, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1208, file: !30, line: 554, column: 21)
!1212 = !DILocation(line: 555, column: 28, scope: !1211)
!1213 = !DILocation(line: 555, column: 13, scope: !1211)
!1214 = !DILocation(line: 556, column: 13, scope: !1211, atomGroup: 5, atomRank: 1)
!1215 = !DILocation(line: 558, column: 30, scope: !1205)
!1216 = !DILocation(line: 558, column: 24, scope: !1205)
!1217 = !DILocation(line: 558, column: 9, scope: !1205)
!1218 = !DILocation(line: 560, column: 13, scope: !1219, atomGroup: 6, atomRank: 1)
!1219 = distinct !DILexicalBlock(scope: !1192, file: !30, line: 560, column: 9)
!1220 = !DILocation(line: 561, column: 9, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1219, file: !30, line: 560, column: 19)
!1222 = !DILocation(line: 562, column: 9, scope: !1221, atomGroup: 7, atomRank: 1)
!1223 = !DILocation(line: 564, column: 1, scope: !1192, atomGroup: 8, atomRank: 1)
!1224 = distinct !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !30, file: !30, line: 567, type: !1225, scopeLine: 567, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1228, keyInstructions: true)
!1225 = !DISubroutineType(types: !1226)
!1226 = !{null, !4, !4, !1227}
!1227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !822, size: 64)
!1228 = !{!1229, !1230, !1231, !1232, !1233, !1234, !1240}
!1229 = !DILocalVariable(name: "objId", arg: 1, scope: !1224, file: !30, line: 567, type: !4)
!1230 = !DILocalVariable(name: "node", arg: 2, scope: !1224, file: !30, line: 567, type: !4)
!1231 = !DILocalVariable(name: "out", arg: 3, scope: !1224, file: !30, line: 567, type: !1227)
!1232 = !DILocalVariable(name: "obj", scope: !1224, file: !30, line: 568, type: !36)
!1233 = !DILocalVariable(name: "n", scope: !1224, file: !30, line: 569, type: !816)
!1234 = !DILocalVariable(name: "fixed", scope: !1235, file: !30, line: 576, type: !8)
!1235 = distinct !DILexicalBlock(scope: !1236, file: !30, line: 576, column: 13)
!1236 = distinct !DILexicalBlock(scope: !1237, file: !30, line: 573, column: 21)
!1237 = distinct !DILexicalBlock(scope: !1238, file: !30, line: 573, column: 13)
!1238 = distinct !DILexicalBlock(scope: !1239, file: !30, line: 571, column: 19)
!1239 = distinct !DILexicalBlock(scope: !1224, file: !30, line: 571, column: 9)
!1240 = !DILocalVariable(name: "fixed", scope: !1241, file: !30, line: 582, type: !8)
!1241 = distinct !DILexicalBlock(scope: !1238, file: !30, line: 582, column: 9)
!1242 = distinct !DIAssignID()
!1243 = !DILocation(line: 0, scope: !1235)
!1244 = distinct !DIAssignID()
!1245 = !DILocation(line: 0, scope: !1241)
!1246 = !DILocation(line: 0, scope: !1224)
!1247 = !DILocation(line: 568, column: 39, scope: !1224, atomGroup: 1, atomRank: 3)
!1248 = !DILocation(line: 568, column: 39, scope: !1224, atomGroup: 1, atomRank: 2)
!1249 = !DILocation(line: 571, column: 13, scope: !1239, atomGroup: 2, atomRank: 1)
!1250 = !DILocation(line: 572, column: 13, scope: !1238, atomGroup: 3, atomRank: 3)
!1251 = !DILocation(line: 572, column: 13, scope: !1238, atomGroup: 3, atomRank: 2)
!1252 = !DILocation(line: 573, column: 15, scope: !1237, atomGroup: 4, atomRank: 2)
!1253 = !DILocation(line: 573, column: 15, scope: !1237, atomGroup: 4, atomRank: 1)
!1254 = !DILocation(line: 574, column: 31, scope: !1236)
!1255 = !DILocation(line: 574, column: 27, scope: !1236)
!1256 = !DILocation(line: 574, column: 13, scope: !1236)
!1257 = !DILocation(line: 576, column: 14, scope: !1235)
!1258 = !DILocation(line: 576, column: 28, scope: !1259)
!1259 = distinct !DILexicalBlock(scope: !1235, file: !30, line: 576, column: 28)
!1260 = !DILocation(line: 576, column: 28, scope: !1259, atomGroup: 5, atomRank: 2)
!1261 = !DILocation(line: 576, column: 28, scope: !1259, atomGroup: 5, atomRank: 1)
!1262 = !DILocation(line: 576, column: 101, scope: !1259)
!1263 = !DILocation(line: 576, column: 67, scope: !1259)
!1264 = !DILocation(line: 576, column: 119, scope: !1236)
!1265 = !DILocation(line: 578, column: 13, scope: !1236, atomGroup: 6, atomRank: 1)
!1266 = !DILocation(line: 580, column: 9, scope: !1238)
!1267 = !DILocation(line: 582, column: 10, scope: !1241)
!1268 = !DILocation(line: 582, column: 24, scope: !1269)
!1269 = distinct !DILexicalBlock(scope: !1241, file: !30, line: 582, column: 24)
!1270 = !DILocation(line: 582, column: 24, scope: !1269, atomGroup: 7, atomRank: 2)
!1271 = !DILocation(line: 582, column: 24, scope: !1269, atomGroup: 7, atomRank: 1)
!1272 = !DILocation(line: 582, column: 97, scope: !1269)
!1273 = !DILocation(line: 582, column: 63, scope: !1269)
!1274 = !DILocation(line: 582, column: 115, scope: !1238)
!1275 = !DILocation(line: 585, column: 13, scope: !1276, atomGroup: 8, atomRank: 1)
!1276 = distinct !DILexicalBlock(scope: !1224, file: !30, line: 585, column: 9)
!1277 = !DILocation(line: 586, column: 9, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1276, file: !30, line: 585, column: 19)
!1279 = !DILocation(line: 587, column: 9, scope: !1278, atomGroup: 9, atomRank: 1)
!1280 = !DILocation(line: 589, column: 1, scope: !1224, atomGroup: 10, atomRank: 1)
!1281 = !DISubprogram(name: "Mtx_Copy", scope: !30, file: !30, line: 65, type: !1282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubroutineType(types: !1283)
!1283 = !{null, !1227, !1227}
!1284 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !30, file: !30, line: 67, type: !1285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = !DISubroutineType(types: !1286)
!1286 = !{null, !1227}
!1287 = distinct !DISubprogram(name: "BtlCharApi_GetNodeMtx50", scope: !30, file: !30, line: 592, type: !1225, scopeLine: 592, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1288, keyInstructions: true)
!1288 = !{!1289, !1290, !1291, !1292, !1293}
!1289 = !DILocalVariable(name: "objId", arg: 1, scope: !1287, file: !30, line: 592, type: !4)
!1290 = !DILocalVariable(name: "node", arg: 2, scope: !1287, file: !30, line: 592, type: !4)
!1291 = !DILocalVariable(name: "out", arg: 3, scope: !1287, file: !30, line: 592, type: !1227)
!1292 = !DILocalVariable(name: "obj", scope: !1287, file: !30, line: 593, type: !36)
!1293 = !DILocalVariable(name: "n", scope: !1287, file: !30, line: 594, type: !816)
!1294 = !DILocation(line: 0, scope: !1287)
!1295 = !DILocation(line: 593, column: 39, scope: !1287, atomGroup: 1, atomRank: 3)
!1296 = !DILocation(line: 593, column: 39, scope: !1287, atomGroup: 1, atomRank: 2)
!1297 = !DILocation(line: 596, column: 13, scope: !1298, atomGroup: 2, atomRank: 1)
!1298 = distinct !DILexicalBlock(scope: !1287, file: !30, line: 596, column: 9)
!1299 = !DILocation(line: 597, column: 13, scope: !1300, atomGroup: 3, atomRank: 3)
!1300 = distinct !DILexicalBlock(scope: !1298, file: !30, line: 596, column: 19)
!1301 = !DILocation(line: 597, column: 13, scope: !1300, atomGroup: 3, atomRank: 2)
!1302 = !DILocation(line: 598, column: 15, scope: !1303, atomGroup: 4, atomRank: 2)
!1303 = distinct !DILexicalBlock(scope: !1300, file: !30, line: 598, column: 13)
!1304 = !DILocation(line: 598, column: 15, scope: !1303, atomGroup: 4, atomRank: 1)
!1305 = !DILocation(line: 599, column: 31, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1303, file: !30, line: 598, column: 21)
!1307 = !DILocation(line: 599, column: 27, scope: !1306)
!1308 = !DILocation(line: 599, column: 13, scope: !1306)
!1309 = !DILocation(line: 600, column: 13, scope: !1306, atomGroup: 5, atomRank: 1)
!1310 = !DILocation(line: 602, column: 9, scope: !1300)
!1311 = !DILocation(line: 604, column: 13, scope: !1312, atomGroup: 6, atomRank: 1)
!1312 = distinct !DILexicalBlock(scope: !1287, file: !30, line: 604, column: 9)
!1313 = !DILocation(line: 605, column: 9, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !1312, file: !30, line: 604, column: 19)
!1315 = !DILocation(line: 606, column: 9, scope: !1314, atomGroup: 7, atomRank: 1)
!1316 = !DILocation(line: 608, column: 1, scope: !1287, atomGroup: 8, atomRank: 1)
!1317 = distinct !DISubprogram(name: "BtlCharApi_GetNodeRot", scope: !30, file: !30, line: 611, type: !1061, scopeLine: 611, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1318, keyInstructions: true)
!1318 = !{!1319, !1320, !1321, !1322}
!1319 = !DILocalVariable(name: "objId", arg: 1, scope: !1317, file: !30, line: 611, type: !4)
!1320 = !DILocalVariable(name: "node", arg: 2, scope: !1317, file: !30, line: 611, type: !4)
!1321 = !DILocalVariable(name: "out", arg: 3, scope: !1317, file: !30, line: 611, type: !683)
!1322 = !DILocalVariable(name: "obj", scope: !1317, file: !30, line: 612, type: !36)
!1323 = !DILocation(line: 0, scope: !1317)
!1324 = !DILocation(line: 612, column: 39, scope: !1317, atomGroup: 1, atomRank: 3)
!1325 = !DILocation(line: 612, column: 39, scope: !1317, atomGroup: 1, atomRank: 2)
!1326 = !DILocation(line: 614, column: 13, scope: !1327, atomGroup: 2, atomRank: 2)
!1327 = distinct !DILexicalBlock(scope: !1317, file: !30, line: 614, column: 9)
!1328 = !DILocation(line: 614, column: 13, scope: !1327, atomGroup: 2, atomRank: 1)
!1329 = !DILocation(line: 615, column: 9, scope: !1330)
!1330 = distinct !DILexicalBlock(scope: !1327, file: !30, line: 614, column: 19)
!1331 = !DILocation(line: 616, column: 9, scope: !1330, atomGroup: 3, atomRank: 1)
!1332 = !DILocation(line: 618, column: 5, scope: !1317)
!1333 = !DILocation(line: 619, column: 1, scope: !1317)
!1334 = !DILocation(line: 619, column: 1, scope: !1317, atomGroup: 4, atomRank: 1)
!1335 = !DISubprogram(name: "BtlObj_GetNodeVelocity", scope: !30, file: !30, line: 54, type: !1336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1336 = !DISubroutineType(types: !1337)
!1337 = !{null, !155, !4, !683}
!1338 = distinct !DISubprogram(name: "BtlCharApi_GetNodeQuat", scope: !30, file: !30, line: 622, type: !1339, scopeLine: 622, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1341, keyInstructions: true)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{null, !4, !4, !894}
!1341 = !{!1342, !1343, !1344, !1345, !1346}
!1342 = !DILocalVariable(name: "objId", arg: 1, scope: !1338, file: !30, line: 622, type: !4)
!1343 = !DILocalVariable(name: "node", arg: 2, scope: !1338, file: !30, line: 622, type: !4)
!1344 = !DILocalVariable(name: "out", arg: 3, scope: !1338, file: !30, line: 622, type: !894)
!1345 = !DILocalVariable(name: "obj", scope: !1338, file: !30, line: 623, type: !36)
!1346 = !DILocalVariable(name: "n", scope: !1338, file: !30, line: 624, type: !816)
!1347 = !DILocation(line: 0, scope: !1338)
!1348 = !DILocation(line: 623, column: 39, scope: !1338, atomGroup: 1, atomRank: 3)
!1349 = !DILocation(line: 623, column: 39, scope: !1338, atomGroup: 1, atomRank: 2)
!1350 = !DILocation(line: 626, column: 13, scope: !1351, atomGroup: 2, atomRank: 1)
!1351 = distinct !DILexicalBlock(scope: !1338, file: !30, line: 626, column: 9)
!1352 = !DILocation(line: 627, column: 13, scope: !1353, atomGroup: 3, atomRank: 3)
!1353 = distinct !DILexicalBlock(scope: !1351, file: !30, line: 626, column: 19)
!1354 = !DILocation(line: 627, column: 13, scope: !1353, atomGroup: 3, atomRank: 2)
!1355 = !DILocation(line: 628, column: 15, scope: !1356, atomGroup: 4, atomRank: 2)
!1356 = distinct !DILexicalBlock(scope: !1353, file: !30, line: 628, column: 13)
!1357 = !DILocation(line: 628, column: 15, scope: !1356, atomGroup: 4, atomRank: 1)
!1358 = !DILocation(line: 629, column: 80, scope: !1359)
!1359 = distinct !DILexicalBlock(scope: !1356, file: !30, line: 628, column: 21)
!1360 = !DILocation(line: 629, column: 52, scope: !1359)
!1361 = !DILocation(line: 629, column: 13, scope: !1359)
!1362 = !DILocation(line: 630, column: 13, scope: !1359, atomGroup: 5, atomRank: 1)
!1363 = !DILocation(line: 632, column: 9, scope: !1353)
!1364 = !DILocation(line: 634, column: 13, scope: !1365, atomGroup: 6, atomRank: 1)
!1365 = distinct !DILexicalBlock(scope: !1338, file: !30, line: 634, column: 9)
!1366 = !DILocation(line: 635, column: 9, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1365, file: !30, line: 634, column: 19)
!1368 = !DILocation(line: 636, column: 9, scope: !1367, atomGroup: 7, atomRank: 1)
!1369 = !DILocation(line: 638, column: 1, scope: !1338, atomGroup: 8, atomRank: 1)
!1370 = !DISubprogram(name: "Quat_SetIdentity", scope: !30, file: !30, line: 74, type: !1371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1371 = !DISubroutineType(types: !1372)
!1372 = !{null, !894}
!1373 = distinct !DISubprogram(name: "BtlCharApi_GetPartUnk5C", scope: !30, file: !30, line: 641, type: !1374, scopeLine: 641, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1376, keyInstructions: true)
!1374 = !DISubroutineType(types: !1375)
!1375 = !{!17, !4, !4}
!1376 = !{!1377, !1378, !1379, !1380}
!1377 = !DILocalVariable(name: "objId", arg: 1, scope: !1373, file: !30, line: 641, type: !4)
!1378 = !DILocalVariable(name: "n", arg: 2, scope: !1373, file: !30, line: 641, type: !4)
!1379 = !DILocalVariable(name: "obj", scope: !1373, file: !30, line: 642, type: !36)
!1380 = !DILocalVariable(name: "part", scope: !1373, file: !30, line: 643, type: !1381)
!1381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1382, size: 32)
!1382 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCapiPart", file: !38, line: 106, baseType: !1383)
!1383 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCapiPart", file: !38, line: 103, size: 768, elements: !1384)
!1384 = !{!1385, !1389}
!1385 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1383, file: !38, line: 104, baseType: !1386, size: 736)
!1386 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 736, elements: !1387)
!1387 = !{!1388}
!1388 = !DISubrange(count: 92)
!1389 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !1383, file: !38, line: 105, baseType: !17, size: 32, offset: 736)
!1390 = !DILocation(line: 0, scope: !1373)
!1391 = !DILocation(line: 642, column: 39, scope: !1373, atomGroup: 1, atomRank: 3)
!1392 = !DILocation(line: 642, column: 39, scope: !1373, atomGroup: 1, atomRank: 2)
!1393 = !DILocation(line: 645, column: 13, scope: !1394, atomGroup: 2, atomRank: 2)
!1394 = distinct !DILexicalBlock(scope: !1373, file: !30, line: 645, column: 9)
!1395 = !DILocation(line: 645, column: 13, scope: !1394, atomGroup: 2, atomRank: 1)
!1396 = !DILocation(line: 646, column: 16, scope: !1397, atomGroup: 3, atomRank: 3)
!1397 = distinct !DILexicalBlock(scope: !1394, file: !30, line: 645, column: 19)
!1398 = !DILocation(line: 646, column: 16, scope: !1397, atomGroup: 3, atomRank: 2)
!1399 = !DILocation(line: 647, column: 18, scope: !1400, atomGroup: 4, atomRank: 2)
!1400 = distinct !DILexicalBlock(scope: !1397, file: !30, line: 647, column: 13)
!1401 = !DILocation(line: 647, column: 18, scope: !1400, atomGroup: 4, atomRank: 1)
!1402 = !DILocation(line: 648, column: 26, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1400, file: !30, line: 647, column: 24)
!1404 = !DILocation(line: 648, column: 26, scope: !1403, atomGroup: 5, atomRank: 2)
!1405 = !DILocation(line: 648, column: 13, scope: !1403, atomGroup: 5, atomRank: 1)
!1406 = !DILocation(line: 653, column: 1, scope: !1373, atomGroup: 8, atomRank: 1)
!1407 = !DISubprogram(name: "BtlObj_FindBound", scope: !30, file: !30, line: 53, type: !1408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = !DISubroutineType(types: !1409)
!1409 = !{!1410, !155, !4}
!1410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1382, size: 64)
!1411 = distinct !DISubprogram(name: "BtlCharApi_GetCloseRange", scope: !30, file: !30, line: 656, type: !157, scopeLine: 656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1412, keyInstructions: true)
!1412 = !{!1413, !1414}
!1413 = !DILocalVariable(name: "objId", arg: 1, scope: !1411, file: !30, line: 656, type: !4)
!1414 = !DILocalVariable(name: "chr", scope: !1411, file: !30, line: 657, type: !254)
!1415 = !DILocation(line: 0, scope: !1411)
!1416 = !DILocation(line: 657, column: 39, scope: !1411, atomGroup: 1, atomRank: 3)
!1417 = !DILocation(line: 657, column: 39, scope: !1411, atomGroup: 1, atomRank: 2)
!1418 = !DILocation(line: 659, column: 13, scope: !1419, atomGroup: 2, atomRank: 2)
!1419 = distinct !DILexicalBlock(scope: !1411, file: !30, line: 659, column: 9)
!1420 = !DILocation(line: 659, column: 13, scope: !1419, atomGroup: 2, atomRank: 1)
!1421 = !DILocation(line: 662, column: 12, scope: !1411, atomGroup: 4, atomRank: 2)
!1422 = !DILocation(line: 662, column: 5, scope: !1411, atomGroup: 4, atomRank: 1)
!1423 = !DILocation(line: 663, column: 1, scope: !1411, atomGroup: 5, atomRank: 1)
!1424 = !DISubprogram(name: "BtlChar_GetSpacing", scope: !30, file: !30, line: 37, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1425 = !DISubroutineType(types: !1426)
!1426 = !{!17, !371, !4}
!1427 = distinct !DISubprogram(name: "BtlCharApi_ObjExistsF", scope: !30, file: !30, line: 666, type: !157, scopeLine: 666, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1428, keyInstructions: true)
!1428 = !{!1429}
!1429 = !DILocalVariable(name: "objId", arg: 1, scope: !1427, file: !30, line: 666, type: !4)
!1430 = !DILocation(line: 0, scope: !1427)
!1431 = !DILocation(line: 667, column: 9, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !30, line: 667, column: 9)
!1433 = !DILocation(line: 667, column: 27, scope: !1432, atomGroup: 1, atomRank: 2)
!1434 = !DILocation(line: 671, column: 1, scope: !1427, atomGroup: 4, atomRank: 1)
!1435 = distinct !DISubprogram(name: "BtlCharApi_IsClose", scope: !30, file: !30, line: 674, type: !31, scopeLine: 674, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1436, keyInstructions: true)
!1436 = !{!1437, !1438}
!1437 = !DILocalVariable(name: "objId", arg: 1, scope: !1435, file: !30, line: 674, type: !4)
!1438 = !DILocalVariable(name: "chr", scope: !1435, file: !30, line: 675, type: !254)
!1439 = !DILocation(line: 0, scope: !1435)
!1440 = !DILocation(line: 675, column: 39, scope: !1435, atomGroup: 1, atomRank: 3)
!1441 = !DILocation(line: 675, column: 39, scope: !1435, atomGroup: 1, atomRank: 2)
!1442 = !DILocation(line: 677, column: 13, scope: !1443, atomGroup: 2, atomRank: 2)
!1443 = distinct !DILexicalBlock(scope: !1435, file: !30, line: 677, column: 9)
!1444 = !DILocation(line: 677, column: 13, scope: !1443, atomGroup: 2, atomRank: 1)
!1445 = !DILocation(line: 678, column: 16, scope: !1446, atomGroup: 3, atomRank: 2)
!1446 = distinct !DILexicalBlock(scope: !1443, file: !30, line: 677, column: 19)
!1447 = !DILocation(line: 678, column: 9, scope: !1446, atomGroup: 3, atomRank: 1)
!1448 = !DILocation(line: 681, column: 1, scope: !1435, atomGroup: 5, atomRank: 1)
!1449 = !DISubprogram(name: "BtlChar_TestFlag", scope: !30, file: !30, line: 34, type: !1450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1450 = !DISubroutineType(types: !1451)
!1451 = !{!4, !371, !4}
!1452 = distinct !DISubprogram(name: "BtlCharApi_IsSightBlocked", scope: !30, file: !30, line: 684, type: !31, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1453, keyInstructions: true)
!1453 = !{!1454, !1455}
!1454 = !DILocalVariable(name: "objId", arg: 1, scope: !1452, file: !30, line: 684, type: !4)
!1455 = !DILocalVariable(name: "chr", scope: !1452, file: !30, line: 685, type: !254)
!1456 = !DILocation(line: 0, scope: !1452)
!1457 = !DILocation(line: 685, column: 39, scope: !1452, atomGroup: 1, atomRank: 3)
!1458 = !DILocation(line: 685, column: 39, scope: !1452, atomGroup: 1, atomRank: 2)
!1459 = !DILocation(line: 687, column: 13, scope: !1460, atomGroup: 2, atomRank: 2)
!1460 = distinct !DILexicalBlock(scope: !1452, file: !30, line: 687, column: 9)
!1461 = !DILocation(line: 687, column: 13, scope: !1460, atomGroup: 2, atomRank: 1)
!1462 = !DILocation(line: 688, column: 16, scope: !1463, atomGroup: 3, atomRank: 2)
!1463 = distinct !DILexicalBlock(scope: !1460, file: !30, line: 687, column: 19)
!1464 = !DILocation(line: 688, column: 9, scope: !1463, atomGroup: 3, atomRank: 1)
!1465 = !DILocation(line: 691, column: 1, scope: !1452, atomGroup: 5, atomRank: 1)
!1466 = distinct !DISubprogram(name: "BtlCharApi_IsOnGround", scope: !30, file: !30, line: 694, type: !31, scopeLine: 694, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1467, keyInstructions: true)
!1467 = !{!1468, !1469}
!1468 = !DILocalVariable(name: "objId", arg: 1, scope: !1466, file: !30, line: 694, type: !4)
!1469 = !DILocalVariable(name: "chr", scope: !1466, file: !30, line: 695, type: !254)
!1470 = !DILocation(line: 0, scope: !1466)
!1471 = !DILocation(line: 695, column: 39, scope: !1466, atomGroup: 1, atomRank: 3)
!1472 = !DILocation(line: 695, column: 39, scope: !1466, atomGroup: 1, atomRank: 2)
!1473 = !DILocation(line: 697, column: 13, scope: !1474, atomGroup: 2, atomRank: 2)
!1474 = distinct !DILexicalBlock(scope: !1466, file: !30, line: 697, column: 9)
!1475 = !DILocation(line: 697, column: 13, scope: !1474, atomGroup: 2, atomRank: 1)
!1476 = !DILocation(line: 698, column: 16, scope: !1477, atomGroup: 3, atomRank: 2)
!1477 = distinct !DILexicalBlock(scope: !1474, file: !30, line: 697, column: 19)
!1478 = !DILocation(line: 698, column: 9, scope: !1477, atomGroup: 3, atomRank: 1)
!1479 = !DILocation(line: 701, column: 1, scope: !1466, atomGroup: 5, atomRank: 1)
!1480 = distinct !DISubprogram(name: "BtlCharApi_IsInWater", scope: !30, file: !30, line: 704, type: !31, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1481, keyInstructions: true)
!1481 = !{!1482, !1483}
!1482 = !DILocalVariable(name: "objId", arg: 1, scope: !1480, file: !30, line: 704, type: !4)
!1483 = !DILocalVariable(name: "chr", scope: !1480, file: !30, line: 705, type: !254)
!1484 = !DILocation(line: 0, scope: !1480)
!1485 = !DILocation(line: 705, column: 39, scope: !1480, atomGroup: 1, atomRank: 3)
!1486 = !DILocation(line: 705, column: 39, scope: !1480, atomGroup: 1, atomRank: 2)
!1487 = !DILocation(line: 707, column: 13, scope: !1488, atomGroup: 2, atomRank: 2)
!1488 = distinct !DILexicalBlock(scope: !1480, file: !30, line: 707, column: 9)
!1489 = !DILocation(line: 707, column: 13, scope: !1488, atomGroup: 2, atomRank: 1)
!1490 = !DILocation(line: 708, column: 16, scope: !1491, atomGroup: 3, atomRank: 2)
!1491 = distinct !DILexicalBlock(scope: !1488, file: !30, line: 707, column: 19)
!1492 = !DILocation(line: 708, column: 9, scope: !1491, atomGroup: 3, atomRank: 1)
!1493 = !DILocation(line: 711, column: 1, scope: !1480, atomGroup: 5, atomRank: 1)
!1494 = distinct !DISubprogram(name: "BtlCharApi_IsHidden", scope: !30, file: !30, line: 714, type: !31, scopeLine: 714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1495, keyInstructions: true)
!1495 = !{!1496, !1497}
!1496 = !DILocalVariable(name: "objId", arg: 1, scope: !1494, file: !30, line: 714, type: !4)
!1497 = !DILocalVariable(name: "obj", scope: !1494, file: !30, line: 715, type: !36)
!1498 = !DILocation(line: 0, scope: !1494)
!1499 = !DILocation(line: 715, column: 39, scope: !1494, atomGroup: 1, atomRank: 3)
!1500 = !DILocation(line: 715, column: 39, scope: !1494, atomGroup: 1, atomRank: 2)
!1501 = !DILocation(line: 717, column: 13, scope: !1502, atomGroup: 2, atomRank: 2)
!1502 = distinct !DILexicalBlock(scope: !1494, file: !30, line: 717, column: 9)
!1503 = !DILocation(line: 717, column: 13, scope: !1502, atomGroup: 2, atomRank: 1)
!1504 = !DILocation(line: 718, column: 24, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1502, file: !30, line: 717, column: 19)
!1506 = !DILocation(line: 718, column: 26, scope: !1505)
!1507 = !DILocation(line: 718, column: 16, scope: !1505, atomGroup: 3, atomRank: 2)
!1508 = !DILocation(line: 718, column: 9, scope: !1505, atomGroup: 3, atomRank: 1)
!1509 = !DILocation(line: 721, column: 1, scope: !1494, atomGroup: 5, atomRank: 1)
!1510 = distinct !DISubprogram(name: "BtlCharApi_IsFrozen", scope: !30, file: !30, line: 724, type: !31, scopeLine: 724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1511, keyInstructions: true)
!1511 = !{!1512, !1513}
!1512 = !DILocalVariable(name: "objId", arg: 1, scope: !1510, file: !30, line: 724, type: !4)
!1513 = !DILocalVariable(name: "chr", scope: !1510, file: !30, line: 725, type: !254)
!1514 = !DILocation(line: 0, scope: !1510)
!1515 = !DILocation(line: 725, column: 39, scope: !1510, atomGroup: 1, atomRank: 3)
!1516 = !DILocation(line: 725, column: 39, scope: !1510, atomGroup: 1, atomRank: 2)
!1517 = !DILocation(line: 727, column: 13, scope: !1518, atomGroup: 2, atomRank: 2)
!1518 = distinct !DILexicalBlock(scope: !1510, file: !30, line: 727, column: 9)
!1519 = !DILocation(line: 727, column: 13, scope: !1518, atomGroup: 2, atomRank: 1)
!1520 = !DILocation(line: 728, column: 16, scope: !1521, atomGroup: 3, atomRank: 2)
!1521 = distinct !DILexicalBlock(scope: !1518, file: !30, line: 727, column: 19)
!1522 = !DILocation(line: 728, column: 9, scope: !1521, atomGroup: 3, atomRank: 1)
!1523 = !DILocation(line: 731, column: 1, scope: !1510, atomGroup: 5, atomRank: 1)
!1524 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !30, file: !30, line: 35, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1525 = distinct !DISubprogram(name: "BtlCharApi_AnyFrozen", scope: !30, file: !30, line: 734, type: !1526, scopeLine: 734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1528, keyInstructions: true)
!1526 = !DISubroutineType(types: !1527)
!1527 = !{!4}
!1528 = !{!1529}
!1529 = !DILocalVariable(name: "i", scope: !1525, file: !30, line: 735, type: !4)
!1530 = !DILocation(line: 737, column: 9, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1525, file: !30, line: 737, column: 9)
!1532 = !DILocation(line: 737, column: 19, scope: !1531, atomGroup: 1, atomRank: 2)
!1533 = !DILocation(line: 737, column: 19, scope: !1531, atomGroup: 1, atomRank: 1)
!1534 = !DILocation(line: 0, scope: !1525)
!1535 = !DILocation(line: 738, column: 25, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1537, file: !30, line: 738, column: 9)
!1537 = distinct !DILexicalBlock(scope: !1531, file: !30, line: 737, column: 25)
!1538 = !DILocation(line: 738, column: 23, scope: !1536, atomGroup: 186, atomRank: 1)
!1539 = !DILocation(line: 738, column: 9, scope: !1537, atomGroup: 187, atomRank: 1)
!1540 = !DILocation(line: 738, column: 46, scope: !1536, atomGroup: 7, atomRank: 2)
!1541 = !DILocation(line: 738, column: 23, scope: !1536, atomGroup: 3, atomRank: 1)
!1542 = !DILocation(line: 738, column: 9, scope: !1537, atomGroup: 4, atomRank: 1)
!1543 = distinct !{!1543, !1544, !1545}
!1544 = !DILocation(line: 738, column: 9, scope: !1537)
!1545 = !DILocation(line: 742, column: 9, scope: !1537)
!1546 = !DILocation(line: 739, column: 34, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1548, file: !30, line: 739, column: 17)
!1548 = distinct !DILexicalBlock(scope: !1536, file: !30, line: 738, column: 50)
!1549 = !DILocation(line: 739, column: 17, scope: !1547)
!1550 = !DILocation(line: 739, column: 17, scope: !1547, atomGroup: 5, atomRank: 2)
!1551 = !DILocation(line: 739, column: 17, scope: !1547, atomGroup: 5, atomRank: 1)
!1552 = !DILocation(line: 745, column: 1, scope: !1525, atomGroup: 10, atomRank: 1)
!1553 = !DISubprogram(name: "BtlChar_GetCount", scope: !30, file: !30, line: 28, type: !1526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1554 = distinct !DISubprogram(name: "BtlCharApi_TestStageBreakA", scope: !30, file: !30, line: 748, type: !31, scopeLine: 748, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1555, keyInstructions: true)
!1555 = !{!1556, !1557}
!1556 = !DILocalVariable(name: "objId", arg: 1, scope: !1554, file: !30, line: 748, type: !4)
!1557 = !DILocalVariable(name: "chr", scope: !1554, file: !30, line: 749, type: !254)
!1558 = !DILocation(line: 0, scope: !1554)
!1559 = !DILocation(line: 749, column: 39, scope: !1554, atomGroup: 1, atomRank: 3)
!1560 = !DILocation(line: 749, column: 39, scope: !1554, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 751, column: 13, scope: !1562, atomGroup: 2, atomRank: 2)
!1562 = distinct !DILexicalBlock(scope: !1554, file: !30, line: 751, column: 9)
!1563 = !DILocation(line: 751, column: 13, scope: !1562, atomGroup: 2, atomRank: 1)
!1564 = !DILocation(line: 752, column: 14, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1566, file: !30, line: 752, column: 13)
!1566 = distinct !DILexicalBlock(scope: !1562, file: !30, line: 751, column: 19)
!1567 = !DILocation(line: 752, column: 37, scope: !1565)
!1568 = !DILocation(line: 752, column: 37, scope: !1565, atomGroup: 3, atomRank: 2)
!1569 = !DILocation(line: 752, column: 46, scope: !1565, atomGroup: 3, atomRank: 1)
!1570 = !DILocation(line: 752, column: 50, scope: !1565)
!1571 = !DILocation(line: 752, column: 50, scope: !1565, atomGroup: 4, atomRank: 2)
!1572 = !DILocation(line: 752, column: 46, scope: !1565, atomGroup: 4, atomRank: 1)
!1573 = !DILocation(line: 755, column: 16, scope: !1566, atomGroup: 6, atomRank: 2)
!1574 = !DILocation(line: 755, column: 9, scope: !1566, atomGroup: 6, atomRank: 1)
!1575 = !DILocation(line: 758, column: 1, scope: !1554, atomGroup: 8, atomRank: 1)
!1576 = !DISubprogram(name: "BtlParam_GetFlags", scope: !30, file: !30, line: 49, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1577 = distinct !DISubprogram(name: "BtlCharApi_TestStageBreakB", scope: !30, file: !30, line: 761, type: !31, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1578, keyInstructions: true)
!1578 = !{!1579, !1580}
!1579 = !DILocalVariable(name: "objId", arg: 1, scope: !1577, file: !30, line: 761, type: !4)
!1580 = !DILocalVariable(name: "chr", scope: !1577, file: !30, line: 762, type: !254)
!1581 = !DILocation(line: 0, scope: !1577)
!1582 = !DILocation(line: 762, column: 39, scope: !1577, atomGroup: 1, atomRank: 3)
!1583 = !DILocation(line: 762, column: 39, scope: !1577, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 764, column: 13, scope: !1585, atomGroup: 2, atomRank: 2)
!1585 = distinct !DILexicalBlock(scope: !1577, file: !30, line: 764, column: 9)
!1586 = !DILocation(line: 764, column: 13, scope: !1585, atomGroup: 2, atomRank: 1)
!1587 = !DILocation(line: 765, column: 13, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1589, file: !30, line: 765, column: 13)
!1589 = distinct !DILexicalBlock(scope: !1585, file: !30, line: 764, column: 19)
!1590 = !DILocation(line: 765, column: 13, scope: !1588, atomGroup: 3, atomRank: 2)
!1591 = !DILocation(line: 765, column: 13, scope: !1588, atomGroup: 3, atomRank: 1)
!1592 = !DILocation(line: 768, column: 13, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1589, file: !30, line: 768, column: 13)
!1594 = !DILocation(line: 768, column: 13, scope: !1593, atomGroup: 5, atomRank: 2)
!1595 = !DILocation(line: 768, column: 13, scope: !1593, atomGroup: 5, atomRank: 1)
!1596 = !DILocation(line: 771, column: 16, scope: !1589, atomGroup: 7, atomRank: 2)
!1597 = !DILocation(line: 771, column: 9, scope: !1589, atomGroup: 7, atomRank: 1)
!1598 = !DILocation(line: 774, column: 1, scope: !1577, atomGroup: 9, atomRank: 1)
!1599 = distinct !DISubprogram(name: "BtlCharApi_GetChargeRate", scope: !30, file: !30, line: 777, type: !157, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1600, keyInstructions: true)
!1600 = !{!1601, !1602, !1603}
!1601 = !DILocalVariable(name: "objId", arg: 1, scope: !1599, file: !30, line: 777, type: !4)
!1602 = !DILocalVariable(name: "chr", scope: !1599, file: !30, line: 778, type: !254)
!1603 = !DILocalVariable(name: "t", scope: !1599, file: !30, line: 779, type: !17)
!1604 = !DILocation(line: 0, scope: !1599)
!1605 = !DILocation(line: 778, column: 39, scope: !1599, atomGroup: 1, atomRank: 3)
!1606 = !DILocation(line: 778, column: 39, scope: !1599, atomGroup: 1, atomRank: 2)
!1607 = !DILocation(line: 781, column: 13, scope: !1608, atomGroup: 3, atomRank: 2)
!1608 = distinct !DILexicalBlock(scope: !1599, file: !30, line: 781, column: 9)
!1609 = !DILocation(line: 781, column: 13, scope: !1608, atomGroup: 3, atomRank: 1)
!1610 = !DILocation(line: 784, column: 14, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1599, file: !30, line: 784, column: 9)
!1612 = !DILocation(line: 784, column: 21, scope: !1611, atomGroup: 5, atomRank: 2)
!1613 = !DILocation(line: 784, column: 21, scope: !1611, atomGroup: 5, atomRank: 1)
!1614 = !DILocation(line: 787, column: 14, scope: !1615)
!1615 = distinct !DILexicalBlock(scope: !1599, file: !30, line: 787, column: 9)
!1616 = !DILocation(line: 787, column: 26, scope: !1615, atomGroup: 7, atomRank: 2)
!1617 = !DILocation(line: 787, column: 26, scope: !1615, atomGroup: 7, atomRank: 1)
!1618 = !DILocation(line: 790, column: 5, scope: !1599, atomGroup: 9, atomRank: 1)
!1619 = !DILocation(line: 791, column: 1, scope: !1599, atomGroup: 10, atomRank: 1)
!1620 = distinct !DISubprogram(name: "BtlCharApi_GetActionFxKind", scope: !30, file: !30, line: 795, type: !31, scopeLine: 795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1621, keyInstructions: true)
!1621 = !{!1622, !1623}
!1622 = !DILocalVariable(name: "objId", arg: 1, scope: !1620, file: !30, line: 795, type: !4)
!1623 = !DILocalVariable(name: "chr", scope: !1620, file: !30, line: 796, type: !254)
!1624 = !DILocation(line: 0, scope: !1620)
!1625 = !DILocation(line: 796, column: 39, scope: !1620, atomGroup: 1, atomRank: 3)
!1626 = !DILocation(line: 796, column: 39, scope: !1620, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 798, column: 13, scope: !1628, atomGroup: 2, atomRank: 2)
!1628 = distinct !DILexicalBlock(scope: !1620, file: !30, line: 798, column: 9)
!1629 = !DILocation(line: 798, column: 13, scope: !1628, atomGroup: 2, atomRank: 1)
!1630 = !DILocation(line: 799, column: 17, scope: !1631, atomGroup: 3, atomRank: 2)
!1631 = distinct !DILexicalBlock(scope: !1628, file: !30, line: 798, column: 19)
!1632 = !DILocation(line: 799, column: 9, scope: !1631, atomGroup: 3, atomRank: 1)
!1633 = !DILocation(line: 803, column: 13, scope: !1634, atomGroup: 5, atomRank: 1)
!1634 = distinct !DILexicalBlock(scope: !1631, file: !30, line: 799, column: 41)
!1635 = !DILocation(line: 811, column: 13, scope: !1634, atomGroup: 8, atomRank: 1)
!1636 = !DILocation(line: 813, column: 13, scope: !1634, atomGroup: 9, atomRank: 1)
!1637 = !DILocation(line: 817, column: 1, scope: !1620, atomGroup: 11, atomRank: 1)
!1638 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !30, file: !30, line: 42, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1639 = distinct !DISubprogram(name: "BtlCharApi_GetClashBias", scope: !30, file: !30, line: 820, type: !1640, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1640 = !DISubroutineType(types: !1641)
!1641 = !{!17}
!1642 = !DILocation(line: 821, column: 9, scope: !1643)
!1643 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 821, column: 9)
!1644 = !DILocation(line: 821, column: 19, scope: !1643, atomGroup: 1, atomRank: 2)
!1645 = !DILocation(line: 821, column: 19, scope: !1643, atomGroup: 1, atomRank: 1)
!1646 = !DILocation(line: 822, column: 27, scope: !1647)
!1647 = distinct !DILexicalBlock(scope: !1643, file: !30, line: 821, column: 25)
!1648 = !DILocation(line: 822, column: 27, scope: !1647, atomGroup: 2, atomRank: 2)
!1649 = !DILocation(line: 822, column: 9, scope: !1647, atomGroup: 2, atomRank: 1)
!1650 = !DILocation(line: 0, scope: !1639)
!1651 = !DILocation(line: 825, column: 1, scope: !1639, atomGroup: 4, atomRank: 1)
!1652 = distinct !DISubprogram(name: "BtlCharApi_GetBlindRatio", scope: !30, file: !30, line: 828, type: !157, scopeLine: 828, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1653, keyInstructions: true)
!1653 = !{!1654, !1655}
!1654 = !DILocalVariable(name: "objId", arg: 1, scope: !1652, file: !30, line: 828, type: !4)
!1655 = !DILocalVariable(name: "chr", scope: !1652, file: !30, line: 829, type: !254)
!1656 = !DILocation(line: 0, scope: !1652)
!1657 = !DILocation(line: 829, column: 39, scope: !1652, atomGroup: 1, atomRank: 3)
!1658 = !DILocation(line: 829, column: 39, scope: !1652, atomGroup: 1, atomRank: 2)
!1659 = !DILocation(line: 831, column: 13, scope: !1660, atomGroup: 2, atomRank: 2)
!1660 = distinct !DILexicalBlock(scope: !1652, file: !30, line: 831, column: 9)
!1661 = !DILocation(line: 831, column: 13, scope: !1660, atomGroup: 2, atomRank: 1)
!1662 = !DILocation(line: 834, column: 37, scope: !1652)
!1663 = !DILocation(line: 834, column: 27, scope: !1652)
!1664 = !DILocation(line: 834, column: 44, scope: !1652)
!1665 = !DILocation(line: 834, column: 12, scope: !1652, atomGroup: 4, atomRank: 2)
!1666 = !DILocation(line: 834, column: 5, scope: !1652, atomGroup: 4, atomRank: 1)
!1667 = !DILocation(line: 835, column: 1, scope: !1652, atomGroup: 5, atomRank: 1)
!1668 = !DISubprogram(name: "BtlUtil_ClampF", scope: !30, file: !30, line: 70, type: !1669, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1669 = !DISubroutineType(types: !1670)
!1670 = !{!17, !17, !17, !17}
!1671 = distinct !DISubprogram(name: "BtlCharApi_GetRushFinishPhase", scope: !30, file: !30, line: 839, type: !31, scopeLine: 839, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1672, keyInstructions: true)
!1672 = !{!1673, !1674, !1675, !1676, !1678}
!1673 = !DILocalVariable(name: "objId", arg: 1, scope: !1671, file: !30, line: 839, type: !4)
!1674 = !DILocalVariable(name: "level", scope: !1671, file: !30, line: 840, type: !4)
!1675 = !DILocalVariable(name: "chr", scope: !1671, file: !30, line: 841, type: !254)
!1676 = !DILocalVariable(name: "__r2l19", scope: !1677, file: !30, line: 861, type: !4)
!1677 = distinct !DILexicalBlock(scope: !1671, file: !30, line: 861, column: 14)
!1678 = !DILocalVariable(name: "__r2l20", scope: !1677, file: !30, line: 861, type: !254)
!1679 = !DILocation(line: 0, scope: !1671)
!1680 = !DILocation(line: 841, column: 39, scope: !1671, atomGroup: 2, atomRank: 3)
!1681 = !DILocation(line: 841, column: 39, scope: !1671, atomGroup: 2, atomRank: 2)
!1682 = !DILocation(line: 843, column: 13, scope: !1683, atomGroup: 3, atomRank: 2)
!1683 = distinct !DILexicalBlock(scope: !1671, file: !30, line: 843, column: 9)
!1684 = !DILocation(line: 843, column: 13, scope: !1683, atomGroup: 3, atomRank: 1)
!1685 = !DILocalVariable(name: "objId", arg: 1, scope: !1686, file: !30, line: 1122, type: !4)
!1686 = distinct !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !30, file: !30, line: 1122, type: !31, scopeLine: 1122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1687, keyInstructions: true)
!1687 = !{!1685, !1688}
!1688 = !DILocalVariable(name: "chr", scope: !1686, file: !30, line: 1123, type: !254)
!1689 = !DILocation(line: 0, scope: !1686, inlinedAt: !1690)
!1690 = distinct !DILocation(line: 846, column: 10, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1671, file: !30, line: 846, column: 9)
!1692 = !DILocation(line: 1123, column: 39, scope: !1686, inlinedAt: !1690, atomGroup: 1, atomRank: 3)
!1693 = !DILocation(line: 1123, column: 39, scope: !1686, inlinedAt: !1690, atomGroup: 1, atomRank: 2)
!1694 = !DILocation(line: 1125, column: 13, scope: !1695, inlinedAt: !1690, atomGroup: 2, atomRank: 2)
!1695 = distinct !DILexicalBlock(scope: !1686, file: !30, line: 1125, column: 9)
!1696 = !DILocation(line: 1125, column: 13, scope: !1695, inlinedAt: !1690, atomGroup: 2, atomRank: 1)
!1697 = !DILocation(line: 1126, column: 17, scope: !1698, inlinedAt: !1690, atomGroup: 3, atomRank: 2)
!1698 = distinct !DILexicalBlock(scope: !1695, file: !30, line: 1125, column: 19)
!1699 = !DILocation(line: 1126, column: 9, scope: !1698, inlinedAt: !1690, atomGroup: 3, atomRank: 1)
!1700 = !DILocation(line: 849, column: 14, scope: !1701)
!1701 = distinct !DILexicalBlock(scope: !1671, file: !30, line: 849, column: 9)
!1702 = !DILocation(line: 849, column: 29, scope: !1701)
!1703 = !DILocation(line: 849, column: 21, scope: !1701, atomGroup: 7, atomRank: 2)
!1704 = !DILocation(line: 849, column: 21, scope: !1701, atomGroup: 7, atomRank: 1)
!1705 = !DILocation(line: 850, column: 18, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1707, file: !30, line: 850, column: 13)
!1707 = distinct !DILexicalBlock(scope: !1701, file: !30, line: 849, column: 41)
!1708 = !DILocation(line: 850, column: 27, scope: !1706, atomGroup: 8, atomRank: 2)
!1709 = !DILocation(line: 850, column: 27, scope: !1706, atomGroup: 8, atomRank: 1)
!1710 = !DILocation(line: 851, column: 26, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1706, file: !30, line: 850, column: 33)
!1712 = !DILocation(line: 851, column: 35, scope: !1711, atomGroup: 9, atomRank: 2)
!1713 = !DILocation(line: 852, column: 9, scope: !1711)
!1714 = !DILocation(line: 854, column: 18, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1716, file: !30, line: 854, column: 13)
!1716 = distinct !DILexicalBlock(scope: !1701, file: !30, line: 853, column: 12)
!1717 = !DILocation(line: 854, column: 27, scope: !1715, atomGroup: 10, atomRank: 2)
!1718 = !DILocation(line: 854, column: 27, scope: !1715, atomGroup: 10, atomRank: 1)
!1719 = !DILocation(line: 855, column: 26, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1715, file: !30, line: 854, column: 33)
!1721 = !DILocation(line: 855, column: 26, scope: !1720, atomGroup: 11, atomRank: 2)
!1722 = !DILocation(line: 856, column: 9, scope: !1720)
!1723 = !DILocation(line: 858, column: 15, scope: !1724, atomGroup: 12, atomRank: 2)
!1724 = distinct !DILexicalBlock(scope: !1671, file: !30, line: 858, column: 9)
!1725 = !DILocation(line: 858, column: 15, scope: !1724, atomGroup: 12, atomRank: 1)
!1726 = !DILocation(line: 861, column: 39, scope: !1677, atomGroup: 15, atomRank: 2)
!1727 = !DILocation(line: 0, scope: !1677)
!1728 = !DILocation(line: 861, column: 89, scope: !1677, atomGroup: 14, atomRank: 2)
!1729 = !DILocation(line: 861, column: 133, scope: !1671)
!1730 = !DILocation(line: 861, column: 12, scope: !1671, atomGroup: 14, atomRank: 2)
!1731 = !DILocation(line: 861, column: 5, scope: !1671, atomGroup: 14, atomRank: 1)
!1732 = !DILocation(line: 862, column: 1, scope: !1671, atomGroup: 17, atomRank: 1)
!1733 = !DILocation(line: 0, scope: !1686)
!1734 = !DILocation(line: 1123, column: 39, scope: !1686, atomGroup: 1, atomRank: 3)
!1735 = !DILocation(line: 1123, column: 39, scope: !1686, atomGroup: 1, atomRank: 2)
!1736 = !DILocation(line: 1125, column: 13, scope: !1695, atomGroup: 2, atomRank: 2)
!1737 = !DILocation(line: 1125, column: 13, scope: !1695, atomGroup: 2, atomRank: 1)
!1738 = !DILocation(line: 1126, column: 17, scope: !1698, atomGroup: 3, atomRank: 2)
!1739 = !DILocation(line: 1126, column: 9, scope: !1698, atomGroup: 3, atomRank: 1)
!1740 = !DILocation(line: 1138, column: 1, scope: !1686, atomGroup: 7, atomRank: 1)
!1741 = !DISubprogram(name: "BtlAnim_GetId", scope: !30, file: !30, line: 47, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1742 = !DISubprogram(name: "BtlAct_GetMotionLevel", scope: !30, file: !30, line: 46, type: !1450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1743 = distinct !DISubprogram(name: "BtlCharApi_ObjPushYaw", scope: !30, file: !30, line: 865, type: !1744, scopeLine: 865, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1746, keyInstructions: true)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{null, !4, !17, !17, !17}
!1746 = !{!1747, !1748, !1749, !1750, !1751, !1752}
!1747 = !DILocalVariable(name: "objId", arg: 1, scope: !1743, file: !30, line: 865, type: !4)
!1748 = !DILocalVariable(name: "yaw", arg: 2, scope: !1743, file: !30, line: 865, type: !17)
!1749 = !DILocalVariable(name: "len", arg: 3, scope: !1743, file: !30, line: 865, type: !17)
!1750 = !DILocalVariable(name: "arg", arg: 4, scope: !1743, file: !30, line: 865, type: !17)
!1751 = !DILocalVariable(name: "v", scope: !1743, file: !30, line: 866, type: !8)
!1752 = !DILocalVariable(name: "obj", scope: !1743, file: !30, line: 867, type: !36)
!1753 = distinct !DIAssignID()
!1754 = !DILocation(line: 0, scope: !1743)
!1755 = !DILocation(line: 866, column: 5, scope: !1743)
!1756 = !DILocation(line: 867, column: 39, scope: !1743, atomGroup: 1, atomRank: 3)
!1757 = !DILocation(line: 867, column: 39, scope: !1743, atomGroup: 1, atomRank: 2)
!1758 = !DILocation(line: 869, column: 13, scope: !1759, atomGroup: 2, atomRank: 2)
!1759 = distinct !DILexicalBlock(scope: !1743, file: !30, line: 869, column: 9)
!1760 = !DILocation(line: 869, column: 13, scope: !1759, atomGroup: 2, atomRank: 1)
!1761 = !DILocation(line: 870, column: 15, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1759, file: !30, line: 869, column: 19)
!1763 = !DILocation(line: 870, column: 30, scope: !1762, atomGroup: 3, atomRank: 2)
!1764 = !DILocation(line: 870, column: 13, scope: !1762, atomGroup: 3, atomRank: 1)
!1765 = distinct !DIAssignID()
!1766 = !DILocation(line: 871, column: 11, scope: !1762)
!1767 = !DILocation(line: 871, column: 13, scope: !1762, atomGroup: 4, atomRank: 1)
!1768 = distinct !DIAssignID()
!1769 = !DILocation(line: 872, column: 15, scope: !1762)
!1770 = !DILocation(line: 872, column: 30, scope: !1762, atomGroup: 5, atomRank: 2)
!1771 = !DILocation(line: 872, column: 11, scope: !1762)
!1772 = !DILocation(line: 872, column: 13, scope: !1762, atomGroup: 5, atomRank: 1)
!1773 = distinct !DIAssignID()
!1774 = !DILocation(line: 873, column: 11, scope: !1762)
!1775 = !DILocation(line: 873, column: 13, scope: !1762, atomGroup: 6, atomRank: 1)
!1776 = distinct !DIAssignID()
!1777 = !DILocation(line: 874, column: 9, scope: !1762)
!1778 = !DILocation(line: 875, column: 5, scope: !1762)
!1779 = !DILocation(line: 876, column: 1, scope: !1743)
!1780 = !DILocation(line: 876, column: 1, scope: !1743, atomGroup: 7, atomRank: 1)
!1781 = !DISubprogram(name: "Mathf_Sin", scope: !30, file: !30, line: 68, type: !1782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1782 = !DISubroutineType(types: !1783)
!1783 = !{!17, !17}
!1784 = !DISubprogram(name: "Mathf_Cos", scope: !30, file: !30, line: 69, type: !1782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1785 = !DISubprogram(name: "BtlObj_AddPush", scope: !30, file: !30, line: 55, type: !1786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1786 = !DISubroutineType(types: !1787)
!1787 = !{null, !155, !683, !17}
!1788 = distinct !DISubprogram(name: "BtlCharApi_ObjPushDir", scope: !30, file: !30, line: 879, type: !1789, scopeLine: 879, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1791, keyInstructions: true)
!1789 = !DISubroutineType(types: !1790)
!1790 = !{null, !4, !683, !17, !17}
!1791 = !{!1792, !1793, !1794, !1795, !1796, !1797, !1798}
!1792 = !DILocalVariable(name: "objId", arg: 1, scope: !1788, file: !30, line: 879, type: !4)
!1793 = !DILocalVariable(name: "dir", arg: 2, scope: !1788, file: !30, line: 879, type: !683)
!1794 = !DILocalVariable(name: "len", arg: 3, scope: !1788, file: !30, line: 879, type: !17)
!1795 = !DILocalVariable(name: "arg", arg: 4, scope: !1788, file: !30, line: 879, type: !17)
!1796 = !DILocalVariable(name: "v", scope: !1788, file: !30, line: 880, type: !8)
!1797 = !DILocalVariable(name: "obj", scope: !1788, file: !30, line: 881, type: !36)
!1798 = !DILocalVariable(name: "l", scope: !1788, file: !30, line: 882, type: !17)
!1799 = distinct !DIAssignID()
!1800 = !DILocation(line: 0, scope: !1788)
!1801 = !DILocation(line: 880, column: 5, scope: !1788)
!1802 = !DILocation(line: 881, column: 39, scope: !1788, atomGroup: 1, atomRank: 3)
!1803 = !DILocation(line: 881, column: 39, scope: !1788, atomGroup: 1, atomRank: 2)
!1804 = !DILocation(line: 884, column: 13, scope: !1805, atomGroup: 2, atomRank: 2)
!1805 = distinct !DILexicalBlock(scope: !1788, file: !30, line: 884, column: 9)
!1806 = !DILocation(line: 884, column: 13, scope: !1805, atomGroup: 2, atomRank: 1)
!1807 = !DILocation(line: 885, column: 13, scope: !1808, atomGroup: 3, atomRank: 2)
!1808 = distinct !DILexicalBlock(scope: !1805, file: !30, line: 884, column: 19)
!1809 = !DILocation(line: 886, column: 15, scope: !1810, atomGroup: 4, atomRank: 2)
!1810 = distinct !DILexicalBlock(scope: !1808, file: !30, line: 886, column: 13)
!1811 = !DILocation(line: 886, column: 15, scope: !1810, atomGroup: 4, atomRank: 1)
!1812 = !DILocation(line: 889, column: 43, scope: !1808)
!1813 = !DILocation(line: 889, column: 9, scope: !1808)
!1814 = !DILocation(line: 890, column: 9, scope: !1808)
!1815 = !DILocation(line: 891, column: 9, scope: !1808)
!1816 = !DILocation(line: 892, column: 5, scope: !1808)
!1817 = !DILocation(line: 893, column: 1, scope: !1788)
!1818 = !DILocation(line: 893, column: 1, scope: !1788, atomGroup: 6, atomRank: 1)
!1819 = !DISubprogram(name: "Vec3_Length", scope: !30, file: !30, line: 61, type: !1820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1820 = !DISubroutineType(types: !1821)
!1821 = !{!17, !683}
!1822 = !DISubprogram(name: "Vec4_Scale", scope: !30, file: !30, line: 60, type: !1823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1823 = !DISubroutineType(types: !1824)
!1824 = !{null, !683, !683, !17}
!1825 = distinct !DISubprogram(name: "BtlCharApi_GetRadius", scope: !30, file: !30, line: 896, type: !157, scopeLine: 896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1826, keyInstructions: true)
!1826 = !{!1827, !1828, !1829}
!1827 = !DILocalVariable(name: "objId", arg: 1, scope: !1825, file: !30, line: 896, type: !4)
!1828 = !DILocalVariable(name: "obj", scope: !1825, file: !30, line: 897, type: !36)
!1829 = !DILocalVariable(name: "r", scope: !1825, file: !30, line: 898, type: !17)
!1830 = !DILocation(line: 0, scope: !1825)
!1831 = !DILocation(line: 897, column: 39, scope: !1825, atomGroup: 1, atomRank: 3)
!1832 = !DILocation(line: 897, column: 39, scope: !1825, atomGroup: 1, atomRank: 2)
!1833 = !DILocation(line: 900, column: 13, scope: !1834, atomGroup: 3, atomRank: 2)
!1834 = distinct !DILexicalBlock(scope: !1825, file: !30, line: 900, column: 9)
!1835 = !DILocation(line: 900, column: 13, scope: !1834, atomGroup: 3, atomRank: 1)
!1836 = !DILocation(line: 901, column: 18, scope: !1837)
!1837 = distinct !DILexicalBlock(scope: !1838, file: !30, line: 901, column: 13)
!1838 = distinct !DILexicalBlock(scope: !1834, file: !30, line: 900, column: 19)
!1839 = !DILocation(line: 901, column: 24, scope: !1837, atomGroup: 4, atomRank: 2)
!1840 = !DILocation(line: 901, column: 24, scope: !1837, atomGroup: 4, atomRank: 1)
!1841 = !DILocation(line: 902, column: 29, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1837, file: !30, line: 901, column: 30)
!1843 = !DILocation(line: 902, column: 29, scope: !1842, atomGroup: 5, atomRank: 2)
!1844 = !DILocation(line: 905, column: 17, scope: !1845, atomGroup: 6, atomRank: 2)
!1845 = distinct !DILexicalBlock(scope: !1842, file: !30, line: 905, column: 16)
!1846 = !DILocation(line: 905, column: 17, scope: !1845, atomGroup: 6, atomRank: 1)
!1847 = !DILocation(line: 905, column: 66, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1845, file: !30, line: 905, column: 20)
!1849 = !DILocation(line: 905, column: 64, scope: !1848, atomGroup: 7, atomRank: 2)
!1850 = !DILocation(line: 905, column: 87, scope: !1848)
!1851 = !DILocation(line: 908, column: 15, scope: !1852, atomGroup: 8, atomRank: 2)
!1852 = distinct !DILexicalBlock(scope: !1838, file: !30, line: 908, column: 13)
!1853 = !DILocation(line: 908, column: 15, scope: !1852, atomGroup: 8, atomRank: 1)
!1854 = !DILocation(line: 909, column: 22, scope: !1855)
!1855 = distinct !DILexicalBlock(scope: !1852, file: !30, line: 908, column: 26)
!1856 = !DILocation(line: 909, column: 29, scope: !1855, atomGroup: 9, atomRank: 2)
!1857 = !DILocation(line: 910, column: 9, scope: !1855)
!1858 = !DILocation(line: 914, column: 1, scope: !1825, atomGroup: 12, atomRank: 1)
!1859 = !DISubprogram(name: "Port_GiantScale", scope: !30, file: !30, line: 905, type: !1860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1860 = !DISubroutineType(types: !1861)
!1861 = !{!13, !1862}
!1862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1863, size: 64)
!1863 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1864 = distinct !DISubprogram(name: "BtlCharApi_GetBodyPos", scope: !30, file: !30, line: 917, type: !681, scopeLine: 917, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1865, keyInstructions: true)
!1865 = !{!1866, !1867, !1868}
!1866 = !DILocalVariable(name: "objId", arg: 1, scope: !1864, file: !30, line: 917, type: !4)
!1867 = !DILocalVariable(name: "out", arg: 2, scope: !1864, file: !30, line: 917, type: !683)
!1868 = !DILocalVariable(name: "obj", scope: !1864, file: !30, line: 918, type: !36)
!1869 = !DILocation(line: 0, scope: !1864)
!1870 = !DILocation(line: 918, column: 39, scope: !1864, atomGroup: 1, atomRank: 3)
!1871 = !DILocation(line: 918, column: 39, scope: !1864, atomGroup: 1, atomRank: 2)
!1872 = !DILocation(line: 920, column: 13, scope: !1873, atomGroup: 2, atomRank: 2)
!1873 = distinct !DILexicalBlock(scope: !1864, file: !30, line: 920, column: 9)
!1874 = !DILocation(line: 920, column: 13, scope: !1873, atomGroup: 2, atomRank: 1)
!1875 = !DILocation(line: 921, column: 29, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1873, file: !30, line: 920, column: 19)
!1877 = !DILocation(line: 921, column: 24, scope: !1876)
!1878 = !DILocation(line: 921, column: 9, scope: !1876)
!1879 = !DILocation(line: 922, column: 5, scope: !1876)
!1880 = !DILocation(line: 923, column: 1, scope: !1864, atomGroup: 3, atomRank: 1)
!1881 = distinct !DISubprogram(name: "BtlCharApi_CalcAimDir", scope: !30, file: !30, line: 929, type: !1882, scopeLine: 929, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1884, keyInstructions: true)
!1882 = !DISubroutineType(types: !1883)
!1883 = !{null, !4, !4, !683, !683, !17, !17}
!1884 = !{!1885, !1886, !1887, !1888, !1889, !1890, !1891, !1892, !1893, !1894, !1896, !1897, !1898, !1899, !1904, !1905, !1910, !1911, !1913, !1914, !1919, !1920, !1922}
!1885 = !DILocalVariable(name: "objId", arg: 1, scope: !1881, file: !30, line: 929, type: !4)
!1886 = !DILocalVariable(name: "node", arg: 2, scope: !1881, file: !30, line: 929, type: !4)
!1887 = !DILocalVariable(name: "from", arg: 3, scope: !1881, file: !30, line: 929, type: !683)
!1888 = !DILocalVariable(name: "out", arg: 4, scope: !1881, file: !30, line: 929, type: !683)
!1889 = !DILocalVariable(name: "minPitch", arg: 5, scope: !1881, file: !30, line: 929, type: !17)
!1890 = !DILocalVariable(name: "maxPitch", arg: 6, scope: !1881, file: !30, line: 929, type: !17)
!1891 = !DILocalVariable(name: "pos", scope: !1881, file: !30, line: 930, type: !8)
!1892 = !DILocalVariable(name: "delta", scope: !1881, file: !30, line: 931, type: !8)
!1893 = !DILocalVariable(name: "chr", scope: !1881, file: !30, line: 932, type: !254)
!1894 = !DILocalVariable(name: "pose", scope: !1881, file: !30, line: 933, type: !1895)
!1895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!1896 = !DILocalVariable(name: "len", scope: !1881, file: !30, line: 934, type: !17)
!1897 = !DILocalVariable(name: "lo", scope: !1881, file: !30, line: 935, type: !17)
!1898 = !DILocalVariable(name: "hi", scope: !1881, file: !30, line: 936, type: !17)
!1899 = !DILocalVariable(name: "__r2l21", scope: !1900, file: !30, line: 946, type: !4)
!1900 = distinct !DILexicalBlock(scope: !1901, file: !30, line: 946, column: 14)
!1901 = distinct !DILexicalBlock(scope: !1902, file: !30, line: 946, column: 13)
!1902 = distinct !DILexicalBlock(scope: !1903, file: !30, line: 945, column: 42)
!1903 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 945, column: 9)
!1904 = !DILocalVariable(name: "__r2l22", scope: !1900, file: !30, line: 946, type: !254)
!1905 = !DILocalVariable(name: "xz", scope: !1906, file: !30, line: 970, type: !17)
!1906 = distinct !DILexicalBlock(scope: !1907, file: !30, line: 969, column: 54)
!1907 = distinct !DILexicalBlock(scope: !1908, file: !30, line: 969, column: 13)
!1908 = distinct !DILexicalBlock(scope: !1909, file: !30, line: 968, column: 22)
!1909 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 968, column: 9)
!1910 = !DILocalVariable(name: "k", scope: !1906, file: !30, line: 971, type: !17)
!1911 = !DILocalVariable(name: "xz", scope: !1912, file: !30, line: 977, type: !17)
!1912 = distinct !DILexicalBlock(scope: !1907, file: !30, line: 976, column: 16)
!1913 = !DILocalVariable(name: "s", scope: !1912, file: !30, line: 978, type: !17)
!1914 = !DILocalVariable(name: "xz", scope: !1915, file: !30, line: 987, type: !17)
!1915 = distinct !DILexicalBlock(scope: !1916, file: !30, line: 986, column: 54)
!1916 = distinct !DILexicalBlock(scope: !1917, file: !30, line: 986, column: 13)
!1917 = distinct !DILexicalBlock(scope: !1918, file: !30, line: 985, column: 22)
!1918 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 985, column: 9)
!1919 = !DILocalVariable(name: "k", scope: !1915, file: !30, line: 988, type: !17)
!1920 = !DILocalVariable(name: "xz", scope: !1921, file: !30, line: 994, type: !17)
!1921 = distinct !DILexicalBlock(scope: !1916, file: !30, line: 993, column: 16)
!1922 = !DILocalVariable(name: "s", scope: !1921, file: !30, line: 995, type: !17)
!1923 = distinct !DIAssignID()
!1924 = !DILocation(line: 0, scope: !1881)
!1925 = distinct !DIAssignID()
!1926 = !DILocation(line: 930, column: 5, scope: !1881)
!1927 = !DILocation(line: 931, column: 5, scope: !1881)
!1928 = !DILocation(line: 932, column: 39, scope: !1881, atomGroup: 1, atomRank: 3)
!1929 = !DILocation(line: 932, column: 39, scope: !1881, atomGroup: 1, atomRank: 2)
!1930 = !DILocation(line: 938, column: 13, scope: !1931, atomGroup: 2, atomRank: 2)
!1931 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 938, column: 9)
!1932 = !DILocation(line: 938, column: 13, scope: !1931, atomGroup: 2, atomRank: 1)
!1933 = !DILocation(line: 939, column: 9, scope: !1934)
!1934 = distinct !DILexicalBlock(scope: !1931, file: !30, line: 938, column: 19)
!1935 = !DILocation(line: 940, column: 9, scope: !1934, atomGroup: 3, atomRank: 1)
!1936 = !DILocation(line: 942, column: 12, scope: !1881, atomGroup: 4, atomRank: 3)
!1937 = !DILocation(line: 942, column: 12, scope: !1881, atomGroup: 4, atomRank: 2)
!1938 = !DILocation(line: 943, column: 5, scope: !1881)
!1939 = !DILocation(line: 944, column: 5, scope: !1881)
!1940 = !DILocalVariable(name: "objId", arg: 1, scope: !1941, file: !30, line: 1089, type: !4)
!1941 = distinct !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !30, file: !30, line: 1089, type: !31, scopeLine: 1089, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1942, keyInstructions: true)
!1942 = !{!1940, !1943}
!1943 = !DILocalVariable(name: "chr", scope: !1941, file: !30, line: 1090, type: !254)
!1944 = !DILocation(line: 0, scope: !1941, inlinedAt: !1945)
!1945 = distinct !DILocation(line: 945, column: 9, scope: !1903)
!1946 = !DILocation(line: 1090, column: 39, scope: !1941, inlinedAt: !1945, atomGroup: 1, atomRank: 3)
!1947 = !DILocation(line: 1090, column: 39, scope: !1941, inlinedAt: !1945, atomGroup: 1, atomRank: 2)
!1948 = !DILocation(line: 1092, column: 13, scope: !1949, inlinedAt: !1945, atomGroup: 2, atomRank: 2)
!1949 = distinct !DILexicalBlock(scope: !1941, file: !30, line: 1092, column: 9)
!1950 = !DILocation(line: 1092, column: 13, scope: !1949, inlinedAt: !1945, atomGroup: 2, atomRank: 1)
!1951 = !DILocation(line: 1093, column: 37, scope: !1952, inlinedAt: !1945)
!1952 = distinct !DILexicalBlock(scope: !1949, file: !30, line: 1092, column: 19)
!1953 = !DILocation(line: 1093, column: 16, scope: !1952, inlinedAt: !1945, atomGroup: 3, atomRank: 2)
!1954 = !DILocation(line: 945, column: 9, scope: !1903, atomGroup: 5, atomRank: 2)
!1955 = !DILocation(line: 945, column: 9, scope: !1903, atomGroup: 5, atomRank: 1)
!1956 = !DILocation(line: 946, column: 39, scope: !1900, atomGroup: 6, atomRank: 2)
!1957 = !DILocation(line: 0, scope: !1900)
!1958 = !DILocation(line: 946, column: 98, scope: !1900)
!1959 = !DILocation(line: 946, column: 138, scope: !1901)
!1960 = !DILocation(line: 946, column: 138, scope: !1901, atomGroup: 8, atomRank: 2)
!1961 = !DILocation(line: 946, column: 138, scope: !1901, atomGroup: 8, atomRank: 1)
!1962 = !DILocation(line: 947, column: 19, scope: !1963, atomGroup: 9, atomRank: 2)
!1963 = distinct !DILexicalBlock(scope: !1901, file: !30, line: 946, column: 149)
!1964 = !DILocation(line: 948, column: 38, scope: !1963)
!1965 = !DILocation(line: 948, column: 22, scope: !1963)
!1966 = !DILocation(line: 948, column: 43, scope: !1963, atomGroup: 10, atomRank: 2)
!1967 = !DILocation(line: 948, column: 20, scope: !1963, atomGroup: 10, atomRank: 1)
!1968 = !DILocation(line: 949, column: 38, scope: !1963)
!1969 = !DILocation(line: 949, column: 22, scope: !1963)
!1970 = !DILocation(line: 949, column: 43, scope: !1963, atomGroup: 11, atomRank: 2)
!1971 = !DILocation(line: 949, column: 18, scope: !1963)
!1972 = !DILocation(line: 949, column: 20, scope: !1963, atomGroup: 11, atomRank: 1)
!1973 = !DILocation(line: 950, column: 9, scope: !1963)
!1974 = !DILocation(line: 952, column: 11, scope: !1881, atomGroup: 12, atomRank: 2)
!1975 = !DILocation(line: 953, column: 13, scope: !1976, atomGroup: 13, atomRank: 2)
!1976 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 953, column: 9)
!1977 = !DILocation(line: 953, column: 13, scope: !1976, atomGroup: 13, atomRank: 1)
!1978 = !DILocation(line: 954, column: 38, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1976, file: !30, line: 953, column: 30)
!1980 = !DILocation(line: 954, column: 18, scope: !1979, atomGroup: 14, atomRank: 2)
!1981 = !DILocation(line: 954, column: 16, scope: !1979, atomGroup: 14, atomRank: 1)
!1982 = !DILocation(line: 955, column: 14, scope: !1979)
!1983 = !DILocation(line: 955, column: 16, scope: !1979, atomGroup: 15, atomRank: 1)
!1984 = !DILocation(line: 956, column: 38, scope: !1979)
!1985 = !DILocation(line: 956, column: 18, scope: !1979, atomGroup: 16, atomRank: 2)
!1986 = !DILocation(line: 956, column: 14, scope: !1979)
!1987 = !DILocation(line: 956, column: 16, scope: !1979, atomGroup: 16, atomRank: 1)
!1988 = !DILocation(line: 957, column: 14, scope: !1979)
!1989 = !DILocation(line: 957, column: 16, scope: !1979, atomGroup: 17, atomRank: 1)
!1990 = !DILocation(line: 958, column: 9, scope: !1979, atomGroup: 18, atomRank: 1)
!1991 = !DILocation(line: 960, column: 40, scope: !1881)
!1992 = !DILocation(line: 960, column: 5, scope: !1881)
!1993 = !DILocation(line: 961, column: 5, scope: !1881)
!1994 = !DILocation(line: 962, column: 14, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1881, file: !30, line: 962, column: 9)
!1996 = !DILocation(line: 962, column: 24, scope: !1995)
!1997 = !DILocation(line: 962, column: 16, scope: !1995)
!1998 = !DILocation(line: 962, column: 33, scope: !1995)
!1999 = !DILocation(line: 962, column: 43, scope: !1995)
!2000 = !DILocation(line: 962, column: 35, scope: !1995)
!2001 = !DILocation(line: 962, column: 26, scope: !1995)
!2002 = !DILocation(line: 962, column: 45, scope: !1995, atomGroup: 19, atomRank: 2)
!2003 = !DILocation(line: 962, column: 45, scope: !1995, atomGroup: 19, atomRank: 1)
!2004 = !DILocation(line: 963, column: 18, scope: !2005, atomGroup: 20, atomRank: 2)
!2005 = distinct !DILexicalBlock(scope: !1995, file: !30, line: 962, column: 55)
!2006 = !DILocation(line: 963, column: 16, scope: !2005, atomGroup: 20, atomRank: 1)
!2007 = !DILocation(line: 964, column: 18, scope: !2005, atomGroup: 21, atomRank: 2)
!2008 = !DILocation(line: 964, column: 16, scope: !2005, atomGroup: 21, atomRank: 1)
!2009 = !DILocation(line: 965, column: 5, scope: !2005)
!2010 = !DILocation(line: 966, column: 10, scope: !1881, atomGroup: 22, atomRank: 2)
!2011 = !DILocation(line: 967, column: 10, scope: !1881, atomGroup: 23, atomRank: 2)
!2012 = !DILocation(line: 968, column: 14, scope: !1909)
!2013 = !DILocation(line: 968, column: 16, scope: !1909, atomGroup: 24, atomRank: 2)
!2014 = !DILocation(line: 968, column: 16, scope: !1909, atomGroup: 24, atomRank: 1)
!2015 = !DILocation(line: 969, column: 13, scope: !1907)
!2016 = !DILocation(line: 969, column: 37, scope: !1907, atomGroup: 25, atomRank: 2)
!2017 = !DILocation(line: 0, scope: !1907)
!2018 = !DILocation(line: 969, column: 37, scope: !1907, atomGroup: 25, atomRank: 1)
!2019 = !DILocation(line: 0, scope: !1906)
!2020 = !DILocation(line: 971, column: 58, scope: !1906)
!2021 = !DILocation(line: 971, column: 60, scope: !1906)
!2022 = !DILocation(line: 971, column: 51, scope: !1906)
!2023 = !DILocation(line: 971, column: 26, scope: !1906)
!2024 = !DILocation(line: 971, column: 24, scope: !1906, atomGroup: 27, atomRank: 2)
!2025 = !DILocation(line: 973, column: 20, scope: !1906, atomGroup: 28, atomRank: 1)
!2026 = !DILocation(line: 974, column: 20, scope: !1906)
!2027 = !DILocation(line: 974, column: 20, scope: !1906, atomGroup: 29, atomRank: 2)
!2028 = !DILocation(line: 974, column: 20, scope: !1906, atomGroup: 29, atomRank: 1)
!2029 = !DILocation(line: 975, column: 20, scope: !1906)
!2030 = !DILocation(line: 975, column: 20, scope: !1906, atomGroup: 30, atomRank: 2)
!2031 = !DILocation(line: 975, column: 20, scope: !1906, atomGroup: 30, atomRank: 1)
!2032 = !DILocation(line: 976, column: 9, scope: !1906)
!2033 = !DILocation(line: 0, scope: !1912)
!2034 = !DILocation(line: 978, column: 41, scope: !1912)
!2035 = !DILocation(line: 978, column: 21, scope: !1912, atomGroup: 32, atomRank: 2)
!2036 = !DILocation(line: 980, column: 20, scope: !1912, atomGroup: 33, atomRank: 1)
!2037 = !DILocation(line: 981, column: 25, scope: !1912, atomGroup: 34, atomRank: 2)
!2038 = !DILocation(line: 981, column: 20, scope: !1912, atomGroup: 34, atomRank: 1)
!2039 = !DILocation(line: 982, column: 47, scope: !1912)
!2040 = !DILocation(line: 982, column: 27, scope: !1912)
!2041 = !DILocation(line: 982, column: 25, scope: !1912, atomGroup: 35, atomRank: 2)
!2042 = !DILocation(line: 982, column: 20, scope: !1912, atomGroup: 35, atomRank: 1)
!2043 = !DILocation(line: 985, column: 19, scope: !1918)
!2044 = !DILocation(line: 985, column: 12, scope: !1918, atomGroup: 36, atomRank: 2)
!2045 = !DILocation(line: 985, column: 12, scope: !1918, atomGroup: 36, atomRank: 1)
!2046 = !DILocation(line: 986, column: 13, scope: !1916)
!2047 = !DILocation(line: 986, column: 37, scope: !1916, atomGroup: 37, atomRank: 2)
!2048 = !DILocation(line: 0, scope: !1916)
!2049 = !DILocation(line: 986, column: 37, scope: !1916, atomGroup: 37, atomRank: 1)
!2050 = !DILocation(line: 0, scope: !1915)
!2051 = !DILocation(line: 988, column: 58, scope: !1915)
!2052 = !DILocation(line: 988, column: 60, scope: !1915)
!2053 = !DILocation(line: 988, column: 51, scope: !1915)
!2054 = !DILocation(line: 988, column: 26, scope: !1915)
!2055 = !DILocation(line: 988, column: 24, scope: !1915, atomGroup: 39, atomRank: 2)
!2056 = !DILocation(line: 990, column: 20, scope: !1915, atomGroup: 40, atomRank: 1)
!2057 = !DILocation(line: 991, column: 20, scope: !1915)
!2058 = !DILocation(line: 991, column: 20, scope: !1915, atomGroup: 41, atomRank: 2)
!2059 = !DILocation(line: 991, column: 20, scope: !1915, atomGroup: 41, atomRank: 1)
!2060 = !DILocation(line: 992, column: 20, scope: !1915)
!2061 = !DILocation(line: 992, column: 20, scope: !1915, atomGroup: 42, atomRank: 2)
!2062 = !DILocation(line: 993, column: 9, scope: !1915)
!2063 = !DILocation(line: 0, scope: !1921)
!2064 = !DILocation(line: 995, column: 41, scope: !1921)
!2065 = !DILocation(line: 995, column: 21, scope: !1921, atomGroup: 44, atomRank: 2)
!2066 = !DILocation(line: 997, column: 20, scope: !1921, atomGroup: 45, atomRank: 1)
!2067 = !DILocation(line: 998, column: 25, scope: !1921, atomGroup: 46, atomRank: 2)
!2068 = !DILocation(line: 998, column: 20, scope: !1921, atomGroup: 46, atomRank: 1)
!2069 = !DILocation(line: 999, column: 47, scope: !1921)
!2070 = !DILocation(line: 999, column: 27, scope: !1921)
!2071 = !DILocation(line: 999, column: 25, scope: !1921, atomGroup: 47, atomRank: 2)
!2072 = !DILocation(line: 1002, column: 10, scope: !1881)
!2073 = !DILocation(line: 1002, column: 12, scope: !1881, atomGroup: 48, atomRank: 1)
!2074 = !DILocation(line: 1003, column: 1, scope: !1881)
!2075 = !DILocation(line: 1003, column: 1, scope: !1881, atomGroup: 49, atomRank: 1)
!2076 = !DISubprogram(name: "BtlOpp_GetNodePos", scope: !30, file: !30, line: 40, type: !2077, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2077 = !DISubroutineType(types: !2078)
!2078 = !{null, !371, !4, !683}
!2079 = !DISubprogram(name: "Vec4_Sub", scope: !30, file: !30, line: 59, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2080 = !DILocation(line: 0, scope: !1941)
!2081 = !DILocation(line: 1090, column: 39, scope: !1941, atomGroup: 1, atomRank: 3)
!2082 = !DILocation(line: 1090, column: 39, scope: !1941, atomGroup: 1, atomRank: 2)
!2083 = !DILocation(line: 1092, column: 13, scope: !1949, atomGroup: 2, atomRank: 2)
!2084 = !DILocation(line: 1092, column: 13, scope: !1949, atomGroup: 2, atomRank: 1)
!2085 = !DILocation(line: 1093, column: 37, scope: !1952)
!2086 = !DILocation(line: 1093, column: 16, scope: !1952, atomGroup: 3, atomRank: 2)
!2087 = !DILocation(line: 1093, column: 9, scope: !1952, atomGroup: 3, atomRank: 1)
!2088 = !DILocation(line: 1096, column: 1, scope: !1941, atomGroup: 5, atomRank: 1)
!2089 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !30, file: !30, line: 45, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2090 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !30, file: !30, line: 51, type: !1450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2091 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !30, file: !30, line: 71, type: !1820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2092 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !30, file: !30, line: 41, type: !2093, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2093 = !DISubroutineType(types: !2094)
!2094 = !{null, !371, !683}
!2095 = !DISubprogram(name: "Port_sqrtf", scope: !30, file: !30, line: 26, type: !2096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2096 = !DISubroutineType(types: !2097)
!2097 = !{!13, !17}
!2098 = distinct !DISubprogram(name: "BtlCharApi_CalcAimDir45", scope: !30, file: !30, line: 1006, type: !2099, scopeLine: 1006, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2101, keyInstructions: true)
!2099 = !DISubroutineType(types: !2100)
!2100 = !{null, !4, !683, !683}
!2101 = !{!2102, !2103, !2104}
!2102 = !DILocalVariable(name: "objId", arg: 1, scope: !2098, file: !30, line: 1006, type: !4)
!2103 = !DILocalVariable(name: "from", arg: 2, scope: !2098, file: !30, line: 1006, type: !683)
!2104 = !DILocalVariable(name: "out", arg: 3, scope: !2098, file: !30, line: 1006, type: !683)
!2105 = !DILocation(line: 0, scope: !2098)
!2106 = !DILocation(line: 1007, column: 5, scope: !2098)
!2107 = !DILocation(line: 1008, column: 1, scope: !2098, atomGroup: 1, atomRank: 1)
!2108 = distinct !DISubprogram(name: "BtlCharApi_GetDeflectDir", scope: !30, file: !30, line: 1013, type: !681, scopeLine: 1013, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2109, keyInstructions: true)
!2109 = !{!2110, !2111, !2112, !2113, !2114, !2115, !2116, !2117, !2120, !2121, !2122, !2123, !2125, !2126, !2127, !2128, !2130, !2131, !2132, !2133, !2135, !2136, !2137, !2138, !2140, !2141, !2142, !2143, !2145, !2146, !2147, !2148, !2150, !2151, !2152, !2153, !2155, !2156, !2157, !2158, !2160, !2161, !2162, !2163, !2165, !2166, !2167}
!2110 = !DILocalVariable(name: "objId", arg: 1, scope: !2108, file: !30, line: 1013, type: !4)
!2111 = !DILocalVariable(name: "out", arg: 2, scope: !2108, file: !30, line: 1013, type: !683)
!2112 = !DILocalVariable(name: "v", scope: !2108, file: !30, line: 1014, type: !8)
!2113 = !DILocalVariable(name: "side", scope: !2108, file: !30, line: 1015, type: !8)
!2114 = !DILocalVariable(name: "fwd", scope: !2108, file: !30, line: 1016, type: !8)
!2115 = !DILocalVariable(name: "chr", scope: !2108, file: !30, line: 1017, type: !254)
!2116 = !DILocalVariable(name: "c", scope: !2108, file: !30, line: 1018, type: !17)
!2117 = !DILocalVariable(name: "__r2l23", scope: !2118, file: !30, line: 1036, type: !13)
!2118 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1036, column: 10)
!2119 = distinct !DILexicalBlock(scope: !2108, file: !30, line: 1034, column: 33)
!2120 = !DILocalVariable(name: "__r2l24", scope: !2118, file: !30, line: 1036, type: !683)
!2121 = !DILocalVariable(name: "__r2l25", scope: !2118, file: !30, line: 1036, type: !683)
!2122 = !DILocalVariable(name: "__r2l26", scope: !2118, file: !30, line: 1036, type: !683)
!2123 = !DILocalVariable(name: "__r2l27", scope: !2124, file: !30, line: 1037, type: !13)
!2124 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1037, column: 10)
!2125 = !DILocalVariable(name: "__r2l28", scope: !2124, file: !30, line: 1037, type: !683)
!2126 = !DILocalVariable(name: "__r2l29", scope: !2124, file: !30, line: 1037, type: !683)
!2127 = !DILocalVariable(name: "__r2l30", scope: !2124, file: !30, line: 1037, type: !683)
!2128 = !DILocalVariable(name: "__r2l31", scope: !2129, file: !30, line: 1040, type: !13)
!2129 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1040, column: 10)
!2130 = !DILocalVariable(name: "__r2l32", scope: !2129, file: !30, line: 1040, type: !683)
!2131 = !DILocalVariable(name: "__r2l33", scope: !2129, file: !30, line: 1040, type: !683)
!2132 = !DILocalVariable(name: "__r2l34", scope: !2129, file: !30, line: 1040, type: !683)
!2133 = !DILocalVariable(name: "__r2l35", scope: !2134, file: !30, line: 1041, type: !13)
!2134 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1041, column: 10)
!2135 = !DILocalVariable(name: "__r2l36", scope: !2134, file: !30, line: 1041, type: !683)
!2136 = !DILocalVariable(name: "__r2l37", scope: !2134, file: !30, line: 1041, type: !683)
!2137 = !DILocalVariable(name: "__r2l38", scope: !2134, file: !30, line: 1041, type: !683)
!2138 = !DILocalVariable(name: "__r2l39", scope: !2139, file: !30, line: 1045, type: !13)
!2139 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1045, column: 10)
!2140 = !DILocalVariable(name: "__r2l40", scope: !2139, file: !30, line: 1045, type: !683)
!2141 = !DILocalVariable(name: "__r2l41", scope: !2139, file: !30, line: 1045, type: !683)
!2142 = !DILocalVariable(name: "__r2l42", scope: !2139, file: !30, line: 1045, type: !683)
!2143 = !DILocalVariable(name: "__r2l43", scope: !2144, file: !30, line: 1046, type: !13)
!2144 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1046, column: 10)
!2145 = !DILocalVariable(name: "__r2l44", scope: !2144, file: !30, line: 1046, type: !683)
!2146 = !DILocalVariable(name: "__r2l45", scope: !2144, file: !30, line: 1046, type: !683)
!2147 = !DILocalVariable(name: "__r2l46", scope: !2144, file: !30, line: 1046, type: !683)
!2148 = !DILocalVariable(name: "__r2l47", scope: !2149, file: !30, line: 1049, type: !13)
!2149 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1049, column: 10)
!2150 = !DILocalVariable(name: "__r2l48", scope: !2149, file: !30, line: 1049, type: !683)
!2151 = !DILocalVariable(name: "__r2l49", scope: !2149, file: !30, line: 1049, type: !683)
!2152 = !DILocalVariable(name: "__r2l50", scope: !2149, file: !30, line: 1049, type: !683)
!2153 = !DILocalVariable(name: "__r2l51", scope: !2154, file: !30, line: 1050, type: !13)
!2154 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1050, column: 10)
!2155 = !DILocalVariable(name: "__r2l52", scope: !2154, file: !30, line: 1050, type: !683)
!2156 = !DILocalVariable(name: "__r2l53", scope: !2154, file: !30, line: 1050, type: !683)
!2157 = !DILocalVariable(name: "__r2l54", scope: !2154, file: !30, line: 1050, type: !683)
!2158 = !DILocalVariable(name: "__r2l55", scope: !2159, file: !30, line: 1061, type: !13)
!2159 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1061, column: 10)
!2160 = !DILocalVariable(name: "__r2l56", scope: !2159, file: !30, line: 1061, type: !683)
!2161 = !DILocalVariable(name: "__r2l57", scope: !2159, file: !30, line: 1061, type: !683)
!2162 = !DILocalVariable(name: "__r2l58", scope: !2159, file: !30, line: 1061, type: !683)
!2163 = !DILocalVariable(name: "__r2l59", scope: !2164, file: !30, line: 1062, type: !13)
!2164 = distinct !DILexicalBlock(scope: !2119, file: !30, line: 1062, column: 10)
!2165 = !DILocalVariable(name: "__r2l60", scope: !2164, file: !30, line: 1062, type: !683)
!2166 = !DILocalVariable(name: "__r2l61", scope: !2164, file: !30, line: 1062, type: !683)
!2167 = !DILocalVariable(name: "__r2l62", scope: !2164, file: !30, line: 1062, type: !683)
!2168 = distinct !DIAssignID()
!2169 = !DILocation(line: 0, scope: !2108)
!2170 = distinct !DIAssignID()
!2171 = distinct !DIAssignID()
!2172 = !DILocation(line: 1014, column: 5, scope: !2108)
!2173 = !DILocation(line: 1015, column: 5, scope: !2108)
!2174 = !DILocation(line: 1016, column: 5, scope: !2108)
!2175 = !DILocation(line: 1017, column: 39, scope: !2108, atomGroup: 1, atomRank: 3)
!2176 = !DILocation(line: 1017, column: 39, scope: !2108, atomGroup: 1, atomRank: 2)
!2177 = !DILocation(line: 1020, column: 13, scope: !2178, atomGroup: 2, atomRank: 2)
!2178 = distinct !DILexicalBlock(scope: !2108, file: !30, line: 1020, column: 9)
!2179 = !DILocation(line: 1020, column: 13, scope: !2178, atomGroup: 2, atomRank: 1)
!2180 = !DILocation(line: 1021, column: 9, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !2178, file: !30, line: 1020, column: 19)
!2182 = !DILocation(line: 1022, column: 9, scope: !2181, atomGroup: 3, atomRank: 1)
!2183 = !DILocation(line: 1024, column: 23, scope: !2108)
!2184 = !DILocation(line: 1024, column: 48, scope: !2108)
!2185 = !DILocation(line: 1024, column: 13, scope: !2108, atomGroup: 4, atomRank: 2)
!2186 = !DILocation(line: 1024, column: 11, scope: !2108, atomGroup: 4, atomRank: 1)
!2187 = distinct !DIAssignID()
!2188 = !DILocation(line: 1025, column: 9, scope: !2108)
!2189 = !DILocation(line: 1025, column: 11, scope: !2108, atomGroup: 5, atomRank: 1)
!2190 = distinct !DIAssignID()
!2191 = !DILocation(line: 1026, column: 19, scope: !2108)
!2192 = !DILocation(line: 1026, column: 44, scope: !2108)
!2193 = !DILocation(line: 1026, column: 9, scope: !2108, atomGroup: 6, atomRank: 2)
!2194 = !DILocation(line: 1027, column: 9, scope: !2108)
!2195 = !DILocation(line: 1027, column: 11, scope: !2108, atomGroup: 7, atomRank: 1)
!2196 = distinct !DIAssignID()
!2197 = !DILocation(line: 1028, column: 9, scope: !2108)
!2198 = !DILocation(line: 1028, column: 11, scope: !2108, atomGroup: 8, atomRank: 1)
!2199 = distinct !DIAssignID()
!2200 = !DILocation(line: 1029, column: 12, scope: !2108, atomGroup: 9, atomRank: 1)
!2201 = distinct !DIAssignID()
!2202 = !DILocation(line: 1030, column: 10, scope: !2108)
!2203 = !DILocation(line: 1030, column: 12, scope: !2108, atomGroup: 10, atomRank: 1)
!2204 = distinct !DIAssignID()
!2205 = !DILocation(line: 1031, column: 14, scope: !2108, atomGroup: 11, atomRank: 2)
!2206 = !DILocation(line: 1031, column: 10, scope: !2108)
!2207 = !DILocation(line: 1031, column: 12, scope: !2108, atomGroup: 11, atomRank: 1)
!2208 = distinct !DIAssignID()
!2209 = !DILocation(line: 1032, column: 10, scope: !2108)
!2210 = !DILocation(line: 1032, column: 12, scope: !2108, atomGroup: 12, atomRank: 1)
!2211 = distinct !DIAssignID()
!2212 = !DILocation(line: 1033, column: 5, scope: !2108)
!2213 = !DILocation(line: 1034, column: 13, scope: !2108, atomGroup: 13, atomRank: 2)
!2214 = !DILocation(line: 1034, column: 5, scope: !2108, atomGroup: 13, atomRank: 1)
!2215 = !DILocation(line: 1036, column: 35, scope: !2118)
!2216 = !DILocation(line: 1036, column: 51, scope: !2118)
!2217 = !DILocation(line: 1036, column: 67, scope: !2118, atomGroup: 14, atomRank: 2)
!2218 = !DILocation(line: 0, scope: !2118)
!2219 = !DILocation(line: 1036, column: 172, scope: !2118)
!2220 = !DILocation(line: 1037, column: 37, scope: !2124)
!2221 = !DILocation(line: 1037, column: 53, scope: !2124)
!2222 = !DILocation(line: 1037, column: 69, scope: !2124)
!2223 = !DILocation(line: 1037, column: 35, scope: !2124, atomGroup: 18, atomRank: 2)
!2224 = !DILocation(line: 0, scope: !2124)
!2225 = !DILocation(line: 1038, column: 9, scope: !2119, atomGroup: 22, atomRank: 1)
!2226 = !DILocation(line: 1040, column: 35, scope: !2129)
!2227 = !DILocation(line: 1040, column: 51, scope: !2129)
!2228 = !DILocation(line: 1040, column: 67, scope: !2129, atomGroup: 23, atomRank: 2)
!2229 = !DILocation(line: 0, scope: !2129)
!2230 = !DILocation(line: 1040, column: 172, scope: !2129)
!2231 = !DILocation(line: 1041, column: 35, scope: !2134)
!2232 = !DILocation(line: 1041, column: 51, scope: !2134)
!2233 = !DILocation(line: 1041, column: 67, scope: !2134, atomGroup: 27, atomRank: 2)
!2234 = !DILocation(line: 0, scope: !2134)
!2235 = !DILocation(line: 1042, column: 9, scope: !2119, atomGroup: 31, atomRank: 1)
!2236 = !DILocation(line: 1045, column: 35, scope: !2139)
!2237 = !DILocation(line: 1045, column: 51, scope: !2139)
!2238 = !DILocation(line: 1045, column: 67, scope: !2139, atomGroup: 32, atomRank: 2)
!2239 = !DILocation(line: 0, scope: !2139)
!2240 = !DILocation(line: 1045, column: 172, scope: !2139)
!2241 = !DILocation(line: 1046, column: 35, scope: !2144)
!2242 = !DILocation(line: 1046, column: 51, scope: !2144)
!2243 = !DILocation(line: 1046, column: 67, scope: !2144, atomGroup: 36, atomRank: 2)
!2244 = !DILocation(line: 0, scope: !2144)
!2245 = !DILocation(line: 1047, column: 9, scope: !2119, atomGroup: 40, atomRank: 1)
!2246 = !DILocation(line: 1049, column: 35, scope: !2149)
!2247 = !DILocation(line: 1049, column: 51, scope: !2149)
!2248 = !DILocation(line: 1049, column: 67, scope: !2149, atomGroup: 41, atomRank: 2)
!2249 = !DILocation(line: 0, scope: !2149)
!2250 = !DILocation(line: 1049, column: 172, scope: !2149)
!2251 = !DILocation(line: 1050, column: 35, scope: !2154)
!2252 = !DILocation(line: 1050, column: 51, scope: !2154)
!2253 = !DILocation(line: 1050, column: 67, scope: !2154, atomGroup: 45, atomRank: 2)
!2254 = !DILocation(line: 0, scope: !2154)
!2255 = !DILocation(line: 1051, column: 9, scope: !2119, atomGroup: 49, atomRank: 1)
!2256 = !DILocation(line: 1053, column: 9, scope: !2119)
!2257 = !DILocation(line: 1054, column: 9, scope: !2119)
!2258 = !DILocation(line: 1055, column: 22, scope: !2119, atomGroup: 50, atomRank: 2)
!2259 = !DILocation(line: 1055, column: 16, scope: !2119, atomGroup: 50, atomRank: 1)
!2260 = distinct !DIAssignID()
!2261 = !DILocation(line: 1056, column: 16, scope: !2119, atomGroup: 51, atomRank: 1)
!2262 = distinct !DIAssignID()
!2263 = !DILocation(line: 1057, column: 16, scope: !2119, atomGroup: 52, atomRank: 1)
!2264 = distinct !DIAssignID()
!2265 = !DILocation(line: 1058, column: 23, scope: !2119)
!2266 = !DILocation(line: 1058, column: 18, scope: !2119, atomGroup: 53, atomRank: 2)
!2267 = !DILocation(line: 1058, column: 16, scope: !2119, atomGroup: 53, atomRank: 1)
!2268 = distinct !DIAssignID()
!2269 = !DILocation(line: 1059, column: 9, scope: !2119)
!2270 = !DILocation(line: 1060, column: 9, scope: !2119)
!2271 = !DILocation(line: 1061, column: 35, scope: !2159)
!2272 = !DILocation(line: 1061, column: 51, scope: !2159)
!2273 = !DILocation(line: 1061, column: 67, scope: !2159, atomGroup: 54, atomRank: 2)
!2274 = !DILocation(line: 0, scope: !2159)
!2275 = !DILocation(line: 1061, column: 172, scope: !2159)
!2276 = !DILocation(line: 1062, column: 35, scope: !2164)
!2277 = !DILocation(line: 1062, column: 51, scope: !2164)
!2278 = !DILocation(line: 1062, column: 67, scope: !2164, atomGroup: 58, atomRank: 2)
!2279 = !DILocation(line: 0, scope: !2164)
!2280 = !DILocation(line: 1063, column: 9, scope: !2119, atomGroup: 62, atomRank: 1)
!2281 = !DILocation(line: 0, scope: !2119)
!2282 = !DILocation(line: 1065, column: 5, scope: !2108)
!2283 = !DILocation(line: 1066, column: 1, scope: !2108)
!2284 = !DILocation(line: 1066, column: 1, scope: !2108, atomGroup: 63, atomRank: 1)
!2285 = !DISubprogram(name: "BtlChar_RandF", scope: !30, file: !30, line: 36, type: !1640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2286 = !DISubprogram(name: "Vec3_RotateAxis", scope: !30, file: !30, line: 66, type: !2287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2287 = !DISubroutineType(types: !2288)
!2288 = !{null, !683, !683, !683, !17}
!2289 = !DISubprogram(name: "Vec3_Normalize", scope: !30, file: !30, line: 62, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2290 = distinct !DISubprogram(name: "BtlCharApi_IsLockedOn", scope: !30, file: !30, line: 1069, type: !31, scopeLine: 1069, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2291, keyInstructions: true)
!2291 = !{!2292, !2293}
!2292 = !DILocalVariable(name: "objId", arg: 1, scope: !2290, file: !30, line: 1069, type: !4)
!2293 = !DILocalVariable(name: "chr", scope: !2290, file: !30, line: 1070, type: !254)
!2294 = !DILocation(line: 0, scope: !2290)
!2295 = !DILocation(line: 1070, column: 39, scope: !2290, atomGroup: 1, atomRank: 3)
!2296 = !DILocation(line: 1070, column: 39, scope: !2290, atomGroup: 1, atomRank: 2)
!2297 = !DILocation(line: 1072, column: 13, scope: !2298, atomGroup: 2, atomRank: 2)
!2298 = distinct !DILexicalBlock(scope: !2290, file: !30, line: 1072, column: 9)
!2299 = !DILocation(line: 1072, column: 13, scope: !2298, atomGroup: 2, atomRank: 1)
!2300 = !DILocation(line: 1073, column: 16, scope: !2301, atomGroup: 3, atomRank: 2)
!2301 = distinct !DILexicalBlock(scope: !2298, file: !30, line: 1072, column: 19)
!2302 = !DILocation(line: 1073, column: 9, scope: !2301, atomGroup: 3, atomRank: 1)
!2303 = !DILocation(line: 1076, column: 1, scope: !2290, atomGroup: 5, atomRank: 1)
!2304 = distinct !DISubprogram(name: "BtlCharApi_IsChargingKiBlast", scope: !30, file: !30, line: 1079, type: !31, scopeLine: 1079, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2305, keyInstructions: true)
!2305 = !{!2306, !2307}
!2306 = !DILocalVariable(name: "objId", arg: 1, scope: !2304, file: !30, line: 1079, type: !4)
!2307 = !DILocalVariable(name: "chr", scope: !2304, file: !30, line: 1080, type: !254)
!2308 = !DILocation(line: 0, scope: !2304)
!2309 = !DILocation(line: 1080, column: 39, scope: !2304, atomGroup: 1, atomRank: 3)
!2310 = !DILocation(line: 1080, column: 39, scope: !2304, atomGroup: 1, atomRank: 2)
!2311 = !DILocation(line: 1082, column: 13, scope: !2312, atomGroup: 2, atomRank: 2)
!2312 = distinct !DILexicalBlock(scope: !2304, file: !30, line: 1082, column: 9)
!2313 = !DILocation(line: 1082, column: 13, scope: !2312, atomGroup: 2, atomRank: 1)
!2314 = !DILocation(line: 1083, column: 16, scope: !2315, atomGroup: 3, atomRank: 2)
!2315 = distinct !DILexicalBlock(scope: !2312, file: !30, line: 1082, column: 19)
!2316 = !DILocation(line: 1083, column: 9, scope: !2315, atomGroup: 3, atomRank: 1)
!2317 = !DILocation(line: 1086, column: 1, scope: !2304, atomGroup: 5, atomRank: 1)
!2318 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !30, file: !30, line: 44, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2319 = distinct !DISubprogram(name: "BtlCharApi_EnteredTechnique", scope: !30, file: !30, line: 1099, type: !31, scopeLine: 1099, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2320, keyInstructions: true)
!2320 = !{!2321, !2322}
!2321 = !DILocalVariable(name: "objId", arg: 1, scope: !2319, file: !30, line: 1099, type: !4)
!2322 = !DILocalVariable(name: "chr", scope: !2319, file: !30, line: 1100, type: !254)
!2323 = !DILocation(line: 0, scope: !2319)
!2324 = !DILocation(line: 1100, column: 39, scope: !2319, atomGroup: 1, atomRank: 3)
!2325 = !DILocation(line: 1100, column: 39, scope: !2319, atomGroup: 1, atomRank: 2)
!2326 = !DILocation(line: 1102, column: 13, scope: !2327, atomGroup: 2, atomRank: 2)
!2327 = distinct !DILexicalBlock(scope: !2319, file: !30, line: 1102, column: 9)
!2328 = !DILocation(line: 1102, column: 13, scope: !2327, atomGroup: 2, atomRank: 1)
!2329 = !DILocation(line: 1103, column: 34, scope: !2330)
!2330 = distinct !DILexicalBlock(scope: !2331, file: !30, line: 1103, column: 13)
!2331 = distinct !DILexicalBlock(scope: !2327, file: !30, line: 1102, column: 19)
!2332 = !DILocation(line: 1103, column: 13, scope: !2330)
!2333 = !DILocation(line: 1103, column: 13, scope: !2330, atomGroup: 3, atomRank: 2)
!2334 = !DILocation(line: 1103, column: 58, scope: !2330, atomGroup: 3, atomRank: 1)
!2335 = !DILocation(line: 1103, column: 83, scope: !2330)
!2336 = !DILocation(line: 1103, column: 62, scope: !2330)
!2337 = !DILocation(line: 1103, column: 62, scope: !2330, atomGroup: 4, atomRank: 2)
!2338 = !DILocation(line: 1103, column: 58, scope: !2330, atomGroup: 4, atomRank: 1)
!2339 = !DILocation(line: 1106, column: 9, scope: !2331, atomGroup: 6, atomRank: 1)
!2340 = !DILocation(line: 1109, column: 1, scope: !2319, atomGroup: 8, atomRank: 1)
!2341 = !DISubprogram(name: "BtlAct_GetPrev", scope: !30, file: !30, line: 43, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2342 = distinct !DISubprogram(name: "BtlCharApi_IsRushConnected", scope: !30, file: !30, line: 1112, type: !31, scopeLine: 1112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2343, keyInstructions: true)
!2343 = !{!2344, !2345}
!2344 = !DILocalVariable(name: "objId", arg: 1, scope: !2342, file: !30, line: 1112, type: !4)
!2345 = !DILocalVariable(name: "chr", scope: !2342, file: !30, line: 1113, type: !254)
!2346 = !DILocation(line: 0, scope: !2342)
!2347 = !DILocation(line: 1113, column: 39, scope: !2342, atomGroup: 1, atomRank: 3)
!2348 = !DILocation(line: 1113, column: 39, scope: !2342, atomGroup: 1, atomRank: 2)
!2349 = !DILocation(line: 1115, column: 13, scope: !2350, atomGroup: 2, atomRank: 2)
!2350 = distinct !DILexicalBlock(scope: !2342, file: !30, line: 1115, column: 9)
!2351 = !DILocation(line: 1115, column: 13, scope: !2350, atomGroup: 2, atomRank: 1)
!2352 = !DILocation(line: 1116, column: 16, scope: !2353, atomGroup: 3, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !2350, file: !30, line: 1115, column: 19)
!2354 = !DILocation(line: 1116, column: 9, scope: !2353, atomGroup: 3, atomRank: 1)
!2355 = !DILocation(line: 1119, column: 1, scope: !2342, atomGroup: 5, atomRank: 1)
!2356 = distinct !DISubprogram(name: "BtlCharApi_IsInSkill", scope: !30, file: !30, line: 1141, type: !31, scopeLine: 1141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2357, keyInstructions: true)
!2357 = !{!2358, !2359}
!2358 = !DILocalVariable(name: "objId", arg: 1, scope: !2356, file: !30, line: 1141, type: !4)
!2359 = !DILocalVariable(name: "chr", scope: !2356, file: !30, line: 1142, type: !254)
!2360 = !DILocation(line: 0, scope: !2356)
!2361 = !DILocation(line: 1142, column: 39, scope: !2356, atomGroup: 1, atomRank: 3)
!2362 = !DILocation(line: 1142, column: 39, scope: !2356, atomGroup: 1, atomRank: 2)
!2363 = !DILocation(line: 1144, column: 13, scope: !2364, atomGroup: 2, atomRank: 2)
!2364 = distinct !DILexicalBlock(scope: !2356, file: !30, line: 1144, column: 9)
!2365 = !DILocation(line: 1144, column: 13, scope: !2364, atomGroup: 2, atomRank: 1)
!2366 = !DILocation(line: 1145, column: 22, scope: !2367)
!2367 = distinct !DILexicalBlock(scope: !2364, file: !30, line: 1144, column: 19)
!2368 = !DILocation(line: 1145, column: 45, scope: !2367)
!2369 = !DILocation(line: 1145, column: 53, scope: !2367, atomGroup: 3, atomRank: 3)
!2370 = !DILocation(line: 1145, column: 53, scope: !2367, atomGroup: 3, atomRank: 2)
!2371 = !DILocation(line: 1145, column: 9, scope: !2367, atomGroup: 3, atomRank: 1)
!2372 = !DILocation(line: 1148, column: 1, scope: !2356, atomGroup: 5, atomRank: 1)
!2373 = distinct !DISubprogram(name: "BtlCharApi_IsSkillStart", scope: !30, file: !30, line: 1151, type: !31, scopeLine: 1151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2374, keyInstructions: true)
!2374 = !{!2375, !2376}
!2375 = !DILocalVariable(name: "objId", arg: 1, scope: !2373, file: !30, line: 1151, type: !4)
!2376 = !DILocalVariable(name: "chr", scope: !2373, file: !30, line: 1152, type: !254)
!2377 = !DILocation(line: 0, scope: !2373)
!2378 = !DILocation(line: 1152, column: 39, scope: !2373, atomGroup: 1, atomRank: 3)
!2379 = !DILocation(line: 1152, column: 39, scope: !2373, atomGroup: 1, atomRank: 2)
!2380 = !DILocation(line: 1154, column: 13, scope: !2381, atomGroup: 2, atomRank: 2)
!2381 = distinct !DILexicalBlock(scope: !2373, file: !30, line: 1154, column: 9)
!2382 = !DILocation(line: 1154, column: 13, scope: !2381, atomGroup: 2, atomRank: 1)
!2383 = !DILocation(line: 0, scope: !2356, inlinedAt: !2384)
!2384 = distinct !DILocation(line: 1155, column: 13, scope: !2385)
!2385 = distinct !DILexicalBlock(scope: !2386, file: !30, line: 1155, column: 13)
!2386 = distinct !DILexicalBlock(scope: !2381, file: !30, line: 1154, column: 19)
!2387 = !DILocation(line: 1142, column: 39, scope: !2356, inlinedAt: !2384, atomGroup: 1, atomRank: 3)
!2388 = !DILocation(line: 1142, column: 39, scope: !2356, inlinedAt: !2384, atomGroup: 1, atomRank: 2)
!2389 = !DILocation(line: 1144, column: 13, scope: !2364, inlinedAt: !2384, atomGroup: 2, atomRank: 2)
!2390 = !DILocation(line: 1144, column: 13, scope: !2364, inlinedAt: !2384, atomGroup: 2, atomRank: 1)
!2391 = !DILocation(line: 1145, column: 22, scope: !2367, inlinedAt: !2384)
!2392 = !DILocation(line: 1145, column: 53, scope: !2367, inlinedAt: !2384, atomGroup: 3, atomRank: 3)
!2393 = !DILocation(line: 1155, column: 13, scope: !2385, atomGroup: 3, atomRank: 1)
!2394 = !DILocation(line: 1156, column: 20, scope: !2395, atomGroup: 4, atomRank: 2)
!2395 = distinct !DILexicalBlock(scope: !2385, file: !30, line: 1155, column: 42)
!2396 = !DILocation(line: 1156, column: 13, scope: !2395, atomGroup: 4, atomRank: 1)
!2397 = !DILocation(line: 1161, column: 1, scope: !2373, atomGroup: 7, atomRank: 1)
!2398 = distinct !DISubprogram(name: "BtlCharApi_IsSkillApplied", scope: !30, file: !30, line: 1164, type: !31, scopeLine: 1164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2399, keyInstructions: true)
!2399 = !{!2400, !2401}
!2400 = !DILocalVariable(name: "objId", arg: 1, scope: !2398, file: !30, line: 1164, type: !4)
!2401 = !DILocalVariable(name: "chr", scope: !2398, file: !30, line: 1165, type: !254)
!2402 = !DILocation(line: 0, scope: !2398)
!2403 = !DILocation(line: 1165, column: 39, scope: !2398, atomGroup: 1, atomRank: 3)
!2404 = !DILocation(line: 1165, column: 39, scope: !2398, atomGroup: 1, atomRank: 2)
!2405 = !DILocation(line: 1167, column: 13, scope: !2406, atomGroup: 2, atomRank: 2)
!2406 = distinct !DILexicalBlock(scope: !2398, file: !30, line: 1167, column: 9)
!2407 = !DILocation(line: 1167, column: 13, scope: !2406, atomGroup: 2, atomRank: 1)
!2408 = !DILocation(line: 1168, column: 16, scope: !2409, atomGroup: 3, atomRank: 2)
!2409 = distinct !DILexicalBlock(scope: !2406, file: !30, line: 1167, column: 19)
!2410 = !DILocation(line: 1168, column: 9, scope: !2409, atomGroup: 3, atomRank: 1)
!2411 = !DILocation(line: 1171, column: 1, scope: !2398, atomGroup: 5, atomRank: 1)
!2412 = distinct !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !30, file: !30, line: 1174, type: !31, scopeLine: 1174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2413, keyInstructions: true)
!2413 = !{!2414, !2415}
!2414 = !DILocalVariable(name: "objId", arg: 1, scope: !2412, file: !30, line: 1174, type: !4)
!2415 = !DILocalVariable(name: "chr", scope: !2412, file: !30, line: 1175, type: !254)
!2416 = !DILocation(line: 0, scope: !2412)
!2417 = !DILocation(line: 1175, column: 39, scope: !2412, atomGroup: 1, atomRank: 3)
!2418 = !DILocation(line: 1175, column: 39, scope: !2412, atomGroup: 1, atomRank: 2)
!2419 = !DILocation(line: 1177, column: 13, scope: !2420, atomGroup: 2, atomRank: 2)
!2420 = distinct !DILexicalBlock(scope: !2412, file: !30, line: 1177, column: 9)
!2421 = !DILocation(line: 1177, column: 13, scope: !2420, atomGroup: 2, atomRank: 1)
!2422 = !DILocation(line: 1178, column: 17, scope: !2423, atomGroup: 3, atomRank: 2)
!2423 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1177, column: 19)
!2424 = !DILocation(line: 1178, column: 9, scope: !2423, atomGroup: 3, atomRank: 1)
!2425 = !DILocation(line: 0, scope: !2423)
!2426 = !DILocation(line: 1187, column: 1, scope: !2412, atomGroup: 7, atomRank: 1)
!2427 = distinct !DISubprogram(name: "BtlCharApi_IsInClashBC", scope: !30, file: !30, line: 1190, type: !31, scopeLine: 1190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2428, keyInstructions: true)
!2428 = !{!2429, !2430, !2431}
!2429 = !DILocalVariable(name: "objId", arg: 1, scope: !2427, file: !30, line: 1190, type: !4)
!2430 = !DILocalVariable(name: "chr", scope: !2427, file: !30, line: 1191, type: !254)
!2431 = !DILocalVariable(name: "action", scope: !2427, file: !30, line: 1192, type: !4)
!2432 = !DILocation(line: 0, scope: !2427)
!2433 = !DILocation(line: 1191, column: 39, scope: !2427, atomGroup: 1, atomRank: 3)
!2434 = !DILocation(line: 1191, column: 39, scope: !2427, atomGroup: 1, atomRank: 2)
!2435 = !DILocation(line: 1194, column: 13, scope: !2436, atomGroup: 2, atomRank: 2)
!2436 = distinct !DILexicalBlock(scope: !2427, file: !30, line: 1194, column: 9)
!2437 = !DILocation(line: 1194, column: 13, scope: !2436, atomGroup: 2, atomRank: 1)
!2438 = !DILocation(line: 1195, column: 18, scope: !2439, atomGroup: 3, atomRank: 2)
!2439 = distinct !DILexicalBlock(scope: !2436, file: !30, line: 1194, column: 19)
!2440 = !DILocation(line: 1196, column: 28, scope: !2441, atomGroup: 4, atomRank: 1)
!2441 = distinct !DILexicalBlock(scope: !2439, file: !30, line: 1196, column: 13)
!2442 = !DILocation(line: 1202, column: 1, scope: !2427, atomGroup: 9, atomRank: 1)
!2443 = distinct !DISubprogram(name: "BtlCharApi_IsChargingKi", scope: !30, file: !30, line: 1205, type: !31, scopeLine: 1205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2444, keyInstructions: true)
!2444 = !{!2445, !2446}
!2445 = !DILocalVariable(name: "objId", arg: 1, scope: !2443, file: !30, line: 1205, type: !4)
!2446 = !DILocalVariable(name: "chr", scope: !2443, file: !30, line: 1206, type: !254)
!2447 = !DILocation(line: 0, scope: !2443)
!2448 = !DILocation(line: 1206, column: 39, scope: !2443, atomGroup: 1, atomRank: 3)
!2449 = !DILocation(line: 1206, column: 39, scope: !2443, atomGroup: 1, atomRank: 2)
!2450 = !DILocation(line: 1208, column: 13, scope: !2451, atomGroup: 2, atomRank: 2)
!2451 = distinct !DILexicalBlock(scope: !2443, file: !30, line: 1208, column: 9)
!2452 = !DILocation(line: 1208, column: 13, scope: !2451, atomGroup: 2, atomRank: 1)
!2453 = !DILocation(line: 1209, column: 16, scope: !2454, atomGroup: 3, atomRank: 2)
!2454 = distinct !DILexicalBlock(scope: !2451, file: !30, line: 1208, column: 19)
!2455 = !DILocation(line: 1209, column: 9, scope: !2454, atomGroup: 3, atomRank: 1)
!2456 = !DILocation(line: 1212, column: 1, scope: !2443, atomGroup: 5, atomRank: 1)
!2457 = distinct !DISubprogram(name: "BtlCharApi_IsMaxPowerStart", scope: !30, file: !30, line: 1215, type: !31, scopeLine: 1215, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2458, keyInstructions: true)
!2458 = !{!2459, !2460}
!2459 = !DILocalVariable(name: "objId", arg: 1, scope: !2457, file: !30, line: 1215, type: !4)
!2460 = !DILocalVariable(name: "chr", scope: !2457, file: !30, line: 1216, type: !254)
!2461 = !DILocation(line: 0, scope: !2457)
!2462 = !DILocation(line: 1216, column: 39, scope: !2457, atomGroup: 1, atomRank: 3)
!2463 = !DILocation(line: 1216, column: 39, scope: !2457, atomGroup: 1, atomRank: 2)
!2464 = !DILocation(line: 1218, column: 13, scope: !2465, atomGroup: 2, atomRank: 2)
!2465 = distinct !DILexicalBlock(scope: !2457, file: !30, line: 1218, column: 9)
!2466 = !DILocation(line: 1218, column: 13, scope: !2465, atomGroup: 2, atomRank: 1)
!2467 = !DILocation(line: 1219, column: 16, scope: !2468, atomGroup: 3, atomRank: 2)
!2468 = distinct !DILexicalBlock(scope: !2465, file: !30, line: 1218, column: 19)
!2469 = !DILocation(line: 1219, column: 9, scope: !2468, atomGroup: 3, atomRank: 1)
!2470 = !DILocation(line: 1222, column: 1, scope: !2457, atomGroup: 5, atomRank: 1)
!2471 = distinct !DISubprogram(name: "BtlCharApi_IsChanging", scope: !30, file: !30, line: 1225, type: !31, scopeLine: 1225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2472, keyInstructions: true)
!2472 = !{!2473, !2474}
!2473 = !DILocalVariable(name: "objId", arg: 1, scope: !2471, file: !30, line: 1225, type: !4)
!2474 = !DILocalVariable(name: "chr", scope: !2471, file: !30, line: 1226, type: !254)
!2475 = !DILocation(line: 0, scope: !2471)
!2476 = !DILocation(line: 1226, column: 39, scope: !2471, atomGroup: 1, atomRank: 3)
!2477 = !DILocation(line: 1226, column: 39, scope: !2471, atomGroup: 1, atomRank: 2)
!2478 = !DILocation(line: 1228, column: 13, scope: !2479, atomGroup: 2, atomRank: 2)
!2479 = distinct !DILexicalBlock(scope: !2471, file: !30, line: 1228, column: 9)
!2480 = !DILocation(line: 1228, column: 13, scope: !2479, atomGroup: 2, atomRank: 1)
!2481 = !DILocation(line: 1229, column: 17, scope: !2482, atomGroup: 3, atomRank: 2)
!2482 = distinct !DILexicalBlock(scope: !2479, file: !30, line: 1228, column: 19)
!2483 = !DILocation(line: 1229, column: 9, scope: !2482, atomGroup: 3, atomRank: 1)
!2484 = !DILocation(line: 1250, column: 1, scope: !2471, atomGroup: 7, atomRank: 1)
!2485 = distinct !DISubprogram(name: "BtlCharApi_TestAnimFlag10", scope: !30, file: !30, line: 1253, type: !31, scopeLine: 1253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2486, keyInstructions: true)
!2486 = !{!2487, !2488}
!2487 = !DILocalVariable(name: "objId", arg: 1, scope: !2485, file: !30, line: 1253, type: !4)
!2488 = !DILocalVariable(name: "chr", scope: !2485, file: !30, line: 1254, type: !254)
!2489 = !DILocation(line: 0, scope: !2485)
!2490 = !DILocation(line: 1254, column: 39, scope: !2485, atomGroup: 1, atomRank: 3)
!2491 = !DILocation(line: 1254, column: 39, scope: !2485, atomGroup: 1, atomRank: 2)
!2492 = !DILocation(line: 1256, column: 13, scope: !2493, atomGroup: 2, atomRank: 2)
!2493 = distinct !DILexicalBlock(scope: !2485, file: !30, line: 1256, column: 9)
!2494 = !DILocation(line: 1256, column: 13, scope: !2493, atomGroup: 2, atomRank: 1)
!2495 = !DILocation(line: 1257, column: 34, scope: !2496)
!2496 = distinct !DILexicalBlock(scope: !2493, file: !30, line: 1256, column: 19)
!2497 = !DILocation(line: 1257, column: 17, scope: !2496)
!2498 = !DILocation(line: 1257, column: 54, scope: !2496)
!2499 = !DILocation(line: 1257, column: 60, scope: !2496, atomGroup: 3, atomRank: 2)
!2500 = !DILocation(line: 1257, column: 9, scope: !2496, atomGroup: 3, atomRank: 1)
!2501 = !DILocation(line: 1260, column: 1, scope: !2485, atomGroup: 5, atomRank: 1)
!2502 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !30, file: !30, line: 48, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2503 = distinct !DISubprogram(name: "BtlCharApi_IsCircleDash", scope: !30, file: !30, line: 1263, type: !31, scopeLine: 1263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2504, keyInstructions: true)
!2504 = !{!2505, !2506}
!2505 = !DILocalVariable(name: "objId", arg: 1, scope: !2503, file: !30, line: 1263, type: !4)
!2506 = !DILocalVariable(name: "chr", scope: !2503, file: !30, line: 1264, type: !254)
!2507 = !DILocation(line: 0, scope: !2503)
!2508 = !DILocation(line: 1264, column: 39, scope: !2503, atomGroup: 1, atomRank: 3)
!2509 = !DILocation(line: 1264, column: 39, scope: !2503, atomGroup: 1, atomRank: 2)
!2510 = !DILocation(line: 1266, column: 13, scope: !2511, atomGroup: 2, atomRank: 2)
!2511 = distinct !DILexicalBlock(scope: !2503, file: !30, line: 1266, column: 9)
!2512 = !DILocation(line: 1266, column: 13, scope: !2511, atomGroup: 2, atomRank: 1)
!2513 = !DILocation(line: 1267, column: 16, scope: !2514)
!2514 = distinct !DILexicalBlock(scope: !2511, file: !30, line: 1266, column: 19)
!2515 = !DILocation(line: 1267, column: 39, scope: !2514, atomGroup: 3, atomRank: 3)
!2516 = !DILocation(line: 1267, column: 39, scope: !2514, atomGroup: 3, atomRank: 2)
!2517 = !DILocation(line: 1267, column: 9, scope: !2514, atomGroup: 3, atomRank: 1)
!2518 = !DILocation(line: 1270, column: 1, scope: !2503, atomGroup: 5, atomRank: 1)
!2519 = distinct !DISubprogram(name: "BtlCharApi_IsModelNew", scope: !30, file: !30, line: 1273, type: !31, scopeLine: 1273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2520, keyInstructions: true)
!2520 = !{!2521, !2522}
!2521 = !DILocalVariable(name: "objId", arg: 1, scope: !2519, file: !30, line: 1273, type: !4)
!2522 = !DILocalVariable(name: "chr", scope: !2519, file: !30, line: 1274, type: !254)
!2523 = !DILocation(line: 0, scope: !2519)
!2524 = !DILocation(line: 1274, column: 39, scope: !2519, atomGroup: 1, atomRank: 3)
!2525 = !DILocation(line: 1274, column: 39, scope: !2519, atomGroup: 1, atomRank: 2)
!2526 = !DILocation(line: 1276, column: 13, scope: !2527, atomGroup: 2, atomRank: 2)
!2527 = distinct !DILexicalBlock(scope: !2519, file: !30, line: 1276, column: 9)
!2528 = !DILocation(line: 1276, column: 13, scope: !2527, atomGroup: 2, atomRank: 1)
!2529 = !DILocation(line: 1277, column: 16, scope: !2530, atomGroup: 3, atomRank: 2)
!2530 = distinct !DILexicalBlock(scope: !2527, file: !30, line: 1276, column: 19)
!2531 = !DILocation(line: 1277, column: 9, scope: !2530, atomGroup: 3, atomRank: 1)
!2532 = !DILocation(line: 1280, column: 1, scope: !2519, atomGroup: 5, atomRank: 1)
!2533 = distinct !DISubprogram(name: "BtlCharApi_HasWeaponOut", scope: !30, file: !30, line: 1283, type: !31, scopeLine: 1283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2534, keyInstructions: true)
!2534 = !{!2535, !2536}
!2535 = !DILocalVariable(name: "objId", arg: 1, scope: !2533, file: !30, line: 1283, type: !4)
!2536 = !DILocalVariable(name: "obj", scope: !2533, file: !30, line: 1284, type: !36)
!2537 = !DILocation(line: 0, scope: !2533)
!2538 = !DILocation(line: 1284, column: 39, scope: !2533, atomGroup: 1, atomRank: 3)
!2539 = !DILocation(line: 1284, column: 39, scope: !2533, atomGroup: 1, atomRank: 2)
!2540 = !DILocation(line: 1286, column: 13, scope: !2541, atomGroup: 2, atomRank: 2)
!2541 = distinct !DILexicalBlock(scope: !2533, file: !30, line: 1286, column: 9)
!2542 = !DILocation(line: 1286, column: 13, scope: !2541, atomGroup: 2, atomRank: 1)
!2543 = !DILocation(line: 1287, column: 18, scope: !2544)
!2544 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1287, column: 13)
!2545 = distinct !DILexicalBlock(scope: !2541, file: !30, line: 1286, column: 19)
!2546 = !DILocation(line: 1287, column: 24, scope: !2544, atomGroup: 3, atomRank: 2)
!2547 = !DILocation(line: 1287, column: 24, scope: !2544, atomGroup: 3, atomRank: 1)
!2548 = !DILocation(line: 1290, column: 26, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1290, column: 13)
!2550 = !DILocation(line: 1290, column: 32, scope: !2549)
!2551 = !DILocation(line: 1290, column: 32, scope: !2549, atomGroup: 5, atomRank: 2)
!2552 = !DILocation(line: 1290, column: 40, scope: !2549, atomGroup: 5, atomRank: 1)
!2553 = !DILocation(line: 1290, column: 49, scope: !2549)
!2554 = !DILocation(line: 1290, column: 51, scope: !2549)
!2555 = !DILocation(line: 1290, column: 59, scope: !2549)
!2556 = !DILocation(line: 1290, column: 67, scope: !2549, atomGroup: 6, atomRank: 2)
!2557 = !DILocation(line: 1290, column: 40, scope: !2549, atomGroup: 6, atomRank: 1)
!2558 = !DILocation(line: 1293, column: 32, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1293, column: 13)
!2560 = !DILocation(line: 1293, column: 32, scope: !2559, atomGroup: 8, atomRank: 2)
!2561 = !DILocation(line: 1293, column: 40, scope: !2559, atomGroup: 8, atomRank: 1)
!2562 = !DILocation(line: 1293, column: 49, scope: !2559)
!2563 = !DILocation(line: 1293, column: 51, scope: !2559)
!2564 = !DILocation(line: 1293, column: 59, scope: !2559)
!2565 = !DILocation(line: 1293, column: 67, scope: !2559, atomGroup: 9, atomRank: 2)
!2566 = !DILocation(line: 1293, column: 40, scope: !2559, atomGroup: 9, atomRank: 1)
!2567 = !DILocation(line: 1296, column: 9, scope: !2545, atomGroup: 11, atomRank: 1)
!2568 = !DILocation(line: 1299, column: 1, scope: !2533, atomGroup: 13, atomRank: 1)
