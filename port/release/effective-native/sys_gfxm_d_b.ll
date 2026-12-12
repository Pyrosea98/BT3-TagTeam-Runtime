; ModuleID = '/src/src/sys/gfxm_d_b.c'
source_filename = "/src/src/sys/gfxm_d_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlObjView = type { i32, [28 x i8], %struct.Vec4, [16 x i8], float, float, [8 x i8] }
%struct.Vec4 = type { float, float, float, float }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_ApplyView(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !190 {
    #dbg_value(i32 %0, !195, !DIExpression(), !202)
    #dbg_value(i32 %1, !196, !DIExpression(), !202)
  %3 = icmp sgt i32 %1, 1, !dbg !203
  br i1 %3, label %4, label %6, !dbg !204

4:                                                ; preds = %2
  %5 = tail call ptr @BtlObjVis_GetView(i32 noundef %0) #2, !dbg !205
    #dbg_value(ptr %5, !197, !DIExpression(), !206)
  tail call void @View_Apply(ptr noundef %5, i32 noundef 1) #2, !dbg !207
  br label %6, !dbg !208

6:                                                ; preds = %4, %2
  ret void, !dbg !209
}

; Function Attrs: noimplicitfloat
declare !dbg !210 dso_local ptr @BtlObjVis_GetView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !213 dso_local void @View_Apply(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_DrawLists(i32 noundef %0) local_unnamed_addr #0 !dbg !254 {
    #dbg_value(i32 %0, !258, !DIExpression(), !278)
    #dbg_value(i32 0, !259, !DIExpression(), !278)
  %2 = icmp sgt i32 %0, 0, !dbg !279
  br i1 %2, label %3, label %29, !dbg !280

3:                                                ; preds = %1
  %4 = icmp eq i32 %0, 1
  br label %5, !dbg !280

5:                                                ; preds = %3, %26
  %6 = phi i32 [ 0, %3 ], [ %27, %26 ]
    #dbg_value(i32 %6, !259, !DIExpression(), !278)
    #dbg_value(i32 %6, !195, !DIExpression(), !281)
    #dbg_value(i32 %0, !196, !DIExpression(), !281)
  br i1 %4, label %9, label %7, !dbg !283

7:                                                ; preds = %5
  %8 = tail call ptr @BtlObjVis_GetView(i32 noundef %6) #2, !dbg !284
    #dbg_value(ptr %8, !197, !DIExpression(), !285)
  tail call void @View_Apply(ptr noundef %8, i32 noundef 1) #2, !dbg !286
  br label %9, !dbg !287

9:                                                ; preds = %5, %7
  %10 = tail call ptr @BtlObjVis_GetList(i32 noundef %6) #2, !dbg !288
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !289
    #dbg_value(ptr addrspace(271) %11, !261, !DIExpression(), !278)
    #dbg_value(i32 0, !260, !DIExpression(), !278)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 128
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !290
  %14 = icmp sgt i32 %13, 0, !dbg !291
  br i1 %14, label %15, label %26, !dbg !292

15:                                               ; preds = %9, %15
  %16 = phi i32 [ %23, %15 ], [ 0, %9 ]
    #dbg_value(i32 %16, !260, !DIExpression(), !278)
  %17 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %16, !dbg !293
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !294
    #dbg_value(ptr addrspace(271) %18, !271, !DIExpression(), !295)
    #dbg_value(ptr addrspace(271) %18, !276, !DIExpression(DW_OP_plus_uconst, 2624, DW_OP_stack_value), !295)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2640, !dbg !296
  %20 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %19, i32 %6, !dbg !297
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2800, !dbg !298
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 4, !dbg !299
  %22 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !300
  tail call void @BtlObjDraw_DrawModel(ptr noundef %22) #2, !dbg !301
  %23 = add nuw nsw i32 %16, 1, !dbg !302
    #dbg_value(i32 %23, !260, !DIExpression(), !278)
  %24 = load i32, ptr addrspace(271) %12, align 4, !dbg !290
  %25 = icmp slt i32 %23, %24, !dbg !303
  br i1 %25, label %15, label %26, !dbg !304, !llvm.loop !305

26:                                               ; preds = %15, %9
  %27 = add nuw nsw i32 %6, 1, !dbg !308
    #dbg_value(i32 %27, !259, !DIExpression(), !278)
  %28 = icmp eq i32 %27, %0, !dbg !309
  br i1 %28, label %29, label %5, !dbg !310, !llvm.loop !311

29:                                               ; preds = %26, %1
  ret void, !dbg !314
}

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local ptr @BtlObjVis_GetList(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @BtlObjDraw_DrawModel(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_DrawFadeLists(i32 noundef %0) local_unnamed_addr #0 !dbg !323 {
    #dbg_value(i32 %0, !325, !DIExpression(), !335)
    #dbg_value(i32 0, !326, !DIExpression(), !335)
  %2 = icmp sgt i32 %0, 0, !dbg !336
  br i1 %2, label %3, label %34, !dbg !337

3:                                                ; preds = %1
  %4 = icmp eq i32 %0, 1
  br label %5, !dbg !337

5:                                                ; preds = %3, %31
  %6 = phi i32 [ 0, %3 ], [ %32, %31 ]
    #dbg_value(i32 %6, !326, !DIExpression(), !335)
    #dbg_value(i32 %6, !195, !DIExpression(), !338)
    #dbg_value(i32 %0, !196, !DIExpression(), !338)
  br i1 %4, label %9, label %7, !dbg !340

7:                                                ; preds = %5
  %8 = tail call ptr @BtlObjVis_GetView(i32 noundef %6) #2, !dbg !341
    #dbg_value(ptr %8, !197, !DIExpression(), !342)
  tail call void @View_Apply(ptr noundef %8, i32 noundef 1) #2, !dbg !343
  br label %9, !dbg !344

9:                                                ; preds = %5, %7
  %10 = tail call ptr @BtlObjVis_GetList(i32 noundef %6) #2, !dbg !345
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !346
    #dbg_value(ptr addrspace(271) %11, !328, !DIExpression(), !335)
    #dbg_value(i32 0, !327, !DIExpression(), !335)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 128
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !347
  %14 = icmp sgt i32 %13, 0, !dbg !348
  br i1 %14, label %15, label %31, !dbg !349

15:                                               ; preds = %9, %27
  %16 = phi i32 [ %28, %27 ], [ 0, %9 ]
    #dbg_value(i32 %16, !327, !DIExpression(), !335)
  %17 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %11, i32 %16, !dbg !350
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !351
    #dbg_value(ptr addrspace(271) %18, !329, !DIExpression(), !352)
    #dbg_value(ptr addrspace(271) %18, !334, !DIExpression(DW_OP_plus_uconst, 2624, DW_OP_stack_value), !352)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2640, !dbg !353
  %20 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %19, i32 %6, !dbg !354
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2800, !dbg !355
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 4, !dbg !356
  %22 = load i32, ptr addrspace(271) %20, align 4, !dbg !357
  %23 = and i32 %22, 8, !dbg !359
  %24 = icmp eq i32 %23, 0, !dbg !360
  br i1 %24, label %27, label %25, !dbg !361

25:                                               ; preds = %15
  %26 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !362
  tail call void @BtlObjDraw_DrawModelFade(ptr noundef %26) #2, !dbg !364
  br label %27, !dbg !365

27:                                               ; preds = %25, %15
  %28 = add nuw nsw i32 %16, 1, !dbg !366
    #dbg_value(i32 %28, !327, !DIExpression(), !335)
  %29 = load i32, ptr addrspace(271) %12, align 4, !dbg !347
  %30 = icmp slt i32 %28, %29, !dbg !367
  br i1 %30, label %15, label %31, !dbg !368, !llvm.loop !369

31:                                               ; preds = %27, %9
  %32 = add nuw nsw i32 %6, 1, !dbg !372
    #dbg_value(i32 %32, !326, !DIExpression(), !335)
  %33 = icmp eq i32 %32, %0, !dbg !373
  br i1 %33, label %34, label %5, !dbg !374, !llvm.loop !375

34:                                               ; preds = %31, %1
  ret void, !dbg !378
}

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local void @BtlObjDraw_DrawModelFade(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlObjDraw_IsInList(i32 noundef %0, ptr noundef readnone captures(address) %1) local_unnamed_addr #0 !dbg !380 {
    #dbg_value(i32 %0, !384, !DIExpression(), !388)
    #dbg_value(ptr %1, !385, !DIExpression(), !388)
  %3 = tail call ptr @BtlObjVis_GetList(i32 noundef %0) #2, !dbg !389
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !390
    #dbg_value(ptr addrspace(271) %4, !386, !DIExpression(), !388)
    #dbg_value(i32 0, !387, !DIExpression(), !388)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128
  %6 = load i32, ptr addrspace(271) %5, align 4
  %7 = icmp sgt i32 %6, 0, !dbg !391
  br i1 %7, label %8, label %18, !dbg !393

8:                                                ; preds = %2
  %9 = addrspacecast ptr %1 to ptr addrspace(271)
  br label %13, !dbg !393

10:                                               ; preds = %13
  %11 = add nuw nsw i32 %14, 1, !dbg !394
    #dbg_value(i32 %11, !387, !DIExpression(), !388)
  %12 = icmp eq i32 %11, %6, !dbg !395
  br i1 %12, label %18, label %13, !dbg !396, !llvm.loop !397

13:                                               ; preds = %8, %10
  %14 = phi i32 [ 0, %8 ], [ %11, %10 ]
    #dbg_value(i32 %14, !387, !DIExpression(), !388)
  %15 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %4, i32 %14, !dbg !400
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !400
  %17 = icmp eq ptr addrspace(271) %16, %9, !dbg !403
    #dbg_value(i32 %14, !387, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !388)
  br i1 %17, label %18, label %10, !dbg !404

18:                                               ; preds = %13, %10, %2
  %19 = phi i32 [ 0, %2 ], [ 0, %10 ], [ 1, %13 ], !dbg !388
  ret i32 %19, !dbg !405
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_DrawShadows(i32 noundef %0) local_unnamed_addr #0 !dbg !406 {
    #dbg_value(i32 %0, !408, !DIExpression(), !436)
  tail call void @BtlObjDraw_SetEnv() #2, !dbg !437
  tail call void @Gfx_ClearScreen(i32 noundef 16777215, i32 noundef 0) #2, !dbg !438
  %2 = tail call ptr @BtlObj_GetUsedList() #2, !dbg !439
  %3 = tail call ptr @List_GetHead(ptr noundef %2) #2, !dbg !440
    #dbg_value(ptr addrspace(271) poison, !409, !DIExpression(), !436)
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !441
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !442
  br i1 %5, label %81, label %6, !dbg !443

6:                                                ; preds = %1
  %7 = icmp sgt i32 %0, 0
  br label %8, !dbg !443

8:                                                ; preds = %6, %77
  %9 = phi ptr addrspace(271) [ %4, %6 ], [ %79, %77 ]
  %10 = phi ptr [ %3, %6 ], [ %78, %77 ]
    #dbg_value(i32 0, !419, !DIExpression(), !436)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !444
    #dbg_value(ptr addrspace(271) %11, !420, !DIExpression(), !445)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2640, !dbg !446
    #dbg_value(ptr addrspace(271) %12, !423, !DIExpression(), !445)
    #dbg_value(i32 0, !418, !DIExpression(), !436)
  br i1 %7, label %13, label %77, !dbg !447

13:                                               ; preds = %8, %32
  %14 = phi i32 [ %34, %32 ], [ 0, %8 ]
  %15 = phi i32 [ %33, %32 ], [ 0, %8 ]
    #dbg_value(i32 %14, !418, !DIExpression(), !436)
    #dbg_value(i32 %15, !419, !DIExpression(), !436)
    #dbg_value(i32 %14, !384, !DIExpression(), !448)
    #dbg_value(ptr poison, !385, !DIExpression(), !448)
  %16 = tail call ptr @BtlObjVis_GetList(i32 noundef %14) #2, !dbg !453
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !454
    #dbg_value(ptr addrspace(271) %17, !386, !DIExpression(), !448)
    #dbg_value(i32 0, !387, !DIExpression(), !448)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 128
  %19 = load i32, ptr addrspace(271) %18, align 4
  %20 = icmp sgt i32 %19, 0, !dbg !455
  br i1 %20, label %24, label %32, !dbg !456

21:                                               ; preds = %24
  %22 = add nuw nsw i32 %25, 1, !dbg !457
    #dbg_value(i32 %22, !387, !DIExpression(), !448)
  %23 = icmp eq i32 %22, %19, !dbg !458
  br i1 %23, label %32, label %24, !dbg !459, !llvm.loop !460

24:                                               ; preds = %13, %21
  %25 = phi i32 [ %22, %21 ], [ 0, %13 ]
    #dbg_value(i32 %25, !387, !DIExpression(), !448)
  %26 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %17, i32 %25, !dbg !463
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !463
  %28 = icmp eq ptr addrspace(271) %27, %11, !dbg !464
    #dbg_value(i32 %25, !387, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !448)
  br i1 %28, label %29, label %21, !dbg !465

29:                                               ; preds = %24
  %30 = shl nuw i32 1, %14, !dbg !466
  %31 = or i32 %30, %15, !dbg !466
  br label %32, !dbg !467

32:                                               ; preds = %21, %13, %29
  %33 = phi i32 [ %31, %29 ], [ %15, %13 ], [ %15, %21 ], !dbg !466
    #dbg_value(i32 %33, !419, !DIExpression(), !436)
  %34 = add nuw nsw i32 %14, 1, !dbg !468
    #dbg_value(i32 %34, !418, !DIExpression(), !436)
  %35 = icmp eq i32 %34, %0, !dbg !469
  br i1 %35, label %36, label %13, !dbg !470, !llvm.loop !471

36:                                               ; preds = %32
  %37 = icmp eq i32 %33, 0, !dbg !474
  br i1 %37, label %77, label %38, !dbg !475

38:                                               ; preds = %36
  %39 = load i32, ptr addrspace(271) %12, align 8, !dbg !476
  %40 = and i32 %39, 18, !dbg !477
  %41 = icmp eq i32 %40, 18, !dbg !477
  br i1 %41, label %42, label %77, !dbg !477

42:                                               ; preds = %38
  %43 = and i32 %39, 536870912, !dbg !478
  %44 = icmp eq i32 %43, 0, !dbg !479
  br i1 %44, label %59, label %45, !dbg !480

45:                                               ; preds = %42
  tail call void @ObjGs_AddFlatShadowEnv() #2, !dbg !481
    #dbg_value(i32 0, !418, !DIExpression(), !436)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2656
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2816
  %48 = addrspacecast ptr addrspace(271) %11 to ptr
  br label %49, !dbg !483

49:                                               ; preds = %45, %56
  %50 = phi i32 [ 0, %45 ], [ %57, %56 ]
    #dbg_value(i32 %50, !418, !DIExpression(), !436)
  %51 = shl nuw i32 1, %50, !dbg !484
  %52 = and i32 %51, %33, !dbg !484
  %53 = icmp eq i32 %52, 0, !dbg !484
  br i1 %53, label %56, label %54, !dbg !488

54:                                               ; preds = %49
  %55 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %46, i32 %50, !dbg !489
  store ptr addrspace(271) %55, ptr addrspace(271) %47, align 4, !dbg !491
  tail call void @ObjShadow_BeginFlat(ptr noundef %48) #2, !dbg !492
  br label %56, !dbg !493

56:                                               ; preds = %49, %54
  %57 = add nuw nsw i32 %50, 1, !dbg !494
    #dbg_value(i32 %57, !418, !DIExpression(), !436)
  %58 = icmp eq i32 %57, %0, !dbg !495
  br i1 %58, label %77, label %49, !dbg !496, !llvm.loop !497

59:                                               ; preds = %42
  %60 = and i32 %39, 268435456, !dbg !500
  %61 = icmp eq i32 %60, 0, !dbg !501
  br i1 %61, label %77, label %62, !dbg !502

62:                                               ; preds = %59
  %63 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !503
  tail call void @ObjShadow_BeginRender(ptr noundef %63) #2, !dbg !504
    #dbg_value(i32 0, !418, !DIExpression(), !436)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2656
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2816
  br label %66, !dbg !505

66:                                               ; preds = %62, %74
  %67 = phi i32 [ 0, %62 ], [ %75, %74 ]
    #dbg_value(i32 %67, !418, !DIExpression(), !436)
  %68 = shl nuw i32 1, %67, !dbg !506
  %69 = and i32 %68, %33, !dbg !506
  %70 = icmp eq i32 %69, 0, !dbg !506
  br i1 %70, label %74, label %71, !dbg !507

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %64, i32 %67, !dbg !508
  store ptr addrspace(271) %72, ptr addrspace(271) %65, align 4, !dbg !509
  %73 = tail call ptr @BtlObjVis_GetView(i32 noundef %67) #2, !dbg !510
    #dbg_value(ptr %73, !424, !DIExpression(), !511)
    #dbg_value(ptr addrspace(271) %11, !435, !DIExpression(), !511)
  tail call void @ObjShadow_Draw(ptr noundef %63, ptr noundef %73) #2, !dbg !512
  br label %74, !dbg !513

74:                                               ; preds = %66, %71
  %75 = add nuw nsw i32 %67, 1, !dbg !514
    #dbg_value(i32 %75, !418, !DIExpression(), !436)
  %76 = icmp eq i32 %75, %0, !dbg !515
  br i1 %76, label %77, label %66, !dbg !516, !llvm.loop !517

77:                                               ; preds = %56, %74, %8, %59, %38, %36
  %78 = tail call ptr @List_GetNext(ptr noundef %10) #2, !dbg !520
    #dbg_value(ptr addrspace(271) poison, !409, !DIExpression(), !436)
  %79 = addrspacecast ptr %78 to ptr addrspace(271), !dbg !521
    #dbg_value(ptr addrspace(271) %79, !409, !DIExpression(), !436)
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !522
  br i1 %80, label %81, label %8, !dbg !523, !llvm.loop !524

81:                                               ; preds = %77, %1
  tail call void @ObjShadow_ResetEnv() #2, !dbg !527
  ret void, !dbg !528
}

; Function Attrs: noimplicitfloat
declare !dbg !529 dso_local void @BtlObjDraw_SetEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !532 dso_local void @Gfx_ClearScreen(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !536 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !551 dso_local ptr @BtlObj_GetUsedList() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !554 dso_local void @ObjGs_AddFlatShadowEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local void @ObjShadow_BeginFlat(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local void @ObjShadow_BeginRender(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local void @ObjShadow_Draw(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @ObjShadow_ResetEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjDraw_Draw() local_unnamed_addr #0 !dbg !564 {
  %1 = tail call ptr @BtlObjVis_Get() #2, !dbg !567
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !568
  %3 = load i32, ptr %2, align 4, !dbg !569
    #dbg_value(i32 %3, !566, !DIExpression(), !570)
  %4 = tail call i32 @BtlObjVis_TestFlags(i32 noundef 2) #2, !dbg !571
  %5 = icmp eq i32 %4, 0, !dbg !573
  br i1 %5, label %39, label %6, !dbg !574

6:                                                ; preds = %0
  tail call void @Gfx_ClearScreen(i32 noundef 16777215, i32 noundef -16777216) #2, !dbg !575
  tail call void @BtlObjLight_FindRes0() #2, !dbg !577
    #dbg_value(i32 %3, !258, !DIExpression(), !578)
    #dbg_value(i32 0, !259, !DIExpression(), !578)
  %7 = icmp sgt i32 %3, 0, !dbg !580
  br i1 %7, label %8, label %34, !dbg !581

8:                                                ; preds = %6
  %9 = icmp eq i32 %3, 1
  br label %10, !dbg !581

10:                                               ; preds = %31, %8
  %11 = phi i32 [ 0, %8 ], [ %32, %31 ]
    #dbg_value(i32 %11, !259, !DIExpression(), !578)
    #dbg_value(i32 %11, !195, !DIExpression(), !582)
    #dbg_value(i32 %3, !196, !DIExpression(), !582)
  br i1 %9, label %14, label %12, !dbg !584

12:                                               ; preds = %10
  %13 = tail call ptr @BtlObjVis_GetView(i32 noundef %11) #2, !dbg !585
    #dbg_value(ptr %13, !197, !DIExpression(), !586)
  tail call void @View_Apply(ptr noundef %13, i32 noundef 1) #2, !dbg !587
  br label %14, !dbg !588

14:                                               ; preds = %12, %10
  %15 = tail call ptr @BtlObjVis_GetList(i32 noundef %11) #2, !dbg !589
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !590
    #dbg_value(ptr addrspace(271) %16, !261, !DIExpression(), !578)
    #dbg_value(i32 0, !260, !DIExpression(), !578)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 128
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !591
  %19 = icmp sgt i32 %18, 0, !dbg !592
  br i1 %19, label %20, label %31, !dbg !593

20:                                               ; preds = %14, %20
  %21 = phi i32 [ %28, %20 ], [ 0, %14 ]
    #dbg_value(i32 %21, !260, !DIExpression(), !578)
  %22 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %16, i32 %21, !dbg !594
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !595
    #dbg_value(ptr addrspace(271) %23, !271, !DIExpression(), !596)
    #dbg_value(ptr addrspace(271) %23, !276, !DIExpression(DW_OP_plus_uconst, 2624, DW_OP_stack_value), !596)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2640, !dbg !597
  %25 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %24, i32 %11, !dbg !598
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2800, !dbg !599
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !600
  %27 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !601
  tail call void @BtlObjDraw_DrawModel(ptr noundef %27) #2, !dbg !602
  %28 = add nuw nsw i32 %21, 1, !dbg !603
    #dbg_value(i32 %28, !260, !DIExpression(), !578)
  %29 = load i32, ptr addrspace(271) %17, align 4, !dbg !591
  %30 = icmp slt i32 %28, %29, !dbg !604
  br i1 %30, label %20, label %31, !dbg !605, !llvm.loop !606

31:                                               ; preds = %20, %14
  %32 = add nuw nsw i32 %11, 1, !dbg !609
    #dbg_value(i32 %32, !259, !DIExpression(), !578)
  %33 = icmp eq i32 %32, %3, !dbg !610
  br i1 %33, label %34, label %10, !dbg !611, !llvm.loop !612

34:                                               ; preds = %31, %6
  tail call void @BtlObj_BeginDraw() #2, !dbg !615
  %35 = tail call i32 @BtlObjVis_TestFlags(i32 noundef 8) #2, !dbg !616
  %36 = icmp eq i32 %35, 0, !dbg !618
  br i1 %36, label %38, label %37, !dbg !619

37:                                               ; preds = %34
  tail call void @BtlObjDraw_DrawFadeLists(i32 noundef %3) #3, !dbg !620
  br label %38, !dbg !622

38:                                               ; preds = %37, %34
  tail call void @BtlObjDraw_DrawShadows(i32 noundef %3) #3, !dbg !623
  tail call void @BtlObjDraw_End() #2, !dbg !624
  br label %39, !dbg !625

39:                                               ; preds = %38, %0
  ret void, !dbg !626
}

; Function Attrs: noimplicitfloat
declare !dbg !627 dso_local ptr @BtlObjVis_Get() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local i32 @BtlObjVis_TestFlags(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local void @BtlObjLight_FindRes0() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @BtlObj_BeginDraw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @BtlObjDraw_End() local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #3 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!182, !183, !184, !185, !186, !187, !188}
!llvm.ident = !{!189}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_d_b.c", directory: "/src")
!2 = !{!3, !160, !162}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObj", file: !5, line: 202, baseType: !6)
!5 = !DIFile(filename: "include/battle/btl_obj.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObj", file: !5, line: 185, size: 45952, elements: !7)
!7 = !{!8, !12, !13, !14, !15, !16, !17, !82, !86, !130, !134, !135, !139, !155, !159, !161}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !6, file: !5, line: 186, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !6, file: !5, line: 187, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !6, file: !5, line: 188, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !6, file: !5, line: 189, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !6, file: !5, line: 190, baseType: !9, size: 32, offset: 128)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !6, file: !5, line: 191, baseType: !9, size: 32, offset: 160)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "mdl", scope: !6, file: !5, line: 192, baseType: !18, size: 1248, offset: 192)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjMdl", file: !5, line: 159, baseType: !19)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjMdl", file: !5, line: 153, size: 1248, elements: !20)
!20 = !{!21, !27, !49, !75, !79}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !19, file: !5, line: 154, baseType: !22, size: 320)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 320, elements: !25)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 40)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !19, file: !5, line: 155, baseType: !28, size: 32, offset: 320)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjModel", file: !5, line: 109, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjModel", file: !5, line: 101, size: 480, elements: !31)
!31 = !{!32, !36, !39, !42, !43, !47, !48}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !30, file: !5, line: 102, baseType: !33, size: 96)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 96, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 12)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !30, file: !5, line: 103, baseType: !37, size: 32, offset: 96)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !38)
!38 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "fadeNear", scope: !30, file: !5, line: 104, baseType: !40, size: 32, offset: 128)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !41)
!41 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFar", scope: !30, file: !5, line: 105, baseType: !40, size: 32, offset: 160)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !30, file: !5, line: 106, baseType: !44, size: 128, offset: 192)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "alphaRow", scope: !30, file: !5, line: 107, baseType: !9, size: 32, offset: 320)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !30, file: !5, line: 108, baseType: !44, size: 128, offset: 352)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !19, file: !5, line: 156, baseType: !50, size: 32, offset: 352)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBound", file: !5, line: 98, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBound", file: !5, line: 86, size: 768, elements: !53)
!53 = !{!54, !55, !58, !59, !60, !61, !62, !71, !72, !73, !74}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !52, file: !5, line: 87, baseType: !9, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !52, file: !5, line: 88, baseType: !56, size: 16, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !57)
!57 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !52, file: !5, line: 89, baseType: !56, size: 16, offset: 48)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !52, file: !5, line: 90, baseType: !56, size: 16, offset: 64)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !52, file: !5, line: 91, baseType: !56, size: 16, offset: 80)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !52, file: !5, line: 92, baseType: !9, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !52, file: !5, line: 93, baseType: !63, size: 128, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !64, line: 13, baseType: !65)
!64 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !64, line: 8, size: 128, elements: !66)
!66 = !{!67, !68, !69, !70}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !65, file: !64, line: 9, baseType: !41, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !65, file: !64, line: 10, baseType: !41, size: 32, offset: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !65, file: !64, line: 11, baseType: !41, size: 32, offset: 64)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !65, file: !64, line: 12, baseType: !41, size: 32, offset: 96)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !52, file: !5, line: 94, baseType: !63, size: 128, offset: 256)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !52, file: !5, line: 95, baseType: !63, size: 128, offset: 384)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !52, file: !5, line: 96, baseType: !63, size: 128, offset: 512)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "extent", scope: !52, file: !5, line: 97, baseType: !63, size: 128, offset: 640)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !19, file: !5, line: 157, baseType: !76, size: 832, offset: 384)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 832, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 104)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "anims", scope: !19, file: !5, line: 158, baseType: !80, size: 32, offset: 1216)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !6, file: !5, line: 193, baseType: !83, size: 19552, offset: 1440)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 19552, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 2444)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !6, file: !5, line: 194, baseType: !87, size: 1952, offset: 20992)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjState", file: !5, line: 174, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjState", file: !5, line: 162, size: 1952, elements: !89)
!89 = !{!90, !91, !92, !96, !113, !115, !124, !125, !126, !127, !128}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !88, file: !5, line: 163, baseType: !37, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "viewFlags", scope: !88, file: !5, line: 164, baseType: !37, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !88, file: !5, line: 165, baseType: !93, size: 64, offset: 64)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 64, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 8)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !88, file: !5, line: 166, baseType: !97, size: 1280, offset: 128)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 1280, elements: !111)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjView", file: !5, line: 141, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjView", file: !5, line: 133, size: 640, elements: !100)
!100 = !{!101, !102, !106, !107, !108, !109, !110}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !99, file: !5, line: 134, baseType: !37, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !99, file: !5, line: 135, baseType: !103, size: 224, offset: 32)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 224, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 28)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !99, file: !5, line: 136, baseType: !63, size: 128, offset: 256)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !99, file: !5, line: 137, baseType: !44, size: 128, offset: 384)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !99, file: !5, line: 138, baseType: !40, size: 32, offset: 512)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !99, file: !5, line: 139, baseType: !40, size: 32, offset: 544)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !99, file: !5, line: 140, baseType: !93, size: 64, offset: 576)
!111 = !{!112}
!112 = !DISubrange(count: 2)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !88, file: !5, line: 167, baseType: !114, size: 32, offset: 1408)
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !88, file: !5, line: 168, baseType: !116, size: 192, offset: 1440)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBox", file: !5, line: 124, baseType: !117)
!117 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBox", file: !5, line: 121, size: 192, elements: !118)
!118 = !{!119, !123}
!119 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !117, file: !5, line: 122, baseType: !120, size: 96)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 3)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !117, file: !5, line: 123, baseType: !120, size: 96, offset: 96)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unkCC", scope: !88, file: !5, line: 169, baseType: !44, size: 128, offset: 1632)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC", scope: !88, file: !5, line: 170, baseType: !40, size: 32, offset: 1760)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !88, file: !5, line: 171, baseType: !44, size: 128, offset: 1792)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "alphaAdd", scope: !88, file: !5, line: 172, baseType: !23, size: 8, offset: 1920)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unkF1", scope: !88, file: !5, line: 173, baseType: !129, size: 24, offset: 1928)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 24, elements: !121)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unkB34", scope: !6, file: !5, line: 195, baseType: !131, size: 2528, offset: 22944)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2528, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 316)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "noAnim", scope: !6, file: !5, line: 196, baseType: !9, size: 32, offset: 25472)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unkC74", scope: !6, file: !5, line: 197, baseType: !136, size: 5856, offset: 25504)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 5856, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 732)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !6, file: !5, line: 198, baseType: !140, size: 1344, offset: 31360)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBody", file: !5, line: 182, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBody", file: !5, line: 177, size: 1344, elements: !142)
!142 = !{!143, !147, !153, !154}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !141, file: !5, line: 178, baseType: !144, size: 896)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 896, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 112)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !141, file: !5, line: 179, baseType: !148, size: 192, align: 64, offset: 896)
!148 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBox8", file: !5, line: 130, baseType: !149)
!149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBox8", file: !5, line: 127, size: 192, align: 64, elements: !150)
!150 = !{!151, !152}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !149, file: !5, line: 128, baseType: !120, size: 96)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !149, file: !5, line: 129, baseType: !120, size: 96, offset: 96)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !141, file: !5, line: 180, baseType: !103, size: 224, offset: 1088)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !141, file: !5, line: 181, baseType: !40, size: 32, offset: 1312)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !6, file: !5, line: 199, baseType: !156, size: 13120, offset: 32704)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 13120, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 1640)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "charaWork", scope: !6, file: !5, line: 200, baseType: !160, size: 32, offset: 45824)
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk1664", scope: !6, file: !5, line: 201, baseType: !33, size: 96, offset: 45856)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjFlagBits", file: !5, line: 83, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjFlagBits", file: !5, line: 66, size: 64, align: 64, elements: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "bit0", scope: !164, file: !5, line: 67, baseType: !37, size: 1, flags: DIFlagBitField, extraData: i64 0)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !164, file: !5, line: 68, baseType: !37, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "bit2", scope: !164, file: !5, line: 69, baseType: !37, size: 1, offset: 2, flags: DIFlagBitField, extraData: i64 0)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !164, file: !5, line: 70, baseType: !37, size: 1, offset: 3, flags: DIFlagBitField, extraData: i64 0)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "bits4", scope: !164, file: !5, line: 71, baseType: !37, size: 12, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "colorStage", scope: !164, file: !5, line: 72, baseType: !37, size: 1, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !164, file: !5, line: 73, baseType: !37, size: 1, offset: 17, flags: DIFlagBitField, extraData: i64 0)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !164, file: !5, line: 74, baseType: !37, size: 1, offset: 18, flags: DIFlagBitField, extraData: i64 0)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "black", scope: !164, file: !5, line: 75, baseType: !37, size: 1, offset: 19, flags: DIFlagBitField, extraData: i64 0)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "pass1", scope: !164, file: !5, line: 76, baseType: !37, size: 1, offset: 20, flags: DIFlagBitField, extraData: i64 0)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "pass2", scope: !164, file: !5, line: 77, baseType: !37, size: 1, offset: 21, flags: DIFlagBitField, extraData: i64 0)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "colorC", scope: !164, file: !5, line: 78, baseType: !37, size: 1, offset: 22, flags: DIFlagBitField, extraData: i64 0)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "bit23", scope: !164, file: !5, line: 79, baseType: !37, size: 1, offset: 23, flags: DIFlagBitField, extraData: i64 0)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "bit24", scope: !164, file: !5, line: 80, baseType: !37, size: 1, offset: 24, flags: DIFlagBitField, extraData: i64 0)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "checkNear", scope: !164, file: !5, line: 81, baseType: !37, size: 1, offset: 25, flags: DIFlagBitField, extraData: i64 0)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "bits26", scope: !164, file: !5, line: 82, baseType: !37, size: 6, offset: 26, flags: DIFlagBitField, extraData: i64 0)
!182 = !{i32 7, !"Dwarf Version", i32 4}
!183 = !{i32 2, !"Debug Info Version", i32 3}
!184 = !{i32 1, !"wchar_size", i32 2}
!185 = !{i32 8, !"PIC Level", i32 2}
!186 = !{i32 7, !"uwtable", i32 2}
!187 = !{i32 1, !"MaxTLSAlign", i32 65536}
!188 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!189 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!190 = distinct !DISubprogram(name: "BtlObjDraw_ApplyView", scope: !191, file: !191, line: 34, type: !192, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !194, keyInstructions: true)
!191 = !DIFile(filename: "src/sys/gfxm_d_b.c", directory: "/src")
!192 = !DISubroutineType(types: !193)
!193 = !{null, !9, !9}
!194 = !{!195, !196, !197}
!195 = !DILocalVariable(name: "view", arg: 1, scope: !190, file: !191, line: 34, type: !9)
!196 = !DILocalVariable(name: "count", arg: 2, scope: !190, file: !191, line: 34, type: !9)
!197 = !DILocalVariable(name: "__r2l1", scope: !198, file: !191, line: 36, type: !201)
!198 = distinct !DILexicalBlock(scope: !199, file: !191, line: 36, column: 10)
!199 = distinct !DILexicalBlock(scope: !200, file: !191, line: 35, column: 21)
!200 = distinct !DILexicalBlock(scope: !190, file: !191, line: 35, column: 9)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!202 = !DILocation(line: 0, scope: !190)
!203 = !DILocation(line: 35, column: 15, scope: !200, atomGroup: 1, atomRank: 2)
!204 = !DILocation(line: 35, column: 15, scope: !200, atomGroup: 1, atomRank: 1)
!205 = !DILocation(line: 36, column: 34, scope: !198, atomGroup: 2, atomRank: 2)
!206 = !DILocation(line: 0, scope: !198)
!207 = !DILocation(line: 36, column: 60, scope: !198)
!208 = !DILocation(line: 37, column: 5, scope: !199)
!209 = !DILocation(line: 38, column: 1, scope: !190, atomGroup: 3, atomRank: 1)
!210 = !DISubprogram(name: "BtlObjVis_GetView", scope: !5, file: !5, line: 358, type: !211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!211 = !DISubroutineType(types: !212)
!212 = !{!201, !9}
!213 = !DISubprogram(name: "View_Apply", scope: !214, file: !214, line: 132, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!214 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!215 = !DISubroutineType(types: !216)
!216 = !{null, !217, !9}
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !218, size: 64)
!218 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !214, line: 92, baseType: !219)
!219 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !214, line: 65, size: 4864, align: 128, elements: !220)
!220 = !{!221, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253}
!221 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !219, file: !214, line: 66, baseType: !222, size: 512)
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !64, line: 27, baseType: !223)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !64, line: 25, size: 512, elements: !224)
!224 = !{!225}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !223, file: !64, line: 26, baseType: !226, size: 512)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 512, elements: !227)
!227 = !{!228, !228}
!228 = !DISubrange(count: 4)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !219, file: !214, line: 67, baseType: !222, size: 512, offset: 512)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !219, file: !214, line: 68, baseType: !222, size: 512, offset: 1024)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !219, file: !214, line: 69, baseType: !222, size: 512, offset: 1536)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !219, file: !214, line: 70, baseType: !222, size: 512, offset: 2048)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !219, file: !214, line: 71, baseType: !222, size: 512, offset: 2560)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !219, file: !214, line: 72, baseType: !222, size: 512, offset: 3072)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !219, file: !214, line: 73, baseType: !222, size: 512, offset: 3584)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !219, file: !214, line: 74, baseType: !9, size: 32, offset: 4096)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !219, file: !214, line: 75, baseType: !9, size: 32, offset: 4128)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !219, file: !214, line: 76, baseType: !9, size: 32, offset: 4160)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !219, file: !214, line: 77, baseType: !9, size: 32, offset: 4192)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !219, file: !214, line: 78, baseType: !63, size: 128, offset: 4224)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !219, file: !214, line: 79, baseType: !63, size: 128, offset: 4352)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !219, file: !214, line: 80, baseType: !40, size: 32, offset: 4480)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !219, file: !214, line: 81, baseType: !40, size: 32, offset: 4512)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !219, file: !214, line: 82, baseType: !40, size: 32, offset: 4544)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !219, file: !214, line: 83, baseType: !40, size: 32, offset: 4576)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !219, file: !214, line: 84, baseType: !40, size: 32, offset: 4608)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !219, file: !214, line: 85, baseType: !40, size: 32, offset: 4640)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !219, file: !214, line: 86, baseType: !40, size: 32, offset: 4672)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !219, file: !214, line: 87, baseType: !40, size: 32, offset: 4704)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !219, file: !214, line: 88, baseType: !40, size: 32, offset: 4736)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !219, file: !214, line: 89, baseType: !40, size: 32, offset: 4768)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !219, file: !214, line: 90, baseType: !40, size: 32, offset: 4800)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !219, file: !214, line: 91, baseType: !40, size: 32, offset: 4832)
!254 = distinct !DISubprogram(name: "BtlObjDraw_DrawLists", scope: !191, file: !191, line: 41, type: !255, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !257, keyInstructions: true)
!255 = !DISubroutineType(types: !256)
!256 = !{null, !9}
!257 = !{!258, !259, !260, !261, !271, !276}
!258 = !DILocalVariable(name: "count", arg: 1, scope: !254, file: !191, line: 41, type: !9)
!259 = !DILocalVariable(name: "v", scope: !254, file: !191, line: 42, type: !9)
!260 = !DILocalVariable(name: "i", scope: !254, file: !191, line: 43, type: !9)
!261 = !DILocalVariable(name: "list", scope: !254, file: !191, line: 44, type: !262)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjDrawList", file: !5, line: 319, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjDrawList", file: !5, line: 316, size: 1056, elements: !265)
!265 = !{!266, !270}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !264, file: !5, line: 317, baseType: !267, size: 1024)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3, size: 1024, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 32)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !264, file: !5, line: 318, baseType: !9, size: 32, offset: 1024)
!271 = !DILocalVariable(name: "obj", scope: !272, file: !191, line: 50, type: !3)
!272 = distinct !DILexicalBlock(scope: !273, file: !191, line: 49, column: 43)
!273 = distinct !DILexicalBlock(scope: !274, file: !191, line: 49, column: 9)
!274 = distinct !DILexicalBlock(scope: !275, file: !191, line: 46, column: 33)
!275 = distinct !DILexicalBlock(scope: !254, file: !191, line: 46, column: 5)
!276 = !DILocalVariable(name: "state", scope: !272, file: !191, line: 51, type: !277)
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!278 = !DILocation(line: 0, scope: !254)
!279 = !DILocation(line: 46, column: 19, scope: !275, atomGroup: 40, atomRank: 1)
!280 = !DILocation(line: 46, column: 5, scope: !254, atomGroup: 41, atomRank: 1)
!281 = !DILocation(line: 0, scope: !190, inlinedAt: !282)
!282 = distinct !DILocation(line: 47, column: 9, scope: !274)
!283 = !DILocation(line: 35, column: 15, scope: !200, inlinedAt: !282, atomGroup: 1, atomRank: 1)
!284 = !DILocation(line: 36, column: 34, scope: !198, inlinedAt: !282, atomGroup: 2, atomRank: 2)
!285 = !DILocation(line: 0, scope: !198, inlinedAt: !282)
!286 = !DILocation(line: 36, column: 60, scope: !198, inlinedAt: !282)
!287 = !DILocation(line: 37, column: 5, scope: !199, inlinedAt: !282)
!288 = !DILocation(line: 48, column: 16, scope: !274, atomGroup: 4, atomRank: 3)
!289 = !DILocation(line: 48, column: 16, scope: !274, atomGroup: 4, atomRank: 2)
!290 = !DILocation(line: 49, column: 31, scope: !273)
!291 = !DILocation(line: 49, column: 23, scope: !273, atomGroup: 38, atomRank: 1)
!292 = !DILocation(line: 49, column: 9, scope: !274, atomGroup: 39, atomRank: 1)
!293 = !DILocation(line: 50, column: 43, scope: !272)
!294 = !DILocation(line: 50, column: 43, scope: !272, atomGroup: 8, atomRank: 2)
!295 = !DILocation(line: 0, scope: !272)
!296 = !DILocation(line: 53, column: 35, scope: !272)
!297 = !DILocation(line: 53, column: 28, scope: !272, atomGroup: 10, atomRank: 2)
!298 = !DILocation(line: 53, column: 20, scope: !272)
!299 = !DILocation(line: 53, column: 25, scope: !272, atomGroup: 10, atomRank: 1)
!300 = !DILocation(line: 54, column: 34, scope: !272)
!301 = !DILocation(line: 54, column: 13, scope: !272)
!302 = !DILocation(line: 49, column: 39, scope: !273, atomGroup: 11, atomRank: 2)
!303 = !DILocation(line: 49, column: 23, scope: !273, atomGroup: 6, atomRank: 1)
!304 = !DILocation(line: 49, column: 9, scope: !274, atomGroup: 7, atomRank: 1)
!305 = distinct !{!305, !306, !307}
!306 = !DILocation(line: 49, column: 9, scope: !274)
!307 = !DILocation(line: 55, column: 9, scope: !274)
!308 = !DILocation(line: 46, column: 29, scope: !275, atomGroup: 13, atomRank: 2)
!309 = !DILocation(line: 46, column: 19, scope: !275, atomGroup: 2, atomRank: 1)
!310 = !DILocation(line: 46, column: 5, scope: !254, atomGroup: 3, atomRank: 1)
!311 = distinct !{!311, !312, !313}
!312 = !DILocation(line: 46, column: 5, scope: !254)
!313 = !DILocation(line: 56, column: 5, scope: !254)
!314 = !DILocation(line: 57, column: 1, scope: !254, atomGroup: 15, atomRank: 1)
!315 = !DISubprogram(name: "BtlObjVis_GetList", scope: !5, file: !5, line: 357, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DISubroutineType(types: !317)
!317 = !{!318, !9}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64)
!319 = !DISubprogram(name: "BtlObjDraw_DrawModel", scope: !191, file: !191, line: 21, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !322}
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!323 = distinct !DISubprogram(name: "BtlObjDraw_DrawFadeLists", scope: !191, file: !191, line: 60, type: !255, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !324, keyInstructions: true)
!324 = !{!325, !326, !327, !328, !329, !334}
!325 = !DILocalVariable(name: "count", arg: 1, scope: !323, file: !191, line: 60, type: !9)
!326 = !DILocalVariable(name: "v", scope: !323, file: !191, line: 61, type: !9)
!327 = !DILocalVariable(name: "i", scope: !323, file: !191, line: 62, type: !9)
!328 = !DILocalVariable(name: "list", scope: !323, file: !191, line: 63, type: !262)
!329 = !DILocalVariable(name: "obj", scope: !330, file: !191, line: 69, type: !3)
!330 = distinct !DILexicalBlock(scope: !331, file: !191, line: 68, column: 43)
!331 = distinct !DILexicalBlock(scope: !332, file: !191, line: 68, column: 9)
!332 = distinct !DILexicalBlock(scope: !333, file: !191, line: 65, column: 33)
!333 = distinct !DILexicalBlock(scope: !323, file: !191, line: 65, column: 5)
!334 = !DILocalVariable(name: "state", scope: !330, file: !191, line: 70, type: !277)
!335 = !DILocation(line: 0, scope: !323)
!336 = !DILocation(line: 65, column: 19, scope: !333, atomGroup: 44, atomRank: 1)
!337 = !DILocation(line: 65, column: 5, scope: !323, atomGroup: 45, atomRank: 1)
!338 = !DILocation(line: 0, scope: !190, inlinedAt: !339)
!339 = distinct !DILocation(line: 66, column: 9, scope: !332)
!340 = !DILocation(line: 35, column: 15, scope: !200, inlinedAt: !339, atomGroup: 1, atomRank: 1)
!341 = !DILocation(line: 36, column: 34, scope: !198, inlinedAt: !339, atomGroup: 2, atomRank: 2)
!342 = !DILocation(line: 0, scope: !198, inlinedAt: !339)
!343 = !DILocation(line: 36, column: 60, scope: !198, inlinedAt: !339)
!344 = !DILocation(line: 37, column: 5, scope: !199, inlinedAt: !339)
!345 = !DILocation(line: 67, column: 16, scope: !332, atomGroup: 4, atomRank: 3)
!346 = !DILocation(line: 67, column: 16, scope: !332, atomGroup: 4, atomRank: 2)
!347 = !DILocation(line: 68, column: 31, scope: !331)
!348 = !DILocation(line: 68, column: 23, scope: !331, atomGroup: 42, atomRank: 1)
!349 = !DILocation(line: 68, column: 9, scope: !332, atomGroup: 43, atomRank: 1)
!350 = !DILocation(line: 69, column: 43, scope: !330)
!351 = !DILocation(line: 69, column: 43, scope: !330, atomGroup: 8, atomRank: 2)
!352 = !DILocation(line: 0, scope: !330)
!353 = !DILocation(line: 72, column: 35, scope: !330)
!354 = !DILocation(line: 72, column: 28, scope: !330, atomGroup: 10, atomRank: 2)
!355 = !DILocation(line: 72, column: 20, scope: !330)
!356 = !DILocation(line: 72, column: 25, scope: !330, atomGroup: 10, atomRank: 1)
!357 = !DILocation(line: 73, column: 30, scope: !358)
!358 = distinct !DILexicalBlock(scope: !330, file: !191, line: 73, column: 17)
!359 = !DILocation(line: 73, column: 36, scope: !358)
!360 = !DILocation(line: 73, column: 36, scope: !358, atomGroup: 11, atomRank: 2)
!361 = !DILocation(line: 73, column: 36, scope: !358, atomGroup: 11, atomRank: 1)
!362 = !DILocation(line: 74, column: 42, scope: !363)
!363 = distinct !DILexicalBlock(scope: !358, file: !191, line: 73, column: 43)
!364 = !DILocation(line: 74, column: 17, scope: !363)
!365 = !DILocation(line: 75, column: 13, scope: !363)
!366 = !DILocation(line: 68, column: 39, scope: !331, atomGroup: 12, atomRank: 2)
!367 = !DILocation(line: 68, column: 23, scope: !331, atomGroup: 6, atomRank: 1)
!368 = !DILocation(line: 68, column: 9, scope: !332, atomGroup: 7, atomRank: 1)
!369 = distinct !{!369, !370, !371}
!370 = !DILocation(line: 68, column: 9, scope: !332)
!371 = !DILocation(line: 76, column: 9, scope: !332)
!372 = !DILocation(line: 65, column: 29, scope: !333, atomGroup: 14, atomRank: 2)
!373 = !DILocation(line: 65, column: 19, scope: !333, atomGroup: 2, atomRank: 1)
!374 = !DILocation(line: 65, column: 5, scope: !323, atomGroup: 3, atomRank: 1)
!375 = distinct !{!375, !376, !377}
!376 = !DILocation(line: 65, column: 5, scope: !323)
!377 = !DILocation(line: 77, column: 5, scope: !323)
!378 = !DILocation(line: 78, column: 1, scope: !323, atomGroup: 16, atomRank: 1)
!379 = !DISubprogram(name: "BtlObjDraw_DrawModelFade", scope: !191, file: !191, line: 22, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = distinct !DISubprogram(name: "BtlObjDraw_IsInList", scope: !191, file: !191, line: 81, type: !381, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !383, keyInstructions: true)
!381 = !DISubroutineType(types: !382)
!382 = !{!9, !9, !322}
!383 = !{!384, !385, !386, !387}
!384 = !DILocalVariable(name: "view", arg: 1, scope: !380, file: !191, line: 81, type: !9)
!385 = !DILocalVariable(name: "obj", arg: 2, scope: !380, file: !191, line: 81, type: !322)
!386 = !DILocalVariable(name: "list", scope: !380, file: !191, line: 82, type: !262)
!387 = !DILocalVariable(name: "i", scope: !380, file: !191, line: 83, type: !9)
!388 = !DILocation(line: 0, scope: !380)
!389 = !DILocation(line: 82, column: 44, scope: !380, atomGroup: 1, atomRank: 3)
!390 = !DILocation(line: 82, column: 44, scope: !380, atomGroup: 1, atomRank: 2)
!391 = !DILocation(line: 85, column: 19, scope: !392, atomGroup: 46, atomRank: 1)
!392 = distinct !DILexicalBlock(scope: !380, file: !191, line: 85, column: 5)
!393 = !DILocation(line: 85, column: 5, scope: !380, atomGroup: 47, atomRank: 1)
!394 = !DILocation(line: 85, column: 35, scope: !392, atomGroup: 7, atomRank: 2)
!395 = !DILocation(line: 85, column: 19, scope: !392, atomGroup: 3, atomRank: 1)
!396 = !DILocation(line: 85, column: 5, scope: !380, atomGroup: 4, atomRank: 1)
!397 = distinct !{!397, !398, !399}
!398 = !DILocation(line: 85, column: 5, scope: !380)
!399 = !DILocation(line: 89, column: 5, scope: !380)
!400 = !DILocation(line: 86, column: 13, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !191, line: 86, column: 13)
!402 = distinct !DILexicalBlock(scope: !392, file: !191, line: 85, column: 39)
!403 = !DILocation(line: 86, column: 27, scope: !401, atomGroup: 5, atomRank: 2)
!404 = !DILocation(line: 86, column: 27, scope: !401, atomGroup: 5, atomRank: 1)
!405 = !DILocation(line: 91, column: 1, scope: !380, atomGroup: 10, atomRank: 1)
!406 = distinct !DISubprogram(name: "BtlObjDraw_DrawShadows", scope: !191, file: !191, line: 95, type: !255, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !407, keyInstructions: true)
!407 = !{!408, !409, !418, !419, !420, !423, !424, !435}
!408 = !DILocalVariable(name: "count", arg: 1, scope: !406, file: !191, line: 95, type: !9)
!409 = !DILocalVariable(name: "node", scope: !406, file: !191, line: 96, type: !410)
!410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !411, size: 32)
!411 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !412, line: 10, baseType: !413)
!412 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!413 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !412, line: 7, size: 64, elements: !414)
!414 = !{!415, !417}
!415 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !413, file: !412, line: 8, baseType: !416, size: 32)
!416 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !413, size: 32)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !413, file: !412, line: 9, baseType: !416, size: 32, offset: 32)
!418 = !DILocalVariable(name: "i", scope: !406, file: !191, line: 97, type: !9)
!419 = !DILocalVariable(name: "mask", scope: !406, file: !191, line: 98, type: !9)
!420 = !DILocalVariable(name: "obj", scope: !421, file: !191, line: 103, type: !3)
!421 = distinct !DILexicalBlock(scope: !422, file: !191, line: 102, column: 91)
!422 = distinct !DILexicalBlock(scope: !406, file: !191, line: 102, column: 5)
!423 = !DILocalVariable(name: "state", scope: !421, file: !191, line: 104, type: !277)
!424 = !DILocalVariable(name: "__r2l2", scope: !425, file: !191, line: 128, type: !201)
!425 = distinct !DILexicalBlock(scope: !426, file: !191, line: 128, column: 26)
!426 = distinct !DILexicalBlock(scope: !427, file: !191, line: 126, column: 42)
!427 = distinct !DILexicalBlock(scope: !428, file: !191, line: 126, column: 25)
!428 = distinct !DILexicalBlock(scope: !429, file: !191, line: 125, column: 45)
!429 = distinct !DILexicalBlock(scope: !430, file: !191, line: 125, column: 17)
!430 = distinct !DILexicalBlock(scope: !431, file: !191, line: 123, column: 55)
!431 = distinct !DILexicalBlock(scope: !432, file: !191, line: 123, column: 24)
!432 = distinct !DILexicalBlock(scope: !433, file: !191, line: 115, column: 17)
!433 = distinct !DILexicalBlock(scope: !434, file: !191, line: 114, column: 166)
!434 = distinct !DILexicalBlock(scope: !421, file: !191, line: 114, column: 13)
!435 = !DILocalVariable(name: "__r2l3", scope: !425, file: !191, line: 128, type: !3)
!436 = !DILocation(line: 0, scope: !406)
!437 = !DILocation(line: 100, column: 5, scope: !406)
!438 = !DILocation(line: 101, column: 5, scope: !406)
!439 = !DILocation(line: 102, column: 30, scope: !406)
!440 = !DILocation(line: 102, column: 17, scope: !406, atomGroup: 1, atomRank: 3)
!441 = !DILocation(line: 102, scope: !406, atomGroup: 55, atomRank: 2)
!442 = !DILocation(line: 102, column: 58, scope: !422, atomGroup: 56, atomRank: 1)
!443 = !DILocation(line: 102, column: 5, scope: !406, atomGroup: 57, atomRank: 1)
!444 = !DILocation(line: 107, column: 69, scope: !421, atomGroup: 5, atomRank: 2)
!445 = !DILocation(line: 0, scope: !421)
!446 = !DILocation(line: 108, column: 23, scope: !421, atomGroup: 6, atomRank: 2)
!447 = !DILocation(line: 109, column: 9, scope: !421, atomGroup: 50, atomRank: 1)
!448 = !DILocation(line: 0, scope: !380, inlinedAt: !449)
!449 = distinct !DILocation(line: 110, column: 17, scope: !450)
!450 = distinct !DILexicalBlock(scope: !451, file: !191, line: 110, column: 17)
!451 = distinct !DILexicalBlock(scope: !452, file: !191, line: 109, column: 37)
!452 = distinct !DILexicalBlock(scope: !421, file: !191, line: 109, column: 9)
!453 = !DILocation(line: 82, column: 44, scope: !380, inlinedAt: !449, atomGroup: 1, atomRank: 3)
!454 = !DILocation(line: 82, column: 44, scope: !380, inlinedAt: !449, atomGroup: 1, atomRank: 2)
!455 = !DILocation(line: 85, column: 19, scope: !392, inlinedAt: !449, atomGroup: 46, atomRank: 1)
!456 = !DILocation(line: 85, column: 5, scope: !380, inlinedAt: !449, atomGroup: 47, atomRank: 1)
!457 = !DILocation(line: 85, column: 35, scope: !392, inlinedAt: !449, atomGroup: 7, atomRank: 2)
!458 = !DILocation(line: 85, column: 19, scope: !392, inlinedAt: !449, atomGroup: 3, atomRank: 1)
!459 = !DILocation(line: 85, column: 5, scope: !380, inlinedAt: !449, atomGroup: 4, atomRank: 1)
!460 = distinct !{!460, !461, !462}
!461 = !DILocation(line: 85, column: 5, scope: !380, inlinedAt: !449)
!462 = !DILocation(line: 89, column: 5, scope: !380, inlinedAt: !449)
!463 = !DILocation(line: 86, column: 13, scope: !401, inlinedAt: !449)
!464 = !DILocation(line: 86, column: 27, scope: !401, inlinedAt: !449, atomGroup: 5, atomRank: 2)
!465 = !DILocation(line: 86, column: 27, scope: !401, inlinedAt: !449, atomGroup: 5, atomRank: 1)
!466 = !DILocation(line: 110, column: 17, scope: !450, atomGroup: 10, atomRank: 1)
!467 = !DILocation(line: 110, column: 17, scope: !450)
!468 = !DILocation(line: 109, column: 33, scope: !452, atomGroup: 12, atomRank: 2)
!469 = !DILocation(line: 109, column: 23, scope: !452, atomGroup: 8, atomRank: 1)
!470 = !DILocation(line: 109, column: 9, scope: !421, atomGroup: 9, atomRank: 1)
!471 = distinct !{!471, !472, !473}
!472 = !DILocation(line: 109, column: 9, scope: !421)
!473 = !DILocation(line: 113, column: 9, scope: !421)
!474 = !DILocation(line: 114, column: 18, scope: !434, atomGroup: 14, atomRank: 2)
!475 = !DILocation(line: 114, column: 23, scope: !434, atomGroup: 14, atomRank: 1)
!476 = !DILocation(line: 114, column: 85, scope: !434)
!477 = !DILocation(line: 114, column: 93, scope: !434, atomGroup: 15, atomRank: 1)
!478 = !DILocation(line: 115, column: 34, scope: !432)
!479 = !DILocation(line: 115, column: 34, scope: !432, atomGroup: 17, atomRank: 2)
!480 = !DILocation(line: 115, column: 34, scope: !432, atomGroup: 17, atomRank: 1)
!481 = !DILocation(line: 116, column: 17, scope: !482)
!482 = distinct !DILexicalBlock(scope: !432, file: !191, line: 115, column: 48)
!483 = !DILocation(line: 117, column: 17, scope: !482, atomGroup: 52, atomRank: 1)
!484 = !DILocation(line: 118, column: 37, scope: !485, atomGroup: 21, atomRank: 2)
!485 = distinct !DILexicalBlock(scope: !486, file: !191, line: 118, column: 25)
!486 = distinct !DILexicalBlock(scope: !487, file: !191, line: 117, column: 45)
!487 = distinct !DILexicalBlock(scope: !482, file: !191, line: 117, column: 17)
!488 = !DILocation(line: 118, column: 37, scope: !485, atomGroup: 21, atomRank: 1)
!489 = !DILocation(line: 119, column: 40, scope: !490, atomGroup: 22, atomRank: 2)
!490 = distinct !DILexicalBlock(scope: !485, file: !191, line: 118, column: 42)
!491 = !DILocation(line: 119, column: 37, scope: !490, atomGroup: 22, atomRank: 1)
!492 = !DILocation(line: 120, column: 25, scope: !490)
!493 = !DILocation(line: 121, column: 21, scope: !490)
!494 = !DILocation(line: 117, column: 41, scope: !487, atomGroup: 23, atomRank: 2)
!495 = !DILocation(line: 117, column: 31, scope: !487, atomGroup: 19, atomRank: 1)
!496 = !DILocation(line: 117, column: 17, scope: !482, atomGroup: 20, atomRank: 1)
!497 = distinct !{!497, !498, !499}
!498 = !DILocation(line: 117, column: 17, scope: !482)
!499 = !DILocation(line: 122, column: 17, scope: !482)
!500 = !DILocation(line: 123, column: 41, scope: !431)
!501 = !DILocation(line: 123, column: 41, scope: !431, atomGroup: 25, atomRank: 2)
!502 = !DILocation(line: 123, column: 41, scope: !431, atomGroup: 25, atomRank: 1)
!503 = !DILocation(line: 124, column: 39, scope: !430)
!504 = !DILocation(line: 124, column: 17, scope: !430)
!505 = !DILocation(line: 125, column: 17, scope: !430, atomGroup: 54, atomRank: 1)
!506 = !DILocation(line: 126, column: 37, scope: !427, atomGroup: 29, atomRank: 2)
!507 = !DILocation(line: 126, column: 37, scope: !427, atomGroup: 29, atomRank: 1)
!508 = !DILocation(line: 127, column: 40, scope: !426, atomGroup: 30, atomRank: 2)
!509 = !DILocation(line: 127, column: 37, scope: !426, atomGroup: 30, atomRank: 1)
!510 = !DILocation(line: 128, column: 50, scope: !425, atomGroup: 31, atomRank: 2)
!511 = !DILocation(line: 0, scope: !425)
!512 = !DILocation(line: 128, column: 101, scope: !425)
!513 = !DILocation(line: 129, column: 21, scope: !426)
!514 = !DILocation(line: 125, column: 41, scope: !429, atomGroup: 33, atomRank: 2)
!515 = !DILocation(line: 125, column: 31, scope: !429, atomGroup: 27, atomRank: 1)
!516 = !DILocation(line: 125, column: 17, scope: !430, atomGroup: 28, atomRank: 1)
!517 = distinct !{!517, !518, !519}
!518 = !DILocation(line: 125, column: 17, scope: !430)
!519 = !DILocation(line: 130, column: 17, scope: !430)
!520 = !DILocation(line: 102, column: 71, scope: !422, atomGroup: 35, atomRank: 3)
!521 = !DILocation(line: 102, scope: !406, atomGroup: 1, atomRank: 2)
!522 = !DILocation(line: 102, column: 58, scope: !422, atomGroup: 2, atomRank: 1)
!523 = !DILocation(line: 102, column: 5, scope: !406, atomGroup: 3, atomRank: 1)
!524 = distinct !{!524, !525, !526}
!525 = !DILocation(line: 102, column: 5, scope: !406)
!526 = !DILocation(line: 133, column: 5, scope: !406)
!527 = !DILocation(line: 134, column: 5, scope: !406)
!528 = !DILocation(line: 135, column: 1, scope: !406, atomGroup: 37, atomRank: 1)
!529 = !DISubprogram(name: "BtlObjDraw_SetEnv", scope: !191, file: !191, line: 23, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!530 = !DISubroutineType(types: !531)
!531 = !{null}
!532 = !DISubprogram(name: "Gfx_ClearScreen", scope: !533, file: !533, line: 120, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!533 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!534 = !DISubroutineType(types: !535)
!535 = !{null, !9, !37}
!536 = !DISubprogram(name: "List_GetHead", scope: !412, file: !412, line: 38, type: !537, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!537 = !DISubroutineType(types: !538)
!538 = !{!539, !540}
!539 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !411, size: 64)
!540 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !541, size: 64)
!541 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !412, line: 20, baseType: !542)
!542 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !412, line: 16, size: 96, elements: !543)
!543 = !{!544, !545, !546}
!544 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !542, file: !412, line: 17, baseType: !410, size: 32)
!545 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !542, file: !412, line: 18, baseType: !410, size: 32, offset: 32)
!546 = !DIDerivedType(tag: DW_TAG_member, scope: !542, file: !412, line: 19, baseType: !547, size: 32, offset: 64)
!547 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !542, file: !412, line: 19, size: 32, elements: !548)
!548 = !{!549, !550}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !547, file: !412, line: 19, baseType: !9, size: 32)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !547, file: !412, line: 19, baseType: !410, size: 32)
!551 = !DISubprogram(name: "BtlObj_GetUsedList", scope: !5, file: !5, line: 388, type: !552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!552 = !DISubroutineType(types: !553)
!553 = !{!540}
!554 = !DISubprogram(name: "ObjGs_AddFlatShadowEnv", scope: !191, file: !191, line: 25, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!555 = !DISubprogram(name: "ObjShadow_BeginFlat", scope: !191, file: !191, line: 26, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubprogram(name: "ObjShadow_BeginRender", scope: !191, file: !191, line: 27, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubprogram(name: "ObjShadow_Draw", scope: !191, file: !191, line: 28, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !322, !201}
!560 = !DISubprogram(name: "List_GetNext", scope: !412, file: !412, line: 51, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubroutineType(types: !562)
!562 = !{!539, !539}
!563 = !DISubprogram(name: "ObjShadow_ResetEnv", scope: !191, file: !191, line: 29, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = distinct !DISubprogram(name: "BtlObjDraw_Draw", scope: !191, file: !191, line: 139, type: !530, scopeLine: 139, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !565, keyInstructions: true)
!565 = !{!566}
!566 = !DILocalVariable(name: "count", scope: !564, file: !191, line: 140, type: !9)
!567 = !DILocation(line: 140, column: 17, scope: !564)
!568 = !DILocation(line: 140, column: 34, scope: !564)
!569 = !DILocation(line: 140, column: 34, scope: !564, atomGroup: 1, atomRank: 2)
!570 = !DILocation(line: 0, scope: !564)
!571 = !DILocation(line: 142, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !564, file: !191, line: 142, column: 9)
!573 = !DILocation(line: 142, column: 9, scope: !572, atomGroup: 2, atomRank: 2)
!574 = !DILocation(line: 142, column: 9, scope: !572, atomGroup: 2, atomRank: 1)
!575 = !DILocation(line: 143, column: 9, scope: !576)
!576 = distinct !DILexicalBlock(scope: !572, file: !191, line: 142, column: 35)
!577 = !DILocation(line: 144, column: 9, scope: !576)
!578 = !DILocation(line: 0, scope: !254, inlinedAt: !579)
!579 = distinct !DILocation(line: 145, column: 9, scope: !576)
!580 = !DILocation(line: 46, column: 19, scope: !275, inlinedAt: !579, atomGroup: 40, atomRank: 1)
!581 = !DILocation(line: 46, column: 5, scope: !254, inlinedAt: !579, atomGroup: 41, atomRank: 1)
!582 = !DILocation(line: 0, scope: !190, inlinedAt: !583)
!583 = distinct !DILocation(line: 47, column: 9, scope: !274, inlinedAt: !579)
!584 = !DILocation(line: 35, column: 15, scope: !200, inlinedAt: !583, atomGroup: 1, atomRank: 1)
!585 = !DILocation(line: 36, column: 34, scope: !198, inlinedAt: !583, atomGroup: 2, atomRank: 2)
!586 = !DILocation(line: 0, scope: !198, inlinedAt: !583)
!587 = !DILocation(line: 36, column: 60, scope: !198, inlinedAt: !583)
!588 = !DILocation(line: 37, column: 5, scope: !199, inlinedAt: !583)
!589 = !DILocation(line: 48, column: 16, scope: !274, inlinedAt: !579, atomGroup: 4, atomRank: 3)
!590 = !DILocation(line: 48, column: 16, scope: !274, inlinedAt: !579, atomGroup: 4, atomRank: 2)
!591 = !DILocation(line: 49, column: 31, scope: !273, inlinedAt: !579)
!592 = !DILocation(line: 49, column: 23, scope: !273, inlinedAt: !579, atomGroup: 38, atomRank: 1)
!593 = !DILocation(line: 49, column: 9, scope: !274, inlinedAt: !579, atomGroup: 39, atomRank: 1)
!594 = !DILocation(line: 50, column: 43, scope: !272, inlinedAt: !579)
!595 = !DILocation(line: 50, column: 43, scope: !272, inlinedAt: !579, atomGroup: 8, atomRank: 2)
!596 = !DILocation(line: 0, scope: !272, inlinedAt: !579)
!597 = !DILocation(line: 53, column: 35, scope: !272, inlinedAt: !579)
!598 = !DILocation(line: 53, column: 28, scope: !272, inlinedAt: !579, atomGroup: 10, atomRank: 2)
!599 = !DILocation(line: 53, column: 20, scope: !272, inlinedAt: !579)
!600 = !DILocation(line: 53, column: 25, scope: !272, inlinedAt: !579, atomGroup: 10, atomRank: 1)
!601 = !DILocation(line: 54, column: 34, scope: !272, inlinedAt: !579)
!602 = !DILocation(line: 54, column: 13, scope: !272, inlinedAt: !579)
!603 = !DILocation(line: 49, column: 39, scope: !273, inlinedAt: !579, atomGroup: 11, atomRank: 2)
!604 = !DILocation(line: 49, column: 23, scope: !273, inlinedAt: !579, atomGroup: 6, atomRank: 1)
!605 = !DILocation(line: 49, column: 9, scope: !274, inlinedAt: !579, atomGroup: 7, atomRank: 1)
!606 = distinct !{!606, !607, !608}
!607 = !DILocation(line: 49, column: 9, scope: !274, inlinedAt: !579)
!608 = !DILocation(line: 55, column: 9, scope: !274, inlinedAt: !579)
!609 = !DILocation(line: 46, column: 29, scope: !275, inlinedAt: !579, atomGroup: 13, atomRank: 2)
!610 = !DILocation(line: 46, column: 19, scope: !275, inlinedAt: !579, atomGroup: 2, atomRank: 1)
!611 = !DILocation(line: 46, column: 5, scope: !254, inlinedAt: !579, atomGroup: 3, atomRank: 1)
!612 = distinct !{!612, !613, !614}
!613 = !DILocation(line: 46, column: 5, scope: !254, inlinedAt: !579)
!614 = !DILocation(line: 56, column: 5, scope: !254, inlinedAt: !579)
!615 = !DILocation(line: 146, column: 9, scope: !576)
!616 = !DILocation(line: 147, column: 13, scope: !617)
!617 = distinct !DILexicalBlock(scope: !576, file: !191, line: 147, column: 13)
!618 = !DILocation(line: 147, column: 13, scope: !617, atomGroup: 3, atomRank: 2)
!619 = !DILocation(line: 147, column: 13, scope: !617, atomGroup: 3, atomRank: 1)
!620 = !DILocation(line: 148, column: 13, scope: !621)
!621 = distinct !DILexicalBlock(scope: !617, file: !191, line: 147, column: 39)
!622 = !DILocation(line: 149, column: 9, scope: !621)
!623 = !DILocation(line: 150, column: 9, scope: !576)
!624 = !DILocation(line: 151, column: 9, scope: !576)
!625 = !DILocation(line: 152, column: 5, scope: !576)
!626 = !DILocation(line: 153, column: 1, scope: !564, atomGroup: 4, atomRank: 1)
!627 = !DISubprogram(name: "BtlObjVis_Get", scope: !5, file: !5, line: 350, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!628 = !DISubroutineType(types: !629)
!629 = !{!630}
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !631, size: 64)
!631 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjVis", file: !5, line: 329, baseType: !632)
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjVis", file: !5, line: 322, size: 2272, elements: !633)
!633 = !{!634, !635, !636, !637, !639}
!634 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !632, file: !5, line: 323, baseType: !37, size: 32)
!635 = !DIDerivedType(tag: DW_TAG_member, name: "allocBits", scope: !632, file: !5, line: 324, baseType: !37, size: 32, offset: 32)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "viewCount", scope: !632, file: !5, line: 326, baseType: !9, size: 32, offset: 64)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !632, file: !5, line: 327, baseType: !638, size: 64, offset: 96)
!638 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 64, elements: !111)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "lists", scope: !632, file: !5, line: 328, baseType: !640, size: 2112, offset: 160)
!640 = !DICompositeType(tag: DW_TAG_array_type, baseType: !263, size: 2112, elements: !111)
!641 = !DISubprogram(name: "BtlObjVis_TestFlags", scope: !5, file: !5, line: 356, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{!9, !37}
!644 = !DISubprogram(name: "BtlObjLight_FindRes0", scope: !5, file: !5, line: 367, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubprogram(name: "BtlObj_BeginDraw", scope: !5, file: !5, line: 424, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubprogram(name: "BtlObjDraw_End", scope: !191, file: !191, line: 24, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
