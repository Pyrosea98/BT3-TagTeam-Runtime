; ModuleID = '/src/port/build/gen/src/src/sys/gfxm_e_b.c'
source_filename = "/src/port/build/gen/src/src/sys/gfxm_e_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PortModelNode = type { i32, i32, i32 }
%struct.ObjVec8 = type { float, float, float, float }
%struct.ObjPlane8 = type { float, float, float, float }
%struct.TexEntry = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [8 x i8], i64, i32, i32 }
%struct.ObjShadowTri = type { [3 x %struct.Vec4], %struct.Vec4 }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.ColBoxE = type { [3 x float], [3 x float] }
%struct.ObjShadow = type { %struct.SListNode, [12 x i8], [128 x %struct.ObjShadowTri], i32, i32, float, i32, %struct.Vec4, i32, [12 x i8] }
%struct.SListNode = type { i32 }

@sPortModelNodes = internal global [512 x %struct.PortModelNode] zeroinitializer, align 16, !dbg !0
@__const.ObjShadow_MakeLightMtx.angles = private unnamed_addr constant %struct.ObjVec8 { float 0x3FF921FB40000000, float 0xBFF921FB40000000, float 0.000000e+00, float 1.000000e+00 }, align 8
@__const.ObjShadow_LoadProg.plane = private unnamed_addr constant %struct.ObjPlane8 { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 8
@__const.ObjShadow_Update.down = private unnamed_addr constant %struct.ObjVec8 { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_InitAlphaSlots(ptr readnone captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !289 {
    #dbg_value(ptr poison, !295, !DIExpression(), !315)
    #dbg_value(ptr %1, !296, !DIExpression(), !315)
    #dbg_value(i32 %2, !297, !DIExpression(), !315)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !316
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !317
    #dbg_value(ptr addrspace(271) %5, !298, !DIExpression(), !315)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !318
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !319
    #dbg_value(ptr addrspace(271) %7, !299, !DIExpression(), !315)
    #dbg_value(i32 %2, !297, !DIExpression(DW_OP_constu, 15, DW_OP_mul, DW_OP_stack_value), !315)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !320
  %9 = load i8, ptr addrspace(271) %8, align 4, !dbg !321
  %10 = zext i8 %9 to i32, !dbg !322
    #dbg_value(i32 %10, !302, !DIExpression(), !315)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 78, !dbg !323
  %12 = load i8, ptr addrspace(271) %11, align 2, !dbg !324
  %13 = zext i8 %12 to i32, !dbg !325
    #dbg_value(i32 %13, !300, !DIExpression(), !315)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 79, !dbg !326
  %15 = load i8, ptr addrspace(271) %14, align 1, !dbg !327
    #dbg_value(i8 %15, !301, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !315)
  %16 = icmp ne i8 %9, 0, !dbg !328
    #dbg_value(i32 poison, !302, !DIExpression(), !315)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !330
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !331
  %19 = tail call ptr @memset(ptr noundef %18, i32 noundef 0, i32 noundef 16) #10, !dbg !332
    #dbg_value(i32 0, !303, !DIExpression(), !315)
  %20 = load i32, ptr addrspace(271) %7, align 4, !dbg !333
  %21 = icmp eq i32 %20, 0, !dbg !334
  br i1 %21, label %76, label %22, !dbg !335

22:                                               ; preds = %3
  %23 = zext i8 %15 to i32, !dbg !336
    #dbg_value(i32 %23, !301, !DIExpression(), !315)
  %24 = add nuw nsw i32 %23, %13
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16
  %26 = trunc i32 %2 to i8
  %27 = mul i8 %26, 15
  br label %28, !dbg !335

28:                                               ; preds = %22, %72
  %29 = phi i32 [ %20, %22 ], [ %73, %72 ]
  %30 = phi i32 [ 0, %22 ], [ %74, %72 ]
    #dbg_value(i32 %30, !303, !DIExpression(), !315)
  %31 = icmp samesign uge i32 %30, %13, !dbg !337
  %32 = icmp samesign ult i32 %30, %24
  %33 = select i1 %31, i1 %32, i1 false, !dbg !338
  br i1 %33, label %34, label %72, !dbg !338

34:                                               ; preds = %28
  %35 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !339
  %36 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %35, i32 %30, !dbg !340
    #dbg_value(ptr addrspace(271) %36, !305, !DIExpression(), !341)
    #dbg_value(i8 poison, !310, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !341)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 44, !dbg !342
  %38 = load i8, ptr addrspace(271) %37, align 4, !dbg !343
    #dbg_value(i8 %38, !311, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !341)
  %39 = icmp eq i32 %30, %10, !dbg !344
  %40 = and i1 %16, %39, !dbg !344
  br i1 %40, label %65, label %41, !dbg !345

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 45, !dbg !346
  %43 = load i8, ptr addrspace(271) %42, align 1, !dbg !347
    #dbg_value(i8 %43, !310, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !341)
  %44 = icmp ugt i8 %43, -128, !dbg !348
  %45 = select i1 %44, i8 127, i8 %43, !dbg !350
    #dbg_value(i8 %45, !310, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !341)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 60, !dbg !351
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !352
    #dbg_value(ptr addrspace(271) %47, !312, !DIExpression(), !353)
    #dbg_value(i32 15, !304, !DIExpression(), !315)
  %48 = add i8 %38, %27
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 159, !dbg !354
  store i8 %48, ptr addrspace(271) %49, align 1, !dbg !357
    #dbg_value(i32 14, !304, !DIExpression(), !315)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 155, !dbg !354
  store i8 %48, ptr addrspace(271) %50, align 1, !dbg !358
    #dbg_value(i32 13, !304, !DIExpression(), !315)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 151, !dbg !354
  store i8 %48, ptr addrspace(271) %51, align 1, !dbg !359
    #dbg_value(i32 12, !304, !DIExpression(), !315)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 147, !dbg !354
  store i8 %48, ptr addrspace(271) %52, align 1, !dbg !360
    #dbg_value(i32 11, !304, !DIExpression(), !315)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 143, !dbg !354
  store i8 %48, ptr addrspace(271) %53, align 1, !dbg !361
    #dbg_value(i32 10, !304, !DIExpression(), !315)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 139, !dbg !354
  store i8 %48, ptr addrspace(271) %54, align 1, !dbg !362
    #dbg_value(i32 9, !304, !DIExpression(), !315)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 135, !dbg !354
  store i8 %48, ptr addrspace(271) %55, align 1, !dbg !363
    #dbg_value(i32 8, !304, !DIExpression(), !315)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 131, !dbg !354
  store i8 %48, ptr addrspace(271) %56, align 1, !dbg !364
    #dbg_value(i32 7, !304, !DIExpression(), !315)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 127, !dbg !354
  store i8 %48, ptr addrspace(271) %57, align 1, !dbg !365
    #dbg_value(i32 6, !304, !DIExpression(), !315)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 123, !dbg !354
  store i8 %48, ptr addrspace(271) %58, align 1, !dbg !366
    #dbg_value(i32 5, !304, !DIExpression(), !315)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 119, !dbg !354
  store i8 %48, ptr addrspace(271) %59, align 1, !dbg !367
    #dbg_value(i32 4, !304, !DIExpression(), !315)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 115, !dbg !354
  store i8 %48, ptr addrspace(271) %60, align 1, !dbg !368
    #dbg_value(i32 3, !304, !DIExpression(), !315)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 111, !dbg !354
  store i8 %48, ptr addrspace(271) %61, align 1, !dbg !369
    #dbg_value(i32 2, !304, !DIExpression(), !315)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 107, !dbg !354
  store i8 %48, ptr addrspace(271) %62, align 1, !dbg !370
    #dbg_value(i32 1, !304, !DIExpression(), !315)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 103, !dbg !354
  store i8 %48, ptr addrspace(271) %63, align 1, !dbg !371
    #dbg_value(i32 0, !304, !DIExpression(), !315)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 99, !dbg !354
  store i8 %48, ptr addrspace(271) %64, align 1, !dbg !372
    #dbg_value(i32 -1, !304, !DIExpression(), !315)
  br label %65, !dbg !373

65:                                               ; preds = %41, %34
  %66 = phi i8 [ 0, %34 ], [ %45, %41 ], !dbg !341
    #dbg_value(i32 poison, !310, !DIExpression(), !341)
  %67 = load ptr addrspace(271), ptr %4, align 4, !dbg !373
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 44, !dbg !374
  %69 = zext i8 %38 to i32, !dbg !375
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 %69, !dbg !375
  store i8 %66, ptr addrspace(271) %70, align 1, !dbg !376
  %71 = load i32, ptr addrspace(271) %7, align 4, !dbg !333
  br label %72, !dbg !377

72:                                               ; preds = %28, %65
  %73 = phi i32 [ %29, %28 ], [ %71, %65 ], !dbg !333
  %74 = add nuw nsw i32 %30, 1, !dbg !378
    #dbg_value(i32 %74, !303, !DIExpression(), !315)
  %75 = icmp ult i32 %74, %73, !dbg !379
  br i1 %75, label %28, label %76, !dbg !380, !llvm.loop !381

76:                                               ; preds = %72, %3
  ret void, !dbg !384
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !385 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_BindFiles(ptr noundef %0) local_unnamed_addr #0 !dbg !388 {
    #dbg_value(ptr %0, !393, !DIExpression(), !398)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !399
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !400
    #dbg_value(ptr addrspace(271) %3, !394, !DIExpression(), !398)
    #dbg_value(ptr addrspace(271) poison, !396, !DIExpression(), !398)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !401
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !402
  store ptr addrspace(271) %4, ptr addrspace(271) %5, align 4, !dbg !403
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !404
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !404
  %8 = getelementptr inbounds i8, ptr addrspace(271) %4, i32 %7, !dbg !405
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !406
  store ptr addrspace(271) %8, ptr addrspace(271) %9, align 4, !dbg !407
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !408
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !410
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !410
  %13 = icmp sgt i32 %12, -1, !dbg !411
  br i1 %13, label %14, label %67, !dbg !412

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 88, !dbg !413
  store i32 13440, ptr addrspace(271) %15, align 4, !dbg !415
  %16 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !416
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 92, !dbg !417
  store i32 15360, ptr addrspace(271) %17, align 4, !dbg !418
  %18 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !419
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 96, !dbg !420
  store i32 15616, ptr addrspace(271) %19, align 4, !dbg !421
  %20 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !422
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 100, !dbg !423
  store i32 15680, ptr addrspace(271) %21, align 4, !dbg !424
  %22 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !425
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 104, !dbg !426
  store i32 15936, ptr addrspace(271) %23, align 4, !dbg !427
  %24 = tail call i32 @BtlObjVis_AllocFreeBit() #10, !dbg !428
  %25 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !429
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 40, !dbg !430
  store i32 %24, ptr addrspace(271) %26, align 4, !dbg !431
  %27 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !432
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !433
  %29 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !434
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 88, !dbg !435
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !435
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 92, !dbg !436
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !436
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 96, !dbg !437
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !437
  tail call void @MdlTex_RebaseChain(i32 noundef 0, ptr noundef %28, i32 noundef %31, i32 noundef %33, i32 noundef 15680, i32 noundef %35, i32 noundef 2147483647, i32 noundef 2147483647) #10, !dbg !438
    #dbg_value(i32 0, !397, !DIExpression(), !398)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 92
    #dbg_value(i32 0, !397, !DIExpression(), !398)
  br label %37, !dbg !439

37:                                               ; preds = %14, %51
  %38 = phi i64 [ 0, %14 ], [ %52, %51 ]
    #dbg_value(i64 %38, !397, !DIExpression(), !398)
  %39 = getelementptr inbounds nuw ptr addrspace(271), ptr %36, i64 %38, !dbg !440
  %40 = load ptr addrspace(271), ptr %39, align 4, !dbg !440
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !444
  br i1 %41, label %51, label %42, !dbg !445

42:                                               ; preds = %37
  %43 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !446
  %44 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !448
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !449
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !449
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 92, !dbg !450
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !450
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !451
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !451
  tail call void @MdlTex_RebaseChain(i32 noundef 1, ptr noundef %43, i32 noundef %46, i32 noundef %48, i32 noundef 15680, i32 noundef %50, i32 noundef 0, i32 noundef 0) #10, !dbg !452
  br label %51, !dbg !453

51:                                               ; preds = %37, %42
  %52 = add nuw nsw i64 %38, 1, !dbg !454
    #dbg_value(i64 %52, !397, !DIExpression(), !398)
  %53 = icmp eq i64 %52, 8, !dbg !455
  br i1 %53, label %54, label %37, !dbg !456, !llvm.loop !457

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !460
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !461
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !462
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !462
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !463
  tail call void @Res_RelocateOffsets(ptr noundef %56, ptr noundef %59, ptr noundef %59) #10, !dbg !464
  %60 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !465
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 40, !dbg !466
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !466
  tail call void @BtlObjMdl_InitAlphaSlots(ptr poison, ptr noundef nonnull %2, i32 noundef %62) #11, !dbg !467
  %63 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !468
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 12, !dbg !469
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !470
  %66 = or i32 %65, -2147483648, !dbg !471
  store i32 %66, ptr addrspace(271) %64, align 4, !dbg !472
  br label %76, !dbg !473

67:                                               ; preds = %1
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !474
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !476
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !476
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !477
  tail call void @Res_RelocateOffsets(ptr noundef nonnull %68, ptr noundef %71, ptr noundef %71) #10, !dbg !478
  %72 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !479
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 40, !dbg !480
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !480
  %75 = tail call i32 @BtlObjVis_AllocBit(i32 noundef %74) #10, !dbg !481
  br label %76

76:                                               ; preds = %67, %54
  ret void, !dbg !482
}

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local i32 @BtlObjVis_AllocFreeBit() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local void @MdlTex_RebaseChain(i32 noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !495 dso_local i32 @BtlObjVis_AllocBit(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Port_ModelNodeGet(ptr noundef readnone captures(address) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !498 {
    #dbg_value(ptr %0, !502, !DIExpression(), !505)
    #dbg_value(i32 %1, !503, !DIExpression(), !505)
    #dbg_value(i32 0, !504, !DIExpression(), !505)
  %3 = addrspacecast ptr %0 to ptr addrspace(271)
  br label %4, !dbg !506

4:                                                ; preds = %29, %2
  %5 = phi i64 [ 0, %2 ], [ %30, %29 ]
    #dbg_value(i64 %5, !504, !DIExpression(), !505)
  %6 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %5, !dbg !507
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !510
  %8 = icmp eq ptr addrspace(271) %7, %3, !dbg !511
  br i1 %8, label %9, label %20, !dbg !512

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !513
  %11 = load i32, ptr %10, align 4, !dbg !513
  %12 = icmp eq i32 %11, %1, !dbg !514
  br i1 %12, label %15, label %20, !dbg !515

13:                                               ; preds = %25
  %14 = getelementptr inbounds nuw i8, ptr %21, i64 12
  br label %15, !dbg !516

15:                                               ; preds = %9, %13
  %16 = phi ptr [ %14, %13 ], [ %6, %9 ], !dbg !507
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !516
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !517
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !518
  br label %32, !dbg !519

20:                                               ; preds = %4, %9
    #dbg_value(i64 %5, !504, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !505)
  %21 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %5, !dbg !507
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 12, !dbg !507
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !510
  %24 = icmp eq ptr addrspace(271) %23, %3, !dbg !520
  br i1 %24, label %25, label %29, !dbg !521

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %21, i64 16, !dbg !513
  %27 = load i32, ptr %26, align 8, !dbg !513
  %28 = icmp eq i32 %27, %1, !dbg !522
  br i1 %28, label %13, label %29, !dbg !523

29:                                               ; preds = %25, %20
  %30 = add nuw nsw i64 %5, 2, !dbg !524
    #dbg_value(i64 %30, !504, !DIExpression(), !505)
  %31 = icmp eq i64 %30, 512, !dbg !525
  br i1 %31, label %32, label %4, !dbg !526, !llvm.loop !527

32:                                               ; preds = %29, %15
  %33 = phi ptr [ %19, %15 ], [ null, %29 ], !dbg !530
  ret ptr %33, !dbg !531
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModelNodeClear(ptr noundef readnone captures(address) %0) local_unnamed_addr #0 !dbg !532 {
    #dbg_value(ptr %0, !536, !DIExpression(), !538)
    #dbg_value(i32 0, !537, !DIExpression(), !538)
  %2 = addrspacecast ptr %0 to ptr addrspace(271)
    #dbg_value(i32 0, !537, !DIExpression(), !538)
  br label %3, !dbg !539

3:                                                ; preds = %1, %10
  %4 = phi i64 [ 0, %1 ], [ %11, %10 ]
    #dbg_value(i64 %4, !537, !DIExpression(), !538)
  %5 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %4, !dbg !540
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !543
  %7 = icmp eq ptr addrspace(271) %6, %2, !dbg !544
  br i1 %7, label %8, label %10, !dbg !545

8:                                                ; preds = %3
  %9 = tail call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 12) #10, !dbg !546
  br label %10, !dbg !546

10:                                               ; preds = %3, %8
  %11 = add nuw nsw i64 %4, 1, !dbg !547
    #dbg_value(i64 %11, !537, !DIExpression(), !538)
  %12 = icmp eq i64 %11, 512, !dbg !548
  br i1 %12, label %13, label %3, !dbg !549, !llvm.loop !550

13:                                               ; preds = %10
  ret void, !dbg !553
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_AllocParts(ptr noundef %0) local_unnamed_addr #0 !dbg !554 {
    #dbg_value(ptr %0, !556, !DIExpression(), !563)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !564
    #dbg_value(ptr addrspace(271) poison, !557, !DIExpression(), !563)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !565
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !566
    #dbg_value(ptr addrspace(271) %4, !559, !DIExpression(), !563)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3436
  %6 = addrspacecast ptr %5 to ptr addrspace(271)
  %7 = addrspacecast ptr %0 to ptr addrspace(271)
  br label %8, !dbg !567

8:                                                ; preds = %83, %1
  %9 = phi ptr addrspace(271) [ %4, %1 ], [ %85, %83 ], !dbg !563
    #dbg_value(ptr addrspace(271) %9, !559, !DIExpression(), !563)
  %10 = tail call ptr @BtlObjPoolE0_Alloc() #10, !dbg !568
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !571
    #dbg_value(ptr addrspace(271) %11, !560, !DIExpression(), !563)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10, !dbg !572
  %13 = load i16, ptr addrspace(271) %12, align 2, !dbg !573
  %14 = zext i16 %13 to i32, !dbg !574
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !575
  store i32 %14, ptr addrspace(271) %15, align 4, !dbg !576
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !577
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !578
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !579
  store i8 0, ptr addrspace(271) %17, align 4, !dbg !580
  tail call void @SList_PushBack(ptr noundef nonnull %2, ptr noundef %10) #10, !dbg !581
  %18 = load i32, ptr addrspace(271) %15, align 4, !dbg !582
  %19 = icmp sgt i32 %18, 161, !dbg !584
  br i1 %19, label %20, label %74, !dbg !585

20:                                               ; preds = %8, %38
  %21 = phi i64 [ %39, %38 ], [ 0, %8 ]
    #dbg_value(i64 %21, !586, !DIExpression(), !594)
  %22 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %21, !dbg !597
  %23 = load ptr addrspace(271), ptr %22, align 8, !dbg !600
  %24 = icmp eq ptr addrspace(271) %23, %7, !dbg !601
  br i1 %24, label %25, label %29, !dbg !602

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !603
  %27 = load i32, ptr %26, align 4, !dbg !603
  %28 = icmp eq i32 %27, %18, !dbg !604
  br i1 %28, label %79, label %29, !dbg !605

29:                                               ; preds = %25, %20
    #dbg_value(i64 %21, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !594)
  %30 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %21, !dbg !597
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 12, !dbg !597
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !600
  %33 = icmp eq ptr addrspace(271) %32, %7, !dbg !606
  br i1 %33, label %34, label %38, !dbg !607

34:                                               ; preds = %29
  %35 = getelementptr inbounds nuw i8, ptr %30, i64 16, !dbg !603
  %36 = load i32, ptr %35, align 8, !dbg !603
  %37 = icmp eq i32 %36, %18, !dbg !608
  br i1 %37, label %79, label %38, !dbg !609

38:                                               ; preds = %34, %29
  %39 = add nuw nsw i64 %21, 2, !dbg !610
    #dbg_value(i64 %39, !586, !DIExpression(), !594)
  %40 = icmp eq i64 %39, 512, !dbg !611
  br i1 %40, label %59, label %20, !dbg !612, !llvm.loop !613

41:                                               ; preds = %59
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !594)
  %42 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %60, !dbg !616
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 12, !dbg !616
  %44 = load ptr addrspace(271), ptr %43, align 4, !dbg !619
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !620
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !594)
  br i1 %45, label %68, label %46, !dbg !621

46:                                               ; preds = %41
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !594)
  %47 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %60, !dbg !616
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 24, !dbg !616
  %49 = load ptr addrspace(271), ptr %48, align 8, !dbg !619
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !622
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !594)
  br i1 %50, label %66, label %51, !dbg !623

51:                                               ; preds = %46
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !594)
  %52 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %60, !dbg !616
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 36, !dbg !616
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !619
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !624
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !594)
  br i1 %55, label %64, label %56, !dbg !625

56:                                               ; preds = %51
  %57 = add nuw nsw i64 %60, 4, !dbg !626
    #dbg_value(i64 %57, !586, !DIExpression(), !594)
  %58 = icmp eq i64 %57, 512, !dbg !627
  br i1 %58, label %79, label %59, !dbg !628, !llvm.loop !629

59:                                               ; preds = %38, %56
  %60 = phi i64 [ %57, %56 ], [ 0, %38 ]
    #dbg_value(i64 %60, !586, !DIExpression(), !594)
  %61 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %60, !dbg !616
  %62 = load ptr addrspace(271), ptr %61, align 16, !dbg !619
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !632
    #dbg_value(i64 %60, !586, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !594)
  br i1 %63, label %70, label %41, !dbg !633

64:                                               ; preds = %51
  %65 = getelementptr inbounds nuw i8, ptr %52, i64 36
  br label %70, !dbg !634

66:                                               ; preds = %46
  %67 = getelementptr inbounds nuw i8, ptr %47, i64 24
  br label %70, !dbg !634

68:                                               ; preds = %41
  %69 = getelementptr inbounds nuw i8, ptr %42, i64 12
  br label %70, !dbg !634

70:                                               ; preds = %59, %68, %66, %64
  %71 = phi ptr [ %69, %68 ], [ %67, %66 ], [ %65, %64 ], [ %61, %59 ], !dbg !616
  store ptr addrspace(271) %7, ptr %71, align 4, !dbg !634
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 4, !dbg !636
  store i32 %18, ptr %72, align 4, !dbg !637
  %73 = getelementptr inbounds nuw i8, ptr %71, i64 8, !dbg !638
  store ptr addrspace(271) %11, ptr %73, align 4, !dbg !639
  br label %79, !dbg !640

74:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) %6, !561, !DIExpression(), !563)
  %75 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %18, !dbg !641
    #dbg_value(ptr addrspace(271) %75, !561, !DIExpression(), !563)
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !643
  %77 = icmp eq ptr addrspace(271) %76, null, !dbg !645
  br i1 %77, label %78, label %79, !dbg !646

78:                                               ; preds = %74
  store ptr addrspace(271) %11, ptr addrspace(271) %75, align 4, !dbg !647
  br label %79, !dbg !648

79:                                               ; preds = %25, %34, %56, %70, %74, %78
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 6, !dbg !649
  %81 = load i16, ptr addrspace(271) %80, align 2, !dbg !649
  %82 = icmp eq i16 %81, 0, !dbg !651
  br i1 %82, label %83, label %86, !dbg !652

83:                                               ; preds = %79
  %84 = load i32, ptr addrspace(271) %9, align 4, !dbg !653
  %85 = getelementptr inbounds i8, ptr addrspace(271) %9, i32 %84, !dbg !654
    #dbg_value(ptr addrspace(271) %85, !559, !DIExpression(), !563)
  br label %8, !dbg !655, !llvm.loop !656

86:                                               ; preds = %79
  ret void, !dbg !658
}

; Function Attrs: noimplicitfloat
declare !dbg !659 dso_local ptr @BtlObjPoolE0_Alloc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @SList_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc void @Port_ModelNodeSet(ptr noundef %0, i32 noundef range(i32 0, -2147483648) %1, ptr noundef %2) unnamed_addr #4 !dbg !587 {
    #dbg_value(ptr %0, !591, !DIExpression(), !668)
    #dbg_value(i32 %1, !592, !DIExpression(), !668)
    #dbg_value(ptr %2, !593, !DIExpression(), !668)
    #dbg_value(i32 0, !586, !DIExpression(), !668)
  %4 = addrspacecast ptr %0 to ptr addrspace(271)
  br label %5, !dbg !669

5:                                                ; preds = %23, %3
  %6 = phi i64 [ 0, %3 ], [ %24, %23 ]
    #dbg_value(i64 %6, !586, !DIExpression(), !668)
  %7 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %6, !dbg !670
  %8 = load ptr addrspace(271), ptr %7, align 8, !dbg !671
  %9 = icmp eq ptr addrspace(271) %8, %4, !dbg !672
  br i1 %9, label %10, label %14, !dbg !673

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !674
  %12 = load i32, ptr %11, align 4, !dbg !674
  %13 = icmp eq i32 %12, %1, !dbg !675
  br i1 %13, label %60, label %14, !dbg !676

14:                                               ; preds = %5, %10
    #dbg_value(i64 %6, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !668)
  %15 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %6, !dbg !670
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !670
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !671
  %18 = icmp eq ptr addrspace(271) %17, %4, !dbg !677
  br i1 %18, label %19, label %23, !dbg !678

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !674
  %21 = load i32, ptr %20, align 8, !dbg !674
  %22 = icmp eq i32 %21, %1, !dbg !679
  br i1 %22, label %60, label %23, !dbg !680

23:                                               ; preds = %19, %14
  %24 = add nuw nsw i64 %6, 2, !dbg !681
    #dbg_value(i64 %24, !586, !DIExpression(), !668)
  %25 = icmp eq i64 %24, 512, !dbg !682
  br i1 %25, label %44, label %5, !dbg !683, !llvm.loop !684

26:                                               ; preds = %44
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !668)
  %27 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %45, !dbg !687
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 12, !dbg !687
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !688
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !689
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !668)
  br i1 %30, label %53, label %31, !dbg !690

31:                                               ; preds = %26
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !668)
  %32 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %45, !dbg !687
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 24, !dbg !687
  %34 = load ptr addrspace(271), ptr %33, align 8, !dbg !688
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !691
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !668)
  br i1 %35, label %51, label %36, !dbg !692

36:                                               ; preds = %31
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !668)
  %37 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %45, !dbg !687
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 36, !dbg !687
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !688
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !693
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_plus_uconst, 1, DW_OP_stack_value), !668)
  br i1 %40, label %49, label %41, !dbg !694

41:                                               ; preds = %36
  %42 = add nuw nsw i64 %45, 4, !dbg !695
    #dbg_value(i64 %42, !586, !DIExpression(), !668)
  %43 = icmp eq i64 %42, 512, !dbg !696
  br i1 %43, label %60, label %44, !dbg !697, !llvm.loop !698

44:                                               ; preds = %23, %41
  %45 = phi i64 [ %42, %41 ], [ 0, %23 ]
    #dbg_value(i64 %45, !586, !DIExpression(), !668)
  %46 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %45, !dbg !687
  %47 = load ptr addrspace(271), ptr %46, align 16, !dbg !688
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !701
    #dbg_value(i64 %45, !586, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !668)
  br i1 %48, label %55, label %26, !dbg !702

49:                                               ; preds = %36
  %50 = getelementptr inbounds nuw i8, ptr %37, i64 36
  br label %55, !dbg !703

51:                                               ; preds = %31
  %52 = getelementptr inbounds nuw i8, ptr %32, i64 24
  br label %55, !dbg !703

53:                                               ; preds = %26
  %54 = getelementptr inbounds nuw i8, ptr %27, i64 12
  br label %55, !dbg !703

55:                                               ; preds = %44, %53, %51, %49
  %56 = phi ptr [ %54, %53 ], [ %52, %51 ], [ %50, %49 ], [ %46, %44 ], !dbg !687
  store ptr addrspace(271) %4, ptr %56, align 4, !dbg !703
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !704
  store i32 %1, ptr %57, align 4, !dbg !705
  %58 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !706
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 8, !dbg !707
  store ptr addrspace(271) %58, ptr %59, align 4, !dbg !708
  br label %60, !dbg !709

60:                                               ; preds = %10, %19, %41, %55
  ret void, !dbg !710
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_ModelNodeEnsure(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !711 {
    #dbg_value(ptr %0, !713, !DIExpression(), !719)
    #dbg_value(i32 %1, !714, !DIExpression(), !719)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !720
    #dbg_value(ptr addrspace(271) %3, !715, !DIExpression(), !719)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !721
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !722
    #dbg_value(ptr addrspace(271) %5, !716, !DIExpression(), !719)
    #dbg_value(i32 0, !718, !DIExpression(), !719)
  %6 = icmp slt i32 %1, 0, !dbg !723
  br i1 %6, label %94, label %7, !dbg !725

7:                                                ; preds = %2
  %8 = icmp samesign ult i32 %1, 162, !dbg !726
  br i1 %8, label %9, label %16, !dbg !728

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3436, !dbg !729
  %11 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %10, i32 %1, !dbg !730
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !730
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !731
  br i1 %13, label %48, label %14, !dbg !732

14:                                               ; preds = %9
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !733
  br label %94, !dbg !734

16:                                               ; preds = %7, %41
  %17 = phi i64 [ %42, %41 ], [ 0, %7 ]
    #dbg_value(i64 %17, !504, !DIExpression(), !735)
  %18 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %17, !dbg !738
  %19 = load ptr addrspace(271), ptr %18, align 8, !dbg !739
  %20 = icmp eq ptr addrspace(271) %19, %3, !dbg !740
  br i1 %20, label %21, label %32, !dbg !741

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !742
  %23 = load i32, ptr %22, align 4, !dbg !742
  %24 = icmp eq i32 %23, %1, !dbg !743
  br i1 %24, label %27, label %32, !dbg !744

25:                                               ; preds = %37
  %26 = getelementptr inbounds nuw i8, ptr %33, i64 12
  br label %27, !dbg !745

27:                                               ; preds = %21, %25
  %28 = phi ptr [ %26, %25 ], [ %18, %21 ], !dbg !738
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !745
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !746
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !747
  br label %44, !dbg !748

32:                                               ; preds = %21, %16
    #dbg_value(i64 %17, !504, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !735)
  %33 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %17, !dbg !738
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 12, !dbg !738
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !739
  %36 = icmp eq ptr addrspace(271) %35, %3, !dbg !749
  br i1 %36, label %37, label %41, !dbg !750

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr %33, i64 16, !dbg !742
  %39 = load i32, ptr %38, align 8, !dbg !742
  %40 = icmp eq i32 %39, %1, !dbg !751
  br i1 %40, label %25, label %41, !dbg !752

41:                                               ; preds = %37, %32
  %42 = add nuw nsw i64 %17, 2, !dbg !753
    #dbg_value(i64 %42, !504, !DIExpression(), !735)
  %43 = icmp eq i64 %42, 512, !dbg !754
  br i1 %43, label %44, label %16, !dbg !755, !llvm.loop !756

44:                                               ; preds = %41, %27
  %45 = phi ptr [ %31, %27 ], [ null, %41 ], !dbg !759
  %46 = addrspacecast ptr %45 to ptr addrspace(271), !dbg !760
    #dbg_value(ptr addrspace(271) %46, !717, !DIExpression(), !719)
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !761
  br i1 %47, label %48, label %94, !dbg !762

48:                                               ; preds = %9, %44
    #dbg_value(i32 0, !718, !DIExpression(), !719)
    #dbg_value(ptr addrspace(271) %5, !716, !DIExpression(), !719)
  %49 = icmp eq ptr addrspace(271) %5, null, !dbg !763
  br i1 %49, label %94, label %50, !dbg !764

50:                                               ; preds = %48, %90
  %51 = phi i32 [ %81, %90 ], [ 0, %48 ]
  %52 = phi ptr addrspace(271) [ %93, %90 ], [ %5, %48 ]
    #dbg_value(i32 %51, !718, !DIExpression(), !719)
    #dbg_value(ptr addrspace(271) %52, !716, !DIExpression(), !719)
    #dbg_value(i32 %51, !718, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !719)
  %53 = icmp eq i32 %51, 4096, !dbg !765
  br i1 %53, label %94, label %54, !dbg !766

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 10, !dbg !767
  %56 = load i16, ptr addrspace(271) %55, align 2, !dbg !767
  %57 = zext i16 %56 to i32, !dbg !770
  %58 = icmp eq i32 %1, %57, !dbg !771
  br i1 %58, label %59, label %72, !dbg !772

59:                                               ; preds = %80, %54
  %60 = tail call ptr @BtlObjPoolE0_Alloc() #10, !dbg !773
  %61 = addrspacecast ptr %60 to ptr addrspace(271), !dbg !775
    #dbg_value(ptr addrspace(271) %61, !717, !DIExpression(), !719)
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !776
  br i1 %62, label %94, label %63, !dbg !778

63:                                               ; preds = %59
  %64 = tail call ptr @memset(ptr noundef %60, i32 noundef 0, i32 noundef 224) #10, !dbg !779
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !780
  store i32 %1, ptr addrspace(271) %65, align 4, !dbg !781
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3424, !dbg !782
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !783
  tail call void @SList_PushBack(ptr noundef %67, ptr noundef %60) #10, !dbg !784
  br i1 %8, label %68, label %71, !dbg !785

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3436, !dbg !787
  %70 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %69, i32 %1, !dbg !788
  store ptr addrspace(271) %61, ptr addrspace(271) %70, align 4, !dbg !789
  br label %94, !dbg !788

71:                                               ; preds = %63
  tail call fastcc void @Port_ModelNodeSet(ptr noundef %0, i32 noundef %1, ptr noundef %60) #11, !dbg !790
  br label %94

72:                                               ; preds = %54
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 6, !dbg !791
  %74 = load i16, ptr addrspace(271) %73, align 2, !dbg !791
  %75 = icmp eq i16 %74, 0, !dbg !793
  br i1 %75, label %76, label %94, !dbg !794

76:                                               ; preds = %72
  %77 = load i32, ptr addrspace(271) %52, align 4, !dbg !795
  %78 = icmp slt i32 %77, 1, !dbg !796
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 %77
    #dbg_value(i32 %51, !718, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !719)
    #dbg_value(ptr addrspace(271) %79, !716, !DIExpression(), !719)
  br i1 %78, label %94, label %80, !dbg !797, !llvm.loop !798

80:                                               ; preds = %76
    #dbg_value(i32 %51, !718, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !719)
    #dbg_value(ptr addrspace(271) %79, !716, !DIExpression(), !719)
  %81 = add nuw nsw i32 %51, 2, !dbg !801
    #dbg_value(i32 %81, !718, !DIExpression(), !719)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 10, !dbg !767
  %83 = load i16, ptr addrspace(271) %82, align 2, !dbg !767
  %84 = zext i16 %83 to i32, !dbg !770
  %85 = icmp eq i32 %1, %84, !dbg !802
  br i1 %85, label %59, label %86, !dbg !803

86:                                               ; preds = %80
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 6, !dbg !791
  %88 = load i16, ptr addrspace(271) %87, align 2, !dbg !791
  %89 = icmp eq i16 %88, 0, !dbg !804
  br i1 %89, label %90, label %94, !dbg !805

90:                                               ; preds = %86
  %91 = load i32, ptr addrspace(271) %79, align 4, !dbg !795
  %92 = icmp slt i32 %91, 1, !dbg !806
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 %91
    #dbg_value(i32 %81, !718, !DIExpression(), !719)
    #dbg_value(ptr addrspace(271) %93, !716, !DIExpression(), !719)
  br i1 %92, label %94, label %50, !dbg !807, !llvm.loop !798

94:                                               ; preds = %72, %76, %50, %86, %90, %48, %68, %71, %59, %44, %2, %14
  %95 = phi ptr [ %60, %68 ], [ %15, %14 ], [ null, %2 ], [ null, %59 ], [ %45, %44 ], [ %60, %71 ], [ null, %48 ], [ null, %90 ], [ null, %86 ], [ null, %50 ], [ null, %76 ], [ null, %72 ], !dbg !719
  ret ptr %95, !dbg !808
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObjMdl_FreeParts(ptr noundef %0) local_unnamed_addr #0 !dbg !809 {
    #dbg_value(ptr %0, !813, !DIExpression(), !814)
    #dbg_value(ptr %0, !536, !DIExpression(), !815)
    #dbg_value(i32 0, !537, !DIExpression(), !815)
  %2 = addrspacecast ptr %0 to ptr addrspace(271)
    #dbg_value(i32 0, !537, !DIExpression(), !815)
  br label %3, !dbg !817

3:                                                ; preds = %10, %1
  %4 = phi i64 [ 0, %1 ], [ %11, %10 ]
    #dbg_value(i64 %4, !537, !DIExpression(), !815)
  %5 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %4, !dbg !818
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !819
  %7 = icmp eq ptr addrspace(271) %6, %2, !dbg !820
  br i1 %7, label %8, label %10, !dbg !821

8:                                                ; preds = %3
  %9 = tail call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 12) #10, !dbg !822
  br label %10, !dbg !822

10:                                               ; preds = %8, %3
  %11 = add nuw nsw i64 %4, 1, !dbg !823
    #dbg_value(i64 %11, !537, !DIExpression(), !815)
  %12 = icmp eq i64 %11, 512, !dbg !824
  br i1 %12, label %13, label %3, !dbg !825, !llvm.loop !826

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !829
  %15 = tail call i32 @BtlObjPoolE0_FreeList(ptr noundef nonnull %14) #10, !dbg !830
  ret i32 %15, !dbg !831
}

; Function Attrs: noimplicitfloat
declare !dbg !832 dso_local i32 @BtlObjPoolE0_FreeList(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !835 {
    #dbg_value(ptr %0, !837, !DIExpression(), !838)
  tail call void @BtlObj_BindTables(ptr noundef %0) #10, !dbg !839
  tail call void @BtlObjMdl_BindFiles(ptr noundef %0) #11, !dbg !840
  tail call void @BtlObjMdl_AllocParts(ptr noundef %0) #11, !dbg !841
  tail call void @BtlObj_InitFlags(ptr noundef %0) #10, !dbg !842
  tail call void @BtlObjXf_Reset(ptr noundef %0) #10, !dbg !843
  tail call void @BtlObjBody_Init(ptr noundef %0) #10, !dbg !844
  tail call void @BtlObj_CreateFace(ptr noundef %0) #10, !dbg !845
  tail call void @ObjShadow_Alloc(ptr noundef %0) #11, !dbg !846
  tail call void @BtlObjAnim_Init(ptr noundef %0) #10, !dbg !847
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !848
  store i32 1, ptr %2, align 4, !dbg !849
  ret void, !dbg !850
}

; Function Attrs: noimplicitfloat
declare !dbg !851 dso_local void @BtlObj_BindTables(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local void @BtlObj_InitFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @BtlObjXf_Reset(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !854 dso_local void @BtlObjBody_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local void @BtlObj_CreateFace(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_Alloc(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !856 {
    #dbg_value(ptr %0, !858, !DIExpression(), !868)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !869
  %3 = load i32, ptr %2, align 4, !dbg !869
  %4 = and i32 %3, 268435456, !dbg !870
  %5 = icmp eq i32 %4, 0, !dbg !871
  br i1 %5, label %61, label %6, !dbg !872

6:                                                ; preds = %1
  %7 = tail call ptr @BtlObjPool3_Alloc() #10, !dbg !873
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !874
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !875
  store ptr addrspace(271) %8, ptr %9, align 4, !dbg !876
  %10 = icmp eq ptr addrspace(271) %8, null, !dbg !877
  br i1 %10, label %11, label %61, !dbg !878

11:                                               ; preds = %6, %25
  %12 = phi i32 [ %26, %25 ], [ 8, %6 ], !dbg !879
  %13 = phi i32 [ %20, %25 ], [ 0, %6 ], !dbg !879
    #dbg_value(i32 %13, !883, !DIExpression(), !879)
    #dbg_value(i32 %12, !884, !DIExpression(), !879)
  %14 = add nsw i32 %12, 14, !dbg !889
    #dbg_value(i32 %14, !884, !DIExpression(), !879)
    #dbg_value(i32 0, !885, !DIExpression(), !879)
  br label %15, !dbg !891

15:                                               ; preds = %15, %11
  %16 = phi i32 [ %14, %11 ], [ %19, %15 ], !dbg !892
  %17 = phi i32 [ 0, %11 ], [ %21, %15 ], !dbg !892
  %18 = phi i32 [ %13, %11 ], [ %20, %15 ], !dbg !879
    #dbg_value(i32 %18, !883, !DIExpression(), !879)
    #dbg_value(i32 %17, !885, !DIExpression(), !879)
    #dbg_value(i32 %16, !884, !DIExpression(), !879)
  %19 = add nsw i32 %16, 48, !dbg !893
    #dbg_value(i32 %19, !884, !DIExpression(), !879)
  %20 = add nsw i32 %18, 1, !dbg !895
    #dbg_value(i32 %20, !883, !DIExpression(), !879)
  %21 = add nuw nsw i32 %17, 1, !dbg !896
    #dbg_value(i32 %21, !885, !DIExpression(), !879)
  %22 = icmp slt i32 %18, 143, !dbg !897
  %23 = icmp samesign ult i32 %17, 17, !dbg !898
  %24 = select i1 %22, i1 %23, i1 false, !dbg !898
  br i1 %24, label %15, label %25, !dbg !899, !llvm.loop !900

25:                                               ; preds = %15
  %26 = add nsw i32 %16, 49, !dbg !902
    #dbg_value(i32 %26, !884, !DIExpression(), !879)
  br i1 %22, label %11, label %27, !dbg !903, !llvm.loop !904

27:                                               ; preds = %25
  %28 = srem i32 %26, 4, !dbg !907
    #dbg_value(i32 %28, !886, !DIExpression(), !879)
  %29 = icmp eq i32 %28, 0, !dbg !908
  br i1 %29, label %37, label %30, !dbg !910

30:                                               ; preds = %27
    #dbg_value(i32 poison, !887, !DIExpression(), !879)
    #dbg_value(i32 poison, !884, !DIExpression(), !879)
  %31 = sub i32 143, %13, !dbg !911
  %32 = tail call i32 @llvm.umin.i32(i32 %31, i32 17), !dbg !911
  %33 = mul nuw nsw i32 %32, 48, !dbg !911
  %34 = add i32 %12, 67, !dbg !911
  %35 = add i32 %34, %33, !dbg !911
  %36 = sub i32 %35, %28, !dbg !911
  br label %37, !dbg !913

37:                                               ; preds = %27, %30
  %38 = phi i32 [ %26, %27 ], [ %36, %30 ], !dbg !914
    #dbg_value(i32 %38, !884, !DIExpression(), !879)
  %39 = add nsw i32 %38, 4, !dbg !913
    #dbg_value(i32 %39, !859, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !915)
  %40 = tail call ptr @Port_ObjExtraAlloc(i32 noundef 8256) #10, !dbg !916
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !917
    #dbg_value(ptr addrspace(271) %41, !864, !DIExpression(), !915)
  %42 = shl i32 %39, 3, !dbg !918
  %43 = add i32 %42, 384, !dbg !919
  %44 = tail call ptr @Port_ObjExtraAlloc(i32 noundef %43) #10, !dbg !920
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !921
    #dbg_value(ptr addrspace(271) %45, !867, !DIExpression(), !915)
  %46 = icmp ne ptr addrspace(271) %41, null, !dbg !922
  %47 = icmp ne ptr addrspace(271) %45, null
  %48 = select i1 %46, i1 %47, i1 false, !dbg !924
  br i1 %48, label %49, label %61, !dbg !924

49:                                               ; preds = %37
  %50 = shl nsw i32 %39, 2, !dbg !925
    #dbg_value(i32 %50, !859, !DIExpression(), !915)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8240, !dbg !926
  store ptr addrspace(271) %45, ptr addrspace(271) %51, align 4, !dbg !928
  %52 = ptrtoint ptr addrspace(271) %45 to i32, !dbg !929
  %53 = add i32 %52, 255, !dbg !930
  %54 = and i32 %53, -64, !dbg !931
  %55 = inttoptr i32 %54 to ptr addrspace(271), !dbg !932
  store ptr addrspace(271) %55, ptr addrspace(271) %45, align 4, !dbg !933
  %56 = add i32 %50, 63, !dbg !934
  %57 = add i32 %56, %54, !dbg !935
  %58 = and i32 %57, -64, !dbg !936
  %59 = inttoptr i32 %58 to ptr addrspace(271), !dbg !937
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !938
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !939
  store ptr addrspace(271) %41, ptr %9, align 4, !dbg !940
  br label %61, !dbg !941

61:                                               ; preds = %37, %49, %6, %1
  ret void, !dbg !942
}

; Function Attrs: noimplicitfloat
declare !dbg !943 dso_local void @BtlObjAnim_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_Create(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !944 {
    #dbg_value(i32 %0, !948, !DIExpression(), !951)
    #dbg_value(ptr %1, !949, !DIExpression(), !951)
    #dbg_value(ptr %2, !950, !DIExpression(), !951)
  %4 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 5744) #10, !dbg !952
  store i32 %0, ptr %1, align 4, !dbg !953
  %5 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !954
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !955
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !956
    #dbg_value(ptr %1, !837, !DIExpression(), !957)
  tail call void @BtlObj_BindTables(ptr noundef nonnull %1) #10, !dbg !959
  tail call void @BtlObjMdl_BindFiles(ptr noundef nonnull %1) #11, !dbg !960
  tail call void @BtlObjMdl_AllocParts(ptr noundef nonnull %1) #11, !dbg !961
  tail call void @BtlObj_InitFlags(ptr noundef nonnull %1) #10, !dbg !962
  tail call void @BtlObjXf_Reset(ptr noundef nonnull %1) #10, !dbg !963
  tail call void @BtlObjBody_Init(ptr noundef nonnull %1) #10, !dbg !964
  tail call void @BtlObj_CreateFace(ptr noundef nonnull %1) #10, !dbg !965
  tail call void @ObjShadow_Alloc(ptr noundef nonnull %1) #11, !dbg !966
  tail call void @BtlObjAnim_Init(ptr noundef nonnull %1) #10, !dbg !967
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !968
  store i32 1, ptr %7, align 4, !dbg !969
  ret void, !dbg !970
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjMdl_Destroy(ptr noundef %0) local_unnamed_addr #0 !dbg !971 {
    #dbg_value(ptr %0, !973, !DIExpression(), !974)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !975
  %3 = load i32, ptr %2, align 4, !dbg !975
  %4 = icmp eq i32 %3, 0, !dbg !977
  br i1 %4, label %32, label %5, !dbg !978

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !979
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !979
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !981
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !981
  tail call void @BtlObjVis_FreeBit(i32 noundef %9) #10, !dbg !982
    #dbg_value(ptr %0, !813, !DIExpression(), !983)
    #dbg_value(ptr %0, !536, !DIExpression(), !985)
    #dbg_value(i32 0, !537, !DIExpression(), !985)
  %10 = addrspacecast ptr %0 to ptr addrspace(271)
    #dbg_value(i32 0, !537, !DIExpression(), !985)
  br label %11, !dbg !987

11:                                               ; preds = %18, %5
  %12 = phi i64 [ 0, %5 ], [ %19, %18 ]
    #dbg_value(i64 %12, !537, !DIExpression(), !985)
  %13 = getelementptr inbounds nuw %struct.PortModelNode, ptr @sPortModelNodes, i64 %12, !dbg !988
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !989
  %15 = icmp eq ptr addrspace(271) %14, %10, !dbg !990
  br i1 %15, label %16, label %18, !dbg !991

16:                                               ; preds = %11
  %17 = tail call ptr @memset(ptr noundef nonnull %13, i32 noundef 0, i32 noundef 12) #10, !dbg !992
  br label %18, !dbg !992

18:                                               ; preds = %16, %11
  %19 = add nuw nsw i64 %12, 1, !dbg !993
    #dbg_value(i64 %19, !537, !DIExpression(), !985)
  %20 = icmp eq i64 %19, 512, !dbg !994
  br i1 %20, label %21, label %11, !dbg !995, !llvm.loop !996

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !999
  %23 = tail call i32 @BtlObjPoolE0_FreeList(ptr noundef nonnull %22) #10, !dbg !1000
  tail call void @BtlObj_FreeFace(ptr noundef %0) #10, !dbg !1001
    #dbg_value(ptr %0, !1002, !DIExpression(), !1005)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !1007
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1007
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !1009
  br i1 %26, label %30, label %27, !dbg !1010

27:                                               ; preds = %21
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1011
  %29 = tail call i32 @BtlObjPool3_Free(ptr noundef %28) #10, !dbg !1013
  br label %30, !dbg !1014

30:                                               ; preds = %21, %27
  %31 = tail call ptr @memset(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 5744) #10, !dbg !1015
  br label %32, !dbg !1016

32:                                               ; preds = %30, %1
  ret void, !dbg !1017
}

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local void @BtlObjVis_FreeBit(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local void @BtlObj_FreeFace(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_Free(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1003 {
    #dbg_value(ptr %0, !1002, !DIExpression(), !1022)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !1023
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1023
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1024
  br i1 %4, label %8, label %5, !dbg !1025

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1026
  %7 = tail call i32 @BtlObjPool3_Free(ptr noundef %6) #10, !dbg !1027
  br label %8, !dbg !1028

8:                                                ; preds = %5, %1
  ret void, !dbg !1029
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local range(i32 -2147483643, -2147483648) i32 @ObjShadow_CalcPacketWords(i32 noundef %0) local_unnamed_addr #5 !dbg !880 {
    #dbg_value(i32 %0, !882, !DIExpression(), !1030)
    #dbg_value(i32 0, !883, !DIExpression(), !1030)
    #dbg_value(i32 8, !884, !DIExpression(), !1030)
  br label %2, !dbg !1031

2:                                                ; preds = %16, %1
  %3 = phi i32 [ 8, %1 ], [ %17, %16 ], !dbg !1030
  %4 = phi i32 [ 0, %1 ], [ %11, %16 ], !dbg !1030
    #dbg_value(i32 %4, !883, !DIExpression(), !1030)
    #dbg_value(i32 %3, !884, !DIExpression(), !1030)
  %5 = add nsw i32 %3, 14, !dbg !1032
    #dbg_value(i32 %5, !884, !DIExpression(), !1030)
    #dbg_value(i32 0, !885, !DIExpression(), !1030)
  br label %6, !dbg !1033

6:                                                ; preds = %6, %2
  %7 = phi i32 [ %5, %2 ], [ %10, %6 ], !dbg !1034
  %8 = phi i32 [ 0, %2 ], [ %12, %6 ], !dbg !1034
  %9 = phi i32 [ %4, %2 ], [ %11, %6 ], !dbg !1030
    #dbg_value(i32 %9, !883, !DIExpression(), !1030)
    #dbg_value(i32 %8, !885, !DIExpression(), !1030)
    #dbg_value(i32 %7, !884, !DIExpression(), !1030)
  %10 = add nsw i32 %7, 48, !dbg !1035
    #dbg_value(i32 %10, !884, !DIExpression(), !1030)
  %11 = add nsw i32 %9, 1, !dbg !1036
    #dbg_value(i32 %11, !883, !DIExpression(), !1030)
  %12 = add nuw nsw i32 %8, 1, !dbg !1037
    #dbg_value(i32 %12, !885, !DIExpression(), !1030)
  %13 = icmp slt i32 %11, %0, !dbg !1038
  %14 = icmp samesign ult i32 %8, 17, !dbg !1039
  %15 = select i1 %13, i1 %14, i1 false, !dbg !1039
  br i1 %15, label %6, label %16, !dbg !1040, !llvm.loop !1041

16:                                               ; preds = %6
  %17 = add nsw i32 %7, 49, !dbg !1043
    #dbg_value(i32 %17, !884, !DIExpression(), !1030)
  br i1 %13, label %2, label %18, !dbg !1044, !llvm.loop !1045

18:                                               ; preds = %16
  %19 = srem i32 %17, 4, !dbg !1047
    #dbg_value(i32 %19, !886, !DIExpression(), !1030)
  %20 = icmp eq i32 %19, 0, !dbg !1048
  br i1 %20, label %31, label %21, !dbg !1049

21:                                               ; preds = %18
    #dbg_value(i32 poison, !887, !DIExpression(), !1030)
    #dbg_value(i32 poison, !884, !DIExpression(), !1030)
  %22 = sub i32 %3, %19, !dbg !1050
  %23 = add i32 %22, 67, !dbg !1050
  %24 = add nsw i32 %4, 1, !dbg !1050
  %25 = tail call i32 @llvm.smax.i32(i32 %0, i32 %24), !dbg !1050
  %26 = xor i32 %4, -1, !dbg !1050
  %27 = add i32 %25, %26, !dbg !1050
  %28 = tail call i32 @llvm.umin.i32(i32 %27, i32 17), !dbg !1050
  %29 = mul nuw nsw i32 %28, 48, !dbg !1050
  %30 = add i32 %23, %29, !dbg !1050
  br label %31, !dbg !1051

31:                                               ; preds = %21, %18
  %32 = phi i32 [ %17, %18 ], [ %30, %21 ], !dbg !1052
    #dbg_value(i32 %32, !884, !DIExpression(), !1030)
  %33 = add nsw i32 %32, 4, !dbg !1051
  ret i32 %33, !dbg !1053
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local noundef i32 @ObjShadow_BuildPacket(ptr noundef initializes((0, 32)) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #6 !dbg !1054 {
    #dbg_value(ptr %0, !1061, !DIExpression(), !1074)
    #dbg_value(i32 %1, !1062, !DIExpression(), !1074)
    #dbg_value(ptr %2, !1063, !DIExpression(), !1074)
    #dbg_value(ptr %3, !1064, !DIExpression(), !1074)
  store i32 1610612736, ptr %0, align 4, !dbg !1075
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1076
  store i32 1812037632, ptr %5, align 4, !dbg !1077
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1078
  store i32 808370176, ptr %6, align 4, !dbg !1079
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1080
  store i32 32768, ptr %7, align 4, !dbg !1081
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1082
  store i32 1042, ptr %8, align 4, !dbg !1083
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1084
  store i32 385875968, ptr %9, align 4, !dbg !1085
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1086
  store i32 0, ptr %10, align 4, !dbg !1087
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1088
  store i32 0, ptr %11, align 4, !dbg !1089
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1090
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1091
    #dbg_value(ptr addrspace(271) %13, !1065, !DIExpression(), !1074)
    #dbg_value(i32 0, !1068, !DIExpression(), !1074)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %17 = sext i32 %1 to i64, !dbg !1092
  br label %18, !dbg !1092

18:                                               ; preds = %166, %4
  %19 = phi i64 [ 0, %4 ], [ %161, %166 ], !dbg !1074
  %20 = phi ptr addrspace(271) [ %13, %4 ], [ %171, %166 ], !dbg !1074
    #dbg_value(ptr addrspace(271) %20, !1065, !DIExpression(), !1074)
    #dbg_value(i32 poison, !1068, !DIExpression(), !1074)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1093
    #dbg_value(ptr addrspace(271) %21, !1065, !DIExpression(), !1074)
  store i32 1812168704, ptr addrspace(271) %20, align 4, !dbg !1095
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !1096
    #dbg_value(ptr addrspace(271) %22, !1065, !DIExpression(), !1074)
  store i32 32769, ptr addrspace(271) %21, align 4, !dbg !1097
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !1098
    #dbg_value(ptr addrspace(271) %23, !1065, !DIExpression(), !1074)
  store i32 268435456, ptr addrspace(271) %22, align 4, !dbg !1099
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !1100
    #dbg_value(ptr addrspace(271) %24, !1065, !DIExpression(), !1074)
  store i32 6, ptr addrspace(271) %23, align 4, !dbg !1101
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 20, !dbg !1102
    #dbg_value(ptr addrspace(271) %25, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1103
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !1104
    #dbg_value(ptr addrspace(271) %26, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1105
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 28, !dbg !1106
    #dbg_value(ptr addrspace(271) %27, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1107
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !1108
    #dbg_value(ptr addrspace(271) %28, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !1109
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 36, !dbg !1110
    #dbg_value(ptr addrspace(271) %29, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !1111
    #dbg_value(ptr addrspace(271) %29, !1067, !DIExpression(), !1074)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !1112
    #dbg_value(ptr addrspace(271) %30, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !1113
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 44, !dbg !1114
    #dbg_value(ptr addrspace(271) %31, !1065, !DIExpression(), !1074)
  store i32 808337408, ptr addrspace(271) %30, align 4, !dbg !1115
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !1116
    #dbg_value(ptr addrspace(271) %32, !1065, !DIExpression(), !1074)
  store i32 1042, ptr addrspace(271) %31, align 4, !dbg !1117
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 52, !dbg !1118
    #dbg_value(ptr addrspace(271) %33, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !1119
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56, !dbg !1120
    #dbg_value(ptr addrspace(271) %34, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !1121
    #dbg_value(ptr addrspace(271) %34, !1066, !DIExpression(), !1074)
    #dbg_value(i32 0, !1069, !DIExpression(), !1074)
  %35 = shl i64 %19, 32, !dbg !1122
  %36 = ashr exact i64 %35, 32, !dbg !1122
  br label %37, !dbg !1122

37:                                               ; preds = %18, %37
  %38 = phi i64 [ %161, %37 ], [ %36, %18 ], !dbg !1123
  %39 = phi ptr addrspace(271) [ %160, %37 ], [ %34, %18 ], !dbg !1123
  %40 = phi i32 [ %162, %37 ], [ 0, %18 ], !dbg !1124
    #dbg_value(i32 %40, !1069, !DIExpression(), !1074)
    #dbg_value(i64 %38, !1068, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %39, !1066, !DIExpression(), !1074)
    #dbg_value(i32 0, !1070, !DIExpression(), !1074)
  %41 = getelementptr inbounds %struct.ObjShadowTri, ptr %2, i64 %38
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 48
  %43 = getelementptr inbounds nuw i8, ptr %41, i64 52
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 56
  %45 = icmp ne i32 %40, 0
    #dbg_value(i64 0, !1070, !DIExpression(), !1074)
  %46 = load float, ptr %41, align 4, !dbg !1125
  %47 = load float, ptr %42, align 4, !dbg !1129
  %48 = fmul float %47, 0x3F947AE140000000, !dbg !1130
  %49 = fadd float %46, %48, !dbg !1131
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !1132
    #dbg_value(ptr addrspace(271) %50, !1066, !DIExpression(), !1074)
  store float %49, ptr addrspace(271) %39, align 4, !dbg !1133
  %51 = getelementptr inbounds nuw i8, ptr %41, i64 4, !dbg !1134
  %52 = load float, ptr %51, align 4, !dbg !1134
  %53 = load float, ptr %43, align 4, !dbg !1135
  %54 = fmul float %53, 0x3F947AE140000000, !dbg !1136
  %55 = fadd float %52, %54, !dbg !1137
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8, !dbg !1138
    #dbg_value(ptr addrspace(271) %56, !1066, !DIExpression(), !1074)
  store float %55, ptr addrspace(271) %50, align 4, !dbg !1139
  %57 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !1140
  %58 = load float, ptr %57, align 4, !dbg !1140
  %59 = load float, ptr %44, align 4, !dbg !1141
  %60 = fmul float %59, 0x3F947AE140000000, !dbg !1142
  %61 = fadd float %58, %60, !dbg !1143
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 12, !dbg !1144
    #dbg_value(ptr addrspace(271) %62, !1066, !DIExpression(), !1074)
  store float %61, ptr addrspace(271) %56, align 4, !dbg !1145
    #dbg_value(ptr addrspace(271) %62, !1065, !DIExpression(), !1074)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !1146
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !1146
    #dbg_value(ptr addrspace(271) %63, !1065, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %63, !1065, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %63, !1066, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %63, !1066, !DIExpression(), !1074)
  %65 = zext i1 %45 to i32
  store i32 %65, ptr addrspace(271) %62, align 4, !dbg !1146
  %66 = load float, ptr %42, align 4, !dbg !1146
  store float %66, ptr addrspace(271) %63, align 4, !dbg !1146
  %67 = load float, ptr %43, align 4, !dbg !1146
  store float %67, ptr addrspace(271) %64, align 4, !dbg !1146
    #dbg_value(ptr addrspace(271) poison, !1066, !DIExpression(), !1074)
  %68 = load float, ptr %44, align 4, !dbg !1150
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 24, !dbg !1151
  store float %68, ptr addrspace(271) %69, align 4, !dbg !1152
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 28, !dbg !1153
  store float 1.000000e+00, ptr addrspace(271) %70, align 4, !dbg !1154
  %71 = load float, ptr %3, align 4, !dbg !1155
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 32, !dbg !1156
  store float %71, ptr addrspace(271) %72, align 4, !dbg !1157
  %73 = load float, ptr %14, align 4, !dbg !1158
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 36, !dbg !1159
  store float %73, ptr addrspace(271) %74, align 4, !dbg !1160
  %75 = load float, ptr %15, align 4, !dbg !1161
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 40, !dbg !1162
  store float %75, ptr addrspace(271) %76, align 4, !dbg !1163
  %77 = load float, ptr %16, align 4, !dbg !1164
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 44, !dbg !1165
  store float %77, ptr addrspace(271) %78, align 4, !dbg !1166
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 48, !dbg !1167
  store float 0.000000e+00, ptr addrspace(271) %79, align 4, !dbg !1168
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 52, !dbg !1169
  store float 0.000000e+00, ptr addrspace(271) %80, align 4, !dbg !1170
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 56, !dbg !1171
  store float 1.000000e+00, ptr addrspace(271) %81, align 4, !dbg !1172
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 60, !dbg !1173
  store float 0.000000e+00, ptr addrspace(271) %82, align 4, !dbg !1174
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 64, !dbg !1175
    #dbg_value(ptr addrspace(271) %83, !1066, !DIExpression(), !1074)
    #dbg_value(i64 1, !1070, !DIExpression(), !1074)
  %84 = getelementptr inbounds nuw i8, ptr %41, i64 16, !dbg !1176
  %85 = load float, ptr %84, align 4, !dbg !1125
  %86 = load float, ptr %42, align 4, !dbg !1129
  %87 = fmul float %86, 0x3F947AE140000000, !dbg !1130
  %88 = fadd float %85, %87, !dbg !1177
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 68, !dbg !1178
    #dbg_value(ptr addrspace(271) %89, !1066, !DIExpression(), !1074)
  store float %88, ptr addrspace(271) %83, align 4, !dbg !1179
  %90 = getelementptr inbounds nuw i8, ptr %41, i64 20, !dbg !1134
  %91 = load float, ptr %90, align 4, !dbg !1134
  %92 = load float, ptr %43, align 4, !dbg !1135
  %93 = fmul float %92, 0x3F947AE140000000, !dbg !1136
  %94 = fadd float %91, %93, !dbg !1180
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 72, !dbg !1181
    #dbg_value(ptr addrspace(271) %95, !1066, !DIExpression(), !1074)
  store float %94, ptr addrspace(271) %89, align 4, !dbg !1182
  %96 = getelementptr inbounds nuw i8, ptr %41, i64 24, !dbg !1140
  %97 = load float, ptr %96, align 4, !dbg !1140
  %98 = load float, ptr %44, align 4, !dbg !1141
  %99 = fmul float %98, 0x3F947AE140000000, !dbg !1142
  %100 = fadd float %97, %99, !dbg !1183
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 76, !dbg !1184
    #dbg_value(ptr addrspace(271) %101, !1066, !DIExpression(), !1074)
  store float %100, ptr addrspace(271) %95, align 4, !dbg !1185
    #dbg_value(ptr addrspace(271) %101, !1065, !DIExpression(), !1074)
  %102 = zext i1 %45 to i32, !dbg !1186
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 80, !dbg !1146
  store i32 %102, ptr addrspace(271) %101, align 4, !dbg !1146
  %104 = load float, ptr %42, align 4, !dbg !1146
  store float %104, ptr addrspace(271) %103, align 4, !dbg !1146
  %105 = load float, ptr %43, align 4, !dbg !1146
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 84, !dbg !1146
  store float %105, ptr addrspace(271) %106, align 4, !dbg !1146
    #dbg_value(ptr addrspace(271) poison, !1066, !DIExpression(), !1074)
  %107 = load float, ptr %44, align 4, !dbg !1187
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 88, !dbg !1151
  store float %107, ptr addrspace(271) %108, align 4, !dbg !1188
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 92, !dbg !1153
  store float 1.000000e+00, ptr addrspace(271) %109, align 4, !dbg !1189
  %110 = load float, ptr %3, align 4, !dbg !1190
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 96, !dbg !1156
  store float %110, ptr addrspace(271) %111, align 4, !dbg !1191
  %112 = load float, ptr %14, align 4, !dbg !1192
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 100, !dbg !1159
  store float %112, ptr addrspace(271) %113, align 4, !dbg !1193
  %114 = load float, ptr %15, align 4, !dbg !1194
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 104, !dbg !1162
  store float %114, ptr addrspace(271) %115, align 4, !dbg !1195
  %116 = load float, ptr %16, align 4, !dbg !1196
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 108, !dbg !1165
  store float %116, ptr addrspace(271) %117, align 4, !dbg !1197
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 112, !dbg !1167
  store float 0.000000e+00, ptr addrspace(271) %118, align 4, !dbg !1198
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 116, !dbg !1169
  store float 0.000000e+00, ptr addrspace(271) %119, align 4, !dbg !1199
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 120, !dbg !1171
  store float 1.000000e+00, ptr addrspace(271) %120, align 4, !dbg !1200
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 124, !dbg !1173
  store float 0.000000e+00, ptr addrspace(271) %121, align 4, !dbg !1201
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 128, !dbg !1202
    #dbg_value(ptr addrspace(271) %122, !1066, !DIExpression(), !1074)
    #dbg_value(i64 2, !1070, !DIExpression(), !1074)
  %123 = getelementptr inbounds nuw i8, ptr %41, i64 32, !dbg !1176
  %124 = load float, ptr %123, align 4, !dbg !1125
  %125 = load float, ptr %42, align 4, !dbg !1129
  %126 = fmul float %125, 0x3F947AE140000000, !dbg !1130
  %127 = fadd float %124, %126, !dbg !1203
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 132, !dbg !1204
    #dbg_value(ptr addrspace(271) %128, !1066, !DIExpression(), !1074)
  store float %127, ptr addrspace(271) %122, align 4, !dbg !1205
  %129 = getelementptr inbounds nuw i8, ptr %41, i64 36, !dbg !1134
  %130 = load float, ptr %129, align 4, !dbg !1134
  %131 = load float, ptr %43, align 4, !dbg !1135
  %132 = fmul float %131, 0x3F947AE140000000, !dbg !1136
  %133 = fadd float %130, %132, !dbg !1206
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 136, !dbg !1207
    #dbg_value(ptr addrspace(271) %134, !1066, !DIExpression(), !1074)
  store float %133, ptr addrspace(271) %128, align 4, !dbg !1208
  %135 = getelementptr inbounds nuw i8, ptr %41, i64 40, !dbg !1140
  %136 = load float, ptr %135, align 4, !dbg !1140
  %137 = load float, ptr %44, align 4, !dbg !1141
  %138 = fmul float %137, 0x3F947AE140000000, !dbg !1142
  %139 = fadd float %136, %138, !dbg !1209
    #dbg_value(ptr addrspace(271) %122, !1066, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1074)
  store float %139, ptr addrspace(271) %134, align 4, !dbg !1210
    #dbg_value(ptr addrspace(271) %122, !1065, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !1074)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 140, !dbg !1211
    #dbg_value(ptr addrspace(271) %140, !1066, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %140, !1065, !DIExpression(), !1074)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 144, !dbg !1212
    #dbg_value(ptr addrspace(271) %141, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %140, align 4, !dbg !1214
    #dbg_value(ptr addrspace(271) %141, !1066, !DIExpression(), !1074)
  %142 = load float, ptr %42, align 4, !dbg !1215
  store float %142, ptr addrspace(271) %141, align 4, !dbg !1216
  %143 = load float, ptr %43, align 4, !dbg !1217
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 148, !dbg !1218
  store float %143, ptr addrspace(271) %144, align 4, !dbg !1219
  %145 = load float, ptr %44, align 4, !dbg !1220
    #dbg_value(ptr addrspace(271) poison, !1066, !DIExpression(), !1074)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 152, !dbg !1151
  store float %145, ptr addrspace(271) %146, align 4, !dbg !1221
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 156, !dbg !1153
  store float 1.000000e+00, ptr addrspace(271) %147, align 4, !dbg !1222
  %148 = load float, ptr %3, align 4, !dbg !1223
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 160, !dbg !1156
  store float %148, ptr addrspace(271) %149, align 4, !dbg !1224
  %150 = load float, ptr %14, align 4, !dbg !1225
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 164, !dbg !1159
  store float %150, ptr addrspace(271) %151, align 4, !dbg !1226
  %152 = load float, ptr %15, align 4, !dbg !1227
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 168, !dbg !1162
  store float %152, ptr addrspace(271) %153, align 4, !dbg !1228
  %154 = load float, ptr %16, align 4, !dbg !1229
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 172, !dbg !1165
  store float %154, ptr addrspace(271) %155, align 4, !dbg !1230
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 176, !dbg !1167
  store float 0.000000e+00, ptr addrspace(271) %156, align 4, !dbg !1231
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 180, !dbg !1169
  store float 0.000000e+00, ptr addrspace(271) %157, align 4, !dbg !1232
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 184, !dbg !1171
  store float 1.000000e+00, ptr addrspace(271) %158, align 4, !dbg !1233
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 188, !dbg !1173
  store float 0.000000e+00, ptr addrspace(271) %159, align 4, !dbg !1234
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 192, !dbg !1235
    #dbg_value(ptr addrspace(271) %160, !1066, !DIExpression(), !1074)
    #dbg_value(i64 3, !1070, !DIExpression(), !1074)
  %161 = add nsw i64 %38, 1, !dbg !1236
    #dbg_value(i64 %161, !1068, !DIExpression(), !1074)
  %162 = add nuw nsw i32 %40, 1, !dbg !1237
    #dbg_value(i32 %162, !1069, !DIExpression(), !1074)
  %163 = icmp slt i64 %161, %17, !dbg !1238
  %164 = icmp samesign ult i32 %40, 17, !dbg !1239
  %165 = select i1 %163, i1 %164, i1 false, !dbg !1239
  br i1 %165, label %37, label %166, !dbg !1240, !llvm.loop !1241

166:                                              ; preds = %37
    #dbg_value(ptr addrspace(271) %160, !1065, !DIExpression(), !1074)
  %167 = mul nuw nsw i32 %162, 3, !dbg !1243
    #dbg_value(i32 %167, !1072, !DIExpression(), !1074)
  %168 = or i32 %167, 32768, !dbg !1244
  store i32 %168, ptr addrspace(271) %29, align 4, !dbg !1245
  %169 = mul nuw nsw i32 %162, 786432, !dbg !1246
  %170 = or i32 %169, 1811972099, !dbg !1247
  store i32 %170, ptr addrspace(271) %33, align 4, !dbg !1248
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 196, !dbg !1249
    #dbg_value(ptr addrspace(271) %171, !1065, !DIExpression(), !1074)
  store i32 385875968, ptr addrspace(271) %160, align 4, !dbg !1250
  br i1 %163, label %18, label %172, !dbg !1251, !llvm.loop !1252

172:                                              ; preds = %166
  %173 = ptrtoint ptr addrspace(271) %171 to i32, !dbg !1254
  %174 = zext i32 %173 to i64, !dbg !1254
  %175 = ptrtoint ptr %0 to i64, !dbg !1254
  %176 = sub i64 %174, %175, !dbg !1254
  %177 = lshr exact i64 %176, 2, !dbg !1255
  %178 = trunc i64 %177 to i32, !dbg !1256
    #dbg_value(i32 %178, !1072, !DIExpression(), !1074)
  %179 = srem i32 %178, 4, !dbg !1257
    #dbg_value(i32 %179, !1071, !DIExpression(), !1074)
  %180 = icmp eq i32 %179, 0, !dbg !1258
  br i1 %180, label %202, label %181, !dbg !1260

181:                                              ; preds = %172
    #dbg_value(!DIArgList(i32 4, i32 %179), !1071, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !1074)
    #dbg_value(i32 0, !1070, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %171, !1065, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %171, !1065, !DIExpression(), !1074)
    #dbg_value(i32 0, !1070, !DIExpression(), !1074)
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 200, !dbg !1261
    #dbg_value(ptr addrspace(271) %182, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %171, align 4, !dbg !1265
    #dbg_value(i32 1, !1070, !DIExpression(), !1074)
  %183 = icmp eq i32 %179, 3, !dbg !1266
  br i1 %183, label %202, label %184, !dbg !1267, !llvm.loop !1268

184:                                              ; preds = %181
    #dbg_value(ptr addrspace(271) %182, !1065, !DIExpression(), !1074)
    #dbg_value(i32 1, !1070, !DIExpression(), !1074)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 204, !dbg !1271
    #dbg_value(ptr addrspace(271) %185, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %182, align 4, !dbg !1272
    #dbg_value(i32 2, !1070, !DIExpression(), !1074)
  %186 = icmp eq i32 %179, 2, !dbg !1273
  br i1 %186, label %202, label %187, !dbg !1274, !llvm.loop !1268

187:                                              ; preds = %184
    #dbg_value(ptr addrspace(271) %185, !1065, !DIExpression(), !1074)
    #dbg_value(i32 2, !1070, !DIExpression(), !1074)
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 208, !dbg !1275
    #dbg_value(ptr addrspace(271) %188, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %185, align 4, !dbg !1276
    #dbg_value(i32 3, !1070, !DIExpression(), !1074)
  %189 = icmp eq i32 %179, 1, !dbg !1277
  br i1 %189, label %202, label %190, !dbg !1278, !llvm.loop !1268

190:                                              ; preds = %187
    #dbg_value(ptr addrspace(271) %188, !1065, !DIExpression(), !1074)
    #dbg_value(i32 3, !1070, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %39, !1065, !DIExpression(DW_OP_plus_uconst, 212, DW_OP_stack_value), !1074)
  store i32 0, ptr addrspace(271) %188, align 4, !dbg !1279
    #dbg_value(i32 4, !1070, !DIExpression(), !1074)
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 212, !dbg !1280
    #dbg_value(ptr addrspace(271) %191, !1065, !DIExpression(), !1074)
    #dbg_value(ptr addrspace(271) %191, !1065, !DIExpression(), !1074)
    #dbg_value(i32 4, !1070, !DIExpression(), !1074)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 216, !dbg !1281
    #dbg_value(ptr addrspace(271) %192, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %191, align 4, !dbg !1282
    #dbg_value(i32 5, !1070, !DIExpression(), !1074)
  %193 = icmp eq i32 %179, -1, !dbg !1283
  br i1 %193, label %202, label %194, !dbg !1284, !llvm.loop !1268

194:                                              ; preds = %190
    #dbg_value(ptr addrspace(271) %192, !1065, !DIExpression(), !1074)
    #dbg_value(i32 5, !1070, !DIExpression(), !1074)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 220, !dbg !1285
    #dbg_value(ptr addrspace(271) %195, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %192, align 4, !dbg !1286
    #dbg_value(i32 6, !1070, !DIExpression(), !1074)
  %196 = icmp eq i32 %179, -2, !dbg !1287
  br i1 %196, label %202, label %197, !dbg !1288, !llvm.loop !1268

197:                                              ; preds = %194
    #dbg_value(ptr addrspace(271) %195, !1065, !DIExpression(), !1074)
    #dbg_value(i32 6, !1070, !DIExpression(), !1074)
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 224, !dbg !1289
    #dbg_value(ptr addrspace(271) %198, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %195, align 4, !dbg !1290
    #dbg_value(i32 7, !1070, !DIExpression(), !1074)
  %199 = icmp eq i32 %179, -3, !dbg !1291
  br i1 %199, label %202, label %200, !dbg !1292, !llvm.loop !1268

200:                                              ; preds = %197
    #dbg_value(ptr addrspace(271) %198, !1065, !DIExpression(), !1074)
    #dbg_value(i32 7, !1070, !DIExpression(), !1074)
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 228, !dbg !1293
    #dbg_value(ptr addrspace(271) %201, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %198, align 4, !dbg !1294
    #dbg_value(i32 8, !1070, !DIExpression(), !1074)
  br label %202, !dbg !1295

202:                                              ; preds = %181, %184, %187, %190, %194, %197, %200, %172
  %203 = phi ptr addrspace(271) [ %171, %172 ], [ %182, %181 ], [ %185, %184 ], [ %188, %187 ], [ %201, %200 ], [ %192, %190 ], [ %195, %194 ], [ %198, %197 ], !dbg !1296
    #dbg_value(ptr addrspace(271) %203, !1065, !DIExpression(), !1074)
    #dbg_value(i32 1, !1073, !DIExpression(), !1074)
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !1297
    #dbg_value(ptr addrspace(271) %204, !1065, !DIExpression(), !1074)
  store i32 1879048192, ptr addrspace(271) %203, align 4, !dbg !1298
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !1299
    #dbg_value(ptr addrspace(271) %205, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %204, align 4, !dbg !1300
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 12, !dbg !1301
    #dbg_value(ptr addrspace(271) %206, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %205, align 4, !dbg !1302
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 16, !dbg !1303
    #dbg_value(ptr addrspace(271) %207, !1065, !DIExpression(), !1074)
  store i32 0, ptr addrspace(271) %206, align 4, !dbg !1304
  %208 = ptrtoint ptr addrspace(271) %207 to i32, !dbg !1305
  %209 = zext i32 %208 to i64, !dbg !1305
  %210 = sub i64 %209, %175, !dbg !1305
  %211 = ashr exact i64 %210, 2, !dbg !1305
  %212 = sdiv i64 %211, 4, !dbg !1306
  %213 = trunc i64 %212 to i32, !dbg !1307
  %214 = add i32 %213, 1610612734, !dbg !1307
  store i32 %214, ptr %0, align 4, !dbg !1308
  ret i32 1, !dbg !1309
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_MakePlaneMtx(ptr noundef writeonly captures(none) initializes((0, 64)) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1310 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1328
    #dbg_assign(i1 poison, !1320, !DIExpression(), !1328, ptr %5, !DIExpression(), !1329)
    #dbg_value(ptr %0, !1316, !DIExpression(), !1329)
    #dbg_value(ptr %1, !1317, !DIExpression(), !1329)
    #dbg_value(ptr %2, !1318, !DIExpression(), !1329)
    #dbg_value(float %3, !1319, !DIExpression(), !1329)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1330
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %2) #10, !dbg !1331
  %6 = load float, ptr %5, align 4, !dbg !1332
  %7 = fneg float %6, !dbg !1333
    #dbg_value(float %7, !1321, !DIExpression(), !1329)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1334
  %9 = load float, ptr %8, align 4, !dbg !1334
  %10 = fneg float %9, !dbg !1335
    #dbg_value(float %10, !1322, !DIExpression(), !1329)
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1336
  %12 = load float, ptr %11, align 4, !dbg !1336
  %13 = fneg float %12, !dbg !1337
    #dbg_value(float %13, !1323, !DIExpression(), !1329)
  %14 = load float, ptr %1, align 4, !dbg !1338
    #dbg_value(float %14, !1324, !DIExpression(), !1329)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1339
  %16 = load float, ptr %15, align 4, !dbg !1340
    #dbg_value(float %16, !1325, !DIExpression(), !1329)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1341
  %18 = load float, ptr %17, align 4, !dbg !1342
    #dbg_value(float %18, !1326, !DIExpression(), !1329)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1343
  %20 = load float, ptr %19, align 4, !dbg !1343
  %21 = fadd float %3, %20, !dbg !1344
    #dbg_value(float poison, !1327, !DIExpression(), !1329)
  %22 = fmul float %16, %10, !dbg !1345
  %23 = fmul float %18, %13, !dbg !1346
  %24 = fadd float %22, %23, !dbg !1347
  store float %24, ptr %0, align 4, !dbg !1348
  %25 = fmul float %9, %14, !dbg !1349
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1350
  store float %25, ptr %26, align 4, !dbg !1351
  %27 = fmul float %12, %14, !dbg !1352
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1353
  store float %27, ptr %28, align 4, !dbg !1354
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1355
  store float 0.000000e+00, ptr %29, align 4, !dbg !1356
  %30 = fmul float %6, %16, !dbg !1357
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1358
  store float %30, ptr %31, align 4, !dbg !1359
  %32 = fmul float %14, %7, !dbg !1360
  %33 = fadd float %32, %23, !dbg !1361
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1362
  store float %33, ptr %34, align 4, !dbg !1363
  %35 = fmul float %12, %16, !dbg !1364
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1365
  store float %35, ptr %36, align 4, !dbg !1366
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1367
  store float 0.000000e+00, ptr %37, align 4, !dbg !1368
  %38 = fmul float %6, %18, !dbg !1369
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1370
  store float %38, ptr %39, align 4, !dbg !1371
  %40 = fmul float %9, %18, !dbg !1372
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1373
  store float %40, ptr %41, align 4, !dbg !1374
  %42 = fadd float %32, %22, !dbg !1375
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1376
  store float %42, ptr %43, align 4, !dbg !1377
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1378
  store float 0.000000e+00, ptr %44, align 4, !dbg !1379
  %45 = fmul float %6, %21, !dbg !1380
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1381
  store float %45, ptr %46, align 4, !dbg !1382
  %47 = fmul float %9, %21, !dbg !1383
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1384
  store float %47, ptr %48, align 4, !dbg !1385
  %49 = fmul float %12, %21, !dbg !1386
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1387
  store float %49, ptr %50, align 4, !dbg !1388
  %51 = fadd float %42, %23, !dbg !1389
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1390
  store float %51, ptr %52, align 4, !dbg !1391
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1392
  ret void, !dbg !1393
}

; Function Attrs: noimplicitfloat
declare !dbg !1394 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ObjShadow_CalcScreenDist(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1397 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1408
    #dbg_assign(i1 poison, !1405, !DIExpression(), !1408, ptr %5, !DIExpression(), !1409)
    #dbg_value(ptr %0, !1401, !DIExpression(), !1409)
    #dbg_value(ptr %1, !1402, !DIExpression(), !1409)
    #dbg_value(float %2, !1403, !DIExpression(), !1409)
    #dbg_value(float %3, !1404, !DIExpression(), !1409)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1410
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %0, ptr noundef %1) #10, !dbg !1411
  %6 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #10, !dbg !1412
  %7 = call float @Port_sqrtf(float noundef %6) #10, !dbg !1413
    #dbg_value(float %7, !1406, !DIExpression(), !1409)
  %8 = fdiv float %2, %7, !dbg !1414
    #dbg_value(float %8, !1407, !DIExpression(), !1409)
  %9 = fmul float %8, %8, !dbg !1415
  %10 = fsub float 1.000000e+00, %9, !dbg !1416
  %11 = call float @Port_sqrtf(float noundef %10) #10, !dbg !1417
  %12 = fmul float %7, %11, !dbg !1418
  %13 = fmul float %3, %12, !dbg !1419
  %14 = fadd float %2, %2, !dbg !1420
  %15 = fdiv float %13, %14, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1422
  ret float %15, !dbg !1423
}

; Function Attrs: noimplicitfloat
declare !dbg !1424 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1427 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1430 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ObjShadow_IsEnabled(ptr noundef %0) local_unnamed_addr #0 !dbg !1433 {
    #dbg_value(ptr %0, !1435, !DIExpression(), !1436)
  %2 = tail call i32 @Port_StoryCh4RevertedObject(ptr noundef %0) #10, !dbg !1437
  %3 = icmp eq i32 %2, 0, !dbg !1440
  br i1 %3, label %4, label %15, !dbg !1441

4:                                                ; preds = %1
  %5 = tail call ptr @Battle_GetWork() #10, !dbg !1442
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 6640, !dbg !1444
  %7 = load i64, ptr %6, align 8, !dbg !1444
  %8 = and i64 %7, 8192, !dbg !1445
  %9 = icmp eq i64 %8, 0, !dbg !1446
  br i1 %9, label %10, label %15, !dbg !1447

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1448
  %12 = load i32, ptr %11, align 4, !dbg !1448
  %13 = lshr i32 %12, 28, !dbg !1436
  %14 = and i32 %13, 1, !dbg !1436
  br label %15, !dbg !1436

15:                                               ; preds = %10, %4, %1
  %16 = phi i32 [ 0, %4 ], [ 0, %1 ], [ %14, %10 ], !dbg !1436
  ret i32 %16, !dbg !1450
}

; Function Attrs: noimplicitfloat
declare !dbg !1451 dso_local i32 @Port_StoryCh4RevertedObject(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1454 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ObjShadow_IsFlat(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !1609 {
    #dbg_value(ptr %0, !1611, !DIExpression(), !1612)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1613
  %3 = load i32, ptr %2, align 4, !dbg !1613
  %4 = lshr i32 %3, 29, !dbg !1612
  %5 = and i32 %4, 1, !dbg !1612
  ret i32 %5, !dbg !1615
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_AddTargetEnv() local_unnamed_addr #0 !dbg !1616 {
  %1 = tail call ptr @Dma_BeginDirect() #10, !dbg !1625
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1626
    #dbg_value(ptr addrspace(271) %2, !1620, !DIExpression(), !1627)
  store i64 1152921504606846988, ptr addrspace(271) %2, align 8, !dbg !1628
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !1629
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !1630
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !1631
    #dbg_value(ptr addrspace(271) %4, !1620, !DIExpression(), !1627)
  store i64 71776119077928960, ptr addrspace(271) %4, align 8, !dbg !1632
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1633
  store i64 64, ptr addrspace(271) %5, align 8, !dbg !1634
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1635
    #dbg_value(ptr addrspace(271) %6, !1620, !DIExpression(), !1627)
  store i64 262480, ptr addrspace(271) %6, align 8, !dbg !1636
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !1637
  store i64 76, ptr addrspace(271) %7, align 8, !dbg !1638
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !1639
    #dbg_value(ptr addrspace(271) %8, !1620, !DIExpression(), !1627)
  store i64 5117051104, ptr addrspace(271) %8, align 8, !dbg !1640
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !1641
  store i64 78, ptr addrspace(271) %9, align 8, !dbg !1642
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1643
    #dbg_value(ptr addrspace(271) %10, !1620, !DIExpression(), !1627)
  store i64 131941395363840, ptr addrspace(271) %10, align 8, !dbg !1644
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1645
  store i64 24, ptr addrspace(271) %11, align 8, !dbg !1646
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !1647
    #dbg_value(ptr addrspace(271) %12, !1620, !DIExpression(), !1627)
  store i64 5, ptr addrspace(271) %12, align 8, !dbg !1648
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1649
  store i64 8, ptr addrspace(271) %13, align 8, !dbg !1650
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !1651
    #dbg_value(ptr addrspace(271) %14, !1620, !DIExpression(), !1627)
  store i64 1, ptr addrspace(271) %14, align 8, !dbg !1652
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !1653
  store i64 70, ptr addrspace(271) %15, align 8, !dbg !1654
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !1655
    #dbg_value(ptr addrspace(271) %16, !1620, !DIExpression(), !1627)
  store i64 0, ptr addrspace(271) %16, align 8, !dbg !1656
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1657
  store i64 74, ptr addrspace(271) %17, align 8, !dbg !1658
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !1659
    #dbg_value(ptr addrspace(271) %18, !1620, !DIExpression(), !1627)
  store i64 96, ptr addrspace(271) %18, align 8, !dbg !1660
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !1661
  store i64 20, ptr addrspace(271) %19, align 8, !dbg !1662
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1663
    #dbg_value(ptr addrspace(271) %20, !1620, !DIExpression(), !1627)
  store i64 196608, ptr addrspace(271) %20, align 8, !dbg !1664
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 152, !dbg !1665
  store i64 71, ptr addrspace(271) %21, align 8, !dbg !1666
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 160, !dbg !1667
    #dbg_value(ptr addrspace(271) %22, !1620, !DIExpression(), !1627)
  store i64 549755813988, ptr addrspace(271) %22, align 8, !dbg !1668
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !1669
  store i64 66, ptr addrspace(271) %23, align 8, !dbg !1670
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1671
    #dbg_value(ptr addrspace(271) %24, !1620, !DIExpression(), !1627)
  store i64 6, ptr addrspace(271) %24, align 8, !dbg !1672
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184, !dbg !1673
  store i64 0, ptr addrspace(271) %25, align 8, !dbg !1674
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !1675
    #dbg_value(ptr addrspace(271) %26, !1620, !DIExpression(), !1627)
  store i64 4575657221408423936, ptr addrspace(271) %26, align 8, !dbg !1676
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !1677
  store i64 1, ptr addrspace(271) %27, align 8, !dbg !1678
    #dbg_value(ptr addrspace(271) %2, !1620, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !1627)
    #dbg_value(ptr addrspace(271) %2, !1622, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !1627)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !1679
    #dbg_value(ptr addrspace(271) %28, !1620, !DIExpression(), !1627)
    #dbg_value(i32 0, !1624, !DIExpression(), !1627)
    #dbg_value(i32 0, !1623, !DIExpression(), !1627)
    #dbg_value(i64 0, !1624, !DIExpression(), !1627)
    #dbg_value(i32 0, !1623, !DIExpression(), !1627)
    #dbg_value(ptr addrspace(271) %28, !1620, !DIExpression(), !1627)
  store i64 2013296640, ptr addrspace(271) %28, align 8, !dbg !1680
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !1683
  store i64 2281732608, ptr addrspace(271) %29, align 8, !dbg !1684
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 240, !dbg !1685
    #dbg_value(ptr addrspace(271) %30, !1620, !DIExpression(), !1627)
    #dbg_value(i64 32, !1624, !DIExpression(), !1627)
    #dbg_value(i32 1, !1623, !DIExpression(), !1627)
  store i64 2013297152, ptr addrspace(271) %30, align 8, !dbg !1686
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 248, !dbg !1683
  store i64 2281733120, ptr addrspace(271) %31, align 8, !dbg !1687
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 256, !dbg !1688
    #dbg_value(ptr addrspace(271) %32, !1620, !DIExpression(), !1627)
    #dbg_value(i64 64, !1624, !DIExpression(), !1627)
    #dbg_value(i32 2, !1623, !DIExpression(), !1627)
  store i64 2013297664, ptr addrspace(271) %32, align 8, !dbg !1689
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 264, !dbg !1683
  store i64 2281733632, ptr addrspace(271) %33, align 8, !dbg !1690
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 272, !dbg !1691
    #dbg_value(ptr addrspace(271) %34, !1620, !DIExpression(), !1627)
    #dbg_value(i64 96, !1624, !DIExpression(), !1627)
    #dbg_value(i32 3, !1623, !DIExpression(), !1627)
  store i64 2013298176, ptr addrspace(271) %34, align 8, !dbg !1692
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 280, !dbg !1683
  store i64 2281734144, ptr addrspace(271) %35, align 8, !dbg !1693
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !1694
    #dbg_value(ptr addrspace(271) %36, !1620, !DIExpression(), !1627)
    #dbg_value(i64 128, !1624, !DIExpression(), !1627)
    #dbg_value(i32 4, !1623, !DIExpression(), !1627)
  store i64 2013298688, ptr addrspace(271) %36, align 8, !dbg !1695
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 296, !dbg !1683
  store i64 2281734656, ptr addrspace(271) %37, align 8, !dbg !1696
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 304, !dbg !1697
    #dbg_value(ptr addrspace(271) %38, !1620, !DIExpression(), !1627)
    #dbg_value(i64 160, !1624, !DIExpression(), !1627)
    #dbg_value(i32 5, !1623, !DIExpression(), !1627)
  store i64 2013299200, ptr addrspace(271) %38, align 8, !dbg !1698
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 312, !dbg !1683
  store i64 2281735168, ptr addrspace(271) %39, align 8, !dbg !1699
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 320, !dbg !1700
    #dbg_value(ptr addrspace(271) %40, !1620, !DIExpression(), !1627)
    #dbg_value(i64 192, !1624, !DIExpression(), !1627)
    #dbg_value(i32 6, !1623, !DIExpression(), !1627)
  store i64 2013299712, ptr addrspace(271) %40, align 8, !dbg !1701
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 328, !dbg !1683
  store i64 2281735680, ptr addrspace(271) %41, align 8, !dbg !1702
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 336, !dbg !1703
    #dbg_value(ptr addrspace(271) %42, !1620, !DIExpression(), !1627)
    #dbg_value(i64 224, !1624, !DIExpression(), !1627)
    #dbg_value(i32 7, !1623, !DIExpression(), !1627)
  store i64 2013300224, ptr addrspace(271) %42, align 8, !dbg !1704
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 344, !dbg !1683
  store i64 2281736192, ptr addrspace(271) %43, align 8, !dbg !1705
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 352, !dbg !1706
    #dbg_value(ptr addrspace(271) %44, !1620, !DIExpression(), !1627)
    #dbg_value(i64 256, !1624, !DIExpression(), !1627)
    #dbg_value(i32 8, !1623, !DIExpression(), !1627)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !1707
    #dbg_value(ptr addrspace(271) %45, !1620, !DIExpression(), !1627)
    #dbg_value(ptr addrspace(271) %45, !1622, !DIExpression(), !1627)
  store i64 2594073385365405704, ptr addrspace(271) %45, align 8, !dbg !1708
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !1709
  store i64 85, ptr addrspace(271) %46, align 8, !dbg !1710
  store i64 1152921504606879748, ptr addrspace(271) %44, align 8, !dbg !1711
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 360, !dbg !1712
  store i64 14, ptr addrspace(271) %47, align 8, !dbg !1713
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 368, !dbg !1714
    #dbg_value(ptr addrspace(271) %48, !1620, !DIExpression(), !1627)
  store i64 71494648396120065, ptr addrspace(271) %48, align 8, !dbg !1715
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 376, !dbg !1716
  store i64 64, ptr addrspace(271) %49, align 8, !dbg !1717
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 384, !dbg !1718
    #dbg_value(ptr addrspace(271) %50, !1620, !DIExpression(), !1627)
  store i64 4575657223564329088, ptr addrspace(271) %50, align 8, !dbg !1719
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 392, !dbg !1720
  store i64 1, ptr addrspace(271) %51, align 8, !dbg !1721
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 400, !dbg !1722
    #dbg_value(ptr addrspace(271) %52, !1620, !DIExpression(), !1627)
  store i64 0, ptr addrspace(271) %52, align 8, !dbg !1723
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 408, !dbg !1724
  store i64 26, ptr addrspace(271) %53, align 8, !dbg !1725
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 416, !dbg !1726
    #dbg_value(ptr addrspace(271) %54, !1620, !DIExpression(), !1627)
  store i64 72, ptr addrspace(271) %54, align 8, !dbg !1727
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 424, !dbg !1728
  store i64 27, ptr addrspace(271) %55, align 8, !dbg !1729
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 432, !dbg !1730
    #dbg_value(ptr addrspace(271) %56, !1620, !DIExpression(), !1627)
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1731
  tail call void @Dma_EndDirect(ptr noundef %57) #10, !dbg !1732
  ret void, !dbg !1733
}

; Function Attrs: noimplicitfloat
declare !dbg !1734 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1739 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ObjShadow_GetBox(ptr noundef initializes((0, 24)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1742 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1752
    #dbg_assign(i1 poison, !1749, !DIExpression(), !1752, ptr %3, !DIExpression(), !1753)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1754
    #dbg_assign(i1 poison, !1750, !DIExpression(), !1754, ptr %4, !DIExpression(), !1753)
    #dbg_value(ptr %0, !1747, !DIExpression(), !1753)
    #dbg_value(ptr %1, !1748, !DIExpression(), !1753)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1755
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1756
    #dbg_value(i32 0, !1751, !DIExpression(), !1753)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 2804, !dbg !1757
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %0, ptr noundef nonnull align 4 dereferenceable(24) %5, i64 24, i1 false), !dbg !1758
  call void @ColBox_GetCenter(ptr noundef nonnull %0, ptr noundef nonnull %3) #10, !dbg !1759
  call void @ColBox_GetHalf(ptr noundef nonnull %0, ptr noundef nonnull %4) #10, !dbg !1760
  %6 = call i32 @Battle_IsSplitScreen() #10, !dbg !1761
  %7 = icmp eq i32 %6, 0, !dbg !1763
  br i1 %7, label %14, label %8, !dbg !1764

8:                                                ; preds = %2
  %9 = load float, ptr %4, align 4, !dbg !1765
  %10 = fmul float %9, 0x3FF1999980000000, !dbg !1767
  store float %10, ptr %4, align 4, !dbg !1768, !DIAssignID !1769
    #dbg_assign(float %10, !1750, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1769, ptr %4, !DIExpression(), !1753)
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1770
  %12 = load float, ptr %11, align 4, !dbg !1771
  %13 = fmul float %12, 0x3FF1999980000000, !dbg !1772
  store float %13, ptr %11, align 4, !dbg !1773, !DIAssignID !1774
    #dbg_assign(float %13, !1750, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1774, ptr %11, !DIExpression(), !1753)
    #dbg_value(i32 1, !1751, !DIExpression(), !1753)
  br label %28, !dbg !1775

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4084, !dbg !1776
  %16 = load float, ptr %15, align 4, !dbg !1776
  %17 = fcmp ogt float %16, 5.000000e+01, !dbg !1778
  %18 = load float, ptr %4, align 4, !dbg !1779
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1779
  br i1 %17, label %20, label %24, !dbg !1780

20:                                               ; preds = %14
  %21 = fmul float %18, 0x3FF1999980000000, !dbg !1781
  store float %21, ptr %4, align 4, !dbg !1783, !DIAssignID !1784
    #dbg_assign(float %21, !1750, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1784, ptr %4, !DIExpression(), !1753)
  %22 = load float, ptr %19, align 4, !dbg !1785
  %23 = fmul float %22, 0x3FF1999980000000, !dbg !1786
  store float %23, ptr %19, align 4, !dbg !1787, !DIAssignID !1788
    #dbg_assign(float %23, !1750, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1788, ptr %19, !DIExpression(), !1753)
    #dbg_value(i32 1, !1751, !DIExpression(), !1753)
  br label %28, !dbg !1789

24:                                               ; preds = %14
  %25 = fmul float %18, 0x4002666660000000, !dbg !1790
  store float %25, ptr %4, align 4, !dbg !1792, !DIAssignID !1793
    #dbg_assign(float %25, !1750, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1793, ptr %4, !DIExpression(), !1753)
  %26 = load float, ptr %19, align 4, !dbg !1794
  %27 = fmul float %26, 0x4002666660000000, !dbg !1795
  store float %27, ptr %19, align 4, !dbg !1796, !DIAssignID !1797
    #dbg_assign(float %27, !1750, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1797, ptr %19, !DIExpression(), !1753)
  br label %28

28:                                               ; preds = %20, %24, %8
  %29 = phi i32 [ 1, %8 ], [ 1, %20 ], [ 0, %24 ], !dbg !1753
    #dbg_value(i32 %29, !1751, !DIExpression(), !1753)
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #10, !dbg !1798
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1799
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1799
  ret i32 %29, !dbg !1800
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !1801 dso_local void @ColBox_GetCenter(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local void @ColBox_GetHalf(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @ColBox_SetCenterHalf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_SetTarget(ptr noundef %0, ptr noundef initializes((8, 12), (48, 52)) %1) local_unnamed_addr #0 !dbg !1809 {
    #dbg_value(ptr %0, !1814, !DIExpression(), !1819)
    #dbg_value(ptr %1, !1815, !DIExpression(), !1819)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4084, !dbg !1820
  %4 = load float, ptr %3, align 4, !dbg !1821
    #dbg_value(float %4, !1816, !DIExpression(), !1819)
    #dbg_value(ptr addrspace(271) poison, !1817, !DIExpression(), !1819)
  %5 = fcmp ugt float %4, 2.300000e+01, !dbg !1822
  br i1 %5, label %9, label %6, !dbg !1824

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1825
  store float 1.800000e+01, ptr %7, align 4, !dbg !1827
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1828
  store float 0x3FAC28F5C0000000, ptr %8, align 4, !dbg !1829
  br label %19, !dbg !1830

9:                                                ; preds = %2
  %10 = fcmp ugt float %4, 5.000000e+01, !dbg !1831
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1833
  br i1 %10, label %14, label %12, !dbg !1834

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1835
  store float 0x4038665FE0000000, ptr %13, align 4, !dbg !1837
  store float 0x3FA5810620000000, ptr %11, align 4, !dbg !1838
  br label %19, !dbg !1839

14:                                               ; preds = %9
  %15 = fcmp ugt float %4, 7.000000e+01, !dbg !1840
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1842
  br i1 %15, label %18, label %17, !dbg !1843

17:                                               ; preds = %14
  store float 5.000000e+01, ptr %16, align 4, !dbg !1844
  store float 0x3F95810620000000, ptr %11, align 4, !dbg !1846
  br label %19, !dbg !1847

18:                                               ; preds = %14
  store float 8.500000e+01, ptr %16, align 4, !dbg !1848
  store float 0x3F889374A0000000, ptr %11, align 4, !dbg !1850
  br label %19

19:                                               ; preds = %12, %18, %17, %6
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !1851
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !1852
    #dbg_value(ptr addrspace(271) %21, !1817, !DIExpression(), !1819)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1853
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !1854
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1855
  tail call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef %24) #10, !dbg !1856
  ret void, !dbg !1857
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_MakeLightMtx(ptr noundef readnone captures(none) %0, ptr noundef initializes((32, 48)) %1) local_unnamed_addr #0 !dbg !1858 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1871
    #dbg_assign(i1 poison, !1862, !DIExpression(), !1871, ptr %3, !DIExpression(), !1872)
  %4 = alloca %struct.ObjVec8, align 8, !DIAssignID !1873
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1873, ptr %4, !DIExpression(), !1872)
    #dbg_value(ptr %0, !1860, !DIExpression(), !1872)
    #dbg_value(ptr %1, !1861, !DIExpression(), !1872)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1874
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1875
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjShadow_MakeLightMtx.angles, i64 16, i1 false), !dbg !1876, !DIAssignID !1877
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1877, ptr %4, !DIExpression(), !1872)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1878
  %6 = load float, ptr %5, align 4, !dbg !1879
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1880
  store float %6, ptr %7, align 4, !dbg !1881
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1882
  %9 = load float, ptr %8, align 4, !dbg !1882
  %10 = fadd float %9, 1.000000e+03, !dbg !1883
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1884
  store float %10, ptr %11, align 4, !dbg !1885
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1886
  %13 = load float, ptr %12, align 4, !dbg !1887
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1888
  store float %13, ptr %14, align 4, !dbg !1889
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1890
  store float 1.000000e+00, ptr %15, align 4, !dbg !1891
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #10, !dbg !1892
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1893
  store float -1.000000e+00, ptr %16, align 4, !dbg !1894, !DIAssignID !1895
    #dbg_assign(float -1.000000e+00, !1862, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1895, ptr %16, !DIExpression(), !1872)
  call void @Vu0Cur_LoadIdentity() #10, !dbg !1896
  call void @Vu0Cur_RotateZXY(ptr noundef nonnull %4) #10, !dbg !1897
  call void @Vu0Cur_StoreMtx(ptr noundef nonnull %3) #10, !dbg !1898
  %17 = load float, ptr %7, align 4, !dbg !1899
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !1900
  store float %17, ptr %18, align 4, !dbg !1901, !DIAssignID !1902
    #dbg_assign(float %17, !1862, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1902, ptr %18, !DIExpression(), !1872)
  %19 = load float, ptr %11, align 4, !dbg !1903
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !1904
  store float %19, ptr %20, align 4, !dbg !1905, !DIAssignID !1906
    #dbg_assign(float %19, !1862, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1906, ptr %20, !DIExpression(), !1872)
  %21 = load float, ptr %14, align 4, !dbg !1907
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !1908
  store float %21, ptr %22, align 4, !dbg !1909, !DIAssignID !1910
    #dbg_assign(float %21, !1862, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1910, ptr %22, !DIExpression(), !1872)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1911
  call void @Mtx_InverseRT(ptr noundef nonnull %23, ptr noundef nonnull %3) #10, !dbg !1912
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1913
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1913
  ret void, !dbg !1914
}

; Function Attrs: noimplicitfloat
declare !dbg !1915 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1918 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1919 dso_local void @Vu0Cur_RotateZXY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1920 dso_local void @Vu0Cur_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1921 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_MakeProjMtx(ptr readnone captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1924 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1944
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1945
    #dbg_assign(i1 poison, !1928, !DIExpression(), !1945, ptr %4, !DIExpression(), !1946)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1947
    #dbg_assign(i1 poison, !1929, !DIExpression(), !1947, ptr %5, !DIExpression(), !1946)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !1948
    #dbg_assign(i1 poison, !1930, !DIExpression(), !1948, ptr %6, !DIExpression(), !1946)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !1949
    #dbg_assign(i1 poison, !1931, !DIExpression(), !1949, ptr %7, !DIExpression(), !1946)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1950
    #dbg_assign(i1 poison, !1932, !DIExpression(), !1950, ptr %8, !DIExpression(), !1946)
    #dbg_value(ptr poison, !1926, !DIExpression(), !1946)
    #dbg_value(ptr %1, !1927, !DIExpression(), !1946)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1951
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1952
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1953
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1954
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1955
  %9 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 16) #10, !dbg !1956
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1957
  store float 1.000000e+00, ptr %10, align 4, !dbg !1958, !DIAssignID !1959
    #dbg_assign(float 1.000000e+00, !1932, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1959, ptr %10, !DIExpression(), !1946)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1960
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1961
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %11, ptr noundef nonnull %12) #10, !dbg !1962
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #10, !dbg !1963
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %8) #10, !dbg !1964
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #10, !dbg !1965
    #dbg_value(float 1.087700e+07, !1933, !DIExpression(), !1966)
    #dbg_value(float 1.000000e+00, !1935, !DIExpression(), !1966)
    #dbg_value(float 1.087700e+07, !1936, !DIExpression(), !1966)
    #dbg_value(float 1.000000e+00, !1937, !DIExpression(), !1966)
    #dbg_value(float 2.048000e+03, !1938, !DIExpression(), !1966)
    #dbg_value(float 2.048000e+03, !1939, !DIExpression(), !1966)
    #dbg_value(float 1.000000e+00, !1940, !DIExpression(), !1966)
    #dbg_value(float 1.000000e+00, !1941, !DIExpression(), !1966)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1967
  %14 = load float, ptr %13, align 4, !dbg !1967
    #dbg_assign(i1 poison, !1405, !DIExpression(), !1944, ptr %3, !DIExpression(), !1968)
    #dbg_value(ptr %11, !1401, !DIExpression(), !1968)
    #dbg_value(ptr %12, !1402, !DIExpression(), !1968)
    #dbg_value(float %14, !1403, !DIExpression(), !1968)
    #dbg_value(float 2.540000e+02, !1404, !DIExpression(), !1968)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1970
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %11, ptr noundef nonnull %12) #10, !dbg !1971
  %15 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #10, !dbg !1972
  %16 = call float @Port_sqrtf(float noundef %15) #10, !dbg !1973
    #dbg_value(float %16, !1406, !DIExpression(), !1968)
  %17 = fdiv float %14, %16, !dbg !1974
    #dbg_value(float %17, !1407, !DIExpression(), !1968)
  %18 = fmul float %17, %17, !dbg !1975
  %19 = fsub float 1.000000e+00, %18, !dbg !1976
  %20 = call float @Port_sqrtf(float noundef %19) #10, !dbg !1977
  %21 = fmul float %16, %20, !dbg !1978
  %22 = fmul float %21, 2.540000e+02, !dbg !1979
  %23 = fadd float %14, %14, !dbg !1980
  %24 = fdiv float %22, %23, !dbg !1981
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1982
    #dbg_value(float %24, !1942, !DIExpression(), !1966)
    #dbg_value(ptr %6, !1943, !DIExpression(), !1966)
  call void @Mtx_MakeViewScreen(ptr noundef nonnull %6, float noundef %24, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 2.048000e+03, float noundef 2.048000e+03, float noundef 1.000000e+00, float noundef 1.087700e+07, float noundef 1.000000e+00, float noundef 1.087700e+07) #10, !dbg !1983
  call void @Mtx_MakeCamera(ptr noundef nonnull %7, ptr noundef nonnull %12, ptr noundef nonnull %5, ptr noundef nonnull %4) #10, !dbg !1984
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !1985
  call void @Mtx_Mul(ptr noundef nonnull %25, ptr noundef nonnull %6, ptr noundef nonnull %7) #10, !dbg !1986
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1987
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1987
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1987
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1987
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1987
  ret void, !dbg !1988
}

; Function Attrs: noimplicitfloat
declare !dbg !1989 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1990 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1991 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1992 dso_local void @Mtx_MakeViewScreen(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1995 dso_local void @Mtx_MakeCamera(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1998 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_LoadProg(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2001 {
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !2034
    #dbg_assign(i1 poison, !2005, !DIExpression(), !2034, ptr %3, !DIExpression(), !2035)
  %4 = alloca %struct.ObjPlane8, align 8, !DIAssignID !2036
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2036, ptr %4, !DIExpression(), !2035)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !2037
    #dbg_assign(i1 poison, !2014, !DIExpression(), !2037, ptr %5, !DIExpression(), !2035)
    #dbg_value(ptr %0, !2003, !DIExpression(), !2035)
    #dbg_value(ptr %1, !2004, !DIExpression(), !2035)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2038
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2039
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjShadow_LoadProg.plane, i64 16, i1 false), !dbg !2040, !DIAssignID !2041
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2041, ptr %4, !DIExpression(), !2035)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2042
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !2043
    #dbg_value(ptr addrspace(271) poison, !2015, !DIExpression(), !2035)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !2044
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2045
    #dbg_value(ptr addrspace(271) %8, !2017, !DIExpression(), !2035)
  %9 = tail call ptr @Vu1Pkt_LoadProg2(i32 noundef 1) #10, !dbg !2046
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2047
    #dbg_value(ptr addrspace(271) %10, !2018, !DIExpression(), !2035)
  %11 = tail call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef 0) #10, !dbg !2048
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !2049
    #dbg_value(ptr %12, !2031, !DIExpression(), !2050)
    #dbg_value(ptr %5, !2033, !DIExpression(), !2050)
  call void @Mtx_InverseRT(ptr noundef nonnull %5, ptr noundef nonnull %12) #10, !dbg !2051
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192, !dbg !2052
    #dbg_value(ptr addrspace(271) %13, !2029, !DIExpression(), !2035)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2053
  call void @Mtx_Mul(ptr noundef %14, ptr noundef nonnull %5, ptr noundef nonnull %6) #10, !dbg !2054
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2055
  %16 = load float, ptr %15, align 4, !dbg !2056
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2057
  store float %16, ptr %17, align 4, !dbg !2058, !DIAssignID !2059
    #dbg_assign(float %16, !2006, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2059, ptr %17, !DIExpression(), !2035)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8224, !dbg !2060
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2061
  call void @ObjShadow_MakePlaneMtx(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %19, float noundef 0xBF847AE140000000) #11, !dbg !2062
  call void @Mtx_Copy(ptr noundef %14, ptr noundef nonnull %6) #10, !dbg !2063
  call void @Mtx_Mul(ptr noundef %14, ptr noundef %14, ptr noundef nonnull %3) #10, !dbg !2064
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 256, !dbg !2065
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2066
  call void @Mtx_Copy(ptr noundef %21, ptr noundef %14) #10, !dbg !2067
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !2068
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !2069
    #dbg_value(ptr addrspace(271) %23, !2030, !DIExpression(), !2035)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !2070
  store float 1.280000e+02, ptr addrspace(271) %24, align 4, !dbg !2071
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 52, !dbg !2072
  store float 1.280000e+02, ptr addrspace(271) %25, align 4, !dbg !2073
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !2074
  store float 1.280000e+02, ptr addrspace(271) %26, align 4, !dbg !2075
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 60, !dbg !2076
  store float 1.280000e+02, ptr addrspace(271) %27, align 4, !dbg !2077
  call void @ObjDraw_DrawPartsFlat(ptr noundef %0) #10, !dbg !2078
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2079
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2079
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2079
  ret void, !dbg !2080
}

; Function Attrs: noimplicitfloat
declare !dbg !2081 dso_local ptr @Vu1Pkt_LoadProg2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2085 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2094 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2095 dso_local void @ObjDraw_DrawPartsFlat(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2096 dso_local ptr @BtlObjPool3_Alloc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2100 dso_local ptr @Port_ObjExtraAlloc(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2103 dso_local i32 @BtlObjPool3_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_ResetEnv() local_unnamed_addr #0 !dbg !2106 {
  tail call void @Dma_AddScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #10, !dbg !2107
  tail call void @ObjGs_AddDefaultEnv() #10, !dbg !2108
  ret void, !dbg !2109
}

; Function Attrs: noimplicitfloat
declare !dbg !2110 dso_local void @Dma_AddScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2113 dso_local void @ObjGs_AddDefaultEnv() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2114 {
  %2 = alloca %struct.ColBoxE, align 4, !DIAssignID !2128
    #dbg_assign(i1 poison, !2117, !DIExpression(), !2128, ptr %2, !DIExpression(), !2129)
  %3 = alloca %struct.ObjVec8, align 8, !DIAssignID !2130
    #dbg_assign(i1 poison, !2125, !DIExpression(), !2130, ptr %3, !DIExpression(), !2131)
    #dbg_value(ptr %0, !2116, !DIExpression(), !2129)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2132
    #dbg_value(ptr %0, !1435, !DIExpression(), !2133)
  %4 = tail call i32 @Port_StoryCh4RevertedObject(ptr noundef %0) #10, !dbg !2135
  %5 = icmp eq i32 %4, 0, !dbg !2136
  br i1 %5, label %6, label %52, !dbg !2137

6:                                                ; preds = %1
  %7 = tail call ptr @Battle_GetWork() #10, !dbg !2138
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !2139
  %9 = load i64, ptr %8, align 8, !dbg !2139
  %10 = and i64 %9, 8192, !dbg !2140
  %11 = icmp eq i64 %10, 0, !dbg !2141
  br i1 %11, label %12, label %52, !dbg !2142

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2143
  %14 = load i32, ptr %13, align 4, !dbg !2143
  %15 = and i32 %14, 268435456, !dbg !2144
  %16 = icmp eq i32 %15, 0, !dbg !2144
  br i1 %16, label %52, label %17, !dbg !2145

17:                                               ; preds = %12
  %18 = tail call ptr @Battle_GetWork() #10, !dbg !2146
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 6640, !dbg !2147
  %20 = load i64, ptr %19, align 8, !dbg !2147
  %21 = and i64 %20, 256, !dbg !2148
  %22 = icmp eq i64 %21, 0, !dbg !2149
  br i1 %22, label %23, label %52, !dbg !2150

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !2151
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !2152
    #dbg_value(ptr addrspace(271) %25, !2118, !DIExpression(), !2153)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !2154
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !2155
    #dbg_value(ptr addrspace(271) %27, !2123, !DIExpression(), !2153)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8208, !dbg !2156
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !2157
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8212, !dbg !2158
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !2159
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8216, !dbg !2160
  store float 0.000000e+00, ptr addrspace(271) %30, align 4, !dbg !2161
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8240, !dbg !2162
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !2163
    #dbg_value(ptr addrspace(271) %32, !2124, !DIExpression(), !2153)
  %33 = call i32 @ObjShadow_GetBox(ptr noundef nonnull %2, ptr noundef nonnull %0) #11, !dbg !2164
  %34 = icmp eq i32 %33, 0, !dbg !2165
  br i1 %34, label %38, label %35, !dbg !2166

35:                                               ; preds = %23
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2167
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjShadow_Update.down, i64 16, i1 false), !dbg !2168, !DIAssignID !2169
    #dbg_assign(i1 poison, !2125, !DIExpression(), !2169, ptr %3, !DIExpression(), !2131)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8224, !dbg !2170
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2171
  call void @Vec4_Copy(ptr noundef %37, ptr noundef nonnull %3) #10, !dbg !2172
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2173
  br label %41, !dbg !2174

38:                                               ; preds = %23
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8224, !dbg !2175
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2177
  call void @BtlObjLight_GetHalf(ptr noundef %40) #10, !dbg !2178
  br label %41

41:                                               ; preds = %38, %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12, !dbg !2179
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2180
  %44 = xor i32 %43, 1, !dbg !2181
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !2182
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 212, !dbg !2183
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2183
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !2184
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !2185
  %49 = call i32 @StgShadow_Collect(i32 noundef %46, ptr noundef nonnull %2, i32 noundef 128, ptr noundef %48) #10, !dbg !2186
  store i32 %49, ptr addrspace(271) %28, align 4, !dbg !2187
  %50 = call ptr @StgShadow_GetOut() #10, !dbg !2188
  %51 = load float, ptr %50, align 4, !dbg !2189
  store float %51, ptr addrspace(271) %30, align 4, !dbg !2190
  br label %52, !dbg !2191

52:                                               ; preds = %1, %6, %17, %41, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2192
  ret void, !dbg !2193
}

; Function Attrs: noimplicitfloat
declare !dbg !2194 dso_local void @BtlObjLight_GetHalf(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2197 dso_local i32 @StgShadow_Collect(i32 noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2200 dso_local ptr @StgShadow_GetOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_BeginRender(ptr noundef %0) local_unnamed_addr #0 !dbg !2209 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2215
    #dbg_assign(i1 poison, !1862, !DIExpression(), !2215, ptr %2, !DIExpression(), !2216)
  %3 = alloca %struct.ObjVec8, align 8, !DIAssignID !2218
    #dbg_value(ptr %0, !2211, !DIExpression(), !2219)
    #dbg_value(ptr %0, !1435, !DIExpression(), !2220)
  %4 = tail call i32 @Port_StoryCh4RevertedObject(ptr noundef %0) #10, !dbg !2222
  %5 = icmp eq i32 %4, 0, !dbg !2223
  br i1 %5, label %6, label %120, !dbg !2224

6:                                                ; preds = %1
  %7 = tail call ptr @Battle_GetWork() #10, !dbg !2225
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !2226
  %9 = load i64, ptr %8, align 8, !dbg !2226
  %10 = and i64 %9, 8192, !dbg !2227
  %11 = icmp eq i64 %10, 0, !dbg !2228
  br i1 %11, label %12, label %120, !dbg !2229

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2230
  %14 = load i32, ptr %13, align 4, !dbg !2230
  %15 = and i32 %14, 268435456, !dbg !2231
  %16 = icmp eq i32 %15, 0, !dbg !2231
  br i1 %16, label %120, label %17, !dbg !2232

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !2233
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !2233
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8240, !dbg !2234
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2235
    #dbg_value(ptr addrspace(271) %21, !2212, !DIExpression(), !2236)
  tail call void @ObjGs_AddDefaultEnv() #10, !dbg !2237
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2238
    #dbg_value(ptr %0, !1814, !DIExpression(), !2239)
    #dbg_value(ptr %22, !1815, !DIExpression(), !2239)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4084, !dbg !2241
  %24 = load float, ptr %23, align 4, !dbg !2242
    #dbg_value(float %24, !1816, !DIExpression(), !2239)
    #dbg_value(ptr addrspace(271) poison, !1817, !DIExpression(), !2239)
  %25 = fcmp ugt float %24, 2.300000e+01, !dbg !2243
  br i1 %25, label %29, label %26, !dbg !2244

26:                                               ; preds = %17
  %27 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !2245
  store float 1.800000e+01, ptr %27, align 4, !dbg !2246
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 48, !dbg !2247
  store float 0x3FAC28F5C0000000, ptr %28, align 4, !dbg !2248
  br label %39, !dbg !2249

29:                                               ; preds = %17
  %30 = fcmp ugt float %24, 5.000000e+01, !dbg !2250
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 48, !dbg !2251
  br i1 %30, label %34, label %32, !dbg !2252

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !2253
  store float 0x4038665FE0000000, ptr %33, align 4, !dbg !2254
  store float 0x3FA5810620000000, ptr %31, align 4, !dbg !2255
  br label %39, !dbg !2256

34:                                               ; preds = %29
  %35 = fcmp ugt float %24, 7.000000e+01, !dbg !2257
  %36 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !2258
  br i1 %35, label %38, label %37, !dbg !2259

37:                                               ; preds = %34
  store float 5.000000e+01, ptr %36, align 4, !dbg !2260
  store float 0x3F95810620000000, ptr %31, align 4, !dbg !2261
  br label %39, !dbg !2262

38:                                               ; preds = %34
  store float 8.500000e+01, ptr %36, align 4, !dbg !2263
  store float 0x3F889374A0000000, ptr %31, align 4, !dbg !2264
  br label %39

39:                                               ; preds = %26, %32, %37, %38
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !2265
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !2266
    #dbg_value(ptr addrspace(271) %41, !1817, !DIExpression(), !2239)
  %42 = getelementptr inbounds nuw i8, ptr %22, i64 16, !dbg !2267
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !2268
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2269
  tail call void @Vec4_Copy(ptr noundef nonnull %42, ptr noundef %44) #10, !dbg !2270
    #dbg_assign(i1 poison, !1863, !DIExpression(), !2218, ptr %3, !DIExpression(), !2216)
    #dbg_value(ptr %0, !1860, !DIExpression(), !2216)
    #dbg_value(ptr %22, !1861, !DIExpression(), !2216)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2271
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2272
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) @__const.ObjShadow_MakeLightMtx.angles, i64 16, i1 false), !dbg !2273, !DIAssignID !2274
    #dbg_assign(i1 poison, !1863, !DIExpression(), !2274, ptr %3, !DIExpression(), !2216)
  %45 = load float, ptr %42, align 4, !dbg !2275
  %46 = getelementptr inbounds nuw i8, ptr %22, i64 32, !dbg !2276
  store float %45, ptr %46, align 4, !dbg !2277
  %47 = getelementptr inbounds nuw i8, ptr %22, i64 20, !dbg !2278
  %48 = load float, ptr %47, align 4, !dbg !2278
  %49 = fadd float %48, 1.000000e+03, !dbg !2279
  %50 = getelementptr inbounds nuw i8, ptr %22, i64 36, !dbg !2280
  store float %49, ptr %50, align 4, !dbg !2281
  %51 = getelementptr inbounds nuw i8, ptr %22, i64 24, !dbg !2282
  %52 = load float, ptr %51, align 4, !dbg !2283
  %53 = getelementptr inbounds nuw i8, ptr %22, i64 40, !dbg !2284
  store float %52, ptr %53, align 4, !dbg !2285
  %54 = getelementptr inbounds nuw i8, ptr %22, i64 44, !dbg !2286
  store float 1.000000e+00, ptr %54, align 4, !dbg !2287
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #10, !dbg !2288
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2289
  store float -1.000000e+00, ptr %55, align 4, !dbg !2290, !DIAssignID !2291
    #dbg_assign(float -1.000000e+00, !1862, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2291, ptr %55, !DIExpression(), !2216)
  call void @Vu0Cur_LoadIdentity() #10, !dbg !2292
  call void @Vu0Cur_RotateZXY(ptr noundef nonnull %3) #10, !dbg !2293
  call void @Vu0Cur_StoreMtx(ptr noundef nonnull %2) #10, !dbg !2294
  %56 = load float, ptr %46, align 4, !dbg !2295
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2296
  store float %56, ptr %57, align 4, !dbg !2297, !DIAssignID !2298
    #dbg_assign(float %56, !1862, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2298, ptr %57, !DIExpression(), !2216)
  %58 = load float, ptr %50, align 4, !dbg !2299
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !2300
  store float %58, ptr %59, align 4, !dbg !2301, !DIAssignID !2302
    #dbg_assign(float %58, !1862, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2302, ptr %59, !DIExpression(), !2216)
  %60 = load float, ptr %53, align 4, !dbg !2303
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !2304
  store float %60, ptr %61, align 4, !dbg !2305, !DIAssignID !2306
    #dbg_assign(float %60, !1862, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2306, ptr %61, !DIExpression(), !2216)
  %62 = getelementptr inbounds nuw i8, ptr %22, i64 64, !dbg !2307
  call void @Mtx_InverseRT(ptr noundef nonnull %62, ptr noundef nonnull %2) #10, !dbg !2308
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2309
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2309
  call void @ObjShadow_MakeProjMtx(ptr nonnull poison, ptr noundef nonnull %22) #11, !dbg !2310
  %63 = call ptr @Dma_BeginDirect() #10, !dbg !2311
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !2313
    #dbg_value(ptr addrspace(271) %64, !1620, !DIExpression(), !2314)
  store i64 1152921504606846988, ptr addrspace(271) %64, align 8, !dbg !2315
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 8, !dbg !2316
  store i64 14, ptr addrspace(271) %65, align 8, !dbg !2317
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 16, !dbg !2318
    #dbg_value(ptr addrspace(271) %66, !1620, !DIExpression(), !2314)
  store i64 71776119077928960, ptr addrspace(271) %66, align 8, !dbg !2319
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 24, !dbg !2320
  store i64 64, ptr addrspace(271) %67, align 8, !dbg !2321
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 32, !dbg !2322
    #dbg_value(ptr addrspace(271) %68, !1620, !DIExpression(), !2314)
  store i64 262480, ptr addrspace(271) %68, align 8, !dbg !2323
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 40, !dbg !2324
  store i64 76, ptr addrspace(271) %69, align 8, !dbg !2325
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 48, !dbg !2326
    #dbg_value(ptr addrspace(271) %70, !1620, !DIExpression(), !2314)
  store i64 5117051104, ptr addrspace(271) %70, align 8, !dbg !2327
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 56, !dbg !2328
  store i64 78, ptr addrspace(271) %71, align 8, !dbg !2329
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 64, !dbg !2330
    #dbg_value(ptr addrspace(271) %72, !1620, !DIExpression(), !2314)
  store i64 131941395363840, ptr addrspace(271) %72, align 8, !dbg !2331
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 72, !dbg !2332
  store i64 24, ptr addrspace(271) %73, align 8, !dbg !2333
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 80, !dbg !2334
    #dbg_value(ptr addrspace(271) %74, !1620, !DIExpression(), !2314)
  store i64 5, ptr addrspace(271) %74, align 8, !dbg !2335
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 88, !dbg !2336
  store i64 8, ptr addrspace(271) %75, align 8, !dbg !2337
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 96, !dbg !2338
    #dbg_value(ptr addrspace(271) %76, !1620, !DIExpression(), !2314)
  store i64 1, ptr addrspace(271) %76, align 8, !dbg !2339
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 104, !dbg !2340
  store i64 70, ptr addrspace(271) %77, align 8, !dbg !2341
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 112, !dbg !2342
    #dbg_value(ptr addrspace(271) %78, !1620, !DIExpression(), !2314)
  store i64 0, ptr addrspace(271) %78, align 8, !dbg !2343
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 120, !dbg !2344
  store i64 74, ptr addrspace(271) %79, align 8, !dbg !2345
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 128, !dbg !2346
    #dbg_value(ptr addrspace(271) %80, !1620, !DIExpression(), !2314)
  store i64 96, ptr addrspace(271) %80, align 8, !dbg !2347
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 136, !dbg !2348
  store i64 20, ptr addrspace(271) %81, align 8, !dbg !2349
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 144, !dbg !2350
    #dbg_value(ptr addrspace(271) %82, !1620, !DIExpression(), !2314)
  store i64 196608, ptr addrspace(271) %82, align 8, !dbg !2351
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 152, !dbg !2352
  store i64 71, ptr addrspace(271) %83, align 8, !dbg !2353
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 160, !dbg !2354
    #dbg_value(ptr addrspace(271) %84, !1620, !DIExpression(), !2314)
  store i64 549755813988, ptr addrspace(271) %84, align 8, !dbg !2355
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 168, !dbg !2356
  store i64 66, ptr addrspace(271) %85, align 8, !dbg !2357
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 176, !dbg !2358
    #dbg_value(ptr addrspace(271) %86, !1620, !DIExpression(), !2314)
  store i64 6, ptr addrspace(271) %86, align 8, !dbg !2359
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 184, !dbg !2360
  store i64 0, ptr addrspace(271) %87, align 8, !dbg !2361
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 192, !dbg !2362
    #dbg_value(ptr addrspace(271) %88, !1620, !DIExpression(), !2314)
  store i64 4575657221408423936, ptr addrspace(271) %88, align 8, !dbg !2363
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 200, !dbg !2364
  store i64 1, ptr addrspace(271) %89, align 8, !dbg !2365
    #dbg_value(ptr addrspace(271) %64, !1620, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !2314)
    #dbg_value(ptr addrspace(271) %64, !1622, !DIExpression(DW_OP_plus_uconst, 208, DW_OP_stack_value), !2314)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 224, !dbg !2366
    #dbg_value(i64 0, !1624, !DIExpression(), !2314)
    #dbg_value(i32 0, !1623, !DIExpression(), !2314)
    #dbg_value(ptr addrspace(271) %90, !1620, !DIExpression(), !2314)
  store i64 2013296640, ptr addrspace(271) %90, align 8, !dbg !2367
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 232, !dbg !2368
  store i64 2281732608, ptr addrspace(271) %91, align 8, !dbg !2369
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 240, !dbg !2370
    #dbg_value(ptr addrspace(271) %92, !1620, !DIExpression(), !2314)
    #dbg_value(i64 32, !1624, !DIExpression(), !2314)
    #dbg_value(i32 1, !1623, !DIExpression(), !2314)
  store i64 2013297152, ptr addrspace(271) %92, align 8, !dbg !2371
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 248, !dbg !2368
  store i64 2281733120, ptr addrspace(271) %93, align 8, !dbg !2372
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 256, !dbg !2373
    #dbg_value(ptr addrspace(271) %94, !1620, !DIExpression(), !2314)
    #dbg_value(i64 64, !1624, !DIExpression(), !2314)
    #dbg_value(i32 2, !1623, !DIExpression(), !2314)
  store i64 2013297664, ptr addrspace(271) %94, align 8, !dbg !2374
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 264, !dbg !2368
  store i64 2281733632, ptr addrspace(271) %95, align 8, !dbg !2375
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 272, !dbg !2376
    #dbg_value(ptr addrspace(271) %96, !1620, !DIExpression(), !2314)
    #dbg_value(i64 96, !1624, !DIExpression(), !2314)
    #dbg_value(i32 3, !1623, !DIExpression(), !2314)
  store i64 2013298176, ptr addrspace(271) %96, align 8, !dbg !2377
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 280, !dbg !2368
  store i64 2281734144, ptr addrspace(271) %97, align 8, !dbg !2378
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 288, !dbg !2379
    #dbg_value(ptr addrspace(271) %98, !1620, !DIExpression(), !2314)
    #dbg_value(i64 128, !1624, !DIExpression(), !2314)
    #dbg_value(i32 4, !1623, !DIExpression(), !2314)
  store i64 2013298688, ptr addrspace(271) %98, align 8, !dbg !2380
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 296, !dbg !2368
  store i64 2281734656, ptr addrspace(271) %99, align 8, !dbg !2381
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 304, !dbg !2382
    #dbg_value(ptr addrspace(271) %100, !1620, !DIExpression(), !2314)
    #dbg_value(i64 160, !1624, !DIExpression(), !2314)
    #dbg_value(i32 5, !1623, !DIExpression(), !2314)
  store i64 2013299200, ptr addrspace(271) %100, align 8, !dbg !2383
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 312, !dbg !2368
  store i64 2281735168, ptr addrspace(271) %101, align 8, !dbg !2384
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 320, !dbg !2385
    #dbg_value(ptr addrspace(271) %102, !1620, !DIExpression(), !2314)
    #dbg_value(i64 192, !1624, !DIExpression(), !2314)
    #dbg_value(i32 6, !1623, !DIExpression(), !2314)
  store i64 2013299712, ptr addrspace(271) %102, align 8, !dbg !2386
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 328, !dbg !2368
  store i64 2281735680, ptr addrspace(271) %103, align 8, !dbg !2387
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 336, !dbg !2388
    #dbg_value(ptr addrspace(271) %104, !1620, !DIExpression(), !2314)
    #dbg_value(i64 224, !1624, !DIExpression(), !2314)
    #dbg_value(i32 7, !1623, !DIExpression(), !2314)
  store i64 2013300224, ptr addrspace(271) %104, align 8, !dbg !2389
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 344, !dbg !2368
  store i64 2281736192, ptr addrspace(271) %105, align 8, !dbg !2390
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 352, !dbg !2391
    #dbg_value(ptr addrspace(271) %106, !1620, !DIExpression(), !2314)
    #dbg_value(i64 256, !1624, !DIExpression(), !2314)
    #dbg_value(i32 8, !1623, !DIExpression(), !2314)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 208, !dbg !2392
    #dbg_value(ptr addrspace(271) %107, !1620, !DIExpression(), !2314)
    #dbg_value(ptr addrspace(271) %107, !1622, !DIExpression(), !2314)
  store i64 2594073385365405704, ptr addrspace(271) %107, align 8, !dbg !2393
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 216, !dbg !2394
  store i64 85, ptr addrspace(271) %108, align 8, !dbg !2395
  store i64 1152921504606879748, ptr addrspace(271) %106, align 8, !dbg !2396
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 360, !dbg !2397
  store i64 14, ptr addrspace(271) %109, align 8, !dbg !2398
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 368, !dbg !2399
    #dbg_value(ptr addrspace(271) %110, !1620, !DIExpression(), !2314)
  store i64 71494648396120065, ptr addrspace(271) %110, align 8, !dbg !2400
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 376, !dbg !2401
  store i64 64, ptr addrspace(271) %111, align 8, !dbg !2402
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 384, !dbg !2403
    #dbg_value(ptr addrspace(271) %112, !1620, !DIExpression(), !2314)
  store i64 4575657223564329088, ptr addrspace(271) %112, align 8, !dbg !2404
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 392, !dbg !2405
  store i64 1, ptr addrspace(271) %113, align 8, !dbg !2406
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 400, !dbg !2407
    #dbg_value(ptr addrspace(271) %114, !1620, !DIExpression(), !2314)
  store i64 0, ptr addrspace(271) %114, align 8, !dbg !2408
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 408, !dbg !2409
  store i64 26, ptr addrspace(271) %115, align 8, !dbg !2410
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 416, !dbg !2411
    #dbg_value(ptr addrspace(271) %116, !1620, !DIExpression(), !2314)
  store i64 72, ptr addrspace(271) %116, align 8, !dbg !2412
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 424, !dbg !2413
  store i64 27, ptr addrspace(271) %117, align 8, !dbg !2414
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 432, !dbg !2415
    #dbg_value(ptr addrspace(271) %118, !1620, !DIExpression(), !2314)
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !2416
  call void @Dma_EndDirect(ptr noundef %119) #10, !dbg !2417
  call void @ObjShadow_LoadProg(ptr noundef nonnull %0, ptr noundef nonnull %22) #11, !dbg !2418
  br label %120, !dbg !2419

120:                                              ; preds = %1, %6, %39, %12
  ret void, !dbg !2420
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_Draw(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2421 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2442
    #dbg_assign(i1 poison, !2437, !DIExpression(), !2442, ptr %3, !DIExpression(), !2443)
    #dbg_value(ptr %0, !2435, !DIExpression(), !2443)
    #dbg_value(ptr %1, !2436, !DIExpression(), !2443)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2444
    #dbg_value(ptr %0, !1435, !DIExpression(), !2445)
  %4 = tail call i32 @Port_StoryCh4RevertedObject(ptr noundef %0) #10, !dbg !2447
  %5 = icmp eq i32 %4, 0, !dbg !2448
  br i1 %5, label %6, label %59, !dbg !2449

6:                                                ; preds = %2
  %7 = tail call ptr @Battle_GetWork() #10, !dbg !2450
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !2451
  %9 = load i64, ptr %8, align 8, !dbg !2451
  %10 = and i64 %9, 8192, !dbg !2452
  %11 = icmp eq i64 %10, 0, !dbg !2453
  br i1 %11, label %12, label %59, !dbg !2454

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2455
  %14 = load i32, ptr %13, align 4, !dbg !2455
  %15 = and i32 %14, 268435456, !dbg !2456
  %16 = icmp eq i32 %15, 0, !dbg !2456
  br i1 %16, label %59, label %17, !dbg !2457

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !2458
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !2459
    #dbg_value(ptr addrspace(271) %19, !2438, !DIExpression(), !2460)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8240, !dbg !2461
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2462
    #dbg_value(ptr addrspace(271) %21, !2441, !DIExpression(), !2460)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8208, !dbg !2463
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2463
  %24 = icmp eq i32 %23, 0, !dbg !2465
  br i1 %24, label %59, label %25, !dbg !2466

25:                                               ; preds = %17
  %26 = icmp ugt i32 %23, 143, !dbg !2467
  br i1 %26, label %27, label %28, !dbg !2470

27:                                               ; preds = %25
  store i32 143, ptr addrspace(271) %22, align 4, !dbg !2471
  br label %28, !dbg !2473

28:                                               ; preds = %27, %25
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 512, !dbg !2474
  %30 = load i32, ptr %29, align 4, !dbg !2474
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 516, !dbg !2475
  %32 = load i32, ptr %31, align 4, !dbg !2475
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 520, !dbg !2476
  %34 = load i32, ptr %33, align 4, !dbg !2476
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 524, !dbg !2477
  %36 = load i32, ptr %35, align 4, !dbg !2477
  tail call void @Dma_AddScissor(i32 noundef %30, i32 noundef %32, i32 noundef %34, i32 noundef %36) #10, !dbg !2478
  tail call void @ObjGs_AddDefaultEnv() #10, !dbg !2479
  call void @BtlObjLight_GetColor(ptr noundef nonnull %3) #10, !dbg !2480
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8216, !dbg !2481
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !2481
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2482
  %40 = load float, ptr %39, align 4, !dbg !2483
  %41 = fmul float %38, %40, !dbg !2484
  store float %41, ptr %39, align 4, !dbg !2485, !DIAssignID !2486
    #dbg_assign(float %41, !2437, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2486, ptr %39, !DIExpression(), !2443)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !2487
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2487
  %44 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %21, i32 %43, !dbg !2488
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !2488
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2488
  %47 = load i32, ptr addrspace(271) %22, align 4, !dbg !2489
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !2490
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2491
  %50 = call i32 @ObjShadow_BuildPacket(ptr noundef %46, i32 noundef %47, ptr noundef %49, ptr noundef nonnull %3) #11, !dbg !2492
  call void @Dma_AddTexFlush() #10, !dbg !2493
  call void @ObjGs_AddShadowTexEnv(i32 noundef 10752, i32 noundef 4) #10, !dbg !2494
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !2495
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2496
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !2497
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !2498
  call void @Vu1Pkt_LoadProg6(ptr noundef %1, ptr noundef %52, ptr noundef %54) #10, !dbg !2499
  %55 = load i32, ptr addrspace(271) %42, align 4, !dbg !2500
  %56 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %21, i32 %55, !dbg !2501
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !2501
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2501
  call void @Vu1Pkt_CallProg6(ptr noundef %58) #10, !dbg !2502
  call void @Dma_AddTexFlush() #10, !dbg !2503
  br label %59, !dbg !2504

59:                                               ; preds = %2, %6, %17, %28, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2505
  ret void, !dbg !2506
}

; Function Attrs: noimplicitfloat
declare !dbg !2507 dso_local void @BtlObjLight_GetColor(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2508 dso_local void @Dma_AddTexFlush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2509 dso_local void @ObjGs_AddShadowTexEnv(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2512 dso_local void @Vu1Pkt_LoadProg6(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2515 dso_local void @Vu1Pkt_CallProg6(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_BeginFlat(ptr noundef %0) local_unnamed_addr #0 !dbg !2518 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2525
    #dbg_assign(i1 poison, !2521, !DIExpression(), !2525, ptr %2, !DIExpression(), !2526)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2527
    #dbg_assign(i1 poison, !2522, !DIExpression(), !2527, ptr %3, !DIExpression(), !2526)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2528
    #dbg_assign(i1 poison, !2523, !DIExpression(), !2528, ptr %4, !DIExpression(), !2526)
    #dbg_value(ptr %0, !2520, !DIExpression(), !2526)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2529
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2530
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2531
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #10, !dbg !2532
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2533
  store float -1.000000e+00, ptr %6, align 4, !dbg !2534, !DIAssignID !2535
    #dbg_assign(float -1.000000e+00, !2523, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2535, ptr %6, !DIExpression(), !2526)
    #dbg_value(ptr %0, !1611, !DIExpression(), !2536)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2539
  %8 = load i32, ptr %7, align 4, !dbg !2539
  %9 = and i32 %8, 536870912, !dbg !2540
  %10 = icmp eq i32 %9, 0, !dbg !2540
  br i1 %10, label %23, label %11, !dbg !2541

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !2542
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !2542
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !2544
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2545
  call void @BtlObjLight_GetColor(ptr noundef %15) #10, !dbg !2546
  %16 = call ptr @Vu1Pkt_LoadProg2(i32 noundef 0) #10, !dbg !2547
  call void @BtlObjLight_GetHalf(ptr noundef nonnull %3) #10, !dbg !2548
  call void @ObjShadow_MakePlaneMtx(ptr noundef nonnull %2, ptr noundef nonnull %4, ptr noundef nonnull %3, float noundef 0xBF847AE140000000) #11, !dbg !2549
  %17 = call ptr @Vu1Pkt_LoadProg2(i32 noundef 0) #10, !dbg !2550
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2551
    #dbg_value(ptr addrspace(271) %18, !2524, !DIExpression(), !2526)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 192, !dbg !2552
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2553
  call void @Vu0Screen_StoreMtx(ptr noundef %20) #10, !dbg !2554
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 256, !dbg !2555
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2556
  call void @Vu0Clip_StoreMtx(ptr noundef %22) #10, !dbg !2557
  call void @Mtx_Mul(ptr noundef %20, ptr noundef %20, ptr noundef nonnull %2) #10, !dbg !2558
  call void @Mtx_Mul(ptr noundef %22, ptr noundef %22, ptr noundef nonnull %2) #10, !dbg !2559
  call void @ObjDraw_DrawPartsFlat(ptr noundef nonnull %0) #10, !dbg !2560
  br label %23, !dbg !2561

23:                                               ; preds = %11, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2562
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2562
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2562
  ret void, !dbg !2563
}

; Function Attrs: noimplicitfloat
declare !dbg !2564 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2565 dso_local void @Vu0Clip_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_InitPool() local_unnamed_addr #0 !dbg !2566 {
  %1 = tail call ptr @BtlObjPool3_Get() #10, !dbg !2582
    #dbg_value(ptr addrspace(271) %20, !2568, !DIExpression(), !2583)
  %2 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 41296) #10, !dbg !2584
    #dbg_value(i32 144, !882, !DIExpression(), !2585)
    #dbg_value(i32 0, !883, !DIExpression(), !2585)
    #dbg_value(i32 8, !884, !DIExpression(), !2585)
  br label %3, !dbg !2587

3:                                                ; preds = %17, %0
  %4 = phi i32 [ 8, %0 ], [ %18, %17 ], !dbg !2585
  %5 = phi i32 [ 0, %0 ], [ %12, %17 ], !dbg !2585
    #dbg_value(i32 %5, !883, !DIExpression(), !2585)
    #dbg_value(i32 %4, !884, !DIExpression(), !2585)
  %6 = add nsw i32 %4, 14, !dbg !2588
    #dbg_value(i32 %6, !884, !DIExpression(), !2585)
    #dbg_value(i32 0, !885, !DIExpression(), !2585)
  br label %7, !dbg !2589

7:                                                ; preds = %7, %3
  %8 = phi i32 [ %6, %3 ], [ %11, %7 ], !dbg !2590
  %9 = phi i32 [ 0, %3 ], [ %13, %7 ], !dbg !2590
  %10 = phi i32 [ %5, %3 ], [ %12, %7 ], !dbg !2585
    #dbg_value(i32 %10, !883, !DIExpression(), !2585)
    #dbg_value(i32 %9, !885, !DIExpression(), !2585)
    #dbg_value(i32 %8, !884, !DIExpression(), !2585)
  %11 = add nsw i32 %8, 48, !dbg !2591
    #dbg_value(i32 %11, !884, !DIExpression(), !2585)
  %12 = add nsw i32 %10, 1, !dbg !2592
    #dbg_value(i32 %12, !883, !DIExpression(), !2585)
  %13 = add nuw nsw i32 %9, 1, !dbg !2593
    #dbg_value(i32 %13, !885, !DIExpression(), !2585)
  %14 = icmp slt i32 %10, 143, !dbg !2594
  %15 = icmp samesign ult i32 %9, 17, !dbg !2595
  %16 = select i1 %14, i1 %15, i1 false, !dbg !2595
  br i1 %16, label %7, label %17, !dbg !2596, !llvm.loop !2597

17:                                               ; preds = %7
  %18 = add nsw i32 %8, 49, !dbg !2599
    #dbg_value(i32 %18, !884, !DIExpression(), !2585)
  br i1 %14, label %3, label %19, !dbg !2600, !llvm.loop !2601

19:                                               ; preds = %17
  %20 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2603
  %21 = srem i32 %18, 4, !dbg !2604
    #dbg_value(i32 %21, !886, !DIExpression(), !2585)
  %22 = icmp eq i32 %21, 0, !dbg !2605
  br i1 %22, label %30, label %23, !dbg !2606

23:                                               ; preds = %19
    #dbg_value(i32 poison, !887, !DIExpression(), !2585)
    #dbg_value(i32 poison, !884, !DIExpression(), !2585)
  %24 = sub i32 143, %5, !dbg !2607
  %25 = tail call i32 @llvm.umin.i32(i32 %24, i32 17), !dbg !2607
  %26 = mul nuw nsw i32 %25, 48, !dbg !2607
  %27 = add i32 %4, 67, !dbg !2607
  %28 = add i32 %27, %26, !dbg !2607
  %29 = sub i32 %28, %21, !dbg !2607
  br label %30, !dbg !2608

30:                                               ; preds = %19, %23
  %31 = phi i32 [ %18, %19 ], [ %29, %23 ], !dbg !2609
    #dbg_value(i32 %31, !884, !DIExpression(), !2585)
  %32 = shl i32 %31, 2, !dbg !2610
  %33 = add i32 %32, 16, !dbg !2610
    #dbg_value(i32 %33, !2577, !DIExpression(), !2583)
    #dbg_value(i32 0, !2578, !DIExpression(), !2583)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 41280
  %35 = addrspacecast ptr addrspace(271) %34 to ptr
  br label %36, !dbg !2611

36:                                               ; preds = %30, %36
  %37 = phi i32 [ 0, %30 ], [ %56, %36 ]
    #dbg_value(i32 %37, !2578, !DIExpression(), !2583)
  %38 = tail call ptr @Heap_Alloc(i32 noundef 192, i32 noundef 32, i32 noundef 0, i32 noundef 2) #10, !dbg !2612
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !2613
  %40 = getelementptr inbounds nuw %struct.ObjShadow, ptr addrspace(271) %20, i32 %37, !dbg !2614
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8240, !dbg !2615
  store ptr addrspace(271) %39, ptr addrspace(271) %41, align 4, !dbg !2616
  %42 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 192) #10, !dbg !2617
  %43 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !2618
    #dbg_value(ptr addrspace(271) %43, !2579, !DIExpression(), !2619)
  %44 = tail call ptr @Heap_Alloc(i32 noundef %33, i32 noundef 64, i32 noundef 0, i32 noundef 2) #10, !dbg !2620
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !2621
  store ptr addrspace(271) %45, ptr addrspace(271) %43, align 4, !dbg !2622
  %46 = tail call ptr @Heap_Alloc(i32 noundef %33, i32 noundef 64, i32 noundef 0, i32 noundef 2) #10, !dbg !2623
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !2624
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !2625
  store ptr addrspace(271) %47, ptr addrspace(271) %48, align 4, !dbg !2626
  %49 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2627
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !2627
  %51 = tail call ptr @memset(ptr noundef %50, i32 noundef 0, i32 noundef %33) #10, !dbg !2628
  %52 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !2629
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2629
  %54 = tail call ptr @memset(ptr noundef %53, i32 noundef 0, i32 noundef %33) #10, !dbg !2630
  %55 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2631
  tail call void @SList_PushFront(ptr noundef %35, ptr noundef %55) #10, !dbg !2632
  %56 = add nuw nsw i32 %37, 1, !dbg !2633
    #dbg_value(i32 %56, !2578, !DIExpression(), !2583)
  %57 = icmp eq i32 %56, 5, !dbg !2634
  br i1 %57, label %58, label %36, !dbg !2635, !llvm.loop !2636

58:                                               ; preds = %36
  ret void, !dbg !2639
}

; Function Attrs: noimplicitfloat
declare !dbg !2640 dso_local ptr @BtlObjPool3_Get() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2644 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2648 dso_local void @SList_PushFront(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjShadow_TermPool() local_unnamed_addr #0 !dbg !2649 {
  %1 = tail call ptr @BtlObjPool3_Get() #10, !dbg !2656
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2657
    #dbg_value(ptr addrspace(271) %2, !2651, !DIExpression(), !2658)
    #dbg_value(i32 0, !2652, !DIExpression(), !2658)
    #dbg_value(i32 0, !2652, !DIExpression(), !2658)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8240, !dbg !2659
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2660
    #dbg_value(ptr addrspace(271) %4, !2653, !DIExpression(), !2661)
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2662
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2662
  tail call void @Heap_Free(ptr noundef %6) #10, !dbg !2663
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2664
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2664
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2664
  tail call void @Heap_Free(ptr noundef %9) #10, !dbg !2665
  %10 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !2666
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2667
  tail call void @Heap_Free(ptr noundef %11) #10, !dbg !2668
    #dbg_value(i32 1, !2652, !DIExpression(), !2658)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16496, !dbg !2659
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2669
    #dbg_value(ptr addrspace(271) %13, !2653, !DIExpression(), !2661)
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2662
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2662
  tail call void @Heap_Free(ptr noundef %15) #10, !dbg !2663
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2664
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !2664
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2664
  tail call void @Heap_Free(ptr noundef %18) #10, !dbg !2665
  %19 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2666
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2667
  tail call void @Heap_Free(ptr noundef %20) #10, !dbg !2668
    #dbg_value(i32 2, !2652, !DIExpression(), !2658)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24752, !dbg !2659
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2670
    #dbg_value(ptr addrspace(271) %22, !2653, !DIExpression(), !2661)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2662
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2662
  tail call void @Heap_Free(ptr noundef %24) #10, !dbg !2663
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !2664
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !2664
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2664
  tail call void @Heap_Free(ptr noundef %27) #10, !dbg !2665
  %28 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2666
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2667
  tail call void @Heap_Free(ptr noundef %29) #10, !dbg !2668
    #dbg_value(i32 3, !2652, !DIExpression(), !2658)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 33008, !dbg !2659
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2671
    #dbg_value(ptr addrspace(271) %31, !2653, !DIExpression(), !2661)
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !2662
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !2662
  tail call void @Heap_Free(ptr noundef %33) #10, !dbg !2663
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !2664
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2664
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2664
  tail call void @Heap_Free(ptr noundef %36) #10, !dbg !2665
  %37 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2666
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2667
  tail call void @Heap_Free(ptr noundef %38) #10, !dbg !2668
    #dbg_value(i32 4, !2652, !DIExpression(), !2658)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 41264, !dbg !2659
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2672
    #dbg_value(ptr addrspace(271) %40, !2653, !DIExpression(), !2661)
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !2662
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2662
  tail call void @Heap_Free(ptr noundef %42) #10, !dbg !2663
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !2664
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !2664
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2664
  tail call void @Heap_Free(ptr noundef %45) #10, !dbg !2665
  %46 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2666
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2667
  tail call void @Heap_Free(ptr noundef %47) #10, !dbg !2668
    #dbg_value(i32 5, !2652, !DIExpression(), !2658)
  ret void, !dbg !2673
}

; Function Attrs: noimplicitfloat
declare !dbg !2674 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!281, !282, !283, !284, !285, !286, !287}
!llvm.ident = !{!288}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPortModelNodes", scope: !2, file: !271, line: 200, type: !272, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !270, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/sys/gfxm_e_b.c", directory: "/src")
!4 = !{!5, !8, !11, !33, !206, !266, !130, !116, !267, !269, !44}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !10)
!10 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlMesh", file: !13, line: 60, baseType: !14)
!13 = !DIFile(filename: "include/sys/gfxm_e.h", directory: "/src")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlMesh", file: !13, line: 52, size: 800, elements: !15)
!15 = !{!16, !19, !22, !23, !24, !25, !29}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 53, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !18)
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !14, file: !13, line: 54, baseType: !20, size: 16, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !21)
!21 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !14, file: !13, line: 55, baseType: !20, size: 16, offset: 48)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !14, file: !13, line: 56, baseType: !20, size: 16, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !14, file: !13, line: 57, baseType: !20, size: 16, offset: 80)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !14, file: !13, line: 58, baseType: !26, size: 672, offset: 96)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 672, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 84)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !14, file: !13, line: 59, baseType: !30, size: 32, offset: 768)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 32, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 1)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlObj", file: !13, line: 127, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlObj", file: !13, line: 106, size: 45952, elements: !36)
!36 = !{!37, !38, !39, !43, !45, !131, !135, !156, !157, !161, !171, !179, !183, !216, !217, !221, !265}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !35, file: !13, line: 107, baseType: !17, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !35, file: !13, line: 108, baseType: !17, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !35, file: !13, line: 109, baseType: !40, size: 96, offset: 64)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 12)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !35, file: !13, line: 110, baseType: !44, size: 32, offset: 160)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "mdl", scope: !35, file: !13, line: 111, baseType: !46, size: 800, offset: 192)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdl", file: !13, line: 72, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdl", file: !13, line: 63, size: 800, elements: !48)
!48 = !{!49, !87, !120, !124, !125, !126, !127, !128}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !47, file: !13, line: 64, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlFile", file: !13, line: 49, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlFile", file: !13, line: 30, size: 896, elements: !53)
!53 = !{!54, !55, !56, !57, !61, !62, !66, !70, !71, !72, !76, !77, !81, !82, !83, !84, !85, !86}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !52, file: !13, line: 31, baseType: !40, size: 96)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !52, file: !13, line: 32, baseType: !5, size: 31, offset: 96, flags: DIFlagBitField, extraData: i64 96)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "bound", scope: !52, file: !13, line: 33, baseType: !5, size: 1, offset: 127, flags: DIFlagBitField, extraData: i64 96)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !52, file: !13, line: 34, baseType: !58, size: 192, offset: 128)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 24)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "alphaRow", scope: !52, file: !13, line: 35, baseType: !17, size: 32, offset: 320)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !52, file: !13, line: 36, baseType: !63, size: 128, offset: 352)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 16)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !52, file: !13, line: 37, baseType: !67, size: 144, offset: 480)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 144, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 18)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "texFirst", scope: !52, file: !13, line: 38, baseType: !9, size: 8, offset: 624)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !52, file: !13, line: 39, baseType: !9, size: 8, offset: 632)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !52, file: !13, line: 40, baseType: !73, size: 32, offset: 640)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 32, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 4)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "texNoAlpha", scope: !52, file: !13, line: 41, baseType: !9, size: 8, offset: 672)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk55", scope: !52, file: !13, line: 42, baseType: !78, size: 24, offset: 680)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 24, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 3)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !52, file: !13, line: 43, baseType: !17, size: 32, offset: 704)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !52, file: !13, line: 44, baseType: !17, size: 32, offset: 736)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "cbp2", scope: !52, file: !13, line: 45, baseType: !17, size: 32, offset: 768)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "tbp2", scope: !52, file: !13, line: 46, baseType: !17, size: 32, offset: 800)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !52, file: !13, line: 47, baseType: !17, size: 32, offset: 832)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "meshOfs", scope: !52, file: !13, line: 48, baseType: !17, size: 32, offset: 864)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "texFile", scope: !47, file: !13, line: 65, baseType: !88, size: 32, offset: 32)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexFile", file: !90, line: 52, baseType: !91)
!90 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/src")
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexFile", file: !90, line: 47, size: 160, elements: !92)
!92 = !{!93, !94, !95, !99}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !91, file: !90, line: 48, baseType: !5, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "entOfs", scope: !91, file: !90, line: 49, baseType: !5, size: 32, offset: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !91, file: !90, line: 50, baseType: !96, size: 64, offset: 64)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 8)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !91, file: !90, line: 51, baseType: !100, size: 32, offset: 128)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !90, line: 44, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !90, line: 29, size: 512, elements: !103)
!103 = !{!104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !118, !119}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !102, file: !90, line: 30, baseType: !5, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !102, file: !90, line: 31, baseType: !5, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !102, file: !90, line: 32, baseType: !17, size: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !102, file: !90, line: 33, baseType: !17, size: 32, offset: 96)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !102, file: !90, line: 34, baseType: !17, size: 32, offset: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !102, file: !90, line: 35, baseType: !17, size: 32, offset: 160)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !102, file: !90, line: 36, baseType: !5, size: 32, offset: 192)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !102, file: !90, line: 37, baseType: !5, size: 32, offset: 224)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !102, file: !90, line: 38, baseType: !17, size: 32, offset: 256)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !102, file: !90, line: 39, baseType: !17, size: 32, offset: 288)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !102, file: !90, line: 40, baseType: !96, size: 64, offset: 320)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !102, file: !90, line: 41, baseType: !116, size: 64, offset: 384)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !117)
!117 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !102, file: !90, line: 42, baseType: !44, size: 32, offset: 448)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !102, file: !90, line: 43, baseType: !44, size: 32, offset: 480)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !47, file: !13, line: 66, baseType: !121, size: 256, offset: 64)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 256, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !47, file: !13, line: 67, baseType: !50, size: 32, offset: 320)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "meshes", scope: !47, file: !13, line: 68, baseType: !11, size: 32, offset: 352)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !47, file: !13, line: 69, baseType: !88, size: 32, offset: 384)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !47, file: !13, line: 70, baseType: !63, size: 128, offset: 416)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !47, file: !13, line: 71, baseType: !129, size: 256, offset: 544)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 256, elements: !97)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !35, file: !13, line: 112, baseType: !132, size: 18080, offset: 992)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 18080, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 2260)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "xf", scope: !35, file: !13, line: 113, baseType: !136, size: 1920, offset: 19072)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowXf", file: !13, line: 95, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowXf", file: !13, line: 89, size: 1920, elements: !138)
!138 = !{!139, !140, !150, !154, !155}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !137, file: !13, line: 90, baseType: !121, size: 256)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !137, file: !13, line: 91, baseType: !141, size: 128, offset: 256)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !142, line: 13, baseType: !143)
!142 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !142, line: 8, size: 128, elements: !144)
!144 = !{!145, !147, !148, !149}
!145 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !143, file: !142, line: 9, baseType: !146, size: 32)
!146 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !143, file: !142, line: 10, baseType: !146, size: 32, offset: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !143, file: !142, line: 11, baseType: !146, size: 32, offset: 64)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !143, file: !142, line: 12, baseType: !146, size: 32, offset: 96)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !137, file: !13, line: 92, baseType: !151, size: 1312, offset: 384)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 1312, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 164)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "zone", scope: !137, file: !13, line: 93, baseType: !17, size: 32, offset: 1696)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !137, file: !13, line: 94, baseType: !58, size: 192, offset: 1728)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !35, file: !13, line: 114, baseType: !5, size: 32, offset: 20992)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !35, file: !13, line: 115, baseType: !158, size: 1376, offset: 21024)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 1376, elements: !159)
!159 = !{!160}
!160 = !DISubrange(count: 172)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !35, file: !13, line: 116, baseType: !162, size: 32, offset: 22400)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowView", file: !13, line: 101, baseType: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowView", file: !13, line: 98, size: 512, elements: !165)
!165 = !{!166, !170}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !164, file: !13, line: 99, baseType: !167, size: 384)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 384, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 48)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !164, file: !13, line: 100, baseType: !141, size: 128, offset: 384)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !35, file: !13, line: 117, baseType: !172, size: 192, offset: 22432)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColBoxE", file: !13, line: 86, baseType: !173)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColBoxE", file: !13, line: 83, size: 192, elements: !174)
!174 = !{!175, !178}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !173, file: !13, line: 84, baseType: !176, size: 96)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !177, size: 96, elements: !79)
!177 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !146)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !173, file: !13, line: 85, baseType: !176, size: 96, offset: 96)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0C", scope: !35, file: !13, line: 118, baseType: !180, size: 4768, offset: 22624)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 4768, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 596)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !35, file: !13, line: 122, baseType: !184, size: 5280, offset: 27392)
!184 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !35, file: !13, line: 119, size: 5280, elements: !185)
!185 = !{!186, !204}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !184, file: !13, line: 120, baseType: !187, size: 96)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "SList", file: !188, line: 32, baseType: !189)
!188 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SList", file: !188, line: 28, size: 96, elements: !190)
!190 = !{!191, !198, !199}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !189, file: !188, line: 29, baseType: !192, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "SListNode", file: !188, line: 25, baseType: !194)
!194 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SListNode", file: !188, line: 23, size: 32, elements: !195)
!195 = !{!196}
!196 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !194, file: !188, line: 24, baseType: !197, size: 32)
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !194, size: 32)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !189, file: !188, line: 30, baseType: !192, size: 32, offset: 32)
!199 = !DIDerivedType(tag: DW_TAG_member, scope: !189, file: !188, line: 31, baseType: !200, size: 32, offset: 64)
!200 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !189, file: !188, line: 31, size: 32, elements: !201)
!201 = !{!202, !203}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !200, file: !188, line: 31, baseType: !17, size: 32)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !200, file: !188, line: 31, baseType: !192, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !184, file: !13, line: 121, baseType: !205, size: 5184, offset: 96)
!205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !206, size: 5184, elements: !214)
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !207, size: 32)
!207 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlPart", file: !13, line: 80, baseType: !208)
!208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlPart", file: !13, line: 75, size: 128, elements: !209)
!209 = !{!210, !211, !212, !213}
!210 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !208, file: !13, line: 76, baseType: !193, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !208, file: !13, line: 77, baseType: !17, size: 32, offset: 32)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !208, file: !13, line: 78, baseType: !17, size: 32, offset: 64)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !208, file: !13, line: 79, baseType: !9, size: 8, offset: 96)
!214 = !{!215}
!215 = !DISubrange(count: 162)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !35, file: !13, line: 123, baseType: !177, size: 32, offset: 32672)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !35, file: !13, line: 124, baseType: !218, size: 13184, offset: 32704)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 13184, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 1648)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "shadow", scope: !35, file: !13, line: 125, baseType: !222, size: 32, offset: 45888)
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadow", file: !13, line: 152, size: 66048, elements: !224)
!224 = !{!225, !226, !227, !237, !238, !239, !240, !241, !242, !264}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !223, file: !13, line: 153, baseType: !193, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !223, file: !13, line: 154, baseType: !40, size: 96, offset: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "tris", scope: !223, file: !13, line: 155, baseType: !228, size: 65536, offset: 128)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !229, size: 65536, elements: !235)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowTri", file: !13, line: 145, baseType: !230)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowTri", file: !13, line: 142, size: 512, elements: !231)
!231 = !{!232, !234}
!232 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !230, file: !13, line: 143, baseType: !233, size: 384)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !141, size: 384, elements: !79)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !230, file: !13, line: 144, baseType: !141, size: 128, offset: 384)
!235 = !{!236}
!236 = !DISubrange(count: 128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !223, file: !13, line: 156, baseType: !5, size: 32, offset: 65664)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk2014", scope: !223, file: !13, line: 157, baseType: !17, size: 32, offset: 65696)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !223, file: !13, line: 158, baseType: !177, size: 32, offset: 65728)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "unk201C", scope: !223, file: !13, line: 159, baseType: !17, size: 32, offset: 65760)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !223, file: !13, line: 160, baseType: !141, size: 128, offset: 65792)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !223, file: !13, line: 161, baseType: !243, size: 32, offset: 65920)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowWork", file: !13, line: 139, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowWork", file: !13, line: 130, size: 1536, elements: !246)
!246 = !{!247, !251, !252, !253, !254, !255, !256, !263}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "pkt", scope: !245, file: !13, line: 131, baseType: !248, size: 64)
!248 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 64, elements: !249)
!249 = !{!250}
!250 = !DISubrange(count: 2)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !245, file: !13, line: 132, baseType: !177, size: 32, offset: 64)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !245, file: !13, line: 133, baseType: !17, size: 32, offset: 96)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !245, file: !13, line: 134, baseType: !141, size: 128, offset: 128)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "eye", scope: !245, file: !13, line: 135, baseType: !141, size: 128, offset: 256)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !245, file: !13, line: 136, baseType: !141, size: 128, offset: 384)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !245, file: !13, line: 137, baseType: !257, size: 512, offset: 512)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !142, line: 27, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !142, line: 25, size: 512, elements: !259)
!259 = !{!260}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !258, file: !142, line: 26, baseType: !261, size: 512)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !146, size: 512, elements: !262)
!262 = !{!75, !75}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "proj", scope: !245, file: !13, line: 138, baseType: !257, size: 512, offset: 1024)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "unk2034", scope: !223, file: !13, line: 162, baseType: !40, size: 96, offset: 65952)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unk166C", scope: !35, file: !13, line: 126, baseType: !17, size: 32, offset: 45920)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !6, line: 19, baseType: !268)
!268 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!270 = !{!0}
!271 = !DIFile(filename: "port/build/gen/src/src/sys/gfxm_e_b.c", directory: "/src")
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !273, size: 49152, elements: !279)
!273 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortModelNode", file: !271, line: 199, baseType: !274)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortModelNode", file: !271, line: 199, size: 96, elements: !275)
!275 = !{!276, !277, !278}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !274, file: !271, line: 199, baseType: !44, size: 32)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !274, file: !271, line: 199, baseType: !18, size: 32, offset: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !274, file: !271, line: 199, baseType: !44, size: 32, offset: 64)
!279 = !{!280}
!280 = !DISubrange(count: 512)
!281 = !{i32 7, !"Dwarf Version", i32 4}
!282 = !{i32 2, !"Debug Info Version", i32 3}
!283 = !{i32 1, !"wchar_size", i32 2}
!284 = !{i32 8, !"PIC Level", i32 2}
!285 = !{i32 7, !"uwtable", i32 2}
!286 = !{i32 1, !"MaxTLSAlign", i32 65536}
!287 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!288 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!289 = distinct !DISubprogram(name: "BtlObjMdl_InitAlphaSlots", scope: !271, file: !271, line: 124, type: !290, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !294, keyInstructions: true)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !292, !293, !17}
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!294 = !{!295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !310, !311, !312}
!295 = !DILocalVariable(name: "res", arg: 1, scope: !289, file: !271, line: 124, type: !292)
!296 = !DILocalVariable(name: "mdl", arg: 2, scope: !289, file: !271, line: 124, type: !293)
!297 = !DILocalVariable(name: "row", arg: 3, scope: !289, file: !271, line: 124, type: !17)
!298 = !DILocalVariable(name: "model", scope: !289, file: !271, line: 125, type: !50)
!299 = !DILocalVariable(name: "tex", scope: !289, file: !271, line: 126, type: !88)
!300 = !DILocalVariable(name: "first", scope: !289, file: !271, line: 127, type: !17)
!301 = !DILocalVariable(name: "count", scope: !289, file: !271, line: 128, type: !17)
!302 = !DILocalVariable(name: "skip", scope: !289, file: !271, line: 129, type: !17)
!303 = !DILocalVariable(name: "i", scope: !289, file: !271, line: 130, type: !17)
!304 = !DILocalVariable(name: "j", scope: !289, file: !271, line: 131, type: !17)
!305 = !DILocalVariable(name: "e", scope: !306, file: !271, line: 143, type: !100)
!306 = distinct !DILexicalBlock(scope: !307, file: !271, line: 142, column: 46)
!307 = distinct !DILexicalBlock(scope: !308, file: !271, line: 142, column: 13)
!308 = distinct !DILexicalBlock(scope: !309, file: !271, line: 141, column: 43)
!309 = distinct !DILexicalBlock(scope: !289, file: !271, line: 141, column: 5)
!310 = !DILocalVariable(name: "alpha", scope: !306, file: !271, line: 144, type: !17)
!311 = !DILocalVariable(name: "slot", scope: !306, file: !271, line: 145, type: !17)
!312 = !DILocalVariable(name: "p", scope: !313, file: !271, line: 153, type: !8)
!313 = distinct !DILexicalBlock(scope: !314, file: !271, line: 152, column: 20)
!314 = distinct !DILexicalBlock(scope: !306, file: !271, line: 150, column: 17)
!315 = !DILocation(line: 0, scope: !289)
!316 = !DILocation(line: 125, column: 46, scope: !289)
!317 = !DILocation(line: 125, column: 46, scope: !289, atomGroup: 1, atomRank: 2)
!318 = !DILocation(line: 126, column: 41, scope: !289)
!319 = !DILocation(line: 126, column: 41, scope: !289, atomGroup: 2, atomRank: 2)
!320 = !DILocation(line: 134, column: 19, scope: !289)
!321 = !DILocation(line: 134, column: 19, scope: !289, atomGroup: 4, atomRank: 3)
!322 = !DILocation(line: 134, column: 12, scope: !289, atomGroup: 4, atomRank: 2)
!323 = !DILocation(line: 135, column: 20, scope: !289)
!324 = !DILocation(line: 135, column: 20, scope: !289, atomGroup: 5, atomRank: 3)
!325 = !DILocation(line: 135, column: 13, scope: !289, atomGroup: 5, atomRank: 2)
!326 = !DILocation(line: 136, column: 20, scope: !289)
!327 = !DILocation(line: 136, column: 20, scope: !289, atomGroup: 6, atomRank: 3)
!328 = !DILocation(line: 137, column: 14, scope: !329, atomGroup: 7, atomRank: 2)
!329 = distinct !DILexicalBlock(scope: !289, file: !271, line: 137, column: 9)
!330 = !DILocation(line: 140, column: 19, scope: !289)
!331 = !DILocation(line: 140, column: 12, scope: !289)
!332 = !DILocation(line: 140, column: 5, scope: !289)
!333 = !DILocation(line: 141, column: 31, scope: !309)
!334 = !DILocation(line: 141, column: 24, scope: !309, atomGroup: 119, atomRank: 1)
!335 = !DILocation(line: 141, column: 5, scope: !289, atomGroup: 120, atomRank: 1)
!336 = !DILocation(line: 136, column: 13, scope: !289, atomGroup: 6, atomRank: 2)
!337 = !DILocation(line: 142, column: 15, scope: !307, atomGroup: 12, atomRank: 2)
!338 = !DILocation(line: 142, column: 24, scope: !307, atomGroup: 12, atomRank: 1)
!339 = !DILocation(line: 143, column: 49, scope: !306)
!340 = !DILocation(line: 143, column: 44, scope: !306, atomGroup: 14, atomRank: 2)
!341 = !DILocation(line: 0, scope: !306)
!342 = !DILocation(line: 145, column: 24, scope: !306)
!343 = !DILocation(line: 145, column: 24, scope: !306, atomGroup: 16, atomRank: 3)
!344 = !DILocation(line: 150, column: 22, scope: !314, atomGroup: 19, atomRank: 2)
!345 = !DILocation(line: 150, column: 22, scope: !314, atomGroup: 19, atomRank: 1)
!346 = !DILocation(line: 144, column: 25, scope: !306)
!347 = !DILocation(line: 144, column: 25, scope: !306, atomGroup: 15, atomRank: 3)
!348 = !DILocation(line: 147, column: 23, scope: !349, atomGroup: 17, atomRank: 2)
!349 = distinct !DILexicalBlock(scope: !306, file: !271, line: 147, column: 17)
!350 = !DILocation(line: 147, column: 23, scope: !349, atomGroup: 17, atomRank: 1)
!351 = !DILocation(line: 153, column: 66, scope: !313)
!352 = !DILocation(line: 153, column: 66, scope: !313, atomGroup: 21, atomRank: 2)
!353 = !DILocation(line: 0, scope: !313)
!354 = !DILocation(line: 156, column: 21, scope: !355)
!355 = distinct !DILexicalBlock(scope: !356, file: !271, line: 155, column: 43)
!356 = distinct !DILexicalBlock(scope: !313, file: !271, line: 155, column: 17)
!357 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 25, atomRank: 1)
!358 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 121, atomRank: 1)
!359 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 125, atomRank: 1)
!360 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 129, atomRank: 1)
!361 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 133, atomRank: 1)
!362 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 137, atomRank: 1)
!363 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 141, atomRank: 1)
!364 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 145, atomRank: 1)
!365 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 149, atomRank: 1)
!366 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 153, atomRank: 1)
!367 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 157, atomRank: 1)
!368 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 161, atomRank: 1)
!369 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 165, atomRank: 1)
!370 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 169, atomRank: 1)
!371 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 173, atomRank: 1)
!372 = !DILocation(line: 156, column: 41, scope: !355, atomGroup: 177, atomRank: 1)
!373 = !DILocation(line: 159, column: 18, scope: !306)
!374 = !DILocation(line: 159, column: 25, scope: !306)
!375 = !DILocation(line: 159, column: 13, scope: !306)
!376 = !DILocation(line: 159, column: 37, scope: !306, atomGroup: 28, atomRank: 1)
!377 = !DILocation(line: 160, column: 9, scope: !306)
!378 = !DILocation(line: 141, column: 39, scope: !309, atomGroup: 29, atomRank: 2)
!379 = !DILocation(line: 141, column: 24, scope: !309, atomGroup: 10, atomRank: 1)
!380 = !DILocation(line: 141, column: 5, scope: !289, atomGroup: 11, atomRank: 1)
!381 = distinct !{!381, !382, !383}
!382 = !DILocation(line: 141, column: 5, scope: !289)
!383 = !DILocation(line: 161, column: 5, scope: !289)
!384 = !DILocation(line: 162, column: 1, scope: !289, atomGroup: 31, atomRank: 1)
!385 = !DISubprogram(name: "memset", scope: !271, file: !271, line: 24, type: !386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!386 = !DISubroutineType(types: !387)
!387 = !{!292, !292, !17, !5}
!388 = distinct !DISubprogram(name: "BtlObjMdl_BindFiles", scope: !271, file: !271, line: 166, type: !389, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !392, keyInstructions: true)
!389 = !DISubroutineType(types: !390)
!390 = !{null, !391}
!391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!392 = !{!393, !394, !396, !397}
!393 = !DILocalVariable(name: "obj", arg: 1, scope: !388, file: !271, line: 166, type: !391)
!394 = !DILocalVariable(name: "mdl", scope: !388, file: !271, line: 167, type: !395)
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!396 = !DILocalVariable(name: "res", scope: !388, file: !271, line: 168, type: !44)
!397 = !DILocalVariable(name: "i", scope: !388, file: !271, line: 169, type: !17)
!398 = !DILocation(line: 0, scope: !388)
!399 = !DILocation(line: 167, column: 41, scope: !388, atomGroup: 1, atomRank: 3)
!400 = !DILocation(line: 167, column: 35, scope: !388, atomGroup: 1, atomRank: 2)
!401 = !DILocation(line: 171, column: 23, scope: !388, atomGroup: 3, atomRank: 2)
!402 = !DILocation(line: 171, column: 10, scope: !388)
!403 = !DILocation(line: 171, column: 16, scope: !388, atomGroup: 3, atomRank: 1)
!404 = !DILocation(line: 172, column: 95, scope: !388)
!405 = !DILocation(line: 172, column: 82, scope: !388, atomGroup: 4, atomRank: 2)
!406 = !DILocation(line: 172, column: 10, scope: !388)
!407 = !DILocation(line: 172, column: 17, scope: !388, atomGroup: 4, atomRank: 1)
!408 = !DILocation(line: 173, column: 15, scope: !409)
!409 = distinct !DILexicalBlock(scope: !388, file: !271, line: 173, column: 9)
!410 = !DILocation(line: 173, column: 21, scope: !409)
!411 = !DILocation(line: 173, column: 10, scope: !409, atomGroup: 5, atomRank: 2)
!412 = !DILocation(line: 173, column: 9, scope: !409, atomGroup: 5, atomRank: 1)
!413 = !DILocation(line: 174, column: 20, scope: !414)
!414 = distinct !DILexicalBlock(scope: !409, file: !271, line: 173, column: 28)
!415 = !DILocation(line: 174, column: 24, scope: !414, atomGroup: 6, atomRank: 1)
!416 = !DILocation(line: 175, column: 14, scope: !414)
!417 = !DILocation(line: 175, column: 21, scope: !414)
!418 = !DILocation(line: 175, column: 25, scope: !414, atomGroup: 7, atomRank: 1)
!419 = !DILocation(line: 176, column: 14, scope: !414)
!420 = !DILocation(line: 176, column: 21, scope: !414)
!421 = !DILocation(line: 176, column: 26, scope: !414, atomGroup: 8, atomRank: 1)
!422 = !DILocation(line: 177, column: 14, scope: !414)
!423 = !DILocation(line: 177, column: 21, scope: !414)
!424 = !DILocation(line: 177, column: 26, scope: !414, atomGroup: 9, atomRank: 1)
!425 = !DILocation(line: 178, column: 14, scope: !414)
!426 = !DILocation(line: 178, column: 21, scope: !414)
!427 = !DILocation(line: 178, column: 27, scope: !414, atomGroup: 10, atomRank: 1)
!428 = !DILocation(line: 179, column: 32, scope: !414, atomGroup: 11, atomRank: 2)
!429 = !DILocation(line: 179, column: 14, scope: !414)
!430 = !DILocation(line: 179, column: 21, scope: !414)
!431 = !DILocation(line: 179, column: 30, scope: !414, atomGroup: 11, atomRank: 1)
!432 = !DILocation(line: 180, column: 36, scope: !414)
!433 = !DILocation(line: 180, column: 31, scope: !414)
!434 = !DILocation(line: 180, column: 49, scope: !414)
!435 = !DILocation(line: 180, column: 56, scope: !414)
!436 = !DILocation(line: 180, column: 73, scope: !414)
!437 = !DILocation(line: 180, column: 98, scope: !414)
!438 = !DILocation(line: 180, column: 9, scope: !414)
!439 = !DILocation(line: 182, column: 9, scope: !414, atomGroup: 182, atomRank: 1)
!440 = !DILocation(line: 183, column: 17, scope: !441)
!441 = distinct !DILexicalBlock(scope: !442, file: !271, line: 183, column: 17)
!442 = distinct !DILexicalBlock(scope: !443, file: !271, line: 182, column: 33)
!443 = distinct !DILexicalBlock(scope: !414, file: !271, line: 182, column: 9)
!444 = !DILocation(line: 183, column: 35, scope: !441, atomGroup: 15, atomRank: 2)
!445 = !DILocation(line: 183, column: 35, scope: !441, atomGroup: 15, atomRank: 1)
!446 = !DILocation(line: 184, column: 39, scope: !447)
!447 = distinct !DILexicalBlock(scope: !441, file: !271, line: 183, column: 41)
!448 = !DILocation(line: 184, column: 63, scope: !447)
!449 = !DILocation(line: 184, column: 70, scope: !447)
!450 = !DILocation(line: 184, column: 87, scope: !447)
!451 = !DILocation(line: 184, column: 112, scope: !447)
!452 = !DILocation(line: 184, column: 17, scope: !447)
!453 = !DILocation(line: 186, column: 13, scope: !447)
!454 = !DILocation(line: 182, column: 29, scope: !443, atomGroup: 16, atomRank: 2)
!455 = !DILocation(line: 182, column: 23, scope: !443, atomGroup: 13, atomRank: 1)
!456 = !DILocation(line: 182, column: 9, scope: !414, atomGroup: 14, atomRank: 1)
!457 = distinct !{!457, !458, !459}
!458 = !DILocation(line: 182, column: 9, scope: !414)
!459 = !DILocation(line: 187, column: 9, scope: !414)
!460 = !DILocation(line: 188, column: 35, scope: !414)
!461 = !DILocation(line: 188, column: 29, scope: !414)
!462 = !DILocation(line: 188, column: 67, scope: !414)
!463 = !DILocation(line: 188, column: 40, scope: !414)
!464 = !DILocation(line: 188, column: 9, scope: !414)
!465 = !DILocation(line: 189, column: 49, scope: !414)
!466 = !DILocation(line: 189, column: 56, scope: !414)
!467 = !DILocation(line: 189, column: 9, scope: !414)
!468 = !DILocation(line: 190, column: 14, scope: !414)
!469 = !DILocation(line: 190, column: 21, scope: !414)
!470 = !DILocation(line: 190, column: 27, scope: !414)
!471 = !DILocation(line: 190, column: 27, scope: !414, atomGroup: 18, atomRank: 2)
!472 = !DILocation(line: 190, column: 27, scope: !414, atomGroup: 18, atomRank: 1)
!473 = !DILocation(line: 191, column: 5, scope: !414)
!474 = !DILocation(line: 192, column: 39, scope: !475)
!475 = distinct !DILexicalBlock(scope: !409, file: !271, line: 191, column: 12)
!476 = !DILocation(line: 192, column: 71, scope: !475)
!477 = !DILocation(line: 192, column: 44, scope: !475)
!478 = !DILocation(line: 192, column: 9, scope: !475)
!479 = !DILocation(line: 193, column: 33, scope: !475)
!480 = !DILocation(line: 193, column: 40, scope: !475)
!481 = !DILocation(line: 193, column: 9, scope: !475)
!482 = !DILocation(line: 195, column: 1, scope: !388, atomGroup: 19, atomRank: 1)
!483 = !DISubprogram(name: "BtlObjVis_AllocFreeBit", scope: !271, file: !271, line: 53, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubroutineType(types: !485)
!485 = !{!17}
!486 = !DISubprogram(name: "MdlTex_RebaseChain", scope: !271, file: !271, line: 96, type: !487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubroutineType(types: !488)
!488 = !{null, !17, !292, !17, !17, !17, !17, !5, !5}
!489 = !DISubprogram(name: "Res_RelocateOffsets", scope: !90, file: !90, line: 65, type: !490, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubroutineType(types: !491)
!491 = !{null, !492, !493, !494}
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 64)
!493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 64)
!495 = !DISubprogram(name: "BtlObjVis_AllocBit", scope: !271, file: !271, line: 51, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!496 = !DISubroutineType(types: !497)
!497 = !{!17, !17}
!498 = distinct !DISubprogram(name: "Port_ModelNodeGet", scope: !271, file: !271, line: 201, type: !499, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !501, keyInstructions: true)
!499 = !DISubroutineType(types: !500)
!500 = !{!292, !292, !18}
!501 = !{!502, !503, !504}
!502 = !DILocalVariable(name: "obj", arg: 1, scope: !498, file: !271, line: 201, type: !292)
!503 = !DILocalVariable(name: "id", arg: 2, scope: !498, file: !271, line: 201, type: !18)
!504 = !DILocalVariable(name: "i", scope: !498, file: !271, line: 201, type: !18)
!505 = !DILocation(line: 0, scope: !498)
!506 = !DILocation(line: 201, column: 49, scope: !498, atomGroup: 184, atomRank: 1)
!507 = !DILocation(line: 201, column: 70, scope: !508)
!508 = distinct !DILexicalBlock(scope: !509, file: !271, line: 201, column: 70)
!509 = distinct !DILexicalBlock(scope: !498, file: !271, line: 201, column: 49)
!510 = !DILocation(line: 201, column: 89, scope: !508)
!511 = !DILocation(line: 201, column: 92, scope: !508, atomGroup: 4, atomRank: 2)
!512 = !DILocation(line: 201, column: 97, scope: !508, atomGroup: 4, atomRank: 1)
!513 = !DILocation(line: 201, column: 118, scope: !508)
!514 = !DILocation(line: 201, column: 120, scope: !508, atomGroup: 5, atomRank: 2)
!515 = !DILocation(line: 201, column: 97, scope: !508, atomGroup: 5, atomRank: 1)
!516 = !DILocation(line: 201, column: 151, scope: !508)
!517 = !DILocation(line: 201, column: 151, scope: !508, atomGroup: 6, atomRank: 3)
!518 = !DILocation(line: 201, column: 132, scope: !508, atomGroup: 6, atomRank: 2)
!519 = !DILocation(line: 201, column: 125, scope: !508, atomGroup: 6, atomRank: 1)
!520 = !DILocation(line: 201, column: 92, scope: !508, atomGroup: 341, atomRank: 2)
!521 = !DILocation(line: 201, column: 97, scope: !508, atomGroup: 341, atomRank: 1)
!522 = !DILocation(line: 201, column: 120, scope: !508, atomGroup: 342, atomRank: 2)
!523 = !DILocation(line: 201, column: 97, scope: !508, atomGroup: 342, atomRank: 1)
!524 = !DILocation(line: 201, column: 64, scope: !509, atomGroup: 343, atomRank: 2)
!525 = !DILocation(line: 201, column: 58, scope: !509, atomGroup: 344, atomRank: 1)
!526 = !DILocation(line: 201, column: 49, scope: !498, atomGroup: 345, atomRank: 1)
!527 = distinct !{!527, !528, !529}
!528 = !DILocation(line: 201, column: 49, scope: !498)
!529 = !DILocation(line: 201, column: 151, scope: !498)
!530 = !DILocation(line: 201, scope: !498, atomGroup: 6, atomRank: 1)
!531 = !DILocation(line: 201, column: 165, scope: !498, atomGroup: 10, atomRank: 1)
!532 = distinct !DISubprogram(name: "Port_ModelNodeClear", scope: !271, file: !271, line: 202, type: !533, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !535, keyInstructions: true)
!533 = !DISubroutineType(types: !534)
!534 = !{null, !292}
!535 = !{!536, !537}
!536 = !DILocalVariable(name: "obj", arg: 1, scope: !532, file: !271, line: 202, type: !292)
!537 = !DILocalVariable(name: "i", scope: !532, file: !271, line: 202, type: !18)
!538 = !DILocation(line: 0, scope: !532)
!539 = !DILocation(line: 202, column: 43, scope: !532, atomGroup: 186, atomRank: 1)
!540 = !DILocation(line: 202, column: 64, scope: !541)
!541 = distinct !DILexicalBlock(scope: !542, file: !271, line: 202, column: 64)
!542 = distinct !DILexicalBlock(scope: !532, file: !271, line: 202, column: 43)
!543 = !DILocation(line: 202, column: 83, scope: !541)
!544 = !DILocation(line: 202, column: 86, scope: !541, atomGroup: 4, atomRank: 2)
!545 = !DILocation(line: 202, column: 86, scope: !541, atomGroup: 4, atomRank: 1)
!546 = !DILocation(line: 202, column: 92, scope: !541)
!547 = !DILocation(line: 202, column: 58, scope: !542, atomGroup: 5, atomRank: 2)
!548 = !DILocation(line: 202, column: 52, scope: !542, atomGroup: 2, atomRank: 1)
!549 = !DILocation(line: 202, column: 43, scope: !532, atomGroup: 3, atomRank: 1)
!550 = distinct !{!550, !551, !552}
!551 = !DILocation(line: 202, column: 43, scope: !532)
!552 = !DILocation(line: 202, column: 147, scope: !532)
!553 = !DILocation(line: 202, column: 149, scope: !532, atomGroup: 7, atomRank: 1)
!554 = distinct !DISubprogram(name: "BtlObjMdl_AllocParts", scope: !271, file: !271, line: 207, type: !389, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !555, keyInstructions: true)
!555 = !{!556, !557, !559, !560, !561}
!556 = !DILocalVariable(name: "obj", arg: 1, scope: !554, file: !271, line: 207, type: !391)
!557 = !DILocalVariable(name: "list", scope: !554, file: !271, line: 208, type: !558)
!558 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!559 = !DILocalVariable(name: "mesh", scope: !554, file: !271, line: 209, type: !11)
!560 = !DILocalVariable(name: "part", scope: !554, file: !271, line: 210, type: !206)
!561 = !DILocalVariable(name: "slot", scope: !554, file: !271, line: 211, type: !562)
!562 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 32)
!563 = !DILocation(line: 0, scope: !554)
!564 = !DILocation(line: 208, column: 41, scope: !554)
!565 = !DILocation(line: 209, column: 49, scope: !554)
!566 = !DILocation(line: 209, column: 49, scope: !554, atomGroup: 2, atomRank: 2)
!567 = !DILocation(line: 213, column: 5, scope: !554)
!568 = !DILocation(line: 214, column: 16, scope: !569, atomGroup: 3, atomRank: 3)
!569 = distinct !DILexicalBlock(scope: !570, file: !271, line: 213, column: 14)
!570 = distinct !DILexicalBlock(scope: !554, file: !271, line: 213, column: 5)
!571 = !DILocation(line: 214, column: 16, scope: !569, atomGroup: 3, atomRank: 2)
!572 = !DILocation(line: 215, column: 28, scope: !569)
!573 = !DILocation(line: 215, column: 28, scope: !569, atomGroup: 4, atomRank: 3)
!574 = !DILocation(line: 215, column: 22, scope: !569, atomGroup: 4, atomRank: 2)
!575 = !DILocation(line: 215, column: 15, scope: !569)
!576 = !DILocation(line: 215, column: 20, scope: !569, atomGroup: 4, atomRank: 1)
!577 = !DILocation(line: 216, column: 15, scope: !569)
!578 = !DILocation(line: 216, column: 21, scope: !569, atomGroup: 5, atomRank: 1)
!579 = !DILocation(line: 217, column: 15, scope: !569)
!580 = !DILocation(line: 217, column: 22, scope: !569, atomGroup: 6, atomRank: 1)
!581 = !DILocation(line: 218, column: 9, scope: !569)
!582 = !DILocation(line: 220, column: 18, scope: !583)
!583 = distinct !DILexicalBlock(scope: !569, file: !271, line: 220, column: 12)
!584 = !DILocation(line: 220, column: 22, scope: !583, atomGroup: 7, atomRank: 2)
!585 = !DILocation(line: 220, column: 22, scope: !583, atomGroup: 7, atomRank: 1)
!586 = !DILocalVariable(name: "i", scope: !587, file: !271, line: 203, type: !18)
!587 = distinct !DISubprogram(name: "Port_ModelNodeSet", scope: !271, file: !271, line: 203, type: !588, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !590, keyInstructions: true)
!588 = !DISubroutineType(types: !589)
!589 = !{null, !292, !18, !292}
!590 = !{!591, !592, !593, !586}
!591 = !DILocalVariable(name: "obj", arg: 1, scope: !587, file: !271, line: 203, type: !292)
!592 = !DILocalVariable(name: "id", arg: 2, scope: !587, file: !271, line: 203, type: !18)
!593 = !DILocalVariable(name: "part", arg: 3, scope: !587, file: !271, line: 203, type: !292)
!594 = !DILocation(line: 0, scope: !587, inlinedAt: !595)
!595 = distinct !DILocation(line: 220, column: 29, scope: !596)
!596 = distinct !DILexicalBlock(scope: !583, file: !271, line: 220, column: 28)
!597 = !DILocation(line: 203, column: 87, scope: !598, inlinedAt: !595)
!598 = distinct !DILexicalBlock(scope: !599, file: !271, line: 203, column: 87)
!599 = distinct !DILexicalBlock(scope: !587, file: !271, line: 203, column: 66)
!600 = !DILocation(line: 203, column: 106, scope: !598, inlinedAt: !595)
!601 = !DILocation(line: 203, column: 109, scope: !598, inlinedAt: !595, atomGroup: 4, atomRank: 2)
!602 = !DILocation(line: 203, column: 114, scope: !598, inlinedAt: !595, atomGroup: 4, atomRank: 1)
!603 = !DILocation(line: 203, column: 135, scope: !598, inlinedAt: !595)
!604 = !DILocation(line: 203, column: 137, scope: !598, inlinedAt: !595, atomGroup: 5, atomRank: 2)
!605 = !DILocation(line: 203, column: 114, scope: !598, inlinedAt: !595, atomGroup: 5, atomRank: 1)
!606 = !DILocation(line: 203, column: 109, scope: !598, inlinedAt: !595, atomGroup: 346, atomRank: 2)
!607 = !DILocation(line: 203, column: 114, scope: !598, inlinedAt: !595, atomGroup: 346, atomRank: 1)
!608 = !DILocation(line: 203, column: 137, scope: !598, inlinedAt: !595, atomGroup: 347, atomRank: 2)
!609 = !DILocation(line: 203, column: 114, scope: !598, inlinedAt: !595, atomGroup: 347, atomRank: 1)
!610 = !DILocation(line: 203, column: 81, scope: !599, inlinedAt: !595, atomGroup: 348, atomRank: 2)
!611 = !DILocation(line: 203, column: 75, scope: !599, inlinedAt: !595, atomGroup: 349, atomRank: 1)
!612 = !DILocation(line: 203, column: 66, scope: !587, inlinedAt: !595, atomGroup: 350, atomRank: 1)
!613 = distinct !{!613, !614, !615}
!614 = !DILocation(line: 203, column: 66, scope: !587, inlinedAt: !595)
!615 = !DILocation(line: 203, column: 142, scope: !587, inlinedAt: !595)
!616 = !DILocation(line: 203, column: 171, scope: !617, inlinedAt: !595)
!617 = distinct !DILexicalBlock(scope: !618, file: !271, line: 203, column: 170)
!618 = distinct !DILexicalBlock(scope: !587, file: !271, line: 203, column: 149)
!619 = !DILocation(line: 203, column: 190, scope: !617, inlinedAt: !595)
!620 = !DILocation(line: 203, column: 171, scope: !617, inlinedAt: !595, atomGroup: 351, atomRank: 2)
!621 = !DILocation(line: 203, column: 170, scope: !617, inlinedAt: !595, atomGroup: 351, atomRank: 1)
!622 = !DILocation(line: 203, column: 171, scope: !617, inlinedAt: !595, atomGroup: 355, atomRank: 2)
!623 = !DILocation(line: 203, column: 170, scope: !617, inlinedAt: !595, atomGroup: 355, atomRank: 1)
!624 = !DILocation(line: 203, column: 171, scope: !617, inlinedAt: !595, atomGroup: 359, atomRank: 2)
!625 = !DILocation(line: 203, column: 170, scope: !617, inlinedAt: !595, atomGroup: 359, atomRank: 1)
!626 = !DILocation(line: 203, column: 164, scope: !618, inlinedAt: !595, atomGroup: 360, atomRank: 2)
!627 = !DILocation(line: 203, column: 158, scope: !618, inlinedAt: !595, atomGroup: 361, atomRank: 1)
!628 = !DILocation(line: 203, column: 149, scope: !587, inlinedAt: !595, atomGroup: 362, atomRank: 1)
!629 = distinct !{!629, !630, !631}
!630 = !DILocation(line: 203, column: 149, scope: !587, inlinedAt: !595)
!631 = !DILocation(line: 203, column: 283, scope: !587, inlinedAt: !595)
!632 = !DILocation(line: 203, column: 171, scope: !617, inlinedAt: !595, atomGroup: 12, atomRank: 2)
!633 = !DILocation(line: 203, column: 170, scope: !617, inlinedAt: !595, atomGroup: 12, atomRank: 1)
!634 = !DILocation(line: 203, column: 217, scope: !635, inlinedAt: !595, atomGroup: 13, atomRank: 1)
!635 = distinct !DILexicalBlock(scope: !617, file: !271, line: 203, column: 194)
!636 = !DILocation(line: 203, column: 241, scope: !635, inlinedAt: !595)
!637 = !DILocation(line: 203, column: 243, scope: !635, inlinedAt: !595, atomGroup: 14, atomRank: 1)
!638 = !DILocation(line: 203, column: 266, scope: !635, inlinedAt: !595)
!639 = !DILocation(line: 203, column: 270, scope: !635, inlinedAt: !595, atomGroup: 15, atomRank: 1)
!640 = !DILocation(line: 203, column: 276, scope: !635, inlinedAt: !595, atomGroup: 16, atomRank: 1)
!641 = !DILocation(line: 224, column: 18, scope: !642, atomGroup: 9, atomRank: 2)
!642 = distinct !DILexicalBlock(scope: !583, file: !271, line: 222, column: 9)
!643 = !DILocation(line: 225, column: 17, scope: !644)
!644 = distinct !DILexicalBlock(scope: !642, file: !271, line: 225, column: 17)
!645 = !DILocation(line: 225, column: 23, scope: !644, atomGroup: 10, atomRank: 2)
!646 = !DILocation(line: 225, column: 23, scope: !644, atomGroup: 10, atomRank: 1)
!647 = !DILocation(line: 225, column: 35, scope: !644, atomGroup: 11, atomRank: 1)
!648 = !DILocation(line: 225, column: 29, scope: !644)
!649 = !DILocation(line: 227, column: 19, scope: !650)
!650 = distinct !DILexicalBlock(scope: !569, file: !271, line: 227, column: 13)
!651 = !DILocation(line: 227, column: 24, scope: !650, atomGroup: 12, atomRank: 2)
!652 = !DILocation(line: 227, column: 24, scope: !650, atomGroup: 12, atomRank: 1)
!653 = !DILocation(line: 230, column: 82, scope: !569)
!654 = !DILocation(line: 230, column: 74, scope: !569, atomGroup: 14, atomRank: 2)
!655 = !DILocation(line: 213, column: 5, scope: !570, atomGroup: 15, atomRank: 1)
!656 = distinct !{!656, !567, !657}
!657 = !DILocation(line: 231, column: 5, scope: !554)
!658 = !DILocation(line: 232, column: 1, scope: !554, atomGroup: 16, atomRank: 1)
!659 = !DISubprogram(name: "BtlObjPoolE0_Alloc", scope: !271, file: !271, line: 56, type: !660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!660 = !DISubroutineType(types: !661)
!661 = !{!662}
!662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !207, size: 64)
!663 = !DISubprogram(name: "SList_PushBack", scope: !188, file: !188, line: 59, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !666, !667}
!666 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 64)
!668 = !DILocation(line: 0, scope: !587)
!669 = !DILocation(line: 203, column: 66, scope: !587, atomGroup: 188, atomRank: 1)
!670 = !DILocation(line: 203, column: 87, scope: !598)
!671 = !DILocation(line: 203, column: 106, scope: !598)
!672 = !DILocation(line: 203, column: 109, scope: !598, atomGroup: 4, atomRank: 2)
!673 = !DILocation(line: 203, column: 114, scope: !598, atomGroup: 4, atomRank: 1)
!674 = !DILocation(line: 203, column: 135, scope: !598)
!675 = !DILocation(line: 203, column: 137, scope: !598, atomGroup: 5, atomRank: 2)
!676 = !DILocation(line: 203, column: 114, scope: !598, atomGroup: 5, atomRank: 1)
!677 = !DILocation(line: 203, column: 109, scope: !598, atomGroup: 363, atomRank: 2)
!678 = !DILocation(line: 203, column: 114, scope: !598, atomGroup: 363, atomRank: 1)
!679 = !DILocation(line: 203, column: 137, scope: !598, atomGroup: 364, atomRank: 2)
!680 = !DILocation(line: 203, column: 114, scope: !598, atomGroup: 364, atomRank: 1)
!681 = !DILocation(line: 203, column: 81, scope: !599, atomGroup: 365, atomRank: 2)
!682 = !DILocation(line: 203, column: 75, scope: !599, atomGroup: 366, atomRank: 1)
!683 = !DILocation(line: 203, column: 66, scope: !587, atomGroup: 367, atomRank: 1)
!684 = distinct !{!684, !685, !686}
!685 = !DILocation(line: 203, column: 66, scope: !587)
!686 = !DILocation(line: 203, column: 142, scope: !587)
!687 = !DILocation(line: 203, column: 171, scope: !617)
!688 = !DILocation(line: 203, column: 190, scope: !617)
!689 = !DILocation(line: 203, column: 171, scope: !617, atomGroup: 368, atomRank: 2)
!690 = !DILocation(line: 203, column: 170, scope: !617, atomGroup: 368, atomRank: 1)
!691 = !DILocation(line: 203, column: 171, scope: !617, atomGroup: 372, atomRank: 2)
!692 = !DILocation(line: 203, column: 170, scope: !617, atomGroup: 372, atomRank: 1)
!693 = !DILocation(line: 203, column: 171, scope: !617, atomGroup: 376, atomRank: 2)
!694 = !DILocation(line: 203, column: 170, scope: !617, atomGroup: 376, atomRank: 1)
!695 = !DILocation(line: 203, column: 164, scope: !618, atomGroup: 377, atomRank: 2)
!696 = !DILocation(line: 203, column: 158, scope: !618, atomGroup: 378, atomRank: 1)
!697 = !DILocation(line: 203, column: 149, scope: !587, atomGroup: 379, atomRank: 1)
!698 = distinct !{!698, !699, !700}
!699 = !DILocation(line: 203, column: 149, scope: !587)
!700 = !DILocation(line: 203, column: 283, scope: !587)
!701 = !DILocation(line: 203, column: 171, scope: !617, atomGroup: 12, atomRank: 2)
!702 = !DILocation(line: 203, column: 170, scope: !617, atomGroup: 12, atomRank: 1)
!703 = !DILocation(line: 203, column: 217, scope: !635, atomGroup: 13, atomRank: 1)
!704 = !DILocation(line: 203, column: 241, scope: !635)
!705 = !DILocation(line: 203, column: 243, scope: !635, atomGroup: 14, atomRank: 1)
!706 = !DILocation(line: 203, column: 271, scope: !635, atomGroup: 15, atomRank: 2)
!707 = !DILocation(line: 203, column: 266, scope: !635)
!708 = !DILocation(line: 203, column: 270, scope: !635, atomGroup: 15, atomRank: 1)
!709 = !DILocation(line: 203, column: 276, scope: !635, atomGroup: 16, atomRank: 1)
!710 = !DILocation(line: 203, column: 284, scope: !587, atomGroup: 19, atomRank: 1)
!711 = distinct !DISubprogram(name: "Port_ModelNodeEnsure", scope: !271, file: !271, line: 236, type: !499, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !712, keyInstructions: true)
!712 = !{!713, !714, !715, !716, !717, !718}
!713 = !DILocalVariable(name: "owner", arg: 1, scope: !711, file: !271, line: 236, type: !292)
!714 = !DILocalVariable(name: "id", arg: 2, scope: !711, file: !271, line: 236, type: !18)
!715 = !DILocalVariable(name: "obj", scope: !711, file: !271, line: 237, type: !33)
!716 = !DILocalVariable(name: "mesh", scope: !711, file: !271, line: 237, type: !11)
!717 = !DILocalVariable(name: "part", scope: !711, file: !271, line: 237, type: !206)
!718 = !DILocalVariable(name: "n", scope: !711, file: !271, line: 237, type: !18)
!719 = !DILocation(line: 0, scope: !711)
!720 = !DILocation(line: 237, column: 33, scope: !711, atomGroup: 1, atomRank: 2)
!721 = !DILocation(line: 237, column: 109, scope: !711)
!722 = !DILocation(line: 237, column: 109, scope: !711, atomGroup: 2, atomRank: 2)
!723 = !DILocation(line: 238, column: 7, scope: !724, atomGroup: 4, atomRank: 2)
!724 = distinct !DILexicalBlock(scope: !711, file: !271, line: 238, column: 5)
!725 = !DILocation(line: 238, column: 7, scope: !724, atomGroup: 4, atomRank: 1)
!726 = !DILocation(line: 239, column: 7, scope: !727, atomGroup: 6, atomRank: 2)
!727 = distinct !DILexicalBlock(scope: !711, file: !271, line: 239, column: 5)
!728 = !DILocation(line: 239, column: 11, scope: !727, atomGroup: 6, atomRank: 1)
!729 = !DILocation(line: 239, column: 24, scope: !727)
!730 = !DILocation(line: 239, column: 13, scope: !727)
!731 = !DILocation(line: 239, column: 13, scope: !727, atomGroup: 7, atomRank: 2)
!732 = !DILocation(line: 239, column: 11, scope: !727, atomGroup: 7, atomRank: 1)
!733 = !DILocation(line: 239, column: 41, scope: !727, atomGroup: 8, atomRank: 2)
!734 = !DILocation(line: 239, column: 34, scope: !727, atomGroup: 8, atomRank: 1)
!735 = !DILocation(line: 0, scope: !498, inlinedAt: !736)
!736 = distinct !DILocation(line: 240, column: 49, scope: !737)
!737 = distinct !DILexicalBlock(scope: !711, file: !271, line: 240, column: 5)
!738 = !DILocation(line: 201, column: 70, scope: !508, inlinedAt: !736)
!739 = !DILocation(line: 201, column: 89, scope: !508, inlinedAt: !736)
!740 = !DILocation(line: 201, column: 92, scope: !508, inlinedAt: !736, atomGroup: 4, atomRank: 2)
!741 = !DILocation(line: 201, column: 97, scope: !508, inlinedAt: !736, atomGroup: 4, atomRank: 1)
!742 = !DILocation(line: 201, column: 118, scope: !508, inlinedAt: !736)
!743 = !DILocation(line: 201, column: 120, scope: !508, inlinedAt: !736, atomGroup: 5, atomRank: 2)
!744 = !DILocation(line: 201, column: 97, scope: !508, inlinedAt: !736, atomGroup: 5, atomRank: 1)
!745 = !DILocation(line: 201, column: 151, scope: !508, inlinedAt: !736)
!746 = !DILocation(line: 201, column: 151, scope: !508, inlinedAt: !736, atomGroup: 6, atomRank: 3)
!747 = !DILocation(line: 201, column: 132, scope: !508, inlinedAt: !736, atomGroup: 6, atomRank: 2)
!748 = !DILocation(line: 201, column: 125, scope: !508, inlinedAt: !736, atomGroup: 6, atomRank: 1)
!749 = !DILocation(line: 201, column: 92, scope: !508, inlinedAt: !736, atomGroup: 380, atomRank: 2)
!750 = !DILocation(line: 201, column: 97, scope: !508, inlinedAt: !736, atomGroup: 380, atomRank: 1)
!751 = !DILocation(line: 201, column: 120, scope: !508, inlinedAt: !736, atomGroup: 381, atomRank: 2)
!752 = !DILocation(line: 201, column: 97, scope: !508, inlinedAt: !736, atomGroup: 381, atomRank: 1)
!753 = !DILocation(line: 201, column: 64, scope: !509, inlinedAt: !736, atomGroup: 382, atomRank: 2)
!754 = !DILocation(line: 201, column: 58, scope: !509, inlinedAt: !736, atomGroup: 383, atomRank: 1)
!755 = !DILocation(line: 201, column: 49, scope: !498, inlinedAt: !736, atomGroup: 384, atomRank: 1)
!756 = distinct !{!756, !757, !758}
!757 = !DILocation(line: 201, column: 49, scope: !498, inlinedAt: !736)
!758 = !DILocation(line: 201, column: 151, scope: !498, inlinedAt: !736)
!759 = !DILocation(line: 201, scope: !498, inlinedAt: !736, atomGroup: 6, atomRank: 1)
!760 = !DILocation(line: 240, column: 20, scope: !737, atomGroup: 10, atomRank: 2)
!761 = !DILocation(line: 240, column: 19, scope: !737, atomGroup: 11, atomRank: 2)
!762 = !DILocation(line: 240, column: 12, scope: !737, atomGroup: 11, atomRank: 1)
!763 = !DILocation(line: 241, column: 8, scope: !711, atomGroup: 192, atomRank: 2)
!764 = !DILocation(line: 241, column: 12, scope: !711, atomGroup: 192, atomRank: 1)
!765 = !DILocation(line: 241, column: 17, scope: !711)
!766 = !DILocation(line: 241, column: 2, scope: !711, atomGroup: 15, atomRank: 1)
!767 = !DILocation(line: 242, column: 12, scope: !768)
!768 = distinct !DILexicalBlock(scope: !769, file: !271, line: 242, column: 6)
!769 = distinct !DILexicalBlock(scope: !711, file: !271, line: 241, column: 23)
!770 = !DILocation(line: 242, column: 6, scope: !768)
!771 = !DILocation(line: 242, column: 16, scope: !768, atomGroup: 16, atomRank: 2)
!772 = !DILocation(line: 242, column: 16, scope: !768, atomGroup: 16, atomRank: 1)
!773 = !DILocation(line: 242, column: 27, scope: !774, atomGroup: 17, atomRank: 3)
!774 = distinct !DILexicalBlock(scope: !768, file: !271, line: 242, column: 21)
!775 = !DILocation(line: 242, column: 27, scope: !774, atomGroup: 17, atomRank: 2)
!776 = !DILocation(line: 242, column: 52, scope: !777, atomGroup: 18, atomRank: 2)
!777 = distinct !DILexicalBlock(scope: !774, file: !271, line: 242, column: 51)
!778 = !DILocation(line: 242, column: 51, scope: !777, atomGroup: 18, atomRank: 1)
!779 = !DILocation(line: 242, column: 66, scope: !774)
!780 = !DILocation(line: 242, column: 92, scope: !774)
!781 = !DILocation(line: 242, column: 96, scope: !774, atomGroup: 20, atomRank: 1)
!782 = !DILocation(line: 242, column: 121, scope: !774)
!783 = !DILocation(line: 242, column: 115, scope: !774)
!784 = !DILocation(line: 242, column: 100, scope: !774)
!785 = !DILocation(line: 242, column: 150, scope: !786, atomGroup: 21, atomRank: 1)
!786 = distinct !DILexicalBlock(scope: !774, file: !271, line: 242, column: 148)
!787 = !DILocation(line: 242, column: 166, scope: !786)
!788 = !DILocation(line: 242, column: 155, scope: !786)
!789 = !DILocation(line: 242, column: 175, scope: !786, atomGroup: 22, atomRank: 1)
!790 = !DILocation(line: 242, column: 186, scope: !786)
!791 = !DILocation(line: 243, column: 12, scope: !792)
!792 = distinct !DILexicalBlock(scope: !769, file: !271, line: 243, column: 6)
!793 = !DILocation(line: 243, column: 6, scope: !792, atomGroup: 24, atomRank: 2)
!794 = !DILocation(line: 243, column: 16, scope: !792, atomGroup: 24, atomRank: 1)
!795 = !DILocation(line: 243, column: 24, scope: !792)
!796 = !DILocation(line: 243, column: 28, scope: !792, atomGroup: 25, atomRank: 2)
!797 = !DILocation(line: 243, column: 16, scope: !792, atomGroup: 25, atomRank: 1)
!798 = distinct !{!798, !799, !800}
!799 = !DILocation(line: 241, column: 2, scope: !711)
!800 = !DILocation(line: 244, column: 2, scope: !711)
!801 = !DILocation(line: 241, column: 15, scope: !711, atomGroup: 385, atomRank: 2)
!802 = !DILocation(line: 242, column: 16, scope: !768, atomGroup: 387, atomRank: 2)
!803 = !DILocation(line: 242, column: 16, scope: !768, atomGroup: 387, atomRank: 1)
!804 = !DILocation(line: 243, column: 6, scope: !792, atomGroup: 388, atomRank: 2)
!805 = !DILocation(line: 243, column: 16, scope: !792, atomGroup: 388, atomRank: 1)
!806 = !DILocation(line: 243, column: 28, scope: !792, atomGroup: 389, atomRank: 2)
!807 = !DILocation(line: 243, column: 16, scope: !792, atomGroup: 389, atomRank: 1)
!808 = !DILocation(line: 245, column: 1, scope: !711, atomGroup: 29, atomRank: 1)
!809 = distinct !DISubprogram(name: "BtlObjMdl_FreeParts", scope: !271, file: !271, line: 249, type: !810, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !812, keyInstructions: true)
!810 = !DISubroutineType(types: !811)
!811 = !{!17, !391}
!812 = !{!813}
!813 = !DILocalVariable(name: "obj", arg: 1, scope: !809, file: !271, line: 249, type: !391)
!814 = !DILocation(line: 0, scope: !809)
!815 = !DILocation(line: 0, scope: !532, inlinedAt: !816)
!816 = distinct !DILocation(line: 251, column: 5, scope: !809)
!817 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !816, atomGroup: 186, atomRank: 1)
!818 = !DILocation(line: 202, column: 64, scope: !541, inlinedAt: !816)
!819 = !DILocation(line: 202, column: 83, scope: !541, inlinedAt: !816)
!820 = !DILocation(line: 202, column: 86, scope: !541, inlinedAt: !816, atomGroup: 4, atomRank: 2)
!821 = !DILocation(line: 202, column: 86, scope: !541, inlinedAt: !816, atomGroup: 4, atomRank: 1)
!822 = !DILocation(line: 202, column: 92, scope: !541, inlinedAt: !816)
!823 = !DILocation(line: 202, column: 58, scope: !542, inlinedAt: !816, atomGroup: 5, atomRank: 2)
!824 = !DILocation(line: 202, column: 52, scope: !542, inlinedAt: !816, atomGroup: 2, atomRank: 1)
!825 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !816, atomGroup: 3, atomRank: 1)
!826 = distinct !{!826, !827, !828}
!827 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !816)
!828 = !DILocation(line: 202, column: 147, scope: !532, inlinedAt: !816)
!829 = !DILocation(line: 253, column: 40, scope: !809)
!830 = !DILocation(line: 253, column: 12, scope: !809, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 253, column: 5, scope: !809, atomGroup: 1, atomRank: 1)
!832 = !DISubprogram(name: "BtlObjPoolE0_FreeList", scope: !271, file: !271, line: 57, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DISubroutineType(types: !834)
!834 = !{!17, !666}
!835 = distinct !DISubprogram(name: "BtlObjMdl_Init", scope: !271, file: !271, line: 257, type: !389, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !836, keyInstructions: true)
!836 = !{!837}
!837 = !DILocalVariable(name: "obj", arg: 1, scope: !835, file: !271, line: 257, type: !391)
!838 = !DILocation(line: 0, scope: !835)
!839 = !DILocation(line: 258, column: 5, scope: !835)
!840 = !DILocation(line: 259, column: 5, scope: !835)
!841 = !DILocation(line: 260, column: 5, scope: !835)
!842 = !DILocation(line: 261, column: 5, scope: !835)
!843 = !DILocation(line: 262, column: 5, scope: !835)
!844 = !DILocation(line: 263, column: 5, scope: !835)
!845 = !DILocation(line: 264, column: 5, scope: !835)
!846 = !DILocation(line: 265, column: 5, scope: !835)
!847 = !DILocation(line: 266, column: 5, scope: !835)
!848 = !DILocation(line: 267, column: 10, scope: !835)
!849 = !DILocation(line: 267, column: 16, scope: !835, atomGroup: 1, atomRank: 1)
!850 = !DILocation(line: 268, column: 1, scope: !835, atomGroup: 2, atomRank: 1)
!851 = !DISubprogram(name: "BtlObj_BindTables", scope: !271, file: !271, line: 61, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!852 = !DISubprogram(name: "BtlObj_InitFlags", scope: !271, file: !271, line: 62, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubprogram(name: "BtlObjXf_Reset", scope: !271, file: !271, line: 63, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubprogram(name: "BtlObjBody_Init", scope: !271, file: !271, line: 64, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!855 = !DISubprogram(name: "BtlObj_CreateFace", scope: !271, file: !271, line: 65, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = distinct !DISubprogram(name: "ObjShadow_Alloc", scope: !271, file: !271, line: 708, type: !389, scopeLine: 708, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !857, keyInstructions: true)
!857 = !{!858, !859, !864, !867}
!858 = !DILocalVariable(name: "obj", arg: 1, scope: !856, file: !271, line: 708, type: !391)
!859 = !DILocalVariable(name: "size", scope: !860, file: !271, line: 717, type: !17)
!860 = distinct !DILexicalBlock(scope: !861, file: !271, line: 712, column: 31)
!861 = distinct !DILexicalBlock(scope: !862, file: !271, line: 712, column: 13)
!862 = distinct !DILexicalBlock(scope: !863, file: !271, line: 709, column: 34)
!863 = distinct !DILexicalBlock(scope: !856, file: !271, line: 709, column: 9)
!864 = !DILocalVariable(name: "sh", scope: !860, file: !271, line: 718, type: !865)
!865 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !866, size: 32)
!866 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadow", file: !13, line: 163, baseType: !223)
!867 = !DILocalVariable(name: "work", scope: !860, file: !271, line: 719, type: !243)
!868 = !DILocation(line: 0, scope: !856)
!869 = !DILocation(line: 709, column: 14, scope: !863)
!870 = !DILocation(line: 709, column: 20, scope: !863)
!871 = !DILocation(line: 709, column: 20, scope: !863, atomGroup: 1, atomRank: 2)
!872 = !DILocation(line: 709, column: 20, scope: !863, atomGroup: 1, atomRank: 1)
!873 = !DILocation(line: 710, column: 23, scope: !862, atomGroup: 2, atomRank: 3)
!874 = !DILocation(line: 710, column: 23, scope: !862, atomGroup: 2, atomRank: 2)
!875 = !DILocation(line: 710, column: 14, scope: !862)
!876 = !DILocation(line: 710, column: 21, scope: !862, atomGroup: 2, atomRank: 1)
!877 = !DILocation(line: 712, column: 25, scope: !861, atomGroup: 3, atomRank: 2)
!878 = !DILocation(line: 712, column: 25, scope: !861, atomGroup: 3, atomRank: 1)
!879 = !DILocation(line: 0, scope: !880, inlinedAt: !888)
!880 = distinct !DISubprogram(name: "ObjShadow_CalcPacketWords", scope: !271, file: !271, line: 290, type: !496, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !881, keyInstructions: true)
!881 = !{!882, !883, !884, !885, !886, !887}
!882 = !DILocalVariable(name: "count", arg: 1, scope: !880, file: !271, line: 290, type: !17)
!883 = !DILocalVariable(name: "i", scope: !880, file: !271, line: 291, type: !17)
!884 = !DILocalVariable(name: "words", scope: !880, file: !271, line: 292, type: !17)
!885 = !DILocalVariable(name: "j", scope: !880, file: !271, line: 293, type: !17)
!886 = !DILocalVariable(name: "pad", scope: !880, file: !271, line: 294, type: !17)
!887 = !DILocalVariable(name: "k", scope: !880, file: !271, line: 295, type: !17)
!888 = distinct !DILocation(line: 717, column: 24, scope: !860)
!889 = !DILocation(line: 298, column: 15, scope: !890, inlinedAt: !888, atomGroup: 3, atomRank: 2)
!890 = distinct !DILexicalBlock(scope: !880, file: !271, line: 297, column: 8)
!891 = !DILocation(line: 300, column: 9, scope: !890, inlinedAt: !888)
!892 = !DILocation(line: 0, scope: !890, inlinedAt: !888)
!893 = !DILocation(line: 301, column: 19, scope: !894, inlinedAt: !888, atomGroup: 5, atomRank: 2)
!894 = distinct !DILexicalBlock(scope: !890, file: !271, line: 300, column: 12)
!895 = !DILocation(line: 302, column: 14, scope: !894, inlinedAt: !888, atomGroup: 6, atomRank: 2)
!896 = !DILocation(line: 303, column: 14, scope: !894, inlinedAt: !888, atomGroup: 7, atomRank: 2)
!897 = !DILocation(line: 304, column: 20, scope: !890, inlinedAt: !888, atomGroup: 8, atomRank: 2)
!898 = !DILocation(line: 304, column: 28, scope: !890, inlinedAt: !888, atomGroup: 8, atomRank: 1)
!899 = !DILocation(line: 304, column: 9, scope: !894, inlinedAt: !888, atomGroup: 9, atomRank: 1)
!900 = distinct !{!900, !891, !901}
!901 = !DILocation(line: 304, column: 37, scope: !890, inlinedAt: !888)
!902 = !DILocation(line: 305, column: 15, scope: !890, inlinedAt: !888, atomGroup: 10, atomRank: 2)
!903 = !DILocation(line: 306, column: 5, scope: !890, inlinedAt: !888, atomGroup: 12, atomRank: 1)
!904 = distinct !{!904, !905, !906}
!905 = !DILocation(line: 297, column: 5, scope: !880, inlinedAt: !888)
!906 = !DILocation(line: 306, column: 23, scope: !880, inlinedAt: !888)
!907 = !DILocation(line: 307, column: 17, scope: !880, inlinedAt: !888, atomGroup: 13, atomRank: 2)
!908 = !DILocation(line: 308, column: 13, scope: !909, inlinedAt: !888, atomGroup: 14, atomRank: 2)
!909 = distinct !DILexicalBlock(scope: !880, file: !271, line: 308, column: 9)
!910 = !DILocation(line: 308, column: 13, scope: !909, inlinedAt: !888, atomGroup: 14, atomRank: 1)
!911 = !DILocation(line: 309, column: 9, scope: !912, inlinedAt: !888)
!912 = distinct !DILexicalBlock(scope: !909, file: !271, line: 308, column: 19)
!913 = !DILocation(line: 313, column: 18, scope: !880, inlinedAt: !888, atomGroup: 22, atomRank: 2)
!914 = !DILocation(line: 305, column: 15, scope: !890, inlinedAt: !888, atomGroup: 10, atomRank: 1)
!915 = !DILocation(line: 0, scope: !860)
!916 = !DILocation(line: 718, column: 45, scope: !860, atomGroup: 5, atomRank: 3)
!917 = !DILocation(line: 718, column: 45, scope: !860, atomGroup: 5, atomRank: 2)
!918 = !DILocation(line: 719, column: 103, scope: !860)
!919 = !DILocation(line: 719, column: 99, scope: !860)
!920 = !DILocation(line: 719, column: 51, scope: !860, atomGroup: 6, atomRank: 3)
!921 = !DILocation(line: 719, column: 51, scope: !860, atomGroup: 6, atomRank: 2)
!922 = !DILocation(line: 721, column: 20, scope: !923, atomGroup: 7, atomRank: 2)
!923 = distinct !DILexicalBlock(scope: !860, file: !271, line: 721, column: 17)
!924 = !DILocation(line: 721, column: 25, scope: !923, atomGroup: 7, atomRank: 1)
!925 = !DILocation(line: 717, column: 56, scope: !860, atomGroup: 4, atomRank: 2)
!926 = !DILocation(line: 722, column: 21, scope: !927)
!927 = distinct !DILexicalBlock(scope: !923, file: !271, line: 721, column: 39)
!928 = !DILocation(line: 722, column: 26, scope: !927, atomGroup: 9, atomRank: 1)
!929 = !DILocation(line: 723, column: 58, scope: !927)
!930 = !DILocation(line: 723, column: 92, scope: !927)
!931 = !DILocation(line: 723, column: 100, scope: !927, atomGroup: 10, atomRank: 4)
!932 = !DILocation(line: 723, column: 32, scope: !927, atomGroup: 10, atomRank: 2)
!933 = !DILocation(line: 723, column: 30, scope: !927, atomGroup: 10, atomRank: 1)
!934 = !DILocation(line: 724, column: 76, scope: !927)
!935 = !DILocation(line: 724, column: 83, scope: !927)
!936 = !DILocation(line: 724, column: 91, scope: !927, atomGroup: 11, atomRank: 3)
!937 = !DILocation(line: 724, column: 32, scope: !927, atomGroup: 11, atomRank: 2)
!938 = !DILocation(line: 724, column: 17, scope: !927)
!939 = !DILocation(line: 724, column: 30, scope: !927, atomGroup: 11, atomRank: 1)
!940 = !DILocation(line: 725, column: 29, scope: !927, atomGroup: 12, atomRank: 1)
!941 = !DILocation(line: 726, column: 13, scope: !927)
!942 = !DILocation(line: 730, column: 1, scope: !856, atomGroup: 13, atomRank: 1)
!943 = !DISubprogram(name: "BtlObjAnim_Init", scope: !271, file: !271, line: 67, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!944 = distinct !DISubprogram(name: "BtlObjMdl_Create", scope: !271, file: !271, line: 271, type: !945, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !947, keyInstructions: true)
!945 = !DISubroutineType(types: !946)
!946 = !{null, !17, !391, !292}
!947 = !{!948, !949, !950}
!948 = !DILocalVariable(name: "type", arg: 1, scope: !944, file: !271, line: 271, type: !17)
!949 = !DILocalVariable(name: "obj", arg: 2, scope: !944, file: !271, line: 271, type: !391)
!950 = !DILocalVariable(name: "res", arg: 3, scope: !944, file: !271, line: 271, type: !292)
!951 = !DILocation(line: 0, scope: !944)
!952 = !DILocation(line: 272, column: 5, scope: !944)
!953 = !DILocation(line: 273, column: 15, scope: !944, atomGroup: 1, atomRank: 1)
!954 = !DILocation(line: 274, column: 16, scope: !944, atomGroup: 2, atomRank: 2)
!955 = !DILocation(line: 274, column: 10, scope: !944)
!956 = !DILocation(line: 274, column: 14, scope: !944, atomGroup: 2, atomRank: 1)
!957 = !DILocation(line: 0, scope: !835, inlinedAt: !958)
!958 = distinct !DILocation(line: 275, column: 5, scope: !944)
!959 = !DILocation(line: 258, column: 5, scope: !835, inlinedAt: !958)
!960 = !DILocation(line: 259, column: 5, scope: !835, inlinedAt: !958)
!961 = !DILocation(line: 260, column: 5, scope: !835, inlinedAt: !958)
!962 = !DILocation(line: 261, column: 5, scope: !835, inlinedAt: !958)
!963 = !DILocation(line: 262, column: 5, scope: !835, inlinedAt: !958)
!964 = !DILocation(line: 263, column: 5, scope: !835, inlinedAt: !958)
!965 = !DILocation(line: 264, column: 5, scope: !835, inlinedAt: !958)
!966 = !DILocation(line: 265, column: 5, scope: !835, inlinedAt: !958)
!967 = !DILocation(line: 266, column: 5, scope: !835, inlinedAt: !958)
!968 = !DILocation(line: 267, column: 10, scope: !835, inlinedAt: !958)
!969 = !DILocation(line: 267, column: 16, scope: !835, inlinedAt: !958, atomGroup: 1, atomRank: 1)
!970 = !DILocation(line: 276, column: 1, scope: !944, atomGroup: 3, atomRank: 1)
!971 = distinct !DISubprogram(name: "BtlObjMdl_Destroy", scope: !271, file: !271, line: 279, type: !389, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !972, keyInstructions: true)
!972 = !{!973}
!973 = !DILocalVariable(name: "obj", arg: 1, scope: !971, file: !271, line: 279, type: !391)
!974 = !DILocation(line: 0, scope: !971)
!975 = !DILocation(line: 280, column: 14, scope: !976)
!976 = distinct !DILexicalBlock(scope: !971, file: !271, line: 280, column: 9)
!977 = !DILocation(line: 280, column: 20, scope: !976, atomGroup: 1, atomRank: 2)
!978 = !DILocation(line: 280, column: 20, scope: !976, atomGroup: 1, atomRank: 1)
!979 = !DILocation(line: 281, column: 36, scope: !980)
!980 = distinct !DILexicalBlock(scope: !976, file: !271, line: 280, column: 26)
!981 = !DILocation(line: 281, column: 43, scope: !980)
!982 = !DILocation(line: 281, column: 9, scope: !980)
!983 = !DILocation(line: 0, scope: !809, inlinedAt: !984)
!984 = distinct !DILocation(line: 282, column: 9, scope: !980)
!985 = !DILocation(line: 0, scope: !532, inlinedAt: !986)
!986 = distinct !DILocation(line: 251, column: 5, scope: !809, inlinedAt: !984)
!987 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !986, atomGroup: 186, atomRank: 1)
!988 = !DILocation(line: 202, column: 64, scope: !541, inlinedAt: !986)
!989 = !DILocation(line: 202, column: 83, scope: !541, inlinedAt: !986)
!990 = !DILocation(line: 202, column: 86, scope: !541, inlinedAt: !986, atomGroup: 4, atomRank: 2)
!991 = !DILocation(line: 202, column: 86, scope: !541, inlinedAt: !986, atomGroup: 4, atomRank: 1)
!992 = !DILocation(line: 202, column: 92, scope: !541, inlinedAt: !986)
!993 = !DILocation(line: 202, column: 58, scope: !542, inlinedAt: !986, atomGroup: 5, atomRank: 2)
!994 = !DILocation(line: 202, column: 52, scope: !542, inlinedAt: !986, atomGroup: 2, atomRank: 1)
!995 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !986, atomGroup: 3, atomRank: 1)
!996 = distinct !{!996, !997, !998}
!997 = !DILocation(line: 202, column: 43, scope: !532, inlinedAt: !986)
!998 = !DILocation(line: 202, column: 147, scope: !532, inlinedAt: !986)
!999 = !DILocation(line: 253, column: 40, scope: !809, inlinedAt: !984)
!1000 = !DILocation(line: 253, column: 12, scope: !809, inlinedAt: !984, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 283, column: 9, scope: !980)
!1002 = !DILocalVariable(name: "obj", arg: 1, scope: !1003, file: !271, line: 733, type: !391)
!1003 = distinct !DISubprogram(name: "ObjShadow_Free", scope: !271, file: !271, line: 733, type: !389, scopeLine: 733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1004, keyInstructions: true)
!1004 = !{!1002}
!1005 = !DILocation(line: 0, scope: !1003, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 284, column: 9, scope: !980)
!1007 = !DILocation(line: 734, column: 14, scope: !1008, inlinedAt: !1006)
!1008 = distinct !DILexicalBlock(scope: !1003, file: !271, line: 734, column: 9)
!1009 = !DILocation(line: 734, column: 21, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 2)
!1010 = !DILocation(line: 734, column: 21, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 1)
!1011 = !DILocation(line: 735, column: 26, scope: !1012, inlinedAt: !1006)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !271, line: 734, column: 27)
!1013 = !DILocation(line: 735, column: 9, scope: !1012, inlinedAt: !1006)
!1014 = !DILocation(line: 736, column: 5, scope: !1012, inlinedAt: !1006)
!1015 = !DILocation(line: 285, column: 9, scope: !980)
!1016 = !DILocation(line: 286, column: 5, scope: !980)
!1017 = !DILocation(line: 287, column: 1, scope: !971, atomGroup: 2, atomRank: 1)
!1018 = !DISubprogram(name: "BtlObjVis_FreeBit", scope: !271, file: !271, line: 52, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{null, !17}
!1021 = !DISubprogram(name: "BtlObj_FreeFace", scope: !271, file: !271, line: 66, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DILocation(line: 0, scope: !1003)
!1023 = !DILocation(line: 734, column: 14, scope: !1008)
!1024 = !DILocation(line: 734, column: 21, scope: !1008, atomGroup: 1, atomRank: 2)
!1025 = !DILocation(line: 734, column: 21, scope: !1008, atomGroup: 1, atomRank: 1)
!1026 = !DILocation(line: 735, column: 26, scope: !1012)
!1027 = !DILocation(line: 735, column: 9, scope: !1012)
!1028 = !DILocation(line: 736, column: 5, scope: !1012)
!1029 = !DILocation(line: 737, column: 1, scope: !1003, atomGroup: 2, atomRank: 1)
!1030 = !DILocation(line: 0, scope: !880)
!1031 = !DILocation(line: 297, column: 5, scope: !880)
!1032 = !DILocation(line: 298, column: 15, scope: !890, atomGroup: 3, atomRank: 2)
!1033 = !DILocation(line: 300, column: 9, scope: !890)
!1034 = !DILocation(line: 0, scope: !890)
!1035 = !DILocation(line: 301, column: 19, scope: !894, atomGroup: 5, atomRank: 2)
!1036 = !DILocation(line: 302, column: 14, scope: !894, atomGroup: 6, atomRank: 2)
!1037 = !DILocation(line: 303, column: 14, scope: !894, atomGroup: 7, atomRank: 2)
!1038 = !DILocation(line: 304, column: 20, scope: !890, atomGroup: 8, atomRank: 2)
!1039 = !DILocation(line: 304, column: 28, scope: !890, atomGroup: 8, atomRank: 1)
!1040 = !DILocation(line: 304, column: 9, scope: !894, atomGroup: 9, atomRank: 1)
!1041 = distinct !{!1041, !1033, !1042}
!1042 = !DILocation(line: 304, column: 37, scope: !890)
!1043 = !DILocation(line: 305, column: 15, scope: !890, atomGroup: 10, atomRank: 2)
!1044 = !DILocation(line: 306, column: 5, scope: !890, atomGroup: 12, atomRank: 1)
!1045 = distinct !{!1045, !1031, !1046}
!1046 = !DILocation(line: 306, column: 23, scope: !880)
!1047 = !DILocation(line: 307, column: 17, scope: !880, atomGroup: 13, atomRank: 2)
!1048 = !DILocation(line: 308, column: 13, scope: !909, atomGroup: 14, atomRank: 2)
!1049 = !DILocation(line: 308, column: 13, scope: !909, atomGroup: 14, atomRank: 1)
!1050 = !DILocation(line: 309, column: 9, scope: !912)
!1051 = !DILocation(line: 313, column: 18, scope: !880, atomGroup: 22, atomRank: 2)
!1052 = !DILocation(line: 305, column: 15, scope: !890, atomGroup: 10, atomRank: 1)
!1053 = !DILocation(line: 313, column: 5, scope: !880, atomGroup: 22, atomRank: 1)
!1054 = distinct !DISubprogram(name: "ObjShadow_BuildPacket", scope: !271, file: !271, line: 345, type: !1055, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1060, keyInstructions: true)
!1055 = !DISubroutineType(types: !1056)
!1056 = !{!17, !1057, !17, !1058, !1059}
!1057 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!1058 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !229, size: 64)
!1059 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 64)
!1060 = !{!1061, !1062, !1063, !1064, !1065, !1066, !1067, !1068, !1069, !1070, !1071, !1072, !1073}
!1061 = !DILocalVariable(name: "pkt", arg: 1, scope: !1054, file: !271, line: 345, type: !1057)
!1062 = !DILocalVariable(name: "count", arg: 2, scope: !1054, file: !271, line: 345, type: !17)
!1063 = !DILocalVariable(name: "tris", arg: 3, scope: !1054, file: !271, line: 345, type: !1058)
!1064 = !DILocalVariable(name: "color", arg: 4, scope: !1054, file: !271, line: 345, type: !1059)
!1065 = !DILocalVariable(name: "p", scope: !1054, file: !271, line: 346, type: !130)
!1066 = !DILocalVariable(name: "f", scope: !1054, file: !271, line: 347, type: !266)
!1067 = !DILocalVariable(name: "tag", scope: !1054, file: !271, line: 348, type: !130)
!1068 = !DILocalVariable(name: "i", scope: !1054, file: !271, line: 349, type: !17)
!1069 = !DILocalVariable(name: "j", scope: !1054, file: !271, line: 350, type: !17)
!1070 = !DILocalVariable(name: "k", scope: !1054, file: !271, line: 351, type: !17)
!1071 = !DILocalVariable(name: "pad", scope: !1054, file: !271, line: 352, type: !17)
!1072 = !DILocalVariable(name: "n", scope: !1054, file: !271, line: 353, type: !17)
!1073 = !DILocalVariable(name: "ret", scope: !1054, file: !271, line: 354, type: !17)
!1074 = !DILocation(line: 0, scope: !1054)
!1075 = !DILocation(line: 356, column: 12, scope: !1054, atomGroup: 1, atomRank: 1)
!1076 = !DILocation(line: 357, column: 5, scope: !1054)
!1077 = !DILocation(line: 357, column: 12, scope: !1054, atomGroup: 2, atomRank: 1)
!1078 = !DILocation(line: 358, column: 5, scope: !1054)
!1079 = !DILocation(line: 358, column: 12, scope: !1054, atomGroup: 3, atomRank: 1)
!1080 = !DILocation(line: 359, column: 5, scope: !1054)
!1081 = !DILocation(line: 359, column: 12, scope: !1054, atomGroup: 4, atomRank: 1)
!1082 = !DILocation(line: 360, column: 5, scope: !1054)
!1083 = !DILocation(line: 360, column: 12, scope: !1054, atomGroup: 5, atomRank: 1)
!1084 = !DILocation(line: 361, column: 5, scope: !1054)
!1085 = !DILocation(line: 361, column: 12, scope: !1054, atomGroup: 6, atomRank: 1)
!1086 = !DILocation(line: 362, column: 5, scope: !1054)
!1087 = !DILocation(line: 362, column: 12, scope: !1054, atomGroup: 7, atomRank: 1)
!1088 = !DILocation(line: 363, column: 5, scope: !1054)
!1089 = !DILocation(line: 363, column: 12, scope: !1054, atomGroup: 8, atomRank: 1)
!1090 = !DILocation(line: 364, column: 13, scope: !1054, atomGroup: 9, atomRank: 3)
!1091 = !DILocation(line: 364, column: 9, scope: !1054, atomGroup: 9, atomRank: 2)
!1092 = !DILocation(line: 366, column: 5, scope: !1054)
!1093 = !DILocation(line: 367, column: 11, scope: !1094, atomGroup: 12, atomRank: 2)
!1094 = distinct !DILexicalBlock(scope: !1054, file: !271, line: 366, column: 8)
!1095 = !DILocation(line: 367, column: 14, scope: !1094, atomGroup: 11, atomRank: 1)
!1096 = !DILocation(line: 368, column: 11, scope: !1094, atomGroup: 14, atomRank: 2)
!1097 = !DILocation(line: 368, column: 14, scope: !1094, atomGroup: 13, atomRank: 1)
!1098 = !DILocation(line: 369, column: 11, scope: !1094, atomGroup: 16, atomRank: 2)
!1099 = !DILocation(line: 369, column: 14, scope: !1094, atomGroup: 15, atomRank: 1)
!1100 = !DILocation(line: 370, column: 11, scope: !1094, atomGroup: 18, atomRank: 2)
!1101 = !DILocation(line: 370, column: 14, scope: !1094, atomGroup: 17, atomRank: 1)
!1102 = !DILocation(line: 371, column: 11, scope: !1094, atomGroup: 20, atomRank: 2)
!1103 = !DILocation(line: 371, column: 14, scope: !1094, atomGroup: 19, atomRank: 1)
!1104 = !DILocation(line: 372, column: 11, scope: !1094, atomGroup: 22, atomRank: 2)
!1105 = !DILocation(line: 372, column: 14, scope: !1094, atomGroup: 21, atomRank: 1)
!1106 = !DILocation(line: 373, column: 11, scope: !1094, atomGroup: 24, atomRank: 2)
!1107 = !DILocation(line: 373, column: 14, scope: !1094, atomGroup: 23, atomRank: 1)
!1108 = !DILocation(line: 374, column: 11, scope: !1094, atomGroup: 26, atomRank: 2)
!1109 = !DILocation(line: 374, column: 14, scope: !1094, atomGroup: 25, atomRank: 1)
!1110 = !DILocation(line: 375, column: 11, scope: !1094, atomGroup: 28, atomRank: 2)
!1111 = !DILocation(line: 375, column: 14, scope: !1094, atomGroup: 27, atomRank: 1)
!1112 = !DILocation(line: 377, column: 11, scope: !1094, atomGroup: 31, atomRank: 2)
!1113 = !DILocation(line: 377, column: 14, scope: !1094, atomGroup: 30, atomRank: 1)
!1114 = !DILocation(line: 378, column: 11, scope: !1094, atomGroup: 33, atomRank: 2)
!1115 = !DILocation(line: 378, column: 14, scope: !1094, atomGroup: 32, atomRank: 1)
!1116 = !DILocation(line: 379, column: 11, scope: !1094, atomGroup: 35, atomRank: 2)
!1117 = !DILocation(line: 379, column: 14, scope: !1094, atomGroup: 34, atomRank: 1)
!1118 = !DILocation(line: 380, column: 11, scope: !1094, atomGroup: 37, atomRank: 2)
!1119 = !DILocation(line: 380, column: 14, scope: !1094, atomGroup: 36, atomRank: 1)
!1120 = !DILocation(line: 381, column: 11, scope: !1094, atomGroup: 39, atomRank: 2)
!1121 = !DILocation(line: 381, column: 14, scope: !1094, atomGroup: 38, atomRank: 1)
!1122 = !DILocation(line: 384, column: 9, scope: !1094)
!1123 = !DILocation(line: 382, column: 11, scope: !1094, atomGroup: 40, atomRank: 1)
!1124 = !DILocation(line: 0, scope: !1094)
!1125 = !DILocation(line: 386, column: 37, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1127, file: !271, line: 385, column: 37)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !271, line: 385, column: 13)
!1128 = distinct !DILexicalBlock(scope: !1094, file: !271, line: 384, column: 12)
!1129 = !DILocation(line: 386, column: 56, scope: !1126)
!1130 = !DILocation(line: 386, column: 58, scope: !1126)
!1131 = !DILocation(line: 386, column: 39, scope: !1126, atomGroup: 45, atomRank: 2)
!1132 = !DILocation(line: 386, column: 19, scope: !1126, atomGroup: 46, atomRank: 2)
!1133 = !DILocation(line: 386, column: 22, scope: !1126, atomGroup: 45, atomRank: 1)
!1134 = !DILocation(line: 387, column: 37, scope: !1126)
!1135 = !DILocation(line: 387, column: 56, scope: !1126)
!1136 = !DILocation(line: 387, column: 58, scope: !1126)
!1137 = !DILocation(line: 387, column: 39, scope: !1126, atomGroup: 47, atomRank: 2)
!1138 = !DILocation(line: 387, column: 19, scope: !1126, atomGroup: 48, atomRank: 2)
!1139 = !DILocation(line: 387, column: 22, scope: !1126, atomGroup: 47, atomRank: 1)
!1140 = !DILocation(line: 388, column: 37, scope: !1126)
!1141 = !DILocation(line: 388, column: 56, scope: !1126)
!1142 = !DILocation(line: 388, column: 58, scope: !1126)
!1143 = !DILocation(line: 388, column: 39, scope: !1126, atomGroup: 49, atomRank: 2)
!1144 = !DILocation(line: 388, column: 19, scope: !1126, atomGroup: 50, atomRank: 2)
!1145 = !DILocation(line: 388, column: 22, scope: !1126, atomGroup: 49, atomRank: 1)
!1146 = !DILocation(line: 0, scope: !1147)
!1147 = distinct !DILexicalBlock(scope: !1148, file: !271, line: 391, column: 25)
!1148 = distinct !DILexicalBlock(scope: !1149, file: !271, line: 390, column: 28)
!1149 = distinct !DILexicalBlock(scope: !1126, file: !271, line: 390, column: 21)
!1150 = !DILocation(line: 408, column: 39, scope: !1126, atomGroup: 69, atomRank: 2)
!1151 = !DILocation(line: 408, column: 17, scope: !1126)
!1152 = !DILocation(line: 408, column: 22, scope: !1126, atomGroup: 69, atomRank: 1)
!1153 = !DILocation(line: 409, column: 17, scope: !1126)
!1154 = !DILocation(line: 409, column: 22, scope: !1126, atomGroup: 70, atomRank: 1)
!1155 = !DILocation(line: 410, column: 24, scope: !1126, atomGroup: 71, atomRank: 2)
!1156 = !DILocation(line: 410, column: 17, scope: !1126)
!1157 = !DILocation(line: 410, column: 22, scope: !1126, atomGroup: 71, atomRank: 1)
!1158 = !DILocation(line: 411, column: 24, scope: !1126, atomGroup: 72, atomRank: 2)
!1159 = !DILocation(line: 411, column: 17, scope: !1126)
!1160 = !DILocation(line: 411, column: 22, scope: !1126, atomGroup: 72, atomRank: 1)
!1161 = !DILocation(line: 412, column: 24, scope: !1126, atomGroup: 73, atomRank: 2)
!1162 = !DILocation(line: 412, column: 17, scope: !1126)
!1163 = !DILocation(line: 412, column: 22, scope: !1126, atomGroup: 73, atomRank: 1)
!1164 = !DILocation(line: 413, column: 24, scope: !1126, atomGroup: 74, atomRank: 2)
!1165 = !DILocation(line: 413, column: 17, scope: !1126)
!1166 = !DILocation(line: 413, column: 22, scope: !1126, atomGroup: 74, atomRank: 1)
!1167 = !DILocation(line: 414, column: 17, scope: !1126)
!1168 = !DILocation(line: 414, column: 22, scope: !1126, atomGroup: 75, atomRank: 1)
!1169 = !DILocation(line: 415, column: 17, scope: !1126)
!1170 = !DILocation(line: 415, column: 22, scope: !1126, atomGroup: 76, atomRank: 1)
!1171 = !DILocation(line: 416, column: 17, scope: !1126)
!1172 = !DILocation(line: 416, column: 23, scope: !1126, atomGroup: 77, atomRank: 1)
!1173 = !DILocation(line: 417, column: 17, scope: !1126)
!1174 = !DILocation(line: 417, column: 23, scope: !1126, atomGroup: 78, atomRank: 1)
!1175 = !DILocation(line: 418, column: 19, scope: !1126, atomGroup: 79, atomRank: 2)
!1176 = !DILocation(line: 386, column: 24, scope: !1126)
!1177 = !DILocation(line: 386, column: 39, scope: !1126, atomGroup: 199, atomRank: 2)
!1178 = !DILocation(line: 386, column: 19, scope: !1126, atomGroup: 200, atomRank: 2)
!1179 = !DILocation(line: 386, column: 22, scope: !1126, atomGroup: 199, atomRank: 1)
!1180 = !DILocation(line: 387, column: 39, scope: !1126, atomGroup: 201, atomRank: 2)
!1181 = !DILocation(line: 387, column: 19, scope: !1126, atomGroup: 202, atomRank: 2)
!1182 = !DILocation(line: 387, column: 22, scope: !1126, atomGroup: 201, atomRank: 1)
!1183 = !DILocation(line: 388, column: 39, scope: !1126, atomGroup: 203, atomRank: 2)
!1184 = !DILocation(line: 388, column: 19, scope: !1126, atomGroup: 204, atomRank: 2)
!1185 = !DILocation(line: 388, column: 22, scope: !1126, atomGroup: 203, atomRank: 1)
!1186 = !DILocation(line: 391, column: 27, scope: !1147, atomGroup: 206, atomRank: 1)
!1187 = !DILocation(line: 408, column: 39, scope: !1126, atomGroup: 219, atomRank: 2)
!1188 = !DILocation(line: 408, column: 22, scope: !1126, atomGroup: 219, atomRank: 1)
!1189 = !DILocation(line: 409, column: 22, scope: !1126, atomGroup: 220, atomRank: 1)
!1190 = !DILocation(line: 410, column: 24, scope: !1126, atomGroup: 221, atomRank: 2)
!1191 = !DILocation(line: 410, column: 22, scope: !1126, atomGroup: 221, atomRank: 1)
!1192 = !DILocation(line: 411, column: 24, scope: !1126, atomGroup: 222, atomRank: 2)
!1193 = !DILocation(line: 411, column: 22, scope: !1126, atomGroup: 222, atomRank: 1)
!1194 = !DILocation(line: 412, column: 24, scope: !1126, atomGroup: 223, atomRank: 2)
!1195 = !DILocation(line: 412, column: 22, scope: !1126, atomGroup: 223, atomRank: 1)
!1196 = !DILocation(line: 413, column: 24, scope: !1126, atomGroup: 224, atomRank: 2)
!1197 = !DILocation(line: 413, column: 22, scope: !1126, atomGroup: 224, atomRank: 1)
!1198 = !DILocation(line: 414, column: 22, scope: !1126, atomGroup: 225, atomRank: 1)
!1199 = !DILocation(line: 415, column: 22, scope: !1126, atomGroup: 226, atomRank: 1)
!1200 = !DILocation(line: 416, column: 23, scope: !1126, atomGroup: 227, atomRank: 1)
!1201 = !DILocation(line: 417, column: 23, scope: !1126, atomGroup: 228, atomRank: 1)
!1202 = !DILocation(line: 418, column: 19, scope: !1126, atomGroup: 229, atomRank: 2)
!1203 = !DILocation(line: 386, column: 39, scope: !1126, atomGroup: 233, atomRank: 2)
!1204 = !DILocation(line: 386, column: 19, scope: !1126, atomGroup: 234, atomRank: 2)
!1205 = !DILocation(line: 386, column: 22, scope: !1126, atomGroup: 233, atomRank: 1)
!1206 = !DILocation(line: 387, column: 39, scope: !1126, atomGroup: 235, atomRank: 2)
!1207 = !DILocation(line: 387, column: 19, scope: !1126, atomGroup: 236, atomRank: 2)
!1208 = !DILocation(line: 387, column: 22, scope: !1126, atomGroup: 235, atomRank: 1)
!1209 = !DILocation(line: 388, column: 39, scope: !1126, atomGroup: 237, atomRank: 2)
!1210 = !DILocation(line: 388, column: 22, scope: !1126, atomGroup: 237, atomRank: 1)
!1211 = !DILocation(line: 388, column: 19, scope: !1126, atomGroup: 238, atomRank: 2)
!1212 = !DILocation(line: 403, column: 23, scope: !1213, atomGroup: 249, atomRank: 2)
!1213 = distinct !DILexicalBlock(scope: !1149, file: !271, line: 402, column: 24)
!1214 = !DILocation(line: 403, column: 26, scope: !1213, atomGroup: 250, atomRank: 1)
!1215 = !DILocation(line: 405, column: 43, scope: !1213, atomGroup: 251, atomRank: 2)
!1216 = !DILocation(line: 405, column: 26, scope: !1213, atomGroup: 251, atomRank: 1)
!1217 = !DILocation(line: 406, column: 43, scope: !1213, atomGroup: 252, atomRank: 2)
!1218 = !DILocation(line: 406, column: 21, scope: !1213)
!1219 = !DILocation(line: 406, column: 26, scope: !1213, atomGroup: 252, atomRank: 1)
!1220 = !DILocation(line: 408, column: 39, scope: !1126, atomGroup: 253, atomRank: 2)
!1221 = !DILocation(line: 408, column: 22, scope: !1126, atomGroup: 253, atomRank: 1)
!1222 = !DILocation(line: 409, column: 22, scope: !1126, atomGroup: 254, atomRank: 1)
!1223 = !DILocation(line: 410, column: 24, scope: !1126, atomGroup: 255, atomRank: 2)
!1224 = !DILocation(line: 410, column: 22, scope: !1126, atomGroup: 255, atomRank: 1)
!1225 = !DILocation(line: 411, column: 24, scope: !1126, atomGroup: 256, atomRank: 2)
!1226 = !DILocation(line: 411, column: 22, scope: !1126, atomGroup: 256, atomRank: 1)
!1227 = !DILocation(line: 412, column: 24, scope: !1126, atomGroup: 257, atomRank: 2)
!1228 = !DILocation(line: 412, column: 22, scope: !1126, atomGroup: 257, atomRank: 1)
!1229 = !DILocation(line: 413, column: 24, scope: !1126, atomGroup: 258, atomRank: 2)
!1230 = !DILocation(line: 413, column: 22, scope: !1126, atomGroup: 258, atomRank: 1)
!1231 = !DILocation(line: 414, column: 22, scope: !1126, atomGroup: 259, atomRank: 1)
!1232 = !DILocation(line: 415, column: 22, scope: !1126, atomGroup: 260, atomRank: 1)
!1233 = !DILocation(line: 416, column: 23, scope: !1126, atomGroup: 261, atomRank: 1)
!1234 = !DILocation(line: 417, column: 23, scope: !1126, atomGroup: 262, atomRank: 1)
!1235 = !DILocation(line: 418, column: 19, scope: !1126, atomGroup: 263, atomRank: 2)
!1236 = !DILocation(line: 420, column: 14, scope: !1128, atomGroup: 82, atomRank: 2)
!1237 = !DILocation(line: 421, column: 14, scope: !1128, atomGroup: 83, atomRank: 2)
!1238 = !DILocation(line: 422, column: 20, scope: !1094, atomGroup: 84, atomRank: 2)
!1239 = !DILocation(line: 422, column: 28, scope: !1094, atomGroup: 84, atomRank: 1)
!1240 = !DILocation(line: 422, column: 9, scope: !1128, atomGroup: 85, atomRank: 1)
!1241 = distinct !{!1241, !1122, !1242}
!1242 = !DILocation(line: 422, column: 37, scope: !1094)
!1243 = !DILocation(line: 424, column: 15, scope: !1094, atomGroup: 87, atomRank: 2)
!1244 = !DILocation(line: 425, column: 20, scope: !1094, atomGroup: 88, atomRank: 2)
!1245 = !DILocation(line: 425, column: 16, scope: !1094, atomGroup: 88, atomRank: 1)
!1246 = !DILocation(line: 426, column: 21, scope: !1094)
!1247 = !DILocation(line: 426, column: 28, scope: !1094, atomGroup: 89, atomRank: 2)
!1248 = !DILocation(line: 426, column: 16, scope: !1094, atomGroup: 89, atomRank: 1)
!1249 = !DILocation(line: 427, column: 11, scope: !1094, atomGroup: 91, atomRank: 2)
!1250 = !DILocation(line: 427, column: 14, scope: !1094, atomGroup: 90, atomRank: 1)
!1251 = !DILocation(line: 428, column: 5, scope: !1094, atomGroup: 93, atomRank: 1)
!1252 = distinct !{!1252, !1092, !1253}
!1253 = !DILocation(line: 428, column: 23, scope: !1054)
!1254 = !DILocation(line: 429, column: 11, scope: !1054)
!1255 = !DILocation(line: 429, column: 11, scope: !1054, atomGroup: 94, atomRank: 3)
!1256 = !DILocation(line: 429, column: 9, scope: !1054, atomGroup: 94, atomRank: 2)
!1257 = !DILocation(line: 430, column: 13, scope: !1054, atomGroup: 95, atomRank: 2)
!1258 = !DILocation(line: 431, column: 13, scope: !1259, atomGroup: 96, atomRank: 2)
!1259 = distinct !DILexicalBlock(scope: !1054, file: !271, line: 431, column: 9)
!1260 = !DILocation(line: 431, column: 13, scope: !1259, atomGroup: 96, atomRank: 1)
!1261 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 102, atomRank: 2)
!1262 = distinct !DILexicalBlock(scope: !1263, file: !271, line: 433, column: 35)
!1263 = distinct !DILexicalBlock(scope: !1264, file: !271, line: 433, column: 9)
!1264 = distinct !DILexicalBlock(scope: !1259, file: !271, line: 431, column: 19)
!1265 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 101, atomRank: 1)
!1266 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 99, atomRank: 1)
!1267 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 100, atomRank: 1)
!1268 = distinct !{!1268, !1269, !1270}
!1269 = !DILocation(line: 433, column: 9, scope: !1264)
!1270 = !DILocation(line: 435, column: 9, scope: !1264)
!1271 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 390, atomRank: 2)
!1272 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 391, atomRank: 1)
!1273 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 393, atomRank: 1)
!1274 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 394, atomRank: 1)
!1275 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 395, atomRank: 2)
!1276 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 396, atomRank: 1)
!1277 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 398, atomRank: 1)
!1278 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 399, atomRank: 1)
!1279 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 401, atomRank: 1)
!1280 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 400, atomRank: 2)
!1281 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 405, atomRank: 2)
!1282 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 406, atomRank: 1)
!1283 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 408, atomRank: 1)
!1284 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 409, atomRank: 1)
!1285 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 410, atomRank: 2)
!1286 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 411, atomRank: 1)
!1287 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 413, atomRank: 1)
!1288 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 414, atomRank: 1)
!1289 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 415, atomRank: 2)
!1290 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 416, atomRank: 1)
!1291 = !DILocation(line: 433, column: 23, scope: !1263, atomGroup: 418, atomRank: 1)
!1292 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 419, atomRank: 1)
!1293 = !DILocation(line: 434, column: 15, scope: !1262, atomGroup: 420, atomRank: 2)
!1294 = !DILocation(line: 434, column: 18, scope: !1262, atomGroup: 421, atomRank: 1)
!1295 = !DILocation(line: 433, column: 9, scope: !1264, atomGroup: 424, atomRank: 1)
!1296 = !DILocation(line: 427, column: 11, scope: !1094, atomGroup: 91, atomRank: 1)
!1297 = !DILocation(line: 438, column: 7, scope: !1054, atomGroup: 107, atomRank: 2)
!1298 = !DILocation(line: 438, column: 10, scope: !1054, atomGroup: 106, atomRank: 1)
!1299 = !DILocation(line: 439, column: 7, scope: !1054, atomGroup: 109, atomRank: 2)
!1300 = !DILocation(line: 439, column: 10, scope: !1054, atomGroup: 108, atomRank: 1)
!1301 = !DILocation(line: 440, column: 7, scope: !1054, atomGroup: 111, atomRank: 2)
!1302 = !DILocation(line: 440, column: 10, scope: !1054, atomGroup: 110, atomRank: 1)
!1303 = !DILocation(line: 441, column: 7, scope: !1054, atomGroup: 113, atomRank: 2)
!1304 = !DILocation(line: 441, column: 10, scope: !1054, atomGroup: 112, atomRank: 1)
!1305 = !DILocation(line: 442, column: 17, scope: !1054)
!1306 = !DILocation(line: 442, column: 24, scope: !1054)
!1307 = !DILocation(line: 442, column: 14, scope: !1054, atomGroup: 114, atomRank: 2)
!1308 = !DILocation(line: 442, column: 12, scope: !1054, atomGroup: 114, atomRank: 1)
!1309 = !DILocation(line: 443, column: 5, scope: !1054, atomGroup: 116, atomRank: 1)
!1310 = distinct !DISubprogram(name: "ObjShadow_MakePlaneMtx", scope: !271, file: !271, line: 451, type: !1311, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1315, keyInstructions: true)
!1311 = !DISubroutineType(types: !1312)
!1312 = !{null, !1313, !1314, !1314, !177}
!1313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 64)
!1314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!1315 = !{!1316, !1317, !1318, !1319, !1320, !1321, !1322, !1323, !1324, !1325, !1326, !1327}
!1316 = !DILocalVariable(name: "out", arg: 1, scope: !1310, file: !271, line: 451, type: !1313)
!1317 = !DILocalVariable(name: "plane", arg: 2, scope: !1310, file: !271, line: 451, type: !1314)
!1318 = !DILocalVariable(name: "light", arg: 3, scope: !1310, file: !271, line: 451, type: !1314)
!1319 = !DILocalVariable(name: "bias", arg: 4, scope: !1310, file: !271, line: 451, type: !177)
!1320 = !DILocalVariable(name: "l", scope: !1310, file: !271, line: 452, type: !141)
!1321 = !DILocalVariable(name: "lx", scope: !1310, file: !271, line: 453, type: !177)
!1322 = !DILocalVariable(name: "ly", scope: !1310, file: !271, line: 453, type: !177)
!1323 = !DILocalVariable(name: "lz", scope: !1310, file: !271, line: 453, type: !177)
!1324 = !DILocalVariable(name: "a", scope: !1310, file: !271, line: 454, type: !177)
!1325 = !DILocalVariable(name: "b", scope: !1310, file: !271, line: 454, type: !177)
!1326 = !DILocalVariable(name: "c", scope: !1310, file: !271, line: 454, type: !177)
!1327 = !DILocalVariable(name: "d", scope: !1310, file: !271, line: 454, type: !177)
!1328 = distinct !DIAssignID()
!1329 = !DILocation(line: 0, scope: !1310)
!1330 = !DILocation(line: 452, column: 5, scope: !1310)
!1331 = !DILocation(line: 456, column: 5, scope: !1310)
!1332 = !DILocation(line: 457, column: 13, scope: !1310)
!1333 = !DILocation(line: 457, column: 10, scope: !1310, atomGroup: 1, atomRank: 2)
!1334 = !DILocation(line: 458, column: 13, scope: !1310)
!1335 = !DILocation(line: 458, column: 10, scope: !1310, atomGroup: 2, atomRank: 2)
!1336 = !DILocation(line: 459, column: 13, scope: !1310)
!1337 = !DILocation(line: 459, column: 10, scope: !1310, atomGroup: 3, atomRank: 2)
!1338 = !DILocation(line: 460, column: 16, scope: !1310, atomGroup: 4, atomRank: 2)
!1339 = !DILocation(line: 461, column: 16, scope: !1310)
!1340 = !DILocation(line: 461, column: 16, scope: !1310, atomGroup: 5, atomRank: 2)
!1341 = !DILocation(line: 462, column: 16, scope: !1310)
!1342 = !DILocation(line: 462, column: 16, scope: !1310, atomGroup: 6, atomRank: 2)
!1343 = !DILocation(line: 463, column: 18, scope: !1310)
!1344 = !DILocation(line: 463, column: 20, scope: !1310)
!1345 = !DILocation(line: 464, column: 22, scope: !1310)
!1346 = !DILocation(line: 464, column: 31, scope: !1310)
!1347 = !DILocation(line: 464, column: 27, scope: !1310, atomGroup: 8, atomRank: 2)
!1348 = !DILocation(line: 464, column: 18, scope: !1310, atomGroup: 8, atomRank: 1)
!1349 = !DILocation(line: 465, column: 23, scope: !1310, atomGroup: 9, atomRank: 2)
!1350 = !DILocation(line: 465, column: 5, scope: !1310)
!1351 = !DILocation(line: 465, column: 18, scope: !1310, atomGroup: 9, atomRank: 1)
!1352 = !DILocation(line: 466, column: 23, scope: !1310, atomGroup: 10, atomRank: 2)
!1353 = !DILocation(line: 466, column: 5, scope: !1310)
!1354 = !DILocation(line: 466, column: 18, scope: !1310, atomGroup: 10, atomRank: 1)
!1355 = !DILocation(line: 467, column: 5, scope: !1310)
!1356 = !DILocation(line: 467, column: 18, scope: !1310, atomGroup: 11, atomRank: 1)
!1357 = !DILocation(line: 468, column: 23, scope: !1310, atomGroup: 12, atomRank: 2)
!1358 = !DILocation(line: 468, column: 5, scope: !1310)
!1359 = !DILocation(line: 468, column: 18, scope: !1310, atomGroup: 12, atomRank: 1)
!1360 = !DILocation(line: 469, column: 22, scope: !1310)
!1361 = !DILocation(line: 469, column: 27, scope: !1310, atomGroup: 13, atomRank: 2)
!1362 = !DILocation(line: 469, column: 5, scope: !1310)
!1363 = !DILocation(line: 469, column: 18, scope: !1310, atomGroup: 13, atomRank: 1)
!1364 = !DILocation(line: 470, column: 23, scope: !1310, atomGroup: 14, atomRank: 2)
!1365 = !DILocation(line: 470, column: 5, scope: !1310)
!1366 = !DILocation(line: 470, column: 18, scope: !1310, atomGroup: 14, atomRank: 1)
!1367 = !DILocation(line: 471, column: 5, scope: !1310)
!1368 = !DILocation(line: 471, column: 18, scope: !1310, atomGroup: 15, atomRank: 1)
!1369 = !DILocation(line: 472, column: 23, scope: !1310, atomGroup: 16, atomRank: 2)
!1370 = !DILocation(line: 472, column: 5, scope: !1310)
!1371 = !DILocation(line: 472, column: 18, scope: !1310, atomGroup: 16, atomRank: 1)
!1372 = !DILocation(line: 473, column: 23, scope: !1310, atomGroup: 17, atomRank: 2)
!1373 = !DILocation(line: 473, column: 5, scope: !1310)
!1374 = !DILocation(line: 473, column: 18, scope: !1310, atomGroup: 17, atomRank: 1)
!1375 = !DILocation(line: 474, column: 27, scope: !1310, atomGroup: 18, atomRank: 2)
!1376 = !DILocation(line: 474, column: 5, scope: !1310)
!1377 = !DILocation(line: 474, column: 18, scope: !1310, atomGroup: 18, atomRank: 1)
!1378 = !DILocation(line: 475, column: 5, scope: !1310)
!1379 = !DILocation(line: 475, column: 18, scope: !1310, atomGroup: 19, atomRank: 1)
!1380 = !DILocation(line: 476, column: 22, scope: !1310, atomGroup: 20, atomRank: 2)
!1381 = !DILocation(line: 476, column: 5, scope: !1310)
!1382 = !DILocation(line: 476, column: 18, scope: !1310, atomGroup: 20, atomRank: 1)
!1383 = !DILocation(line: 477, column: 22, scope: !1310, atomGroup: 21, atomRank: 2)
!1384 = !DILocation(line: 477, column: 5, scope: !1310)
!1385 = !DILocation(line: 477, column: 18, scope: !1310, atomGroup: 21, atomRank: 1)
!1386 = !DILocation(line: 478, column: 22, scope: !1310, atomGroup: 22, atomRank: 2)
!1387 = !DILocation(line: 478, column: 5, scope: !1310)
!1388 = !DILocation(line: 478, column: 18, scope: !1310, atomGroup: 22, atomRank: 1)
!1389 = !DILocation(line: 479, column: 36, scope: !1310, atomGroup: 23, atomRank: 2)
!1390 = !DILocation(line: 479, column: 5, scope: !1310)
!1391 = !DILocation(line: 479, column: 18, scope: !1310, atomGroup: 23, atomRank: 1)
!1392 = !DILocation(line: 480, column: 1, scope: !1310)
!1393 = !DILocation(line: 480, column: 1, scope: !1310, atomGroup: 24, atomRank: 1)
!1394 = !DISubprogram(name: "Vec4_Copy", scope: !271, file: !271, line: 27, type: !1395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1395 = !DISubroutineType(types: !1396)
!1396 = !{null, !1314, !1314}
!1397 = distinct !DISubprogram(name: "ObjShadow_CalcScreenDist", scope: !271, file: !271, line: 483, type: !1398, scopeLine: 483, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1400, keyInstructions: true)
!1398 = !DISubroutineType(types: !1399)
!1399 = !{!177, !1314, !1314, !177, !177}
!1400 = !{!1401, !1402, !1403, !1404, !1405, !1406, !1407}
!1401 = !DILocalVariable(name: "a", arg: 1, scope: !1397, file: !271, line: 483, type: !1314)
!1402 = !DILocalVariable(name: "b", arg: 2, scope: !1397, file: !271, line: 483, type: !1314)
!1403 = !DILocalVariable(name: "size", arg: 3, scope: !1397, file: !271, line: 483, type: !177)
!1404 = !DILocalVariable(name: "half", arg: 4, scope: !1397, file: !271, line: 483, type: !177)
!1405 = !DILocalVariable(name: "d", scope: !1397, file: !271, line: 484, type: !141)
!1406 = !DILocalVariable(name: "dist", scope: !1397, file: !271, line: 485, type: !177)
!1407 = !DILocalVariable(name: "s", scope: !1397, file: !271, line: 486, type: !177)
!1408 = distinct !DIAssignID()
!1409 = !DILocation(line: 0, scope: !1397)
!1410 = !DILocation(line: 484, column: 5, scope: !1397)
!1411 = !DILocation(line: 488, column: 5, scope: !1397)
!1412 = !DILocation(line: 489, column: 23, scope: !1397)
!1413 = !DILocation(line: 489, column: 12, scope: !1397, atomGroup: 1, atomRank: 2)
!1414 = !DILocation(line: 490, column: 14, scope: !1397, atomGroup: 2, atomRank: 2)
!1415 = !DILocation(line: 491, column: 48, scope: !1397)
!1416 = !DILocation(line: 491, column: 44, scope: !1397)
!1417 = !DILocation(line: 491, column: 19, scope: !1397)
!1418 = !DILocation(line: 491, column: 17, scope: !1397)
!1419 = !DILocation(line: 491, column: 53, scope: !1397)
!1420 = !DILocation(line: 491, column: 68, scope: !1397)
!1421 = !DILocation(line: 491, column: 60, scope: !1397, atomGroup: 4, atomRank: 2)
!1422 = !DILocation(line: 492, column: 1, scope: !1397)
!1423 = !DILocation(line: 491, column: 5, scope: !1397, atomGroup: 4, atomRank: 1)
!1424 = !DISubprogram(name: "Vec4_Sub", scope: !271, file: !271, line: 28, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1425 = !DISubroutineType(types: !1426)
!1426 = !{null, !1314, !1314, !1314}
!1427 = !DISubprogram(name: "Port_sqrtf", scope: !271, file: !271, line: 25, type: !1428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1428 = !DISubroutineType(types: !1429)
!1429 = !{!146, !146}
!1430 = !DISubprogram(name: "Vec3_Dot", scope: !271, file: !271, line: 30, type: !1431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1431 = !DISubroutineType(types: !1432)
!1432 = !{!177, !1314, !1314}
!1433 = distinct !DISubprogram(name: "ObjShadow_IsEnabled", scope: !271, file: !271, line: 495, type: !810, scopeLine: 495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1434, keyInstructions: true)
!1434 = !{!1435}
!1435 = !DILocalVariable(name: "obj", arg: 1, scope: !1433, file: !271, line: 495, type: !391)
!1436 = !DILocation(line: 0, scope: !1433)
!1437 = !DILocation(line: 497, column: 55, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1439, file: !271, line: 497, column: 55)
!1439 = distinct !DILexicalBlock(scope: !1433, file: !271, line: 497, column: 5)
!1440 = !DILocation(line: 497, column: 55, scope: !1438, atomGroup: 1, atomRank: 2)
!1441 = !DILocation(line: 497, column: 55, scope: !1438, atomGroup: 1, atomRank: 1)
!1442 = !DILocation(line: 499, column: 9, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1433, file: !271, line: 499, column: 9)
!1444 = !DILocation(line: 499, column: 27, scope: !1443)
!1445 = !DILocation(line: 499, column: 33, scope: !1443)
!1446 = !DILocation(line: 499, column: 33, scope: !1443, atomGroup: 3, atomRank: 2)
!1447 = !DILocation(line: 499, column: 33, scope: !1443, atomGroup: 3, atomRank: 1)
!1448 = !DILocation(line: 502, column: 14, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1433, file: !271, line: 502, column: 9)
!1450 = !DILocation(line: 506, column: 1, scope: !1433, atomGroup: 8, atomRank: 1)
!1451 = !DISubprogram(name: "Port_StoryCh4RevertedObject", scope: !271, file: !271, line: 497, type: !1452, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1452 = !DISubroutineType(types: !1453)
!1453 = !{!18, !292}
!1454 = !DISubprogram(name: "Battle_GetWork", scope: !1455, file: !1455, line: 263, type: !1456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1455 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!1456 = !DISubroutineType(types: !1457)
!1457 = !{!1458}
!1458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1459, size: 64)
!1459 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !1455, line: 260, baseType: !1460)
!1460 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !1455, line: 252, size: 53248, elements: !1461)
!1461 = !{!1462, !1551, !1561, !1589, !1606, !1607, !1608}
!1462 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1460, file: !1455, line: 253, baseType: !1463, size: 11584)
!1463 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !1455, line: 210, baseType: !1464)
!1464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !1455, line: 201, size: 11584, elements: !1465)
!1465 = !{!1466, !1467, !1468, !1481, !1494, !1495, !1549, !1550}
!1466 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1464, file: !1455, line: 202, baseType: !73, size: 32)
!1467 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1464, file: !1455, line: 203, baseType: !17, size: 32, offset: 32)
!1468 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1464, file: !1455, line: 204, baseType: !1469, size: 288, offset: 64)
!1469 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !1455, line: 189, baseType: !1470)
!1470 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !1455, line: 179, size: 288, elements: !1471)
!1471 = !{!1472, !1473, !1474, !1475, !1476, !1477, !1478, !1479, !1480}
!1472 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1470, file: !1455, line: 180, baseType: !17, size: 32)
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1470, file: !1455, line: 181, baseType: !17, size: 32, offset: 32)
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1470, file: !1455, line: 182, baseType: !17, size: 32, offset: 64)
!1475 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1470, file: !1455, line: 183, baseType: !17, size: 32, offset: 96)
!1476 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1470, file: !1455, line: 184, baseType: !17, size: 32, offset: 128)
!1477 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1470, file: !1455, line: 185, baseType: !17, size: 32, offset: 160)
!1478 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1470, file: !1455, line: 186, baseType: !17, size: 32, offset: 192)
!1479 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1470, file: !1455, line: 187, baseType: !17, size: 32, offset: 224)
!1480 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1470, file: !1455, line: 188, baseType: !17, size: 32, offset: 256)
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1464, file: !1455, line: 205, baseType: !1482, size: 1152, offset: 352)
!1482 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !1455, line: 198, baseType: !1483)
!1483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !1455, line: 192, size: 1152, elements: !1484)
!1484 = !{!1485, !1486, !1488, !1489, !1490}
!1485 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1483, file: !1455, line: 193, baseType: !17, size: 32)
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1483, file: !1455, line: 194, baseType: !1487, size: 64, offset: 32)
!1487 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 64, elements: !249)
!1488 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1483, file: !1455, line: 195, baseType: !1487, size: 64, offset: 96)
!1489 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1483, file: !1455, line: 196, baseType: !17, size: 32, offset: 160)
!1490 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1483, file: !1455, line: 197, baseType: !1491, size: 960, offset: 192)
!1491 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 960, elements: !1492)
!1492 = !{!1493}
!1493 = !DISubrange(count: 120)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1464, file: !1455, line: 206, baseType: !17, size: 32, offset: 1504)
!1495 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1464, file: !1455, line: 207, baseType: !1496, size: 9984, offset: 1536)
!1496 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1497, size: 9984, elements: !249)
!1497 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !1455, line: 176, baseType: !1498)
!1498 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !1455, line: 162, size: 4992, elements: !1499)
!1499 = !{!1500, !1501, !1527, !1528, !1529, !1530, !1531, !1532, !1533, !1539, !1546, !1547, !1548}
!1500 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1498, file: !1455, line: 163, baseType: !17, size: 32)
!1501 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1498, file: !1455, line: 164, baseType: !1502, size: 4000, offset: 32)
!1502 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1503, size: 4000, elements: !1525)
!1503 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !1455, line: 147, baseType: !1504)
!1504 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !1455, line: 132, size: 800, elements: !1505)
!1505 = !{!1506, !1507, !1508, !1509, !1510, !1511, !1517, !1519, !1520, !1522, !1523}
!1506 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1504, file: !1455, line: 133, baseType: !17, size: 32)
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1504, file: !1455, line: 134, baseType: !17, size: 32, offset: 32)
!1508 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1504, file: !1455, line: 135, baseType: !17, size: 32, offset: 64)
!1509 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1504, file: !1455, line: 136, baseType: !17, size: 32, offset: 96)
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1504, file: !1455, line: 137, baseType: !177, size: 32, offset: 128)
!1511 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1504, file: !1455, line: 138, baseType: !1512, size: 128, offset: 160)
!1512 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !1455, line: 129, baseType: !1513)
!1513 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !1455, line: 127, size: 128, elements: !1514)
!1514 = !{!1515}
!1515 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1513, file: !1455, line: 128, baseType: !1516, size: 128)
!1516 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !97)
!1517 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1504, file: !1455, line: 139, baseType: !1518, size: 256, offset: 288)
!1518 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 256, elements: !97)
!1519 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1504, file: !1455, line: 141, baseType: !17, size: 32, offset: 544)
!1520 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1504, file: !1455, line: 143, baseType: !1521, size: 128, offset: 576)
!1521 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 128, elements: !74)
!1522 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1504, file: !1455, line: 144, baseType: !44, size: 32, offset: 704)
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1504, file: !1455, line: 146, baseType: !1524, size: 64, offset: 736)
!1524 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 64, elements: !249)
!1525 = !{!1526}
!1526 = !DISubrange(count: 5)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1498, file: !1455, line: 165, baseType: !17, size: 32, offset: 4032)
!1528 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1498, file: !1455, line: 166, baseType: !17, size: 32, offset: 4064)
!1529 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1498, file: !1455, line: 167, baseType: !17, size: 32, offset: 4096)
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1498, file: !1455, line: 168, baseType: !17, size: 32, offset: 4128)
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1498, file: !1455, line: 169, baseType: !17, size: 32, offset: 4160)
!1532 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1498, file: !1455, line: 170, baseType: !17, size: 32, offset: 4192)
!1533 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1498, file: !1455, line: 171, baseType: !1534, size: 512, offset: 4224)
!1534 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !1455, line: 159, baseType: !1535)
!1535 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !1455, line: 157, size: 512, elements: !1536)
!1536 = !{!1537}
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1535, file: !1455, line: 158, baseType: !1538, size: 512)
!1538 = !DICompositeType(tag: DW_TAG_array_type, baseType: !116, size: 512, elements: !97)
!1539 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1498, file: !1455, line: 172, baseType: !1540, size: 96, offset: 4736)
!1540 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !1455, line: 154, baseType: !1541)
!1541 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !1455, line: 150, size: 96, elements: !1542)
!1542 = !{!1543, !1544, !1545}
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1541, file: !1455, line: 151, baseType: !17, size: 32)
!1544 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1541, file: !1455, line: 152, baseType: !17, size: 32, offset: 32)
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1541, file: !1455, line: 153, baseType: !17, size: 32, offset: 64)
!1546 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1498, file: !1455, line: 173, baseType: !1540, size: 96, offset: 4832)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1498, file: !1455, line: 174, baseType: !17, size: 32, offset: 4928)
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1498, file: !1455, line: 175, baseType: !17, size: 32, offset: 4960)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1464, file: !1455, line: 208, baseType: !17, size: 32, offset: 11520)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1464, file: !1455, line: 209, baseType: !17, size: 32, offset: 11552)
!1551 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1460, file: !1455, line: 254, baseType: !1552, size: 40064, offset: 11584)
!1552 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !1455, line: 217, baseType: !1553)
!1553 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !1455, line: 213, size: 40064, elements: !1554)
!1554 = !{!1555, !1556, !1557}
!1555 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1553, file: !1455, line: 214, baseType: !17, size: 32)
!1556 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1553, file: !1455, line: 215, baseType: !17, size: 32, offset: 32)
!1557 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1553, file: !1455, line: 216, baseType: !1558, size: 40000, offset: 64)
!1558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1503, size: 40000, elements: !1559)
!1559 = !{!1560}
!1560 = !DISubrange(count: 50)
!1561 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1460, file: !1455, line: 255, baseType: !1562, size: 576, offset: 51648)
!1562 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !1455, line: 233, baseType: !1563)
!1563 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !1455, line: 221, size: 576, elements: !1564)
!1564 = !{!1565, !1566, !1567, !1568, !1569, !1570, !1571, !1572, !1573, !1575, !1588}
!1565 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1563, file: !1455, line: 222, baseType: !17, size: 32)
!1566 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1563, file: !1455, line: 223, baseType: !17, size: 32, offset: 32)
!1567 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1563, file: !1455, line: 224, baseType: !17, size: 32, offset: 64)
!1568 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1563, file: !1455, line: 225, baseType: !17, size: 32, offset: 96)
!1569 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1563, file: !1455, line: 226, baseType: !116, size: 64, offset: 128)
!1570 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1563, file: !1455, line: 227, baseType: !17, size: 32, offset: 192)
!1571 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1563, file: !1455, line: 228, baseType: !1487, size: 64, offset: 224)
!1572 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1563, file: !1455, line: 229, baseType: !1487, size: 64, offset: 288)
!1573 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1563, file: !1455, line: 230, baseType: !1574, size: 64, offset: 352)
!1574 = !DICompositeType(tag: DW_TAG_array_type, baseType: !177, size: 64, elements: !249)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1563, file: !1455, line: 231, baseType: !1576, size: 128, offset: 416)
!1576 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !1455, line: 124, baseType: !1577)
!1577 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !1455, line: 116, size: 128, elements: !1578)
!1578 = !{!1579, !1580, !1583, !1584, !1585, !1586, !1587}
!1579 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1577, file: !1455, line: 117, baseType: !5, size: 32)
!1580 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1577, file: !1455, line: 118, baseType: !1581, size: 16, offset: 32)
!1581 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !1582)
!1582 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1577, file: !1455, line: 119, baseType: !1581, size: 16, offset: 48)
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1577, file: !1455, line: 120, baseType: !1581, size: 16, offset: 64)
!1585 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1577, file: !1455, line: 121, baseType: !1581, size: 16, offset: 80)
!1586 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1577, file: !1455, line: 122, baseType: !1581, size: 16, offset: 96)
!1587 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1577, file: !1455, line: 123, baseType: !1581, size: 16, offset: 112)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1563, file: !1455, line: 232, baseType: !17, size: 32, offset: 544)
!1589 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1460, file: !1455, line: 256, baseType: !1590, size: 896, offset: 52224)
!1590 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !1455, line: 249, baseType: !1591)
!1591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !1455, line: 243, size: 896, elements: !1592)
!1592 = !{!1593, !1594, !1595, !1604, !1605}
!1593 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1591, file: !1455, line: 244, baseType: !17, size: 32)
!1594 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1591, file: !1455, line: 245, baseType: !17, size: 32, offset: 32)
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1591, file: !1455, line: 246, baseType: !1596, size: 768, offset: 64)
!1596 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1597, size: 768, elements: !249)
!1597 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !1455, line: 240, baseType: !1598)
!1598 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !1455, line: 236, size: 384, elements: !1599)
!1599 = !{!1600, !1602, !1603}
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1598, file: !1455, line: 237, baseType: !1601, size: 128)
!1601 = !DICompositeType(tag: DW_TAG_array_type, baseType: !116, size: 128, elements: !249)
!1602 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1598, file: !1455, line: 238, baseType: !1601, size: 128, offset: 128)
!1603 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1598, file: !1455, line: 239, baseType: !1601, size: 128, offset: 256)
!1604 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1591, file: !1455, line: 247, baseType: !17, size: 32, offset: 832)
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1591, file: !1455, line: 248, baseType: !17, size: 32, offset: 864)
!1606 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1460, file: !1455, line: 257, baseType: !116, size: 64, offset: 53120)
!1607 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1460, file: !1455, line: 258, baseType: !17, size: 32, offset: 53184)
!1608 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1460, file: !1455, line: 259, baseType: !17, size: 32, offset: 53216)
!1609 = distinct !DISubprogram(name: "ObjShadow_IsFlat", scope: !271, file: !271, line: 509, type: !810, scopeLine: 509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1610, keyInstructions: true)
!1610 = !{!1611}
!1611 = !DILocalVariable(name: "obj", arg: 1, scope: !1609, file: !271, line: 509, type: !391)
!1612 = !DILocation(line: 0, scope: !1609)
!1613 = !DILocation(line: 510, column: 14, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1609, file: !271, line: 510, column: 9)
!1615 = !DILocation(line: 514, column: 1, scope: !1609, atomGroup: 4, atomRank: 1)
!1616 = distinct !DISubprogram(name: "ObjShadow_AddTargetEnv", scope: !271, file: !271, line: 518, type: !1617, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1619, keyInstructions: true)
!1617 = !DISubroutineType(types: !1618)
!1618 = !{null}
!1619 = !{!1620, !1622, !1623, !1624}
!1620 = !DILocalVariable(name: "p", scope: !1616, file: !271, line: 519, type: !1621)
!1621 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!1622 = !DILocalVariable(name: "tag", scope: !1616, file: !271, line: 520, type: !1621)
!1623 = !DILocalVariable(name: "i", scope: !1616, file: !271, line: 521, type: !17)
!1624 = !DILocalVariable(name: "x", scope: !1616, file: !271, line: 522, type: !17)
!1625 = !DILocation(line: 519, column: 30, scope: !1616, atomGroup: 1, atomRank: 3)
!1626 = !DILocation(line: 519, column: 30, scope: !1616, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 0, scope: !1616)
!1628 = !DILocation(line: 524, column: 10, scope: !1616, atomGroup: 2, atomRank: 1)
!1629 = !DILocation(line: 525, column: 5, scope: !1616)
!1630 = !DILocation(line: 525, column: 10, scope: !1616, atomGroup: 3, atomRank: 1)
!1631 = !DILocation(line: 526, column: 7, scope: !1616, atomGroup: 4, atomRank: 2)
!1632 = !DILocation(line: 527, column: 10, scope: !1616, atomGroup: 5, atomRank: 1)
!1633 = !DILocation(line: 528, column: 5, scope: !1616)
!1634 = !DILocation(line: 528, column: 10, scope: !1616, atomGroup: 6, atomRank: 1)
!1635 = !DILocation(line: 529, column: 7, scope: !1616, atomGroup: 7, atomRank: 2)
!1636 = !DILocation(line: 530, column: 10, scope: !1616, atomGroup: 8, atomRank: 1)
!1637 = !DILocation(line: 531, column: 5, scope: !1616)
!1638 = !DILocation(line: 531, column: 10, scope: !1616, atomGroup: 9, atomRank: 1)
!1639 = !DILocation(line: 532, column: 7, scope: !1616, atomGroup: 10, atomRank: 2)
!1640 = !DILocation(line: 533, column: 10, scope: !1616, atomGroup: 11, atomRank: 1)
!1641 = !DILocation(line: 534, column: 5, scope: !1616)
!1642 = !DILocation(line: 534, column: 10, scope: !1616, atomGroup: 12, atomRank: 1)
!1643 = !DILocation(line: 535, column: 7, scope: !1616, atomGroup: 13, atomRank: 2)
!1644 = !DILocation(line: 536, column: 10, scope: !1616, atomGroup: 14, atomRank: 1)
!1645 = !DILocation(line: 537, column: 5, scope: !1616)
!1646 = !DILocation(line: 537, column: 10, scope: !1616, atomGroup: 15, atomRank: 1)
!1647 = !DILocation(line: 538, column: 7, scope: !1616, atomGroup: 16, atomRank: 2)
!1648 = !DILocation(line: 539, column: 10, scope: !1616, atomGroup: 17, atomRank: 1)
!1649 = !DILocation(line: 540, column: 5, scope: !1616)
!1650 = !DILocation(line: 540, column: 10, scope: !1616, atomGroup: 18, atomRank: 1)
!1651 = !DILocation(line: 541, column: 7, scope: !1616, atomGroup: 19, atomRank: 2)
!1652 = !DILocation(line: 542, column: 10, scope: !1616, atomGroup: 20, atomRank: 1)
!1653 = !DILocation(line: 543, column: 5, scope: !1616)
!1654 = !DILocation(line: 543, column: 10, scope: !1616, atomGroup: 21, atomRank: 1)
!1655 = !DILocation(line: 544, column: 7, scope: !1616, atomGroup: 22, atomRank: 2)
!1656 = !DILocation(line: 545, column: 10, scope: !1616, atomGroup: 23, atomRank: 1)
!1657 = !DILocation(line: 546, column: 5, scope: !1616)
!1658 = !DILocation(line: 546, column: 10, scope: !1616, atomGroup: 24, atomRank: 1)
!1659 = !DILocation(line: 547, column: 7, scope: !1616, atomGroup: 25, atomRank: 2)
!1660 = !DILocation(line: 548, column: 10, scope: !1616, atomGroup: 26, atomRank: 1)
!1661 = !DILocation(line: 549, column: 5, scope: !1616)
!1662 = !DILocation(line: 549, column: 10, scope: !1616, atomGroup: 27, atomRank: 1)
!1663 = !DILocation(line: 550, column: 7, scope: !1616, atomGroup: 28, atomRank: 2)
!1664 = !DILocation(line: 551, column: 10, scope: !1616, atomGroup: 29, atomRank: 1)
!1665 = !DILocation(line: 552, column: 5, scope: !1616)
!1666 = !DILocation(line: 552, column: 10, scope: !1616, atomGroup: 30, atomRank: 1)
!1667 = !DILocation(line: 553, column: 7, scope: !1616, atomGroup: 31, atomRank: 2)
!1668 = !DILocation(line: 554, column: 10, scope: !1616, atomGroup: 32, atomRank: 1)
!1669 = !DILocation(line: 555, column: 5, scope: !1616)
!1670 = !DILocation(line: 555, column: 10, scope: !1616, atomGroup: 33, atomRank: 1)
!1671 = !DILocation(line: 556, column: 7, scope: !1616, atomGroup: 34, atomRank: 2)
!1672 = !DILocation(line: 557, column: 10, scope: !1616, atomGroup: 35, atomRank: 1)
!1673 = !DILocation(line: 558, column: 5, scope: !1616)
!1674 = !DILocation(line: 558, column: 10, scope: !1616, atomGroup: 36, atomRank: 1)
!1675 = !DILocation(line: 559, column: 7, scope: !1616, atomGroup: 37, atomRank: 2)
!1676 = !DILocation(line: 560, column: 10, scope: !1616, atomGroup: 38, atomRank: 1)
!1677 = !DILocation(line: 561, column: 5, scope: !1616)
!1678 = !DILocation(line: 561, column: 10, scope: !1616, atomGroup: 39, atomRank: 1)
!1679 = !DILocation(line: 564, column: 7, scope: !1616, atomGroup: 42, atomRank: 2)
!1680 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 47, atomRank: 1)
!1681 = distinct !DILexicalBlock(scope: !1682, file: !271, line: 566, column: 29)
!1682 = distinct !DILexicalBlock(scope: !1616, file: !271, line: 566, column: 5)
!1683 = !DILocation(line: 568, column: 9, scope: !1681)
!1684 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 48, atomRank: 1)
!1685 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 49, atomRank: 2)
!1686 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 269, atomRank: 1)
!1687 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 270, atomRank: 1)
!1688 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 271, atomRank: 2)
!1689 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 276, atomRank: 1)
!1690 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 277, atomRank: 1)
!1691 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 278, atomRank: 2)
!1692 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 283, atomRank: 1)
!1693 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 284, atomRank: 1)
!1694 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 285, atomRank: 2)
!1695 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 290, atomRank: 1)
!1696 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 291, atomRank: 1)
!1697 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 292, atomRank: 2)
!1698 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 297, atomRank: 1)
!1699 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 298, atomRank: 1)
!1700 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 299, atomRank: 2)
!1701 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 304, atomRank: 1)
!1702 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 305, atomRank: 1)
!1703 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 306, atomRank: 2)
!1704 = !DILocation(line: 567, column: 14, scope: !1681, atomGroup: 311, atomRank: 1)
!1705 = !DILocation(line: 568, column: 14, scope: !1681, atomGroup: 312, atomRank: 1)
!1706 = !DILocation(line: 569, column: 11, scope: !1681, atomGroup: 313, atomRank: 2)
!1707 = !DILocation(line: 562, column: 7, scope: !1616, atomGroup: 40, atomRank: 2)
!1708 = !DILocation(line: 572, column: 12, scope: !1616, atomGroup: 53, atomRank: 1)
!1709 = !DILocation(line: 573, column: 5, scope: !1616)
!1710 = !DILocation(line: 573, column: 12, scope: !1616, atomGroup: 54, atomRank: 1)
!1711 = !DILocation(line: 574, column: 10, scope: !1616, atomGroup: 55, atomRank: 1)
!1712 = !DILocation(line: 575, column: 5, scope: !1616)
!1713 = !DILocation(line: 575, column: 10, scope: !1616, atomGroup: 56, atomRank: 1)
!1714 = !DILocation(line: 576, column: 7, scope: !1616, atomGroup: 57, atomRank: 2)
!1715 = !DILocation(line: 577, column: 10, scope: !1616, atomGroup: 58, atomRank: 1)
!1716 = !DILocation(line: 578, column: 5, scope: !1616)
!1717 = !DILocation(line: 578, column: 10, scope: !1616, atomGroup: 59, atomRank: 1)
!1718 = !DILocation(line: 579, column: 7, scope: !1616, atomGroup: 60, atomRank: 2)
!1719 = !DILocation(line: 580, column: 10, scope: !1616, atomGroup: 61, atomRank: 1)
!1720 = !DILocation(line: 581, column: 5, scope: !1616)
!1721 = !DILocation(line: 581, column: 10, scope: !1616, atomGroup: 62, atomRank: 1)
!1722 = !DILocation(line: 582, column: 7, scope: !1616, atomGroup: 63, atomRank: 2)
!1723 = !DILocation(line: 583, column: 10, scope: !1616, atomGroup: 64, atomRank: 1)
!1724 = !DILocation(line: 584, column: 5, scope: !1616)
!1725 = !DILocation(line: 584, column: 10, scope: !1616, atomGroup: 65, atomRank: 1)
!1726 = !DILocation(line: 585, column: 7, scope: !1616, atomGroup: 66, atomRank: 2)
!1727 = !DILocation(line: 586, column: 10, scope: !1616, atomGroup: 67, atomRank: 1)
!1728 = !DILocation(line: 587, column: 5, scope: !1616)
!1729 = !DILocation(line: 587, column: 10, scope: !1616, atomGroup: 68, atomRank: 1)
!1730 = !DILocation(line: 588, column: 7, scope: !1616, atomGroup: 69, atomRank: 2)
!1731 = !DILocation(line: 589, column: 19, scope: !1616)
!1732 = !DILocation(line: 589, column: 5, scope: !1616)
!1733 = !DILocation(line: 590, column: 1, scope: !1616, atomGroup: 70, atomRank: 1)
!1734 = !DISubprogram(name: "Dma_BeginDirect", scope: !1735, file: !1735, line: 125, type: !1736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1735 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!1736 = !DISubroutineType(types: !1737)
!1737 = !{!1738}
!1738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 64)
!1739 = !DISubprogram(name: "Dma_EndDirect", scope: !1735, file: !1735, line: 126, type: !1740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1740 = !DISubroutineType(types: !1741)
!1741 = !{null, !1738}
!1742 = distinct !DISubprogram(name: "ObjShadow_GetBox", scope: !271, file: !271, line: 594, type: !1743, scopeLine: 594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1746, keyInstructions: true)
!1743 = !DISubroutineType(types: !1744)
!1744 = !{!17, !1745, !391}
!1745 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 64)
!1746 = !{!1747, !1748, !1749, !1750, !1751}
!1747 = !DILocalVariable(name: "out", arg: 1, scope: !1742, file: !271, line: 594, type: !1745)
!1748 = !DILocalVariable(name: "obj", arg: 2, scope: !1742, file: !271, line: 594, type: !391)
!1749 = !DILocalVariable(name: "center", scope: !1742, file: !271, line: 595, type: !141)
!1750 = !DILocalVariable(name: "half", scope: !1742, file: !271, line: 596, type: !141)
!1751 = !DILocalVariable(name: "down", scope: !1742, file: !271, line: 597, type: !17)
!1752 = distinct !DIAssignID()
!1753 = !DILocation(line: 0, scope: !1742)
!1754 = distinct !DIAssignID()
!1755 = !DILocation(line: 595, column: 5, scope: !1742)
!1756 = !DILocation(line: 596, column: 5, scope: !1742)
!1757 = !DILocation(line: 599, column: 17, scope: !1742)
!1758 = !DILocation(line: 599, column: 17, scope: !1742, atomGroup: 2, atomRank: 1)
!1759 = !DILocation(line: 600, column: 5, scope: !1742)
!1760 = !DILocation(line: 601, column: 5, scope: !1742)
!1761 = !DILocation(line: 602, column: 9, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1742, file: !271, line: 602, column: 9)
!1763 = !DILocation(line: 602, column: 9, scope: !1762, atomGroup: 3, atomRank: 2)
!1764 = !DILocation(line: 602, column: 9, scope: !1762, atomGroup: 3, atomRank: 1)
!1765 = !DILocation(line: 603, column: 16, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1762, file: !271, line: 602, column: 33)
!1767 = !DILocation(line: 603, column: 16, scope: !1766, atomGroup: 4, atomRank: 2)
!1768 = !DILocation(line: 603, column: 16, scope: !1766, atomGroup: 4, atomRank: 1)
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 604, column: 14, scope: !1766)
!1771 = !DILocation(line: 604, column: 16, scope: !1766)
!1772 = !DILocation(line: 604, column: 16, scope: !1766, atomGroup: 5, atomRank: 2)
!1773 = !DILocation(line: 604, column: 16, scope: !1766, atomGroup: 5, atomRank: 1)
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 606, column: 5, scope: !1766)
!1776 = !DILocation(line: 606, column: 21, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1762, file: !271, line: 606, column: 16)
!1778 = !DILocation(line: 606, column: 27, scope: !1777, atomGroup: 7, atomRank: 2)
!1779 = !DILocation(line: 0, scope: !1777)
!1780 = !DILocation(line: 606, column: 27, scope: !1777, atomGroup: 7, atomRank: 1)
!1781 = !DILocation(line: 607, column: 16, scope: !1782, atomGroup: 8, atomRank: 2)
!1782 = distinct !DILexicalBlock(scope: !1777, file: !271, line: 606, column: 44)
!1783 = !DILocation(line: 607, column: 16, scope: !1782, atomGroup: 8, atomRank: 1)
!1784 = distinct !DIAssignID()
!1785 = !DILocation(line: 608, column: 16, scope: !1782)
!1786 = !DILocation(line: 608, column: 16, scope: !1782, atomGroup: 9, atomRank: 2)
!1787 = !DILocation(line: 608, column: 16, scope: !1782, atomGroup: 9, atomRank: 1)
!1788 = distinct !DIAssignID()
!1789 = !DILocation(line: 610, column: 5, scope: !1782)
!1790 = !DILocation(line: 611, column: 16, scope: !1791, atomGroup: 11, atomRank: 2)
!1791 = distinct !DILexicalBlock(scope: !1777, file: !271, line: 610, column: 12)
!1792 = !DILocation(line: 611, column: 16, scope: !1791, atomGroup: 11, atomRank: 1)
!1793 = distinct !DIAssignID()
!1794 = !DILocation(line: 612, column: 16, scope: !1791)
!1795 = !DILocation(line: 612, column: 16, scope: !1791, atomGroup: 12, atomRank: 2)
!1796 = !DILocation(line: 612, column: 16, scope: !1791, atomGroup: 12, atomRank: 1)
!1797 = distinct !DIAssignID()
!1798 = !DILocation(line: 614, column: 5, scope: !1742)
!1799 = !DILocation(line: 616, column: 1, scope: !1742)
!1800 = !DILocation(line: 615, column: 5, scope: !1742, atomGroup: 14, atomRank: 1)
!1801 = !DISubprogram(name: "ColBox_GetCenter", scope: !271, file: !271, line: 47, type: !1802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1802 = !DISubroutineType(types: !1803)
!1803 = !{null, !1745, !1314}
!1804 = !DISubprogram(name: "ColBox_GetHalf", scope: !271, file: !271, line: 48, type: !1802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !1455, file: !1455, line: 269, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubprogram(name: "ColBox_SetCenterHalf", scope: !271, file: !271, line: 46, type: !1807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1807 = !DISubroutineType(types: !1808)
!1808 = !{null, !1745, !1314, !1314}
!1809 = distinct !DISubprogram(name: "ObjShadow_SetTarget", scope: !271, file: !271, line: 619, type: !1810, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1813, keyInstructions: true)
!1810 = !DISubroutineType(types: !1811)
!1811 = !{null, !391, !1812}
!1812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 64)
!1813 = !{!1814, !1815, !1816, !1817}
!1814 = !DILocalVariable(name: "obj", arg: 1, scope: !1809, file: !271, line: 619, type: !391)
!1815 = !DILocalVariable(name: "work", arg: 2, scope: !1809, file: !271, line: 619, type: !1812)
!1816 = !DILocalVariable(name: "scale", scope: !1809, file: !271, line: 620, type: !177)
!1817 = !DILocalVariable(name: "xf", scope: !1809, file: !271, line: 621, type: !1818)
!1818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 32)
!1819 = !DILocation(line: 0, scope: !1809)
!1820 = !DILocation(line: 620, column: 22, scope: !1809)
!1821 = !DILocation(line: 620, column: 22, scope: !1809, atomGroup: 1, atomRank: 2)
!1822 = !DILocation(line: 623, column: 15, scope: !1823, atomGroup: 3, atomRank: 2)
!1823 = distinct !DILexicalBlock(scope: !1809, file: !271, line: 623, column: 9)
!1824 = !DILocation(line: 623, column: 15, scope: !1823, atomGroup: 3, atomRank: 1)
!1825 = !DILocation(line: 624, column: 15, scope: !1826)
!1826 = distinct !DILexicalBlock(scope: !1823, file: !271, line: 623, column: 33)
!1827 = !DILocation(line: 624, column: 20, scope: !1826, atomGroup: 4, atomRank: 1)
!1828 = !DILocation(line: 625, column: 15, scope: !1826)
!1829 = !DILocation(line: 625, column: 23, scope: !1826, atomGroup: 5, atomRank: 1)
!1830 = !DILocation(line: 626, column: 5, scope: !1826)
!1831 = !DILocation(line: 626, column: 22, scope: !1832, atomGroup: 6, atomRank: 2)
!1832 = distinct !DILexicalBlock(scope: !1823, file: !271, line: 626, column: 16)
!1833 = !DILocation(line: 0, scope: !1832)
!1834 = !DILocation(line: 626, column: 22, scope: !1832, atomGroup: 6, atomRank: 1)
!1835 = !DILocation(line: 627, column: 15, scope: !1836)
!1836 = distinct !DILexicalBlock(scope: !1832, file: !271, line: 626, column: 40)
!1837 = !DILocation(line: 627, column: 20, scope: !1836, atomGroup: 7, atomRank: 1)
!1838 = !DILocation(line: 628, column: 23, scope: !1836, atomGroup: 8, atomRank: 1)
!1839 = !DILocation(line: 629, column: 5, scope: !1836)
!1840 = !DILocation(line: 629, column: 22, scope: !1841, atomGroup: 9, atomRank: 2)
!1841 = distinct !DILexicalBlock(scope: !1832, file: !271, line: 629, column: 16)
!1842 = !DILocation(line: 0, scope: !1841)
!1843 = !DILocation(line: 629, column: 22, scope: !1841, atomGroup: 9, atomRank: 1)
!1844 = !DILocation(line: 630, column: 20, scope: !1845, atomGroup: 10, atomRank: 1)
!1845 = distinct !DILexicalBlock(scope: !1841, file: !271, line: 629, column: 40)
!1846 = !DILocation(line: 631, column: 23, scope: !1845, atomGroup: 11, atomRank: 1)
!1847 = !DILocation(line: 632, column: 5, scope: !1845)
!1848 = !DILocation(line: 633, column: 20, scope: !1849, atomGroup: 12, atomRank: 1)
!1849 = distinct !DILexicalBlock(scope: !1841, file: !271, line: 632, column: 12)
!1850 = !DILocation(line: 634, column: 23, scope: !1849, atomGroup: 13, atomRank: 1)
!1851 = !DILocation(line: 621, column: 45, scope: !1809, atomGroup: 2, atomRank: 3)
!1852 = !DILocation(line: 621, column: 39, scope: !1809, atomGroup: 2, atomRank: 2)
!1853 = !DILocation(line: 636, column: 22, scope: !1809)
!1854 = !DILocation(line: 636, column: 35, scope: !1809)
!1855 = !DILocation(line: 636, column: 30, scope: !1809)
!1856 = !DILocation(line: 636, column: 5, scope: !1809)
!1857 = !DILocation(line: 637, column: 1, scope: !1809, atomGroup: 14, atomRank: 1)
!1858 = distinct !DISubprogram(name: "ObjShadow_MakeLightMtx", scope: !271, file: !271, line: 640, type: !1810, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1859, keyInstructions: true)
!1859 = !{!1860, !1861, !1862, !1863}
!1860 = !DILocalVariable(name: "obj", arg: 1, scope: !1858, file: !271, line: 640, type: !391)
!1861 = !DILocalVariable(name: "work", arg: 2, scope: !1858, file: !271, line: 640, type: !1812)
!1862 = !DILocalVariable(name: "m", scope: !1858, file: !271, line: 641, type: !257)
!1863 = !DILocalVariable(name: "angles", scope: !1858, file: !271, line: 642, type: !1864)
!1864 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjVec8", file: !271, line: 110, baseType: !1865)
!1865 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjVec8", file: !271, line: 108, size: 128, align: 64, elements: !1866)
!1866 = !{!1867, !1868, !1869, !1870}
!1867 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1865, file: !271, line: 109, baseType: !177, size: 32)
!1868 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1865, file: !271, line: 109, baseType: !177, size: 32, offset: 32)
!1869 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1865, file: !271, line: 109, baseType: !177, size: 32, offset: 64)
!1870 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1865, file: !271, line: 109, baseType: !177, size: 32, offset: 96)
!1871 = distinct !DIAssignID()
!1872 = !DILocation(line: 0, scope: !1858)
!1873 = distinct !DIAssignID()
!1874 = !DILocation(line: 641, column: 5, scope: !1858)
!1875 = !DILocation(line: 642, column: 5, scope: !1858)
!1876 = !DILocation(line: 642, column: 13, scope: !1858, atomGroup: 1, atomRank: 1)
!1877 = distinct !DIAssignID()
!1878 = !DILocation(line: 644, column: 25, scope: !1858)
!1879 = !DILocation(line: 644, column: 32, scope: !1858, atomGroup: 2, atomRank: 2)
!1880 = !DILocation(line: 644, column: 11, scope: !1858)
!1881 = !DILocation(line: 644, column: 17, scope: !1858, atomGroup: 2, atomRank: 1)
!1882 = !DILocation(line: 645, column: 32, scope: !1858)
!1883 = !DILocation(line: 645, column: 34, scope: !1858, atomGroup: 3, atomRank: 2)
!1884 = !DILocation(line: 645, column: 15, scope: !1858)
!1885 = !DILocation(line: 645, column: 17, scope: !1858, atomGroup: 3, atomRank: 1)
!1886 = !DILocation(line: 646, column: 32, scope: !1858)
!1887 = !DILocation(line: 646, column: 32, scope: !1858, atomGroup: 4, atomRank: 2)
!1888 = !DILocation(line: 646, column: 15, scope: !1858)
!1889 = !DILocation(line: 646, column: 17, scope: !1858, atomGroup: 4, atomRank: 1)
!1890 = !DILocation(line: 647, column: 15, scope: !1858)
!1891 = !DILocation(line: 647, column: 17, scope: !1858, atomGroup: 5, atomRank: 1)
!1892 = !DILocation(line: 648, column: 5, scope: !1858)
!1893 = !DILocation(line: 649, column: 5, scope: !1858)
!1894 = !DILocation(line: 649, column: 15, scope: !1858, atomGroup: 6, atomRank: 1)
!1895 = distinct !DIAssignID()
!1896 = !DILocation(line: 650, column: 5, scope: !1858)
!1897 = !DILocation(line: 651, column: 5, scope: !1858)
!1898 = !DILocation(line: 652, column: 5, scope: !1858)
!1899 = !DILocation(line: 653, column: 27, scope: !1858, atomGroup: 7, atomRank: 2)
!1900 = !DILocation(line: 653, column: 5, scope: !1858)
!1901 = !DILocation(line: 653, column: 15, scope: !1858, atomGroup: 7, atomRank: 1)
!1902 = distinct !DIAssignID()
!1903 = !DILocation(line: 654, column: 27, scope: !1858, atomGroup: 8, atomRank: 2)
!1904 = !DILocation(line: 654, column: 5, scope: !1858)
!1905 = !DILocation(line: 654, column: 15, scope: !1858, atomGroup: 8, atomRank: 1)
!1906 = distinct !DIAssignID()
!1907 = !DILocation(line: 655, column: 27, scope: !1858, atomGroup: 9, atomRank: 2)
!1908 = !DILocation(line: 655, column: 5, scope: !1858)
!1909 = !DILocation(line: 655, column: 15, scope: !1858, atomGroup: 9, atomRank: 1)
!1910 = distinct !DIAssignID()
!1911 = !DILocation(line: 656, column: 26, scope: !1858)
!1912 = !DILocation(line: 656, column: 5, scope: !1858)
!1913 = !DILocation(line: 657, column: 1, scope: !1858)
!1914 = !DILocation(line: 657, column: 1, scope: !1858, atomGroup: 10, atomRank: 1)
!1915 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !271, file: !271, line: 33, type: !1916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1916 = !DISubroutineType(types: !1917)
!1917 = !{null, !1313}
!1918 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !271, file: !271, line: 40, type: !1617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1919 = !DISubprogram(name: "Vu0Cur_RotateZXY", scope: !271, file: !271, line: 41, type: !533, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1920 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !271, file: !271, line: 42, type: !1916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1921 = !DISubprogram(name: "Mtx_InverseRT", scope: !271, file: !271, line: 36, type: !1922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1922 = !DISubroutineType(types: !1923)
!1923 = !{null, !1313, !1313}
!1924 = distinct !DISubprogram(name: "ObjShadow_MakeProjMtx", scope: !271, file: !271, line: 661, type: !1810, scopeLine: 661, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1925, keyInstructions: true)
!1925 = !{!1926, !1927, !1928, !1929, !1930, !1931, !1932, !1933, !1935, !1936, !1937, !1938, !1939, !1940, !1941, !1942, !1943}
!1926 = !DILocalVariable(name: "obj", arg: 1, scope: !1924, file: !271, line: 661, type: !391)
!1927 = !DILocalVariable(name: "work", arg: 2, scope: !1924, file: !271, line: 661, type: !1812)
!1928 = !DILocalVariable(name: "side", scope: !1924, file: !271, line: 662, type: !141)
!1929 = !DILocalVariable(name: "dir", scope: !1924, file: !271, line: 663, type: !141)
!1930 = !DILocalVariable(name: "proj", scope: !1924, file: !271, line: 664, type: !257)
!1931 = !DILocalVariable(name: "cam", scope: !1924, file: !271, line: 665, type: !257)
!1932 = !DILocalVariable(name: "up", scope: !1924, file: !271, line: 666, type: !141)
!1933 = !DILocalVariable(name: "__r2l1", scope: !1934, file: !271, line: 674, type: !146)
!1934 = distinct !DILexicalBlock(scope: !1924, file: !271, line: 674, column: 6)
!1935 = !DILocalVariable(name: "__r2l2", scope: !1934, file: !271, line: 674, type: !146)
!1936 = !DILocalVariable(name: "__r2l3", scope: !1934, file: !271, line: 674, type: !146)
!1937 = !DILocalVariable(name: "__r2l4", scope: !1934, file: !271, line: 674, type: !146)
!1938 = !DILocalVariable(name: "__r2l5", scope: !1934, file: !271, line: 674, type: !146)
!1939 = !DILocalVariable(name: "__r2l6", scope: !1934, file: !271, line: 674, type: !146)
!1940 = !DILocalVariable(name: "__r2l7", scope: !1934, file: !271, line: 674, type: !146)
!1941 = !DILocalVariable(name: "__r2l8", scope: !1934, file: !271, line: 674, type: !146)
!1942 = !DILocalVariable(name: "__r2l9", scope: !1934, file: !271, line: 674, type: !177)
!1943 = !DILocalVariable(name: "__r2l10", scope: !1934, file: !271, line: 674, type: !1313)
!1944 = distinct !DIAssignID()
!1945 = distinct !DIAssignID()
!1946 = !DILocation(line: 0, scope: !1924)
!1947 = distinct !DIAssignID()
!1948 = distinct !DIAssignID()
!1949 = distinct !DIAssignID()
!1950 = distinct !DIAssignID()
!1951 = !DILocation(line: 662, column: 5, scope: !1924)
!1952 = !DILocation(line: 663, column: 5, scope: !1924)
!1953 = !DILocation(line: 664, column: 5, scope: !1924)
!1954 = !DILocation(line: 665, column: 5, scope: !1924)
!1955 = !DILocation(line: 666, column: 5, scope: !1924)
!1956 = !DILocation(line: 668, column: 5, scope: !1924)
!1957 = !DILocation(line: 669, column: 8, scope: !1924)
!1958 = !DILocation(line: 669, column: 10, scope: !1924, atomGroup: 1, atomRank: 1)
!1959 = distinct !DIAssignID()
!1960 = !DILocation(line: 670, column: 27, scope: !1924)
!1961 = !DILocation(line: 670, column: 42, scope: !1924)
!1962 = !DILocation(line: 670, column: 5, scope: !1924)
!1963 = !DILocation(line: 671, column: 5, scope: !1924)
!1964 = !DILocation(line: 672, column: 5, scope: !1924)
!1965 = !DILocation(line: 673, column: 5, scope: !1924)
!1966 = !DILocation(line: 0, scope: !1934)
!1967 = !DILocation(line: 674, column: 388, scope: !1934)
!1968 = !DILocation(line: 0, scope: !1397, inlinedAt: !1969)
!1969 = distinct !DILocation(line: 674, column: 330, scope: !1934)
!1970 = !DILocation(line: 484, column: 5, scope: !1397, inlinedAt: !1969)
!1971 = !DILocation(line: 488, column: 5, scope: !1397, inlinedAt: !1969)
!1972 = !DILocation(line: 489, column: 23, scope: !1397, inlinedAt: !1969)
!1973 = !DILocation(line: 489, column: 12, scope: !1397, inlinedAt: !1969, atomGroup: 1, atomRank: 2)
!1974 = !DILocation(line: 490, column: 14, scope: !1397, inlinedAt: !1969, atomGroup: 2, atomRank: 2)
!1975 = !DILocation(line: 491, column: 48, scope: !1397, inlinedAt: !1969)
!1976 = !DILocation(line: 491, column: 44, scope: !1397, inlinedAt: !1969)
!1977 = !DILocation(line: 491, column: 19, scope: !1397, inlinedAt: !1969)
!1978 = !DILocation(line: 491, column: 17, scope: !1397, inlinedAt: !1969)
!1979 = !DILocation(line: 491, column: 53, scope: !1397, inlinedAt: !1969)
!1980 = !DILocation(line: 491, column: 68, scope: !1397, inlinedAt: !1969)
!1981 = !DILocation(line: 491, column: 60, scope: !1397, inlinedAt: !1969, atomGroup: 4, atomRank: 2)
!1982 = !DILocation(line: 492, column: 1, scope: !1397, inlinedAt: !1969)
!1983 = !DILocation(line: 674, column: 442, scope: !1934)
!1984 = !DILocation(line: 675, column: 5, scope: !1924)
!1985 = !DILocation(line: 676, column: 20, scope: !1924)
!1986 = !DILocation(line: 676, column: 5, scope: !1924)
!1987 = !DILocation(line: 677, column: 1, scope: !1924)
!1988 = !DILocation(line: 677, column: 1, scope: !1924, atomGroup: 12, atomRank: 1)
!1989 = !DISubprogram(name: "Vec3_Sub", scope: !271, file: !271, line: 29, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1990 = !DISubprogram(name: "Vec3_Normalize", scope: !271, file: !271, line: 31, type: !1395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1991 = !DISubprogram(name: "Vec3_Cross", scope: !271, file: !271, line: 32, type: !1425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1992 = !DISubprogram(name: "Mtx_MakeViewScreen", scope: !271, file: !271, line: 38, type: !1993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1993 = !DISubroutineType(types: !1994)
!1994 = !{null, !1313, !177, !177, !177, !177, !177, !177, !177, !177, !177}
!1995 = !DISubprogram(name: "Mtx_MakeCamera", scope: !271, file: !271, line: 37, type: !1996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1996 = !DISubroutineType(types: !1997)
!1997 = !{null, !1313, !1314, !1314, !1314}
!1998 = !DISubprogram(name: "Mtx_Mul", scope: !271, file: !271, line: 34, type: !1999, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1999 = !DISubroutineType(types: !2000)
!2000 = !{null, !1313, !1313, !1313}
!2001 = distinct !DISubprogram(name: "ObjShadow_LoadProg", scope: !271, file: !271, line: 681, type: !1810, scopeLine: 681, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2002, keyInstructions: true)
!2002 = !{!2003, !2004, !2005, !2006, !2014, !2015, !2017, !2018, !2029, !2030, !2031, !2033}
!2003 = !DILocalVariable(name: "obj", arg: 1, scope: !2001, file: !271, line: 681, type: !391)
!2004 = !DILocalVariable(name: "work", arg: 2, scope: !2001, file: !271, line: 681, type: !1812)
!2005 = !DILocalVariable(name: "flat", scope: !2001, file: !271, line: 682, type: !257)
!2006 = !DILocalVariable(name: "plane", scope: !2001, file: !271, line: 683, type: !2007)
!2007 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjPlane8", file: !271, line: 117, baseType: !2008)
!2008 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjPlane8", file: !271, line: 115, size: 128, align: 64, elements: !2009)
!2009 = !{!2010, !2011, !2012, !2013}
!2010 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !2008, file: !271, line: 116, baseType: !177, size: 32)
!2011 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2008, file: !271, line: 116, baseType: !177, size: 32, offset: 32)
!2012 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !2008, file: !271, line: 116, baseType: !177, size: 32, offset: 64)
!2013 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !2008, file: !271, line: 116, baseType: !177, size: 32, offset: 96)
!2014 = !DILocalVariable(name: "inv", scope: !2001, file: !271, line: 684, type: !257)
!2015 = !DILocalVariable(name: "proj", scope: !2001, file: !271, line: 685, type: !2016)
!2016 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!2017 = !DILocalVariable(name: "sh", scope: !2001, file: !271, line: 686, type: !865)
!2018 = !DILocalVariable(name: "prog", scope: !2001, file: !271, line: 687, type: !2019)
!2019 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2020, size: 32)
!2020 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjVu1Prog2", file: !271, line: 88, baseType: !2021)
!2021 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjVu1Prog2", file: !271, line: 84, size: 2560, elements: !2022)
!2022 = !{!2023, !2027, !2028}
!2023 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !2021, file: !271, line: 85, baseType: !2024, size: 1536)
!2024 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 1536, elements: !2025)
!2025 = !{!2026}
!2026 = !DISubrange(count: 192)
!2027 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !2021, file: !271, line: 86, baseType: !257, size: 512, offset: 1536)
!2028 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !2021, file: !271, line: 87, baseType: !257, size: 512, offset: 2048)
!2029 = !DILocalVariable(name: "screen", scope: !2001, file: !271, line: 688, type: !2016)
!2030 = !DILocalVariable(name: "view", scope: !2001, file: !271, line: 689, type: !162)
!2031 = !DILocalVariable(name: "__r2l11", scope: !2032, file: !271, line: 691, type: !1313)
!2032 = distinct !DILexicalBlock(scope: !2001, file: !271, line: 691, column: 6)
!2033 = !DILocalVariable(name: "__r2l12", scope: !2032, file: !271, line: 691, type: !1313)
!2034 = distinct !DIAssignID()
!2035 = !DILocation(line: 0, scope: !2001)
!2036 = distinct !DIAssignID()
!2037 = distinct !DIAssignID()
!2038 = !DILocation(line: 682, column: 5, scope: !2001)
!2039 = !DILocation(line: 683, column: 5, scope: !2001)
!2040 = !DILocation(line: 683, column: 15, scope: !2001, atomGroup: 1, atomRank: 1)
!2041 = distinct !DIAssignID()
!2042 = !DILocation(line: 684, column: 5, scope: !2001)
!2043 = !DILocation(line: 685, column: 42, scope: !2001, atomGroup: 2, atomRank: 3)
!2044 = !DILocation(line: 686, column: 42, scope: !2001)
!2045 = !DILocation(line: 686, column: 42, scope: !2001, atomGroup: 3, atomRank: 2)
!2046 = !DILocation(line: 687, column: 41, scope: !2001, atomGroup: 4, atomRank: 3)
!2047 = !DILocation(line: 687, column: 41, scope: !2001, atomGroup: 4, atomRank: 2)
!2048 = !DILocation(line: 691, column: 32, scope: !2032)
!2049 = !DILocation(line: 691, column: 56, scope: !2032, atomGroup: 5, atomRank: 2)
!2050 = !DILocation(line: 0, scope: !2032)
!2051 = !DILocation(line: 691, column: 92, scope: !2032)
!2052 = !DILocation(line: 692, column: 21, scope: !2001, atomGroup: 7, atomRank: 2)
!2053 = !DILocation(line: 693, column: 13, scope: !2001)
!2054 = !DILocation(line: 693, column: 5, scope: !2001)
!2055 = !DILocation(line: 694, column: 28, scope: !2001)
!2056 = !DILocation(line: 694, column: 28, scope: !2001, atomGroup: 8, atomRank: 2)
!2057 = !DILocation(line: 694, column: 11, scope: !2001)
!2058 = !DILocation(line: 694, column: 13, scope: !2001, atomGroup: 8, atomRank: 1)
!2059 = distinct !DIAssignID()
!2060 = !DILocation(line: 695, column: 72, scope: !2001)
!2061 = !DILocation(line: 695, column: 67, scope: !2001)
!2062 = !DILocation(line: 695, column: 5, scope: !2001)
!2063 = !DILocation(line: 696, column: 5, scope: !2001)
!2064 = !DILocation(line: 697, column: 5, scope: !2001)
!2065 = !DILocation(line: 698, column: 21, scope: !2001)
!2066 = !DILocation(line: 698, column: 14, scope: !2001)
!2067 = !DILocation(line: 698, column: 5, scope: !2001)
!2068 = !DILocation(line: 699, column: 17, scope: !2001)
!2069 = !DILocation(line: 699, column: 17, scope: !2001, atomGroup: 9, atomRank: 2)
!2070 = !DILocation(line: 700, column: 11, scope: !2001)
!2071 = !DILocation(line: 700, column: 19, scope: !2001, atomGroup: 10, atomRank: 1)
!2072 = !DILocation(line: 701, column: 17, scope: !2001)
!2073 = !DILocation(line: 701, column: 19, scope: !2001, atomGroup: 11, atomRank: 1)
!2074 = !DILocation(line: 702, column: 17, scope: !2001)
!2075 = !DILocation(line: 702, column: 19, scope: !2001, atomGroup: 12, atomRank: 1)
!2076 = !DILocation(line: 703, column: 17, scope: !2001)
!2077 = !DILocation(line: 703, column: 19, scope: !2001, atomGroup: 13, atomRank: 1)
!2078 = !DILocation(line: 704, column: 5, scope: !2001)
!2079 = !DILocation(line: 705, column: 1, scope: !2001)
!2080 = !DILocation(line: 705, column: 1, scope: !2001, atomGroup: 14, atomRank: 1)
!2081 = !DISubprogram(name: "Vu1Pkt_LoadProg2", scope: !271, file: !271, line: 89, type: !2082, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2082 = !DISubroutineType(types: !2083)
!2083 = !{!2084, !17}
!2084 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2020, size: 64)
!2085 = !DISubprogram(name: "BtlObj_GetNode", scope: !271, file: !271, line: 73, type: !2086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2086 = !DISubroutineType(types: !2087)
!2087 = !{!2088, !391, !17}
!2088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2089, size: 64)
!2089 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjMdlNode", file: !271, line: 72, baseType: !2090)
!2090 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjMdlNode", file: !271, line: 69, size: 640, elements: !2091)
!2091 = !{!2092, !2093}
!2092 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !2090, file: !271, line: 70, baseType: !63, size: 128)
!2093 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !2090, file: !271, line: 71, baseType: !257, size: 512, offset: 128)
!2094 = !DISubprogram(name: "Mtx_Copy", scope: !271, file: !271, line: 35, type: !1922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2095 = !DISubprogram(name: "ObjDraw_DrawPartsFlat", scope: !271, file: !271, line: 94, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2096 = !DISubprogram(name: "BtlObjPool3_Alloc", scope: !271, file: !271, line: 59, type: !2097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2097 = !DISubroutineType(types: !2098)
!2098 = !{!2099}
!2099 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !866, size: 64)
!2100 = !DISubprogram(name: "Port_ObjExtraAlloc", scope: !271, file: !271, line: 716, type: !2101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2101 = !DISubroutineType(types: !2102)
!2102 = !{!292, !17}
!2103 = !DISubprogram(name: "BtlObjPool3_Free", scope: !271, file: !271, line: 60, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2104 = !DISubroutineType(types: !2105)
!2105 = !{!17, !2099}
!2106 = distinct !DISubprogram(name: "ObjShadow_ResetEnv", scope: !271, file: !271, line: 740, type: !1617, scopeLine: 740, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2107 = !DILocation(line: 741, column: 5, scope: !2106)
!2108 = !DILocation(line: 742, column: 5, scope: !2106)
!2109 = !DILocation(line: 743, column: 1, scope: !2106, atomGroup: 1, atomRank: 1)
!2110 = !DISubprogram(name: "Dma_AddScissor", scope: !1735, file: !1735, line: 149, type: !2111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2111 = !DISubroutineType(types: !2112)
!2112 = !{null, !17, !17, !17, !17}
!2113 = !DISubprogram(name: "ObjGs_AddDefaultEnv", scope: !13, file: !13, line: 282, type: !1617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2114 = distinct !DISubprogram(name: "ObjShadow_Update", scope: !271, file: !271, line: 747, type: !389, scopeLine: 747, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2115, keyInstructions: true)
!2115 = !{!2116, !2117, !2118, !2123, !2124, !2125}
!2116 = !DILocalVariable(name: "obj", arg: 1, scope: !2114, file: !271, line: 747, type: !391)
!2117 = !DILocalVariable(name: "box", scope: !2114, file: !271, line: 748, type: !172)
!2118 = !DILocalVariable(name: "sh", scope: !2119, file: !271, line: 752, type: !865)
!2119 = distinct !DILexicalBlock(scope: !2120, file: !271, line: 751, column: 49)
!2120 = distinct !DILexicalBlock(scope: !2121, file: !271, line: 751, column: 13)
!2121 = distinct !DILexicalBlock(scope: !2122, file: !271, line: 750, column: 35)
!2122 = distinct !DILexicalBlock(scope: !2114, file: !271, line: 750, column: 9)
!2123 = !DILocalVariable(name: "xf", scope: !2119, file: !271, line: 753, type: !1818)
!2124 = !DILocalVariable(name: "work", scope: !2119, file: !271, line: 754, type: !243)
!2125 = !DILocalVariable(name: "down", scope: !2126, file: !271, line: 761, type: !1864)
!2126 = distinct !DILexicalBlock(scope: !2127, file: !271, line: 760, column: 46)
!2127 = distinct !DILexicalBlock(scope: !2119, file: !271, line: 760, column: 17)
!2128 = distinct !DIAssignID()
!2129 = !DILocation(line: 0, scope: !2114)
!2130 = distinct !DIAssignID()
!2131 = !DILocation(line: 0, scope: !2126)
!2132 = !DILocation(line: 748, column: 5, scope: !2114)
!2133 = !DILocation(line: 0, scope: !1433, inlinedAt: !2134)
!2134 = distinct !DILocation(line: 750, column: 9, scope: !2122)
!2135 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2134)
!2136 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2134, atomGroup: 1, atomRank: 2)
!2137 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2134, atomGroup: 1, atomRank: 1)
!2138 = !DILocation(line: 499, column: 9, scope: !1443, inlinedAt: !2134)
!2139 = !DILocation(line: 499, column: 27, scope: !1443, inlinedAt: !2134)
!2140 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2134)
!2141 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2134, atomGroup: 3, atomRank: 2)
!2142 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2134, atomGroup: 3, atomRank: 1)
!2143 = !DILocation(line: 502, column: 14, scope: !1449, inlinedAt: !2134)
!2144 = !DILocation(line: 750, column: 9, scope: !2122, atomGroup: 1, atomRank: 2)
!2145 = !DILocation(line: 750, column: 9, scope: !2122, atomGroup: 1, atomRank: 1)
!2146 = !DILocation(line: 751, column: 15, scope: !2120)
!2147 = !DILocation(line: 751, column: 33, scope: !2120)
!2148 = !DILocation(line: 751, column: 39, scope: !2120)
!2149 = !DILocation(line: 751, column: 39, scope: !2120, atomGroup: 2, atomRank: 2)
!2150 = !DILocation(line: 751, column: 13, scope: !2120, atomGroup: 2, atomRank: 1)
!2151 = !DILocation(line: 752, column: 50, scope: !2119)
!2152 = !DILocation(line: 752, column: 50, scope: !2119, atomGroup: 3, atomRank: 2)
!2153 = !DILocation(line: 0, scope: !2119)
!2154 = !DILocation(line: 753, column: 53, scope: !2119, atomGroup: 4, atomRank: 3)
!2155 = !DILocation(line: 753, column: 47, scope: !2119, atomGroup: 4, atomRank: 2)
!2156 = !DILocation(line: 756, column: 17, scope: !2119)
!2157 = !DILocation(line: 756, column: 23, scope: !2119, atomGroup: 5, atomRank: 1)
!2158 = !DILocation(line: 757, column: 17, scope: !2119)
!2159 = !DILocation(line: 757, column: 25, scope: !2119, atomGroup: 6, atomRank: 1)
!2160 = !DILocation(line: 758, column: 17, scope: !2119)
!2161 = !DILocation(line: 758, column: 23, scope: !2119, atomGroup: 7, atomRank: 1)
!2162 = !DILocation(line: 759, column: 24, scope: !2119)
!2163 = !DILocation(line: 759, column: 24, scope: !2119, atomGroup: 8, atomRank: 2)
!2164 = !DILocation(line: 760, column: 17, scope: !2127)
!2165 = !DILocation(line: 760, column: 17, scope: !2127, atomGroup: 9, atomRank: 2)
!2166 = !DILocation(line: 760, column: 17, scope: !2127, atomGroup: 9, atomRank: 1)
!2167 = !DILocation(line: 761, column: 17, scope: !2126)
!2168 = !DILocation(line: 761, column: 25, scope: !2126, atomGroup: 10, atomRank: 1)
!2169 = distinct !DIAssignID()
!2170 = !DILocation(line: 763, column: 32, scope: !2126)
!2171 = !DILocation(line: 763, column: 27, scope: !2126)
!2172 = !DILocation(line: 763, column: 17, scope: !2126)
!2173 = !DILocation(line: 764, column: 13, scope: !2127)
!2174 = !DILocation(line: 764, column: 13, scope: !2126)
!2175 = !DILocation(line: 765, column: 42, scope: !2176)
!2176 = distinct !DILexicalBlock(scope: !2127, file: !271, line: 764, column: 20)
!2177 = !DILocation(line: 765, column: 37, scope: !2176)
!2178 = !DILocation(line: 765, column: 17, scope: !2176)
!2179 = !DILocation(line: 767, column: 19, scope: !2119)
!2180 = !DILocation(line: 767, column: 24, scope: !2119)
!2181 = !DILocation(line: 767, column: 24, scope: !2119, atomGroup: 11, atomRank: 2)
!2182 = !DILocation(line: 767, column: 24, scope: !2119, atomGroup: 11, atomRank: 1)
!2183 = !DILocation(line: 768, column: 47, scope: !2119)
!2184 = !DILocation(line: 768, column: 69, scope: !2119)
!2185 = !DILocation(line: 768, column: 65, scope: !2119)
!2186 = !DILocation(line: 768, column: 25, scope: !2119, atomGroup: 12, atomRank: 2)
!2187 = !DILocation(line: 768, column: 23, scope: !2119, atomGroup: 12, atomRank: 1)
!2188 = !DILocation(line: 769, column: 25, scope: !2119)
!2189 = !DILocation(line: 769, column: 45, scope: !2119, atomGroup: 13, atomRank: 2)
!2190 = !DILocation(line: 769, column: 23, scope: !2119, atomGroup: 13, atomRank: 1)
!2191 = !DILocation(line: 770, column: 9, scope: !2119)
!2192 = !DILocation(line: 772, column: 1, scope: !2114)
!2193 = !DILocation(line: 772, column: 1, scope: !2114, atomGroup: 14, atomRank: 1)
!2194 = !DISubprogram(name: "BtlObjLight_GetHalf", scope: !271, file: !271, line: 54, type: !2195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2195 = !DISubroutineType(types: !2196)
!2196 = !{null, !1314}
!2197 = !DISubprogram(name: "StgShadow_Collect", scope: !271, file: !271, line: 80, type: !2198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2198 = !DISubroutineType(types: !2199)
!2199 = !{!17, !17, !1745, !17, !1058}
!2200 = !DISubprogram(name: "StgShadow_GetOut", scope: !271, file: !271, line: 81, type: !2201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2201 = !DISubroutineType(types: !2202)
!2202 = !{!2203}
!2203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2204, size: 64)
!2204 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowOut", file: !271, line: 79, baseType: !2205)
!2205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowOut", file: !271, line: 76, size: 64, elements: !2206)
!2206 = !{!2207, !2208}
!2207 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !2205, file: !271, line: 77, baseType: !177, size: 32)
!2208 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2205, file: !271, line: 78, baseType: !17, size: 32, offset: 32)
!2209 = distinct !DISubprogram(name: "ObjShadow_BeginRender", scope: !271, file: !271, line: 775, type: !389, scopeLine: 775, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2210, keyInstructions: true)
!2210 = !{!2211, !2212}
!2211 = !DILocalVariable(name: "obj", arg: 1, scope: !2209, file: !271, line: 775, type: !391)
!2212 = !DILocalVariable(name: "work", scope: !2213, file: !271, line: 777, type: !243)
!2213 = distinct !DILexicalBlock(scope: !2214, file: !271, line: 776, column: 35)
!2214 = distinct !DILexicalBlock(scope: !2209, file: !271, line: 776, column: 9)
!2215 = distinct !DIAssignID()
!2216 = !DILocation(line: 0, scope: !1858, inlinedAt: !2217)
!2217 = distinct !DILocation(line: 781, column: 9, scope: !2213)
!2218 = distinct !DIAssignID()
!2219 = !DILocation(line: 0, scope: !2209)
!2220 = !DILocation(line: 0, scope: !1433, inlinedAt: !2221)
!2221 = distinct !DILocation(line: 776, column: 9, scope: !2214)
!2222 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2221)
!2223 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2221, atomGroup: 1, atomRank: 2)
!2224 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2221, atomGroup: 1, atomRank: 1)
!2225 = !DILocation(line: 499, column: 9, scope: !1443, inlinedAt: !2221)
!2226 = !DILocation(line: 499, column: 27, scope: !1443, inlinedAt: !2221)
!2227 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2221)
!2228 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2221, atomGroup: 3, atomRank: 2)
!2229 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2221, atomGroup: 3, atomRank: 1)
!2230 = !DILocation(line: 502, column: 14, scope: !1449, inlinedAt: !2221)
!2231 = !DILocation(line: 776, column: 9, scope: !2214, atomGroup: 1, atomRank: 2)
!2232 = !DILocation(line: 776, column: 9, scope: !2214, atomGroup: 1, atomRank: 1)
!2233 = !DILocation(line: 777, column: 52, scope: !2213)
!2234 = !DILocation(line: 777, column: 60, scope: !2213)
!2235 = !DILocation(line: 777, column: 60, scope: !2213, atomGroup: 2, atomRank: 2)
!2236 = !DILocation(line: 0, scope: !2213)
!2237 = !DILocation(line: 779, column: 9, scope: !2213)
!2238 = !DILocation(line: 780, column: 34, scope: !2213)
!2239 = !DILocation(line: 0, scope: !1809, inlinedAt: !2240)
!2240 = distinct !DILocation(line: 780, column: 9, scope: !2213)
!2241 = !DILocation(line: 620, column: 22, scope: !1809, inlinedAt: !2240)
!2242 = !DILocation(line: 620, column: 22, scope: !1809, inlinedAt: !2240, atomGroup: 1, atomRank: 2)
!2243 = !DILocation(line: 623, column: 15, scope: !1823, inlinedAt: !2240, atomGroup: 3, atomRank: 2)
!2244 = !DILocation(line: 623, column: 15, scope: !1823, inlinedAt: !2240, atomGroup: 3, atomRank: 1)
!2245 = !DILocation(line: 624, column: 15, scope: !1826, inlinedAt: !2240)
!2246 = !DILocation(line: 624, column: 20, scope: !1826, inlinedAt: !2240, atomGroup: 4, atomRank: 1)
!2247 = !DILocation(line: 625, column: 15, scope: !1826, inlinedAt: !2240)
!2248 = !DILocation(line: 625, column: 23, scope: !1826, inlinedAt: !2240, atomGroup: 5, atomRank: 1)
!2249 = !DILocation(line: 626, column: 5, scope: !1826, inlinedAt: !2240)
!2250 = !DILocation(line: 626, column: 22, scope: !1832, inlinedAt: !2240, atomGroup: 6, atomRank: 2)
!2251 = !DILocation(line: 0, scope: !1832, inlinedAt: !2240)
!2252 = !DILocation(line: 626, column: 22, scope: !1832, inlinedAt: !2240, atomGroup: 6, atomRank: 1)
!2253 = !DILocation(line: 627, column: 15, scope: !1836, inlinedAt: !2240)
!2254 = !DILocation(line: 627, column: 20, scope: !1836, inlinedAt: !2240, atomGroup: 7, atomRank: 1)
!2255 = !DILocation(line: 628, column: 23, scope: !1836, inlinedAt: !2240, atomGroup: 8, atomRank: 1)
!2256 = !DILocation(line: 629, column: 5, scope: !1836, inlinedAt: !2240)
!2257 = !DILocation(line: 629, column: 22, scope: !1841, inlinedAt: !2240, atomGroup: 9, atomRank: 2)
!2258 = !DILocation(line: 0, scope: !1841, inlinedAt: !2240)
!2259 = !DILocation(line: 629, column: 22, scope: !1841, inlinedAt: !2240, atomGroup: 9, atomRank: 1)
!2260 = !DILocation(line: 630, column: 20, scope: !1845, inlinedAt: !2240, atomGroup: 10, atomRank: 1)
!2261 = !DILocation(line: 631, column: 23, scope: !1845, inlinedAt: !2240, atomGroup: 11, atomRank: 1)
!2262 = !DILocation(line: 632, column: 5, scope: !1845, inlinedAt: !2240)
!2263 = !DILocation(line: 633, column: 20, scope: !1849, inlinedAt: !2240, atomGroup: 12, atomRank: 1)
!2264 = !DILocation(line: 634, column: 23, scope: !1849, inlinedAt: !2240, atomGroup: 13, atomRank: 1)
!2265 = !DILocation(line: 621, column: 45, scope: !1809, inlinedAt: !2240, atomGroup: 2, atomRank: 3)
!2266 = !DILocation(line: 621, column: 39, scope: !1809, inlinedAt: !2240, atomGroup: 2, atomRank: 2)
!2267 = !DILocation(line: 636, column: 22, scope: !1809, inlinedAt: !2240)
!2268 = !DILocation(line: 636, column: 35, scope: !1809, inlinedAt: !2240)
!2269 = !DILocation(line: 636, column: 30, scope: !1809, inlinedAt: !2240)
!2270 = !DILocation(line: 636, column: 5, scope: !1809, inlinedAt: !2240)
!2271 = !DILocation(line: 641, column: 5, scope: !1858, inlinedAt: !2217)
!2272 = !DILocation(line: 642, column: 5, scope: !1858, inlinedAt: !2217)
!2273 = !DILocation(line: 642, column: 13, scope: !1858, inlinedAt: !2217, atomGroup: 1, atomRank: 1)
!2274 = distinct !DIAssignID()
!2275 = !DILocation(line: 644, column: 32, scope: !1858, inlinedAt: !2217, atomGroup: 2, atomRank: 2)
!2276 = !DILocation(line: 644, column: 11, scope: !1858, inlinedAt: !2217)
!2277 = !DILocation(line: 644, column: 17, scope: !1858, inlinedAt: !2217, atomGroup: 2, atomRank: 1)
!2278 = !DILocation(line: 645, column: 32, scope: !1858, inlinedAt: !2217)
!2279 = !DILocation(line: 645, column: 34, scope: !1858, inlinedAt: !2217, atomGroup: 3, atomRank: 2)
!2280 = !DILocation(line: 645, column: 15, scope: !1858, inlinedAt: !2217)
!2281 = !DILocation(line: 645, column: 17, scope: !1858, inlinedAt: !2217, atomGroup: 3, atomRank: 1)
!2282 = !DILocation(line: 646, column: 32, scope: !1858, inlinedAt: !2217)
!2283 = !DILocation(line: 646, column: 32, scope: !1858, inlinedAt: !2217, atomGroup: 4, atomRank: 2)
!2284 = !DILocation(line: 646, column: 15, scope: !1858, inlinedAt: !2217)
!2285 = !DILocation(line: 646, column: 17, scope: !1858, inlinedAt: !2217, atomGroup: 4, atomRank: 1)
!2286 = !DILocation(line: 647, column: 15, scope: !1858, inlinedAt: !2217)
!2287 = !DILocation(line: 647, column: 17, scope: !1858, inlinedAt: !2217, atomGroup: 5, atomRank: 1)
!2288 = !DILocation(line: 648, column: 5, scope: !1858, inlinedAt: !2217)
!2289 = !DILocation(line: 649, column: 5, scope: !1858, inlinedAt: !2217)
!2290 = !DILocation(line: 649, column: 15, scope: !1858, inlinedAt: !2217, atomGroup: 6, atomRank: 1)
!2291 = distinct !DIAssignID()
!2292 = !DILocation(line: 650, column: 5, scope: !1858, inlinedAt: !2217)
!2293 = !DILocation(line: 651, column: 5, scope: !1858, inlinedAt: !2217)
!2294 = !DILocation(line: 652, column: 5, scope: !1858, inlinedAt: !2217)
!2295 = !DILocation(line: 653, column: 27, scope: !1858, inlinedAt: !2217, atomGroup: 7, atomRank: 2)
!2296 = !DILocation(line: 653, column: 5, scope: !1858, inlinedAt: !2217)
!2297 = !DILocation(line: 653, column: 15, scope: !1858, inlinedAt: !2217, atomGroup: 7, atomRank: 1)
!2298 = distinct !DIAssignID()
!2299 = !DILocation(line: 654, column: 27, scope: !1858, inlinedAt: !2217, atomGroup: 8, atomRank: 2)
!2300 = !DILocation(line: 654, column: 5, scope: !1858, inlinedAt: !2217)
!2301 = !DILocation(line: 654, column: 15, scope: !1858, inlinedAt: !2217, atomGroup: 8, atomRank: 1)
!2302 = distinct !DIAssignID()
!2303 = !DILocation(line: 655, column: 27, scope: !1858, inlinedAt: !2217, atomGroup: 9, atomRank: 2)
!2304 = !DILocation(line: 655, column: 5, scope: !1858, inlinedAt: !2217)
!2305 = !DILocation(line: 655, column: 15, scope: !1858, inlinedAt: !2217, atomGroup: 9, atomRank: 1)
!2306 = distinct !DIAssignID()
!2307 = !DILocation(line: 656, column: 26, scope: !1858, inlinedAt: !2217)
!2308 = !DILocation(line: 656, column: 5, scope: !1858, inlinedAt: !2217)
!2309 = !DILocation(line: 657, column: 1, scope: !1858, inlinedAt: !2217)
!2310 = !DILocation(line: 782, column: 9, scope: !2213)
!2311 = !DILocation(line: 519, column: 30, scope: !1616, inlinedAt: !2312, atomGroup: 1, atomRank: 3)
!2312 = distinct !DILocation(line: 783, column: 9, scope: !2213)
!2313 = !DILocation(line: 519, column: 30, scope: !1616, inlinedAt: !2312, atomGroup: 1, atomRank: 2)
!2314 = !DILocation(line: 0, scope: !1616, inlinedAt: !2312)
!2315 = !DILocation(line: 524, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 2, atomRank: 1)
!2316 = !DILocation(line: 525, column: 5, scope: !1616, inlinedAt: !2312)
!2317 = !DILocation(line: 525, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 3, atomRank: 1)
!2318 = !DILocation(line: 526, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 4, atomRank: 2)
!2319 = !DILocation(line: 527, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 5, atomRank: 1)
!2320 = !DILocation(line: 528, column: 5, scope: !1616, inlinedAt: !2312)
!2321 = !DILocation(line: 528, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 6, atomRank: 1)
!2322 = !DILocation(line: 529, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 7, atomRank: 2)
!2323 = !DILocation(line: 530, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 8, atomRank: 1)
!2324 = !DILocation(line: 531, column: 5, scope: !1616, inlinedAt: !2312)
!2325 = !DILocation(line: 531, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 9, atomRank: 1)
!2326 = !DILocation(line: 532, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 10, atomRank: 2)
!2327 = !DILocation(line: 533, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 11, atomRank: 1)
!2328 = !DILocation(line: 534, column: 5, scope: !1616, inlinedAt: !2312)
!2329 = !DILocation(line: 534, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 12, atomRank: 1)
!2330 = !DILocation(line: 535, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 13, atomRank: 2)
!2331 = !DILocation(line: 536, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 14, atomRank: 1)
!2332 = !DILocation(line: 537, column: 5, scope: !1616, inlinedAt: !2312)
!2333 = !DILocation(line: 537, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 15, atomRank: 1)
!2334 = !DILocation(line: 538, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 16, atomRank: 2)
!2335 = !DILocation(line: 539, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 17, atomRank: 1)
!2336 = !DILocation(line: 540, column: 5, scope: !1616, inlinedAt: !2312)
!2337 = !DILocation(line: 540, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 18, atomRank: 1)
!2338 = !DILocation(line: 541, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 19, atomRank: 2)
!2339 = !DILocation(line: 542, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 20, atomRank: 1)
!2340 = !DILocation(line: 543, column: 5, scope: !1616, inlinedAt: !2312)
!2341 = !DILocation(line: 543, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 21, atomRank: 1)
!2342 = !DILocation(line: 544, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 22, atomRank: 2)
!2343 = !DILocation(line: 545, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 23, atomRank: 1)
!2344 = !DILocation(line: 546, column: 5, scope: !1616, inlinedAt: !2312)
!2345 = !DILocation(line: 546, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 24, atomRank: 1)
!2346 = !DILocation(line: 547, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 25, atomRank: 2)
!2347 = !DILocation(line: 548, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 26, atomRank: 1)
!2348 = !DILocation(line: 549, column: 5, scope: !1616, inlinedAt: !2312)
!2349 = !DILocation(line: 549, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 27, atomRank: 1)
!2350 = !DILocation(line: 550, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 28, atomRank: 2)
!2351 = !DILocation(line: 551, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 29, atomRank: 1)
!2352 = !DILocation(line: 552, column: 5, scope: !1616, inlinedAt: !2312)
!2353 = !DILocation(line: 552, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 30, atomRank: 1)
!2354 = !DILocation(line: 553, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 31, atomRank: 2)
!2355 = !DILocation(line: 554, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 32, atomRank: 1)
!2356 = !DILocation(line: 555, column: 5, scope: !1616, inlinedAt: !2312)
!2357 = !DILocation(line: 555, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 33, atomRank: 1)
!2358 = !DILocation(line: 556, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 34, atomRank: 2)
!2359 = !DILocation(line: 557, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 35, atomRank: 1)
!2360 = !DILocation(line: 558, column: 5, scope: !1616, inlinedAt: !2312)
!2361 = !DILocation(line: 558, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 36, atomRank: 1)
!2362 = !DILocation(line: 559, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 37, atomRank: 2)
!2363 = !DILocation(line: 560, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 38, atomRank: 1)
!2364 = !DILocation(line: 561, column: 5, scope: !1616, inlinedAt: !2312)
!2365 = !DILocation(line: 561, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 39, atomRank: 1)
!2366 = !DILocation(line: 564, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 42, atomRank: 2)
!2367 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 47, atomRank: 1)
!2368 = !DILocation(line: 568, column: 9, scope: !1681, inlinedAt: !2312)
!2369 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 48, atomRank: 1)
!2370 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 49, atomRank: 2)
!2371 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 269, atomRank: 1)
!2372 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 270, atomRank: 1)
!2373 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 271, atomRank: 2)
!2374 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 276, atomRank: 1)
!2375 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 277, atomRank: 1)
!2376 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 278, atomRank: 2)
!2377 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 283, atomRank: 1)
!2378 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 284, atomRank: 1)
!2379 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 285, atomRank: 2)
!2380 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 290, atomRank: 1)
!2381 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 291, atomRank: 1)
!2382 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 292, atomRank: 2)
!2383 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 297, atomRank: 1)
!2384 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 298, atomRank: 1)
!2385 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 299, atomRank: 2)
!2386 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 304, atomRank: 1)
!2387 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 305, atomRank: 1)
!2388 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 306, atomRank: 2)
!2389 = !DILocation(line: 567, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 311, atomRank: 1)
!2390 = !DILocation(line: 568, column: 14, scope: !1681, inlinedAt: !2312, atomGroup: 312, atomRank: 1)
!2391 = !DILocation(line: 569, column: 11, scope: !1681, inlinedAt: !2312, atomGroup: 313, atomRank: 2)
!2392 = !DILocation(line: 562, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 40, atomRank: 2)
!2393 = !DILocation(line: 572, column: 12, scope: !1616, inlinedAt: !2312, atomGroup: 53, atomRank: 1)
!2394 = !DILocation(line: 573, column: 5, scope: !1616, inlinedAt: !2312)
!2395 = !DILocation(line: 573, column: 12, scope: !1616, inlinedAt: !2312, atomGroup: 54, atomRank: 1)
!2396 = !DILocation(line: 574, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 55, atomRank: 1)
!2397 = !DILocation(line: 575, column: 5, scope: !1616, inlinedAt: !2312)
!2398 = !DILocation(line: 575, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 56, atomRank: 1)
!2399 = !DILocation(line: 576, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 57, atomRank: 2)
!2400 = !DILocation(line: 577, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 58, atomRank: 1)
!2401 = !DILocation(line: 578, column: 5, scope: !1616, inlinedAt: !2312)
!2402 = !DILocation(line: 578, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 59, atomRank: 1)
!2403 = !DILocation(line: 579, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 60, atomRank: 2)
!2404 = !DILocation(line: 580, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 61, atomRank: 1)
!2405 = !DILocation(line: 581, column: 5, scope: !1616, inlinedAt: !2312)
!2406 = !DILocation(line: 581, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 62, atomRank: 1)
!2407 = !DILocation(line: 582, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 63, atomRank: 2)
!2408 = !DILocation(line: 583, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 64, atomRank: 1)
!2409 = !DILocation(line: 584, column: 5, scope: !1616, inlinedAt: !2312)
!2410 = !DILocation(line: 584, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 65, atomRank: 1)
!2411 = !DILocation(line: 585, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 66, atomRank: 2)
!2412 = !DILocation(line: 586, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 67, atomRank: 1)
!2413 = !DILocation(line: 587, column: 5, scope: !1616, inlinedAt: !2312)
!2414 = !DILocation(line: 587, column: 10, scope: !1616, inlinedAt: !2312, atomGroup: 68, atomRank: 1)
!2415 = !DILocation(line: 588, column: 7, scope: !1616, inlinedAt: !2312, atomGroup: 69, atomRank: 2)
!2416 = !DILocation(line: 589, column: 19, scope: !1616, inlinedAt: !2312)
!2417 = !DILocation(line: 589, column: 5, scope: !1616, inlinedAt: !2312)
!2418 = !DILocation(line: 784, column: 9, scope: !2213)
!2419 = !DILocation(line: 785, column: 5, scope: !2213)
!2420 = !DILocation(line: 786, column: 1, scope: !2209, atomGroup: 3, atomRank: 1)
!2421 = distinct !DISubprogram(name: "ObjShadow_Draw", scope: !271, file: !271, line: 789, type: !2422, scopeLine: 789, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2434, keyInstructions: true)
!2422 = !DISubroutineType(types: !2423)
!2423 = !{null, !391, !2424}
!2424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2425, size: 64)
!2425 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowCam", file: !271, line: 105, baseType: !2426)
!2426 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowCam", file: !271, line: 99, size: 4224, elements: !2427)
!2427 = !{!2428, !2430, !2431, !2432, !2433}
!2428 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !2426, file: !271, line: 100, baseType: !2429, size: 4096)
!2429 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 4096, elements: !279)
!2430 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !2426, file: !271, line: 101, baseType: !17, size: 32, offset: 4096)
!2431 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !2426, file: !271, line: 102, baseType: !17, size: 32, offset: 4128)
!2432 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !2426, file: !271, line: 103, baseType: !17, size: 32, offset: 4160)
!2433 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !2426, file: !271, line: 104, baseType: !17, size: 32, offset: 4192)
!2434 = !{!2435, !2436, !2437, !2438, !2441}
!2435 = !DILocalVariable(name: "obj", arg: 1, scope: !2421, file: !271, line: 789, type: !391)
!2436 = !DILocalVariable(name: "view", arg: 2, scope: !2421, file: !271, line: 789, type: !2424)
!2437 = !DILocalVariable(name: "color", scope: !2421, file: !271, line: 790, type: !141)
!2438 = !DILocalVariable(name: "sh", scope: !2439, file: !271, line: 793, type: !865)
!2439 = distinct !DILexicalBlock(scope: !2440, file: !271, line: 792, column: 35)
!2440 = distinct !DILexicalBlock(scope: !2421, file: !271, line: 792, column: 9)
!2441 = !DILocalVariable(name: "work", scope: !2439, file: !271, line: 794, type: !243)
!2442 = distinct !DIAssignID()
!2443 = !DILocation(line: 0, scope: !2421)
!2444 = !DILocation(line: 790, column: 5, scope: !2421)
!2445 = !DILocation(line: 0, scope: !1433, inlinedAt: !2446)
!2446 = distinct !DILocation(line: 792, column: 9, scope: !2440)
!2447 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2446)
!2448 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2446, atomGroup: 1, atomRank: 2)
!2449 = !DILocation(line: 497, column: 55, scope: !1438, inlinedAt: !2446, atomGroup: 1, atomRank: 1)
!2450 = !DILocation(line: 499, column: 9, scope: !1443, inlinedAt: !2446)
!2451 = !DILocation(line: 499, column: 27, scope: !1443, inlinedAt: !2446)
!2452 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2446)
!2453 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2446, atomGroup: 3, atomRank: 2)
!2454 = !DILocation(line: 499, column: 33, scope: !1443, inlinedAt: !2446, atomGroup: 3, atomRank: 1)
!2455 = !DILocation(line: 502, column: 14, scope: !1449, inlinedAt: !2446)
!2456 = !DILocation(line: 792, column: 9, scope: !2440, atomGroup: 1, atomRank: 2)
!2457 = !DILocation(line: 792, column: 9, scope: !2440, atomGroup: 1, atomRank: 1)
!2458 = !DILocation(line: 793, column: 46, scope: !2439)
!2459 = !DILocation(line: 793, column: 46, scope: !2439, atomGroup: 2, atomRank: 2)
!2460 = !DILocation(line: 0, scope: !2439)
!2461 = !DILocation(line: 794, column: 51, scope: !2439)
!2462 = !DILocation(line: 794, column: 51, scope: !2439, atomGroup: 3, atomRank: 2)
!2463 = !DILocation(line: 796, column: 17, scope: !2464)
!2464 = distinct !DILexicalBlock(scope: !2439, file: !271, line: 796, column: 13)
!2465 = !DILocation(line: 796, column: 23, scope: !2464, atomGroup: 4, atomRank: 2)
!2466 = !DILocation(line: 796, column: 23, scope: !2464, atomGroup: 4, atomRank: 1)
!2467 = !DILocation(line: 797, column: 27, scope: !2468, atomGroup: 5, atomRank: 2)
!2468 = distinct !DILexicalBlock(scope: !2469, file: !271, line: 797, column: 17)
!2469 = distinct !DILexicalBlock(scope: !2464, file: !271, line: 796, column: 29)
!2470 = !DILocation(line: 797, column: 27, scope: !2468, atomGroup: 5, atomRank: 1)
!2471 = !DILocation(line: 798, column: 27, scope: !2472, atomGroup: 6, atomRank: 1)
!2472 = distinct !DILexicalBlock(scope: !2468, file: !271, line: 797, column: 36)
!2473 = !DILocation(line: 799, column: 13, scope: !2472)
!2474 = !DILocation(line: 800, column: 34, scope: !2469)
!2475 = !DILocation(line: 800, column: 44, scope: !2469)
!2476 = !DILocation(line: 800, column: 54, scope: !2469)
!2477 = !DILocation(line: 800, column: 64, scope: !2469)
!2478 = !DILocation(line: 800, column: 13, scope: !2469)
!2479 = !DILocation(line: 801, column: 13, scope: !2469)
!2480 = !DILocation(line: 802, column: 13, scope: !2469)
!2481 = !DILocation(line: 803, column: 28, scope: !2469)
!2482 = !DILocation(line: 803, column: 19, scope: !2469)
!2483 = !DILocation(line: 803, column: 21, scope: !2469)
!2484 = !DILocation(line: 803, column: 21, scope: !2469, atomGroup: 7, atomRank: 2)
!2485 = !DILocation(line: 803, column: 21, scope: !2469, atomGroup: 7, atomRank: 1)
!2486 = distinct !DIAssignID()
!2487 = !DILocation(line: 804, column: 51, scope: !2469)
!2488 = !DILocation(line: 804, column: 35, scope: !2469)
!2489 = !DILocation(line: 804, column: 62, scope: !2469)
!2490 = !DILocation(line: 804, column: 73, scope: !2469)
!2491 = !DILocation(line: 804, column: 69, scope: !2469)
!2492 = !DILocation(line: 804, column: 13, scope: !2469)
!2493 = !DILocation(line: 805, column: 13, scope: !2469)
!2494 = !DILocation(line: 806, column: 13, scope: !2469)
!2495 = !DILocation(line: 807, column: 43, scope: !2469)
!2496 = !DILocation(line: 807, column: 36, scope: !2469)
!2497 = !DILocation(line: 807, column: 56, scope: !2469)
!2498 = !DILocation(line: 807, column: 49, scope: !2469)
!2499 = !DILocation(line: 807, column: 13, scope: !2469)
!2500 = !DILocation(line: 808, column: 46, scope: !2469)
!2501 = !DILocation(line: 808, column: 30, scope: !2469)
!2502 = !DILocation(line: 808, column: 13, scope: !2469)
!2503 = !DILocation(line: 809, column: 13, scope: !2469)
!2504 = !DILocation(line: 810, column: 9, scope: !2469)
!2505 = !DILocation(line: 812, column: 1, scope: !2421)
!2506 = !DILocation(line: 812, column: 1, scope: !2421, atomGroup: 8, atomRank: 1)
!2507 = !DISubprogram(name: "BtlObjLight_GetColor", scope: !271, file: !271, line: 55, type: !2195, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2508 = !DISubprogram(name: "Dma_AddTexFlush", scope: !1735, file: !1735, line: 146, type: !1617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2509 = !DISubprogram(name: "ObjGs_AddShadowTexEnv", scope: !13, file: !13, line: 281, type: !2510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2510 = !DISubroutineType(types: !2511)
!2511 = !{null, !17, !17}
!2512 = !DISubprogram(name: "Vu1Pkt_LoadProg6", scope: !271, file: !271, line: 91, type: !2513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2513 = !DISubroutineType(types: !2514)
!2514 = !{null, !292, !1313, !1314}
!2515 = !DISubprogram(name: "Vu1Pkt_CallProg6", scope: !271, file: !271, line: 90, type: !2516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2516 = !DISubroutineType(types: !2517)
!2517 = !{null, !1057}
!2518 = distinct !DISubprogram(name: "ObjShadow_BeginFlat", scope: !271, file: !271, line: 815, type: !389, scopeLine: 815, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2519, keyInstructions: true)
!2519 = !{!2520, !2521, !2522, !2523, !2524}
!2520 = !DILocalVariable(name: "obj", arg: 1, scope: !2518, file: !271, line: 815, type: !391)
!2521 = !DILocalVariable(name: "flat", scope: !2518, file: !271, line: 816, type: !257)
!2522 = !DILocalVariable(name: "half", scope: !2518, file: !271, line: 817, type: !141)
!2523 = !DILocalVariable(name: "plane", scope: !2518, file: !271, line: 818, type: !141)
!2524 = !DILocalVariable(name: "prog", scope: !2518, file: !271, line: 819, type: !2019)
!2525 = distinct !DIAssignID()
!2526 = !DILocation(line: 0, scope: !2518)
!2527 = distinct !DIAssignID()
!2528 = distinct !DIAssignID()
!2529 = !DILocation(line: 816, column: 5, scope: !2518)
!2530 = !DILocation(line: 817, column: 5, scope: !2518)
!2531 = !DILocation(line: 818, column: 5, scope: !2518)
!2532 = !DILocation(line: 821, column: 5, scope: !2518)
!2533 = !DILocation(line: 822, column: 11, scope: !2518)
!2534 = !DILocation(line: 822, column: 13, scope: !2518, atomGroup: 1, atomRank: 1)
!2535 = distinct !DIAssignID()
!2536 = !DILocation(line: 0, scope: !1609, inlinedAt: !2537)
!2537 = distinct !DILocation(line: 823, column: 9, scope: !2538)
!2538 = distinct !DILexicalBlock(scope: !2518, file: !271, line: 823, column: 9)
!2539 = !DILocation(line: 510, column: 14, scope: !1614, inlinedAt: !2537)
!2540 = !DILocation(line: 823, column: 9, scope: !2538, atomGroup: 2, atomRank: 2)
!2541 = !DILocation(line: 823, column: 9, scope: !2538, atomGroup: 2, atomRank: 1)
!2542 = !DILocation(line: 824, column: 36, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2538, file: !271, line: 823, column: 32)
!2544 = !DILocation(line: 824, column: 42, scope: !2543)
!2545 = !DILocation(line: 824, column: 30, scope: !2543)
!2546 = !DILocation(line: 824, column: 9, scope: !2543)
!2547 = !DILocation(line: 825, column: 9, scope: !2543)
!2548 = !DILocation(line: 826, column: 9, scope: !2543)
!2549 = !DILocation(line: 827, column: 9, scope: !2543)
!2550 = !DILocation(line: 828, column: 16, scope: !2543, atomGroup: 3, atomRank: 3)
!2551 = !DILocation(line: 828, column: 16, scope: !2543, atomGroup: 3, atomRank: 2)
!2552 = !DILocation(line: 829, column: 35, scope: !2543)
!2553 = !DILocation(line: 829, column: 28, scope: !2543)
!2554 = !DILocation(line: 829, column: 9, scope: !2543)
!2555 = !DILocation(line: 830, column: 33, scope: !2543)
!2556 = !DILocation(line: 830, column: 26, scope: !2543)
!2557 = !DILocation(line: 830, column: 9, scope: !2543)
!2558 = !DILocation(line: 831, column: 9, scope: !2543)
!2559 = !DILocation(line: 832, column: 9, scope: !2543)
!2560 = !DILocation(line: 833, column: 9, scope: !2543)
!2561 = !DILocation(line: 834, column: 5, scope: !2543)
!2562 = !DILocation(line: 835, column: 1, scope: !2518)
!2563 = !DILocation(line: 835, column: 1, scope: !2518, atomGroup: 4, atomRank: 1)
!2564 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !271, file: !271, line: 43, type: !1916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2565 = !DISubprogram(name: "Vu0Clip_StoreMtx", scope: !271, file: !271, line: 44, type: !1916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2566 = distinct !DISubprogram(name: "ObjShadow_InitPool", scope: !271, file: !271, line: 838, type: !1617, scopeLine: 838, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2567, keyInstructions: true)
!2567 = !{!2568, !2577, !2578, !2579}
!2568 = !DILocalVariable(name: "pool", scope: !2566, file: !271, line: 839, type: !2569)
!2569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2570, size: 32)
!2570 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjShadowPool", file: !13, line: 169, baseType: !2571)
!2571 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjShadowPool", file: !13, line: 165, size: 330368, elements: !2572)
!2572 = !{!2573, !2575, !2576}
!2573 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !2571, file: !13, line: 166, baseType: !2574, size: 330240)
!2574 = !DICompositeType(tag: DW_TAG_array_type, baseType: !866, size: 330240, elements: !1525)
!2575 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !2571, file: !13, line: 167, baseType: !187, size: 96, offset: 330240)
!2576 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !2571, file: !13, line: 168, baseType: !17, size: 32, offset: 330336)
!2577 = !DILocalVariable(name: "size", scope: !2566, file: !271, line: 840, type: !17)
!2578 = !DILocalVariable(name: "i", scope: !2566, file: !271, line: 841, type: !17)
!2579 = !DILocalVariable(name: "work", scope: !2580, file: !271, line: 846, type: !243)
!2580 = distinct !DILexicalBlock(scope: !2581, file: !271, line: 845, column: 29)
!2581 = distinct !DILexicalBlock(scope: !2566, file: !271, line: 845, column: 5)
!2582 = !DILocation(line: 839, column: 43, scope: !2566, atomGroup: 1, atomRank: 3)
!2583 = !DILocation(line: 0, scope: !2566)
!2584 = !DILocation(line: 843, column: 5, scope: !2566)
!2585 = !DILocation(line: 0, scope: !880, inlinedAt: !2586)
!2586 = distinct !DILocation(line: 844, column: 12, scope: !2566)
!2587 = !DILocation(line: 297, column: 5, scope: !880, inlinedAt: !2586)
!2588 = !DILocation(line: 298, column: 15, scope: !890, inlinedAt: !2586, atomGroup: 3, atomRank: 2)
!2589 = !DILocation(line: 300, column: 9, scope: !890, inlinedAt: !2586)
!2590 = !DILocation(line: 0, scope: !890, inlinedAt: !2586)
!2591 = !DILocation(line: 301, column: 19, scope: !894, inlinedAt: !2586, atomGroup: 5, atomRank: 2)
!2592 = !DILocation(line: 302, column: 14, scope: !894, inlinedAt: !2586, atomGroup: 6, atomRank: 2)
!2593 = !DILocation(line: 303, column: 14, scope: !894, inlinedAt: !2586, atomGroup: 7, atomRank: 2)
!2594 = !DILocation(line: 304, column: 20, scope: !890, inlinedAt: !2586, atomGroup: 8, atomRank: 2)
!2595 = !DILocation(line: 304, column: 28, scope: !890, inlinedAt: !2586, atomGroup: 8, atomRank: 1)
!2596 = !DILocation(line: 304, column: 9, scope: !894, inlinedAt: !2586, atomGroup: 9, atomRank: 1)
!2597 = distinct !{!2597, !2589, !2598}
!2598 = !DILocation(line: 304, column: 37, scope: !890, inlinedAt: !2586)
!2599 = !DILocation(line: 305, column: 15, scope: !890, inlinedAt: !2586, atomGroup: 10, atomRank: 2)
!2600 = !DILocation(line: 306, column: 5, scope: !890, inlinedAt: !2586, atomGroup: 12, atomRank: 1)
!2601 = distinct !{!2601, !2587, !2602}
!2602 = !DILocation(line: 306, column: 23, scope: !880, inlinedAt: !2586)
!2603 = !DILocation(line: 839, column: 43, scope: !2566, atomGroup: 1, atomRank: 2)
!2604 = !DILocation(line: 307, column: 17, scope: !880, inlinedAt: !2586, atomGroup: 13, atomRank: 2)
!2605 = !DILocation(line: 308, column: 13, scope: !909, inlinedAt: !2586, atomGroup: 14, atomRank: 2)
!2606 = !DILocation(line: 308, column: 13, scope: !909, inlinedAt: !2586, atomGroup: 14, atomRank: 1)
!2607 = !DILocation(line: 309, column: 9, scope: !912, inlinedAt: !2586)
!2608 = !DILocation(line: 313, column: 18, scope: !880, inlinedAt: !2586, atomGroup: 22, atomRank: 2)
!2609 = !DILocation(line: 305, column: 15, scope: !890, inlinedAt: !2586, atomGroup: 10, atomRank: 1)
!2610 = !DILocation(line: 844, column: 44, scope: !2566, atomGroup: 2, atomRank: 2)
!2611 = !DILocation(line: 845, column: 5, scope: !2566, atomGroup: 322, atomRank: 1)
!2612 = !DILocation(line: 848, column: 31, scope: !2580, atomGroup: 6, atomRank: 3)
!2613 = !DILocation(line: 848, column: 31, scope: !2580, atomGroup: 6, atomRank: 2)
!2614 = !DILocation(line: 848, column: 9, scope: !2580)
!2615 = !DILocation(line: 848, column: 24, scope: !2580)
!2616 = !DILocation(line: 848, column: 29, scope: !2580, atomGroup: 6, atomRank: 1)
!2617 = !DILocation(line: 849, column: 9, scope: !2580)
!2618 = !DILocation(line: 850, column: 31, scope: !2580, atomGroup: 7, atomRank: 2)
!2619 = !DILocation(line: 0, scope: !2580)
!2620 = !DILocation(line: 851, column: 24, scope: !2580, atomGroup: 8, atomRank: 3)
!2621 = !DILocation(line: 851, column: 24, scope: !2580, atomGroup: 8, atomRank: 2)
!2622 = !DILocation(line: 851, column: 22, scope: !2580, atomGroup: 8, atomRank: 1)
!2623 = !DILocation(line: 852, column: 24, scope: !2580, atomGroup: 9, atomRank: 3)
!2624 = !DILocation(line: 852, column: 24, scope: !2580, atomGroup: 9, atomRank: 2)
!2625 = !DILocation(line: 852, column: 9, scope: !2580)
!2626 = !DILocation(line: 852, column: 22, scope: !2580, atomGroup: 9, atomRank: 1)
!2627 = !DILocation(line: 853, column: 16, scope: !2580)
!2628 = !DILocation(line: 853, column: 9, scope: !2580)
!2629 = !DILocation(line: 854, column: 16, scope: !2580)
!2630 = !DILocation(line: 854, column: 9, scope: !2580)
!2631 = !DILocation(line: 855, column: 38, scope: !2580)
!2632 = !DILocation(line: 855, column: 9, scope: !2580)
!2633 = !DILocation(line: 845, column: 25, scope: !2581, atomGroup: 10, atomRank: 2)
!2634 = !DILocation(line: 845, column: 19, scope: !2581, atomGroup: 4, atomRank: 1)
!2635 = !DILocation(line: 845, column: 5, scope: !2566, atomGroup: 5, atomRank: 1)
!2636 = distinct !{!2636, !2637, !2638}
!2637 = !DILocation(line: 845, column: 5, scope: !2566)
!2638 = !DILocation(line: 856, column: 5, scope: !2566)
!2639 = !DILocation(line: 857, column: 1, scope: !2566, atomGroup: 12, atomRank: 1)
!2640 = !DISubprogram(name: "BtlObjPool3_Get", scope: !271, file: !271, line: 58, type: !2641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2641 = !DISubroutineType(types: !2642)
!2642 = !{!2643}
!2643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2570, size: 64)
!2644 = !DISubprogram(name: "Heap_Alloc", scope: !2645, file: !2645, line: 23, type: !2646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2645 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!2646 = !DISubroutineType(types: !2647)
!2647 = !{!292, !17, !5, !17, !17}
!2648 = !DISubprogram(name: "SList_PushFront", scope: !188, file: !188, line: 58, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2649 = distinct !DISubprogram(name: "ObjShadow_TermPool", scope: !271, file: !271, line: 860, type: !1617, scopeLine: 860, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2650, keyInstructions: true)
!2650 = !{!2651, !2652, !2653}
!2651 = !DILocalVariable(name: "pool", scope: !2649, file: !271, line: 861, type: !2569)
!2652 = !DILocalVariable(name: "i", scope: !2649, file: !271, line: 862, type: !17)
!2653 = !DILocalVariable(name: "work", scope: !2654, file: !271, line: 865, type: !243)
!2654 = distinct !DILexicalBlock(scope: !2655, file: !271, line: 864, column: 29)
!2655 = distinct !DILexicalBlock(scope: !2649, file: !271, line: 864, column: 5)
!2656 = !DILocation(line: 861, column: 43, scope: !2649, atomGroup: 1, atomRank: 3)
!2657 = !DILocation(line: 861, column: 43, scope: !2649, atomGroup: 1, atomRank: 2)
!2658 = !DILocation(line: 0, scope: !2649)
!2659 = !DILocation(line: 865, column: 62, scope: !2654)
!2660 = !DILocation(line: 865, column: 62, scope: !2654, atomGroup: 5, atomRank: 2)
!2661 = !DILocation(line: 0, scope: !2654)
!2662 = !DILocation(line: 867, column: 19, scope: !2654)
!2663 = !DILocation(line: 867, column: 9, scope: !2654)
!2664 = !DILocation(line: 868, column: 19, scope: !2654)
!2665 = !DILocation(line: 868, column: 9, scope: !2654)
!2666 = !DILocation(line: 869, column: 34, scope: !2654)
!2667 = !DILocation(line: 869, column: 19, scope: !2654)
!2668 = !DILocation(line: 869, column: 9, scope: !2654)
!2669 = !DILocation(line: 865, column: 62, scope: !2654, atomGroup: 325, atomRank: 2)
!2670 = !DILocation(line: 865, column: 62, scope: !2654, atomGroup: 329, atomRank: 2)
!2671 = !DILocation(line: 865, column: 62, scope: !2654, atomGroup: 333, atomRank: 2)
!2672 = !DILocation(line: 865, column: 62, scope: !2654, atomGroup: 337, atomRank: 2)
!2673 = !DILocation(line: 871, column: 1, scope: !2649, atomGroup: 8, atomRank: 1)
!2674 = !DISubprogram(name: "Heap_Free", scope: !2645, file: !2645, line: 24, type: !533, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
