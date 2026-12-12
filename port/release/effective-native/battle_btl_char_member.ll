; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlMember = type { i32, i32, i32, [7 x i32], [4 x i32], i32, i32, %struct.BtlMemberGauge, [44 x i8] }
%struct.BtlMemberGauge = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BtlMemberParam = type { i32, i32, i32, i32 }

@gBtlChars = external local_unnamed_addr global i32, align 4
@sStoryNappaOutfit = internal unnamed_addr global i32 -1, align 4, !dbg !0
@sStoryOutfitChara = internal unnamed_addr global i32 -1, align 4, !dbg !207
@sStoryOutfitCostume = internal unnamed_addr global i32 -1, align 4, !dbg !209
@member_environment.last = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !38
@member_environment.seen = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !199
@.str = private unnamed_addr constant [41 x i8] c"lava(actor,feetYx100,levelYx100,contact)\00", align 1, !dbg !201

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_NextPoolMember(ptr noundef %0) local_unnamed_addr #0 !dbg !219 {
    #dbg_value(ptr %0, !221, !DIExpression(), !235)
  %2 = load i32, ptr %0, align 4, !dbg !236
  %3 = icmp eq i32 %2, 1, !dbg !238
  br i1 %3, label %4, label %21, !dbg !239

4:                                                ; preds = %1
  %5 = tail call ptr @Battle_GetWork5A8() #12, !dbg !240
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !241
    #dbg_value(ptr addrspace(271) %6, !222, !DIExpression(), !235)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !242
  br i1 %7, label %21, label %8, !dbg !244

8:                                                ; preds = %4
  %9 = load i32, ptr addrspace(271) %6, align 4, !dbg !245
  %10 = add nsw i32 %9, 1, !dbg !246
    #dbg_value(i32 %10, !234, !DIExpression(), !235)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !247
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !247
  %13 = icmp slt i32 %10, %12, !dbg !249
  br i1 %13, label %14, label %21, !dbg !250

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !251
  %16 = getelementptr inbounds [100 x i8], ptr addrspace(271) %15, i32 %10, !dbg !254
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !255
  %18 = tail call i32 @BtlMember_Replace(ptr noundef nonnull %0, ptr noundef %17) #13, !dbg !256
  %19 = icmp sgt i32 %18, -1, !dbg !257
  br i1 %19, label %20, label %21, !dbg !258

20:                                               ; preds = %14
  store i32 %10, ptr addrspace(271) %6, align 4, !dbg !259
  br label %21, !dbg !261

21:                                               ; preds = %8, %20, %14, %4, %1
  ret void, !dbg !262
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local ptr @Battle_GetWork5A8() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 5) i32 @BtlMember_Replace(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !267 {
    #dbg_value(ptr %0, !272, !DIExpression(), !279)
    #dbg_value(ptr %1, !273, !DIExpression(), !279)
    #dbg_value(i32 -1, !274, !DIExpression(), !279)
    #dbg_value(i32 0, !275, !DIExpression(), !279)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  %4 = load i32, ptr %3, align 4
    #dbg_value(i64 0, !275, !DIExpression(), !279)
  %5 = icmp eq i32 %4, 0, !dbg !280
  br i1 %5, label %16, label %6, !dbg !284

6:                                                ; preds = %2
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 0, !291, !DIExpression(), !292)
  %7 = getelementptr i8, ptr %0, i64 2532, !dbg !294
  %8 = load i32, ptr %7, align 4, !dbg !295
  %9 = icmp slt i32 %8, 1, !dbg !296
  br i1 %9, label %42, label %10, !dbg !297

10:                                               ; preds = %6
    #dbg_value(i64 1, !275, !DIExpression(), !279)
  %11 = icmp eq i32 %4, 1, !dbg !298
  br i1 %11, label %22, label %12, !dbg !299

12:                                               ; preds = %10
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 1, !291, !DIExpression(), !292)
  %13 = getelementptr i8, ptr %0, i64 2696, !dbg !300
  %14 = load i32, ptr %13, align 4, !dbg !295
  %15 = icmp slt i32 %14, 1, !dbg !301
  br i1 %15, label %42, label %20, !dbg !302

16:                                               ; preds = %2
    #dbg_value(i64 1, !275, !DIExpression(), !279)
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 1, !291, !DIExpression(), !292)
  %17 = getelementptr i8, ptr %0, i64 2696, !dbg !303
  %18 = load i32, ptr %17, align 4, !dbg !295
  %19 = icmp slt i32 %18, 1, !dbg !304
  br i1 %19, label %42, label %22, !dbg !305

20:                                               ; preds = %12
    #dbg_value(i64 2, !275, !DIExpression(), !279)
  %21 = icmp eq i32 %4, 2, !dbg !306
  br i1 %21, label %32, label %22, !dbg !307

22:                                               ; preds = %16, %10, %20
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 2, !291, !DIExpression(), !292)
  %23 = getelementptr i8, ptr %0, i64 2860, !dbg !308
  %24 = load i32, ptr %23, align 4, !dbg !295
  %25 = icmp slt i32 %24, 1, !dbg !309
  br i1 %25, label %42, label %26, !dbg !310

26:                                               ; preds = %22
    #dbg_value(i64 3, !275, !DIExpression(), !279)
  %27 = icmp eq i32 %4, 3, !dbg !311
  br i1 %27, label %38, label %28, !dbg !312

28:                                               ; preds = %26
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 3, !291, !DIExpression(), !292)
  %29 = getelementptr i8, ptr %0, i64 3024, !dbg !313
  %30 = load i32, ptr %29, align 4, !dbg !295
  %31 = icmp slt i32 %30, 1, !dbg !314
  br i1 %31, label %42, label %36, !dbg !315

32:                                               ; preds = %20
    #dbg_value(i64 3, !275, !DIExpression(), !279)
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 3, !291, !DIExpression(), !292)
  %33 = getelementptr i8, ptr %0, i64 3024, !dbg !316
  %34 = load i32, ptr %33, align 4, !dbg !295
  %35 = icmp slt i32 %34, 1, !dbg !317
  br i1 %35, label %42, label %38, !dbg !318

36:                                               ; preds = %28
    #dbg_value(i64 4, !275, !DIExpression(), !279)
  %37 = icmp eq i32 %4, 4, !dbg !319
  br i1 %37, label %101, label %38, !dbg !320

38:                                               ; preds = %32, %26, %36
    #dbg_value(ptr %0, !285, !DIExpression(), !292)
    #dbg_value(i64 4, !291, !DIExpression(), !292)
  %39 = getelementptr i8, ptr %0, i64 3188, !dbg !321
  %40 = load i32, ptr %39, align 4, !dbg !295
  %41 = icmp slt i32 %40, 1, !dbg !322
  br i1 %41, label %42, label %101, !dbg !323

42:                                               ; preds = %32, %16, %38, %28, %22, %12, %6
  %43 = phi i32 [ 0, %6 ], [ 1, %12 ], [ 2, %22 ], [ 3, %28 ], [ 4, %38 ], [ 1, %16 ], [ 3, %32 ]
    #dbg_value(i32 %43, !274, !DIExpression(), !279)
  %44 = add nuw nsw i32 %43, 1, !dbg !324
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 2456, !dbg !325
  %46 = load i32, ptr %45, align 4, !dbg !325
  %47 = tail call i32 @BtlUtil_Max(i32 noundef %44, i32 noundef %46) #12, !dbg !326
  store i32 %47, ptr %45, align 4, !dbg !327
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !328
  %49 = zext nneg i32 %43 to i64, !dbg !329
  %50 = getelementptr inbounds nuw %struct.BtlMember, ptr %48, i64 %49, !dbg !330
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !331
    #dbg_value(ptr addrspace(271) %51, !276, !DIExpression(), !279)
  %52 = tail call ptr @memset(ptr noundef nonnull %50, i32 noundef 0, i32 noundef 164) #12, !dbg !332
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !333
  store i32 1, ptr addrspace(271) %53, align 4, !dbg !334
  %54 = load i32, ptr %1, align 4, !dbg !335
  store i32 %54, ptr addrspace(271) %51, align 4, !dbg !336
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !337
  %56 = load i32, ptr %55, align 4, !dbg !338
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !339
  store i32 %56, ptr addrspace(271) %57, align 4, !dbg !340
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !341
  %59 = load i32, ptr %58, align 4, !dbg !342
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 56, !dbg !343
  store i32 %59, ptr addrspace(271) %60, align 4, !dbg !344
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !345
  %62 = load i32, ptr %61, align 4, !dbg !346
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 60, !dbg !347
  store i32 %62, ptr addrspace(271) %63, align 4, !dbg !348
    #dbg_value(i32 0, !275, !DIExpression(), !279)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 40
    #dbg_value(i64 0, !275, !DIExpression(), !279)
  %66 = load i32, ptr %64, align 4, !dbg !349
  store i32 %66, ptr addrspace(271) %65, align 4, !dbg !352
    #dbg_value(i64 1, !275, !DIExpression(), !279)
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !353
  %68 = load i32, ptr %67, align 4, !dbg !354
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 44, !dbg !355
  store i32 %68, ptr addrspace(271) %69, align 4, !dbg !356
    #dbg_value(i64 2, !275, !DIExpression(), !279)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !353
  %71 = load i32, ptr %70, align 4, !dbg !357
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 48, !dbg !355
  store i32 %71, ptr addrspace(271) %72, align 4, !dbg !358
    #dbg_value(i64 3, !275, !DIExpression(), !279)
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !353
  %74 = load i32, ptr %73, align 4, !dbg !359
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 52, !dbg !355
  store i32 %74, ptr addrspace(271) %75, align 4, !dbg !360
    #dbg_value(i64 4, !275, !DIExpression(), !279)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !361
  %77 = load float, ptr %76, align 4, !dbg !361
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !362
  %79 = load i32, ptr %78, align 4, !dbg !362
  tail call void @BtlMember_LoadParams(ptr noundef nonnull %0, i32 noundef %43, i32 noundef 1, float noundef %77, i32 noundef %79) #13, !dbg !363
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !364
  %81 = load i32, ptr %80, align 4, !dbg !365
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 12, !dbg !366
  store i32 %81, ptr addrspace(271) %82, align 4, !dbg !367
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !368
  %84 = load i32, ptr %83, align 4, !dbg !369
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !370
  store i32 %84, ptr addrspace(271) %85, align 4, !dbg !371
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !372
  %87 = load i32, ptr %86, align 4, !dbg !373
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 20, !dbg !374
  store i32 %87, ptr addrspace(271) %88, align 4, !dbg !375
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !376
  %90 = load i32, ptr %89, align 4, !dbg !377
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 24, !dbg !378
  store i32 %90, ptr addrspace(271) %91, align 4, !dbg !379
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !380
  %93 = load i32, ptr %92, align 4, !dbg !381
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 28, !dbg !382
  store i32 %93, ptr addrspace(271) %94, align 4, !dbg !383
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !384
  %96 = load i32, ptr %95, align 4, !dbg !385
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 32, !dbg !386
  store i32 %96, ptr addrspace(271) %97, align 4, !dbg !387
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !388
  %99 = load i32, ptr %98, align 4, !dbg !389
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !390
  store i32 %99, ptr addrspace(271) %100, align 4, !dbg !391
  br label %101, !dbg !392

101:                                              ; preds = %36, %38, %42
  %102 = phi i32 [ %43, %42 ], [ -1, %38 ], [ -1, %36 ], !dbg !279
  ret i32 %102, !dbg !393
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMember_LoadParams(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, float noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !394 {
    #dbg_value(ptr %0, !398, !DIExpression(), !409)
    #dbg_value(i32 %1, !399, !DIExpression(), !409)
    #dbg_value(i32 %2, !400, !DIExpression(), !409)
    #dbg_value(float %3, !401, !DIExpression(), !409)
    #dbg_value(i32 %4, !402, !DIExpression(), !409)
    #dbg_value(ptr %0, !410, !DIExpression(), !417)
    #dbg_value(i32 %1, !416, !DIExpression(), !417)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !419
  %7 = sext i32 %1 to i64, !dbg !420
  %8 = getelementptr inbounds %struct.BtlMember, ptr %6, i64 %7, !dbg !421
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !422
    #dbg_value(ptr addrspace(271) %9, !403, !DIExpression(), !409)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !423
    #dbg_value(ptr addrspace(271) %10, !404, !DIExpression(), !409)
  %11 = icmp eq i32 %2, 0, !dbg !424
  br i1 %11, label %15, label %12, !dbg !426

12:                                               ; preds = %5
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !427
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !429
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116, !dbg !430
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !431
  br label %26, !dbg !432

15:                                               ; preds = %5
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 116
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !433
  %18 = icmp eq i32 %17, 0, !dbg !434
  br i1 %18, label %26, label %19, !dbg !432

19:                                               ; preds = %15
  %20 = load i32, ptr addrspace(271) %9, align 4, !dbg !435
  %21 = tail call i32 @Port_Beta8UsesMemberStats(i32 noundef %20) #12, !dbg !436
  %22 = icmp eq i32 %21, 0, !dbg !437
  br i1 %22, label %23, label %26, !dbg !438

23:                                               ; preds = %19
  %24 = tail call i32 @Port_BattleScaleMode() #12, !dbg !439
  %25 = icmp eq i32 %24, 3, !dbg !440
  br i1 %25, label %77, label %26, !dbg !441

26:                                               ; preds = %12, %23, %19, %15
  %27 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !442
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 48, !dbg !443
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !443
  %30 = load i32, ptr addrspace(271) %9, align 4, !dbg !444
  %31 = getelementptr inbounds %struct.BtlMemberParam, ptr addrspace(271) %29, i32 %30, !dbg !442
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !445
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !446
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !447
  %34 = load i32, ptr addrspace(271) %9, align 4, !dbg !448
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !450
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !450
  %37 = tail call i32 @Port_BattleScaleHealth(i32 noundef %34, i32 noundef %36, i32 noundef %32) #12, !dbg !451
  store i32 %37, ptr addrspace(271) %33, align 4, !dbg !452
    #dbg_value(ptr %0, !453, !DIExpression(), !464)
    #dbg_value(i32 %1, !458, !DIExpression(), !464)
    #dbg_value(i32 100, !459, !DIExpression(), !464)
    #dbg_value(ptr %0, !410, !DIExpression(), !467)
    #dbg_value(i32 %1, !416, !DIExpression(), !467)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !464)
    #dbg_value(!DIArgList(i32 1, i32 4), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !464)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !469
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !469
  %40 = and i32 %39, 16, !dbg !470
  %41 = icmp eq i32 %40, 0, !dbg !470
  br i1 %41, label %42, label %48, !dbg !471

42:                                               ; preds = %26
    #dbg_value(ptr %0, !453, !DIExpression(), !472)
    #dbg_value(i32 %1, !458, !DIExpression(), !472)
    #dbg_value(i32 99, !459, !DIExpression(), !472)
    #dbg_value(ptr %0, !410, !DIExpression(), !475)
    #dbg_value(i32 %1, !416, !DIExpression(), !475)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !472)
    #dbg_value(!DIArgList(i32 1, i32 3), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !472)
  %43 = and i32 %39, 8, !dbg !477
  %44 = icmp eq i32 %43, 0, !dbg !477
  br i1 %44, label %45, label %48, !dbg !478

45:                                               ; preds = %42
    #dbg_value(ptr %0, !453, !DIExpression(), !479)
    #dbg_value(i32 %1, !458, !DIExpression(), !479)
    #dbg_value(i32 98, !459, !DIExpression(), !479)
    #dbg_value(ptr %0, !410, !DIExpression(), !482)
    #dbg_value(i32 %1, !416, !DIExpression(), !482)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !479)
    #dbg_value(!DIArgList(i32 1, i32 2), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !479)
  %46 = and i32 %39, 4, !dbg !484
  %47 = icmp eq i32 %46, 0, !dbg !484
  br i1 %47, label %51, label %48, !dbg !485

48:                                               ; preds = %45, %42, %26
  %49 = phi i32 [ 30000, %26 ], [ 20000, %42 ], [ 10000, %45 ]
  %50 = add nsw i32 %37, %49, !dbg !486
  store i32 %50, ptr addrspace(271) %33, align 4, !dbg !486
  br label %51, !dbg !487

51:                                               ; preds = %48, %45
  %52 = phi i32 [ %37, %45 ], [ %50, %48 ]
    #dbg_value(ptr %0, !453, !DIExpression(), !489)
    #dbg_value(i32 %1, !458, !DIExpression(), !489)
    #dbg_value(i32 103, !459, !DIExpression(), !489)
    #dbg_value(ptr %0, !410, !DIExpression(), !491)
    #dbg_value(i32 %1, !416, !DIExpression(), !491)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !489)
    #dbg_value(!DIArgList(i32 1, i32 7), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !489)
  %53 = and i32 %39, 128, !dbg !487
  %54 = icmp eq i32 %53, 0, !dbg !487
  br i1 %54, label %55, label %61, !dbg !493

55:                                               ; preds = %51
    #dbg_value(ptr %0, !453, !DIExpression(), !494)
    #dbg_value(i32 %1, !458, !DIExpression(), !494)
    #dbg_value(i32 102, !459, !DIExpression(), !494)
    #dbg_value(ptr %0, !410, !DIExpression(), !497)
    #dbg_value(i32 %1, !416, !DIExpression(), !497)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !494)
    #dbg_value(!DIArgList(i32 1, i32 6), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !494)
  %56 = and i32 %39, 64, !dbg !499
  %57 = icmp eq i32 %56, 0, !dbg !499
  br i1 %57, label %58, label %61, !dbg !500

58:                                               ; preds = %55
    #dbg_value(ptr %0, !453, !DIExpression(), !501)
    #dbg_value(i32 %1, !458, !DIExpression(), !501)
    #dbg_value(i32 101, !459, !DIExpression(), !501)
    #dbg_value(ptr %0, !410, !DIExpression(), !504)
    #dbg_value(i32 %1, !416, !DIExpression(), !504)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !501)
    #dbg_value(!DIArgList(i32 1, i32 5), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !501)
  %59 = and i32 %39, 32, !dbg !506
  %60 = icmp eq i32 %59, 0, !dbg !506
  br i1 %60, label %64, label %61, !dbg !507

61:                                               ; preds = %58, %55, %51
  %62 = phi i32 [ -30000, %51 ], [ -20000, %55 ], [ -10000, %58 ]
  %63 = add nsw i32 %52, %62, !dbg !508
  store i32 %63, ptr addrspace(271) %33, align 4, !dbg !508
  br label %64, !dbg !509

64:                                               ; preds = %61, %58
  %65 = phi i32 [ %52, %58 ], [ %63, %61 ], !dbg !510
  %66 = tail call i32 @BtlUtil_Max(i32 noundef %65, i32 noundef 10000) #12, !dbg !509
  store i32 %66, ptr addrspace(271) %33, align 4, !dbg !511
  %67 = load i32, ptr %0, align 4, !dbg !512
  %68 = tail call i32 @Port_ScenarioHealthMax(i32 noundef %67, i32 noundef %66) #12, !dbg !514
  store i32 %68, ptr addrspace(271) %33, align 4, !dbg !515
  %69 = load i32, ptr addrspace(271) %9, align 4, !dbg !516
  %70 = tail call i32 @Port_PotaraHealthBars(i32 noundef %69) #12, !dbg !517
    #dbg_value(i32 %70, !405, !DIExpression(), !518)
  %71 = icmp sgt i32 %70, 0, !dbg !519
  br i1 %71, label %72, label %77, !dbg !521

72:                                               ; preds = %64
  %73 = load i32, ptr addrspace(271) %33, align 4, !dbg !522
  %74 = mul nuw nsw i32 %70, 10000, !dbg !523
  %75 = icmp sgt i32 %73, %74, !dbg !524
  br i1 %75, label %76, label %77, !dbg !525

76:                                               ; preds = %72
  store i32 %74, ptr addrspace(271) %33, align 4, !dbg !526
  br label %77, !dbg !527

77:                                               ; preds = %64, %72, %76, %23
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !528
  store i32 100000, ptr addrspace(271) %78, align 4, !dbg !529
  %79 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !530
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 48, !dbg !531
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !531
  %82 = load i32, ptr addrspace(271) %9, align 4, !dbg !532
  %83 = getelementptr inbounds %struct.BtlMemberParam, ptr addrspace(271) %81, i32 %82, !dbg !530
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 12, !dbg !533
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !533
  %86 = mul nsw i32 %85, 100000, !dbg !534
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !535
  store i32 %86, ptr addrspace(271) %87, align 4, !dbg !536
  br i1 %11, label %140, label %88, !dbg !537

88:                                               ; preds = %77
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !539
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !539
  %91 = sitofp i32 %90 to float, !dbg !541
  %92 = fmul float %3, %91, !dbg !542
  %93 = fdiv float %92, 1.000000e+02, !dbg !543
  %94 = fptosi float %93 to i32, !dbg !544
  store i32 %94, ptr addrspace(271) %10, align 4, !dbg !545
  %95 = tail call i32 @BtlUtil_Max(i32 noundef %94, i32 noundef 1) #12, !dbg !546
  store i32 %95, ptr addrspace(271) %10, align 4, !dbg !547
  %96 = load i32, ptr addrspace(271) %89, align 4, !dbg !548
  %97 = tail call i32 @BtlUtil_Max(i32 noundef %96, i32 noundef %95) #12, !dbg !549
  store i32 %97, ptr addrspace(271) %89, align 4, !dbg !550
  %98 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !551
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 48, !dbg !552
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !552
  %101 = load i32, ptr addrspace(271) %9, align 4, !dbg !553
  %102 = getelementptr inbounds %struct.BtlMemberParam, ptr addrspace(271) %100, i32 %101, !dbg !551
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !554
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !555
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !556
  store i32 %104, ptr addrspace(271) %105, align 4, !dbg !557
    #dbg_value(ptr %0, !453, !DIExpression(), !558)
    #dbg_value(i32 %1, !458, !DIExpression(), !558)
    #dbg_value(i32 24, !459, !DIExpression(), !558)
    #dbg_value(ptr %0, !410, !DIExpression(), !561)
    #dbg_value(i32 %1, !416, !DIExpression(), !561)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !558)
    #dbg_value(!DIArgList(i32 1, i32 24), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !558)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !563
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !564
  %108 = and i32 %107, 16777216, !dbg !565
  %109 = icmp eq i32 %108, 0, !dbg !565
  br i1 %109, label %110, label %125, !dbg !566

110:                                              ; preds = %88
    #dbg_value(ptr %0, !453, !DIExpression(), !567)
    #dbg_value(i32 %1, !458, !DIExpression(), !567)
    #dbg_value(i32 25, !459, !DIExpression(), !567)
    #dbg_value(ptr %0, !410, !DIExpression(), !570)
    #dbg_value(i32 %1, !416, !DIExpression(), !570)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !567)
    #dbg_value(!DIArgList(i32 1, i32 25), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !567)
  %111 = and i32 %107, 33554432, !dbg !572
  %112 = icmp eq i32 %111, 0, !dbg !572
  br i1 %112, label %115, label %113, !dbg !573

113:                                              ; preds = %110
  %114 = load i32, ptr addrspace(271) %78, align 4, !dbg !574
  br label %125, !dbg !576

115:                                              ; preds = %110
    #dbg_value(ptr %0, !453, !DIExpression(), !577)
    #dbg_value(i32 %1, !458, !DIExpression(), !577)
    #dbg_value(i32 23, !459, !DIExpression(), !577)
    #dbg_value(ptr %0, !410, !DIExpression(), !580)
    #dbg_value(i32 %1, !416, !DIExpression(), !580)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !577)
    #dbg_value(!DIArgList(i32 1, i32 23), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !577)
  %116 = and i32 %107, 8388608, !dbg !582
  %117 = icmp eq i32 %116, 0, !dbg !582
  br i1 %117, label %120, label %118, !dbg !583

118:                                              ; preds = %115
  %119 = add nsw i32 %104, 40000, !dbg !584
  br label %125, !dbg !586

120:                                              ; preds = %115
    #dbg_value(ptr %0, !453, !DIExpression(), !587)
    #dbg_value(i32 %1, !458, !DIExpression(), !587)
    #dbg_value(i32 22, !459, !DIExpression(), !587)
    #dbg_value(ptr %0, !410, !DIExpression(), !590)
    #dbg_value(i32 %1, !416, !DIExpression(), !590)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !587)
    #dbg_value(!DIArgList(i32 1, i32 22), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !587)
  %121 = and i32 %107, 4194304, !dbg !592
  %122 = icmp eq i32 %121, 0, !dbg !592
  br i1 %122, label %127, label %123, !dbg !593

123:                                              ; preds = %120
  %124 = add nsw i32 %104, 20000, !dbg !594
  br label %125, !dbg !596

125:                                              ; preds = %88, %118, %123, %113
  %126 = phi i32 [ %114, %113 ], [ %124, %123 ], [ %119, %118 ], [ 0, %88 ]
  store i32 %126, ptr addrspace(271) %105, align 4, !dbg !597
  br label %127, !dbg !598

127:                                              ; preds = %125, %120
  %128 = phi i32 [ %104, %120 ], [ %126, %125 ], !dbg !599
  %129 = load i32, ptr addrspace(271) %78, align 4, !dbg !598
  %130 = tail call i32 @BtlUtil_Min(i32 noundef %128, i32 noundef %129) #12, !dbg !600
  store i32 %130, ptr addrspace(271) %105, align 4, !dbg !601
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !602
  store i32 0, ptr addrspace(271) %131, align 4, !dbg !603
    #dbg_value(ptr %0, !453, !DIExpression(), !604)
    #dbg_value(i32 %1, !458, !DIExpression(), !604)
    #dbg_value(i32 26, !459, !DIExpression(), !604)
    #dbg_value(ptr %0, !410, !DIExpression(), !607)
    #dbg_value(i32 %1, !416, !DIExpression(), !607)
    #dbg_value(ptr addrspace(271) %9, !460, !DIExpression(), !604)
    #dbg_value(!DIArgList(i32 1, i32 26), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !604)
  %132 = load i32, ptr addrspace(271) %106, align 4, !dbg !609
  %133 = and i32 %132, 67108864, !dbg !610
  %134 = icmp eq i32 %133, 0, !dbg !610
  br i1 %134, label %137, label %135, !dbg !611

135:                                              ; preds = %127
  %136 = load i32, ptr addrspace(271) %87, align 4, !dbg !612
  store i32 %136, ptr addrspace(271) %131, align 4, !dbg !614
  br label %137, !dbg !615

137:                                              ; preds = %135, %127
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !616
  store i32 %4, ptr addrspace(271) %138, align 4, !dbg !617
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 92, !dbg !618
  store i32 0, ptr addrspace(271) %139, align 4, !dbg !619
  br label %140, !dbg !620

140:                                              ; preds = %137, %77
  ret void, !dbg !621
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @BtlMember_Get(ptr noundef readnone captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !411 {
    #dbg_value(ptr %0, !410, !DIExpression(), !622)
    #dbg_value(i32 %1, !416, !DIExpression(), !622)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !623
  %4 = sext i32 %1 to i64, !dbg !624
  %5 = getelementptr inbounds %struct.BtlMember, ptr %3, i64 %4, !dbg !625
  ret ptr %5, !dbg !626
}

; Function Attrs: noimplicitfloat
declare !dbg !627 dso_local i32 @Port_Beta8UsesMemberStats(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !630 dso_local i32 @Port_BattleScaleMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !633 dso_local i32 @Port_BattleScaleHealth(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasAbilityOf(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !454 {
    #dbg_value(ptr %0, !453, !DIExpression(), !636)
    #dbg_value(i32 %1, !458, !DIExpression(), !636)
    #dbg_value(i32 %2, !459, !DIExpression(), !636)
    #dbg_value(ptr %0, !410, !DIExpression(), !637)
    #dbg_value(i32 %1, !416, !DIExpression(), !637)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !639
  %5 = sext i32 %1 to i64, !dbg !640
  %6 = getelementptr inbounds %struct.BtlMember, ptr %4, i64 %5, !dbg !641
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !642
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !636)
  %8 = and i32 %2, 31, !dbg !643
    #dbg_value(!DIArgList(i32 1, i32 %8), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !636)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !644
  %10 = ashr i32 %2, 5, !dbg !645
  %11 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %10, !dbg !646
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !646
  %13 = lshr i32 %12, %8, !dbg !647
  %14 = and i32 %13, 1, !dbg !647
  ret i32 %14, !dbg !648
}

; Function Attrs: noimplicitfloat
declare !dbg !649 dso_local i32 @BtlUtil_Max(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !652 dso_local i32 @Port_ScenarioHealthMax(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !655 dso_local i32 @Port_PotaraHealthBars(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !656 dso_local i32 @BtlUtil_Min(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local nonnull ptr @BtlMember_GetActive(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #4 !dbg !657 {
    #dbg_value(ptr %0, !661, !DIExpression(), !662)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !663
  %3 = load i32, ptr %2, align 4, !dbg !663
    #dbg_value(ptr %0, !410, !DIExpression(), !664)
    #dbg_value(i32 %3, !416, !DIExpression(), !664)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !666
  %5 = sext i32 %3 to i64, !dbg !667
  %6 = getelementptr inbounds %struct.BtlMember, ptr %4, i64 %5, !dbg !668
  ret ptr %6, !dbg !669
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local ptr @BtlMember_FindPresent(ptr noundef readonly captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !670 {
    #dbg_value(ptr %0, !672, !DIExpression(), !675)
    #dbg_value(i32 %1, !673, !DIExpression(), !675)
    #dbg_value(i32 0, !674, !DIExpression(), !675)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !676
  br i1 %5, label %6, label %21, !dbg !678

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  %8 = zext nneg i32 %4 to i64, !dbg !679
  br label %9, !dbg !678

9:                                                ; preds = %6, %18
  %10 = phi i64 [ 0, %6 ], [ %19, %18 ]
    #dbg_value(i64 %10, !674, !DIExpression(), !675)
    #dbg_value(ptr %0, !410, !DIExpression(), !680)
    #dbg_value(i64 %10, !416, !DIExpression(), !680)
  %11 = getelementptr inbounds nuw %struct.BtlMember, ptr %7, i64 %10, !dbg !684
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !685
  %13 = load i32, ptr %12, align 4, !dbg !685
  %14 = icmp eq i32 %13, 0, !dbg !686
  br i1 %14, label %18, label %15, !dbg !687

15:                                               ; preds = %9
    #dbg_value(ptr %0, !410, !DIExpression(), !688)
    #dbg_value(i64 %10, !416, !DIExpression(), !688)
  %16 = load i32, ptr %11, align 4, !dbg !690
  %17 = icmp eq i32 %16, %1, !dbg !691
  br i1 %17, label %21, label %18, !dbg !692

18:                                               ; preds = %9, %15
  %19 = add nuw nsw i64 %10, 1, !dbg !693
    #dbg_value(i64 %19, !674, !DIExpression(), !675)
  %20 = icmp eq i64 %19, %8, !dbg !679
  br i1 %20, label %21, label %9, !dbg !694, !llvm.loop !695

21:                                               ; preds = %18, %15, %2
  %22 = phi ptr [ null, %2 ], [ %11, %15 ], [ null, %18 ], !dbg !675
  ret ptr %22, !dbg !698
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlMember_FindPresentIndex(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !699 {
    #dbg_value(ptr %0, !703, !DIExpression(), !706)
    #dbg_value(i32 %1, !704, !DIExpression(), !706)
    #dbg_value(i32 0, !705, !DIExpression(), !706)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %4 = load i32, ptr %3, align 4
  %5 = icmp sgt i32 %4, 0, !dbg !707
  br i1 %5, label %6, label %23, !dbg !709

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  %8 = zext nneg i32 %4 to i64, !dbg !710
  br label %9, !dbg !709

9:                                                ; preds = %6, %18
  %10 = phi i64 [ 0, %6 ], [ %19, %18 ]
    #dbg_value(i64 %10, !705, !DIExpression(), !706)
    #dbg_value(ptr %0, !410, !DIExpression(), !711)
    #dbg_value(i64 %10, !416, !DIExpression(), !711)
  %11 = getelementptr inbounds nuw %struct.BtlMember, ptr %7, i64 %10, !dbg !715
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !716
  %13 = load i32, ptr %12, align 4, !dbg !716
  %14 = icmp eq i32 %13, 0, !dbg !717
  br i1 %14, label %18, label %15, !dbg !718

15:                                               ; preds = %9
    #dbg_value(ptr %0, !410, !DIExpression(), !719)
    #dbg_value(i64 %10, !416, !DIExpression(), !719)
  %16 = load i32, ptr %11, align 4, !dbg !721
  %17 = icmp eq i32 %16, %1, !dbg !722
  br i1 %17, label %21, label %18, !dbg !723

18:                                               ; preds = %9, %15
  %19 = add nuw nsw i64 %10, 1, !dbg !724
    #dbg_value(i64 %19, !705, !DIExpression(), !706)
  %20 = icmp eq i64 %19, %8, !dbg !710
  br i1 %20, label %23, label %9, !dbg !725, !llvm.loop !726

21:                                               ; preds = %15
  %22 = trunc nuw nsw i64 %10 to i32
  br label %23, !dbg !729

23:                                               ; preds = %18, %21, %2
  %24 = phi i32 [ -1, %2 ], [ %22, %21 ], [ -1, %18 ], !dbg !706
  ret i32 %24, !dbg !729
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @BtlMember_GetGauge(ptr noundef readnone captures(ret: address, provenance) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !286 {
    #dbg_value(ptr %0, !285, !DIExpression(), !730)
    #dbg_value(i32 %1, !291, !DIExpression(), !730)
    #dbg_value(ptr %0, !410, !DIExpression(), !731)
    #dbg_value(i32 %1, !416, !DIExpression(), !731)
  %3 = sext i32 %1 to i64, !dbg !733
  %4 = getelementptr %struct.BtlMember, ptr %0, i64 %3, !dbg !734
  %5 = getelementptr i8, ptr %4, i64 2532, !dbg !735
  ret ptr %5, !dbg !736
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local ptr @BtlMember_GetActiveGauge(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #4 !dbg !737 {
    #dbg_value(ptr %0, !741, !DIExpression(), !742)
    #dbg_value(ptr %0, !661, !DIExpression(), !743)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !745
  %3 = load i32, ptr %2, align 4, !dbg !745
    #dbg_value(ptr %0, !410, !DIExpression(), !746)
    #dbg_value(i32 %3, !416, !DIExpression(), !746)
  %4 = sext i32 %3 to i64, !dbg !748
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !749
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !750
  ret ptr %6, !dbg !751
}

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local range(i32 -2147483648, 2147483647) i32 @BtlMember_FindIndex(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !756 {
    #dbg_value(ptr %0, !758, !DIExpression(), !761)
    #dbg_value(i32 %1, !759, !DIExpression(), !761)
    #dbg_value(i32 0, !760, !DIExpression(), !761)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !762
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %5 = load i32, ptr %4, align 4
  %6 = icmp sgt i32 %5, 0, !dbg !767
  br i1 %6, label %7, label %19, !dbg !768

7:                                                ; preds = %2
  %8 = zext nneg i32 %5 to i64, !dbg !769
  br label %9, !dbg !770

9:                                                ; preds = %7, %14
  %10 = phi i64 [ 0, %7 ], [ %15, %14 ]
    #dbg_value(i64 %10, !760, !DIExpression(), !761)
    #dbg_value(ptr %0, !410, !DIExpression(), !771)
    #dbg_value(i64 %10, !416, !DIExpression(), !771)
  %11 = getelementptr inbounds nuw %struct.BtlMember, ptr %3, i64 %10, !dbg !772
  %12 = load i32, ptr %11, align 4, !dbg !773
  %13 = icmp eq i32 %12, %1, !dbg !774
  br i1 %13, label %17, label %14, !dbg !775

14:                                               ; preds = %9
  %15 = add nuw nsw i64 %10, 1, !dbg !776
    #dbg_value(i64 %15, !760, !DIExpression(), !761)
  %16 = icmp eq i64 %15, %8, !dbg !769
  br i1 %16, label %19, label %9, !dbg !777, !llvm.loop !778

17:                                               ; preds = %9
  %18 = trunc nuw nsw i64 %10 to i32
  br label %19, !dbg !780

19:                                               ; preds = %14, %17, %2
  %20 = phi i32 [ -1, %2 ], [ %18, %17 ], [ -1, %14 ], !dbg !761
  ret i32 %20, !dbg !780
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlMember_SetActiveIndex(ptr noundef writeonly captures(none) initializes((2452, 2456)) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !781 {
    #dbg_value(ptr %0, !785, !DIExpression(), !787)
    #dbg_value(i32 %1, !786, !DIExpression(), !787)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !788
  store i32 %1, ptr %3, align 4, !dbg !789
  ret void, !dbg !790
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @BtlMember_CountAlive(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !791 {
    #dbg_value(ptr %0, !795, !DIExpression(), !798)
    #dbg_value(i32 0, !796, !DIExpression(), !798)
    #dbg_value(i32 0, !797, !DIExpression(), !798)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %3 = load i32, ptr %2, align 4
  %4 = icmp sgt i32 %3, 0, !dbg !799
  br i1 %4, label %5, label %58, !dbg !801

5:                                                ; preds = %1
  %6 = zext nneg i32 %3 to i64, !dbg !802
  %7 = and i64 %6, 1, !dbg !803
  %8 = icmp eq i32 %3, 1, !dbg !803
  br i1 %8, label %44, label %9, !dbg !803

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483646, !dbg !803
  br label %11, !dbg !803

11:                                               ; preds = %37, %9
  %12 = phi i64 [ 0, %9 ], [ %39, %37 ]
  %13 = phi i32 [ 0, %9 ], [ %38, %37 ]
  %14 = phi i64 [ 0, %9 ], [ %40, %37 ]
    #dbg_value(i64 %12, !797, !DIExpression(), !798)
    #dbg_value(i32 %13, !796, !DIExpression(), !798)
    #dbg_value(ptr %0, !410, !DIExpression(), !804)
    #dbg_value(i64 %12, !416, !DIExpression(), !804)
  %15 = getelementptr %struct.BtlMember, ptr %0, i64 %12, !dbg !808
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 2476, !dbg !809
  %17 = load i32, ptr %16, align 4, !dbg !809
  %18 = icmp eq i32 %17, 0, !dbg !810
  br i1 %18, label %25, label %19, !dbg !811

19:                                               ; preds = %11
    #dbg_value(ptr %0, !285, !DIExpression(), !812)
    #dbg_value(i64 %12, !291, !DIExpression(), !812)
    #dbg_value(ptr %0, !410, !DIExpression(), !816)
    #dbg_value(i64 %12, !416, !DIExpression(), !816)
  %20 = getelementptr i8, ptr %15, i64 2532, !dbg !818
  %21 = load i32, ptr %20, align 4, !dbg !819
  %22 = icmp sgt i32 %21, 0, !dbg !820
  %23 = zext i1 %22 to i32, !dbg !821
  %24 = add nsw i32 %13, %23, !dbg !821
  br label %25, !dbg !821

25:                                               ; preds = %19, %11
  %26 = phi i32 [ %13, %11 ], [ %24, %19 ], !dbg !798
    #dbg_value(i32 %26, !796, !DIExpression(), !798)
    #dbg_value(i64 %12, !797, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !798)
    #dbg_value(ptr %0, !410, !DIExpression(), !804)
    #dbg_value(i64 %12, !416, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !804)
  %27 = getelementptr %struct.BtlMember, ptr %0, i64 %12, !dbg !822
  %28 = getelementptr i8, ptr %27, i64 2640, !dbg !809
  %29 = load i32, ptr %28, align 4, !dbg !809
  %30 = icmp eq i32 %29, 0, !dbg !823
  br i1 %30, label %37, label %31, !dbg !824

31:                                               ; preds = %25
    #dbg_value(ptr %0, !285, !DIExpression(), !812)
    #dbg_value(i64 %12, !291, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !812)
    #dbg_value(ptr %0, !410, !DIExpression(), !816)
    #dbg_value(i64 %12, !416, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !816)
  %32 = getelementptr i8, ptr %27, i64 2696, !dbg !825
  %33 = load i32, ptr %32, align 4, !dbg !819
  %34 = icmp sgt i32 %33, 0, !dbg !826
  %35 = zext i1 %34 to i32, !dbg !827
  %36 = add nsw i32 %26, %35, !dbg !827
  br label %37, !dbg !827

37:                                               ; preds = %31, %25
  %38 = phi i32 [ %26, %25 ], [ %36, %31 ], !dbg !798
    #dbg_value(i32 %38, !796, !DIExpression(), !798)
  %39 = add nuw nsw i64 %12, 2, !dbg !828
    #dbg_value(i64 %39, !797, !DIExpression(), !798)
  %40 = add i64 %14, 2, !dbg !829
  %41 = icmp eq i64 %40, %10, !dbg !829
  br i1 %41, label %42, label %11, !dbg !829, !llvm.loop !830

42:                                               ; preds = %37
  %43 = icmp eq i64 %7, 0, !dbg !832
  br i1 %43, label %58, label %44, !dbg !832

44:                                               ; preds = %42, %5
  %45 = phi i64 [ 0, %5 ], [ %39, %42 ]
  %46 = phi i32 [ 0, %5 ], [ %38, %42 ]
  %47 = icmp ne i64 %7, 0, !dbg !811
  tail call void @llvm.assume(i1 %47), !dbg !811
    #dbg_value(i64 %45, !797, !DIExpression(), !798)
    #dbg_value(i32 %46, !796, !DIExpression(), !798)
    #dbg_value(ptr %0, !410, !DIExpression(), !804)
    #dbg_value(i64 %45, !416, !DIExpression(), !804)
  %48 = getelementptr %struct.BtlMember, ptr %0, i64 %45, !dbg !833
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2476, !dbg !809
  %50 = load i32, ptr %49, align 4, !dbg !809
  %51 = icmp eq i32 %50, 0, !dbg !834
  br i1 %51, label %58, label %52, !dbg !835

52:                                               ; preds = %44
    #dbg_value(ptr %0, !285, !DIExpression(), !812)
    #dbg_value(i64 %45, !291, !DIExpression(), !812)
    #dbg_value(ptr %0, !410, !DIExpression(), !816)
    #dbg_value(i64 %45, !416, !DIExpression(), !816)
  %53 = getelementptr i8, ptr %48, i64 2532, !dbg !836
  %54 = load i32, ptr %53, align 4, !dbg !819
  %55 = icmp sgt i32 %54, 0, !dbg !837
  %56 = zext i1 %55 to i32, !dbg !838
  %57 = add nsw i32 %46, %56, !dbg !838
  br label %58, !dbg !838

58:                                               ; preds = %42, %52, %44, %1
  %59 = phi i32 [ 0, %1 ], [ %38, %42 ], [ %46, %44 ], [ %57, %52 ], !dbg !798
  ret i32 %59, !dbg !839
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlMember_GetActiveIndex(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !840 {
    #dbg_value(ptr %0, !842, !DIExpression(), !843)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !844
  %3 = load i32, ptr %2, align 4, !dbg !845
  ret i32 %3, !dbg !846
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMember_GetSwitchTarget(ptr noundef %0) local_unnamed_addr #0 !dbg !847 {
    #dbg_value(ptr %0, !849, !DIExpression(), !850)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2464, !dbg !851
  %3 = load i32, ptr %2, align 4, !dbg !851
    #dbg_value(ptr %0, !285, !DIExpression(), !853)
    #dbg_value(i32 %3, !291, !DIExpression(), !853)
    #dbg_value(ptr %0, !410, !DIExpression(), !855)
    #dbg_value(i32 %3, !416, !DIExpression(), !855)
  %4 = sext i32 %3 to i64, !dbg !857
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !858
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !859
  %7 = load i32, ptr %6, align 4, !dbg !860
  %8 = icmp slt i32 %7, 1, !dbg !861
  br i1 %8, label %9, label %39, !dbg !862

9:                                                ; preds = %1
    #dbg_value(ptr %0, !863, !DIExpression(), !868)
    #dbg_value(i32 0, !866, !DIExpression(), !868)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %11 = load i32, ptr %10, align 4, !dbg !871
  %12 = icmp sgt i32 %11, 0, !dbg !873
  br i1 %12, label %13, label %39, !dbg !874

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  br label %15, !dbg !874

15:                                               ; preds = %34, %13
  %16 = phi i32 [ %11, %13 ], [ %35, %34 ]
  %17 = phi i32 [ 0, %13 ], [ %19, %34 ]
    #dbg_value(i32 %17, !866, !DIExpression(), !868)
  %18 = load i32, ptr %2, align 4, !dbg !875
  %19 = add nuw nsw i32 %17, 1, !dbg !877
  %20 = add i32 %19, %18, !dbg !878
  %21 = srem i32 %20, %16, !dbg !879
    #dbg_value(i32 %21, !867, !DIExpression(), !868)
  %22 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !880
  %23 = icmp eq i32 %22, 0, !dbg !882
  br i1 %23, label %24, label %34, !dbg !883

24:                                               ; preds = %15
  %25 = load i32, ptr %14, align 4, !dbg !884
  %26 = icmp eq i32 %21, %25, !dbg !886
  br i1 %26, label %34, label %27, !dbg !887

27:                                               ; preds = %24
    #dbg_value(ptr %0, !285, !DIExpression(), !888)
    #dbg_value(i32 %21, !291, !DIExpression(), !888)
    #dbg_value(ptr %0, !410, !DIExpression(), !890)
    #dbg_value(i32 %21, !416, !DIExpression(), !890)
  %28 = sext i32 %21 to i64, !dbg !892
  %29 = getelementptr %struct.BtlMember, ptr %0, i64 %28, !dbg !893
  %30 = getelementptr i8, ptr %29, i64 2532, !dbg !894
  %31 = load i32, ptr %30, align 4, !dbg !895
  %32 = icmp sgt i32 %31, 0, !dbg !896
  br i1 %32, label %33, label %34, !dbg !897

33:                                               ; preds = %27
  store i32 %21, ptr %2, align 4, !dbg !898
  br label %39, !dbg !900

34:                                               ; preds = %27, %24, %15
    #dbg_value(i32 %19, !866, !DIExpression(), !868)
  %35 = load i32, ptr %10, align 4, !dbg !871
  %36 = icmp slt i32 %19, %35, !dbg !901
  br i1 %36, label %15, label %37, !dbg !902, !llvm.loop !903

37:                                               ; preds = %34
  %38 = load i32, ptr %2, align 4, !dbg !906
  br label %39, !dbg !906

39:                                               ; preds = %37, %33, %9, %1
  %40 = phi i32 [ %38, %37 ], [ %21, %33 ], [ %3, %9 ], [ %3, %1 ], !dbg !906
  %41 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %40) #12, !dbg !909
  %42 = icmp eq i32 %41, 0, !dbg !910
  br i1 %42, label %71, label %43, !dbg !911

43:                                               ; preds = %39
    #dbg_value(ptr %0, !863, !DIExpression(), !912)
    #dbg_value(i32 0, !866, !DIExpression(), !912)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %45 = load i32, ptr %44, align 4, !dbg !915
  %46 = icmp sgt i32 %45, 0, !dbg !916
  br i1 %46, label %47, label %71, !dbg !917

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  br label %49, !dbg !917

49:                                               ; preds = %68, %47
  %50 = phi i32 [ %45, %47 ], [ %69, %68 ]
  %51 = phi i32 [ 0, %47 ], [ %53, %68 ]
    #dbg_value(i32 %51, !866, !DIExpression(), !912)
  %52 = load i32, ptr %2, align 4, !dbg !918
  %53 = add nuw nsw i32 %51, 1, !dbg !919
  %54 = add i32 %53, %52, !dbg !920
  %55 = srem i32 %54, %50, !dbg !921
    #dbg_value(i32 %55, !867, !DIExpression(), !912)
  %56 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %55) #12, !dbg !922
  %57 = icmp eq i32 %56, 0, !dbg !923
  br i1 %57, label %58, label %68, !dbg !924

58:                                               ; preds = %49
  %59 = load i32, ptr %48, align 4, !dbg !925
  %60 = icmp eq i32 %55, %59, !dbg !926
  br i1 %60, label %68, label %61, !dbg !927

61:                                               ; preds = %58
    #dbg_value(ptr %0, !285, !DIExpression(), !928)
    #dbg_value(i32 %55, !291, !DIExpression(), !928)
    #dbg_value(ptr %0, !410, !DIExpression(), !930)
    #dbg_value(i32 %55, !416, !DIExpression(), !930)
  %62 = sext i32 %55 to i64, !dbg !932
  %63 = getelementptr %struct.BtlMember, ptr %0, i64 %62, !dbg !933
  %64 = getelementptr i8, ptr %63, i64 2532, !dbg !934
  %65 = load i32, ptr %64, align 4, !dbg !935
  %66 = icmp sgt i32 %65, 0, !dbg !936
  br i1 %66, label %67, label %68, !dbg !937

67:                                               ; preds = %61
  store i32 %55, ptr %2, align 4, !dbg !938
  br label %71, !dbg !939

68:                                               ; preds = %61, %58, %49
    #dbg_value(i32 %53, !866, !DIExpression(), !912)
  %69 = load i32, ptr %44, align 4, !dbg !915
  %70 = icmp slt i32 %53, %69, !dbg !940
  br i1 %70, label %49, label %71, !dbg !941, !llvm.loop !942

71:                                               ; preds = %68, %67, %43, %39
  %72 = load i32, ptr %2, align 4, !dbg !945
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !947
  %74 = load i32, ptr %73, align 4, !dbg !947
  %75 = icmp eq i32 %72, %74, !dbg !948
  br i1 %75, label %76, label %104, !dbg !949

76:                                               ; preds = %71
    #dbg_value(ptr %0, !863, !DIExpression(), !950)
    #dbg_value(i32 0, !866, !DIExpression(), !950)
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %78 = load i32, ptr %77, align 4, !dbg !953
  %79 = icmp sgt i32 %78, 0, !dbg !954
  br i1 %79, label %80, label %104, !dbg !955

80:                                               ; preds = %76, %99
  %81 = phi i32 [ %100, %99 ], [ %78, %76 ]
  %82 = phi i32 [ %84, %99 ], [ 0, %76 ]
    #dbg_value(i32 %82, !866, !DIExpression(), !950)
  %83 = load i32, ptr %2, align 4, !dbg !956
  %84 = add nuw nsw i32 %82, 1, !dbg !957
  %85 = add i32 %84, %83, !dbg !958
  %86 = srem i32 %85, %81, !dbg !959
    #dbg_value(i32 %86, !867, !DIExpression(), !950)
  %87 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %86) #12, !dbg !960
  %88 = icmp eq i32 %87, 0, !dbg !961
  br i1 %88, label %89, label %99, !dbg !962

89:                                               ; preds = %80
  %90 = load i32, ptr %73, align 4, !dbg !963
  %91 = icmp eq i32 %86, %90, !dbg !964
  br i1 %91, label %99, label %92, !dbg !965

92:                                               ; preds = %89
    #dbg_value(ptr %0, !285, !DIExpression(), !966)
    #dbg_value(i32 %86, !291, !DIExpression(), !966)
    #dbg_value(ptr %0, !410, !DIExpression(), !968)
    #dbg_value(i32 %86, !416, !DIExpression(), !968)
  %93 = sext i32 %86 to i64, !dbg !970
  %94 = getelementptr %struct.BtlMember, ptr %0, i64 %93, !dbg !971
  %95 = getelementptr i8, ptr %94, i64 2532, !dbg !972
  %96 = load i32, ptr %95, align 4, !dbg !973
  %97 = icmp sgt i32 %96, 0, !dbg !974
  br i1 %97, label %98, label %99, !dbg !975

98:                                               ; preds = %92
  store i32 %86, ptr %2, align 4, !dbg !976
  br label %104, !dbg !977

99:                                               ; preds = %92, %89, %80
    #dbg_value(i32 %84, !866, !DIExpression(), !950)
  %100 = load i32, ptr %77, align 4, !dbg !953
  %101 = icmp slt i32 %84, %100, !dbg !978
  br i1 %101, label %80, label %102, !dbg !979, !llvm.loop !980

102:                                              ; preds = %99
  %103 = load i32, ptr %2, align 4, !dbg !983
  br label %104, !dbg !983

104:                                              ; preds = %102, %98, %76, %71
  %105 = phi i32 [ %103, %102 ], [ %86, %98 ], [ %72, %76 ], [ %72, %71 ], !dbg !983
  ret i32 %105, !dbg !984
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMember_NextSwitchTarget(ptr noundef %0) local_unnamed_addr #0 !dbg !864 {
    #dbg_value(ptr %0, !863, !DIExpression(), !985)
    #dbg_value(i32 0, !866, !DIExpression(), !985)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %3 = load i32, ptr %2, align 4, !dbg !986
  %4 = icmp sgt i32 %3, 0, !dbg !987
  br i1 %4, label %5, label %30, !dbg !988

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2464
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  br label %8, !dbg !988

8:                                                ; preds = %5, %27
  %9 = phi i32 [ %3, %5 ], [ %28, %27 ]
  %10 = phi i32 [ 0, %5 ], [ %12, %27 ]
    #dbg_value(i32 %10, !866, !DIExpression(), !985)
  %11 = load i32, ptr %6, align 4, !dbg !989
  %12 = add nuw nsw i32 %10, 1, !dbg !990
  %13 = add i32 %12, %11, !dbg !991
  %14 = srem i32 %13, %9, !dbg !992
    #dbg_value(i32 %14, !867, !DIExpression(), !985)
  %15 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %14) #12, !dbg !993
  %16 = icmp eq i32 %15, 0, !dbg !994
  br i1 %16, label %17, label %27, !dbg !995

17:                                               ; preds = %8
  %18 = load i32, ptr %7, align 4, !dbg !996
  %19 = icmp eq i32 %14, %18, !dbg !997
  br i1 %19, label %27, label %20, !dbg !998

20:                                               ; preds = %17
    #dbg_value(ptr %0, !285, !DIExpression(), !999)
    #dbg_value(i32 %14, !291, !DIExpression(), !999)
    #dbg_value(ptr %0, !410, !DIExpression(), !1001)
    #dbg_value(i32 %14, !416, !DIExpression(), !1001)
  %21 = sext i32 %14 to i64, !dbg !1003
  %22 = getelementptr %struct.BtlMember, ptr %0, i64 %21, !dbg !1004
  %23 = getelementptr i8, ptr %22, i64 2532, !dbg !1005
  %24 = load i32, ptr %23, align 4, !dbg !1006
  %25 = icmp sgt i32 %24, 0, !dbg !1007
  br i1 %25, label %26, label %27, !dbg !1008

26:                                               ; preds = %20
  store i32 %14, ptr %6, align 4, !dbg !1009
  br label %30, !dbg !1010

27:                                               ; preds = %17, %20, %8
    #dbg_value(i32 %12, !866, !DIExpression(), !985)
  %28 = load i32, ptr %2, align 4, !dbg !986
  %29 = icmp slt i32 %12, %28, !dbg !1011
  br i1 %29, label %8, label %30, !dbg !1012, !llvm.loop !1013

30:                                               ; preds = %27, %1, %26
  ret void, !dbg !1016
}

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local i32 @Port_IsFusionMirror(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_SetSwitchTarget(ptr noundef initializes((2464, 2468)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1022 {
    #dbg_value(ptr %0, !1024, !DIExpression(), !1026)
    #dbg_value(i32 %1, !1025, !DIExpression(), !1026)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2464, !dbg !1027
  store i32 %1, ptr %3, align 4, !dbg !1028
  %4 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %0) #13, !dbg !1029
  %5 = icmp eq i32 %1, %4, !dbg !1030
  %6 = zext i1 %5 to i32, !dbg !1031
  ret i32 %6, !dbg !1032
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMember_PrevSwitchTarget(ptr noundef %0) local_unnamed_addr #0 !dbg !1033 {
    #dbg_value(ptr %0, !1035, !DIExpression(), !1038)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456, !dbg !1039
  %3 = load i32, ptr %2, align 4, !dbg !1039
    #dbg_value(i32 %3, !1036, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1038)
  %4 = icmp sgt i32 %3, 0, !dbg !1040
  br i1 %4, label %5, label %29, !dbg !1042

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2464
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  br label %8, !dbg !1042

8:                                                ; preds = %5, %27
  %9 = phi i32 [ %3, %5 ], [ %10, %27 ]
  %10 = add nsw i32 %9, -1, !dbg !1043
  %11 = load i32, ptr %6, align 4, !dbg !1044
  %12 = add nsw i32 %11, %10, !dbg !1046
  %13 = load i32, ptr %2, align 4, !dbg !1047
  %14 = srem i32 %12, %13, !dbg !1048
    #dbg_value(i32 %14, !1037, !DIExpression(), !1038)
  %15 = tail call i32 @Port_IsFusionMirror(ptr noundef nonnull %0, i32 noundef %14) #12, !dbg !1049
  %16 = icmp eq i32 %15, 0, !dbg !1051
  br i1 %16, label %17, label %27, !dbg !1052

17:                                               ; preds = %8
  %18 = load i32, ptr %7, align 4, !dbg !1053
  %19 = icmp eq i32 %14, %18, !dbg !1055
  br i1 %19, label %27, label %20, !dbg !1056

20:                                               ; preds = %17
    #dbg_value(ptr %0, !285, !DIExpression(), !1057)
    #dbg_value(i32 %14, !291, !DIExpression(), !1057)
    #dbg_value(ptr %0, !410, !DIExpression(), !1059)
    #dbg_value(i32 %14, !416, !DIExpression(), !1059)
  %21 = sext i32 %14 to i64, !dbg !1061
  %22 = getelementptr %struct.BtlMember, ptr %0, i64 %21, !dbg !1062
  %23 = getelementptr i8, ptr %22, i64 2532, !dbg !1063
  %24 = load i32, ptr %23, align 4, !dbg !1064
  %25 = icmp sgt i32 %24, 0, !dbg !1065
  br i1 %25, label %26, label %27, !dbg !1066

26:                                               ; preds = %20
  store i32 %14, ptr %6, align 4, !dbg !1067
  br label %29, !dbg !1069

27:                                               ; preds = %17, %20, %8
    #dbg_value(i32 %10, !1036, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1038)
  %28 = icmp samesign ugt i32 %9, 1, !dbg !1070
  br i1 %28, label %8, label %29, !dbg !1071, !llvm.loop !1072

29:                                               ; preds = %27, %1, %26
  ret void, !dbg !1075
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1076 {
    #dbg_value(ptr %0, !1078, !DIExpression(), !1081)
    #dbg_value(i32 %1, !1079, !DIExpression(), !1081)
    #dbg_value(i32 %2, !1080, !DIExpression(), !1081)
  %4 = tail call fastcc i32 @damage_from(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef -1, i32 noundef -1, i32 noundef 0) #13, !dbg !1082
  ret i32 %4, !dbg !1083
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @damage_from(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef range(i32 -1, 113) %4, i32 noundef %5) unnamed_addr #0 !dbg !1084 {
    #dbg_value(ptr %0, !1088, !DIExpression(), !1126)
    #dbg_value(i32 %1, !1089, !DIExpression(), !1126)
    #dbg_value(i32 %2, !1090, !DIExpression(), !1126)
    #dbg_value(i32 %3, !1091, !DIExpression(), !1126)
    #dbg_value(i32 %4, !1092, !DIExpression(), !1126)
    #dbg_value(i32 %5, !1093, !DIExpression(), !1126)
  %7 = icmp sgt i32 %1, 0, !dbg !1127
  %8 = icmp sgt i32 %3, -1
  %9 = and i1 %7, %8, !dbg !1130
  br i1 %9, label %10, label %14, !dbg !1130

10:                                               ; preds = %6
  %11 = load i32, ptr %0, align 4, !dbg !1131
  %12 = tail call i32 @Port_DragonPowerTier(i32 noundef %3, i32 noundef %11) #12, !dbg !1132
  %13 = icmp sgt i32 %12, 1, !dbg !1133
  br i1 %13, label %354, label %14, !dbg !1134

14:                                               ; preds = %10, %6
  %15 = load i32, ptr %0, align 4, !dbg !1135
  %16 = tail call i32 @Port_ReviveProtected(i32 noundef %15) #12, !dbg !1138
  %17 = icmp eq i32 %16, 0, !dbg !1139
  br i1 %17, label %18, label %354, !dbg !1140

18:                                               ; preds = %14
  %19 = load i32, ptr %0, align 4, !dbg !1141
  %20 = tail call i32 @Port_StoryProtectedDamage(i32 noundef %19, i32 noundef %2) #12, !dbg !1144
  %21 = icmp eq i32 %20, 0, !dbg !1145
  br i1 %21, label %22, label %354, !dbg !1146

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3392, !dbg !1147
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !1148
    #dbg_value(ptr addrspace(271) %24, !1094, !DIExpression(), !1126)
    #dbg_value(ptr %0, !741, !DIExpression(), !1149)
    #dbg_value(ptr %0, !661, !DIExpression(), !1151)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1153
  %26 = load i32, ptr %25, align 4, !dbg !1153
    #dbg_value(ptr %0, !410, !DIExpression(), !1154)
    #dbg_value(i32 %26, !416, !DIExpression(), !1154)
  %27 = sext i32 %26 to i64, !dbg !1156
  %28 = getelementptr %struct.BtlMember, ptr %0, i64 %27, !dbg !1157
  %29 = getelementptr i8, ptr %28, i64 2532, !dbg !1158
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1159
    #dbg_value(ptr addrspace(271) %30, !1096, !DIExpression(), !1126)
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1160
    #dbg_value(i32 %31, !1097, !DIExpression(), !1126)
  %32 = and i32 %2, 128, !dbg !1161
  %33 = icmp eq i32 %32, 0, !dbg !1163
  br i1 %33, label %34, label %41, !dbg !1164

34:                                               ; preds = %22
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #12, !dbg !1165
  %36 = tail call i32 @BtlAnim_GetFlags(i32 noundef %35) #12, !dbg !1168
  %37 = and i32 %36, 2048, !dbg !1169
  %38 = icmp eq i32 %37, 0, !dbg !1170
  br i1 %38, label %41, label %39, !dbg !1171

39:                                               ; preds = %34
  %40 = sdiv i32 %1, 2, !dbg !1172
    #dbg_value(i32 %40, !1089, !DIExpression(), !1126)
  br label %41, !dbg !1174

41:                                               ; preds = %34, %39, %22
  %42 = phi i32 [ %1, %22 ], [ %40, %39 ], [ %1, %34 ]
    #dbg_value(i32 %42, !1089, !DIExpression(), !1126)
  %43 = and i32 %2, 256, !dbg !1175
  %44 = icmp eq i32 %43, 0, !dbg !1176
  br i1 %44, label %45, label %69, !dbg !1177

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1178
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1178
    #dbg_value(i32 %47, !1099, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !1179)
  %48 = icmp sgt i32 %47, 4, !dbg !1180
  br i1 %48, label %49, label %69, !dbg !1181

49:                                               ; preds = %45
  %50 = add nsw i32 %47, -4, !dbg !1182
    #dbg_value(i32 %50, !1099, !DIExpression(), !1179)
  %51 = icmp samesign ugt i32 %47, 20, !dbg !1183
  %52 = mul i32 %50, -3, !dbg !1184
  %53 = add i32 %52, 100, !dbg !1184
  %54 = select i1 %51, i32 50, i32 %53, !dbg !1184
    #dbg_value(i32 %54, !1102, !DIExpression(), !1185)
  %55 = tail call i32 @BtlOpp_HasAbility(ptr noundef nonnull %0, i32 noundef 93) #12, !dbg !1186
  %56 = icmp eq i32 %55, 0, !dbg !1188
  %57 = icmp samesign ugt i32 %47, 18, !dbg !1189
  %58 = shl nuw nsw i32 %50, 1, !dbg !1189
  %59 = sub nsw i32 100, %58, !dbg !1189
  %60 = select i1 %57, i32 70, i32 %59, !dbg !1189
  %61 = select i1 %56, i32 %54, i32 %60, !dbg !1189
    #dbg_value(i32 %61, !1102, !DIExpression(), !1185)
    #dbg_value(i32 %42, !1190, !DIExpression(), !1196)
    #dbg_value(i32 %61, !1194, !DIExpression(), !1196)
    #dbg_value(i32 100, !1195, !DIExpression(), !1196)
  %62 = sext i32 %42 to i64, !dbg !1198
  %63 = sext i32 %61 to i64, !dbg !1199
  %64 = mul nsw i64 %63, %62, !dbg !1200
  %65 = sdiv i64 %64, 100, !dbg !1201
    #dbg_value(i64 %65, !1202, !DIExpression(), !1207)
  %66 = tail call i64 @llvm.smax.i64(i64 range(i64 -46116857993840559, 46116858015315395) %65, i64 -2147483648), !dbg !1209
  %67 = tail call i64 @llvm.smin.i64(i64 %66, i64 2147483647), !dbg !1209
  %68 = trunc nsw i64 %67 to i32, !dbg !1209
    #dbg_value(i32 %68, !1089, !DIExpression(), !1126)
  br label %69, !dbg !1210

69:                                               ; preds = %45, %49, %41
  %70 = phi i32 [ %42, %41 ], [ %68, %49 ], [ %42, %45 ]
    #dbg_value(i32 %70, !1089, !DIExpression(), !1126)
  %71 = and i32 %2, 1, !dbg !1211
  %72 = icmp eq i32 %71, 0, !dbg !1212
  br i1 %72, label %73, label %113, !dbg !1213

73:                                               ; preds = %69
    #dbg_value(i32 1, !1105, !DIExpression(), !1214)
  %74 = tail call float @BtlParam_GetDamageTakenScale(ptr noundef nonnull %0) #12, !dbg !1215
    #dbg_value(float %74, !1109, !DIExpression(), !1216)
    #dbg_value(i32 %70, !1111, !DIExpression(), !1216)
    #dbg_value(i32 %70, !1217, !DIExpression(), !1224)
    #dbg_value(float %74, !1222, !DIExpression(), !1224)
  %75 = sitofp i32 %70 to float, !dbg !1226
  %76 = fmul float %74, %75, !dbg !1227
    #dbg_value(float %76, !1223, !DIExpression(), !1224)
    #dbg_value(double poison, !1228, !DIExpression(), !1233)
  %77 = fcmp uno float %76, 0.000000e+00, !dbg !1235
  br i1 %77, label %85, label %78, !dbg !1237

78:                                               ; preds = %73
  %79 = fpext float %76 to double, !dbg !1238
    #dbg_value(double %79, !1228, !DIExpression(), !1233)
  %80 = fcmp ult double %79, 0x41DFFFFFFFC00000, !dbg !1239
  %81 = fcmp ole double %79, 0xC1E0000000000000, !dbg !1240
  %82 = select i1 %81, double 0xC1E0000000000000, double %79, !dbg !1240
  %83 = fptosi double %82 to i32, !dbg !1240
  %84 = select i1 %80, i32 %83, i32 2147483647, !dbg !1240
  br label %85, !dbg !1241

85:                                               ; preds = %73, %78
  %86 = phi i32 [ %84, %78 ], [ 0, %73 ], !dbg !1242
    #dbg_value(i32 %86, !1108, !DIExpression(), !1214)
  %87 = icmp slt i32 %86, 1, !dbg !1243
  %88 = icmp sgt i32 %70, 0
  %89 = select i1 %87, i1 %88, i1 false, !dbg !1245
  %90 = select i1 %89, i32 1, i32 %86
    #dbg_value(i32 %90, !1089, !DIExpression(), !1126)
  %91 = and i32 %2, 58720256, !dbg !1246
  %92 = icmp eq i32 %91, 0, !dbg !1248
  br i1 %92, label %96, label %93, !dbg !1249

93:                                               ; preds = %85
  %94 = tail call i32 @BtlOpp_HasAbility(ptr noundef nonnull %0, i32 noundef 76) #12, !dbg !1250
  %95 = icmp eq i32 %94, 0, !dbg !1252
    #dbg_value(i32 poison, !1105, !DIExpression(), !1214)
  br i1 %95, label %96, label %113, !dbg !1253

96:                                               ; preds = %85, %93
  %97 = tail call float @BtlStat_GetScale7(ptr noundef nonnull %0) #12, !dbg !1254
    #dbg_value(float %97, !1112, !DIExpression(), !1255)
    #dbg_value(i32 %90, !1116, !DIExpression(), !1255)
    #dbg_value(i32 %90, !1217, !DIExpression(), !1256)
    #dbg_value(float %97, !1222, !DIExpression(), !1256)
  %98 = sitofp i32 %90 to float, !dbg !1258
  %99 = fmul float %97, %98, !dbg !1259
    #dbg_value(float %99, !1223, !DIExpression(), !1256)
    #dbg_value(double poison, !1228, !DIExpression(), !1260)
  %100 = fcmp uno float %99, 0.000000e+00, !dbg !1262
  br i1 %100, label %108, label %101, !dbg !1263

101:                                              ; preds = %96
  %102 = fpext float %99 to double, !dbg !1264
    #dbg_value(double %102, !1228, !DIExpression(), !1260)
  %103 = fcmp ult double %102, 0x41DFFFFFFFC00000, !dbg !1265
  %104 = fcmp ole double %102, 0xC1E0000000000000, !dbg !1266
  %105 = select i1 %104, double 0xC1E0000000000000, double %102, !dbg !1266
  %106 = fptosi double %105 to i32, !dbg !1266
  %107 = select i1 %103, i32 %106, i32 2147483647, !dbg !1266
  br label %108, !dbg !1267

108:                                              ; preds = %96, %101
  %109 = phi i32 [ %107, %101 ], [ 0, %96 ], !dbg !1268
    #dbg_value(i32 %109, !1108, !DIExpression(), !1214)
  %110 = icmp sgt i32 %90, 0
  %111 = tail call i32 @llvm.smax.i32(i32 %109, i32 1)
  %112 = select i1 %110, i32 %111, i32 %109
  br label %113

113:                                              ; preds = %93, %108, %69
  %114 = phi i32 [ %70, %69 ], [ %112, %108 ], [ %90, %93 ]
    #dbg_value(i32 %114, !1089, !DIExpression(), !1126)
  %115 = and i32 %2, 512, !dbg !1269
  %116 = icmp eq i32 %115, 0, !dbg !1272
  br i1 %116, label %117, label %121, !dbg !1273

117:                                              ; preds = %113
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !1274
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1274
  %120 = tail call i32 @Port_BattleScaleDamageCap(i32 noundef %114, i32 noundef %119) #12, !dbg !1275
    #dbg_value(i32 %120, !1089, !DIExpression(), !1126)
  br label %121, !dbg !1276

121:                                              ; preds = %117, %113
  %122 = phi i32 [ %114, %113 ], [ %120, %117 ]
    #dbg_value(i32 %122, !1089, !DIExpression(), !1126)
  %123 = and i32 %2, 4, !dbg !1277
  %124 = icmp eq i32 %123, 0, !dbg !1279
  %125 = load i32, ptr %25, align 4, !dbg !1280
  br i1 %124, label %126, label %128, !dbg !1292

126:                                              ; preds = %121
  %127 = sext i32 %125 to i64, !dbg !1293
  br label %140, !dbg !1292

128:                                              ; preds = %121
    #dbg_value(ptr %0, !1285, !DIExpression(), !1296)
    #dbg_value(i32 63, !1286, !DIExpression(), !1296)
    #dbg_value(i32 63, !1287, !DIExpression(), !1300)
    #dbg_value(ptr %0, !842, !DIExpression(), !1301)
    #dbg_value(i32 %125, !1288, !DIExpression(), !1300)
    #dbg_value(ptr %0, !1289, !DIExpression(), !1300)
    #dbg_value(ptr %0, !453, !DIExpression(), !1303)
    #dbg_value(i32 %125, !458, !DIExpression(), !1303)
    #dbg_value(i32 63, !459, !DIExpression(), !1303)
    #dbg_value(ptr %0, !410, !DIExpression(), !1305)
    #dbg_value(i32 %125, !416, !DIExpression(), !1305)
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !1307
  %130 = sext i32 %125 to i64, !dbg !1308
  %131 = getelementptr inbounds %struct.BtlMember, ptr %129, i64 %130, !dbg !1309
  %132 = addrspacecast ptr %131 to ptr addrspace(271), !dbg !1310
    #dbg_value(ptr addrspace(271) %132, !460, !DIExpression(), !1303)
    #dbg_value(!DIArgList(i32 1, i32 31), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !1303)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 44, !dbg !1311
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !1311
  %135 = icmp sgt i32 %134, -1, !dbg !1312
  br i1 %135, label %136, label %140, !dbg !1313

136:                                              ; preds = %128
    #dbg_value(ptr %0, !1285, !DIExpression(), !1314)
    #dbg_value(i32 62, !1286, !DIExpression(), !1314)
    #dbg_value(i32 62, !1287, !DIExpression(), !1317)
    #dbg_value(ptr %0, !842, !DIExpression(), !1318)
    #dbg_value(i32 %125, !1288, !DIExpression(), !1317)
    #dbg_value(ptr %0, !1289, !DIExpression(), !1317)
    #dbg_value(ptr %0, !453, !DIExpression(), !1320)
    #dbg_value(i32 %125, !458, !DIExpression(), !1320)
    #dbg_value(i32 62, !459, !DIExpression(), !1320)
    #dbg_value(ptr %0, !410, !DIExpression(), !1322)
    #dbg_value(i32 %125, !416, !DIExpression(), !1322)
    #dbg_value(ptr addrspace(271) %132, !460, !DIExpression(), !1320)
    #dbg_value(!DIArgList(i32 1, i32 30), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !1320)
  %137 = icmp samesign ult i32 %134, 1073741824, !dbg !1324
  br i1 %137, label %140, label %138, !dbg !1325

138:                                              ; preds = %136
  %139 = sdiv i32 %122, 2, !dbg !1326
    #dbg_value(i32 %139, !1089, !DIExpression(), !1126)
  br label %140, !dbg !1328

140:                                              ; preds = %126, %128, %138, %136
  %141 = phi i64 [ %127, %126 ], [ %130, %128 ], [ %130, %138 ], [ %130, %136 ], !dbg !1293
  %142 = phi i32 [ %122, %126 ], [ 0, %128 ], [ %139, %138 ], [ %122, %136 ]
    #dbg_value(i32 %142, !1089, !DIExpression(), !1126)
    #dbg_value(ptr %0, !1285, !DIExpression(), !1329)
    #dbg_value(i32 118, !1286, !DIExpression(), !1329)
    #dbg_value(i32 118, !1287, !DIExpression(), !1330)
    #dbg_value(ptr %0, !842, !DIExpression(), !1331)
    #dbg_value(i32 %125, !1288, !DIExpression(), !1330)
    #dbg_value(ptr %0, !1289, !DIExpression(), !1330)
    #dbg_value(ptr %0, !453, !DIExpression(), !1332)
    #dbg_value(i32 %125, !458, !DIExpression(), !1332)
    #dbg_value(i32 118, !459, !DIExpression(), !1332)
    #dbg_value(ptr %0, !410, !DIExpression(), !1333)
    #dbg_value(i32 %125, !416, !DIExpression(), !1333)
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !1334
  %144 = getelementptr inbounds %struct.BtlMember, ptr %143, i64 %141, !dbg !1335
  %145 = addrspacecast ptr %144 to ptr addrspace(271), !dbg !1336
    #dbg_value(ptr addrspace(271) %145, !460, !DIExpression(), !1332)
    #dbg_value(!DIArgList(i32 1, i32 22), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !1332)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 52, !dbg !1337
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1337
  %148 = and i32 %147, 4194304, !dbg !1338
  %149 = icmp ne i32 %148, 0, !dbg !1338
  %150 = lshr exact i32 %148, 13, !dbg !1339
  %151 = or i32 %150, %2, !dbg !1339
    #dbg_value(i32 poison, !1089, !DIExpression(), !1126)
    #dbg_value(!DIArgList(i32 %2, i32 %150), !1090, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1126)
  %152 = icmp slt i32 %142, 1, !dbg !1340
  %153 = select i1 %149, i1 true, i1 %152, !dbg !1340
  br i1 %153, label %154, label %157, !dbg !1342

154:                                              ; preds = %140
  %155 = and i32 %151, 512, !dbg !1343
  %156 = icmp eq i32 %155, 0, !dbg !1346
  br i1 %156, label %354, label %157, !dbg !1347

157:                                              ; preds = %154, %140
  %158 = phi i32 [ %142, %140 ], [ 0, %154 ], !dbg !1126
    #dbg_value(i32 %158, !1089, !DIExpression(), !1126)
  %159 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 3) #12, !dbg !1348
  %160 = and i32 %2, 64
  %161 = or i32 %159, %160, !dbg !1350
  %162 = icmp eq i32 %161, 0, !dbg !1350
  br i1 %162, label %354, label %163, !dbg !1350

163:                                              ; preds = %157
  %164 = and i32 %2, 2, !dbg !1351
  %165 = icmp ne i32 %164, 0, !dbg !1352
  %166 = icmp samesign ult i32 %158, 10
  %167 = select i1 %165, i1 true, i1 %166, !dbg !1353
  %168 = urem i32 %158, 10
    #dbg_value(i32 %168, !1117, !DIExpression(), !1354)
  %169 = icmp eq i32 %168, 0
  %170 = or i1 %167, %169, !dbg !1353
  br i1 %170, label %174, label %171, !dbg !1353

171:                                              ; preds = %163
    #dbg_value(i32 %158, !1355, !DIExpression(), !1359)
    #dbg_value(i32 %168, !1358, !DIExpression(), !1359)
  %172 = sub nuw nsw i32 %158, %168, !dbg !1363
    #dbg_value(i32 %172, !1364, !DIExpression(), !1368)
    #dbg_value(i32 10, !1367, !DIExpression(), !1368)
    #dbg_value(!DIArgList(i32 %172, i32 10), !1202, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1370)
  %173 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %172, i32 10), !dbg !1372
    #dbg_value(i32 %173, !1089, !DIExpression(), !1126)
  br label %174, !dbg !1373

174:                                              ; preds = %171, %163
  %175 = phi i32 [ %158, %163 ], [ %173, %171 ], !dbg !1126
    #dbg_value(i32 %175, !1089, !DIExpression(), !1126)
  %176 = load i32, ptr %0, align 4, !dbg !1374
  %177 = tail call i32 @Port_PercentImpact(i32 noundef %3, i32 noundef %176, i32 noundef %4, i32 noundef %5, i32 noundef %175) #12, !dbg !1375
    #dbg_value(i32 %177, !1089, !DIExpression(), !1126)
  %178 = tail call i32 @Battle_GetMode() #12, !dbg !1376
  %179 = icmp eq i32 %178, 5, !dbg !1378
  br i1 %179, label %187, label %180, !dbg !1379

180:                                              ; preds = %174
  %181 = tail call i32 @Battle_GetMode() #12, !dbg !1380
  %182 = icmp eq i32 %181, 6, !dbg !1381
  br i1 %182, label %187, label %183, !dbg !1382

183:                                              ; preds = %180
  %184 = load i32, ptr %0, align 4, !dbg !1383
  %185 = tail call i32 @Port_TrainingNoKO(i32 noundef %184) #12, !dbg !1384
  %186 = icmp eq i32 %185, 0, !dbg !1385
  br i1 %186, label %191, label %187, !dbg !1386

187:                                              ; preds = %183, %180, %174
  %188 = load i32, ptr addrspace(271) %30, align 4, !dbg !1387
    #dbg_value(i32 %188, !1098, !DIExpression(), !1126)
  %189 = add nsw i32 %188, -1
  %190 = tail call i32 @llvm.smin.i32(i32 %177, i32 %189), !dbg !1389
  br label %194, !dbg !1389

191:                                              ; preds = %183
  %192 = load i32, ptr addrspace(271) %30, align 4, !dbg !1391
    #dbg_value(i32 %192, !1098, !DIExpression(), !1126)
  %193 = add nsw i32 %192, -1, !dbg !1393
  br label %194

194:                                              ; preds = %187, %191
  %195 = phi i32 [ %189, %187 ], [ %193, %191 ], !dbg !1393
  %196 = phi i32 [ %188, %187 ], [ %192, %191 ], !dbg !1395
  %197 = phi i32 [ %190, %187 ], [ %177, %191 ], !dbg !1126
    #dbg_value(i32 %197, !1089, !DIExpression(), !1126)
    #dbg_value(i32 %196, !1098, !DIExpression(), !1126)
  %198 = icmp slt i32 %197, %196
  %199 = select i1 %124, i1 true, i1 %198, !dbg !1393
  %200 = select i1 %199, i32 %197, i32 %195, !dbg !1393
    #dbg_value(i32 %200, !1089, !DIExpression(), !1126)
  %201 = and i32 %2, 1024, !dbg !1396
  %202 = icmp eq i32 %201, 0, !dbg !1397
  br i1 %202, label %207, label %203, !dbg !1398

203:                                              ; preds = %194
  %204 = tail call i32 @llvm.smax.i32(i32 %196, i32 1), !dbg !1399
    #dbg_value(i32 %204, !1120, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1400)
  %205 = add nsw i32 %204, -1
  %206 = tail call i32 @llvm.smin.i32(i32 %200, i32 %205), !dbg !1401
    #dbg_value(i32 %206, !1089, !DIExpression(), !1126)
  br label %207, !dbg !1403

207:                                              ; preds = %203, %194
  %208 = phi i32 [ %206, %203 ], [ %200, %194 ], !dbg !1126
    #dbg_value(i32 %208, !1089, !DIExpression(), !1126)
  %209 = sub nsw i32 %196, %208, !dbg !1404
  store i32 %209, ptr addrspace(271) %30, align 4, !dbg !1405
  %210 = icmp slt i32 %208, 1, !dbg !1406
  %211 = and i32 %151, 512
  %212 = icmp eq i32 %211, 0
  %213 = and i1 %212, %210, !dbg !1408
  br i1 %213, label %244, label %214, !dbg !1408

214:                                              ; preds = %207
  %215 = and i32 %2, 8, !dbg !1409
  %216 = icmp eq i32 %215, 0, !dbg !1412
  br i1 %216, label %227, label %217, !dbg !1413

217:                                              ; preds = %214
  %218 = and i32 %2, 16, !dbg !1414
  %219 = icmp eq i32 %218, 0, !dbg !1417
  br i1 %219, label %220, label %244, !dbg !1418

220:                                              ; preds = %217
  %221 = load i32, ptr addrspace(271) %24, align 4, !dbg !1419
    #dbg_value(i32 %221, !1364, !DIExpression(), !1421)
    #dbg_value(i32 %208, !1367, !DIExpression(), !1421)
    #dbg_value(!DIArgList(i32 %221, i32 %208), !1202, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1423)
  %222 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %221, i32 %208), !dbg !1425
  store i32 %222, ptr addrspace(271) %24, align 4, !dbg !1426
  %223 = and i32 %2, 32, !dbg !1427
  %224 = icmp eq i32 %223, 0, !dbg !1429
  br i1 %224, label %225, label %244, !dbg !1430

225:                                              ; preds = %220
  %226 = tail call fastcc i32 @MD_ComboTimer(i32 noundef %222) #13, !dbg !1431
  br label %239, !dbg !1433

227:                                              ; preds = %214
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1434
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !1434
    #dbg_value(i32 %229, !1364, !DIExpression(), !1436)
    #dbg_value(i32 1, !1367, !DIExpression(), !1436)
    #dbg_value(!DIArgList(i32 %229, i32 1), !1202, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1438)
  %230 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %229, i32 1), !dbg !1440
  store i32 %230, ptr addrspace(271) %228, align 4, !dbg !1441
  %231 = icmp eq i32 %230, 1, !dbg !1442
  br i1 %231, label %235, label %232, !dbg !1444

232:                                              ; preds = %227
  %233 = load i32, ptr addrspace(271) %24, align 4, !dbg !1445
    #dbg_value(i32 %233, !1364, !DIExpression(), !1447)
    #dbg_value(i32 %208, !1367, !DIExpression(), !1447)
    #dbg_value(!DIArgList(i32 %233, i32 %208), !1202, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1449)
  %234 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %233, i32 %208), !dbg !1451
  br label %235

235:                                              ; preds = %227, %232
  %236 = phi i32 [ %234, %232 ], [ %208, %227 ], !dbg !1452
  store i32 %236, ptr addrspace(271) %24, align 4, !dbg !1452
  %237 = tail call fastcc i32 @MD_ComboTimer(i32 noundef %236) #13, !dbg !1453
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !1454
  store i32 %237, ptr addrspace(271) %238, align 4, !dbg !1455
  br label %239

239:                                              ; preds = %225, %235
  %240 = phi i32 [ 12, %235 ], [ 8, %225 ]
  %241 = phi i32 [ 1, %235 ], [ %226, %225 ]
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 %240, !dbg !1456
  store i32 %241, ptr addrspace(271) %242, align 4, !dbg !1456
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !1456
  store i32 1, ptr addrspace(271) %243, align 4, !dbg !1456
  br label %244, !dbg !1457

244:                                              ; preds = %239, %207, %220, %217
  %245 = lshr i32 %2, 2, !dbg !1457
  %246 = and i32 %245, 1, !dbg !1458
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 20, !dbg !1459
  store i32 %246, ptr addrspace(271) %247, align 4, !dbg !1460
  %248 = load i32, ptr addrspace(271) %30, align 4, !dbg !1461
    #dbg_value(i32 %248, !1098, !DIExpression(), !1126)
  %249 = icmp slt i32 %248, 0, !dbg !1462
  br i1 %249, label %250, label %251, !dbg !1464

250:                                              ; preds = %244
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !1465
    #dbg_value(i32 0, !1098, !DIExpression(), !1126)
  br label %251, !dbg !1467

251:                                              ; preds = %250, %244
  %252 = phi i32 [ 0, %250 ], [ %248, %244 ], !dbg !1126
    #dbg_value(i32 %252, !1098, !DIExpression(), !1126)
  %253 = icmp sgt i32 %31, 0, !dbg !1468
  %254 = icmp eq i32 %252, 0
  %255 = and i1 %253, %254, !dbg !1469
  br i1 %255, label %256, label %278, !dbg !1469

256:                                              ; preds = %251
  %257 = tail call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #12, !dbg !1470
    #dbg_value(i32 %257, !1123, !DIExpression(), !1471)
  %258 = load i32, ptr %0, align 4, !dbg !1472
  tail call void @BtlEvent_Raise(i32 noundef %258, i32 noundef 74) #12, !dbg !1473
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 72) #12, !dbg !1474
  %259 = and i32 %2, 2097152, !dbg !1475
  %260 = icmp eq i32 %259, 0, !dbg !1477
  br i1 %260, label %262, label %261, !dbg !1478

261:                                              ; preds = %256
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 83) #12, !dbg !1479
  br label %262, !dbg !1481

262:                                              ; preds = %261, %256
  %263 = and i32 %2, 4194304, !dbg !1482
  %264 = icmp eq i32 %263, 0, !dbg !1484
  br i1 %264, label %266, label %265, !dbg !1485

265:                                              ; preds = %262
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 83) #12, !dbg !1486
  br label %266, !dbg !1488

266:                                              ; preds = %265, %262
  %267 = and i32 %2, 8388608, !dbg !1489
  %268 = icmp eq i32 %267, 0, !dbg !1491
  br i1 %268, label %270, label %269, !dbg !1492

269:                                              ; preds = %266
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 82) #12, !dbg !1493
  br label %270, !dbg !1495

270:                                              ; preds = %269, %266
  %271 = and i32 %2, 16777216, !dbg !1496
  %272 = icmp eq i32 %271, 0, !dbg !1498
  br i1 %272, label %274, label %273, !dbg !1499

273:                                              ; preds = %270
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 82) #12, !dbg !1500
  br label %274, !dbg !1502

274:                                              ; preds = %273, %270
  %275 = and i32 %2, 33554432, !dbg !1503
  %276 = icmp eq i32 %275, 0, !dbg !1505
  br i1 %276, label %278, label %277, !dbg !1506

277:                                              ; preds = %274
  tail call void @BtlEvent_Raise(i32 noundef %257, i32 noundef 81) #12, !dbg !1507
  br label %278, !dbg !1509

278:                                              ; preds = %274, %277, %251
  br i1 %210, label %281, label %279, !dbg !1510

279:                                              ; preds = %278
  %280 = load i32, ptr %0, align 4, !dbg !1512
  tail call void @BtlEvent_Raise(i32 noundef %280, i32 noundef 89) #12, !dbg !1514
  br label %281, !dbg !1515

281:                                              ; preds = %279, %278
  %282 = load i32, ptr addrspace(271) %30, align 4, !dbg !1516
  %283 = icmp eq i32 %282, 0, !dbg !1518
  br i1 %283, label %284, label %352, !dbg !1519

284:                                              ; preds = %281
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !1520
  store i32 0, ptr addrspace(271) %285, align 4, !dbg !1522
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 20, !dbg !1523
  store i32 0, ptr addrspace(271) %286, align 4, !dbg !1524
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 28, !dbg !1525
  store i32 0, ptr addrspace(271) %287, align 4, !dbg !1526
  %288 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !1527
  store i32 0, ptr %288, align 4, !dbg !1528
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 190) #12, !dbg !1529
  %289 = tail call i32 @Battle_GetMode() #12, !dbg !1530
  %290 = icmp eq i32 %289, 3, !dbg !1532
  br i1 %290, label %291, label %352, !dbg !1533

291:                                              ; preds = %284
    #dbg_value(ptr %0, !795, !DIExpression(), !1534)
    #dbg_value(i32 0, !796, !DIExpression(), !1534)
    #dbg_value(i32 0, !797, !DIExpression(), !1534)
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %293 = load i32, ptr %292, align 4
  %294 = icmp sgt i32 %293, 0, !dbg !1538
  br i1 %294, label %295, label %351, !dbg !1539

295:                                              ; preds = %291
  %296 = zext nneg i32 %293 to i64, !dbg !1540
  %297 = and i64 %296, 1, !dbg !1541
  %298 = icmp eq i32 %293, 1, !dbg !1541
  br i1 %298, label %334, label %299, !dbg !1541

299:                                              ; preds = %295
  %300 = and i64 %296, 2147483646, !dbg !1541
  br label %301, !dbg !1541

301:                                              ; preds = %327, %299
  %302 = phi i64 [ 0, %299 ], [ %329, %327 ]
  %303 = phi i32 [ 0, %299 ], [ %328, %327 ]
  %304 = phi i64 [ 0, %299 ], [ %330, %327 ]
    #dbg_value(i64 %302, !797, !DIExpression(), !1534)
    #dbg_value(i32 %303, !796, !DIExpression(), !1534)
    #dbg_value(ptr %0, !410, !DIExpression(), !1542)
    #dbg_value(i64 %302, !416, !DIExpression(), !1542)
  %305 = getelementptr %struct.BtlMember, ptr %0, i64 %302, !dbg !1544
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 2476, !dbg !1545
  %307 = load i32, ptr %306, align 4, !dbg !1545
  %308 = icmp eq i32 %307, 0, !dbg !1546
  br i1 %308, label %315, label %309, !dbg !1547

309:                                              ; preds = %301
    #dbg_value(ptr %0, !285, !DIExpression(), !1548)
    #dbg_value(i64 %302, !291, !DIExpression(), !1548)
    #dbg_value(ptr %0, !410, !DIExpression(), !1550)
    #dbg_value(i64 %302, !416, !DIExpression(), !1550)
  %310 = getelementptr i8, ptr %305, i64 2532, !dbg !1552
  %311 = load i32, ptr %310, align 4, !dbg !1553
  %312 = icmp sgt i32 %311, 0, !dbg !1554
  %313 = zext i1 %312 to i32, !dbg !1555
  %314 = add nsw i32 %303, %313, !dbg !1555
  br label %315, !dbg !1555

315:                                              ; preds = %309, %301
  %316 = phi i32 [ %303, %301 ], [ %314, %309 ], !dbg !1534
    #dbg_value(i32 %316, !796, !DIExpression(), !1534)
    #dbg_value(i64 %302, !797, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1534)
    #dbg_value(ptr %0, !410, !DIExpression(), !1542)
    #dbg_value(i64 %302, !416, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1542)
  %317 = getelementptr %struct.BtlMember, ptr %0, i64 %302, !dbg !1556
  %318 = getelementptr i8, ptr %317, i64 2640, !dbg !1545
  %319 = load i32, ptr %318, align 4, !dbg !1545
  %320 = icmp eq i32 %319, 0, !dbg !1557
  br i1 %320, label %327, label %321, !dbg !1558

321:                                              ; preds = %315
    #dbg_value(ptr %0, !285, !DIExpression(), !1548)
    #dbg_value(i64 %302, !291, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1548)
    #dbg_value(ptr %0, !410, !DIExpression(), !1550)
    #dbg_value(i64 %302, !416, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1550)
  %322 = getelementptr i8, ptr %317, i64 2696, !dbg !1559
  %323 = load i32, ptr %322, align 4, !dbg !1553
  %324 = icmp sgt i32 %323, 0, !dbg !1560
  %325 = zext i1 %324 to i32, !dbg !1561
  %326 = add nsw i32 %316, %325, !dbg !1561
  br label %327, !dbg !1561

327:                                              ; preds = %321, %315
  %328 = phi i32 [ %316, %315 ], [ %326, %321 ], !dbg !1534
    #dbg_value(i32 %328, !796, !DIExpression(), !1534)
  %329 = add nuw nsw i64 %302, 2, !dbg !1562
    #dbg_value(i64 %329, !797, !DIExpression(), !1534)
  %330 = add i64 %304, 2, !dbg !1563
  %331 = icmp eq i64 %330, %300, !dbg !1563
  br i1 %331, label %332, label %301, !dbg !1563, !llvm.loop !1564

332:                                              ; preds = %327
  %333 = icmp eq i64 %297, 0, !dbg !1566
  br i1 %333, label %348, label %334, !dbg !1566

334:                                              ; preds = %332, %295
  %335 = phi i64 [ 0, %295 ], [ %329, %332 ]
  %336 = phi i32 [ 0, %295 ], [ %328, %332 ]
  %337 = icmp ne i64 %297, 0, !dbg !1547
  tail call void @llvm.assume(i1 %337), !dbg !1547
    #dbg_value(i64 %335, !797, !DIExpression(), !1534)
    #dbg_value(i32 %336, !796, !DIExpression(), !1534)
    #dbg_value(ptr %0, !410, !DIExpression(), !1542)
    #dbg_value(i64 %335, !416, !DIExpression(), !1542)
  %338 = getelementptr %struct.BtlMember, ptr %0, i64 %335, !dbg !1567
  %339 = getelementptr inbounds nuw i8, ptr %338, i64 2476, !dbg !1545
  %340 = load i32, ptr %339, align 4, !dbg !1545
  %341 = icmp eq i32 %340, 0, !dbg !1568
  br i1 %341, label %348, label %342, !dbg !1569

342:                                              ; preds = %334
    #dbg_value(ptr %0, !285, !DIExpression(), !1548)
    #dbg_value(i64 %335, !291, !DIExpression(), !1548)
    #dbg_value(ptr %0, !410, !DIExpression(), !1550)
    #dbg_value(i64 %335, !416, !DIExpression(), !1550)
  %343 = getelementptr i8, ptr %338, i64 2532, !dbg !1570
  %344 = load i32, ptr %343, align 4, !dbg !1553
  %345 = icmp sgt i32 %344, 0, !dbg !1571
  %346 = zext i1 %345 to i32, !dbg !1572
  %347 = add nsw i32 %336, %346, !dbg !1572
  br label %348, !dbg !1572

348:                                              ; preds = %334, %342, %332
  %349 = phi i32 [ %328, %332 ], [ %336, %334 ], [ %347, %342 ], !dbg !1534
  %350 = icmp slt i32 %349, 1, !dbg !1573
  br i1 %350, label %351, label %352, !dbg !1574

351:                                              ; preds = %291, %348
  tail call void @BtlColl_NextPoolMember(ptr noundef nonnull %0) #13, !dbg !1575
  br label %352, !dbg !1577

352:                                              ; preds = %284, %351, %348, %281
  %353 = sub nsw i32 %31, %252, !dbg !1578
  br label %354, !dbg !1579

354:                                              ; preds = %352, %154, %157, %18, %14, %10
  %355 = phi i32 [ 0, %18 ], [ 0, %10 ], [ 0, %14 ], [ %353, %352 ], [ 0, %154 ], [ 0, %157 ], !dbg !1126
  ret i32 %355, !dbg !1580
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlMember_AddHealth(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1581 {
    #dbg_value(ptr %0, !1583, !DIExpression(), !1586)
    #dbg_value(i32 %1, !1584, !DIExpression(), !1586)
    #dbg_value(ptr %0, !741, !DIExpression(), !1587)
    #dbg_value(ptr %0, !661, !DIExpression(), !1589)
    #dbg_value(ptr %0, !410, !DIExpression(), !1591)
    #dbg_value(i32 poison, !416, !DIExpression(), !1591)
    #dbg_value(ptr addrspace(271) poison, !1585, !DIExpression(), !1586)
  %3 = icmp sgt i32 %1, 0, !dbg !1593
  br i1 %3, label %4, label %16, !dbg !1595

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1596
  %6 = load i32, ptr %5, align 4, !dbg !1596
    #dbg_value(i32 %6, !416, !DIExpression(), !1591)
  %7 = sext i32 %6 to i64, !dbg !1597
  %8 = getelementptr %struct.BtlMember, ptr %0, i64 %7, !dbg !1598
  %9 = getelementptr i8, ptr %8, i64 2532, !dbg !1599
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1600
    #dbg_value(ptr addrspace(271) %10, !1585, !DIExpression(), !1586)
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1601
  %12 = add nsw i32 %11, %1, !dbg !1603
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !1604
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1605
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1605
  %15 = tail call i32 @llvm.smin.i32(i32 %12, i32 %14), !dbg !1607
  store i32 %15, ptr addrspace(271) %10, align 4, !dbg !1608
  br label %16, !dbg !1607

16:                                               ; preds = %4, %2
  ret void, !dbg !1609
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasHealth(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1610 {
    #dbg_value(ptr %0, !1612, !DIExpression(), !1614)
    #dbg_value(i32 %1, !1613, !DIExpression(), !1614)
    #dbg_value(ptr %0, !741, !DIExpression(), !1615)
    #dbg_value(ptr %0, !661, !DIExpression(), !1618)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1620
  %4 = load i32, ptr %3, align 4, !dbg !1620
    #dbg_value(ptr %0, !410, !DIExpression(), !1621)
    #dbg_value(i32 %4, !416, !DIExpression(), !1621)
  %5 = sext i32 %4 to i64, !dbg !1623
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1624
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1625
  %8 = load i32, ptr %7, align 4, !dbg !1626
  %9 = icmp sge i32 %8, %1, !dbg !1627
  %10 = zext i1 %9 to i32, !dbg !1614
  ret i32 %10, !dbg !1628
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local i32 @BtlMember_AddKi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1629 {
    #dbg_value(ptr %0, !1631, !DIExpression(), !1635)
    #dbg_value(i32 %1, !1632, !DIExpression(), !1635)
    #dbg_value(ptr %0, !741, !DIExpression(), !1636)
    #dbg_value(ptr %0, !661, !DIExpression(), !1638)
    #dbg_value(ptr %0, !410, !DIExpression(), !1640)
    #dbg_value(i32 poison, !416, !DIExpression(), !1640)
    #dbg_value(ptr addrspace(271) poison, !1633, !DIExpression(), !1635)
    #dbg_value(i32 0, !1634, !DIExpression(), !1635)
  %3 = icmp slt i32 %1, 1, !dbg !1642
  br i1 %3, label %19, label %4, !dbg !1644

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1645
  %6 = load i32, ptr %5, align 4, !dbg !1645
    #dbg_value(i32 %6, !416, !DIExpression(), !1640)
  %7 = sext i32 %6 to i64, !dbg !1646
  %8 = getelementptr %struct.BtlMember, ptr %0, i64 %7, !dbg !1647
  %9 = getelementptr i8, ptr %8, i64 2532, !dbg !1648
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1649
    #dbg_value(ptr addrspace(271) %10, !1633, !DIExpression(), !1635)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1650
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1651
  %13 = add nsw i32 %12, %1, !dbg !1652
  store i32 %13, ptr addrspace(271) %11, align 4, !dbg !1653
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1654
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1654
  %16 = icmp sgt i32 %13, %15, !dbg !1656
  br i1 %16, label %17, label %19, !dbg !1657

17:                                               ; preds = %4
  %18 = sub nsw i32 %13, %15, !dbg !1658
    #dbg_value(i32 %18, !1634, !DIExpression(), !1635)
  store i32 %15, ptr addrspace(271) %11, align 4, !dbg !1660
  br label %19, !dbg !1661

19:                                               ; preds = %4, %17, %2
  %20 = phi i32 [ 0, %2 ], [ %18, %17 ], [ 0, %4 ], !dbg !1635
  ret i32 %20, !dbg !1662
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasKi(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1663 {
    #dbg_value(ptr %0, !1665, !DIExpression(), !1667)
    #dbg_value(i32 %1, !1666, !DIExpression(), !1667)
    #dbg_value(ptr %0, !741, !DIExpression(), !1668)
    #dbg_value(ptr %0, !661, !DIExpression(), !1671)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1673
  %4 = load i32, ptr %3, align 4, !dbg !1673
    #dbg_value(ptr %0, !410, !DIExpression(), !1674)
    #dbg_value(i32 %4, !416, !DIExpression(), !1674)
  %5 = sext i32 %4 to i64, !dbg !1676
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1677
  %7 = getelementptr i8, ptr %6, i64 2544, !dbg !1678
  %8 = load i32, ptr %7, align 4, !dbg !1678
  %9 = icmp sge i32 %8, %1, !dbg !1679
  %10 = zext i1 %9 to i32, !dbg !1667
  ret i32 %10, !dbg !1680
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1681 {
    #dbg_value(ptr %0, !1683, !DIExpression(), !1688)
    #dbg_value(i32 %1, !1684, !DIExpression(), !1688)
    #dbg_value(i32 %2, !1685, !DIExpression(), !1688)
    #dbg_value(ptr %0, !741, !DIExpression(), !1689)
    #dbg_value(ptr %0, !661, !DIExpression(), !1691)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1693
  %5 = load i32, ptr %4, align 4, !dbg !1693
    #dbg_value(ptr %0, !410, !DIExpression(), !1694)
    #dbg_value(i32 %5, !416, !DIExpression(), !1694)
  %6 = sext i32 %5 to i64, !dbg !1696
  %7 = getelementptr %struct.BtlMember, ptr %0, i64 %6, !dbg !1697
  %8 = getelementptr i8, ptr %7, i64 2532, !dbg !1698
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1699
    #dbg_value(ptr addrspace(271) %9, !1686, !DIExpression(), !1688)
    #dbg_value(i32 0, !1687, !DIExpression(), !1688)
  %10 = icmp eq i32 %2, 0, !dbg !1700
  br i1 %10, label %11, label %14, !dbg !1702

11:                                               ; preds = %3
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #12, !dbg !1703
  %13 = icmp eq i32 %12, 0, !dbg !1704
  br i1 %13, label %14, label %21, !dbg !1705

14:                                               ; preds = %11, %3
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1706
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1707
  %17 = sub nsw i32 %16, %1, !dbg !1708
  %18 = tail call i32 @llvm.smax.i32(i32 %17, i32 0), !dbg !1709
  %19 = lshr i32 %17, 31, !dbg !1709
  store i32 %18, ptr addrspace(271) %15, align 4, !dbg !1688
    #dbg_value(i32 %19, !1687, !DIExpression(), !1688)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1711
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !1712
  br label %21, !dbg !1713

21:                                               ; preds = %11, %14
  %22 = phi i32 [ %19, %14 ], [ 0, %11 ], !dbg !1688
  ret i32 %22, !dbg !1714
}

; Function Attrs: noimplicitfloat
declare !dbg !1715 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local i32 @BtlMember_DrainKi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1716 {
    #dbg_value(ptr %0, !1718, !DIExpression(), !1722)
    #dbg_value(i32 %1, !1719, !DIExpression(), !1722)
    #dbg_value(ptr %0, !741, !DIExpression(), !1723)
    #dbg_value(ptr %0, !661, !DIExpression(), !1725)
    #dbg_value(ptr %0, !410, !DIExpression(), !1727)
    #dbg_value(i32 poison, !416, !DIExpression(), !1727)
    #dbg_value(ptr addrspace(271) poison, !1720, !DIExpression(), !1722)
  %3 = icmp slt i32 %1, 1, !dbg !1729
  br i1 %3, label %17, label %4, !dbg !1731

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1732
  %6 = load i32, ptr %5, align 4, !dbg !1732
    #dbg_value(i32 %6, !416, !DIExpression(), !1727)
  %7 = sext i32 %6 to i64, !dbg !1733
  %8 = getelementptr %struct.BtlMember, ptr %0, i64 %7, !dbg !1734
  %9 = getelementptr i8, ptr %8, i64 2532, !dbg !1735
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1736
    #dbg_value(ptr addrspace(271) %10, !1720, !DIExpression(), !1722)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1737
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1738
    #dbg_value(i32 %12, !1721, !DIExpression(), !1722)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !1739
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !1740
  %14 = sub nsw i32 %12, %1, !dbg !1741
  %15 = tail call i32 @llvm.smax.i32(i32 %14, i32 0), !dbg !1742
  store i32 %15, ptr addrspace(271) %11, align 4, !dbg !1722
  %16 = tail call i32 @llvm.smin.i32(i32 %12, i32 %1), !dbg !1744
  br label %17, !dbg !1745

17:                                               ; preds = %2, %4
  %18 = phi i32 [ %16, %4 ], [ 0, %2 ], !dbg !1722
  ret i32 %18, !dbg !1746
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlMember_AddBlast(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1747 {
    #dbg_value(ptr %0, !1749, !DIExpression(), !1752)
    #dbg_value(i32 %1, !1750, !DIExpression(), !1752)
    #dbg_value(ptr %0, !741, !DIExpression(), !1753)
    #dbg_value(ptr %0, !661, !DIExpression(), !1755)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1757
  %4 = load i32, ptr %3, align 4, !dbg !1757
    #dbg_value(ptr %0, !410, !DIExpression(), !1758)
    #dbg_value(i32 %4, !416, !DIExpression(), !1758)
  %5 = sext i32 %4 to i64, !dbg !1760
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1761
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1762
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1763
    #dbg_value(ptr addrspace(271) %8, !1751, !DIExpression(), !1752)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !1764
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1765
  %11 = add nsw i32 %10, %1, !dbg !1766
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !1767
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1767
  %14 = tail call i32 @llvm.smin.i32(i32 %11, i32 %13), !dbg !1769
  store i32 %14, ptr addrspace(271) %9, align 4, !dbg !1770
  ret void, !dbg !1771
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasBlast(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1772 {
    #dbg_value(ptr %0, !1774, !DIExpression(), !1776)
    #dbg_value(i32 %1, !1775, !DIExpression(), !1776)
    #dbg_value(ptr %0, !741, !DIExpression(), !1777)
    #dbg_value(ptr %0, !661, !DIExpression(), !1780)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1782
  %4 = load i32, ptr %3, align 4, !dbg !1782
    #dbg_value(ptr %0, !410, !DIExpression(), !1783)
    #dbg_value(i32 %4, !416, !DIExpression(), !1783)
  %5 = sext i32 %4 to i64, !dbg !1785
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1786
  %7 = getelementptr i8, ptr %6, i64 2552, !dbg !1787
  %8 = load i32, ptr %7, align 4, !dbg !1787
  %9 = icmp sge i32 %8, %1, !dbg !1788
  %10 = zext i1 %9 to i32, !dbg !1776
  ret i32 %10, !dbg !1789
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlMember_SubBlast(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1790 {
    #dbg_value(ptr %0, !1792, !DIExpression(), !1795)
    #dbg_value(i32 %1, !1793, !DIExpression(), !1795)
    #dbg_value(ptr %0, !741, !DIExpression(), !1796)
    #dbg_value(ptr %0, !661, !DIExpression(), !1798)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1800
  %4 = load i32, ptr %3, align 4, !dbg !1800
    #dbg_value(ptr %0, !410, !DIExpression(), !1801)
    #dbg_value(i32 %4, !416, !DIExpression(), !1801)
  %5 = sext i32 %4 to i64, !dbg !1803
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1804
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1805
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1806
    #dbg_value(ptr addrspace(271) %8, !1794, !DIExpression(), !1795)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !1807
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1808
  %11 = sub nsw i32 %10, %1, !dbg !1809
  %12 = tail call i32 @llvm.smax.i32(i32 %11, i32 0), !dbg !1810
  store i32 %12, ptr addrspace(271) %9, align 4, !dbg !1795
  ret void, !dbg !1812
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlMember_AddMaxPower(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1813 {
    #dbg_value(ptr %0, !1815, !DIExpression(), !1818)
    #dbg_value(i32 %1, !1816, !DIExpression(), !1818)
    #dbg_value(ptr %0, !741, !DIExpression(), !1819)
    #dbg_value(ptr %0, !661, !DIExpression(), !1821)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1823
  %4 = load i32, ptr %3, align 4, !dbg !1823
    #dbg_value(ptr %0, !410, !DIExpression(), !1824)
    #dbg_value(i32 %4, !416, !DIExpression(), !1824)
  %5 = sext i32 %4 to i64, !dbg !1826
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1827
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1828
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1829
    #dbg_value(ptr addrspace(271) %8, !1817, !DIExpression(), !1818)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !1830
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1831
  %11 = add nsw i32 %10, %1, !dbg !1832
  %12 = tail call i32 @llvm.smin.i32(i32 %11, i32 30000), !dbg !1833
  store i32 %12, ptr addrspace(271) %9, align 4, !dbg !1818
  ret void, !dbg !1835
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlMember_SubMaxPower(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1836 {
    #dbg_value(ptr %0, !1838, !DIExpression(), !1841)
    #dbg_value(i32 %1, !1839, !DIExpression(), !1841)
    #dbg_value(ptr %0, !741, !DIExpression(), !1842)
    #dbg_value(ptr %0, !661, !DIExpression(), !1844)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1846
  %4 = load i32, ptr %3, align 4, !dbg !1846
    #dbg_value(ptr %0, !410, !DIExpression(), !1847)
    #dbg_value(i32 %4, !416, !DIExpression(), !1847)
  %5 = sext i32 %4 to i64, !dbg !1849
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1850
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1851
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1852
    #dbg_value(ptr addrspace(271) %8, !1840, !DIExpression(), !1841)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !1853
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1854
  %11 = sub nsw i32 %10, %1, !dbg !1855
  %12 = tail call i32 @llvm.smax.i32(i32 %11, i32 0), !dbg !1856
  store i32 %12, ptr addrspace(271) %9, align 4, !dbg !1841
  ret void, !dbg !1858
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMember_SetMaxPower(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1859 {
    #dbg_value(ptr %0, !1861, !DIExpression(), !1864)
    #dbg_value(i32 %1, !1862, !DIExpression(), !1864)
    #dbg_value(ptr %0, !741, !DIExpression(), !1865)
    #dbg_value(ptr %0, !661, !DIExpression(), !1867)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1869
  %4 = load i32, ptr %3, align 4, !dbg !1869
    #dbg_value(ptr %0, !410, !DIExpression(), !1870)
    #dbg_value(i32 %4, !416, !DIExpression(), !1870)
  %5 = sext i32 %4 to i64, !dbg !1872
  %6 = getelementptr %struct.BtlMember, ptr %0, i64 %5, !dbg !1873
  %7 = getelementptr i8, ptr %6, i64 2532, !dbg !1874
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1875
    #dbg_value(ptr addrspace(271) %8, !1863, !DIExpression(), !1864)
  %9 = tail call i32 @BtlUtil_Clamp(i32 noundef %1, i32 noundef 0, i32 noundef 30000) #12, !dbg !1876
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !1877
  store i32 %9, ptr addrspace(271) %10, align 4, !dbg !1878
  ret void, !dbg !1879
}

; Function Attrs: noimplicitfloat
declare !dbg !1880 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @BtlMember_GetHealthRatio(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1883 {
    #dbg_value(ptr %0, !1887, !DIExpression(), !1889)
    #dbg_value(ptr %0, !741, !DIExpression(), !1890)
    #dbg_value(ptr %0, !661, !DIExpression(), !1892)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1894
  %3 = load i32, ptr %2, align 4, !dbg !1894
    #dbg_value(ptr %0, !410, !DIExpression(), !1895)
    #dbg_value(i32 %3, !416, !DIExpression(), !1895)
  %4 = sext i32 %3 to i64, !dbg !1897
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !1898
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !1899
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1900
    #dbg_value(ptr addrspace(271) %7, !1888, !DIExpression(), !1889)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1901
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1901
  %10 = icmp sgt i32 %9, 0, !dbg !1903
  br i1 %10, label %11, label %16, !dbg !1904

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %7, align 4, !dbg !1905
  %13 = sitofp i32 %12 to float, !dbg !1907
  %14 = uitofp nneg i32 %9 to float, !dbg !1908
  %15 = fdiv float %13, %14, !dbg !1909
  br label %16, !dbg !1910

16:                                               ; preds = %1, %11
  %17 = phi float [ %15, %11 ], [ 0.000000e+00, %1 ], !dbg !1889
  ret float %17, !dbg !1911
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local float @BtlMember_GetTeamHealthRatio(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !1912 {
    #dbg_value(ptr %0, !1914, !DIExpression(), !1921)
    #dbg_value(i32 0, !1915, !DIExpression(), !1921)
    #dbg_value(i32 0, !1916, !DIExpression(), !1921)
    #dbg_value(i32 0, !1917, !DIExpression(), !1921)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %3 = load i32, ptr %2, align 4
  %4 = icmp sgt i32 %3, 0, !dbg !1922
  br i1 %4, label %5, label %58, !dbg !1923

5:                                                ; preds = %1
  %6 = zext nneg i32 %3 to i64, !dbg !1924
  %7 = and i64 %6, 1, !dbg !1925
  %8 = icmp eq i32 %3, 1, !dbg !1925
  br i1 %8, label %37, label %9, !dbg !1925

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483646, !dbg !1925
  br label %11, !dbg !1925

11:                                               ; preds = %11, %9
  %12 = phi i64 [ 0, %9 ], [ %32, %11 ]
  %13 = phi i32 [ 0, %9 ], [ %28, %11 ]
  %14 = phi i32 [ 0, %9 ], [ %31, %11 ]
  %15 = phi i64 [ 0, %9 ], [ %33, %11 ]
    #dbg_value(i64 %12, !1917, !DIExpression(), !1921)
    #dbg_value(i32 %13, !1916, !DIExpression(), !1921)
    #dbg_value(i32 %14, !1915, !DIExpression(), !1921)
    #dbg_value(ptr %0, !285, !DIExpression(), !1926)
    #dbg_value(i64 %12, !291, !DIExpression(), !1926)
    #dbg_value(ptr %0, !410, !DIExpression(), !1928)
    #dbg_value(i64 %12, !416, !DIExpression(), !1928)
  %16 = getelementptr %struct.BtlMember, ptr %0, i64 %12, !dbg !1930
  %17 = getelementptr i8, ptr %16, i64 2532, !dbg !1931
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1932
    #dbg_value(ptr addrspace(271) %18, !1918, !DIExpression(), !1933)
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1934
  %20 = add nsw i32 %19, %13, !dbg !1935
    #dbg_value(i32 %20, !1916, !DIExpression(), !1921)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1936
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1936
  %23 = add nsw i32 %22, %14, !dbg !1937
    #dbg_value(i32 %23, !1915, !DIExpression(), !1921)
    #dbg_value(i64 %12, !1917, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1921)
    #dbg_value(i64 %12, !291, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1926)
    #dbg_value(i64 %12, !416, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1928)
  %24 = getelementptr %struct.BtlMember, ptr %0, i64 %12, !dbg !1938
  %25 = getelementptr i8, ptr %24, i64 2696, !dbg !1939
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !1940
    #dbg_value(ptr addrspace(271) %26, !1918, !DIExpression(), !1933)
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1934
  %28 = add nsw i32 %27, %20, !dbg !1941
    #dbg_value(i32 %28, !1916, !DIExpression(), !1921)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !1936
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1936
  %31 = add nsw i32 %30, %23, !dbg !1942
    #dbg_value(i32 %31, !1915, !DIExpression(), !1921)
  %32 = add nuw nsw i64 %12, 2, !dbg !1943
    #dbg_value(i64 %32, !1917, !DIExpression(), !1921)
  %33 = add i64 %15, 2, !dbg !1944
  %34 = icmp eq i64 %33, %10, !dbg !1944
  br i1 %34, label %35, label %11, !dbg !1944, !llvm.loop !1945

35:                                               ; preds = %11
  %36 = icmp eq i64 %7, 0, !dbg !1925
  br i1 %36, label %50, label %37, !dbg !1925

37:                                               ; preds = %35, %5
  %38 = phi i64 [ 0, %5 ], [ %32, %35 ]
  %39 = phi i32 [ 0, %5 ], [ %28, %35 ]
  %40 = phi i32 [ 0, %5 ], [ %31, %35 ]
  %41 = icmp ne i64 %7, 0, !dbg !1947
  tail call void @llvm.assume(i1 %41), !dbg !1947
    #dbg_value(i64 %38, !1917, !DIExpression(), !1921)
    #dbg_value(i32 %39, !1916, !DIExpression(), !1921)
    #dbg_value(i32 %40, !1915, !DIExpression(), !1921)
    #dbg_value(ptr %0, !285, !DIExpression(), !1926)
    #dbg_value(i64 %38, !291, !DIExpression(), !1926)
    #dbg_value(ptr %0, !410, !DIExpression(), !1928)
    #dbg_value(i64 %38, !416, !DIExpression(), !1928)
  %42 = getelementptr %struct.BtlMember, ptr %0, i64 %38, !dbg !1948
  %43 = getelementptr i8, ptr %42, i64 2532, !dbg !1949
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !1950
    #dbg_value(ptr addrspace(271) %44, !1918, !DIExpression(), !1933)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1934
  %46 = add nsw i32 %45, %39, !dbg !1951
    #dbg_value(i32 %46, !1916, !DIExpression(), !1921)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1936
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1936
  %49 = add nsw i32 %48, %40, !dbg !1952
    #dbg_value(i32 %49, !1915, !DIExpression(), !1921)
    #dbg_value(i64 %38, !1917, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1921)
  br label %50, !dbg !1953

50:                                               ; preds = %35, %37
  %51 = phi i32 [ %28, %35 ], [ %46, %37 ], !dbg !1935
  %52 = phi i32 [ %31, %35 ], [ %49, %37 ], !dbg !1937
  %53 = icmp sgt i32 %52, 0, !dbg !1953
  br i1 %53, label %54, label %58, !dbg !1955

54:                                               ; preds = %50
  %55 = sitofp i32 %51 to float, !dbg !1956
  %56 = uitofp nneg i32 %52 to float, !dbg !1958
  %57 = fdiv float %55, %56, !dbg !1959
  br label %58, !dbg !1960

58:                                               ; preds = %1, %50, %54
  %59 = phi float [ %57, %54 ], [ 0.000000e+00, %50 ], [ 0.000000e+00, %1 ], !dbg !1921
  ret float %59, !dbg !1961
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @BtlMember_GetKiRatio(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1962 {
    #dbg_value(ptr %0, !1964, !DIExpression(), !1966)
    #dbg_value(ptr %0, !741, !DIExpression(), !1967)
    #dbg_value(ptr %0, !661, !DIExpression(), !1969)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1971
  %3 = load i32, ptr %2, align 4, !dbg !1971
    #dbg_value(ptr %0, !410, !DIExpression(), !1972)
    #dbg_value(i32 %3, !416, !DIExpression(), !1972)
  %4 = sext i32 %3 to i64, !dbg !1974
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !1975
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !1976
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1977
    #dbg_value(ptr addrspace(271) %7, !1965, !DIExpression(), !1966)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1978
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1978
  %10 = icmp sgt i32 %9, 0, !dbg !1980
  br i1 %10, label %11, label %17, !dbg !1981

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1982
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1982
  %14 = sitofp i32 %13 to float, !dbg !1984
  %15 = uitofp nneg i32 %9 to float, !dbg !1985
  %16 = fdiv float %14, %15, !dbg !1986
  br label %17, !dbg !1987

17:                                               ; preds = %1, %11
  %18 = phi float [ %16, %11 ], [ 0.000000e+00, %1 ], !dbg !1966
  ret float %18, !dbg !1988
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsHealthFull(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !1989 {
    #dbg_value(ptr %0, !1991, !DIExpression(), !1993)
    #dbg_value(ptr %0, !741, !DIExpression(), !1994)
    #dbg_value(ptr %0, !661, !DIExpression(), !1996)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !1998
  %3 = load i32, ptr %2, align 4, !dbg !1998
    #dbg_value(ptr %0, !410, !DIExpression(), !1999)
    #dbg_value(i32 %3, !416, !DIExpression(), !1999)
  %4 = sext i32 %3 to i64, !dbg !2001
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2002
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !2003
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2004
    #dbg_value(ptr addrspace(271) %7, !1992, !DIExpression(), !1993)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2005
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !2007
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2007
  %11 = icmp sge i32 %8, %10, !dbg !2008
  %12 = zext i1 %11 to i32, !dbg !1993
  ret i32 %12, !dbg !2009
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsKiFull(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2010 {
    #dbg_value(ptr %0, !2012, !DIExpression(), !2014)
    #dbg_value(ptr %0, !741, !DIExpression(), !2015)
    #dbg_value(ptr %0, !661, !DIExpression(), !2017)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2019
  %3 = load i32, ptr %2, align 4, !dbg !2019
    #dbg_value(ptr %0, !410, !DIExpression(), !2020)
    #dbg_value(i32 %3, !416, !DIExpression(), !2020)
  %4 = sext i32 %3 to i64, !dbg !2022
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2023
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !2024
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2025
    #dbg_value(ptr addrspace(271) %7, !2013, !DIExpression(), !2014)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !2026
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2026
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2028
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2028
  %12 = icmp sge i32 %9, %11, !dbg !2029
  %13 = zext i1 %12 to i32, !dbg !2014
  ret i32 %13, !dbg !2030
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsMaxPowerFull(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2031 {
    #dbg_value(ptr %0, !2033, !DIExpression(), !2034)
    #dbg_value(ptr %0, !741, !DIExpression(), !2035)
    #dbg_value(ptr %0, !661, !DIExpression(), !2038)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2040
  %3 = load i32, ptr %2, align 4, !dbg !2040
    #dbg_value(ptr %0, !410, !DIExpression(), !2041)
    #dbg_value(i32 %3, !416, !DIExpression(), !2041)
  %4 = sext i32 %3 to i64, !dbg !2043
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2044
  %6 = getelementptr i8, ptr %5, i64 2560, !dbg !2045
  %7 = load i32, ptr %6, align 4, !dbg !2045
  %8 = icmp sgt i32 %7, 29999, !dbg !2046
  %9 = zext i1 %8 to i32, !dbg !2034
  ret i32 %9, !dbg !2047
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsHealthEmpty(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2048 {
    #dbg_value(ptr %0, !2050, !DIExpression(), !2051)
    #dbg_value(ptr %0, !741, !DIExpression(), !2052)
    #dbg_value(ptr %0, !661, !DIExpression(), !2054)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2056
  %3 = load i32, ptr %2, align 4, !dbg !2056
    #dbg_value(ptr %0, !410, !DIExpression(), !2057)
    #dbg_value(i32 %3, !416, !DIExpression(), !2057)
  %4 = sext i32 %3 to i64, !dbg !2059
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2060
  %6 = getelementptr i8, ptr %5, i64 2532, !dbg !2061
  %7 = load i32, ptr %6, align 4, !dbg !2062
  %8 = icmp slt i32 %7, 1, !dbg !2063
  %9 = zext i1 %8 to i32, !dbg !2064
  ret i32 %9, !dbg !2065
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsKiEmpty(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2066 {
    #dbg_value(ptr %0, !2068, !DIExpression(), !2069)
    #dbg_value(ptr %0, !741, !DIExpression(), !2070)
    #dbg_value(ptr %0, !661, !DIExpression(), !2072)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2074
  %3 = load i32, ptr %2, align 4, !dbg !2074
    #dbg_value(ptr %0, !410, !DIExpression(), !2075)
    #dbg_value(i32 %3, !416, !DIExpression(), !2075)
  %4 = sext i32 %3 to i64, !dbg !2077
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2078
  %6 = getelementptr i8, ptr %5, i64 2544, !dbg !2079
  %7 = load i32, ptr %6, align 4, !dbg !2079
  %8 = icmp slt i32 %7, 1, !dbg !2080
  %9 = zext i1 %8 to i32, !dbg !2081
  ret i32 %9, !dbg !2082
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_IsMaxPowerEmpty(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2083 {
    #dbg_value(ptr %0, !2085, !DIExpression(), !2086)
    #dbg_value(ptr %0, !741, !DIExpression(), !2087)
    #dbg_value(ptr %0, !661, !DIExpression(), !2089)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2091
  %3 = load i32, ptr %2, align 4, !dbg !2091
    #dbg_value(ptr %0, !410, !DIExpression(), !2092)
    #dbg_value(i32 %3, !416, !DIExpression(), !2092)
  %4 = sext i32 %3 to i64, !dbg !2094
  %5 = getelementptr %struct.BtlMember, ptr %0, i64 %4, !dbg !2095
  %6 = getelementptr i8, ptr %5, i64 2560, !dbg !2096
  %7 = load i32, ptr %6, align 4, !dbg !2096
  %8 = icmp slt i32 %7, 1, !dbg !2097
  %9 = zext i1 %8 to i32, !dbg !2098
  ret i32 %9, !dbg !2099
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasAbility(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1283 {
    #dbg_value(ptr %0, !1285, !DIExpression(), !2100)
    #dbg_value(i32 %1, !1286, !DIExpression(), !2100)
    #dbg_value(i32 %1, !1287, !DIExpression(), !2101)
    #dbg_value(ptr %0, !842, !DIExpression(), !2102)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2104
  %4 = load i32, ptr %3, align 4, !dbg !2105
    #dbg_value(i32 %4, !1288, !DIExpression(), !2101)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2101)
    #dbg_value(ptr %0, !453, !DIExpression(), !2106)
    #dbg_value(i32 %4, !458, !DIExpression(), !2106)
    #dbg_value(i32 %1, !459, !DIExpression(), !2106)
    #dbg_value(ptr %0, !410, !DIExpression(), !2108)
    #dbg_value(i32 %4, !416, !DIExpression(), !2108)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !2110
  %6 = sext i32 %4 to i64, !dbg !2111
  %7 = getelementptr inbounds %struct.BtlMember, ptr %5, i64 %6, !dbg !2112
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2113
    #dbg_value(ptr addrspace(271) %8, !460, !DIExpression(), !2106)
  %9 = and i32 %1, 31, !dbg !2114
    #dbg_value(!DIArgList(i32 1, i32 %9), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2106)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2115
  %11 = ashr i32 %1, 5, !dbg !2116
  %12 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %11, !dbg !2117
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2117
  %14 = lshr i32 %13, %9, !dbg !2118
  %15 = and i32 %14, 1, !dbg !2118
  ret i32 %15, !dbg !2119
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlMember_HasAnyListedAbility(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !2120 {
    #dbg_assign(i1 poison, !2123, !DIExpression(), !2128, ptr poison, !DIExpression(), !2129)
    #dbg_value(ptr %0, !2122, !DIExpression(), !2129)
    #dbg_assign(i1 poison, !2123, !DIExpression(), !2130, ptr poison, !DIExpression(), !2129)
    #dbg_value(i32 0, !2127, !DIExpression(), !2129)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  %3 = load i32, ptr %2, align 4
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  %5 = sext i32 %3 to i64
  %6 = getelementptr inbounds %struct.BtlMember, ptr %4, i64 %5
  %7 = addrspacecast ptr %6 to ptr addrspace(271)
    #dbg_value(i64 0, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 77, !1286, !DIExpression(), !2131)
    #dbg_value(i32 77, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 77, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 13), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !2139
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2139
    #dbg_value(i64 0, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 1, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 78, !1286, !DIExpression(), !2131)
    #dbg_value(i32 78, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 78, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 14), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 1, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 2, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 79, !1286, !DIExpression(), !2131)
    #dbg_value(i32 79, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 79, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 15), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 2, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 3, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 80, !1286, !DIExpression(), !2131)
    #dbg_value(i32 80, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 80, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 16), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 3, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 4, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 81, !1286, !DIExpression(), !2131)
    #dbg_value(i32 81, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 81, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 17), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 4, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 5, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 82, !1286, !DIExpression(), !2131)
    #dbg_value(i32 82, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 82, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 18), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 5, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 6, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 83, !1286, !DIExpression(), !2131)
    #dbg_value(i32 83, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 83, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 19), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 6, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 7, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 84, !1286, !DIExpression(), !2131)
    #dbg_value(i32 84, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 84, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 20), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 7, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 8, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 85, !1286, !DIExpression(), !2131)
    #dbg_value(i32 85, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 85, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 21), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 8, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
    #dbg_value(i64 9, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 86, !1286, !DIExpression(), !2131)
    #dbg_value(i32 86, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 86, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 22), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
    #dbg_value(i64 9, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
  %10 = and i32 %9, 8380416, !dbg !2140
  %11 = icmp eq i32 %10, 0, !dbg !2140
  br i1 %11, label %12, label %17, !dbg !2140

12:                                               ; preds = %1
    #dbg_value(i64 10, !2127, !DIExpression(), !2129)
    #dbg_value(ptr %0, !1285, !DIExpression(), !2131)
    #dbg_value(i32 116, !1286, !DIExpression(), !2131)
    #dbg_value(i32 116, !1287, !DIExpression(), !2136)
    #dbg_value(i32 %3, !1288, !DIExpression(), !2136)
    #dbg_value(ptr %0, !1289, !DIExpression(), !2136)
    #dbg_value(ptr %0, !453, !DIExpression(), !2137)
    #dbg_value(i32 %3, !458, !DIExpression(), !2137)
    #dbg_value(i32 116, !459, !DIExpression(), !2137)
    #dbg_value(ptr addrspace(271) %7, !460, !DIExpression(), !2137)
    #dbg_value(!DIArgList(i32 1, i32 20), !461, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !2137)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !2139
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2139
    #dbg_value(i64 10, !2127, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2129)
  %15 = lshr i32 %14, 20, !dbg !2141
  %16 = and i32 %15, 1, !dbg !2141
  br label %17, !dbg !2141

17:                                               ; preds = %12, %1
  %18 = phi i32 [ 1, %1 ], [ %16, %12 ], !dbg !2129
  ret i32 %18, !dbg !2142
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_CombatDamageFrom(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2143 {
    #dbg_value(ptr %0, !2147, !DIExpression(), !2151)
    #dbg_value(i32 %1, !2148, !DIExpression(), !2151)
    #dbg_value(i32 %2, !2149, !DIExpression(), !2151)
    #dbg_value(i32 %3, !2150, !DIExpression(), !2151)
    #dbg_value(ptr %0, !2152, !DIExpression(), !2168)
    #dbg_value(i32 %1, !2157, !DIExpression(), !2168)
    #dbg_value(i32 %2, !2158, !DIExpression(), !2168)
    #dbg_value(i32 %3, !2159, !DIExpression(), !2168)
    #dbg_value(i32 -1, !2160, !DIExpression(), !2168)
    #dbg_value(i32 0, !2161, !DIExpression(), !2168)
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2170
    #dbg_value(ptr addrspace(271) %5, !2162, !DIExpression(), !2168)
  %6 = icmp sgt i32 %1, 0, !dbg !2171
  br i1 %6, label %7, label %28, !dbg !2172

7:                                                ; preds = %4
  %8 = load i32, ptr addrspace(271) %5, align 4, !dbg !2173
  %9 = tail call i64 @Port_CombatPowerGapForProfile(i32 noundef %3, i32 noundef %8, i32 noundef -1, i32 noundef 0) #12, !dbg !2174
    #dbg_value(i64 %9, !2164, !DIExpression(), !2168)
  %10 = icmp eq i64 %9, 0, !dbg !2175
  br i1 %10, label %28, label %11, !dbg !2177

11:                                               ; preds = %7
    #dbg_value(ptr %0, !741, !DIExpression(), !2178)
    #dbg_value(ptr %0, !661, !DIExpression(), !2182)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2184
  %13 = load i32, ptr %12, align 4, !dbg !2184
    #dbg_value(ptr %0, !410, !DIExpression(), !2185)
    #dbg_value(i32 %13, !416, !DIExpression(), !2185)
  %14 = sext i32 %13 to i64, !dbg !2187
  %15 = getelementptr %struct.BtlMember, ptr %0, i64 %14, !dbg !2188
  %16 = getelementptr i8, ptr %15, i64 2532, !dbg !2189
  %17 = load i32, ptr %16, align 4, !dbg !2190
  %18 = icmp slt i32 %17, 2, !dbg !2191
  br i1 %18, label %46, label %19, !dbg !2192

19:                                               ; preds = %11
  %20 = zext nneg i32 %1 to i64, !dbg !2193
  %21 = icmp sgt i64 %9, %20, !dbg !2194
  br i1 %21, label %25, label %22, !dbg !2195

22:                                               ; preds = %19
  %23 = trunc i64 %9 to i32, !dbg !2196
  %24 = sdiv i32 %1, %23, !dbg !2197
  br label %25, !dbg !2198

25:                                               ; preds = %22, %19
  %26 = phi i32 [ %24, %22 ], [ 1, %19 ], !dbg !2199
    #dbg_value(i32 %26, !2157, !DIExpression(), !2168)
  %27 = or i32 %2, 1024, !dbg !2200
    #dbg_value(i32 %27, !2158, !DIExpression(), !2168)
  br label %28, !dbg !2201

28:                                               ; preds = %25, %7, %4
  %29 = phi i32 [ %27, %25 ], [ %2, %7 ], [ %2, %4 ]
  %30 = phi i32 [ %26, %25 ], [ %1, %7 ], [ %1, %4 ]
    #dbg_value(i32 %30, !2157, !DIExpression(), !2168)
    #dbg_value(i32 %29, !2158, !DIExpression(), !2168)
    #dbg_value(ptr %0, !741, !DIExpression(), !2202)
    #dbg_value(ptr %0, !661, !DIExpression(), !2204)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2206
  %32 = load i32, ptr %31, align 4, !dbg !2206
    #dbg_value(ptr %0, !410, !DIExpression(), !2207)
    #dbg_value(i32 %32, !416, !DIExpression(), !2207)
  %33 = sext i32 %32 to i64, !dbg !2209
  %34 = getelementptr %struct.BtlMember, ptr %0, i64 %33, !dbg !2210
  %35 = getelementptr i8, ptr %34, i64 2532, !dbg !2211
  %36 = load i32, ptr %35, align 4, !dbg !2212
    #dbg_value(i32 %36, !2165, !DIExpression(), !2213)
  %37 = tail call fastcc i32 @damage_from(ptr noundef %0, i32 noundef %30, i32 noundef %29, i32 noundef %3, i32 noundef -1, i32 noundef 0) #13, !dbg !2214
    #dbg_value(i32 %37, !2167, !DIExpression(), !2213)
    #dbg_value(ptr %0, !741, !DIExpression(), !2215)
    #dbg_value(ptr %0, !661, !DIExpression(), !2218)
  %38 = load i32, ptr %31, align 4, !dbg !2220
    #dbg_value(ptr %0, !410, !DIExpression(), !2221)
    #dbg_value(i32 %38, !416, !DIExpression(), !2221)
  %39 = sext i32 %38 to i64, !dbg !2223
  %40 = getelementptr %struct.BtlMember, ptr %0, i64 %39, !dbg !2224
  %41 = getelementptr i8, ptr %40, i64 2532, !dbg !2225
  %42 = load i32, ptr %41, align 4, !dbg !2226
  %43 = icmp slt i32 %42, %36, !dbg !2227
  br i1 %43, label %44, label %46, !dbg !2228

44:                                               ; preds = %28
  %45 = load i32, ptr addrspace(271) %5, align 4, !dbg !2229
  tail call void @BulmaCombatContact(i32 noundef %3, i32 noundef %45) #12, !dbg !2230
  br label %46, !dbg !2230

46:                                               ; preds = %11, %28, %44
  %47 = phi i32 [ 0, %11 ], [ %37, %44 ], [ %37, %28 ], !dbg !2168
  ret i32 %47, !dbg !2231
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GrabDiscardDamage(i32 noundef %0) local_unnamed_addr #0 !dbg !2232 {
    #dbg_value(i32 %0, !2236, !DIExpression(), !2238)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !2239
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2240
    #dbg_value(ptr addrspace(271) %3, !2237, !DIExpression(), !2238)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3476, !dbg !2241
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2242
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 48) #12, !dbg !2243
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3520, !dbg !2244
  store i32 -1, ptr addrspace(271) %7, align 4, !dbg !2245
  ret void, !dbg !2246
}

; Function Attrs: noimplicitfloat
declare !dbg !2247 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMembers_UpdateQueuedDamage() local_unnamed_addr #0 !dbg !2250 {
    #dbg_value(i32 0, !2254, !DIExpression(), !2272)
  %1 = tail call i32 @BtlChar_GetCount() #12, !dbg !2273
  %2 = icmp sgt i32 %1, 0, !dbg !2274
  br i1 %2, label %3, label %316, !dbg !2275

3:                                                ; preds = %0, %312
  %4 = phi i32 [ %313, %312 ], [ 0, %0 ]
    #dbg_value(i32 %4, !2254, !DIExpression(), !2272)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #12, !dbg !2276
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2277
    #dbg_value(ptr addrspace(271) %6, !2255, !DIExpression(), !2278)
  %7 = tail call i32 @BtlChar_IsFrozen(ptr noundef %5) #12, !dbg !2279
  %8 = icmp eq i32 %7, 0, !dbg !2281
  br i1 %8, label %9, label %312, !dbg !2282

9:                                                ; preds = %3
    #dbg_value(ptr %5, !155, !DIExpression(), !2283)
    #dbg_value(i32 0, !181, !DIExpression(), !2283)
  %10 = tail call i32 @BtlChar_FrameMod(i32 noundef 30) #12, !dbg !2285
  %11 = icmp eq i32 %10, 0, !dbg !2287
  br i1 %11, label %12, label %140, !dbg !2288

12:                                               ; preds = %9
  %13 = tail call i32 @BtlScene_IsTimeStopped() #12, !dbg !2289
  %14 = icmp eq i32 %13, 0, !dbg !2290
  br i1 %14, label %15, label %140, !dbg !2291

15:                                               ; preds = %12
  %16 = tail call i32 @BtlStage_IsReady() #12, !dbg !2292
  %17 = icmp eq i32 %16, 0, !dbg !2293
  br i1 %17, label %140, label %18, !dbg !2294

18:                                               ; preds = %15
  %19 = tail call i32 @Port_NetActive() #12, !dbg !2295
  %20 = icmp eq i32 %19, 0, !dbg !2296
  br i1 %20, label %21, label %140, !dbg !2297

21:                                               ; preds = %18
  %22 = tail call i32 @BattleReplay_IsActive() #12, !dbg !2298
  %23 = icmp eq i32 %22, 0, !dbg !2299
  br i1 %23, label %24, label %140, !dbg !2300

24:                                               ; preds = %21
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 3) #12, !dbg !2301
  %26 = icmp eq i32 %25, 0, !dbg !2303
  br i1 %26, label %140, label %27, !dbg !2304

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !2305
  %29 = tail call i32 @Port_StoryHeld(i32 noundef %28) #12, !dbg !2306
  %30 = icmp eq i32 %29, 0, !dbg !2307
  br i1 %30, label %31, label %140, !dbg !2308

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2309
  %33 = load i32, ptr %32, align 4, !dbg !2309
  %34 = tail call i32 @BtlCharApi_IsHidden(i32 noundef %33) #12, !dbg !2310
  %35 = icmp eq i32 %34, 0, !dbg !2311
  br i1 %35, label %36, label %140, !dbg !2312

36:                                               ; preds = %31
    #dbg_value(ptr %5, !741, !DIExpression(), !2313)
    #dbg_value(ptr %5, !661, !DIExpression(), !2315)
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 2452, !dbg !2317
  %38 = load i32, ptr %37, align 4, !dbg !2317
    #dbg_value(ptr %5, !410, !DIExpression(), !2318)
    #dbg_value(i32 %38, !416, !DIExpression(), !2318)
  %39 = sext i32 %38 to i64, !dbg !2320
  %40 = getelementptr %struct.BtlMember, ptr %5, i64 %39, !dbg !2321
  %41 = getelementptr i8, ptr %40, i64 2532, !dbg !2322
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !2323
    #dbg_value(ptr addrspace(271) %42, !156, !DIExpression(), !2283)
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2324
  %44 = icmp slt i32 %43, 1, !dbg !2326
  br i1 %44, label %140, label %45, !dbg !2327

45:                                               ; preds = %36
  %46 = tail call i32 @Battle_GetStage() #12, !dbg !2328
    #dbg_value(i32 %46, !180, !DIExpression(), !2283)
  %47 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %5) #12, !dbg !2329
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !2330
    #dbg_value(ptr addrspace(271) %48, !158, !DIExpression(), !2283)
  %49 = icmp eq i32 %46, 3, !dbg !2331
  br i1 %49, label %50, label %63, !dbg !2332

50:                                               ; preds = %45
    #dbg_value(ptr poison, !183, !DIExpression(), !2333)
  %51 = tail call float @BtlStage_GetRadius() #12, !dbg !2334
    #dbg_value(float %51, !187, !DIExpression(), !2333)
    #dbg_value(i32 %46, !188, !DIExpression(), !2333)
    #dbg_value(i32 3, !2335, !DIExpression(), !2345)
    #dbg_value(i32 0, !2341, !DIExpression(), !2345)
    #dbg_value(float 0.000000e+00, !2342, !DIExpression(), !2345)
    #dbg_value(float %51, !2343, !DIExpression(), !2345)
    #dbg_value(ptr poison, !2344, !DIExpression(), !2345)
  %52 = fcmp oeq float %51, 1.200000e+03, !dbg !2347
  %53 = select i1 %52, float 3.000000e+01, float 6.000000e+01, !dbg !2351
  %54 = fcmp oeq float %51, 4.800000e+03, !dbg !2352
  %55 = select i1 %54, float 1.200000e+02, float %53, !dbg !2354
    #dbg_value(float %55, !179, !DIExpression(), !2283)
  %56 = icmp eq ptr addrspace(271) %48, null
  br i1 %56, label %63, label %57, !dbg !2355

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !2356
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !2356
  %60 = fadd float %55, -5.000000e-01, !dbg !2357
  %61 = fcmp oge float %59, %60, !dbg !2358
  %62 = zext i1 %61 to i32, !dbg !2359
    #dbg_value(i32 %62, !181, !DIExpression(), !2283)
  br label %63, !dbg !2360

63:                                               ; preds = %57, %50, %45
  %64 = phi float [ %55, %50 ], [ %55, %57 ], [ undef, %45 ]
  %65 = phi i32 [ 0, %50 ], [ %62, %57 ], [ 0, %45 ], !dbg !2283
    #dbg_value(float %64, !179, !DIExpression(), !2283)
    #dbg_value(i32 %65, !181, !DIExpression(), !2283)
  %66 = load i32, ptr %32, align 4, !dbg !2361
  %67 = tail call i32 @BtlCharApi_GetChara(i32 noundef %66) #12, !dbg !2362
    #dbg_value(i32 %67, !2363, !DIExpression(), !2366)
  %68 = add i32 %67, -118, !dbg !2368
  %69 = icmp ult i32 %68, -6, !dbg !2368
  %70 = add i32 %67, -295, !dbg !2368
  %71 = icmp ult i32 %70, -4, !dbg !2368
  %72 = and i1 %69, %71, !dbg !2369
    #dbg_value(i1 %72, !189, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2370)
  %73 = icmp eq i32 %46, 44, !dbg !2369
    #dbg_value(i1 %73, !191, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2370)
    #dbg_value(i32 %65, !192, !DIExpression(), !2370)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !2371
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !2372
    #dbg_value(i32 %75, !193, !DIExpression(), !2370)
    #dbg_value(i32 %75, !2373, !DIExpression(), !2382)
    #dbg_value(i32 %65, !2378, !DIExpression(), !2382)
    #dbg_value(i1 %73, !2379, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2382)
    #dbg_value(i1 %72, !2380, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2382)
  %76 = icmp slt i32 %75, 1, !dbg !2384
  br i1 %76, label %84, label %77, !dbg !2386

77:                                               ; preds = %63
  %78 = icmp eq i32 %65, 0, !dbg !2387
  br i1 %78, label %83, label %79, !dbg !2389

79:                                               ; preds = %77
  %80 = udiv i32 %75, 20, !dbg !2390
    #dbg_value(i32 %80, !2381, !DIExpression(), !2382)
  %81 = icmp samesign ult i32 %75, 20, !dbg !2392
  %82 = select i1 %81, i32 1, i32 %80, !dbg !2393
  br label %84, !dbg !2394

83:                                               ; preds = %77
  br i1 %73, label %110, label %84, !dbg !2395

84:                                               ; preds = %83, %79, %63
  %85 = phi i32 [ 0, %63 ], [ %82, %79 ], [ 0, %83 ], !dbg !2382
    #dbg_value(i32 %85, !182, !DIExpression(), !2283)
  br i1 %49, label %86, label %135, !dbg !2397

86:                                               ; preds = %84
  %87 = load i32, ptr %5, align 4, !dbg !2400
  %88 = icmp ult i32 %87, 16, !dbg !2401
  br i1 %88, label %89, label %135, !dbg !2401

89:                                               ; preds = %86
  %90 = zext nneg i32 %87 to i64, !dbg !2402
  %91 = getelementptr inbounds nuw i32, ptr @member_environment.seen, i64 %90, !dbg !2402
  %92 = load i32, ptr %91, align 4, !dbg !2402
  %93 = icmp eq i32 %92, 0, !dbg !2403
  br i1 %93, label %98, label %94, !dbg !2404

94:                                               ; preds = %89
  %95 = getelementptr inbounds nuw i32, ptr @member_environment.last, i64 %90, !dbg !2405
  %96 = load i32, ptr %95, align 4, !dbg !2405
  %97 = icmp eq i32 %96, %65, !dbg !2406
  br i1 %97, label %135, label %98, !dbg !2407

98:                                               ; preds = %94, %89
  store i32 1, ptr %91, align 4, !dbg !2408
  %99 = getelementptr inbounds nuw i32, ptr @member_environment.last, i64 %90, !dbg !2410
  store i32 %65, ptr %99, align 4, !dbg !2411
  %100 = icmp eq ptr addrspace(271) %48, null, !dbg !2412
  br i1 %100, label %106, label %101, !dbg !2413

101:                                              ; preds = %98
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !2414
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !2414
  %104 = fmul float %103, 1.000000e+02, !dbg !2415
  %105 = fptosi float %104 to i32, !dbg !2416
  br label %106, !dbg !2417

106:                                              ; preds = %101, %98
  %107 = phi i32 [ %105, %101 ], [ 0, %98 ], !dbg !2417
  %108 = fmul float %64, 1.000000e+02, !dbg !2418
  %109 = fptosi float %108 to i32, !dbg !2419
  tail call void @Port_GroundTrace(ptr noundef nonnull @.str, i32 noundef %87, i32 noundef %107, i32 noundef %109, i32 noundef %65) #12, !dbg !2420
  br label %135, !dbg !2421

110:                                              ; preds = %83
  %111 = udiv i32 %75, 1000, !dbg !2422
    #dbg_value(i32 %111, !2381, !DIExpression(), !2382)
  %112 = icmp samesign ult i32 %75, 1000, !dbg !2423
    #dbg_value(i32 poison, !2381, !DIExpression(), !2382)
  %113 = tail call i32 @llvm.umin.i32(i32 %111, i32 250), !dbg !2425
  %114 = select i1 %112, i32 1, i32 %113, !dbg !2427
    #dbg_value(i32 %114, !2381, !DIExpression(), !2382)
  %115 = sub nsw i32 0, %114, !dbg !2428
  %116 = select i1 %72, i32 %114, i32 %115, !dbg !2428
    #dbg_value(i32 %116, !182, !DIExpression(), !2283)
  %117 = icmp slt i32 %116, 0, !dbg !2429
  br i1 %117, label %118, label %135, !dbg !2430

118:                                              ; preds = %110
    #dbg_value(!DIArgList(i32 0, i32 %116), !194, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !2431)
  %119 = load i32, ptr addrspace(271) %42, align 4, !dbg !2432
  %120 = sub nsw i32 %75, %119, !dbg !2433
    #dbg_value(i32 %120, !197, !DIExpression(), !2431)
    #dbg_value(i32 poison, !194, !DIExpression(), !2431)
  %121 = icmp sgt i32 %120, 0, !dbg !2434
  br i1 %121, label %122, label %140, !dbg !2436

122:                                              ; preds = %118
  %123 = sub nsw i32 0, %116, !dbg !2437
    #dbg_value(i32 %123, !194, !DIExpression(), !2431)
  %124 = tail call i32 @llvm.umin.i32(i32 %120, i32 %123), !dbg !2438
    #dbg_value(i32 %124, !194, !DIExpression(), !2431)
    #dbg_value(ptr %5, !1583, !DIExpression(), !2440)
    #dbg_value(i32 %124, !1584, !DIExpression(), !2440)
    #dbg_value(ptr %5, !741, !DIExpression(), !2442)
    #dbg_value(ptr %5, !661, !DIExpression(), !2444)
    #dbg_value(ptr %5, !410, !DIExpression(), !2446)
    #dbg_value(i32 poison, !416, !DIExpression(), !2446)
    #dbg_value(ptr addrspace(271) poison, !1585, !DIExpression(), !2440)
  %125 = load i32, ptr %37, align 4, !dbg !2448
    #dbg_value(i32 %125, !416, !DIExpression(), !2446)
  %126 = sext i32 %125 to i64, !dbg !2449
  %127 = getelementptr %struct.BtlMember, ptr %5, i64 %126, !dbg !2450
  %128 = getelementptr i8, ptr %127, i64 2532, !dbg !2451
  %129 = addrspacecast ptr %128 to ptr addrspace(271), !dbg !2452
    #dbg_value(ptr addrspace(271) %129, !1585, !DIExpression(), !2440)
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !2453
  %131 = add nsw i32 %130, %124, !dbg !2454
  store i32 %131, ptr addrspace(271) %129, align 4, !dbg !2455
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 4, !dbg !2456
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !2456
  %134 = tail call i32 @llvm.smin.i32(i32 %131, i32 %133), !dbg !2457
  store i32 %134, ptr addrspace(271) %129, align 4, !dbg !2458
  br label %140, !dbg !2459

135:                                              ; preds = %110, %106, %94, %86, %84
  %136 = phi i32 [ %116, %110 ], [ %85, %106 ], [ %85, %94 ], [ %85, %86 ], [ %85, %84 ]
  %137 = icmp eq i32 %136, 0, !dbg !2460
  br i1 %137, label %140, label %138, !dbg !2462

138:                                              ; preds = %135
    #dbg_value(ptr %5, !1078, !DIExpression(), !2463)
    #dbg_value(i32 %136, !1079, !DIExpression(), !2463)
    #dbg_value(i32 955, !1080, !DIExpression(), !2463)
  %139 = tail call fastcc i32 @damage_from(ptr noundef nonnull %5, i32 noundef %136, i32 noundef 955, i32 noundef -1, i32 noundef -1, i32 noundef 0) #13, !dbg !2465
  br label %140, !dbg !2466

140:                                              ; preds = %9, %12, %15, %18, %21, %24, %27, %31, %36, %118, %122, %135, %138
  %141 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %5) #12, !dbg !2467
  %142 = tail call ptr @BtlChar_Get(i32 noundef %141) #12, !dbg !2468
  %143 = addrspacecast ptr %142 to ptr addrspace(271), !dbg !2469
    #dbg_value(ptr addrspace(271) %143, !2258, !DIExpression(), !2278)
  %144 = tail call i32 @BtlAnim_TestAttr(ptr noundef %5, i64 noundef 8589934592) #12, !dbg !2470
  %145 = icmp eq i32 %144, 0, !dbg !2472
  br i1 %145, label %172, label %146, !dbg !2473

146:                                              ; preds = %140
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3488, !dbg !2474
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !2474
  %149 = icmp sgt i32 %148, 1, !dbg !2477
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3492, !dbg !2478
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !2478
  br i1 %149, label %152, label %160, !dbg !2479

152:                                              ; preds = %146
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3484, !dbg !2480
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !2480
  %155 = tail call fastcc i32 @Port_StoryQueuedHit(ptr noundef %5, ptr noundef %142, i32 noundef %154, i32 noundef %151) #13, !dbg !2482
  %156 = load i32, ptr addrspace(271) %153, align 4, !dbg !2483
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3480, !dbg !2484
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !2485
  %159 = sub nsw i32 %158, %156, !dbg !2486
  store i32 %159, ptr addrspace(271) %157, align 4, !dbg !2487
  br label %164, !dbg !2488

160:                                              ; preds = %146
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3480, !dbg !2489
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !2489
  %163 = tail call fastcc i32 @Port_StoryQueuedHit(ptr noundef %5, ptr noundef %142, i32 noundef %162, i32 noundef %151) #13, !dbg !2491
  store i32 0, ptr addrspace(271) %161, align 4, !dbg !2492
  br label %164

164:                                              ; preds = %160, %152
  %165 = phi float [ 0x3FD3333320000000, %160 ], [ 0x3FB9999980000000, %152 ]
  tail call void @BtlChar_Vibrate(ptr noundef %5, float noundef 1.000000e+00, float noundef %165) #12, !dbg !2478
  tail call void @BtlChar_Vibrate(ptr noundef %142, float noundef 1.000000e+00, float noundef %165) #12, !dbg !2478
  %166 = load i32, ptr addrspace(271) %147, align 4, !dbg !2493
  %167 = add nsw i32 %166, -1, !dbg !2494
  store i32 %167, ptr addrspace(271) %147, align 4, !dbg !2495
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4068, !dbg !2496
  store i32 30, ptr addrspace(271) %168, align 4, !dbg !2497
  %169 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 315) #12, !dbg !2498
  %170 = icmp eq i32 %169, 0, !dbg !2500
  br i1 %170, label %172, label %171, !dbg !2501

171:                                              ; preds = %164
  store i32 0, ptr addrspace(271) %168, align 4, !dbg !2502
  br label %172, !dbg !2504

172:                                              ; preds = %164, %171, %140
    #dbg_value(i32 0, !2259, !DIExpression(), !2278)
    #dbg_value(i32 0, !2260, !DIExpression(), !2278)
  %173 = tail call i32 @BtlAnim_GetId(ptr noundef %5) #12, !dbg !2505
  %174 = tail call i32 @BtlAnim_GetFlags(i32 noundef %173) #12, !dbg !2507
  %175 = and i32 %174, 8, !dbg !2508
  %176 = icmp eq i32 %175, 0, !dbg !2509
  br i1 %176, label %185, label %177, !dbg !2510

177:                                              ; preds = %172
  %178 = tail call i32 @BtlAnim_GetId(ptr noundef %5) #12, !dbg !2511
  %179 = tail call i32 @BtlAnim_GetFlags(i32 noundef %178) #12, !dbg !2512
  %180 = and i32 %179, 16, !dbg !2513
  %181 = icmp eq i32 %180, 0, !dbg !2514
  br i1 %181, label %182, label %185, !dbg !2515

182:                                              ; preds = %177
    #dbg_value(i32 1, !2259, !DIExpression(), !2278)
  %183 = tail call float @BtlAnim_GetFrame(ptr noundef %5) #12, !dbg !2516
  %184 = fptosi float %183 to i32, !dbg !2518
    #dbg_value(i32 %184, !2260, !DIExpression(), !2278)
  br label %185, !dbg !2519

185:                                              ; preds = %182, %177, %172
  %186 = phi i32 [ 0, %177 ], [ %184, %182 ], [ 0, %172 ], !dbg !2278
  %187 = phi i1 [ true, %177 ], [ false, %182 ], [ true, %172 ], !dbg !2278
    #dbg_value(i32 poison, !2259, !DIExpression(), !2278)
    #dbg_value(i32 %186, !2260, !DIExpression(), !2278)
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !2520
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !2520
  %190 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %189) #12, !dbg !2522
  %191 = icmp eq i32 %190, 0, !dbg !2523
  br i1 %191, label %200, label %192, !dbg !2524

192:                                              ; preds = %185
  %193 = load i32, ptr addrspace(271) %188, align 4, !dbg !2525
  %194 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %193) #12, !dbg !2526
  %195 = icmp eq i32 %194, 0, !dbg !2527
  br i1 %195, label %200, label %196, !dbg !2528

196:                                              ; preds = %192
    #dbg_value(i32 1, !2259, !DIExpression(), !2278)
  %197 = load i32, ptr addrspace(271) %188, align 4, !dbg !2529
  %198 = tail call float @BtlCharApi_GetChargedUnkC78(i32 noundef %197) #12, !dbg !2531
  %199 = fptosi float %198 to i32, !dbg !2532
    #dbg_value(i32 %199, !2260, !DIExpression(), !2278)
  br label %201, !dbg !2533

200:                                              ; preds = %192, %185
    #dbg_value(i32 poison, !2259, !DIExpression(), !2278)
    #dbg_value(i32 %186, !2260, !DIExpression(), !2278)
  br i1 %187, label %289, label %201, !dbg !2534

201:                                              ; preds = %196, %200
  %202 = phi i32 [ %199, %196 ], [ %186, %200 ]
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3520, !dbg !2535
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !2535
  %205 = icmp slt i32 %204, %202, !dbg !2536
  br i1 %205, label %206, label %289, !dbg !2537

206:                                              ; preds = %201
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3500, !dbg !2538
  %208 = load i32, ptr addrspace(271) %207, align 4, !dbg !2538
  %209 = icmp sgt i32 %208, 0, !dbg !2539
  br i1 %209, label %210, label %243, !dbg !2540

210:                                              ; preds = %206
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3504, !dbg !2541
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !2541
  %213 = icmp slt i32 %212, %208, !dbg !2543
  %214 = sub nsw i32 %208, %212, !dbg !2544
  %215 = select i1 %213, i32 %214, i32 0, !dbg !2544
  %216 = tail call i32 @llvm.smin.i32(i32 %212, i32 %208), !dbg !2544
  store i32 %215, ptr addrspace(271) %207, align 4, !dbg !2545
    #dbg_value(i32 %216, !2261, !DIExpression(), !2546)
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3492, !dbg !2547
  %218 = load i32, ptr addrspace(271) %217, align 4, !dbg !2548
    #dbg_value(i32 %218, !2266, !DIExpression(), !2546)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 3396, !dbg !2549
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !2549
  %221 = icmp slt i32 %220, 1, !dbg !2551
  %222 = select i1 %221, i32 3, i32 11, !dbg !2552
  %223 = or i32 %222, %218, !dbg !2552
    #dbg_value(i32 %223, !2266, !DIExpression(), !2546)
  %224 = tail call fastcc i32 @Port_StoryQueuedHit(ptr noundef %5, ptr noundef %142, i32 noundef %216, i32 noundef %223) #13, !dbg !2553
    #dbg_value(i32 %224, !2267, !DIExpression(), !2546)
  %225 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 316) #12, !dbg !2554
  %226 = icmp eq i32 %225, 0, !dbg !2556
    #dbg_value(ptr %5, !1583, !DIExpression(), !2557)
    #dbg_value(i32 %224, !1584, !DIExpression(), !2557)
    #dbg_value(ptr %5, !741, !DIExpression(), !2560)
    #dbg_value(ptr %5, !661, !DIExpression(), !2562)
    #dbg_value(ptr %5, !410, !DIExpression(), !2564)
    #dbg_value(i32 poison, !416, !DIExpression(), !2564)
    #dbg_value(ptr addrspace(271) poison, !1585, !DIExpression(), !2557)
  %227 = icmp sgt i32 %224, 0
  %228 = select i1 %226, i1 %227, i1 false, !dbg !2566
  br i1 %228, label %229, label %241, !dbg !2566

229:                                              ; preds = %210
  %230 = getelementptr inbounds nuw i8, ptr %5, i64 2452, !dbg !2567
  %231 = load i32, ptr %230, align 4, !dbg !2567
    #dbg_value(i32 %231, !416, !DIExpression(), !2564)
  %232 = sext i32 %231 to i64, !dbg !2568
  %233 = getelementptr %struct.BtlMember, ptr %5, i64 %232, !dbg !2569
  %234 = getelementptr i8, ptr %233, i64 2532, !dbg !2570
  %235 = addrspacecast ptr %234 to ptr addrspace(271), !dbg !2571
    #dbg_value(ptr addrspace(271) %235, !1585, !DIExpression(), !2557)
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !2572
  %237 = add nsw i32 %236, %224, !dbg !2573
  store i32 %237, ptr addrspace(271) %235, align 4, !dbg !2574
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 4, !dbg !2575
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !2575
  %240 = tail call i32 @llvm.smin.i32(i32 %237, i32 %239), !dbg !2576
  store i32 %240, ptr addrspace(271) %235, align 4, !dbg !2577
  br label %241, !dbg !2576

241:                                              ; preds = %229, %210
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4068, !dbg !2578
  store i32 30, ptr addrspace(271) %242, align 4, !dbg !2579
  br label %243, !dbg !2580

243:                                              ; preds = %241, %206
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3512, !dbg !2581
  %245 = load i32, ptr addrspace(271) %244, align 4, !dbg !2581
  %246 = icmp sgt i32 %245, 0, !dbg !2582
  br i1 %246, label %247, label %289, !dbg !2583

247:                                              ; preds = %243
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3516, !dbg !2584
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !2584
  %250 = icmp slt i32 %249, %245, !dbg !2586
  %251 = sub nsw i32 %245, %249, !dbg !2587
  %252 = select i1 %250, i32 %251, i32 0, !dbg !2587
  store i32 %252, ptr addrspace(271) %244, align 4, !dbg !2588
    #dbg_value(i32 poison, !2268, !DIExpression(), !2589)
    #dbg_value(ptr %142, !1718, !DIExpression(), !2590)
    #dbg_value(i32 poison, !1719, !DIExpression(), !2590)
    #dbg_value(ptr %142, !741, !DIExpression(), !2592)
    #dbg_value(ptr %142, !661, !DIExpression(), !2594)
    #dbg_value(ptr %142, !410, !DIExpression(), !2596)
    #dbg_value(i32 poison, !416, !DIExpression(), !2596)
    #dbg_value(ptr addrspace(271) poison, !1720, !DIExpression(), !2590)
  %253 = icmp slt i32 %249, 1, !dbg !2598
  br i1 %253, label %272, label %254, !dbg !2599

254:                                              ; preds = %247
  %255 = tail call i32 @llvm.umin.i32(i32 %249, i32 %245), !dbg !2587
    #dbg_value(i32 %255, !2268, !DIExpression(), !2589)
    #dbg_value(i32 %255, !1719, !DIExpression(), !2590)
  %256 = getelementptr inbounds nuw i8, ptr %142, i64 2452, !dbg !2600
  %257 = load i32, ptr %256, align 4, !dbg !2600
    #dbg_value(i32 %257, !416, !DIExpression(), !2596)
  %258 = sext i32 %257 to i64, !dbg !2601
  %259 = getelementptr %struct.BtlMember, ptr %142, i64 %258, !dbg !2602
  %260 = getelementptr i8, ptr %259, i64 2532, !dbg !2603
  %261 = addrspacecast ptr %260 to ptr addrspace(271), !dbg !2604
    #dbg_value(ptr addrspace(271) %261, !1720, !DIExpression(), !2590)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 12, !dbg !2605
  %263 = load i32, ptr addrspace(271) %262, align 4, !dbg !2606
    #dbg_value(i32 %263, !1721, !DIExpression(), !2590)
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 28, !dbg !2607
  store i32 0, ptr addrspace(271) %264, align 4, !dbg !2608
  %265 = sub nsw i32 %263, %255, !dbg !2609
  %266 = tail call i32 @llvm.smax.i32(i32 %265, i32 0), !dbg !2610
  store i32 %266, ptr addrspace(271) %262, align 4, !dbg !2590
  %267 = tail call i32 @llvm.smin.i32(i32 %263, i32 %255), !dbg !2611
    #dbg_value(i32 %267, !2271, !DIExpression(), !2589)
  %268 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 316) #12, !dbg !2612
  %269 = icmp ne i32 %268, 0, !dbg !2614
    #dbg_value(ptr %5, !1631, !DIExpression(), !2615)
    #dbg_value(i32 %267, !1632, !DIExpression(), !2615)
    #dbg_value(ptr %5, !741, !DIExpression(), !2618)
    #dbg_value(ptr %5, !661, !DIExpression(), !2620)
    #dbg_value(ptr %5, !410, !DIExpression(), !2622)
    #dbg_value(i32 poison, !416, !DIExpression(), !2622)
    #dbg_value(ptr addrspace(271) poison, !1633, !DIExpression(), !2615)
    #dbg_value(i32 0, !1634, !DIExpression(), !2615)
  %270 = icmp slt i32 %267, 1
  %271 = select i1 %269, i1 true, i1 %270, !dbg !2624
  br i1 %271, label %287, label %274, !dbg !2624

272:                                              ; preds = %247
    #dbg_value(i32 0, !2271, !DIExpression(), !2589)
  %273 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 316) #12, !dbg !2612
  br label %287, !dbg !2625

274:                                              ; preds = %254
  %275 = getelementptr inbounds nuw i8, ptr %5, i64 2452, !dbg !2626
  %276 = load i32, ptr %275, align 4, !dbg !2626
    #dbg_value(i32 %276, !416, !DIExpression(), !2622)
  %277 = sext i32 %276 to i64, !dbg !2627
  %278 = getelementptr %struct.BtlMember, ptr %5, i64 %277, !dbg !2628
  %279 = getelementptr i8, ptr %278, i64 2532, !dbg !2629
  %280 = addrspacecast ptr %279 to ptr addrspace(271), !dbg !2630
    #dbg_value(ptr addrspace(271) %280, !1633, !DIExpression(), !2615)
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 12, !dbg !2631
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !2632
  %283 = add nsw i32 %282, %267, !dbg !2633
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 16, !dbg !2634
  %285 = load i32, ptr addrspace(271) %284, align 4, !dbg !2634
  %286 = tail call i32 @llvm.smin.i32(i32 %283, i32 %285), !dbg !2635
  store i32 %286, ptr addrspace(271) %281, align 4, !dbg !2636
  br label %287, !dbg !2635

287:                                              ; preds = %274, %272, %254
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4068, !dbg !2637
  store i32 30, ptr addrspace(271) %288, align 4, !dbg !2638
  br label %289, !dbg !2639

289:                                              ; preds = %243, %287, %201, %200
  %290 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 140) #12, !dbg !2640
  %291 = icmp eq i32 %290, 0, !dbg !2642
  br i1 %291, label %312, label %292, !dbg !2643

292:                                              ; preds = %289
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3476, !dbg !2644
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3480, !dbg !2647
  %295 = load i32, ptr addrspace(271) %294, align 4, !dbg !2647
  %296 = icmp sgt i32 %295, 0, !dbg !2648
  br i1 %296, label %297, label %301, !dbg !2649

297:                                              ; preds = %292
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3492, !dbg !2650
  %299 = load i32, ptr addrspace(271) %298, align 4, !dbg !2650
  %300 = tail call fastcc i32 @Port_StoryQueuedHit(ptr noundef %5, ptr noundef %142, i32 noundef %295, i32 noundef %299) #13, !dbg !2652
  br label %301, !dbg !2653

301:                                              ; preds = %297, %292
  store i32 0, ptr addrspace(271) %293, align 4, !dbg !2654
  store i32 0, ptr addrspace(271) %294, align 4, !dbg !2655
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3488, !dbg !2656
  store i32 0, ptr addrspace(271) %302, align 4, !dbg !2657
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3484, !dbg !2658
  store i32 0, ptr addrspace(271) %303, align 4, !dbg !2659
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3492, !dbg !2660
  store i32 0, ptr addrspace(271) %304, align 4, !dbg !2661
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3496, !dbg !2662
  store i32 0, ptr addrspace(271) %305, align 4, !dbg !2663
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3500, !dbg !2664
  store i32 0, ptr addrspace(271) %306, align 4, !dbg !2665
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3504, !dbg !2666
  store i32 0, ptr addrspace(271) %307, align 4, !dbg !2667
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3508, !dbg !2668
  store i32 0, ptr addrspace(271) %308, align 4, !dbg !2669
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3512, !dbg !2670
  store i32 0, ptr addrspace(271) %309, align 4, !dbg !2671
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3516, !dbg !2672
  store i32 0, ptr addrspace(271) %310, align 4, !dbg !2673
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3520, !dbg !2674
  store i32 0, ptr addrspace(271) %311, align 4, !dbg !2675
  tail call void @Port_AssistQueueDone(i32 noundef %4) #12, !dbg !2676
  br label %312, !dbg !2678

312:                                              ; preds = %289, %301, %3
  %313 = add nuw nsw i32 %4, 1, !dbg !2679
    #dbg_value(i32 %313, !2254, !DIExpression(), !2272)
  %314 = tail call i32 @BtlChar_GetCount() #12, !dbg !2273
  %315 = icmp slt i32 %313, %314, !dbg !2680
  br i1 %315, label %3, label %316, !dbg !2681, !llvm.loop !2682

316:                                              ; preds = %312, %0
  ret void, !dbg !2685
}

; Function Attrs: noimplicitfloat
declare !dbg !2686 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2689 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2690 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2691 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @Port_StoryQueuedHit(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) unnamed_addr #0 !dbg !2696 {
  %5 = alloca i32, align 4, !DIAssignID !2712
    #dbg_assign(i1 poison, !2704, !DIExpression(), !2712, ptr %5, !DIExpression(), !2713)
    #dbg_value(ptr %0, !2700, !DIExpression(), !2713)
    #dbg_value(ptr %1, !2701, !DIExpression(), !2713)
    #dbg_value(i32 %2, !2702, !DIExpression(), !2713)
    #dbg_value(i32 %3, !2703, !DIExpression(), !2713)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14, !dbg !2714
  store i32 0, ptr %5, align 4, !dbg !2715, !DIAssignID !2716
    #dbg_assign(i32 0, !2704, !DIExpression(), !2716, ptr %5, !DIExpression(), !2713)
    #dbg_value(i32 -1, !2705, !DIExpression(), !2713)
  %6 = and i32 %3, 33554432, !dbg !2717
  %7 = icmp eq i32 %6, 0, !dbg !2718
  br i1 %7, label %21, label %8, !dbg !2719

8:                                                ; preds = %4
    #dbg_value(ptr %0, !661, !DIExpression(), !2720)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !2722
  %10 = load i32, ptr %9, align 4, !dbg !2722
    #dbg_value(ptr %0, !410, !DIExpression(), !2723)
    #dbg_value(i32 %10, !416, !DIExpression(), !2723)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !2725
  %12 = sext i32 %10 to i64, !dbg !2726
  %13 = getelementptr inbounds %struct.BtlMember, ptr %11, i64 %12, !dbg !2727
  %14 = load i32, ptr %13, align 4, !dbg !2728
  %15 = icmp eq i32 %14, 55, !dbg !2729
  br i1 %15, label %16, label %21, !dbg !2730

16:                                               ; preds = %8
  %17 = call i32 @Port_SatanBuuRushHit(ptr noundef nonnull %0, ptr noundef nonnull %5) #12, !dbg !2731
    #dbg_value(i32 %17, !2706, !DIExpression(), !2732)
  %18 = icmp sgt i32 %17, -1, !dbg !2733
  %19 = select i1 %18, i32 112, i32 -1, !dbg !2735
  %20 = select i1 %18, i32 %17, i32 %2, !dbg !2735
    #dbg_value(i32 %20, !2702, !DIExpression(), !2713)
    #dbg_value(i32 %19, !2705, !DIExpression(), !2713)
  br label %21, !dbg !2736

21:                                               ; preds = %16, %8, %4
  %22 = phi i32 [ %19, %16 ], [ -1, %8 ], [ -1, %4 ], !dbg !2713
  %23 = phi i32 [ %20, %16 ], [ %2, %8 ], [ %2, %4 ]
    #dbg_value(i32 %23, !2702, !DIExpression(), !2713)
    #dbg_value(i32 %22, !2705, !DIExpression(), !2713)
    #dbg_value(ptr %0, !2737, !DIExpression(), !2746)
    #dbg_value(i32 %23, !2740, !DIExpression(), !2746)
    #dbg_value(i32 %3, !2741, !DIExpression(), !2746)
    #dbg_value(i32 %23, !2742, !DIExpression(), !2748)
  %24 = call i32 @BtlOpp_GetPlayer(ptr noundef %0) #12, !dbg !2749
    #dbg_value(i32 %24, !2744, !DIExpression(), !2748)
  %25 = load i32, ptr %0, align 4, !dbg !2750
    #dbg_value(i32 %25, !2745, !DIExpression(), !2748)
  %26 = call i32 @Port_AssistBeamQueuedDamage(i32 noundef %25, i32 noundef %24, i32 noundef %23) #12, !dbg !2751
    #dbg_value(i32 %26, !2740, !DIExpression(), !2746)
  br i1 %7, label %30, label %27, !dbg !2752

27:                                               ; preds = %21
  %28 = load i32, ptr %0, align 4, !dbg !2753
  %29 = call i32 @Port_AssistDamage(i32 noundef %28, i32 noundef 4, i32 noundef %26) #12, !dbg !2754
  br label %30, !dbg !2755

30:                                               ; preds = %21, %27
  %31 = phi i32 [ %29, %27 ], [ %26, %21 ], !dbg !2756
    #dbg_value(i32 %31, !2709, !DIExpression(), !2713)
  %32 = load i32, ptr %0, align 4, !dbg !2757
  %33 = load i32, ptr %5, align 4, !dbg !2758
    #dbg_value(ptr %1, !2152, !DIExpression(), !2759)
    #dbg_value(i32 %31, !2157, !DIExpression(), !2759)
    #dbg_value(i32 %3, !2158, !DIExpression(), !2759)
    #dbg_value(i32 %32, !2159, !DIExpression(), !2759)
    #dbg_value(i32 %22, !2160, !DIExpression(), !2759)
    #dbg_value(i32 %33, !2161, !DIExpression(), !2759)
  %34 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2761
    #dbg_value(ptr addrspace(271) %34, !2162, !DIExpression(), !2759)
  %35 = icmp sgt i32 %31, 0, !dbg !2762
  br i1 %35, label %36, label %57, !dbg !2763

36:                                               ; preds = %30
  %37 = load i32, ptr addrspace(271) %34, align 4, !dbg !2764
  %38 = call i64 @Port_CombatPowerGapForProfile(i32 noundef %32, i32 noundef %37, i32 noundef range(i32 -1, 113) %22, i32 noundef %33) #12, !dbg !2765
    #dbg_value(i64 %38, !2164, !DIExpression(), !2759)
  %39 = icmp eq i64 %38, 0, !dbg !2766
  br i1 %39, label %57, label %40, !dbg !2767

40:                                               ; preds = %36
    #dbg_value(ptr %1, !741, !DIExpression(), !2768)
    #dbg_value(ptr %1, !661, !DIExpression(), !2770)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 2452, !dbg !2772
  %42 = load i32, ptr %41, align 4, !dbg !2772
    #dbg_value(ptr %1, !410, !DIExpression(), !2773)
    #dbg_value(i32 %42, !416, !DIExpression(), !2773)
  %43 = sext i32 %42 to i64, !dbg !2775
  %44 = getelementptr %struct.BtlMember, ptr %1, i64 %43, !dbg !2776
  %45 = getelementptr i8, ptr %44, i64 2532, !dbg !2777
  %46 = load i32, ptr %45, align 4, !dbg !2778
  %47 = icmp slt i32 %46, 2, !dbg !2779
  br i1 %47, label %75, label %48, !dbg !2780

48:                                               ; preds = %40
  %49 = zext nneg i32 %31 to i64, !dbg !2781
  %50 = icmp sgt i64 %38, %49, !dbg !2782
  br i1 %50, label %54, label %51, !dbg !2783

51:                                               ; preds = %48
  %52 = trunc i64 %38 to i32, !dbg !2784
  %53 = sdiv i32 %31, %52, !dbg !2785
  br label %54, !dbg !2786

54:                                               ; preds = %51, %48
  %55 = phi i32 [ %53, %51 ], [ 1, %48 ], !dbg !2787
    #dbg_value(i32 %55, !2157, !DIExpression(), !2759)
  %56 = or i32 %3, 1024, !dbg !2788
    #dbg_value(i32 %56, !2158, !DIExpression(), !2759)
  br label %57, !dbg !2789

57:                                               ; preds = %54, %36, %30
  %58 = phi i32 [ %56, %54 ], [ %3, %36 ], [ %3, %30 ]
  %59 = phi i32 [ %55, %54 ], [ %31, %36 ], [ %31, %30 ]
    #dbg_value(i32 %59, !2157, !DIExpression(), !2759)
    #dbg_value(i32 %58, !2158, !DIExpression(), !2759)
    #dbg_value(ptr %1, !741, !DIExpression(), !2790)
    #dbg_value(ptr %1, !661, !DIExpression(), !2792)
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 2452, !dbg !2794
  %61 = load i32, ptr %60, align 4, !dbg !2794
    #dbg_value(ptr %1, !410, !DIExpression(), !2795)
    #dbg_value(i32 %61, !416, !DIExpression(), !2795)
  %62 = sext i32 %61 to i64, !dbg !2797
  %63 = getelementptr %struct.BtlMember, ptr %1, i64 %62, !dbg !2798
  %64 = getelementptr i8, ptr %63, i64 2532, !dbg !2799
  %65 = load i32, ptr %64, align 4, !dbg !2800
    #dbg_value(i32 %65, !2165, !DIExpression(), !2801)
  %66 = call fastcc i32 @damage_from(ptr noundef %1, i32 noundef %59, i32 noundef %58, i32 noundef %32, i32 noundef range(i32 -1, 113) %22, i32 noundef %33) #13, !dbg !2802
    #dbg_value(i32 %66, !2167, !DIExpression(), !2801)
    #dbg_value(ptr %1, !741, !DIExpression(), !2803)
    #dbg_value(ptr %1, !661, !DIExpression(), !2805)
  %67 = load i32, ptr %60, align 4, !dbg !2807
    #dbg_value(ptr %1, !410, !DIExpression(), !2808)
    #dbg_value(i32 %67, !416, !DIExpression(), !2808)
  %68 = sext i32 %67 to i64, !dbg !2810
  %69 = getelementptr %struct.BtlMember, ptr %1, i64 %68, !dbg !2811
  %70 = getelementptr i8, ptr %69, i64 2532, !dbg !2812
  %71 = load i32, ptr %70, align 4, !dbg !2813
  %72 = icmp slt i32 %71, %65, !dbg !2814
  br i1 %72, label %73, label %75, !dbg !2815

73:                                               ; preds = %57
  %74 = load i32, ptr addrspace(271) %34, align 4, !dbg !2816
  call void @BulmaCombatContact(i32 noundef %32, i32 noundef %74) #12, !dbg !2817
  br label %75, !dbg !2817

75:                                               ; preds = %40, %57, %73
  %76 = phi i32 [ 0, %40 ], [ %66, %73 ], [ %66, %57 ], !dbg !2759
    #dbg_value(i32 %76, !2710, !DIExpression(), !2713)
  br i1 %7, label %77, label %83, !dbg !2818

77:                                               ; preds = %75
  %78 = and i32 %3, 16777216, !dbg !2819
  %79 = icmp eq i32 %78, 0, !dbg !2820
  br i1 %79, label %80, label %83, !dbg !2821

80:                                               ; preds = %77
  %81 = and i32 %3, 8388608, !dbg !2822
  %82 = icmp eq i32 %81, 0, !dbg !2823
  br i1 %82, label %95, label %83, !dbg !2824

83:                                               ; preds = %75, %80, %77
  %84 = phi i32 [ 3, %77 ], [ 2, %80 ], [ 4, %75 ]
    #dbg_value(i32 %84, !2711, !DIExpression(), !2713)
  %85 = icmp sgt i32 %76, 0, !dbg !2825
  br i1 %85, label %91, label %86, !dbg !2829

86:                                               ; preds = %83
  %87 = load i32, ptr %0, align 4, !dbg !2830
  %88 = load i32, ptr %1, align 4, !dbg !2831
  %89 = call i32 @Port_StoryGenkiCinematicHit(i32 noundef %87, i32 noundef %88, i32 noundef %84) #12, !dbg !2832
  %90 = icmp eq i32 %89, 0, !dbg !2833
  br i1 %90, label %95, label %91, !dbg !2834

91:                                               ; preds = %86, %83
  %92 = load i32, ptr %0, align 4, !dbg !2835
  %93 = load i32, ptr %1, align 4, !dbg !2837
  %94 = or disjoint i32 %84, 256, !dbg !2838
  call void @Port_StoryAttackContact(i32 noundef %92, i32 noundef %93, i32 noundef %94) #12, !dbg !2839
  br label %95, !dbg !2840

95:                                               ; preds = %80, %86, %91
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !2841
  ret i32 %76, !dbg !2842
}

; Function Attrs: noimplicitfloat
declare !dbg !2843 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2846 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2849 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2850 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2851 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2852 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2853 dso_local float @BtlCharApi_GetChargedUnkC78(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2856 dso_local void @Port_AssistQueueDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryResourceIO(i32 noundef %0, i32 noundef %1, ptr noundef captures(address_is_null) %2) local_unnamed_addr #0 !dbg !2857 {
    #dbg_value(i32 %0, !2862, !DIExpression(), !2868)
    #dbg_value(i32 %1, !2863, !DIExpression(), !2868)
    #dbg_value(ptr %2, !2864, !DIExpression(), !2868)
  %4 = icmp ult i32 %0, 16, !dbg !2869
  %5 = icmp ne ptr %2, null
  %6 = and i1 %4, %5, !dbg !2869
  br i1 %6, label %7, label %90, !dbg !2869

7:                                                ; preds = %3
  %8 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !2871
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2872
    #dbg_value(ptr addrspace(271) %9, !2865, !DIExpression(), !2868)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2873
  br i1 %10, label %90, label %11, !dbg !2874

11:                                               ; preds = %7
    #dbg_value(ptr %8, !661, !DIExpression(), !2875)
  %12 = getelementptr inbounds nuw i8, ptr %8, i64 2452, !dbg !2877
  %13 = load i32, ptr %12, align 4, !dbg !2877
    #dbg_value(ptr %8, !410, !DIExpression(), !2878)
    #dbg_value(i32 %13, !416, !DIExpression(), !2878)
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 2468, !dbg !2880
  %15 = sext i32 %13 to i64, !dbg !2881
  %16 = getelementptr inbounds %struct.BtlMember, ptr %14, i64 %15, !dbg !2882
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !2883
    #dbg_value(ptr addrspace(271) %17, !2866, !DIExpression(), !2868)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2884
  br i1 %18, label %90, label %19, !dbg !2885

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !2886
    #dbg_value(ptr addrspace(271) %20, !2867, !DIExpression(), !2868)
  %21 = icmp eq i32 %1, 0, !dbg !2887
  %22 = load i32, ptr addrspace(271) %17, align 4, !dbg !2868
  br i1 %21, label %23, label %47, !dbg !2889

23:                                               ; preds = %19
  store i32 %22, ptr %2, align 4, !dbg !2890
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !2892
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2893
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2894
  store i32 %25, ptr %26, align 4, !dbg !2895
  %27 = load i32, ptr addrspace(271) %20, align 4, !dbg !2896
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2897
  store i32 %27, ptr %28, align 4, !dbg !2898
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !2899
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2900
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2901
  store i32 %30, ptr %31, align 4, !dbg !2902
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 76, !dbg !2903
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2904
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2905
  store i32 %33, ptr %34, align 4, !dbg !2906
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !2907
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2908
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2909
  store i32 %36, ptr %37, align 4, !dbg !2910
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 84, !dbg !2911
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2912
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2913
  store i32 %39, ptr %40, align 4, !dbg !2914
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 88, !dbg !2915
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !2916
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !2917
  store i32 %42, ptr %43, align 4, !dbg !2918
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 92, !dbg !2919
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2920
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2921
  store i32 %45, ptr %46, align 4, !dbg !2922
  br label %90, !dbg !2923

47:                                               ; preds = %19
  %48 = load i32, ptr %2, align 4, !dbg !2924
  %49 = icmp eq i32 %22, %48, !dbg !2926
  br i1 %49, label %50, label %90, !dbg !2927

50:                                               ; preds = %47
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2928
  %52 = load i32, ptr %51, align 4, !dbg !2928
  %53 = icmp sgt i32 %52, 0, !dbg !2929
  br i1 %53, label %57, label %54, !dbg !2930

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !2931
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2931
  br label %57, !dbg !2928

57:                                               ; preds = %50, %54
  %58 = phi i32 [ %56, %54 ], [ %52, %50 ], !dbg !2932
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 68, !dbg !2933
  store i32 %58, ptr addrspace(271) %59, align 4, !dbg !2934
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2935
  %61 = load i32, ptr %60, align 4, !dbg !2935
  %62 = icmp slt i32 %61, 0, !dbg !2936
  %63 = tail call i32 @llvm.smin.i32(i32 %61, i32 %58), !dbg !2937
  %64 = select i1 %62, i32 0, i32 %63, !dbg !2937
  store i32 %64, ptr addrspace(271) %20, align 4, !dbg !2938
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2939
  %66 = load i32, ptr %65, align 4, !dbg !2939
  %67 = icmp slt i32 %66, 0, !dbg !2940
  br i1 %67, label %72, label %68, !dbg !2941

68:                                               ; preds = %57
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !2942
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2942
  %71 = tail call i32 @llvm.smin.i32(i32 %66, i32 %70), !dbg !2943
  br label %72, !dbg !2943

72:                                               ; preds = %68, %57
  %73 = phi i32 [ 0, %57 ], [ %71, %68 ], !dbg !2944
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 76, !dbg !2945
  store i32 %73, ptr addrspace(271) %74, align 4, !dbg !2946
  %75 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2947
  %76 = load i32, ptr %75, align 4, !dbg !2947
  %77 = icmp slt i32 %76, 0, !dbg !2948
  br i1 %77, label %82, label %78, !dbg !2949

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 88, !dbg !2950
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !2950
  %81 = tail call i32 @llvm.smin.i32(i32 %76, i32 %80), !dbg !2951
  br label %82, !dbg !2951

82:                                               ; preds = %78, %72
  %83 = phi i32 [ 0, %72 ], [ %81, %78 ], !dbg !2952
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 84, !dbg !2953
  store i32 %83, ptr addrspace(271) %84, align 4, !dbg !2954
  %85 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2955
  %86 = load i32, ptr %85, align 4, !dbg !2955
  %87 = tail call i32 @llvm.smax.i32(i32 %86, i32 0), !dbg !2956
  %88 = tail call i32 @llvm.umin.i32(i32 %87, i32 30000), !dbg !2956
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 92, !dbg !2957
  store i32 %88, ptr addrspace(271) %89, align 4, !dbg !2958
  br label %90, !dbg !2959

90:                                               ; preds = %47, %3, %7, %11, %82, %23
  %91 = phi i32 [ 1, %23 ], [ 0, %3 ], [ 1, %82 ], [ 0, %11 ], [ 0, %7 ], [ 0, %47 ], !dbg !2868
  ret i32 %91, !dbg !2960
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryTailOutfit(i32 noundef %0) local_unnamed_addr #0 !dbg !2961 {
    #dbg_value(i32 %0, !2963, !DIExpression(), !2964)
    #dbg_value(i32 %0, !2965, !DIExpression(), !2970)
  %2 = tail call i32 @Port_StoryActive() #12, !dbg !2972
  %3 = icmp eq i32 %2, 0, !dbg !2974
  %4 = icmp ugt i32 %0, 15, !dbg !2975
  %5 = or i1 %4, %3, !dbg !2975
  br i1 %5, label %29, label %6, !dbg !2975

6:                                                ; preds = %1
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !2976
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2977
    #dbg_value(ptr addrspace(271) %8, !2968, !DIExpression(), !2970)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2978
  br i1 %9, label %29, label %10, !dbg !2979

10:                                               ; preds = %6
    #dbg_value(ptr %7, !661, !DIExpression(), !2980)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 2452, !dbg !2982
  %12 = load i32, ptr %11, align 4, !dbg !2982
    #dbg_value(ptr %7, !410, !DIExpression(), !2983)
    #dbg_value(i32 %12, !416, !DIExpression(), !2983)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 2468, !dbg !2985
  %14 = sext i32 %12 to i64, !dbg !2986
  %15 = getelementptr inbounds %struct.BtlMember, ptr %13, i64 %14, !dbg !2987
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2988
    #dbg_value(ptr addrspace(271) %16, !2969, !DIExpression(), !2970)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2989
  br i1 %17, label %29, label %18, !dbg !2990

18:                                               ; preds = %10
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 96, !dbg !2991
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2991
  %21 = icmp ne i32 %20, 0, !dbg !2993
  %22 = load i32, ptr @sStoryNappaOutfit, align 4
  %23 = icmp sgt i32 %22, -1
  %24 = select i1 %21, i1 true, i1 %23, !dbg !2994
  br i1 %24, label %29, label %25, !dbg !2994

25:                                               ; preds = %18
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !2995
  %26 = load i32, ptr addrspace(271) %16, align 4, !dbg !2996
  store i32 %26, ptr @sStoryOutfitChara, align 4, !dbg !2997
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2998
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2999
  store i32 %28, ptr @sStoryOutfitCostume, align 4, !dbg !3000
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef %26, i32 noundef %28, i32 noundef 1, i32 noundef %26, i32 noundef %26, i32 noundef %26) #12, !dbg !3001
  br label %29, !dbg !3002

29:                                               ; preds = %1, %6, %10, %18, %25
  ret void, !dbg !3003
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryScriptDamage(i32 noundef %0) local_unnamed_addr #0 !dbg !2966 {
    #dbg_value(i32 %0, !2965, !DIExpression(), !3004)
  %2 = tail call i32 @Port_StoryActive() #12, !dbg !3005
  %3 = icmp eq i32 %2, 0, !dbg !3006
  %4 = icmp ugt i32 %0, 15, !dbg !3007
  %5 = or i1 %4, %3, !dbg !3007
  br i1 %5, label %32, label %6, !dbg !3007

6:                                                ; preds = %1
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3008
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3009
    #dbg_value(ptr addrspace(271) %8, !2968, !DIExpression(), !3004)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3010
  br i1 %9, label %32, label %10, !dbg !3011

10:                                               ; preds = %6
    #dbg_value(ptr %7, !661, !DIExpression(), !3012)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 2452, !dbg !3014
  %12 = load i32, ptr %11, align 4, !dbg !3014
    #dbg_value(ptr %7, !410, !DIExpression(), !3015)
    #dbg_value(i32 %12, !416, !DIExpression(), !3015)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 2468, !dbg !3017
  %14 = sext i32 %12 to i64, !dbg !3018
  %15 = getelementptr inbounds %struct.BtlMember, ptr %13, i64 %14, !dbg !3019
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !3020
    #dbg_value(ptr addrspace(271) %16, !2969, !DIExpression(), !3004)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !3021
  br i1 %17, label %32, label %18, !dbg !3022

18:                                               ; preds = %10
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 96, !dbg !3023
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3023
  %21 = icmp eq i32 %20, 0, !dbg !3024
  br i1 %21, label %22, label %32, !dbg !3025

22:                                               ; preds = %18
  %23 = load i32, ptr @sStoryNappaOutfit, align 4, !dbg !3026
  %24 = icmp sgt i32 %23, -1, !dbg !3028
  br i1 %24, label %25, label %28, !dbg !3029

25:                                               ; preds = %22
  %26 = icmp eq i32 %23, %0, !dbg !3030
  %27 = zext i1 %26 to i32, !dbg !3031
  br label %32, !dbg !3032

28:                                               ; preds = %22
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3033
  %29 = load i32, ptr addrspace(271) %16, align 4, !dbg !3034
  store i32 %29, ptr @sStoryOutfitChara, align 4, !dbg !3035
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !3036
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !3037
  store i32 %31, ptr @sStoryOutfitCostume, align 4, !dbg !3038
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef %29, i32 noundef %31, i32 noundef 1, i32 noundef %29, i32 noundef %29, i32 noundef %29) #12, !dbg !3039
  br label %32, !dbg !3040

32:                                               ; preds = %18, %1, %6, %10, %28, %25
  %33 = phi i32 [ 1, %28 ], [ 0, %1 ], [ %27, %25 ], [ 0, %10 ], [ 0, %6 ], [ 1, %18 ], !dbg !3004
  ret i32 %33, !dbg !3041
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryWardrobeBusy(i32 noundef %0) local_unnamed_addr #8 !dbg !3042 {
    #dbg_value(i32 %0, !3044, !DIExpression(), !3045)
  %2 = icmp sgt i32 %0, -1, !dbg !3046
  %3 = load i32, ptr @sStoryNappaOutfit, align 4, !dbg !3047
  %4 = icmp eq i32 %3, %0, !dbg !3047
  %5 = select i1 %2, i1 %4, i1 false, !dbg !3047
  %6 = zext i1 %5 to i32, !dbg !3048
  ret i32 %6, !dbg !3049
}

; Function Attrs: noimplicitfloat
declare !dbg !3050 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3051 dso_local void @BtlChange_RequestChara(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_StoryNappaOutfitReset() local_unnamed_addr #9 !dbg !3054 {
  store i32 -1, ptr @sStoryOutfitCostume, align 4, !dbg !3055
  store i32 -1, ptr @sStoryOutfitChara, align 4, !dbg !3056
  store i32 -1, ptr @sStoryNappaOutfit, align 4, !dbg !3057
  ret void, !dbg !3058
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryNappaOutfit(i32 noundef %0) local_unnamed_addr #0 !dbg !3059 {
    #dbg_value(i32 %0, !3061, !DIExpression(), !3064)
  %2 = tail call i32 @Port_StoryActive() #12, !dbg !3065
  %3 = icmp eq i32 %2, 0, !dbg !3067
  %4 = icmp ugt i32 %0, 15, !dbg !3068
  %5 = or i1 %4, %3, !dbg !3068
  %6 = load i32, ptr @sStoryNappaOutfit, align 4
  %7 = icmp sgt i32 %6, -1
  %8 = select i1 %5, i1 true, i1 %7, !dbg !3068
  br i1 %8, label %37, label %9, !dbg !3068

9:                                                ; preds = %1
  %10 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3069
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3070
    #dbg_value(ptr addrspace(271) %11, !3062, !DIExpression(), !3064)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3071
  br i1 %12, label %37, label %13, !dbg !3072

13:                                               ; preds = %9
    #dbg_value(ptr %10, !661, !DIExpression(), !3073)
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 2452, !dbg !3075
  %15 = load i32, ptr %14, align 4, !dbg !3075
    #dbg_value(ptr %10, !410, !DIExpression(), !3076)
    #dbg_value(i32 %15, !416, !DIExpression(), !3076)
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 2468, !dbg !3078
  %17 = sext i32 %15 to i64, !dbg !3079
  %18 = getelementptr inbounds %struct.BtlMember, ptr %16, i64 %17, !dbg !3080
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !3081
    #dbg_value(ptr addrspace(271) %19, !3063, !DIExpression(), !3064)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3082
  br i1 %20, label %37, label %21, !dbg !3083

21:                                               ; preds = %13
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !3084
  %23 = icmp eq i32 %22, 80, !dbg !3085
  br i1 %23, label %24, label %37, !dbg !3086

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !3087
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3088
  %27 = icmp slt i32 %26, 1, !dbg !3089
  br i1 %27, label %37, label %28, !dbg !3090

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !3091
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3091
  %31 = icmp eq i32 %30, 1, !dbg !3093
  br i1 %31, label %32, label %36, !dbg !3094

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !3095
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3095
  %35 = icmp eq i32 %34, 1, !dbg !3096
  br i1 %35, label %37, label %36, !dbg !3097

36:                                               ; preds = %32, %28
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3098
  store i32 80, ptr @sStoryOutfitChara, align 4, !dbg !3099
  store i32 1, ptr @sStoryOutfitCostume, align 4, !dbg !3100
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef 80, i32 noundef 1, i32 noundef 1, i32 noundef 80, i32 noundef 80, i32 noundef 80) #12, !dbg !3101
  br label %37, !dbg !3102

37:                                               ; preds = %32, %1, %9, %13, %21, %24, %36
  ret void, !dbg !3103
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryTienArmOutfit(i32 noundef %0) local_unnamed_addr #0 !dbg !3104 {
    #dbg_value(i32 %0, !3106, !DIExpression(), !3109)
  %2 = tail call i32 @Port_StoryChapter() #12, !dbg !3110
  %3 = icmp ne i32 %2, 6, !dbg !3112
  %4 = icmp ugt i32 %0, 15, !dbg !3113
  %5 = or i1 %4, %3, !dbg !3113
  %6 = load i32, ptr @sStoryNappaOutfit, align 4
  %7 = icmp sgt i32 %6, -1
  %8 = select i1 %5, i1 true, i1 %7, !dbg !3113
  br i1 %8, label %31, label %9, !dbg !3113

9:                                                ; preds = %1
  %10 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3114
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3115
    #dbg_value(ptr addrspace(271) %11, !3107, !DIExpression(), !3109)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3116
  br i1 %12, label %31, label %13, !dbg !3117

13:                                               ; preds = %9
    #dbg_value(ptr %10, !661, !DIExpression(), !3118)
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 2452, !dbg !3120
  %15 = load i32, ptr %14, align 4, !dbg !3120
    #dbg_value(ptr %10, !410, !DIExpression(), !3121)
    #dbg_value(i32 %15, !416, !DIExpression(), !3121)
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 2468, !dbg !3123
  %17 = sext i32 %15 to i64, !dbg !3124
  %18 = getelementptr inbounds %struct.BtlMember, ptr %16, i64 %17, !dbg !3125
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !3126
    #dbg_value(ptr addrspace(271) %19, !3108, !DIExpression(), !3109)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3127
  br i1 %20, label %31, label %21, !dbg !3128

21:                                               ; preds = %13
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !3129
  %23 = icmp eq i32 %22, 27, !dbg !3130
  br i1 %23, label %24, label %31, !dbg !3131

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !3132
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3132
  %27 = icmp eq i32 %26, 0, !dbg !3133
  br i1 %27, label %28, label %31, !dbg !3134

28:                                               ; preds = %24
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3135
  store i32 27, ptr @sStoryOutfitChara, align 4, !dbg !3136
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !3137
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3138
  store i32 %30, ptr @sStoryOutfitCostume, align 4, !dbg !3139
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef 27, i32 noundef %30, i32 noundef 1, i32 noundef 27, i32 noundef 27, i32 noundef 27) #12, !dbg !3140
  br label %31, !dbg !3141

31:                                               ; preds = %1, %9, %13, %21, %24, %28
  ret void, !dbg !3142
}

; Function Attrs: noimplicitfloat
declare !dbg !3143 dso_local i32 @Port_StoryChapter() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryRaditzOutfit(i32 noundef %0) local_unnamed_addr #0 !dbg !3144 {
    #dbg_value(i32 %0, !3146, !DIExpression(), !3149)
  %2 = tail call i32 @Port_StoryActive() #12, !dbg !3150
  %3 = icmp eq i32 %2, 0, !dbg !3152
  br i1 %3, label %38, label %4, !dbg !3153

4:                                                ; preds = %1
  %5 = tail call i32 @Port_StoryChapter() #12, !dbg !3154
  %6 = icmp ne i32 %5, 2, !dbg !3155
  %7 = icmp ugt i32 %0, 15, !dbg !3156
  %8 = or i1 %7, %6, !dbg !3156
  %9 = load i32, ptr @sStoryNappaOutfit, align 4
  %10 = icmp sgt i32 %9, -1
  %11 = select i1 %8, i1 true, i1 %10, !dbg !3156
  br i1 %11, label %38, label %12, !dbg !3156

12:                                               ; preds = %4
  %13 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3157
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3158
    #dbg_value(ptr addrspace(271) %14, !3147, !DIExpression(), !3149)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3159
  br i1 %15, label %38, label %16, !dbg !3160

16:                                               ; preds = %12
    #dbg_value(ptr %13, !661, !DIExpression(), !3161)
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 2452, !dbg !3163
  %18 = load i32, ptr %17, align 4, !dbg !3163
    #dbg_value(ptr %13, !410, !DIExpression(), !3164)
    #dbg_value(i32 %18, !416, !DIExpression(), !3164)
  %19 = getelementptr inbounds nuw i8, ptr %13, i64 2468, !dbg !3166
  %20 = sext i32 %18 to i64, !dbg !3167
  %21 = getelementptr inbounds %struct.BtlMember, ptr %19, i64 %20, !dbg !3168
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !3169
    #dbg_value(ptr addrspace(271) %22, !3148, !DIExpression(), !3149)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !3170
  br i1 %23, label %38, label %24, !dbg !3171

24:                                               ; preds = %16
  %25 = load i32, ptr addrspace(271) %22, align 4, !dbg !3172
  %26 = icmp eq i32 %25, 77, !dbg !3173
  br i1 %26, label %27, label %38, !dbg !3174

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 64, !dbg !3175
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !3176
  %30 = icmp slt i32 %29, 1, !dbg !3177
  br i1 %30, label %38, label %31, !dbg !3178

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !3179
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !3179
  %34 = icmp eq i32 %33, 0, !dbg !3180
  br i1 %34, label %35, label %38, !dbg !3181

35:                                               ; preds = %31
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3182
  store i32 77, ptr @sStoryOutfitChara, align 4, !dbg !3183
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !3184
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !3185
  store i32 %37, ptr @sStoryOutfitCostume, align 4, !dbg !3186
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef 77, i32 noundef %37, i32 noundef 1, i32 noundef 77, i32 noundef 77, i32 noundef 77) #12, !dbg !3187
  br label %38, !dbg !3188

38:                                               ; preds = %1, %4, %12, %16, %24, %27, %31, %35
  ret void, !dbg !3189
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryStompOutfit(i32 noundef %0) local_unnamed_addr #0 !dbg !3190 {
    #dbg_value(i32 %0, !3192, !DIExpression(), !3195)
  %2 = tail call i32 @Port_StoryActive() #12, !dbg !3196
  %3 = icmp eq i32 %2, 0, !dbg !3198
  br i1 %3, label %36, label %4, !dbg !3199

4:                                                ; preds = %1
  %5 = tail call i32 @Port_StoryChapter() #12, !dbg !3200
  %6 = icmp ne i32 %5, 2, !dbg !3201
  %7 = icmp ugt i32 %0, 15, !dbg !3202
  %8 = or i1 %7, %6, !dbg !3202
  %9 = load i32, ptr @sStoryNappaOutfit, align 4
  %10 = icmp sgt i32 %9, -1
  %11 = select i1 %8, i1 true, i1 %10, !dbg !3202
  br i1 %11, label %36, label %12, !dbg !3202

12:                                               ; preds = %4
  %13 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3203
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3204
    #dbg_value(ptr addrspace(271) %14, !3193, !DIExpression(), !3195)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3205
  br i1 %15, label %36, label %16, !dbg !3206

16:                                               ; preds = %12
    #dbg_value(ptr %13, !661, !DIExpression(), !3207)
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 2452, !dbg !3209
  %18 = load i32, ptr %17, align 4, !dbg !3209
    #dbg_value(ptr %13, !410, !DIExpression(), !3210)
    #dbg_value(i32 %18, !416, !DIExpression(), !3210)
  %19 = getelementptr inbounds nuw i8, ptr %13, i64 2468, !dbg !3212
  %20 = sext i32 %18 to i64, !dbg !3213
  %21 = getelementptr inbounds %struct.BtlMember, ptr %19, i64 %20, !dbg !3214
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !3215
    #dbg_value(ptr addrspace(271) %22, !3194, !DIExpression(), !3195)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !3216
  br i1 %23, label %36, label %24, !dbg !3217

24:                                               ; preds = %16
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 64, !dbg !3218
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3219
  %27 = icmp slt i32 %26, 1, !dbg !3220
  br i1 %27, label %36, label %28, !dbg !3221

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !3222
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3222
  %31 = icmp eq i32 %30, 0, !dbg !3223
  br i1 %31, label %32, label %36, !dbg !3224

32:                                               ; preds = %28
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3225
  %33 = load i32, ptr addrspace(271) %22, align 4, !dbg !3226
  store i32 %33, ptr @sStoryOutfitChara, align 4, !dbg !3227
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !3228
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !3229
  store i32 %35, ptr @sStoryOutfitCostume, align 4, !dbg !3230
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef %33, i32 noundef %35, i32 noundef 1, i32 noundef %33, i32 noundef %33, i32 noundef %33) #12, !dbg !3231
  br label %36, !dbg !3232

36:                                               ; preds = %1, %4, %12, %16, %24, %28, %32
  ret void, !dbg !3233
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryCh4Outfit(i32 noundef %0) local_unnamed_addr #0 !dbg !3234 {
    #dbg_value(i32 %0, !3236, !DIExpression(), !3239)
  %2 = tail call i32 @Port_StoryChapter() #12, !dbg !3240
  %3 = icmp ne i32 %2, 3, !dbg !3242
  %4 = icmp ugt i32 %0, 15, !dbg !3243
  %5 = or i1 %4, %3, !dbg !3243
  %6 = load i32, ptr @sStoryNappaOutfit, align 4
  %7 = icmp sgt i32 %6, -1
  %8 = select i1 %5, i1 true, i1 %7, !dbg !3243
  br i1 %8, label %31, label %9, !dbg !3243

9:                                                ; preds = %1
  %10 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3244
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3245
    #dbg_value(ptr addrspace(271) %11, !3237, !DIExpression(), !3239)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3246
  br i1 %12, label %31, label %13, !dbg !3247

13:                                               ; preds = %9
    #dbg_value(ptr %10, !661, !DIExpression(), !3248)
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 2452, !dbg !3250
  %15 = load i32, ptr %14, align 4, !dbg !3250
    #dbg_value(ptr %10, !410, !DIExpression(), !3251)
    #dbg_value(i32 %15, !416, !DIExpression(), !3251)
  %16 = getelementptr inbounds nuw i8, ptr %10, i64 2468, !dbg !3253
  %17 = sext i32 %15 to i64, !dbg !3254
  %18 = getelementptr inbounds %struct.BtlMember, ptr %16, i64 %17, !dbg !3255
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !3256
    #dbg_value(ptr addrspace(271) %19, !3238, !DIExpression(), !3239)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3257
  br i1 %20, label %31, label %21, !dbg !3258

21:                                               ; preds = %13
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !3259
  %23 = icmp eq i32 %22, 13, !dbg !3260
  br i1 %23, label %24, label %31, !dbg !3261

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !3262
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3262
  %27 = icmp eq i32 %26, 0, !dbg !3263
  br i1 %27, label %28, label %31, !dbg !3264

28:                                               ; preds = %24
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3265
  store i32 13, ptr @sStoryOutfitChara, align 4, !dbg !3266
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !3267
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3268
  store i32 %30, ptr @sStoryOutfitCostume, align 4, !dbg !3269
  tail call void @BtlChange_RequestChara(i32 noundef %0, i32 noundef 13, i32 noundef %30, i32 noundef 1, i32 noundef 13, i32 noundef 13, i32 noundef 13) #12, !dbg !3270
  br label %31, !dbg !3271

31:                                               ; preds = %1, %9, %13, %21, %24, %28
  ret void, !dbg !3272
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryCh4OutfitReady(i32 noundef %0) local_unnamed_addr #0 !dbg !3273 {
    #dbg_value(i32 %0, !3275, !DIExpression(), !3278)
  %2 = tail call i32 @Port_StoryChapter() #12, !dbg !3279
  %3 = icmp eq i32 %2, 3, !dbg !3280
  %4 = icmp ult i32 %0, 16, !dbg !3281
  %5 = and i1 %4, %3, !dbg !3281
  br i1 %5, label %6, label %29, !dbg !3281

6:                                                ; preds = %1
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3282
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3283
    #dbg_value(ptr addrspace(271) %8, !3276, !DIExpression(), !3278)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3284
  br i1 %9, label %29, label %10, !dbg !3285

10:                                               ; preds = %6
    #dbg_value(ptr %7, !661, !DIExpression(), !3286)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 2452, !dbg !3288
  %12 = load i32, ptr %11, align 4, !dbg !3288
    #dbg_value(ptr %7, !410, !DIExpression(), !3289)
    #dbg_value(i32 %12, !416, !DIExpression(), !3289)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 2468, !dbg !3291
  %14 = sext i32 %12 to i64, !dbg !3292
  %15 = getelementptr inbounds %struct.BtlMember, ptr %13, i64 %14, !dbg !3293
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !3294
    #dbg_value(ptr addrspace(271) %16, !3277, !DIExpression(), !3278)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !3295
  br i1 %17, label %29, label %18, !dbg !3296

18:                                               ; preds = %10
  %19 = load i32, ptr addrspace(271) %16, align 4, !dbg !3297
  %20 = icmp eq i32 %19, 13, !dbg !3298
  br i1 %20, label %21, label %29, !dbg !3299

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 96, !dbg !3300
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !3300
  %24 = icmp eq i32 %23, 1, !dbg !3301
  br i1 %24, label %25, label %29, !dbg !3302

25:                                               ; preds = %21
  %26 = load i32, ptr @sStoryNappaOutfit, align 4, !dbg !3303
  %27 = icmp ne i32 %26, %0, !dbg !3304
  %28 = zext i1 %27 to i32, !dbg !3305
  br label %29

29:                                               ; preds = %25, %21, %18, %10, %6, %1
  %30 = phi i32 [ 0, %21 ], [ 0, %18 ], [ 0, %10 ], [ 0, %6 ], [ 0, %1 ], [ %28, %25 ], !dbg !3278
  ret i32 %30, !dbg !3306
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryAdoptWardrobeLoad(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !3307 {
    #dbg_value(i32 %0, !3309, !DIExpression(), !3315)
    #dbg_value(i32 %1, !3310, !DIExpression(), !3315)
    #dbg_value(i32 %2, !3311, !DIExpression(), !3315)
    #dbg_value(i32 %3, !3312, !DIExpression(), !3315)
  %5 = tail call i32 @Port_StoryActive() #12, !dbg !3316
  %6 = icmp eq i32 %5, 0, !dbg !3318
  %7 = icmp ugt i32 %0, 15, !dbg !3319
  %8 = or i1 %7, %6, !dbg !3319
  %9 = icmp ne i32 %3, 1
  %10 = or i1 %9, %8, !dbg !3319
  %11 = load i32, ptr @sStoryNappaOutfit, align 4
  %12 = icmp sgt i32 %11, -1
  %13 = select i1 %10, i1 true, i1 %12, !dbg !3319
  br i1 %13, label %47, label %14, !dbg !3319

14:                                               ; preds = %4
  %15 = tail call i32 @Port_StorySceneActorShown(i32 noundef %0) #12, !dbg !3320
  %16 = icmp eq i32 %15, 0, !dbg !3321
  br i1 %16, label %47, label %17, !dbg !3322

17:                                               ; preds = %14
  %18 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3323
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !3324
    #dbg_value(ptr addrspace(271) %19, !3313, !DIExpression(), !3315)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3325
  br i1 %20, label %47, label %21, !dbg !3326

21:                                               ; preds = %17
    #dbg_value(ptr %18, !661, !DIExpression(), !3327)
  %22 = getelementptr inbounds nuw i8, ptr %18, i64 2452, !dbg !3329
  %23 = load i32, ptr %22, align 4, !dbg !3329
    #dbg_value(ptr %18, !410, !DIExpression(), !3330)
    #dbg_value(i32 %23, !416, !DIExpression(), !3330)
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 2468, !dbg !3332
  %25 = sext i32 %23 to i64, !dbg !3333
  %26 = getelementptr inbounds %struct.BtlMember, ptr %24, i64 %25, !dbg !3334
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !3335
    #dbg_value(ptr addrspace(271) %27, !3314, !DIExpression(), !3315)
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !3336
  br i1 %28, label %47, label %29, !dbg !3337

29:                                               ; preds = %21
  %30 = load i32, ptr addrspace(271) %27, align 4, !dbg !3338
  %31 = icmp eq i32 %30, %1, !dbg !3339
  br i1 %31, label %32, label %47, !dbg !3340

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !3341
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3341
  %35 = icmp eq i32 %34, %2, !dbg !3342
  br i1 %35, label %36, label %47, !dbg !3343

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 96, !dbg !3344
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !3344
  %39 = icmp eq i32 %38, 0, !dbg !3345
  br i1 %39, label %40, label %47, !dbg !3346

40:                                               ; preds = %36
  %41 = tail call i32 @Port_StoryChapter() #12, !dbg !3347
  %42 = icmp eq i32 %41, 6, !dbg !3349
  br i1 %42, label %43, label %46, !dbg !3350

43:                                               ; preds = %40
  %44 = tail call i32 @Port_SequencePartner(i32 noundef %0) #12, !dbg !3351
  %45 = icmp sgt i32 %44, -1, !dbg !3352
  br i1 %45, label %47, label %46, !dbg !3353

46:                                               ; preds = %43, %40
  store i32 %0, ptr @sStoryNappaOutfit, align 4, !dbg !3354
  store i32 %1, ptr @sStoryOutfitChara, align 4, !dbg !3355
  store i32 %2, ptr @sStoryOutfitCostume, align 4, !dbg !3356
  br label %47, !dbg !3357

47:                                               ; preds = %43, %4, %14, %17, %21, %29, %32, %36, %46
  %48 = phi i32 [ 1, %46 ], [ 0, %4 ], [ 0, %36 ], [ 0, %32 ], [ 0, %29 ], [ 0, %21 ], [ 0, %17 ], [ 0, %14 ], [ 0, %43 ], !dbg !3315
  ret i32 %48, !dbg !3358
}

; Function Attrs: noimplicitfloat
declare !dbg !3359 dso_local i32 @Port_StorySceneActorShown(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3360 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryNappaOutfitOwns(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #8 !dbg !3361 {
    #dbg_value(i32 %0, !3363, !DIExpression(), !3367)
    #dbg_value(i32 %1, !3364, !DIExpression(), !3367)
    #dbg_value(i32 %2, !3365, !DIExpression(), !3367)
    #dbg_value(i32 %3, !3366, !DIExpression(), !3367)
  %5 = icmp sgt i32 %0, -1, !dbg !3368
  %6 = load i32, ptr @sStoryNappaOutfit, align 4
  %7 = icmp eq i32 %0, %6
  %8 = select i1 %5, i1 %7, i1 false, !dbg !3369
  %9 = load i32, ptr @sStoryOutfitChara, align 4
  %10 = icmp eq i32 %1, %9
  %11 = select i1 %8, i1 %10, i1 false, !dbg !3369
  %12 = load i32, ptr @sStoryOutfitCostume, align 4
  %13 = icmp eq i32 %2, %12
  %14 = select i1 %11, i1 %13, i1 false, !dbg !3369
  %15 = icmp eq i32 %3, 1, !dbg !3369
  %16 = and i1 %15, %14, !dbg !3369
  %17 = zext i1 %16 to i32, !dbg !3369
  ret i32 %17, !dbg !3370
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryNappaOutfitLoaded(ptr noundef readnone captures(address) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3371 {
  %3 = alloca i32, align 4, !DIAssignID !3382
    #dbg_assign(i1 poison, !3379, !DIExpression(), !3382, ptr %3, !DIExpression(), !3383)
  %4 = alloca i32, align 4, !DIAssignID !3384
    #dbg_assign(i1 poison, !3380, !DIExpression(), !3384, ptr %4, !DIExpression(), !3383)
  %5 = alloca i32, align 4, !DIAssignID !3385
    #dbg_assign(i1 poison, !3381, !DIExpression(), !3385, ptr %5, !DIExpression(), !3383)
    #dbg_value(ptr %0, !3375, !DIExpression(), !3383)
    #dbg_value(i32 %1, !3376, !DIExpression(), !3383)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !3386
  store i32 -1, ptr %3, align 4, !dbg !3387, !DIAssignID !3388
    #dbg_assign(i32 -1, !3379, !DIExpression(), !3388, ptr %3, !DIExpression(), !3383)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !3386
  store i32 -1, ptr %4, align 4, !dbg !3389, !DIAssignID !3390
    #dbg_assign(i32 -1, !3380, !DIExpression(), !3390, ptr %4, !DIExpression(), !3383)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14, !dbg !3386
  store i32 -1, ptr %5, align 4, !dbg !3391, !DIAssignID !3392
    #dbg_assign(i32 -1, !3381, !DIExpression(), !3392, ptr %5, !DIExpression(), !3383)
  %6 = load i32, ptr @sStoryNappaOutfit, align 4, !dbg !3393
  %7 = icmp ne i32 %1, %6, !dbg !3395
  %8 = icmp slt i32 %1, 0
  %9 = or i1 %8, %7, !dbg !3396
  br i1 %9, label %39, label %10, !dbg !3396

10:                                               ; preds = %2
  %11 = tail call i32 @BtlChange_GetPlayer() #12, !dbg !3397
  %12 = icmp eq i32 %11, %1, !dbg !3398
  br i1 %12, label %13, label %39, !dbg !3399

13:                                               ; preds = %10
  %14 = tail call ptr @BtlChar_Get(i32 noundef %1) #12, !dbg !3400
    #dbg_value(ptr addrspace(271) poison, !3377, !DIExpression(), !3383)
  %15 = icmp eq ptr %0, %14, !dbg !3401
  br i1 %15, label %16, label %39, !dbg !3402

16:                                               ; preds = %13
  call void @BtlChange_GetArgs(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null) #12, !dbg !3403
  %17 = load i32, ptr %3, align 4, !dbg !3404
  %18 = load i32, ptr %4, align 4, !dbg !3406
  %19 = load i32, ptr %5, align 4, !dbg !3407
    #dbg_value(i32 %1, !3363, !DIExpression(), !3408)
    #dbg_value(i32 %17, !3364, !DIExpression(), !3408)
    #dbg_value(i32 %18, !3365, !DIExpression(), !3408)
    #dbg_value(i32 %19, !3366, !DIExpression(), !3408)
  %20 = load i32, ptr @sStoryNappaOutfit, align 4
  %21 = icmp ne i32 %1, %20
  %22 = load i32, ptr @sStoryOutfitChara, align 4
  %23 = icmp ne i32 %17, %22
  %24 = select i1 %21, i1 true, i1 %23
  %25 = load i32, ptr @sStoryOutfitCostume, align 4
  %26 = icmp ne i32 %18, %25
  %27 = select i1 %24, i1 true, i1 %26, !dbg !3410
  %28 = icmp ne i32 %19, 1, !dbg !3410
  %29 = or i1 %28, %27, !dbg !3411
  br i1 %29, label %39, label %30, !dbg !3412

30:                                               ; preds = %16
    #dbg_value(ptr %14, !661, !DIExpression(), !3413)
  %31 = getelementptr inbounds nuw i8, ptr %14, i64 2452, !dbg !3415
  %32 = load i32, ptr %31, align 4, !dbg !3415
    #dbg_value(ptr %14, !410, !DIExpression(), !3416)
    #dbg_value(i32 %32, !416, !DIExpression(), !3416)
  %33 = getelementptr inbounds nuw i8, ptr %14, i64 2468, !dbg !3418
  %34 = sext i32 %32 to i64, !dbg !3419
  %35 = getelementptr inbounds %struct.BtlMember, ptr %33, i64 %34, !dbg !3420
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !3421
    #dbg_value(ptr addrspace(271) %36, !3378, !DIExpression(), !3383)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !3422
  store i32 %18, ptr addrspace(271) %37, align 4, !dbg !3423
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 96, !dbg !3424
  store i32 1, ptr addrspace(271) %38, align 4, !dbg !3425
  call void @BtlChange_SetDone(i32 noundef %1) #12, !dbg !3426
  store i32 -1, ptr @sStoryNappaOutfit, align 4, !dbg !3427
  br label %39, !dbg !3428

39:                                               ; preds = %16, %2, %10, %13, %30
  %40 = phi i32 [ 0, %2 ], [ 1, %30 ], [ 0, %13 ], [ 0, %10 ], [ 0, %16 ], !dbg !3383
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !3429
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !3429
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !3429
  ret i32 %40, !dbg !3430
}

; Function Attrs: noimplicitfloat
declare !dbg !3431 dso_local i32 @BtlChange_GetPlayer() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3432 dso_local void @BtlChange_GetArgs(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3435 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3436 dso_local i32 @Port_DragonPowerTier(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3437 dso_local i32 @Port_ReviveProtected(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3438 dso_local i32 @Port_StoryProtectedDamage(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3439 dso_local i32 @BtlOpp_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3440 dso_local float @BtlParam_GetDamageTakenScale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3441 dso_local float @BtlStat_GetScale7(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3442 dso_local i32 @Port_BattleScaleDamageCap(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3443 dso_local i32 @Port_PercentImpact(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3446 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3447 dso_local i32 @Port_TrainingNoKO(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc range(i32 -2147483618, 91) i32 @MD_ComboTimer(i32 noundef %0) unnamed_addr #3 !dbg !3448 {
    #dbg_value(i32 %0, !3450, !DIExpression(), !3452)
  %2 = icmp sgt i32 %0, 19999, !dbg !3453
  br i1 %2, label %10, label %3, !dbg !3455

3:                                                ; preds = %1
  %4 = sitofp i32 %0 to float, !dbg !3456
  %5 = fmul float %4, 3.000000e+01, !dbg !3457
  %6 = fmul float %5, 0x3F1A36E2E0000000, !dbg !3458
  %7 = fptosi float %6 to i32, !dbg !3459
    #dbg_value(i32 %7, !3451, !DIExpression(DW_OP_plus_uconst, 30, DW_OP_stack_value), !3452)
  %8 = tail call i32 @llvm.smin.i32(i32 %7, i32 60), !dbg !3460
  %9 = add nsw i32 %8, 30, !dbg !3460
  br label %10, !dbg !3461

10:                                               ; preds = %1, %3
  %11 = phi i32 [ %9, %3 ], [ 90, %1 ], !dbg !3462
  ret i32 %11, !dbg !3463
}

; Function Attrs: noimplicitfloat
declare !dbg !3464 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3467 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3468 dso_local i64 @Port_CombatPowerGapForProfile(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3471 dso_local void @BulmaCombatContact(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3474 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3475 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3476 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3477 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3478 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3479 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3480 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3481 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3482 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3486 dso_local float @BtlStage_GetRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3489 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3490 dso_local void @Port_GroundTrace(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3495 dso_local i32 @Port_SatanBuuRushHit(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3498 dso_local i32 @Port_StoryGenkiCinematicHit(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3499 dso_local void @Port_StoryAttackContact(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3502 dso_local i32 @Port_AssistBeamQueuedDamage(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3503 dso_local i32 @Port_AssistDamage(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #10

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!211, !212, !213, !214, !215, !216, !217}
!llvm.ident = !{!218}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sStoryNappaOutfit", scope: !2, file: !41, line: 1026, type: !13, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !37, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !18, !35, !13, !36}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberSetup", file: !7, line: 148, baseType: !8)
!7 = !DIFile(filename: "include/battle/btl_char_member.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberSetup", file: !7, line: 138, size: 704, elements: !9)
!9 = !{!10, !14, !15, !16, !17, !20, !26, !30, !31}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !8, file: !7, line: 139, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !8, file: !7, line: 140, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !8, file: !7, line: 141, baseType: !11, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !8, file: !7, line: 142, baseType: !11, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !8, file: !7, line: 143, baseType: !18, size: 32, offset: 128)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !19)
!19 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !8, file: !7, line: 144, baseType: !21, size: 128, offset: 160)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !23)
!23 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 16)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !8, file: !7, line: 145, baseType: !27, size: 256, offset: 288)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 256, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 8)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !8, file: !7, line: 146, baseType: !11, size: 32, offset: 544)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !8, file: !7, line: 147, baseType: !32, size: 128, offset: 576)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 4)
!35 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!36 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!37 = !{!38, !199, !201, !0, !207, !209}
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "last", scope: !40, file: !41, line: 879, type: !198, isLocal: true, isDefinition: true)
!40 = distinct !DISubprogram(name: "member_environment", scope: !41, file: !41, line: 866, type: !42, scopeLine: 866, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !154, keyInstructions: true)
!41 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/btl_char_member.c", directory: "/tmp")
!42 = !DISubroutineType(types: !43)
!43 = !{null, !44}
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberChr", file: !7, line: 121, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberChr", file: !7, line: 97, size: 45056, elements: !47)
!47 = !{!48, !49, !50, !51, !52, !56, !57, !58, !59, !60, !99, !103, !113, !117, !133, !137, !138, !139, !143, !147, !148, !149, !150}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !46, file: !7, line: 98, baseType: !11, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !46, file: !7, line: 99, baseType: !11, size: 32, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !46, file: !7, line: 100, baseType: !11, size: 32, offset: 64)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !46, file: !7, line: 101, baseType: !11, size: 32, offset: 96)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !46, file: !7, line: 102, baseType: !53, size: 19488, offset: 128)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 19488, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 2436)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !46, file: !7, line: 103, baseType: !11, size: 32, offset: 19616)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !46, file: !7, line: 104, baseType: !11, size: 32, offset: 19648)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !46, file: !7, line: 105, baseType: !11, size: 32, offset: 19680)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "switchTarget", scope: !46, file: !7, line: 106, baseType: !11, size: 32, offset: 19712)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !46, file: !7, line: 107, baseType: !61, size: 6560, offset: 19744)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 6560, elements: !97)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMember", file: !7, line: 68, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMember", file: !7, line: 58, size: 1312, elements: !64)
!64 = !{!65, !66, !67, !68, !72, !73, !74, !75, !93}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !63, file: !7, line: 59, baseType: !11, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !63, file: !7, line: 60, baseType: !11, size: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !63, file: !7, line: 61, baseType: !11, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !63, file: !7, line: 62, baseType: !69, size: 224, offset: 96)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 7)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !63, file: !7, line: 63, baseType: !32, size: 128, offset: 320)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !63, file: !7, line: 64, baseType: !11, size: 32, offset: 448)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !63, file: !7, line: 65, baseType: !11, size: 32, offset: 480)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !63, file: !7, line: 66, baseType: !76, size: 448, offset: 512)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberGauge", file: !7, line: 55, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberGauge", file: !7, line: 40, size: 448, elements: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !77, file: !7, line: 41, baseType: !11, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !77, file: !7, line: 42, baseType: !11, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !77, file: !7, line: 43, baseType: !11, size: 32, offset: 64)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !77, file: !7, line: 44, baseType: !11, size: 32, offset: 96)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !77, file: !7, line: 45, baseType: !11, size: 32, offset: 128)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !77, file: !7, line: 46, baseType: !11, size: 32, offset: 160)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !77, file: !7, line: 47, baseType: !11, size: 32, offset: 192)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !77, file: !7, line: 48, baseType: !11, size: 32, offset: 224)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !77, file: !7, line: 49, baseType: !11, size: 32, offset: 256)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !77, file: !7, line: 50, baseType: !11, size: 32, offset: 288)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !77, file: !7, line: 51, baseType: !11, size: 32, offset: 320)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !77, file: !7, line: 52, baseType: !11, size: 32, offset: 352)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !77, file: !7, line: 53, baseType: !11, size: 32, offset: 384)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "fused", scope: !77, file: !7, line: 54, baseType: !11, size: 32, offset: 416)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !63, file: !7, line: 67, baseType: !94, size: 352, offset: 960)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 352, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 44)
!97 = !{!98}
!98 = !DISubrange(count: 5)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unkCD8", scope: !46, file: !7, line: 108, baseType: !100, size: 832, offset: 26304)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 832, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 104)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "combo", scope: !46, file: !7, line: 109, baseType: !104, size: 192, offset: 27136)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberCombo", file: !7, line: 78, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberCombo", file: !7, line: 71, size: 192, elements: !106)
!106 = !{!107, !108, !109, !110, !111, !112}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !105, file: !7, line: 72, baseType: !11, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !105, file: !7, line: 73, baseType: !11, size: 32, offset: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !105, file: !7, line: 74, baseType: !11, size: 32, offset: 64)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "newHit", scope: !105, file: !7, line: 75, baseType: !11, size: 32, offset: 96)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "changed", scope: !105, file: !7, line: 76, baseType: !11, size: 32, offset: 128)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "drain", scope: !105, file: !7, line: 77, baseType: !11, size: 32, offset: 160)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !46, file: !7, line: 110, baseType: !114, size: 480, offset: 27328)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 480, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 60)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !46, file: !7, line: 111, baseType: !118, size: 384, offset: 27808)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberQueue", file: !7, line: 94, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberQueue", file: !7, line: 81, size: 384, elements: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !119, file: !7, line: 82, baseType: !11, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !119, file: !7, line: 83, baseType: !11, size: 32, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "perHit", scope: !119, file: !7, line: 84, baseType: !11, size: 32, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !119, file: !7, line: 85, baseType: !11, size: 32, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !119, file: !7, line: 86, baseType: !11, size: 32, offset: 128)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !119, file: !7, line: 87, baseType: !11, size: 32, offset: 160)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealth", scope: !119, file: !7, line: 88, baseType: !11, size: 32, offset: 192)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealthStep", scope: !119, file: !7, line: 89, baseType: !11, size: 32, offset: 224)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !119, file: !7, line: 90, baseType: !11, size: 32, offset: 256)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "drainKi", scope: !119, file: !7, line: 91, baseType: !11, size: 32, offset: 288)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "drainKiStep", scope: !119, file: !7, line: 92, baseType: !11, size: 32, offset: 320)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !119, file: !7, line: 93, baseType: !11, size: 32, offset: 352)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC4", scope: !46, file: !7, line: 112, baseType: !134, size: 4320, offset: 28192)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 4320, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 540)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !46, file: !7, line: 113, baseType: !11, size: 32, offset: 32512)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !46, file: !7, line: 114, baseType: !11, size: 32, offset: 32544)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE8", scope: !46, file: !7, line: 115, baseType: !140, size: 5072, offset: 32576)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 5072, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 634)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "fxBits", scope: !46, file: !7, line: 116, baseType: !144, size: 72, offset: 37648)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 72, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 9)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "prevFxBits", scope: !46, file: !7, line: 117, baseType: !144, size: 72, offset: 37720)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk1274", scope: !46, file: !7, line: 118, baseType: !100, size: 832, offset: 37792)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk12DC", scope: !46, file: !7, line: 119, baseType: !11, size: 32, offset: 38624)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk12E0", scope: !46, file: !7, line: 120, baseType: !151, size: 6400, offset: 38656)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 6400, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 800)
!154 = !{!155, !156, !158, !179, !180, !181, !182, !183, !187, !188, !189, !191, !192, !193, !194, !197}
!155 = !DILocalVariable(name: "chr", arg: 1, scope: !40, file: !41, line: 866, type: !44)
!156 = !DILocalVariable(name: "g", scope: !40, file: !41, line: 871, type: !157)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!158 = !DILocalVariable(name: "p", scope: !40, file: !41, line: 871, type: !159)
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !160, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberPose", file: !7, line: 165, baseType: !161)
!161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberPose", file: !7, line: 159, size: 1216, elements: !162)
!162 = !{!163, !172, !173, !174, !178}
!163 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !161, file: !7, line: 160, baseType: !164, size: 128)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !165, line: 13, baseType: !166)
!165 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !165, line: 8, size: 128, elements: !167)
!167 = !{!168, !169, !170, !171}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !166, file: !165, line: 9, baseType: !19, size: 32)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !166, file: !165, line: 10, baseType: !19, size: 32, offset: 32)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !166, file: !165, line: 11, baseType: !19, size: 32, offset: 64)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !166, file: !165, line: 12, baseType: !19, size: 32, offset: 96)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !161, file: !7, line: 161, baseType: !18, size: 32, offset: 128)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !161, file: !7, line: 162, baseType: !18, size: 32, offset: 160)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !161, file: !7, line: 163, baseType: !175, size: 992, offset: 192)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 992, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 124)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !161, file: !7, line: 164, baseType: !18, size: 32, offset: 1184)
!179 = !DILocalVariable(name: "level", scope: !40, file: !41, line: 871, type: !19)
!180 = !DILocalVariable(name: "stage", scope: !40, file: !41, line: 871, type: !13)
!181 = !DILocalVariable(name: "lava", scope: !40, file: !41, line: 871, type: !13)
!182 = !DILocalVariable(name: "amount", scope: !40, file: !41, line: 871, type: !13)
!183 = !DILocalVariable(name: "__r2l11", scope: !184, file: !41, line: 877, type: !186)
!184 = distinct !DILexicalBlock(scope: !185, file: !41, line: 877, column: 16)
!185 = distinct !DILexicalBlock(scope: !40, file: !41, line: 877, column: 5)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!187 = !DILocalVariable(name: "__r2l12", scope: !184, file: !41, line: 877, type: !19)
!188 = !DILocalVariable(name: "__r2l13", scope: !184, file: !41, line: 877, type: !13)
!189 = !DILocalVariable(name: "__r2l14", scope: !190, file: !41, line: 878, type: !13)
!190 = distinct !DILexicalBlock(scope: !40, file: !41, line: 878, column: 10)
!191 = !DILocalVariable(name: "__r2l15", scope: !190, file: !41, line: 878, type: !13)
!192 = !DILocalVariable(name: "__r2l16", scope: !190, file: !41, line: 878, type: !13)
!193 = !DILocalVariable(name: "__r2l17", scope: !190, file: !41, line: 878, type: !11)
!194 = !DILocalVariable(name: "heal", scope: !195, file: !41, line: 880, type: !13)
!195 = distinct !DILexicalBlock(scope: !196, file: !41, line: 880, column: 14)
!196 = distinct !DILexicalBlock(scope: !40, file: !41, line: 880, column: 5)
!197 = !DILocalVariable(name: "room", scope: !195, file: !41, line: 880, type: !13)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !24)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(name: "seen", scope: !40, file: !41, line: 879, type: !198, isLocal: true, isDefinition: true)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !41, line: 879, type: !203, isLocal: true, isDefinition: true)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 328, elements: !205)
!204 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!205 = !{!206}
!206 = !DISubrange(count: 41)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(name: "sStoryOutfitChara", scope: !2, file: !41, line: 1026, type: !13, isLocal: true, isDefinition: true)
!209 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression())
!210 = distinct !DIGlobalVariable(name: "sStoryOutfitCostume", scope: !2, file: !41, line: 1026, type: !13, isLocal: true, isDefinition: true)
!211 = !{i32 7, !"Dwarf Version", i32 4}
!212 = !{i32 2, !"Debug Info Version", i32 3}
!213 = !{i32 1, !"wchar_size", i32 2}
!214 = !{i32 8, !"PIC Level", i32 2}
!215 = !{i32 7, !"uwtable", i32 2}
!216 = !{i32 1, !"MaxTLSAlign", i32 65536}
!217 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!218 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!219 = distinct !DISubprogram(name: "BtlColl_NextPoolMember", scope: !41, file: !41, line: 108, type: !42, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !220, keyInstructions: true)
!220 = !{!221, !222, !234}
!221 = !DILocalVariable(name: "chr", arg: 1, scope: !219, file: !41, line: 108, type: !44)
!222 = !DILocalVariable(name: "pool", scope: !219, file: !41, line: 109, type: !223)
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !224, size: 32)
!224 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberPool", file: !41, line: 101, baseType: !225)
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberPool", file: !41, line: 97, size: 40064, elements: !226)
!226 = !{!227, !228, !229}
!227 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !225, file: !41, line: 98, baseType: !11, size: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !225, file: !41, line: 99, baseType: !11, size: 32, offset: 32)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !225, file: !41, line: 100, baseType: !230, size: 40000, offset: 64)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 40000, elements: !231)
!231 = !{!232, !233}
!232 = !DISubrange(count: 50)
!233 = !DISubrange(count: 100)
!234 = !DILocalVariable(name: "next", scope: !219, file: !41, line: 110, type: !11)
!235 = !DILocation(line: 0, scope: !219)
!236 = !DILocation(line: 112, column: 14, scope: !237)
!237 = distinct !DILexicalBlock(scope: !219, file: !41, line: 112, column: 9)
!238 = !DILocation(line: 112, column: 19, scope: !237, atomGroup: 1, atomRank: 2)
!239 = !DILocation(line: 112, column: 19, scope: !237, atomGroup: 1, atomRank: 1)
!240 = !DILocation(line: 115, column: 12, scope: !219, atomGroup: 3, atomRank: 3)
!241 = !DILocation(line: 115, column: 12, scope: !219, atomGroup: 3, atomRank: 2)
!242 = !DILocation(line: 116, column: 14, scope: !243, atomGroup: 4, atomRank: 2)
!243 = distinct !DILexicalBlock(scope: !219, file: !41, line: 116, column: 9)
!244 = !DILocation(line: 116, column: 14, scope: !243, atomGroup: 4, atomRank: 1)
!245 = !DILocation(line: 119, column: 18, scope: !219)
!246 = !DILocation(line: 119, column: 22, scope: !219, atomGroup: 6, atomRank: 2)
!247 = !DILocation(line: 120, column: 22, scope: !248)
!248 = distinct !DILexicalBlock(scope: !219, file: !41, line: 120, column: 9)
!249 = !DILocation(line: 120, column: 14, scope: !248, atomGroup: 7, atomRank: 2)
!250 = !DILocation(line: 120, column: 14, scope: !248, atomGroup: 7, atomRank: 1)
!251 = !DILocation(line: 121, column: 76, scope: !252)
!252 = distinct !DILexicalBlock(scope: !253, file: !41, line: 121, column: 13)
!253 = distinct !DILexicalBlock(scope: !248, file: !41, line: 120, column: 29)
!254 = !DILocation(line: 121, column: 70, scope: !252)
!255 = !DILocation(line: 121, column: 36, scope: !252)
!256 = !DILocation(line: 121, column: 13, scope: !252)
!257 = !DILocation(line: 121, column: 91, scope: !252, atomGroup: 8, atomRank: 2)
!258 = !DILocation(line: 121, column: 91, scope: !252, atomGroup: 8, atomRank: 1)
!259 = !DILocation(line: 122, column: 23, scope: !260, atomGroup: 9, atomRank: 1)
!260 = distinct !DILexicalBlock(scope: !252, file: !41, line: 121, column: 97)
!261 = !DILocation(line: 123, column: 9, scope: !260)
!262 = !DILocation(line: 125, column: 1, scope: !219, atomGroup: 10, atomRank: 1)
!263 = !DISubprogram(name: "Battle_GetWork5A8", scope: !41, file: !41, line: 103, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubroutineType(types: !265)
!265 = !{!266}
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !224, size: 64)
!267 = distinct !DISubprogram(name: "BtlMember_Replace", scope: !41, file: !41, line: 240, type: !268, scopeLine: 240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !271, keyInstructions: true)
!268 = !DISubroutineType(types: !269)
!269 = !{!11, !44, !270}
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!271 = !{!272, !273, !274, !275, !276, !278}
!272 = !DILocalVariable(name: "chr", arg: 1, scope: !267, file: !41, line: 240, type: !44)
!273 = !DILocalVariable(name: "src", arg: 2, scope: !267, file: !41, line: 240, type: !270)
!274 = !DILocalVariable(name: "slot", scope: !267, file: !41, line: 241, type: !11)
!275 = !DILocalVariable(name: "i", scope: !267, file: !41, line: 242, type: !11)
!276 = !DILocalVariable(name: "m", scope: !267, file: !41, line: 243, type: !277)
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!278 = !DILocalVariable(name: "health", scope: !267, file: !41, line: 244, type: !18)
!279 = !DILocation(line: 0, scope: !267)
!280 = !DILocation(line: 247, column: 25, scope: !281, atomGroup: 5, atomRank: 2)
!281 = distinct !DILexicalBlock(scope: !282, file: !41, line: 247, column: 13)
!282 = distinct !DILexicalBlock(scope: !283, file: !41, line: 246, column: 29)
!283 = distinct !DILexicalBlock(scope: !267, file: !41, line: 246, column: 5)
!284 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 5, atomRank: 1)
!285 = !DILocalVariable(name: "chr", arg: 1, scope: !286, file: !41, line: 230, type: !44)
!286 = distinct !DISubprogram(name: "BtlMember_GetGauge", scope: !41, file: !41, line: 230, type: !287, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !290, keyInstructions: true)
!287 = !DISubroutineType(types: !288)
!288 = !{!289, !44, !11}
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!290 = !{!285, !291}
!291 = !DILocalVariable(name: "n", arg: 2, scope: !286, file: !41, line: 230, type: !11)
!292 = !DILocation(line: 0, scope: !286, inlinedAt: !293)
!293 = distinct !DILocation(line: 247, column: 33, scope: !281)
!294 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 1, atomRank: 2)
!295 = !DILocation(line: 247, column: 61, scope: !281)
!296 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 6, atomRank: 2)
!297 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 6, atomRank: 1)
!298 = !DILocation(line: 247, column: 25, scope: !281, atomGroup: 129, atomRank: 2)
!299 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 129, atomRank: 1)
!300 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 131, atomRank: 2)
!301 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 132, atomRank: 2)
!302 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 132, atomRank: 1)
!303 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 171, atomRank: 2)
!304 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 172, atomRank: 2)
!305 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 172, atomRank: 1)
!306 = !DILocation(line: 247, column: 25, scope: !281, atomGroup: 136, atomRank: 2)
!307 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 136, atomRank: 1)
!308 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 138, atomRank: 2)
!309 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 139, atomRank: 2)
!310 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 139, atomRank: 1)
!311 = !DILocation(line: 247, column: 25, scope: !281, atomGroup: 143, atomRank: 2)
!312 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 143, atomRank: 1)
!313 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 145, atomRank: 2)
!314 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 146, atomRank: 2)
!315 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 146, atomRank: 1)
!316 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 176, atomRank: 2)
!317 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 177, atomRank: 2)
!318 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 177, atomRank: 1)
!319 = !DILocation(line: 247, column: 25, scope: !281, atomGroup: 150, atomRank: 2)
!320 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 150, atomRank: 1)
!321 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !293, atomGroup: 152, atomRank: 2)
!322 = !DILocation(line: 247, column: 68, scope: !281, atomGroup: 153, atomRank: 2)
!323 = !DILocation(line: 247, column: 30, scope: !281, atomGroup: 153, atomRank: 1)
!324 = !DILocation(line: 255, column: 41, scope: !267)
!325 = !DILocation(line: 255, column: 51, scope: !267)
!326 = !DILocation(line: 255, column: 24, scope: !267, atomGroup: 13, atomRank: 2)
!327 = !DILocation(line: 255, column: 22, scope: !267, atomGroup: 13, atomRank: 1)
!328 = !DILocation(line: 256, column: 15, scope: !267)
!329 = !DILocation(line: 256, column: 10, scope: !267)
!330 = !DILocation(line: 256, column: 10, scope: !267, atomGroup: 14, atomRank: 3)
!331 = !DILocation(line: 256, column: 9, scope: !267, atomGroup: 14, atomRank: 2)
!332 = !DILocation(line: 257, column: 5, scope: !267)
!333 = !DILocation(line: 258, column: 8, scope: !267)
!334 = !DILocation(line: 258, column: 16, scope: !267, atomGroup: 15, atomRank: 1)
!335 = !DILocation(line: 259, column: 21, scope: !267, atomGroup: 16, atomRank: 2)
!336 = !DILocation(line: 259, column: 14, scope: !267, atomGroup: 16, atomRank: 1)
!337 = !DILocation(line: 260, column: 23, scope: !267)
!338 = !DILocation(line: 260, column: 23, scope: !267, atomGroup: 17, atomRank: 2)
!339 = !DILocation(line: 260, column: 8, scope: !267)
!340 = !DILocation(line: 260, column: 16, scope: !267, atomGroup: 17, atomRank: 1)
!341 = !DILocation(line: 261, column: 24, scope: !267)
!342 = !DILocation(line: 261, column: 24, scope: !267, atomGroup: 18, atomRank: 2)
!343 = !DILocation(line: 261, column: 8, scope: !267)
!344 = !DILocation(line: 261, column: 17, scope: !267, atomGroup: 18, atomRank: 1)
!345 = !DILocation(line: 262, column: 22, scope: !267)
!346 = !DILocation(line: 262, column: 22, scope: !267, atomGroup: 19, atomRank: 2)
!347 = !DILocation(line: 262, column: 8, scope: !267)
!348 = !DILocation(line: 262, column: 15, scope: !267, atomGroup: 19, atomRank: 1)
!349 = !DILocation(line: 264, column: 25, scope: !350, atomGroup: 23, atomRank: 2)
!350 = distinct !DILexicalBlock(scope: !351, file: !41, line: 263, column: 29)
!351 = distinct !DILexicalBlock(scope: !267, file: !41, line: 263, column: 5)
!352 = !DILocation(line: 264, column: 23, scope: !350, atomGroup: 23, atomRank: 1)
!353 = !DILocation(line: 264, column: 25, scope: !350)
!354 = !DILocation(line: 264, column: 25, scope: !350, atomGroup: 157, atomRank: 2)
!355 = !DILocation(line: 264, column: 9, scope: !350)
!356 = !DILocation(line: 264, column: 23, scope: !350, atomGroup: 157, atomRank: 1)
!357 = !DILocation(line: 264, column: 25, scope: !350, atomGroup: 161, atomRank: 2)
!358 = !DILocation(line: 264, column: 23, scope: !350, atomGroup: 161, atomRank: 1)
!359 = !DILocation(line: 264, column: 25, scope: !350, atomGroup: 165, atomRank: 2)
!360 = !DILocation(line: 264, column: 23, scope: !350, atomGroup: 165, atomRank: 1)
!361 = !DILocation(line: 266, column: 45, scope: !267)
!362 = !DILocation(line: 266, column: 58, scope: !267)
!363 = !DILocation(line: 266, column: 5, scope: !267)
!364 = !DILocation(line: 267, column: 19, scope: !267)
!365 = !DILocation(line: 267, column: 19, scope: !267, atomGroup: 26, atomRank: 2)
!366 = !DILocation(line: 267, column: 8, scope: !267)
!367 = !DILocation(line: 267, column: 17, scope: !267, atomGroup: 26, atomRank: 1)
!368 = !DILocation(line: 268, column: 19, scope: !267)
!369 = !DILocation(line: 268, column: 19, scope: !267, atomGroup: 27, atomRank: 2)
!370 = !DILocation(line: 268, column: 5, scope: !267)
!371 = !DILocation(line: 268, column: 17, scope: !267, atomGroup: 27, atomRank: 1)
!372 = !DILocation(line: 269, column: 19, scope: !267)
!373 = !DILocation(line: 269, column: 19, scope: !267, atomGroup: 28, atomRank: 2)
!374 = !DILocation(line: 269, column: 5, scope: !267)
!375 = !DILocation(line: 269, column: 17, scope: !267, atomGroup: 28, atomRank: 1)
!376 = !DILocation(line: 270, column: 19, scope: !267)
!377 = !DILocation(line: 270, column: 19, scope: !267, atomGroup: 29, atomRank: 2)
!378 = !DILocation(line: 270, column: 5, scope: !267)
!379 = !DILocation(line: 270, column: 17, scope: !267, atomGroup: 29, atomRank: 1)
!380 = !DILocation(line: 271, column: 19, scope: !267)
!381 = !DILocation(line: 271, column: 19, scope: !267, atomGroup: 30, atomRank: 2)
!382 = !DILocation(line: 271, column: 5, scope: !267)
!383 = !DILocation(line: 271, column: 17, scope: !267, atomGroup: 30, atomRank: 1)
!384 = !DILocation(line: 272, column: 19, scope: !267)
!385 = !DILocation(line: 272, column: 19, scope: !267, atomGroup: 31, atomRank: 2)
!386 = !DILocation(line: 272, column: 5, scope: !267)
!387 = !DILocation(line: 272, column: 17, scope: !267, atomGroup: 31, atomRank: 1)
!388 = !DILocation(line: 273, column: 19, scope: !267)
!389 = !DILocation(line: 273, column: 19, scope: !267, atomGroup: 32, atomRank: 2)
!390 = !DILocation(line: 273, column: 5, scope: !267)
!391 = !DILocation(line: 273, column: 17, scope: !267, atomGroup: 32, atomRank: 1)
!392 = !DILocation(line: 274, column: 5, scope: !267, atomGroup: 33, atomRank: 1)
!393 = !DILocation(line: 275, column: 1, scope: !267, atomGroup: 34, atomRank: 1)
!394 = distinct !DISubprogram(name: "BtlMember_LoadParams", scope: !41, file: !41, line: 128, type: !395, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !397, keyInstructions: true)
!395 = !DISubroutineType(types: !396)
!396 = !{null, !44, !11, !11, !18, !11}
!397 = !{!398, !399, !400, !401, !402, !403, !404, !405}
!398 = !DILocalVariable(name: "chr", arg: 1, scope: !394, file: !41, line: 128, type: !44)
!399 = !DILocalVariable(name: "member", arg: 2, scope: !394, file: !41, line: 128, type: !11)
!400 = !DILocalVariable(name: "init", arg: 3, scope: !394, file: !41, line: 128, type: !11)
!401 = !DILocalVariable(name: "healthPct", arg: 4, scope: !394, file: !41, line: 128, type: !18)
!402 = !DILocalVariable(name: "variant", arg: 5, scope: !394, file: !41, line: 128, type: !11)
!403 = !DILocalVariable(name: "m", scope: !394, file: !41, line: 129, type: !277)
!404 = !DILocalVariable(name: "g", scope: !394, file: !41, line: 130, type: !157)
!405 = !DILocalVariable(name: "bars", scope: !406, file: !41, line: 166, type: !13)
!406 = distinct !DILexicalBlock(scope: !407, file: !41, line: 166, column: 9)
!407 = distinct !DILexicalBlock(scope: !408, file: !41, line: 140, column: 92)
!408 = distinct !DILexicalBlock(scope: !394, file: !41, line: 140, column: 9)
!409 = !DILocation(line: 0, scope: !394)
!410 = !DILocalVariable(name: "chr", arg: 1, scope: !411, file: !41, line: 196, type: !44)
!411 = distinct !DISubprogram(name: "BtlMember_Get", scope: !41, file: !41, line: 196, type: !412, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !415, keyInstructions: true)
!412 = !DISubroutineType(types: !413)
!413 = !{!414, !44, !11}
!414 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!415 = !{!410, !416}
!416 = !DILocalVariable(name: "n", arg: 2, scope: !411, file: !41, line: 196, type: !11)
!417 = !DILocation(line: 0, scope: !411, inlinedAt: !418)
!418 = distinct !DILocation(line: 129, column: 36, scope: !394)
!419 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !418)
!420 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !418)
!421 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !418, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 129, column: 36, scope: !394, atomGroup: 1, atomRank: 2)
!423 = !DILocation(line: 130, column: 45, scope: !394, atomGroup: 2, atomRank: 2)
!424 = !DILocation(line: 132, column: 9, scope: !425, atomGroup: 3, atomRank: 2)
!425 = distinct !DILexicalBlock(scope: !394, file: !41, line: 132, column: 9)
!426 = !DILocation(line: 132, column: 9, scope: !425, atomGroup: 3, atomRank: 1)
!427 = !DILocation(line: 133, column: 12, scope: !428)
!428 = distinct !DILexicalBlock(scope: !425, file: !41, line: 132, column: 15)
!429 = !DILocation(line: 133, column: 18, scope: !428, atomGroup: 4, atomRank: 1)
!430 = !DILocation(line: 134, column: 12, scope: !428)
!431 = !DILocation(line: 134, column: 18, scope: !428, atomGroup: 5, atomRank: 1)
!432 = !DILocation(line: 140, column: 23, scope: !408, atomGroup: 6, atomRank: 1)
!433 = !DILocation(line: 140, column: 12, scope: !408)
!434 = !DILocation(line: 140, column: 18, scope: !408, atomGroup: 6, atomRank: 2)
!435 = !DILocation(line: 140, column: 55, scope: !408)
!436 = !DILocation(line: 140, column: 26, scope: !408)
!437 = !DILocation(line: 140, column: 26, scope: !408, atomGroup: 7, atomRank: 2)
!438 = !DILocation(line: 140, column: 62, scope: !408, atomGroup: 7, atomRank: 1)
!439 = !DILocation(line: 140, column: 65, scope: !408)
!440 = !DILocation(line: 140, column: 87, scope: !408, atomGroup: 8, atomRank: 2)
!441 = !DILocation(line: 140, column: 62, scope: !408, atomGroup: 8, atomRank: 1)
!442 = !DILocation(line: 144, column: 24, scope: !407)
!443 = !DILocation(line: 144, column: 35, scope: !407)
!444 = !DILocation(line: 144, column: 47, scope: !407)
!445 = !DILocation(line: 144, column: 54, scope: !407, atomGroup: 9, atomRank: 2)
!446 = !DILocation(line: 144, column: 12, scope: !407)
!447 = !DILocation(line: 144, column: 22, scope: !407, atomGroup: 9, atomRank: 1)
!448 = !DILocation(line: 146, column: 96, scope: !449)
!449 = distinct !DILexicalBlock(scope: !407, file: !41, line: 146, column: 9)
!450 = !DILocation(line: 146, column: 105, scope: !449)
!451 = !DILocation(line: 146, column: 70, scope: !449, atomGroup: 10, atomRank: 2)
!452 = !DILocation(line: 146, column: 69, scope: !449, atomGroup: 10, atomRank: 1)
!453 = !DILocalVariable(name: "chr", arg: 1, scope: !454, file: !41, line: 797, type: !44)
!454 = distinct !DISubprogram(name: "BtlMember_HasAbilityOf", scope: !41, file: !41, line: 797, type: !455, scopeLine: 797, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !457, keyInstructions: true)
!455 = !DISubroutineType(types: !456)
!456 = !{!11, !44, !11, !11}
!457 = !{!453, !458, !459, !460, !461}
!458 = !DILocalVariable(name: "member", arg: 2, scope: !454, file: !41, line: 797, type: !11)
!459 = !DILocalVariable(name: "n", arg: 3, scope: !454, file: !41, line: 797, type: !11)
!460 = !DILocalVariable(name: "m", scope: !454, file: !41, line: 798, type: !277)
!461 = !DILocalVariable(name: "mask", scope: !454, file: !41, line: 799, type: !462)
!462 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !463)
!463 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!464 = !DILocation(line: 0, scope: !454, inlinedAt: !465)
!465 = distinct !DILocation(line: 149, column: 13, scope: !466)
!466 = distinct !DILexicalBlock(scope: !407, file: !41, line: 149, column: 13)
!467 = !DILocation(line: 0, scope: !411, inlinedAt: !468)
!468 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !465)
!469 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !465)
!470 = !DILocation(line: 149, column: 13, scope: !466, atomGroup: 11, atomRank: 2)
!471 = !DILocation(line: 149, column: 13, scope: !466, atomGroup: 11, atomRank: 1)
!472 = !DILocation(line: 0, scope: !454, inlinedAt: !473)
!473 = distinct !DILocation(line: 151, column: 20, scope: !474)
!474 = distinct !DILexicalBlock(scope: !466, file: !41, line: 151, column: 20)
!475 = !DILocation(line: 0, scope: !411, inlinedAt: !476)
!476 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !473)
!477 = !DILocation(line: 151, column: 20, scope: !474, atomGroup: 13, atomRank: 2)
!478 = !DILocation(line: 151, column: 20, scope: !474, atomGroup: 13, atomRank: 1)
!479 = !DILocation(line: 0, scope: !454, inlinedAt: !480)
!480 = distinct !DILocation(line: 153, column: 20, scope: !481)
!481 = distinct !DILexicalBlock(scope: !474, file: !41, line: 153, column: 20)
!482 = !DILocation(line: 0, scope: !411, inlinedAt: !483)
!483 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !480)
!484 = !DILocation(line: 153, column: 20, scope: !481, atomGroup: 15, atomRank: 2)
!485 = !DILocation(line: 153, column: 20, scope: !481, atomGroup: 15, atomRank: 1)
!486 = !DILocation(line: 0, scope: !466)
!487 = !DILocation(line: 156, column: 13, scope: !488, atomGroup: 17, atomRank: 2)
!488 = distinct !DILexicalBlock(scope: !407, file: !41, line: 156, column: 13)
!489 = !DILocation(line: 0, scope: !454, inlinedAt: !490)
!490 = distinct !DILocation(line: 156, column: 13, scope: !488)
!491 = !DILocation(line: 0, scope: !411, inlinedAt: !492)
!492 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !490)
!493 = !DILocation(line: 156, column: 13, scope: !488, atomGroup: 17, atomRank: 1)
!494 = !DILocation(line: 0, scope: !454, inlinedAt: !495)
!495 = distinct !DILocation(line: 158, column: 20, scope: !496)
!496 = distinct !DILexicalBlock(scope: !488, file: !41, line: 158, column: 20)
!497 = !DILocation(line: 0, scope: !411, inlinedAt: !498)
!498 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !495)
!499 = !DILocation(line: 158, column: 20, scope: !496, atomGroup: 19, atomRank: 2)
!500 = !DILocation(line: 158, column: 20, scope: !496, atomGroup: 19, atomRank: 1)
!501 = !DILocation(line: 0, scope: !454, inlinedAt: !502)
!502 = distinct !DILocation(line: 160, column: 20, scope: !503)
!503 = distinct !DILexicalBlock(scope: !496, file: !41, line: 160, column: 20)
!504 = !DILocation(line: 0, scope: !411, inlinedAt: !505)
!505 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !502)
!506 = !DILocation(line: 160, column: 20, scope: !503, atomGroup: 21, atomRank: 2)
!507 = !DILocation(line: 160, column: 20, scope: !503, atomGroup: 21, atomRank: 1)
!508 = !DILocation(line: 0, scope: !488)
!509 = !DILocation(line: 163, column: 24, scope: !407, atomGroup: 23, atomRank: 2)
!510 = !DILocation(line: 163, column: 39, scope: !407)
!511 = !DILocation(line: 163, column: 22, scope: !407, atomGroup: 23, atomRank: 1)
!512 = !DILocation(line: 165, column: 94, scope: !513)
!513 = distinct !DILexicalBlock(scope: !407, file: !41, line: 165, column: 9)
!514 = !DILocation(line: 165, column: 66, scope: !513, atomGroup: 24, atomRank: 2)
!515 = !DILocation(line: 165, column: 65, scope: !513, atomGroup: 24, atomRank: 1)
!516 = !DILocation(line: 166, column: 82, scope: !406)
!517 = !DILocation(line: 166, column: 57, scope: !406, atomGroup: 25, atomRank: 2)
!518 = !DILocation(line: 0, scope: !406)
!519 = !DILocation(line: 166, column: 96, scope: !520, atomGroup: 26, atomRank: 2)
!520 = distinct !DILexicalBlock(scope: !406, file: !41, line: 166, column: 92)
!521 = !DILocation(line: 166, column: 98, scope: !520, atomGroup: 26, atomRank: 1)
!522 = !DILocation(line: 166, column: 103, scope: !520)
!523 = !DILocation(line: 166, column: 117, scope: !520)
!524 = !DILocation(line: 166, column: 112, scope: !520, atomGroup: 27, atomRank: 2)
!525 = !DILocation(line: 166, column: 98, scope: !520, atomGroup: 27, atomRank: 1)
!526 = !DILocation(line: 166, column: 136, scope: !520, atomGroup: 28, atomRank: 1)
!527 = !DILocation(line: 166, column: 124, scope: !520)
!528 = !DILocation(line: 169, column: 8, scope: !394)
!529 = !DILocation(line: 169, column: 14, scope: !394, atomGroup: 29, atomRank: 1)
!530 = !DILocation(line: 170, column: 19, scope: !394)
!531 = !DILocation(line: 170, column: 30, scope: !394)
!532 = !DILocation(line: 170, column: 42, scope: !394)
!533 = !DILocation(line: 170, column: 49, scope: !394)
!534 = !DILocation(line: 170, column: 61, scope: !394, atomGroup: 30, atomRank: 2)
!535 = !DILocation(line: 170, column: 8, scope: !394)
!536 = !DILocation(line: 170, column: 17, scope: !394, atomGroup: 30, atomRank: 1)
!537 = !DILocation(line: 171, column: 9, scope: !538, atomGroup: 31, atomRank: 1)
!538 = distinct !DILexicalBlock(scope: !394, file: !41, line: 171, column: 9)
!539 = !DILocation(line: 172, column: 24, scope: !540)
!540 = distinct !DILexicalBlock(scope: !538, file: !41, line: 171, column: 15)
!541 = !DILocation(line: 172, column: 21, scope: !540)
!542 = !DILocation(line: 172, column: 34, scope: !540)
!543 = !DILocation(line: 172, column: 46, scope: !540, atomGroup: 32, atomRank: 3)
!544 = !DILocation(line: 172, column: 21, scope: !540, atomGroup: 32, atomRank: 2)
!545 = !DILocation(line: 172, column: 19, scope: !540, atomGroup: 32, atomRank: 1)
!546 = !DILocation(line: 173, column: 21, scope: !540, atomGroup: 33, atomRank: 2)
!547 = !DILocation(line: 173, column: 19, scope: !540, atomGroup: 33, atomRank: 1)
!548 = !DILocation(line: 174, column: 39, scope: !540)
!549 = !DILocation(line: 174, column: 24, scope: !540, atomGroup: 34, atomRank: 2)
!550 = !DILocation(line: 174, column: 22, scope: !540, atomGroup: 34, atomRank: 1)
!551 = !DILocation(line: 175, column: 17, scope: !540)
!552 = !DILocation(line: 175, column: 28, scope: !540)
!553 = !DILocation(line: 175, column: 40, scope: !540)
!554 = !DILocation(line: 175, column: 47, scope: !540)
!555 = !DILocation(line: 175, column: 47, scope: !540, atomGroup: 35, atomRank: 2)
!556 = !DILocation(line: 175, column: 12, scope: !540)
!557 = !DILocation(line: 175, column: 15, scope: !540, atomGroup: 35, atomRank: 1)
!558 = !DILocation(line: 0, scope: !454, inlinedAt: !559)
!559 = distinct !DILocation(line: 176, column: 13, scope: !560)
!560 = distinct !DILexicalBlock(scope: !540, file: !41, line: 176, column: 13)
!561 = !DILocation(line: 0, scope: !411, inlinedAt: !562)
!562 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !559)
!563 = !DILocation(line: 801, column: 16, scope: !454, inlinedAt: !559)
!564 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !559)
!565 = !DILocation(line: 176, column: 13, scope: !560, atomGroup: 36, atomRank: 2)
!566 = !DILocation(line: 176, column: 13, scope: !560, atomGroup: 36, atomRank: 1)
!567 = !DILocation(line: 0, scope: !454, inlinedAt: !568)
!568 = distinct !DILocation(line: 178, column: 20, scope: !569)
!569 = distinct !DILexicalBlock(scope: !560, file: !41, line: 178, column: 20)
!570 = !DILocation(line: 0, scope: !411, inlinedAt: !571)
!571 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !568)
!572 = !DILocation(line: 178, column: 20, scope: !569, atomGroup: 38, atomRank: 2)
!573 = !DILocation(line: 178, column: 20, scope: !569, atomGroup: 38, atomRank: 1)
!574 = !DILocation(line: 179, column: 24, scope: !575, atomGroup: 39, atomRank: 2)
!575 = distinct !DILexicalBlock(scope: !569, file: !41, line: 178, column: 63)
!576 = !DILocation(line: 180, column: 9, scope: !575)
!577 = !DILocation(line: 0, scope: !454, inlinedAt: !578)
!578 = distinct !DILocation(line: 180, column: 20, scope: !579)
!579 = distinct !DILexicalBlock(scope: !569, file: !41, line: 180, column: 20)
!580 = !DILocation(line: 0, scope: !411, inlinedAt: !581)
!581 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !578)
!582 = !DILocation(line: 180, column: 20, scope: !579, atomGroup: 40, atomRank: 2)
!583 = !DILocation(line: 180, column: 20, scope: !579, atomGroup: 40, atomRank: 1)
!584 = !DILocation(line: 181, column: 19, scope: !585, atomGroup: 41, atomRank: 2)
!585 = distinct !DILexicalBlock(scope: !579, file: !41, line: 180, column: 63)
!586 = !DILocation(line: 182, column: 9, scope: !585)
!587 = !DILocation(line: 0, scope: !454, inlinedAt: !588)
!588 = distinct !DILocation(line: 182, column: 20, scope: !589)
!589 = distinct !DILexicalBlock(scope: !579, file: !41, line: 182, column: 20)
!590 = !DILocation(line: 0, scope: !411, inlinedAt: !591)
!591 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !588)
!592 = !DILocation(line: 182, column: 20, scope: !589, atomGroup: 42, atomRank: 2)
!593 = !DILocation(line: 182, column: 20, scope: !589, atomGroup: 42, atomRank: 1)
!594 = !DILocation(line: 183, column: 19, scope: !595, atomGroup: 43, atomRank: 2)
!595 = distinct !DILexicalBlock(scope: !589, file: !41, line: 182, column: 63)
!596 = !DILocation(line: 184, column: 9, scope: !595)
!597 = !DILocation(line: 0, scope: !560)
!598 = !DILocation(line: 185, column: 39, scope: !540)
!599 = !DILocation(line: 185, column: 32, scope: !540)
!600 = !DILocation(line: 185, column: 17, scope: !540, atomGroup: 44, atomRank: 2)
!601 = !DILocation(line: 185, column: 15, scope: !540, atomGroup: 44, atomRank: 1)
!602 = !DILocation(line: 186, column: 12, scope: !540)
!603 = !DILocation(line: 186, column: 18, scope: !540, atomGroup: 45, atomRank: 1)
!604 = !DILocation(line: 0, scope: !454, inlinedAt: !605)
!605 = distinct !DILocation(line: 187, column: 13, scope: !606)
!606 = distinct !DILexicalBlock(scope: !540, file: !41, line: 187, column: 13)
!607 = !DILocation(line: 0, scope: !411, inlinedAt: !608)
!608 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !605)
!609 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !605)
!610 = !DILocation(line: 187, column: 13, scope: !606, atomGroup: 46, atomRank: 2)
!611 = !DILocation(line: 187, column: 13, scope: !606, atomGroup: 46, atomRank: 1)
!612 = !DILocation(line: 188, column: 27, scope: !613, atomGroup: 47, atomRank: 2)
!613 = distinct !DILexicalBlock(scope: !606, file: !41, line: 187, column: 56)
!614 = !DILocation(line: 188, column: 22, scope: !613, atomGroup: 47, atomRank: 1)
!615 = !DILocation(line: 189, column: 9, scope: !613)
!616 = !DILocation(line: 190, column: 12, scope: !540)
!617 = !DILocation(line: 190, column: 20, scope: !540, atomGroup: 48, atomRank: 1)
!618 = !DILocation(line: 191, column: 12, scope: !540)
!619 = !DILocation(line: 191, column: 21, scope: !540, atomGroup: 49, atomRank: 1)
!620 = !DILocation(line: 192, column: 5, scope: !540)
!621 = !DILocation(line: 193, column: 1, scope: !394, atomGroup: 50, atomRank: 1)
!622 = !DILocation(line: 0, scope: !411)
!623 = !DILocation(line: 197, column: 18, scope: !411)
!624 = !DILocation(line: 197, column: 13, scope: !411)
!625 = !DILocation(line: 197, column: 13, scope: !411, atomGroup: 1, atomRank: 2)
!626 = !DILocation(line: 197, column: 5, scope: !411, atomGroup: 1, atomRank: 1)
!627 = !DISubprogram(name: "Port_Beta8UsesMemberStats", scope: !41, file: !41, line: 139, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!628 = !DISubroutineType(types: !629)
!629 = !{!13, !13}
!630 = !DISubprogram(name: "Port_BattleScaleMode", scope: !41, file: !41, line: 139, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!631 = !DISubroutineType(types: !632)
!632 = !{!13}
!633 = !DISubprogram(name: "Port_BattleScaleHealth", scope: !41, file: !41, line: 146, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!634 = !DISubroutineType(types: !635)
!635 = !{!13, !13, !13, !13}
!636 = !DILocation(line: 0, scope: !454)
!637 = !DILocation(line: 0, scope: !411, inlinedAt: !638)
!638 = distinct !DILocation(line: 798, column: 36, scope: !454)
!639 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !638)
!640 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !638)
!641 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !638, atomGroup: 1, atomRank: 2)
!642 = !DILocation(line: 798, column: 36, scope: !454, atomGroup: 1, atomRank: 2)
!643 = !DILocation(line: 799, column: 24, scope: !454)
!644 = !DILocation(line: 801, column: 16, scope: !454)
!645 = !DILocation(line: 801, column: 26, scope: !454)
!646 = !DILocation(line: 801, column: 13, scope: !454)
!647 = !DILocation(line: 801, column: 40, scope: !454, atomGroup: 4, atomRank: 2)
!648 = !DILocation(line: 801, column: 5, scope: !454, atomGroup: 4, atomRank: 1)
!649 = !DISubprogram(name: "BtlUtil_Max", scope: !41, file: !41, line: 37, type: !650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!650 = !DISubroutineType(types: !651)
!651 = !{!11, !11, !11}
!652 = !DISubprogram(name: "Port_ScenarioHealthMax", scope: !41, file: !41, line: 165, type: !653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!653 = !DISubroutineType(types: !654)
!654 = !{!13, !13, !13}
!655 = !DISubprogram(name: "Port_PotaraHealthBars", scope: !41, file: !41, line: 166, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!656 = !DISubprogram(name: "BtlUtil_Min", scope: !41, file: !41, line: 36, type: !650, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = distinct !DISubprogram(name: "BtlMember_GetActive", scope: !41, file: !41, line: 201, type: !658, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !660, keyInstructions: true)
!658 = !DISubroutineType(types: !659)
!659 = !{!414, !44}
!660 = !{!661}
!661 = !DILocalVariable(name: "chr", arg: 1, scope: !657, file: !41, line: 201, type: !44)
!662 = !DILocation(line: 0, scope: !657)
!663 = !DILocation(line: 202, column: 36, scope: !657)
!664 = !DILocation(line: 0, scope: !411, inlinedAt: !665)
!665 = distinct !DILocation(line: 202, column: 12, scope: !657)
!666 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !665)
!667 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !665)
!668 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !665, atomGroup: 1, atomRank: 2)
!669 = !DILocation(line: 202, column: 5, scope: !657, atomGroup: 1, atomRank: 1)
!670 = distinct !DISubprogram(name: "BtlMember_FindPresent", scope: !41, file: !41, line: 206, type: !412, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !671, keyInstructions: true)
!671 = !{!672, !673, !674}
!672 = !DILocalVariable(name: "chr", arg: 1, scope: !670, file: !41, line: 206, type: !44)
!673 = !DILocalVariable(name: "chara", arg: 2, scope: !670, file: !41, line: 206, type: !11)
!674 = !DILocalVariable(name: "i", scope: !670, file: !41, line: 207, type: !11)
!675 = !DILocation(line: 0, scope: !670)
!676 = !DILocation(line: 209, column: 19, scope: !677, atomGroup: 179, atomRank: 1)
!677 = distinct !DILexicalBlock(scope: !670, file: !41, line: 209, column: 5)
!678 = !DILocation(line: 209, column: 5, scope: !670, atomGroup: 180, atomRank: 1)
!679 = !DILocation(line: 209, column: 19, scope: !677, atomGroup: 2, atomRank: 1)
!680 = !DILocation(line: 0, scope: !411, inlinedAt: !681)
!681 = distinct !DILocation(line: 210, column: 13, scope: !682)
!682 = distinct !DILexicalBlock(scope: !683, file: !41, line: 210, column: 13)
!683 = distinct !DILexicalBlock(scope: !677, file: !41, line: 209, column: 44)
!684 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !681, atomGroup: 1, atomRank: 2)
!685 = !DILocation(line: 210, column: 36, scope: !682)
!686 = !DILocation(line: 210, column: 44, scope: !682, atomGroup: 4, atomRank: 2)
!687 = !DILocation(line: 210, column: 49, scope: !682, atomGroup: 4, atomRank: 1)
!688 = !DILocation(line: 0, scope: !411, inlinedAt: !689)
!689 = distinct !DILocation(line: 210, column: 52, scope: !682)
!690 = !DILocation(line: 210, column: 75, scope: !682)
!691 = !DILocation(line: 210, column: 81, scope: !682, atomGroup: 5, atomRank: 2)
!692 = !DILocation(line: 210, column: 49, scope: !682, atomGroup: 5, atomRank: 1)
!693 = !DILocation(line: 209, column: 40, scope: !677, atomGroup: 7, atomRank: 2)
!694 = !DILocation(line: 209, column: 5, scope: !670, atomGroup: 3, atomRank: 1)
!695 = distinct !{!695, !696, !697}
!696 = !DILocation(line: 209, column: 5, scope: !670)
!697 = !DILocation(line: 213, column: 5, scope: !670)
!698 = !DILocation(line: 215, column: 1, scope: !670, atomGroup: 10, atomRank: 1)
!699 = distinct !DISubprogram(name: "BtlMember_FindPresentIndex", scope: !41, file: !41, line: 218, type: !700, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !702, keyInstructions: true)
!700 = !DISubroutineType(types: !701)
!701 = !{!11, !44, !11}
!702 = !{!703, !704, !705}
!703 = !DILocalVariable(name: "chr", arg: 1, scope: !699, file: !41, line: 218, type: !44)
!704 = !DILocalVariable(name: "chara", arg: 2, scope: !699, file: !41, line: 218, type: !11)
!705 = !DILocalVariable(name: "i", scope: !699, file: !41, line: 219, type: !11)
!706 = !DILocation(line: 0, scope: !699)
!707 = !DILocation(line: 221, column: 19, scope: !708, atomGroup: 181, atomRank: 1)
!708 = distinct !DILexicalBlock(scope: !699, file: !41, line: 221, column: 5)
!709 = !DILocation(line: 221, column: 5, scope: !699, atomGroup: 182, atomRank: 1)
!710 = !DILocation(line: 221, column: 19, scope: !708, atomGroup: 2, atomRank: 1)
!711 = !DILocation(line: 0, scope: !411, inlinedAt: !712)
!712 = distinct !DILocation(line: 222, column: 13, scope: !713)
!713 = distinct !DILexicalBlock(scope: !714, file: !41, line: 222, column: 13)
!714 = distinct !DILexicalBlock(scope: !708, file: !41, line: 221, column: 44)
!715 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !712, atomGroup: 1, atomRank: 2)
!716 = !DILocation(line: 222, column: 36, scope: !713)
!717 = !DILocation(line: 222, column: 44, scope: !713, atomGroup: 4, atomRank: 2)
!718 = !DILocation(line: 222, column: 49, scope: !713, atomGroup: 4, atomRank: 1)
!719 = !DILocation(line: 0, scope: !411, inlinedAt: !720)
!720 = distinct !DILocation(line: 222, column: 52, scope: !713)
!721 = !DILocation(line: 222, column: 75, scope: !713)
!722 = !DILocation(line: 222, column: 81, scope: !713, atomGroup: 5, atomRank: 2)
!723 = !DILocation(line: 222, column: 49, scope: !713, atomGroup: 5, atomRank: 1)
!724 = !DILocation(line: 221, column: 40, scope: !708, atomGroup: 7, atomRank: 2)
!725 = !DILocation(line: 221, column: 5, scope: !699, atomGroup: 3, atomRank: 1)
!726 = distinct !{!726, !727, !728}
!727 = !DILocation(line: 221, column: 5, scope: !699)
!728 = !DILocation(line: 225, column: 5, scope: !699)
!729 = !DILocation(line: 227, column: 1, scope: !699, atomGroup: 10, atomRank: 1)
!730 = !DILocation(line: 0, scope: !286)
!731 = !DILocation(line: 0, scope: !411, inlinedAt: !732)
!732 = distinct !DILocation(line: 231, column: 13, scope: !286)
!733 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !732)
!734 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !732, atomGroup: 1, atomRank: 2)
!735 = !DILocation(line: 231, column: 36, scope: !286, atomGroup: 1, atomRank: 2)
!736 = !DILocation(line: 231, column: 5, scope: !286, atomGroup: 1, atomRank: 1)
!737 = distinct !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !41, file: !41, line: 235, type: !738, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !740, keyInstructions: true)
!738 = !DISubroutineType(types: !739)
!739 = !{!289, !44}
!740 = !{!741}
!741 = !DILocalVariable(name: "chr", arg: 1, scope: !737, file: !41, line: 235, type: !44)
!742 = !DILocation(line: 0, scope: !737)
!743 = !DILocation(line: 0, scope: !657, inlinedAt: !744)
!744 = distinct !DILocation(line: 236, column: 13, scope: !737)
!745 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !744)
!746 = !DILocation(line: 0, scope: !411, inlinedAt: !747)
!747 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !744)
!748 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !747)
!749 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !747, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 236, column: 39, scope: !737, atomGroup: 1, atomRank: 2)
!751 = !DILocation(line: 236, column: 5, scope: !737, atomGroup: 1, atomRank: 1)
!752 = !DISubprogram(name: "memset", scope: !41, file: !41, line: 34, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = !DISubroutineType(types: !754)
!754 = !{!755, !755, !11, !462}
!755 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!756 = distinct !DISubprogram(name: "BtlMember_FindIndex", scope: !41, file: !41, line: 278, type: !700, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !757, keyInstructions: true)
!757 = !{!758, !759, !760}
!758 = !DILocalVariable(name: "chr", arg: 1, scope: !756, file: !41, line: 278, type: !44)
!759 = !DILocalVariable(name: "chara", arg: 2, scope: !756, file: !41, line: 278, type: !11)
!760 = !DILocalVariable(name: "i", scope: !756, file: !41, line: 279, type: !11)
!761 = !DILocation(line: 0, scope: !756)
!762 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !763)
!763 = distinct !DILocation(line: 282, column: 13, scope: !764)
!764 = distinct !DILexicalBlock(scope: !765, file: !41, line: 282, column: 13)
!765 = distinct !DILexicalBlock(scope: !766, file: !41, line: 281, column: 44)
!766 = distinct !DILexicalBlock(scope: !756, file: !41, line: 281, column: 5)
!767 = !DILocation(line: 281, column: 19, scope: !766, atomGroup: 183, atomRank: 1)
!768 = !DILocation(line: 281, column: 5, scope: !756, atomGroup: 184, atomRank: 1)
!769 = !DILocation(line: 281, column: 19, scope: !766, atomGroup: 2, atomRank: 1)
!770 = !DILocation(line: 281, column: 5, scope: !756)
!771 = !DILocation(line: 0, scope: !411, inlinedAt: !763)
!772 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !763, atomGroup: 1, atomRank: 2)
!773 = !DILocation(line: 282, column: 36, scope: !764)
!774 = !DILocation(line: 282, column: 42, scope: !764, atomGroup: 4, atomRank: 2)
!775 = !DILocation(line: 282, column: 42, scope: !764, atomGroup: 4, atomRank: 1)
!776 = !DILocation(line: 281, column: 40, scope: !766, atomGroup: 6, atomRank: 2)
!777 = !DILocation(line: 281, column: 5, scope: !756, atomGroup: 3, atomRank: 1)
!778 = distinct !{!778, !770, !779}
!779 = !DILocation(line: 285, column: 5, scope: !756)
!780 = !DILocation(line: 287, column: 1, scope: !756, atomGroup: 9, atomRank: 1)
!781 = distinct !DISubprogram(name: "BtlMember_SetActiveIndex", scope: !41, file: !41, line: 290, type: !782, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !784, keyInstructions: true)
!782 = !DISubroutineType(types: !783)
!783 = !{null, !44, !11}
!784 = !{!785, !786}
!785 = !DILocalVariable(name: "chr", arg: 1, scope: !781, file: !41, line: 290, type: !44)
!786 = !DILocalVariable(name: "n", arg: 2, scope: !781, file: !41, line: 290, type: !11)
!787 = !DILocation(line: 0, scope: !781)
!788 = !DILocation(line: 291, column: 10, scope: !781)
!789 = !DILocation(line: 291, column: 17, scope: !781, atomGroup: 1, atomRank: 1)
!790 = !DILocation(line: 292, column: 1, scope: !781, atomGroup: 2, atomRank: 1)
!791 = distinct !DISubprogram(name: "BtlMember_CountAlive", scope: !41, file: !41, line: 295, type: !792, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !794, keyInstructions: true)
!792 = !DISubroutineType(types: !793)
!793 = !{!11, !44}
!794 = !{!795, !796, !797}
!795 = !DILocalVariable(name: "chr", arg: 1, scope: !791, file: !41, line: 295, type: !44)
!796 = !DILocalVariable(name: "n", scope: !791, file: !41, line: 296, type: !11)
!797 = !DILocalVariable(name: "i", scope: !791, file: !41, line: 297, type: !11)
!798 = !DILocation(line: 0, scope: !791)
!799 = !DILocation(line: 299, column: 19, scope: !800, atomGroup: 185, atomRank: 1)
!800 = distinct !DILexicalBlock(scope: !791, file: !41, line: 299, column: 5)
!801 = !DILocation(line: 299, column: 5, scope: !791, atomGroup: 186, atomRank: 1)
!802 = !DILocation(line: 299, column: 19, scope: !800, atomGroup: 3, atomRank: 1)
!803 = !DILocation(line: 299, column: 5, scope: !791)
!804 = !DILocation(line: 0, scope: !411, inlinedAt: !805)
!805 = distinct !DILocation(line: 300, column: 13, scope: !806)
!806 = distinct !DILexicalBlock(scope: !807, file: !41, line: 300, column: 13)
!807 = distinct !DILexicalBlock(scope: !800, file: !41, line: 299, column: 44)
!808 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !805, atomGroup: 1, atomRank: 2)
!809 = !DILocation(line: 300, column: 36, scope: !806)
!810 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 5, atomRank: 2)
!811 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 5, atomRank: 1)
!812 = !DILocation(line: 0, scope: !286, inlinedAt: !813)
!813 = distinct !DILocation(line: 301, column: 17, scope: !814)
!814 = distinct !DILexicalBlock(scope: !815, file: !41, line: 301, column: 17)
!815 = distinct !DILexicalBlock(scope: !806, file: !41, line: 300, column: 50)
!816 = !DILocation(line: 0, scope: !411, inlinedAt: !817)
!817 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !813)
!818 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !813, atomGroup: 1, atomRank: 2)
!819 = !DILocation(line: 301, column: 45, scope: !814)
!820 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 6, atomRank: 2)
!821 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 6, atomRank: 1)
!822 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !805, atomGroup: 264, atomRank: 2)
!823 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 265, atomRank: 2)
!824 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 265, atomRank: 1)
!825 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !813, atomGroup: 266, atomRank: 2)
!826 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 267, atomRank: 2)
!827 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 267, atomRank: 1)
!828 = !DILocation(line: 299, column: 40, scope: !800, atomGroup: 268, atomRank: 2)
!829 = !DILocation(line: 299, column: 5, scope: !791, atomGroup: 270, atomRank: 1)
!830 = distinct !{!830, !803, !831}
!831 = !DILocation(line: 305, column: 5, scope: !791)
!832 = !DILocation(line: 300, column: 44, scope: !806)
!833 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !805, atomGroup: 257, atomRank: 2)
!834 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 258, atomRank: 2)
!835 = !DILocation(line: 300, column: 44, scope: !806, atomGroup: 258, atomRank: 1)
!836 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !813, atomGroup: 259, atomRank: 2)
!837 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 260, atomRank: 2)
!838 = !DILocation(line: 301, column: 52, scope: !814, atomGroup: 260, atomRank: 1)
!839 = !DILocation(line: 306, column: 5, scope: !791, atomGroup: 11, atomRank: 1)
!840 = distinct !DISubprogram(name: "BtlMember_GetActiveIndex", scope: !41, file: !41, line: 310, type: !792, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !841, keyInstructions: true)
!841 = !{!842}
!842 = !DILocalVariable(name: "chr", arg: 1, scope: !840, file: !41, line: 310, type: !44)
!843 = !DILocation(line: 0, scope: !840)
!844 = !DILocation(line: 311, column: 17, scope: !840)
!845 = !DILocation(line: 311, column: 17, scope: !840, atomGroup: 1, atomRank: 2)
!846 = !DILocation(line: 311, column: 5, scope: !840, atomGroup: 1, atomRank: 1)
!847 = distinct !DISubprogram(name: "BtlMember_GetSwitchTarget", scope: !41, file: !41, line: 315, type: !792, scopeLine: 315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !848, keyInstructions: true)
!848 = !{!849}
!849 = !DILocalVariable(name: "chr", arg: 1, scope: !847, file: !41, line: 315, type: !44)
!850 = !DILocation(line: 0, scope: !847)
!851 = !DILocation(line: 316, column: 38, scope: !852)
!852 = distinct !DILexicalBlock(scope: !847, file: !41, line: 316, column: 9)
!853 = !DILocation(line: 0, scope: !286, inlinedAt: !854)
!854 = distinct !DILocation(line: 316, column: 9, scope: !852)
!855 = !DILocation(line: 0, scope: !411, inlinedAt: !856)
!856 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !854)
!857 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !856)
!858 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !856, atomGroup: 1, atomRank: 2)
!859 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !854, atomGroup: 1, atomRank: 2)
!860 = !DILocation(line: 316, column: 53, scope: !852)
!861 = !DILocation(line: 316, column: 60, scope: !852, atomGroup: 1, atomRank: 2)
!862 = !DILocation(line: 316, column: 60, scope: !852, atomGroup: 1, atomRank: 1)
!863 = !DILocalVariable(name: "chr", arg: 1, scope: !864, file: !41, line: 339, type: !44)
!864 = distinct !DISubprogram(name: "BtlMember_NextSwitchTarget", scope: !41, file: !41, line: 339, type: !42, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !865, keyInstructions: true)
!865 = !{!863, !866, !867}
!866 = !DILocalVariable(name: "i", scope: !864, file: !41, line: 340, type: !11)
!867 = !DILocalVariable(name: "n", scope: !864, file: !41, line: 341, type: !11)
!868 = !DILocation(line: 0, scope: !864, inlinedAt: !869)
!869 = distinct !DILocation(line: 317, column: 9, scope: !870)
!870 = distinct !DILexicalBlock(scope: !852, file: !41, line: 316, column: 66)
!871 = !DILocation(line: 346, column: 26, scope: !872, inlinedAt: !869)
!872 = distinct !DILexicalBlock(scope: !864, file: !41, line: 346, column: 5)
!873 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !869, atomGroup: 187, atomRank: 1)
!874 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !869, atomGroup: 188, atomRank: 1)
!875 = !DILocation(line: 347, column: 19, scope: !876, inlinedAt: !869)
!876 = distinct !DILexicalBlock(scope: !872, file: !41, line: 346, column: 44)
!877 = !DILocation(line: 347, column: 32, scope: !876, inlinedAt: !869)
!878 = !DILocation(line: 347, column: 36, scope: !876, inlinedAt: !869)
!879 = !DILocation(line: 347, column: 41, scope: !876, inlinedAt: !869, atomGroup: 4, atomRank: 2)
!880 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !869)
!881 = distinct !DILexicalBlock(scope: !876, file: !41, line: 349, column: 13)
!882 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !869, atomGroup: 5, atomRank: 2)
!883 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !869, atomGroup: 5, atomRank: 1)
!884 = !DILocation(line: 353, column: 23, scope: !885, inlinedAt: !869)
!885 = distinct !DILexicalBlock(scope: !876, file: !41, line: 353, column: 13)
!886 = !DILocation(line: 353, column: 15, scope: !885, inlinedAt: !869, atomGroup: 7, atomRank: 2)
!887 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !869, atomGroup: 7, atomRank: 1)
!888 = !DILocation(line: 0, scope: !286, inlinedAt: !889)
!889 = distinct !DILocation(line: 353, column: 33, scope: !885, inlinedAt: !869)
!890 = !DILocation(line: 0, scope: !411, inlinedAt: !891)
!891 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !889)
!892 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !891)
!893 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !891, atomGroup: 1, atomRank: 2)
!894 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !889, atomGroup: 1, atomRank: 2)
!895 = !DILocation(line: 353, column: 61, scope: !885, inlinedAt: !869)
!896 = !DILocation(line: 353, column: 68, scope: !885, inlinedAt: !869, atomGroup: 8, atomRank: 2)
!897 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !869, atomGroup: 8, atomRank: 1)
!898 = !DILocation(line: 354, column: 31, scope: !899, inlinedAt: !869, atomGroup: 9, atomRank: 1)
!899 = distinct !DILexicalBlock(scope: !885, file: !41, line: 353, column: 73)
!900 = !DILocation(line: 355, column: 13, scope: !899, inlinedAt: !869, atomGroup: 10, atomRank: 1)
!901 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !869, atomGroup: 2, atomRank: 1)
!902 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !869, atomGroup: 3, atomRank: 1)
!903 = distinct !{!903, !904, !905}
!904 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !869)
!905 = !DILocation(line: 357, column: 5, scope: !864, inlinedAt: !869)
!906 = !DILocation(line: 322, column: 41, scope: !907)
!907 = distinct !DILexicalBlock(scope: !908, file: !41, line: 322, column: 11)
!908 = distinct !DILexicalBlock(scope: !847, file: !41, line: 321, column: 5)
!909 = !DILocation(line: 322, column: 11, scope: !907)
!910 = !DILocation(line: 322, column: 11, scope: !907, atomGroup: 2, atomRank: 2)
!911 = !DILocation(line: 322, column: 11, scope: !907, atomGroup: 2, atomRank: 1)
!912 = !DILocation(line: 0, scope: !864, inlinedAt: !913)
!913 = distinct !DILocation(line: 323, column: 11, scope: !914)
!914 = distinct !DILexicalBlock(scope: !907, file: !41, line: 322, column: 56)
!915 = !DILocation(line: 346, column: 26, scope: !872, inlinedAt: !913)
!916 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !913, atomGroup: 187, atomRank: 1)
!917 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !913, atomGroup: 188, atomRank: 1)
!918 = !DILocation(line: 347, column: 19, scope: !876, inlinedAt: !913)
!919 = !DILocation(line: 347, column: 32, scope: !876, inlinedAt: !913)
!920 = !DILocation(line: 347, column: 36, scope: !876, inlinedAt: !913)
!921 = !DILocation(line: 347, column: 41, scope: !876, inlinedAt: !913, atomGroup: 4, atomRank: 2)
!922 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !913)
!923 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !913, atomGroup: 5, atomRank: 2)
!924 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !913, atomGroup: 5, atomRank: 1)
!925 = !DILocation(line: 353, column: 23, scope: !885, inlinedAt: !913)
!926 = !DILocation(line: 353, column: 15, scope: !885, inlinedAt: !913, atomGroup: 7, atomRank: 2)
!927 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !913, atomGroup: 7, atomRank: 1)
!928 = !DILocation(line: 0, scope: !286, inlinedAt: !929)
!929 = distinct !DILocation(line: 353, column: 33, scope: !885, inlinedAt: !913)
!930 = !DILocation(line: 0, scope: !411, inlinedAt: !931)
!931 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !929)
!932 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !931)
!933 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !931, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !929, atomGroup: 1, atomRank: 2)
!935 = !DILocation(line: 353, column: 61, scope: !885, inlinedAt: !913)
!936 = !DILocation(line: 353, column: 68, scope: !885, inlinedAt: !913, atomGroup: 8, atomRank: 2)
!937 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !913, atomGroup: 8, atomRank: 1)
!938 = !DILocation(line: 354, column: 31, scope: !899, inlinedAt: !913, atomGroup: 9, atomRank: 1)
!939 = !DILocation(line: 355, column: 13, scope: !899, inlinedAt: !913, atomGroup: 10, atomRank: 1)
!940 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !913, atomGroup: 2, atomRank: 1)
!941 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !913, atomGroup: 3, atomRank: 1)
!942 = distinct !{!942, !943, !944}
!943 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !913)
!944 = !DILocation(line: 357, column: 5, scope: !864, inlinedAt: !913)
!945 = !DILocation(line: 326, column: 14, scope: !946)
!946 = distinct !DILexicalBlock(scope: !847, file: !41, line: 326, column: 9)
!947 = !DILocation(line: 326, column: 35, scope: !946)
!948 = !DILocation(line: 326, column: 27, scope: !946, atomGroup: 3, atomRank: 2)
!949 = !DILocation(line: 326, column: 27, scope: !946, atomGroup: 3, atomRank: 1)
!950 = !DILocation(line: 0, scope: !864, inlinedAt: !951)
!951 = distinct !DILocation(line: 327, column: 9, scope: !952)
!952 = distinct !DILexicalBlock(scope: !946, file: !41, line: 326, column: 43)
!953 = !DILocation(line: 346, column: 26, scope: !872, inlinedAt: !951)
!954 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !951, atomGroup: 187, atomRank: 1)
!955 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !951, atomGroup: 188, atomRank: 1)
!956 = !DILocation(line: 347, column: 19, scope: !876, inlinedAt: !951)
!957 = !DILocation(line: 347, column: 32, scope: !876, inlinedAt: !951)
!958 = !DILocation(line: 347, column: 36, scope: !876, inlinedAt: !951)
!959 = !DILocation(line: 347, column: 41, scope: !876, inlinedAt: !951, atomGroup: 4, atomRank: 2)
!960 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !951)
!961 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !951, atomGroup: 5, atomRank: 2)
!962 = !DILocation(line: 349, column: 13, scope: !881, inlinedAt: !951, atomGroup: 5, atomRank: 1)
!963 = !DILocation(line: 353, column: 23, scope: !885, inlinedAt: !951)
!964 = !DILocation(line: 353, column: 15, scope: !885, inlinedAt: !951, atomGroup: 7, atomRank: 2)
!965 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !951, atomGroup: 7, atomRank: 1)
!966 = !DILocation(line: 0, scope: !286, inlinedAt: !967)
!967 = distinct !DILocation(line: 353, column: 33, scope: !885, inlinedAt: !951)
!968 = !DILocation(line: 0, scope: !411, inlinedAt: !969)
!969 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !967)
!970 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !969)
!971 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !969, atomGroup: 1, atomRank: 2)
!972 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !967, atomGroup: 1, atomRank: 2)
!973 = !DILocation(line: 353, column: 61, scope: !885, inlinedAt: !951)
!974 = !DILocation(line: 353, column: 68, scope: !885, inlinedAt: !951, atomGroup: 8, atomRank: 2)
!975 = !DILocation(line: 353, column: 30, scope: !885, inlinedAt: !951, atomGroup: 8, atomRank: 1)
!976 = !DILocation(line: 354, column: 31, scope: !899, inlinedAt: !951, atomGroup: 9, atomRank: 1)
!977 = !DILocation(line: 355, column: 13, scope: !899, inlinedAt: !951, atomGroup: 10, atomRank: 1)
!978 = !DILocation(line: 346, column: 19, scope: !872, inlinedAt: !951, atomGroup: 2, atomRank: 1)
!979 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !951, atomGroup: 3, atomRank: 1)
!980 = distinct !{!980, !981, !982}
!981 = !DILocation(line: 346, column: 5, scope: !864, inlinedAt: !951)
!982 = !DILocation(line: 357, column: 5, scope: !864, inlinedAt: !951)
!983 = !DILocation(line: 329, column: 17, scope: !847, atomGroup: 4, atomRank: 2)
!984 = !DILocation(line: 329, column: 5, scope: !847, atomGroup: 4, atomRank: 1)
!985 = !DILocation(line: 0, scope: !864)
!986 = !DILocation(line: 346, column: 26, scope: !872)
!987 = !DILocation(line: 346, column: 19, scope: !872, atomGroup: 187, atomRank: 1)
!988 = !DILocation(line: 346, column: 5, scope: !864, atomGroup: 188, atomRank: 1)
!989 = !DILocation(line: 347, column: 19, scope: !876)
!990 = !DILocation(line: 347, column: 32, scope: !876)
!991 = !DILocation(line: 347, column: 36, scope: !876)
!992 = !DILocation(line: 347, column: 41, scope: !876, atomGroup: 4, atomRank: 2)
!993 = !DILocation(line: 349, column: 13, scope: !881)
!994 = !DILocation(line: 349, column: 13, scope: !881, atomGroup: 5, atomRank: 2)
!995 = !DILocation(line: 349, column: 13, scope: !881, atomGroup: 5, atomRank: 1)
!996 = !DILocation(line: 353, column: 23, scope: !885)
!997 = !DILocation(line: 353, column: 15, scope: !885, atomGroup: 7, atomRank: 2)
!998 = !DILocation(line: 353, column: 30, scope: !885, atomGroup: 7, atomRank: 1)
!999 = !DILocation(line: 0, scope: !286, inlinedAt: !1000)
!1000 = distinct !DILocation(line: 353, column: 33, scope: !885)
!1001 = !DILocation(line: 0, scope: !411, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !1000)
!1003 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1002)
!1004 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1002, atomGroup: 1, atomRank: 2)
!1005 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1000, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 353, column: 61, scope: !885)
!1007 = !DILocation(line: 353, column: 68, scope: !885, atomGroup: 8, atomRank: 2)
!1008 = !DILocation(line: 353, column: 30, scope: !885, atomGroup: 8, atomRank: 1)
!1009 = !DILocation(line: 354, column: 31, scope: !899, atomGroup: 9, atomRank: 1)
!1010 = !DILocation(line: 355, column: 13, scope: !899, atomGroup: 10, atomRank: 1)
!1011 = !DILocation(line: 346, column: 19, scope: !872, atomGroup: 2, atomRank: 1)
!1012 = !DILocation(line: 346, column: 5, scope: !864, atomGroup: 3, atomRank: 1)
!1013 = distinct !{!1013, !1014, !1015}
!1014 = !DILocation(line: 346, column: 5, scope: !864)
!1015 = !DILocation(line: 357, column: 5, scope: !864)
!1016 = !DILocation(line: 358, column: 1, scope: !864, atomGroup: 13, atomRank: 1)
!1017 = !DISubprogram(name: "Port_IsFusionMirror", scope: !41, file: !41, line: 321, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DISubroutineType(types: !1019)
!1019 = !{!13, !1020, !13}
!1020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1021, size: 64)
!1021 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1022 = distinct !DISubprogram(name: "BtlMember_SetSwitchTarget", scope: !41, file: !41, line: 333, type: !700, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1023, keyInstructions: true)
!1023 = !{!1024, !1025}
!1024 = !DILocalVariable(name: "chr", arg: 1, scope: !1022, file: !41, line: 333, type: !44)
!1025 = !DILocalVariable(name: "n", arg: 2, scope: !1022, file: !41, line: 333, type: !11)
!1026 = !DILocation(line: 0, scope: !1022)
!1027 = !DILocation(line: 334, column: 10, scope: !1022)
!1028 = !DILocation(line: 334, column: 23, scope: !1022, atomGroup: 1, atomRank: 1)
!1029 = !DILocation(line: 335, column: 17, scope: !1022)
!1030 = !DILocation(line: 335, column: 14, scope: !1022, atomGroup: 2, atomRank: 3)
!1031 = !DILocation(line: 335, column: 14, scope: !1022, atomGroup: 2, atomRank: 2)
!1032 = !DILocation(line: 335, column: 5, scope: !1022, atomGroup: 2, atomRank: 1)
!1033 = distinct !DISubprogram(name: "BtlMember_PrevSwitchTarget", scope: !41, file: !41, line: 361, type: !42, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1034, keyInstructions: true)
!1034 = !{!1035, !1036, !1037}
!1035 = !DILocalVariable(name: "chr", arg: 1, scope: !1033, file: !41, line: 361, type: !44)
!1036 = !DILocalVariable(name: "i", scope: !1033, file: !41, line: 362, type: !11)
!1037 = !DILocalVariable(name: "n", scope: !1033, file: !41, line: 363, type: !11)
!1038 = !DILocation(line: 0, scope: !1033)
!1039 = !DILocation(line: 368, column: 19, scope: !1033)
!1040 = !DILocation(line: 368, column: 38, scope: !1041, atomGroup: 190, atomRank: 1)
!1041 = distinct !DILexicalBlock(scope: !1033, file: !41, line: 368, column: 5)
!1042 = !DILocation(line: 368, column: 5, scope: !1033, atomGroup: 191, atomRank: 1)
!1043 = !DILocation(line: 368, scope: !1033, atomGroup: 1, atomRank: 2)
!1044 = !DILocation(line: 369, column: 19, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1041, file: !41, line: 368, column: 49)
!1046 = !DILocation(line: 369, column: 32, scope: !1045)
!1047 = !DILocation(line: 369, column: 44, scope: !1045)
!1048 = !DILocation(line: 369, column: 37, scope: !1045, atomGroup: 4, atomRank: 2)
!1049 = !DILocation(line: 371, column: 13, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1045, file: !41, line: 371, column: 13)
!1051 = !DILocation(line: 371, column: 13, scope: !1050, atomGroup: 5, atomRank: 2)
!1052 = !DILocation(line: 371, column: 13, scope: !1050, atomGroup: 5, atomRank: 1)
!1053 = !DILocation(line: 375, column: 23, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !1045, file: !41, line: 375, column: 13)
!1055 = !DILocation(line: 375, column: 15, scope: !1054, atomGroup: 7, atomRank: 2)
!1056 = !DILocation(line: 375, column: 30, scope: !1054, atomGroup: 7, atomRank: 1)
!1057 = !DILocation(line: 0, scope: !286, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 375, column: 33, scope: !1054)
!1059 = !DILocation(line: 0, scope: !411, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !1058)
!1061 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1060)
!1062 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1060, atomGroup: 1, atomRank: 2)
!1063 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1058, atomGroup: 1, atomRank: 2)
!1064 = !DILocation(line: 375, column: 61, scope: !1054)
!1065 = !DILocation(line: 375, column: 68, scope: !1054, atomGroup: 8, atomRank: 2)
!1066 = !DILocation(line: 375, column: 30, scope: !1054, atomGroup: 8, atomRank: 1)
!1067 = !DILocation(line: 376, column: 31, scope: !1068, atomGroup: 9, atomRank: 1)
!1068 = distinct !DILexicalBlock(scope: !1054, file: !41, line: 375, column: 73)
!1069 = !DILocation(line: 377, column: 13, scope: !1068, atomGroup: 10, atomRank: 1)
!1070 = !DILocation(line: 368, column: 38, scope: !1041, atomGroup: 2, atomRank: 1)
!1071 = !DILocation(line: 368, column: 5, scope: !1033, atomGroup: 3, atomRank: 1)
!1072 = distinct !{!1072, !1073, !1074}
!1073 = !DILocation(line: 368, column: 5, scope: !1033)
!1074 = !DILocation(line: 379, column: 5, scope: !1033)
!1075 = !DILocation(line: 380, column: 1, scope: !1033, atomGroup: 13, atomRank: 1)
!1076 = distinct !DISubprogram(name: "BtlMember_Damage", scope: !41, file: !41, line: 575, type: !455, scopeLine: 575, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1077, keyInstructions: true)
!1077 = !{!1078, !1079, !1080}
!1078 = !DILocalVariable(name: "chr", arg: 1, scope: !1076, file: !41, line: 575, type: !44)
!1079 = !DILocalVariable(name: "amount", arg: 2, scope: !1076, file: !41, line: 575, type: !11)
!1080 = !DILocalVariable(name: "flags", arg: 3, scope: !1076, file: !41, line: 575, type: !11)
!1081 = !DILocation(line: 0, scope: !1076)
!1082 = !DILocation(line: 575, column: 72, scope: !1076, atomGroup: 1, atomRank: 2)
!1083 = !DILocation(line: 575, column: 65, scope: !1076, atomGroup: 1, atomRank: 1)
!1084 = distinct !DISubprogram(name: "damage_from", scope: !41, file: !41, line: 393, type: !1085, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1087, keyInstructions: true)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!11, !44, !11, !11, !13, !13, !13}
!1087 = !{!1088, !1089, !1090, !1091, !1092, !1093, !1094, !1096, !1097, !1098, !1099, !1102, !1105, !1108, !1109, !1111, !1112, !1116, !1117, !1120, !1123}
!1088 = !DILocalVariable(name: "chr", arg: 1, scope: !1084, file: !41, line: 393, type: !44)
!1089 = !DILocalVariable(name: "amount", arg: 2, scope: !1084, file: !41, line: 393, type: !11)
!1090 = !DILocalVariable(name: "flags", arg: 3, scope: !1084, file: !41, line: 393, type: !11)
!1091 = !DILocalVariable(name: "owner", arg: 4, scope: !1084, file: !41, line: 393, type: !13)
!1092 = !DILocalVariable(name: "profile", arg: 5, scope: !1084, file: !41, line: 393, type: !13)
!1093 = !DILocalVariable(name: "costume", arg: 6, scope: !1084, file: !41, line: 393, type: !13)
!1094 = !DILocalVariable(name: "combo", scope: !1084, file: !41, line: 402, type: !1095)
!1095 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!1096 = !DILocalVariable(name: "g", scope: !1084, file: !41, line: 403, type: !157)
!1097 = !DILocalVariable(name: "before", scope: !1084, file: !41, line: 404, type: !11)
!1098 = !DILocalVariable(name: "health", scope: !1084, file: !41, line: 406, type: !11)
!1099 = !DILocalVariable(name: "n", scope: !1100, file: !41, line: 414, type: !11)
!1100 = distinct !DILexicalBlock(scope: !1101, file: !41, line: 413, column: 27)
!1101 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 413, column: 9)
!1102 = !DILocalVariable(name: "pct", scope: !1103, file: !41, line: 417, type: !11)
!1103 = distinct !DILexicalBlock(scope: !1104, file: !41, line: 416, column: 20)
!1104 = distinct !DILexicalBlock(scope: !1100, file: !41, line: 416, column: 13)
!1105 = !DILocalVariable(name: "second", scope: !1106, file: !41, line: 426, type: !11)
!1106 = distinct !DILexicalBlock(scope: !1107, file: !41, line: 425, column: 25)
!1107 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 425, column: 9)
!1108 = !DILocalVariable(name: "v", scope: !1106, file: !41, line: 427, type: !11)
!1109 = !DILocalVariable(name: "__r2l1", scope: !1110, file: !41, line: 427, type: !18)
!1110 = distinct !DILexicalBlock(scope: !1106, file: !41, line: 427, column: 18)
!1111 = !DILocalVariable(name: "__r2l2", scope: !1110, file: !41, line: 427, type: !11)
!1112 = !DILocalVariable(name: "__r2l3", scope: !1113, file: !41, line: 438, type: !18)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !41, line: 438, column: 18)
!1114 = distinct !DILexicalBlock(scope: !1115, file: !41, line: 437, column: 21)
!1115 = distinct !DILexicalBlock(scope: !1106, file: !41, line: 437, column: 13)
!1116 = !DILocalVariable(name: "__r2l4", scope: !1113, file: !41, line: 438, type: !11)
!1117 = !DILocalVariable(name: "r", scope: !1118, file: !41, line: 470, type: !11)
!1118 = distinct !DILexicalBlock(scope: !1119, file: !41, line: 469, column: 41)
!1119 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 469, column: 9)
!1120 = !DILocalVariable(name: "lethalLimit", scope: !1121, file: !41, line: 499, type: !11)
!1121 = distinct !DILexicalBlock(scope: !1122, file: !41, line: 498, column: 24)
!1122 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 498, column: 9)
!1123 = !DILocalVariable(name: "other", scope: !1124, file: !41, line: 538, type: !11)
!1124 = distinct !DILexicalBlock(scope: !1125, file: !41, line: 537, column: 36)
!1125 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 537, column: 9)
!1126 = !DILocation(line: 0, scope: !1084)
!1127 = !DILocation(line: 394, column: 53, scope: !1128, atomGroup: 1, atomRank: 2)
!1128 = distinct !DILexicalBlock(scope: !1129, file: !41, line: 394, column: 47)
!1129 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 394, column: 2)
!1130 = !DILocation(line: 394, column: 55, scope: !1128, atomGroup: 1, atomRank: 1)
!1131 = !DILocation(line: 394, column: 99, scope: !1128)
!1132 = !DILocation(line: 394, column: 67, scope: !1128)
!1133 = !DILocation(line: 394, column: 104, scope: !1128, atomGroup: 3, atomRank: 2)
!1134 = !DILocation(line: 394, column: 65, scope: !1128, atomGroup: 3, atomRank: 1)
!1135 = !DILocation(line: 396, column: 72, scope: !1136)
!1136 = distinct !DILexicalBlock(scope: !1137, file: !41, line: 396, column: 46)
!1137 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 396, column: 5)
!1138 = !DILocation(line: 396, column: 46, scope: !1136)
!1139 = !DILocation(line: 396, column: 46, scope: !1136, atomGroup: 5, atomRank: 2)
!1140 = !DILocation(line: 396, column: 46, scope: !1136, atomGroup: 5, atomRank: 1)
!1141 = !DILocation(line: 399, column: 86, scope: !1142)
!1142 = distinct !DILexicalBlock(scope: !1143, file: !41, line: 399, column: 55)
!1143 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 399, column: 5)
!1144 = !DILocation(line: 399, column: 55, scope: !1142)
!1145 = !DILocation(line: 399, column: 55, scope: !1142, atomGroup: 7, atomRank: 2)
!1146 = !DILocation(line: 399, column: 55, scope: !1142, atomGroup: 7, atomRank: 1)
!1147 = !DILocation(line: 402, column: 51, scope: !1084, atomGroup: 9, atomRank: 3)
!1148 = !DILocation(line: 402, column: 45, scope: !1084, atomGroup: 9, atomRank: 2)
!1149 = !DILocation(line: 0, scope: !737, inlinedAt: !1150)
!1150 = distinct !DILocation(line: 403, column: 41, scope: !1084)
!1151 = !DILocation(line: 0, scope: !657, inlinedAt: !1152)
!1152 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1150)
!1153 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1152)
!1154 = !DILocation(line: 0, scope: !411, inlinedAt: !1155)
!1155 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1152)
!1156 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1155)
!1157 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1155, atomGroup: 1, atomRank: 2)
!1158 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1150, atomGroup: 1, atomRank: 2)
!1159 = !DILocation(line: 403, column: 41, scope: !1084, atomGroup: 10, atomRank: 2)
!1160 = !DILocation(line: 404, column: 21, scope: !1084, atomGroup: 11, atomRank: 2)
!1161 = !DILocation(line: 408, column: 17, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 408, column: 9)
!1163 = !DILocation(line: 408, column: 17, scope: !1162, atomGroup: 12, atomRank: 2)
!1164 = !DILocation(line: 408, column: 9, scope: !1162, atomGroup: 12, atomRank: 1)
!1165 = !DILocation(line: 409, column: 30, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !41, line: 409, column: 13)
!1167 = distinct !DILexicalBlock(scope: !1162, file: !41, line: 408, column: 26)
!1168 = !DILocation(line: 409, column: 13, scope: !1166)
!1169 = !DILocation(line: 409, column: 50, scope: !1166)
!1170 = !DILocation(line: 409, column: 50, scope: !1166, atomGroup: 13, atomRank: 2)
!1171 = !DILocation(line: 409, column: 50, scope: !1166, atomGroup: 13, atomRank: 1)
!1172 = !DILocation(line: 410, column: 20, scope: !1173, atomGroup: 14, atomRank: 2)
!1173 = distinct !DILexicalBlock(scope: !1166, file: !41, line: 409, column: 59)
!1174 = !DILocation(line: 411, column: 9, scope: !1173)
!1175 = !DILocation(line: 413, column: 17, scope: !1101)
!1176 = !DILocation(line: 413, column: 17, scope: !1101, atomGroup: 15, atomRank: 2)
!1177 = !DILocation(line: 413, column: 9, scope: !1101, atomGroup: 15, atomRank: 1)
!1178 = !DILocation(line: 414, column: 24, scope: !1100)
!1179 = !DILocation(line: 0, scope: !1100)
!1180 = !DILocation(line: 416, column: 15, scope: !1104, atomGroup: 17, atomRank: 2)
!1181 = !DILocation(line: 416, column: 15, scope: !1104, atomGroup: 17, atomRank: 1)
!1182 = !DILocation(line: 414, column: 29, scope: !1100, atomGroup: 16, atomRank: 2)
!1183 = !DILocation(line: 417, column: 24, scope: !1103, atomGroup: 19, atomRank: 2)
!1184 = !DILocation(line: 417, column: 23, scope: !1103, atomGroup: 19, atomRank: 1)
!1185 = !DILocation(line: 0, scope: !1103)
!1186 = !DILocation(line: 419, column: 17, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1103, file: !41, line: 419, column: 17)
!1188 = !DILocation(line: 419, column: 17, scope: !1187, atomGroup: 20, atomRank: 2)
!1189 = !DILocation(line: 419, column: 17, scope: !1187, atomGroup: 20, atomRank: 1)
!1190 = !DILocalVariable(name: "a", arg: 1, scope: !1191, file: !1192, line: 7, type: !13)
!1191 = distinct !DISubprogram(name: "MD_MulDiv", scope: !1192, file: !1192, line: 7, type: !634, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1193, keyInstructions: true)
!1192 = !DIFile(filename: "port/include/mod_damage_safe.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1193 = !{!1190, !1194, !1195}
!1194 = !DILocalVariable(name: "b", arg: 2, scope: !1191, file: !1192, line: 7, type: !13)
!1195 = !DILocalVariable(name: "divisor", arg: 3, scope: !1191, file: !1192, line: 7, type: !13)
!1196 = !DILocation(line: 0, scope: !1191, inlinedAt: !1197)
!1197 = distinct !DILocation(line: 422, column: 22, scope: !1103)
!1198 = !DILocation(line: 7, column: 71, scope: !1191, inlinedAt: !1197)
!1199 = !DILocation(line: 7, column: 84, scope: !1191, inlinedAt: !1197)
!1200 = !DILocation(line: 7, column: 83, scope: !1191, inlinedAt: !1197)
!1201 = !DILocation(line: 7, column: 85, scope: !1191, inlinedAt: !1197)
!1202 = !DILocalVariable(name: "v", arg: 1, scope: !1203, file: !1192, line: 5, type: !35)
!1203 = distinct !DISubprogram(name: "MD_Clamp", scope: !1192, file: !1192, line: 5, type: !1204, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1206, keyInstructions: true)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!13, !35}
!1206 = !{!1202}
!1207 = !DILocation(line: 0, scope: !1203, inlinedAt: !1208)
!1208 = distinct !DILocation(line: 7, column: 62, scope: !1191, inlinedAt: !1197)
!1209 = !DILocation(line: 5, column: 41, scope: !1203, inlinedAt: !1208, atomGroup: 2, atomRank: 1)
!1210 = !DILocation(line: 423, column: 9, scope: !1103)
!1211 = !DILocation(line: 425, column: 17, scope: !1107)
!1212 = !DILocation(line: 425, column: 17, scope: !1107, atomGroup: 24, atomRank: 2)
!1213 = !DILocation(line: 425, column: 9, scope: !1107, atomGroup: 24, atomRank: 1)
!1214 = !DILocation(line: 0, scope: !1106)
!1215 = !DILocation(line: 427, column: 42, scope: !1110, atomGroup: 27, atomRank: 2)
!1216 = !DILocation(line: 0, scope: !1110)
!1217 = !DILocalVariable(name: "value", arg: 1, scope: !1218, file: !1192, line: 9, type: !13)
!1218 = distinct !DISubprogram(name: "MD_FloatScale", scope: !1192, file: !1192, line: 9, type: !1219, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1221, keyInstructions: true)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{!13, !13, !19}
!1221 = !{!1217, !1222, !1223}
!1222 = !DILocalVariable(name: "scale", arg: 2, scope: !1218, file: !1192, line: 9, type: !19)
!1223 = !DILocalVariable(name: "product", scope: !1218, file: !1192, line: 9, type: !19)
!1224 = !DILocation(line: 0, scope: !1218, inlinedAt: !1225)
!1225 = distinct !DILocation(line: 427, column: 109, scope: !1110)
!1226 = !DILocation(line: 9, column: 63, scope: !1218, inlinedAt: !1225)
!1227 = !DILocation(line: 9, column: 68, scope: !1218, inlinedAt: !1225, atomGroup: 1, atomRank: 2)
!1228 = !DILocalVariable(name: "v", arg: 1, scope: !1229, file: !1192, line: 8, type: !36)
!1229 = distinct !DISubprogram(name: "MD_FromDouble", scope: !1192, file: !1192, line: 8, type: !1230, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1232, keyInstructions: true)
!1230 = !DISubroutineType(types: !1231)
!1231 = !{!13, !36}
!1232 = !{!1228}
!1233 = !DILocation(line: 0, scope: !1229, inlinedAt: !1234)
!1234 = distinct !DILocation(line: 9, column: 82, scope: !1218, inlinedAt: !1225)
!1235 = !DILocation(line: 8, column: 40, scope: !1236, inlinedAt: !1234, atomGroup: 1, atomRank: 2)
!1236 = distinct !DILexicalBlock(scope: !1229, file: !1192, line: 8, column: 39)
!1237 = !DILocation(line: 8, column: 40, scope: !1236, inlinedAt: !1234, atomGroup: 1, atomRank: 1)
!1238 = !DILocation(line: 9, column: 96, scope: !1218, inlinedAt: !1225)
!1239 = !DILocation(line: 8, column: 61, scope: !1229, inlinedAt: !1234, atomGroup: 4, atomRank: 2)
!1240 = !DILocation(line: 8, column: 60, scope: !1229, inlinedAt: !1234, atomGroup: 4, atomRank: 1)
!1241 = !DILocation(line: 8, column: 53, scope: !1229, inlinedAt: !1234, atomGroup: 3, atomRank: 1)
!1242 = !DILocation(line: 8, scope: !1229, inlinedAt: !1234, atomGroup: 2, atomRank: 1)
!1243 = !DILocation(line: 429, column: 15, scope: !1244, atomGroup: 29, atomRank: 2)
!1244 = distinct !DILexicalBlock(scope: !1106, file: !41, line: 429, column: 13)
!1245 = !DILocation(line: 429, column: 20, scope: !1244, atomGroup: 29, atomRank: 1)
!1246 = !DILocation(line: 434, column: 19, scope: !1247)
!1247 = distinct !DILexicalBlock(scope: !1106, file: !41, line: 434, column: 13)
!1248 = !DILocation(line: 434, column: 19, scope: !1247, atomGroup: 33, atomRank: 2)
!1249 = !DILocation(line: 434, column: 19, scope: !1247, atomGroup: 33, atomRank: 1)
!1250 = !DILocation(line: 435, column: 22, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1247, file: !41, line: 434, column: 32)
!1252 = !DILocation(line: 435, column: 51, scope: !1251, atomGroup: 34, atomRank: 3)
!1253 = !DILocation(line: 437, column: 13, scope: !1115, atomGroup: 35, atomRank: 1)
!1254 = !DILocation(line: 438, column: 42, scope: !1113, atomGroup: 37, atomRank: 2)
!1255 = !DILocation(line: 0, scope: !1113)
!1256 = !DILocation(line: 0, scope: !1218, inlinedAt: !1257)
!1257 = distinct !DILocation(line: 438, column: 98, scope: !1113)
!1258 = !DILocation(line: 9, column: 63, scope: !1218, inlinedAt: !1257)
!1259 = !DILocation(line: 9, column: 68, scope: !1218, inlinedAt: !1257, atomGroup: 1, atomRank: 2)
!1260 = !DILocation(line: 0, scope: !1229, inlinedAt: !1261)
!1261 = distinct !DILocation(line: 9, column: 82, scope: !1218, inlinedAt: !1257)
!1262 = !DILocation(line: 8, column: 40, scope: !1236, inlinedAt: !1261, atomGroup: 1, atomRank: 2)
!1263 = !DILocation(line: 8, column: 40, scope: !1236, inlinedAt: !1261, atomGroup: 1, atomRank: 1)
!1264 = !DILocation(line: 9, column: 96, scope: !1218, inlinedAt: !1257)
!1265 = !DILocation(line: 8, column: 61, scope: !1229, inlinedAt: !1261, atomGroup: 4, atomRank: 2)
!1266 = !DILocation(line: 8, column: 60, scope: !1229, inlinedAt: !1261, atomGroup: 4, atomRank: 1)
!1267 = !DILocation(line: 8, column: 53, scope: !1229, inlinedAt: !1261, atomGroup: 3, atomRank: 1)
!1268 = !DILocation(line: 8, scope: !1229, inlinedAt: !1261, atomGroup: 2, atomRank: 1)
!1269 = !DILocation(line: 447, column: 62, scope: !1270)
!1270 = distinct !DILexicalBlock(scope: !1271, file: !41, line: 447, column: 55)
!1271 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 447, column: 5)
!1272 = !DILocation(line: 447, column: 62, scope: !1270, atomGroup: 43, atomRank: 2)
!1273 = !DILocation(line: 447, column: 55, scope: !1270, atomGroup: 43, atomRank: 1)
!1274 = !DILocation(line: 447, column: 113, scope: !1270)
!1275 = !DILocation(line: 447, column: 77, scope: !1270, atomGroup: 44, atomRank: 2)
!1276 = !DILocation(line: 447, column: 70, scope: !1270)
!1277 = !DILocation(line: 449, column: 15, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 449, column: 9)
!1279 = !DILocation(line: 449, column: 15, scope: !1278, atomGroup: 45, atomRank: 2)
!1280 = !DILocation(line: 311, column: 17, scope: !840, inlinedAt: !1281, atomGroup: 1, atomRank: 2)
!1281 = distinct !DILocation(line: 793, column: 63, scope: !1282, inlinedAt: !1290)
!1282 = distinct !DILexicalBlock(scope: !1283, file: !41, line: 793, column: 13)
!1283 = distinct !DISubprogram(name: "BtlMember_HasAbility", scope: !41, file: !41, line: 792, type: !700, scopeLine: 792, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1284, keyInstructions: true)
!1284 = !{!1285, !1286, !1287, !1288, !1289}
!1285 = !DILocalVariable(name: "chr", arg: 1, scope: !1283, file: !41, line: 792, type: !44)
!1286 = !DILocalVariable(name: "n", arg: 2, scope: !1283, file: !41, line: 792, type: !11)
!1287 = !DILocalVariable(name: "__r2l5", scope: !1282, file: !41, line: 793, type: !11)
!1288 = !DILocalVariable(name: "__r2l6", scope: !1282, file: !41, line: 793, type: !11)
!1289 = !DILocalVariable(name: "__r2l7", scope: !1282, file: !41, line: 793, type: !44)
!1290 = distinct !DILocation(line: 456, column: 9, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 456, column: 9)
!1292 = !DILocation(line: 449, column: 15, scope: !1278, atomGroup: 45, atomRank: 1)
!1293 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1294)
!1294 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !1295)
!1295 = distinct !DILocation(line: 793, column: 123, scope: !1282, inlinedAt: !1290)
!1296 = !DILocation(line: 0, scope: !1283, inlinedAt: !1297)
!1297 = distinct !DILocation(line: 450, column: 13, scope: !1298)
!1298 = distinct !DILexicalBlock(scope: !1299, file: !41, line: 450, column: 13)
!1299 = distinct !DILexicalBlock(scope: !1278, file: !41, line: 449, column: 22)
!1300 = !DILocation(line: 0, scope: !1282, inlinedAt: !1297)
!1301 = !DILocation(line: 0, scope: !840, inlinedAt: !1302)
!1302 = distinct !DILocation(line: 793, column: 63, scope: !1282, inlinedAt: !1297)
!1303 = !DILocation(line: 0, scope: !454, inlinedAt: !1304)
!1304 = distinct !DILocation(line: 793, column: 123, scope: !1282, inlinedAt: !1297)
!1305 = !DILocation(line: 0, scope: !411, inlinedAt: !1306)
!1306 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !1304)
!1307 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !1306)
!1308 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1306)
!1309 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1306, atomGroup: 1, atomRank: 2)
!1310 = !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !1304, atomGroup: 1, atomRank: 2)
!1311 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !1304)
!1312 = !DILocation(line: 450, column: 13, scope: !1298, atomGroup: 46, atomRank: 2)
!1313 = !DILocation(line: 450, column: 13, scope: !1298, atomGroup: 46, atomRank: 1)
!1314 = !DILocation(line: 0, scope: !1283, inlinedAt: !1315)
!1315 = distinct !DILocation(line: 452, column: 20, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1298, file: !41, line: 452, column: 20)
!1317 = !DILocation(line: 0, scope: !1282, inlinedAt: !1315)
!1318 = !DILocation(line: 0, scope: !840, inlinedAt: !1319)
!1319 = distinct !DILocation(line: 793, column: 63, scope: !1282, inlinedAt: !1315)
!1320 = !DILocation(line: 0, scope: !454, inlinedAt: !1321)
!1321 = distinct !DILocation(line: 793, column: 123, scope: !1282, inlinedAt: !1315)
!1322 = !DILocation(line: 0, scope: !411, inlinedAt: !1323)
!1323 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !1321)
!1324 = !DILocation(line: 452, column: 20, scope: !1316, atomGroup: 48, atomRank: 2)
!1325 = !DILocation(line: 452, column: 20, scope: !1316, atomGroup: 48, atomRank: 1)
!1326 = !DILocation(line: 453, column: 20, scope: !1327, atomGroup: 49, atomRank: 2)
!1327 = distinct !DILexicalBlock(scope: !1316, file: !41, line: 452, column: 53)
!1328 = !DILocation(line: 454, column: 9, scope: !1327)
!1329 = !DILocation(line: 0, scope: !1283, inlinedAt: !1290)
!1330 = !DILocation(line: 0, scope: !1282, inlinedAt: !1290)
!1331 = !DILocation(line: 0, scope: !840, inlinedAt: !1281)
!1332 = !DILocation(line: 0, scope: !454, inlinedAt: !1295)
!1333 = !DILocation(line: 0, scope: !411, inlinedAt: !1294)
!1334 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !1294)
!1335 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1294, atomGroup: 1, atomRank: 2)
!1336 = !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !1295, atomGroup: 1, atomRank: 2)
!1337 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !1295)
!1338 = !DILocation(line: 456, column: 9, scope: !1291, atomGroup: 50, atomRank: 2)
!1339 = !DILocation(line: 456, column: 9, scope: !1291, atomGroup: 50, atomRank: 1)
!1340 = !DILocation(line: 460, column: 16, scope: !1341, atomGroup: 53, atomRank: 2)
!1341 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 460, column: 9)
!1342 = !DILocation(line: 460, column: 16, scope: !1341, atomGroup: 53, atomRank: 1)
!1343 = !DILocation(line: 461, column: 21, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1345, file: !41, line: 461, column: 13)
!1345 = distinct !DILexicalBlock(scope: !1341, file: !41, line: 460, column: 22)
!1346 = !DILocation(line: 461, column: 21, scope: !1344, atomGroup: 54, atomRank: 2)
!1347 = !DILocation(line: 461, column: 13, scope: !1344, atomGroup: 54, atomRank: 1)
!1348 = !DILocation(line: 466, column: 10, scope: !1349)
!1349 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 466, column: 9)
!1350 = !DILocation(line: 466, column: 35, scope: !1349, atomGroup: 57, atomRank: 1)
!1351 = !DILocation(line: 469, column: 17, scope: !1119)
!1352 = !DILocation(line: 469, column: 17, scope: !1119, atomGroup: 60, atomRank: 2)
!1353 = !DILocation(line: 469, column: 24, scope: !1119, atomGroup: 60, atomRank: 1)
!1354 = !DILocation(line: 0, scope: !1118)
!1355 = !DILocalVariable(name: "value", arg: 1, scope: !1356, file: !1192, line: 10, type: !13)
!1356 = distinct !DISubprogram(name: "MD_Round10", scope: !1192, file: !1192, line: 10, type: !628, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1357, keyInstructions: true)
!1357 = !{!1355, !1358}
!1358 = !DILocalVariable(name: "rem", scope: !1356, file: !1192, line: 10, type: !13)
!1359 = !DILocation(line: 0, scope: !1356, inlinedAt: !1360)
!1360 = distinct !DILocation(line: 473, column: 22, scope: !1361)
!1361 = distinct !DILexicalBlock(scope: !1362, file: !41, line: 472, column: 21)
!1362 = distinct !DILexicalBlock(scope: !1118, file: !41, line: 472, column: 13)
!1363 = !DILocation(line: 10, column: 103, scope: !1356, inlinedAt: !1360)
!1364 = !DILocalVariable(name: "a", arg: 1, scope: !1365, file: !1192, line: 6, type: !13)
!1365 = distinct !DISubprogram(name: "MD_Add", scope: !1192, file: !1192, line: 6, type: !653, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1366, keyInstructions: true)
!1366 = !{!1364, !1367}
!1367 = !DILocalVariable(name: "b", arg: 2, scope: !1365, file: !1192, line: 6, type: !13)
!1368 = !DILocation(line: 0, scope: !1365, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 10, column: 91, scope: !1356, inlinedAt: !1360)
!1370 = !DILocation(line: 0, scope: !1203, inlinedAt: !1371)
!1371 = distinct !DILocation(line: 6, column: 39, scope: !1365, inlinedAt: !1369)
!1372 = !DILocation(line: 5, column: 41, scope: !1203, inlinedAt: !1371, atomGroup: 2, atomRank: 1)
!1373 = !DILocation(line: 474, column: 9, scope: !1361)
!1374 = !DILocation(line: 478, column: 42, scope: !1084)
!1375 = !DILocation(line: 478, column: 12, scope: !1084, atomGroup: 65, atomRank: 2)
!1376 = !DILocation(line: 481, column: 9, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 481, column: 9)
!1378 = !DILocation(line: 481, column: 26, scope: !1377, atomGroup: 66, atomRank: 2)
!1379 = !DILocation(line: 481, column: 31, scope: !1377, atomGroup: 66, atomRank: 1)
!1380 = !DILocation(line: 481, column: 34, scope: !1377)
!1381 = !DILocation(line: 481, column: 51, scope: !1377, atomGroup: 67, atomRank: 2)
!1382 = !DILocation(line: 483, column: 9, scope: !1377, atomGroup: 67, atomRank: 1)
!1383 = !DILocation(line: 483, column: 35, scope: !1377)
!1384 = !DILocation(line: 483, column: 12, scope: !1377)
!1385 = !DILocation(line: 483, column: 12, scope: !1377, atomGroup: 68, atomRank: 2)
!1386 = !DILocation(line: 483, column: 9, scope: !1377, atomGroup: 68, atomRank: 1)
!1387 = !DILocation(line: 486, column: 21, scope: !1388, atomGroup: 69, atomRank: 2)
!1388 = distinct !DILexicalBlock(scope: !1377, file: !41, line: 485, column: 7)
!1389 = !DILocation(line: 487, column: 20, scope: !1390, atomGroup: 70, atomRank: 1)
!1390 = distinct !DILexicalBlock(scope: !1388, file: !41, line: 487, column: 13)
!1391 = !DILocation(line: 491, column: 21, scope: !1392, atomGroup: 72, atomRank: 2)
!1392 = distinct !DILexicalBlock(scope: !1377, file: !41, line: 490, column: 12)
!1393 = !DILocation(line: 493, column: 15, scope: !1394, atomGroup: 73, atomRank: 1)
!1394 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 493, column: 9)
!1395 = !DILocation(line: 0, scope: !1377)
!1396 = !DILocation(line: 498, column: 15, scope: !1122)
!1397 = !DILocation(line: 498, column: 15, scope: !1122, atomGroup: 76, atomRank: 2)
!1398 = !DILocation(line: 498, column: 15, scope: !1122, atomGroup: 76, atomRank: 1)
!1399 = !DILocation(line: 499, column: 27, scope: !1121, atomGroup: 78, atomRank: 1)
!1400 = !DILocation(line: 0, scope: !1121)
!1401 = !DILocation(line: 500, column: 20, scope: !1402, atomGroup: 79, atomRank: 1)
!1402 = distinct !DILexicalBlock(scope: !1121, file: !41, line: 500, column: 13)
!1403 = !DILocation(line: 502, column: 5, scope: !1121)
!1404 = !DILocation(line: 503, column: 24, scope: !1084, atomGroup: 81, atomRank: 2)
!1405 = !DILocation(line: 503, column: 15, scope: !1084, atomGroup: 81, atomRank: 1)
!1406 = !DILocation(line: 504, column: 16, scope: !1407, atomGroup: 82, atomRank: 2)
!1407 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 504, column: 9)
!1408 = !DILocation(line: 504, column: 20, scope: !1407, atomGroup: 82, atomRank: 1)
!1409 = !DILocation(line: 505, column: 19, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1411, file: !41, line: 505, column: 13)
!1411 = distinct !DILexicalBlock(scope: !1407, file: !41, line: 504, column: 40)
!1412 = !DILocation(line: 505, column: 19, scope: !1410, atomGroup: 84, atomRank: 2)
!1413 = !DILocation(line: 505, column: 19, scope: !1410, atomGroup: 84, atomRank: 1)
!1414 = !DILocation(line: 506, column: 25, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !41, line: 506, column: 17)
!1416 = distinct !DILexicalBlock(scope: !1410, file: !41, line: 505, column: 26)
!1417 = !DILocation(line: 506, column: 25, scope: !1415, atomGroup: 85, atomRank: 2)
!1418 = !DILocation(line: 506, column: 17, scope: !1415, atomGroup: 85, atomRank: 1)
!1419 = !DILocation(line: 507, column: 47, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1415, file: !41, line: 506, column: 34)
!1421 = !DILocation(line: 0, scope: !1365, inlinedAt: !1422)
!1422 = distinct !DILocation(line: 507, column: 33, scope: !1420)
!1423 = !DILocation(line: 0, scope: !1203, inlinedAt: !1424)
!1424 = distinct !DILocation(line: 6, column: 39, scope: !1365, inlinedAt: !1422)
!1425 = !DILocation(line: 5, column: 41, scope: !1203, inlinedAt: !1424, atomGroup: 2, atomRank: 1)
!1426 = !DILocation(line: 507, column: 31, scope: !1420, atomGroup: 86, atomRank: 1)
!1427 = !DILocation(line: 508, column: 29, scope: !1428)
!1428 = distinct !DILexicalBlock(scope: !1420, file: !41, line: 508, column: 21)
!1429 = !DILocation(line: 508, column: 29, scope: !1428, atomGroup: 87, atomRank: 2)
!1430 = !DILocation(line: 508, column: 21, scope: !1428, atomGroup: 87, atomRank: 1)
!1431 = !DILocation(line: 509, column: 36, scope: !1432, atomGroup: 88, atomRank: 2)
!1432 = distinct !DILexicalBlock(scope: !1428, file: !41, line: 508, column: 38)
!1433 = !DILocation(line: 514, column: 17, scope: !1432)
!1434 = !DILocation(line: 517, column: 41, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1410, file: !41, line: 516, column: 16)
!1436 = !DILocation(line: 0, scope: !1365, inlinedAt: !1437)
!1437 = distinct !DILocation(line: 517, column: 27, scope: !1435)
!1438 = !DILocation(line: 0, scope: !1203, inlinedAt: !1439)
!1439 = distinct !DILocation(line: 6, column: 39, scope: !1365, inlinedAt: !1437)
!1440 = !DILocation(line: 5, column: 41, scope: !1203, inlinedAt: !1439, atomGroup: 2, atomRank: 1)
!1441 = !DILocation(line: 517, column: 25, scope: !1435, atomGroup: 92, atomRank: 1)
!1442 = !DILocation(line: 518, column: 29, scope: !1443, atomGroup: 93, atomRank: 2)
!1443 = distinct !DILexicalBlock(scope: !1435, file: !41, line: 518, column: 17)
!1444 = !DILocation(line: 518, column: 29, scope: !1443, atomGroup: 93, atomRank: 1)
!1445 = !DILocation(line: 521, column: 47, scope: !1446)
!1446 = distinct !DILexicalBlock(scope: !1443, file: !41, line: 520, column: 20)
!1447 = !DILocation(line: 0, scope: !1365, inlinedAt: !1448)
!1448 = distinct !DILocation(line: 521, column: 33, scope: !1446)
!1449 = !DILocation(line: 0, scope: !1203, inlinedAt: !1450)
!1450 = distinct !DILocation(line: 6, column: 39, scope: !1365, inlinedAt: !1448)
!1451 = !DILocation(line: 5, column: 41, scope: !1203, inlinedAt: !1450, atomGroup: 2, atomRank: 1)
!1452 = !DILocation(line: 0, scope: !1443)
!1453 = !DILocation(line: 523, column: 28, scope: !1435, atomGroup: 96, atomRank: 2)
!1454 = !DILocation(line: 523, column: 20, scope: !1435)
!1455 = !DILocation(line: 0, scope: !1435)
!1456 = !DILocation(line: 0, scope: !1410)
!1457 = !DILocation(line: 531, column: 27, scope: !1084)
!1458 = !DILocation(line: 531, column: 33, scope: !1084, atomGroup: 101, atomRank: 2)
!1459 = !DILocation(line: 531, column: 12, scope: !1084)
!1460 = !DILocation(line: 531, column: 18, scope: !1084, atomGroup: 101, atomRank: 1)
!1461 = !DILocation(line: 532, column: 17, scope: !1084, atomGroup: 102, atomRank: 2)
!1462 = !DILocation(line: 533, column: 16, scope: !1463, atomGroup: 103, atomRank: 2)
!1463 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 533, column: 9)
!1464 = !DILocation(line: 533, column: 16, scope: !1463, atomGroup: 103, atomRank: 1)
!1465 = !DILocation(line: 534, column: 19, scope: !1466, atomGroup: 104, atomRank: 1)
!1466 = distinct !DILexicalBlock(scope: !1463, file: !41, line: 533, column: 21)
!1467 = !DILocation(line: 536, column: 5, scope: !1466)
!1468 = !DILocation(line: 537, column: 16, scope: !1125, atomGroup: 106, atomRank: 2)
!1469 = !DILocation(line: 537, column: 20, scope: !1125, atomGroup: 106, atomRank: 1)
!1470 = !DILocation(line: 538, column: 21, scope: !1124, atomGroup: 108, atomRank: 2)
!1471 = !DILocation(line: 0, scope: !1124)
!1472 = !DILocation(line: 540, column: 29, scope: !1124)
!1473 = !DILocation(line: 540, column: 9, scope: !1124)
!1474 = !DILocation(line: 541, column: 9, scope: !1124)
!1475 = !DILocation(line: 542, column: 19, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1124, file: !41, line: 542, column: 13)
!1477 = !DILocation(line: 542, column: 19, scope: !1476, atomGroup: 109, atomRank: 2)
!1478 = !DILocation(line: 542, column: 19, scope: !1476, atomGroup: 109, atomRank: 1)
!1479 = !DILocation(line: 543, column: 13, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1476, file: !41, line: 542, column: 31)
!1481 = !DILocation(line: 544, column: 9, scope: !1480)
!1482 = !DILocation(line: 545, column: 19, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1124, file: !41, line: 545, column: 13)
!1484 = !DILocation(line: 545, column: 19, scope: !1483, atomGroup: 110, atomRank: 2)
!1485 = !DILocation(line: 545, column: 19, scope: !1483, atomGroup: 110, atomRank: 1)
!1486 = !DILocation(line: 546, column: 13, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1483, file: !41, line: 545, column: 31)
!1488 = !DILocation(line: 547, column: 9, scope: !1487)
!1489 = !DILocation(line: 548, column: 19, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1124, file: !41, line: 548, column: 13)
!1491 = !DILocation(line: 548, column: 19, scope: !1490, atomGroup: 111, atomRank: 2)
!1492 = !DILocation(line: 548, column: 19, scope: !1490, atomGroup: 111, atomRank: 1)
!1493 = !DILocation(line: 549, column: 13, scope: !1494)
!1494 = distinct !DILexicalBlock(scope: !1490, file: !41, line: 548, column: 31)
!1495 = !DILocation(line: 550, column: 9, scope: !1494)
!1496 = !DILocation(line: 551, column: 19, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1124, file: !41, line: 551, column: 13)
!1498 = !DILocation(line: 551, column: 19, scope: !1497, atomGroup: 112, atomRank: 2)
!1499 = !DILocation(line: 551, column: 19, scope: !1497, atomGroup: 112, atomRank: 1)
!1500 = !DILocation(line: 552, column: 13, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1497, file: !41, line: 551, column: 32)
!1502 = !DILocation(line: 553, column: 9, scope: !1501)
!1503 = !DILocation(line: 554, column: 19, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1124, file: !41, line: 554, column: 13)
!1505 = !DILocation(line: 554, column: 19, scope: !1504, atomGroup: 113, atomRank: 2)
!1506 = !DILocation(line: 554, column: 19, scope: !1504, atomGroup: 113, atomRank: 1)
!1507 = !DILocation(line: 555, column: 13, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1504, file: !41, line: 554, column: 32)
!1509 = !DILocation(line: 556, column: 9, scope: !1508)
!1510 = !DILocation(line: 558, column: 16, scope: !1511, atomGroup: 114, atomRank: 1)
!1511 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 558, column: 9)
!1512 = !DILocation(line: 559, column: 29, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1511, file: !41, line: 558, column: 21)
!1514 = !DILocation(line: 559, column: 9, scope: !1513)
!1515 = !DILocation(line: 560, column: 5, scope: !1513)
!1516 = !DILocation(line: 561, column: 12, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1084, file: !41, line: 561, column: 9)
!1518 = !DILocation(line: 561, column: 19, scope: !1517, atomGroup: 115, atomRank: 2)
!1519 = !DILocation(line: 561, column: 19, scope: !1517, atomGroup: 115, atomRank: 1)
!1520 = !DILocation(line: 562, column: 12, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1517, file: !41, line: 561, column: 25)
!1522 = !DILocation(line: 562, column: 15, scope: !1521, atomGroup: 116, atomRank: 1)
!1523 = !DILocation(line: 563, column: 12, scope: !1521)
!1524 = !DILocation(line: 563, column: 18, scope: !1521, atomGroup: 117, atomRank: 1)
!1525 = !DILocation(line: 564, column: 12, scope: !1521)
!1526 = !DILocation(line: 564, column: 21, scope: !1521, atomGroup: 118, atomRank: 1)
!1527 = !DILocation(line: 565, column: 14, scope: !1521)
!1528 = !DILocation(line: 565, column: 21, scope: !1521, atomGroup: 119, atomRank: 1)
!1529 = !DILocation(line: 566, column: 9, scope: !1521)
!1530 = !DILocation(line: 567, column: 13, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1521, file: !41, line: 567, column: 13)
!1532 = !DILocation(line: 567, column: 30, scope: !1531, atomGroup: 120, atomRank: 2)
!1533 = !DILocation(line: 567, column: 30, scope: !1531, atomGroup: 120, atomRank: 1)
!1534 = !DILocation(line: 0, scope: !791, inlinedAt: !1535)
!1535 = distinct !DILocation(line: 568, column: 17, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1537, file: !41, line: 568, column: 17)
!1537 = distinct !DILexicalBlock(scope: !1531, file: !41, line: 567, column: 36)
!1538 = !DILocation(line: 299, column: 19, scope: !800, inlinedAt: !1535, atomGroup: 185, atomRank: 1)
!1539 = !DILocation(line: 299, column: 5, scope: !791, inlinedAt: !1535, atomGroup: 186, atomRank: 1)
!1540 = !DILocation(line: 299, column: 19, scope: !800, inlinedAt: !1535, atomGroup: 3, atomRank: 1)
!1541 = !DILocation(line: 299, column: 5, scope: !791, inlinedAt: !1535)
!1542 = !DILocation(line: 0, scope: !411, inlinedAt: !1543)
!1543 = distinct !DILocation(line: 300, column: 13, scope: !806, inlinedAt: !1535)
!1544 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1543, atomGroup: 1, atomRank: 2)
!1545 = !DILocation(line: 300, column: 36, scope: !806, inlinedAt: !1535)
!1546 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 5, atomRank: 2)
!1547 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 5, atomRank: 1)
!1548 = !DILocation(line: 0, scope: !286, inlinedAt: !1549)
!1549 = distinct !DILocation(line: 301, column: 17, scope: !814, inlinedAt: !1535)
!1550 = !DILocation(line: 0, scope: !411, inlinedAt: !1551)
!1551 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !1549)
!1552 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1549, atomGroup: 1, atomRank: 2)
!1553 = !DILocation(line: 301, column: 45, scope: !814, inlinedAt: !1535)
!1554 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 6, atomRank: 2)
!1555 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 6, atomRank: 1)
!1556 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1543, atomGroup: 278, atomRank: 2)
!1557 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 279, atomRank: 2)
!1558 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 279, atomRank: 1)
!1559 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1549, atomGroup: 280, atomRank: 2)
!1560 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 281, atomRank: 2)
!1561 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 281, atomRank: 1)
!1562 = !DILocation(line: 299, column: 40, scope: !800, inlinedAt: !1535, atomGroup: 282, atomRank: 2)
!1563 = !DILocation(line: 299, column: 5, scope: !791, inlinedAt: !1535, atomGroup: 284, atomRank: 1)
!1564 = distinct !{!1564, !1541, !1565}
!1565 = !DILocation(line: 305, column: 5, scope: !791, inlinedAt: !1535)
!1566 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535)
!1567 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1543, atomGroup: 271, atomRank: 2)
!1568 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 272, atomRank: 2)
!1569 = !DILocation(line: 300, column: 44, scope: !806, inlinedAt: !1535, atomGroup: 272, atomRank: 1)
!1570 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1549, atomGroup: 273, atomRank: 2)
!1571 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 274, atomRank: 2)
!1572 = !DILocation(line: 301, column: 52, scope: !814, inlinedAt: !1535, atomGroup: 274, atomRank: 1)
!1573 = !DILocation(line: 568, column: 43, scope: !1536, atomGroup: 121, atomRank: 2)
!1574 = !DILocation(line: 568, column: 43, scope: !1536, atomGroup: 121, atomRank: 1)
!1575 = !DILocation(line: 569, column: 17, scope: !1576)
!1576 = distinct !DILexicalBlock(scope: !1536, file: !41, line: 568, column: 49)
!1577 = !DILocation(line: 570, column: 13, scope: !1576)
!1578 = !DILocation(line: 573, column: 19, scope: !1084, atomGroup: 122, atomRank: 2)
!1579 = !DILocation(line: 573, column: 5, scope: !1084, atomGroup: 122, atomRank: 1)
!1580 = !DILocation(line: 574, column: 1, scope: !1084, atomGroup: 123, atomRank: 1)
!1581 = distinct !DISubprogram(name: "BtlMember_AddHealth", scope: !41, file: !41, line: 578, type: !782, scopeLine: 578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1582, keyInstructions: true)
!1582 = !{!1583, !1584, !1585}
!1583 = !DILocalVariable(name: "chr", arg: 1, scope: !1581, file: !41, line: 578, type: !44)
!1584 = !DILocalVariable(name: "amount", arg: 2, scope: !1581, file: !41, line: 578, type: !11)
!1585 = !DILocalVariable(name: "g", scope: !1581, file: !41, line: 579, type: !157)
!1586 = !DILocation(line: 0, scope: !1581)
!1587 = !DILocation(line: 0, scope: !737, inlinedAt: !1588)
!1588 = distinct !DILocation(line: 579, column: 41, scope: !1581)
!1589 = !DILocation(line: 0, scope: !657, inlinedAt: !1590)
!1590 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1588)
!1591 = !DILocation(line: 0, scope: !411, inlinedAt: !1592)
!1592 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1590)
!1593 = !DILocation(line: 581, column: 16, scope: !1594, atomGroup: 2, atomRank: 2)
!1594 = distinct !DILexicalBlock(scope: !1581, file: !41, line: 581, column: 9)
!1595 = !DILocation(line: 581, column: 16, scope: !1594, atomGroup: 2, atomRank: 1)
!1596 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1590)
!1597 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1592)
!1598 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1592, atomGroup: 1, atomRank: 2)
!1599 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1588, atomGroup: 1, atomRank: 2)
!1600 = !DILocation(line: 579, column: 41, scope: !1581, atomGroup: 1, atomRank: 2)
!1601 = !DILocation(line: 582, column: 19, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1594, file: !41, line: 581, column: 21)
!1603 = !DILocation(line: 582, column: 19, scope: !1602, atomGroup: 3, atomRank: 2)
!1604 = !DILocation(line: 582, column: 19, scope: !1602, atomGroup: 3, atomRank: 1)
!1605 = !DILocation(line: 583, column: 28, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1602, file: !41, line: 583, column: 13)
!1607 = !DILocation(line: 583, column: 23, scope: !1606, atomGroup: 4, atomRank: 1)
!1608 = !DILocation(line: 0, scope: !1606)
!1609 = !DILocation(line: 587, column: 1, scope: !1581, atomGroup: 6, atomRank: 1)
!1610 = distinct !DISubprogram(name: "BtlMember_HasHealth", scope: !41, file: !41, line: 590, type: !700, scopeLine: 590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1611, keyInstructions: true)
!1611 = !{!1612, !1613}
!1612 = !DILocalVariable(name: "chr", arg: 1, scope: !1610, file: !41, line: 590, type: !44)
!1613 = !DILocalVariable(name: "amount", arg: 2, scope: !1610, file: !41, line: 590, type: !11)
!1614 = !DILocation(line: 0, scope: !1610)
!1615 = !DILocation(line: 0, scope: !737, inlinedAt: !1616)
!1616 = distinct !DILocation(line: 591, column: 9, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1610, file: !41, line: 591, column: 9)
!1618 = !DILocation(line: 0, scope: !657, inlinedAt: !1619)
!1619 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1616)
!1620 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1619)
!1621 = !DILocation(line: 0, scope: !411, inlinedAt: !1622)
!1622 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1619)
!1623 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1622)
!1624 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1622, atomGroup: 1, atomRank: 2)
!1625 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1616, atomGroup: 1, atomRank: 2)
!1626 = !DILocation(line: 591, column: 40, scope: !1617)
!1627 = !DILocation(line: 591, column: 47, scope: !1617, atomGroup: 1, atomRank: 2)
!1628 = !DILocation(line: 595, column: 1, scope: !1610, atomGroup: 4, atomRank: 1)
!1629 = distinct !DISubprogram(name: "BtlMember_AddKi", scope: !41, file: !41, line: 598, type: !700, scopeLine: 598, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1630, keyInstructions: true)
!1630 = !{!1631, !1632, !1633, !1634}
!1631 = !DILocalVariable(name: "chr", arg: 1, scope: !1629, file: !41, line: 598, type: !44)
!1632 = !DILocalVariable(name: "amount", arg: 2, scope: !1629, file: !41, line: 598, type: !11)
!1633 = !DILocalVariable(name: "g", scope: !1629, file: !41, line: 599, type: !157)
!1634 = !DILocalVariable(name: "over", scope: !1629, file: !41, line: 600, type: !11)
!1635 = !DILocation(line: 0, scope: !1629)
!1636 = !DILocation(line: 0, scope: !737, inlinedAt: !1637)
!1637 = distinct !DILocation(line: 599, column: 41, scope: !1629)
!1638 = !DILocation(line: 0, scope: !657, inlinedAt: !1639)
!1639 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1637)
!1640 = !DILocation(line: 0, scope: !411, inlinedAt: !1641)
!1641 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1639)
!1642 = !DILocation(line: 602, column: 16, scope: !1643, atomGroup: 3, atomRank: 2)
!1643 = distinct !DILexicalBlock(scope: !1629, file: !41, line: 602, column: 9)
!1644 = !DILocation(line: 602, column: 16, scope: !1643, atomGroup: 3, atomRank: 1)
!1645 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1639)
!1646 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1641)
!1647 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1641, atomGroup: 1, atomRank: 2)
!1648 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1637, atomGroup: 1, atomRank: 2)
!1649 = !DILocation(line: 599, column: 41, scope: !1629, atomGroup: 1, atomRank: 2)
!1650 = !DILocation(line: 605, column: 8, scope: !1629)
!1651 = !DILocation(line: 605, column: 11, scope: !1629)
!1652 = !DILocation(line: 605, column: 11, scope: !1629, atomGroup: 5, atomRank: 2)
!1653 = !DILocation(line: 605, column: 11, scope: !1629, atomGroup: 5, atomRank: 1)
!1654 = !DILocation(line: 606, column: 20, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1629, file: !41, line: 606, column: 9)
!1656 = !DILocation(line: 606, column: 15, scope: !1655, atomGroup: 6, atomRank: 2)
!1657 = !DILocation(line: 606, column: 15, scope: !1655, atomGroup: 6, atomRank: 1)
!1658 = !DILocation(line: 607, column: 22, scope: !1659, atomGroup: 7, atomRank: 2)
!1659 = distinct !DILexicalBlock(scope: !1655, file: !41, line: 606, column: 27)
!1660 = !DILocation(line: 608, column: 15, scope: !1659, atomGroup: 8, atomRank: 1)
!1661 = !DILocation(line: 609, column: 5, scope: !1659)
!1662 = !DILocation(line: 611, column: 1, scope: !1629, atomGroup: 10, atomRank: 1)
!1663 = distinct !DISubprogram(name: "BtlMember_HasKi", scope: !41, file: !41, line: 614, type: !700, scopeLine: 614, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1664, keyInstructions: true)
!1664 = !{!1665, !1666}
!1665 = !DILocalVariable(name: "chr", arg: 1, scope: !1663, file: !41, line: 614, type: !44)
!1666 = !DILocalVariable(name: "amount", arg: 2, scope: !1663, file: !41, line: 614, type: !11)
!1667 = !DILocation(line: 0, scope: !1663)
!1668 = !DILocation(line: 0, scope: !737, inlinedAt: !1669)
!1669 = distinct !DILocation(line: 615, column: 9, scope: !1670)
!1670 = distinct !DILexicalBlock(scope: !1663, file: !41, line: 615, column: 9)
!1671 = !DILocation(line: 0, scope: !657, inlinedAt: !1672)
!1672 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1669)
!1673 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1672)
!1674 = !DILocation(line: 0, scope: !411, inlinedAt: !1675)
!1675 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1672)
!1676 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1675)
!1677 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1675, atomGroup: 1, atomRank: 2)
!1678 = !DILocation(line: 615, column: 40, scope: !1670)
!1679 = !DILocation(line: 615, column: 43, scope: !1670, atomGroup: 1, atomRank: 2)
!1680 = !DILocation(line: 619, column: 1, scope: !1663, atomGroup: 4, atomRank: 1)
!1681 = distinct !DISubprogram(name: "BtlMember_SpendKi", scope: !41, file: !41, line: 622, type: !455, scopeLine: 622, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1682, keyInstructions: true)
!1682 = !{!1683, !1684, !1685, !1686, !1687}
!1683 = !DILocalVariable(name: "chr", arg: 1, scope: !1681, file: !41, line: 622, type: !44)
!1684 = !DILocalVariable(name: "amount", arg: 2, scope: !1681, file: !41, line: 622, type: !11)
!1685 = !DILocalVariable(name: "force", arg: 3, scope: !1681, file: !41, line: 622, type: !11)
!1686 = !DILocalVariable(name: "g", scope: !1681, file: !41, line: 623, type: !157)
!1687 = !DILocalVariable(name: "ranOut", scope: !1681, file: !41, line: 624, type: !11)
!1688 = !DILocation(line: 0, scope: !1681)
!1689 = !DILocation(line: 0, scope: !737, inlinedAt: !1690)
!1690 = distinct !DILocation(line: 623, column: 41, scope: !1681)
!1691 = !DILocation(line: 0, scope: !657, inlinedAt: !1692)
!1692 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1690)
!1693 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1692)
!1694 = !DILocation(line: 0, scope: !411, inlinedAt: !1695)
!1695 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1692)
!1696 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1695)
!1697 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1695, atomGroup: 1, atomRank: 2)
!1698 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1690, atomGroup: 1, atomRank: 2)
!1699 = !DILocation(line: 623, column: 41, scope: !1681, atomGroup: 1, atomRank: 2)
!1700 = !DILocation(line: 626, column: 15, scope: !1701, atomGroup: 3, atomRank: 2)
!1701 = distinct !DILexicalBlock(scope: !1681, file: !41, line: 626, column: 9)
!1702 = !DILocation(line: 626, column: 20, scope: !1701, atomGroup: 3, atomRank: 1)
!1703 = !DILocation(line: 626, column: 23, scope: !1701)
!1704 = !DILocation(line: 626, column: 23, scope: !1701, atomGroup: 4, atomRank: 2)
!1705 = !DILocation(line: 626, column: 20, scope: !1701, atomGroup: 4, atomRank: 1)
!1706 = !DILocation(line: 629, column: 8, scope: !1681)
!1707 = !DILocation(line: 629, column: 11, scope: !1681)
!1708 = !DILocation(line: 629, column: 11, scope: !1681, atomGroup: 6, atomRank: 2)
!1709 = !DILocation(line: 630, column: 15, scope: !1710, atomGroup: 7, atomRank: 1)
!1710 = distinct !DILexicalBlock(scope: !1681, file: !41, line: 630, column: 9)
!1711 = !DILocation(line: 634, column: 8, scope: !1681)
!1712 = !DILocation(line: 634, column: 17, scope: !1681, atomGroup: 10, atomRank: 1)
!1713 = !DILocation(line: 635, column: 5, scope: !1681, atomGroup: 11, atomRank: 1)
!1714 = !DILocation(line: 636, column: 1, scope: !1681, atomGroup: 12, atomRank: 1)
!1715 = !DISubprogram(name: "BtlChar_TestFlag", scope: !41, file: !41, line: 46, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1716 = distinct !DISubprogram(name: "BtlMember_DrainKi", scope: !41, file: !41, line: 639, type: !700, scopeLine: 639, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1717, keyInstructions: true)
!1717 = !{!1718, !1719, !1720, !1721}
!1718 = !DILocalVariable(name: "chr", arg: 1, scope: !1716, file: !41, line: 639, type: !44)
!1719 = !DILocalVariable(name: "amount", arg: 2, scope: !1716, file: !41, line: 639, type: !11)
!1720 = !DILocalVariable(name: "g", scope: !1716, file: !41, line: 640, type: !157)
!1721 = !DILocalVariable(name: "before", scope: !1716, file: !41, line: 641, type: !11)
!1722 = !DILocation(line: 0, scope: !1716)
!1723 = !DILocation(line: 0, scope: !737, inlinedAt: !1724)
!1724 = distinct !DILocation(line: 640, column: 41, scope: !1716)
!1725 = !DILocation(line: 0, scope: !657, inlinedAt: !1726)
!1726 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1724)
!1727 = !DILocation(line: 0, scope: !411, inlinedAt: !1728)
!1728 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1726)
!1729 = !DILocation(line: 643, column: 16, scope: !1730, atomGroup: 2, atomRank: 2)
!1730 = distinct !DILexicalBlock(scope: !1716, file: !41, line: 643, column: 9)
!1731 = !DILocation(line: 643, column: 16, scope: !1730, atomGroup: 2, atomRank: 1)
!1732 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1726)
!1733 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1728)
!1734 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1728, atomGroup: 1, atomRank: 2)
!1735 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1724, atomGroup: 1, atomRank: 2)
!1736 = !DILocation(line: 640, column: 41, scope: !1716, atomGroup: 1, atomRank: 2)
!1737 = !DILocation(line: 646, column: 17, scope: !1716)
!1738 = !DILocation(line: 646, column: 17, scope: !1716, atomGroup: 4, atomRank: 2)
!1739 = !DILocation(line: 647, column: 8, scope: !1716)
!1740 = !DILocation(line: 647, column: 17, scope: !1716, atomGroup: 5, atomRank: 1)
!1741 = !DILocation(line: 648, column: 20, scope: !1716, atomGroup: 6, atomRank: 2)
!1742 = !DILocation(line: 649, column: 15, scope: !1743, atomGroup: 7, atomRank: 1)
!1743 = distinct !DILexicalBlock(scope: !1716, file: !41, line: 649, column: 9)
!1744 = !DILocation(line: 652, column: 19, scope: !1716, atomGroup: 9, atomRank: 2)
!1745 = !DILocation(line: 652, column: 5, scope: !1716, atomGroup: 9, atomRank: 1)
!1746 = !DILocation(line: 653, column: 1, scope: !1716, atomGroup: 10, atomRank: 1)
!1747 = distinct !DISubprogram(name: "BtlMember_AddBlast", scope: !41, file: !41, line: 656, type: !782, scopeLine: 656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1748, keyInstructions: true)
!1748 = !{!1749, !1750, !1751}
!1749 = !DILocalVariable(name: "chr", arg: 1, scope: !1747, file: !41, line: 656, type: !44)
!1750 = !DILocalVariable(name: "amount", arg: 2, scope: !1747, file: !41, line: 656, type: !11)
!1751 = !DILocalVariable(name: "g", scope: !1747, file: !41, line: 657, type: !157)
!1752 = !DILocation(line: 0, scope: !1747)
!1753 = !DILocation(line: 0, scope: !737, inlinedAt: !1754)
!1754 = distinct !DILocation(line: 657, column: 41, scope: !1747)
!1755 = !DILocation(line: 0, scope: !657, inlinedAt: !1756)
!1756 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1754)
!1757 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1756)
!1758 = !DILocation(line: 0, scope: !411, inlinedAt: !1759)
!1759 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1756)
!1760 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1759)
!1761 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1759, atomGroup: 1, atomRank: 2)
!1762 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1754, atomGroup: 1, atomRank: 2)
!1763 = !DILocation(line: 657, column: 41, scope: !1747, atomGroup: 1, atomRank: 2)
!1764 = !DILocation(line: 659, column: 8, scope: !1747)
!1765 = !DILocation(line: 659, column: 14, scope: !1747)
!1766 = !DILocation(line: 659, column: 14, scope: !1747, atomGroup: 2, atomRank: 2)
!1767 = !DILocation(line: 660, column: 23, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1747, file: !41, line: 660, column: 9)
!1769 = !DILocation(line: 660, column: 18, scope: !1768, atomGroup: 3, atomRank: 1)
!1770 = !DILocation(line: 0, scope: !1768)
!1771 = !DILocation(line: 663, column: 1, scope: !1747, atomGroup: 5, atomRank: 1)
!1772 = distinct !DISubprogram(name: "BtlMember_HasBlast", scope: !41, file: !41, line: 666, type: !700, scopeLine: 666, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1773, keyInstructions: true)
!1773 = !{!1774, !1775}
!1774 = !DILocalVariable(name: "chr", arg: 1, scope: !1772, file: !41, line: 666, type: !44)
!1775 = !DILocalVariable(name: "amount", arg: 2, scope: !1772, file: !41, line: 666, type: !11)
!1776 = !DILocation(line: 0, scope: !1772)
!1777 = !DILocation(line: 0, scope: !737, inlinedAt: !1778)
!1778 = distinct !DILocation(line: 667, column: 9, scope: !1779)
!1779 = distinct !DILexicalBlock(scope: !1772, file: !41, line: 667, column: 9)
!1780 = !DILocation(line: 0, scope: !657, inlinedAt: !1781)
!1781 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1778)
!1782 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1781)
!1783 = !DILocation(line: 0, scope: !411, inlinedAt: !1784)
!1784 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1781)
!1785 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1784)
!1786 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1784, atomGroup: 1, atomRank: 2)
!1787 = !DILocation(line: 667, column: 40, scope: !1779)
!1788 = !DILocation(line: 667, column: 46, scope: !1779, atomGroup: 1, atomRank: 2)
!1789 = !DILocation(line: 671, column: 1, scope: !1772, atomGroup: 4, atomRank: 1)
!1790 = distinct !DISubprogram(name: "BtlMember_SubBlast", scope: !41, file: !41, line: 674, type: !782, scopeLine: 674, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1791, keyInstructions: true)
!1791 = !{!1792, !1793, !1794}
!1792 = !DILocalVariable(name: "chr", arg: 1, scope: !1790, file: !41, line: 674, type: !44)
!1793 = !DILocalVariable(name: "amount", arg: 2, scope: !1790, file: !41, line: 674, type: !11)
!1794 = !DILocalVariable(name: "g", scope: !1790, file: !41, line: 675, type: !157)
!1795 = !DILocation(line: 0, scope: !1790)
!1796 = !DILocation(line: 0, scope: !737, inlinedAt: !1797)
!1797 = distinct !DILocation(line: 675, column: 41, scope: !1790)
!1798 = !DILocation(line: 0, scope: !657, inlinedAt: !1799)
!1799 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1797)
!1800 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1799)
!1801 = !DILocation(line: 0, scope: !411, inlinedAt: !1802)
!1802 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1799)
!1803 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1802)
!1804 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1802, atomGroup: 1, atomRank: 2)
!1805 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1797, atomGroup: 1, atomRank: 2)
!1806 = !DILocation(line: 675, column: 41, scope: !1790, atomGroup: 1, atomRank: 2)
!1807 = !DILocation(line: 677, column: 8, scope: !1790)
!1808 = !DILocation(line: 677, column: 14, scope: !1790)
!1809 = !DILocation(line: 677, column: 14, scope: !1790, atomGroup: 2, atomRank: 2)
!1810 = !DILocation(line: 678, column: 18, scope: !1811, atomGroup: 3, atomRank: 1)
!1811 = distinct !DILexicalBlock(scope: !1790, file: !41, line: 678, column: 9)
!1812 = !DILocation(line: 681, column: 1, scope: !1790, atomGroup: 5, atomRank: 1)
!1813 = distinct !DISubprogram(name: "BtlMember_AddMaxPower", scope: !41, file: !41, line: 684, type: !782, scopeLine: 684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1814, keyInstructions: true)
!1814 = !{!1815, !1816, !1817}
!1815 = !DILocalVariable(name: "chr", arg: 1, scope: !1813, file: !41, line: 684, type: !44)
!1816 = !DILocalVariable(name: "amount", arg: 2, scope: !1813, file: !41, line: 684, type: !11)
!1817 = !DILocalVariable(name: "g", scope: !1813, file: !41, line: 685, type: !157)
!1818 = !DILocation(line: 0, scope: !1813)
!1819 = !DILocation(line: 0, scope: !737, inlinedAt: !1820)
!1820 = distinct !DILocation(line: 685, column: 41, scope: !1813)
!1821 = !DILocation(line: 0, scope: !657, inlinedAt: !1822)
!1822 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1820)
!1823 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1822)
!1824 = !DILocation(line: 0, scope: !411, inlinedAt: !1825)
!1825 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1822)
!1826 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1825)
!1827 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1825, atomGroup: 1, atomRank: 2)
!1828 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1820, atomGroup: 1, atomRank: 2)
!1829 = !DILocation(line: 685, column: 41, scope: !1813, atomGroup: 1, atomRank: 2)
!1830 = !DILocation(line: 687, column: 8, scope: !1813)
!1831 = !DILocation(line: 687, column: 17, scope: !1813)
!1832 = !DILocation(line: 687, column: 17, scope: !1813, atomGroup: 2, atomRank: 2)
!1833 = !DILocation(line: 688, column: 21, scope: !1834, atomGroup: 3, atomRank: 1)
!1834 = distinct !DILexicalBlock(scope: !1813, file: !41, line: 688, column: 9)
!1835 = !DILocation(line: 691, column: 1, scope: !1813, atomGroup: 5, atomRank: 1)
!1836 = distinct !DISubprogram(name: "BtlMember_SubMaxPower", scope: !41, file: !41, line: 694, type: !782, scopeLine: 694, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1837, keyInstructions: true)
!1837 = !{!1838, !1839, !1840}
!1838 = !DILocalVariable(name: "chr", arg: 1, scope: !1836, file: !41, line: 694, type: !44)
!1839 = !DILocalVariable(name: "amount", arg: 2, scope: !1836, file: !41, line: 694, type: !11)
!1840 = !DILocalVariable(name: "g", scope: !1836, file: !41, line: 695, type: !157)
!1841 = !DILocation(line: 0, scope: !1836)
!1842 = !DILocation(line: 0, scope: !737, inlinedAt: !1843)
!1843 = distinct !DILocation(line: 695, column: 41, scope: !1836)
!1844 = !DILocation(line: 0, scope: !657, inlinedAt: !1845)
!1845 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1843)
!1846 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1845)
!1847 = !DILocation(line: 0, scope: !411, inlinedAt: !1848)
!1848 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1845)
!1849 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1848)
!1850 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1848, atomGroup: 1, atomRank: 2)
!1851 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1843, atomGroup: 1, atomRank: 2)
!1852 = !DILocation(line: 695, column: 41, scope: !1836, atomGroup: 1, atomRank: 2)
!1853 = !DILocation(line: 697, column: 8, scope: !1836)
!1854 = !DILocation(line: 697, column: 17, scope: !1836)
!1855 = !DILocation(line: 697, column: 17, scope: !1836, atomGroup: 2, atomRank: 2)
!1856 = !DILocation(line: 698, column: 21, scope: !1857, atomGroup: 3, atomRank: 1)
!1857 = distinct !DILexicalBlock(scope: !1836, file: !41, line: 698, column: 9)
!1858 = !DILocation(line: 701, column: 1, scope: !1836, atomGroup: 5, atomRank: 1)
!1859 = distinct !DISubprogram(name: "BtlMember_SetMaxPower", scope: !41, file: !41, line: 704, type: !782, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1860, keyInstructions: true)
!1860 = !{!1861, !1862, !1863}
!1861 = !DILocalVariable(name: "chr", arg: 1, scope: !1859, file: !41, line: 704, type: !44)
!1862 = !DILocalVariable(name: "value", arg: 2, scope: !1859, file: !41, line: 704, type: !11)
!1863 = !DILocalVariable(name: "g", scope: !1859, file: !41, line: 705, type: !157)
!1864 = !DILocation(line: 0, scope: !1859)
!1865 = !DILocation(line: 0, scope: !737, inlinedAt: !1866)
!1866 = distinct !DILocation(line: 705, column: 41, scope: !1859)
!1867 = !DILocation(line: 0, scope: !657, inlinedAt: !1868)
!1868 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1866)
!1869 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1868)
!1870 = !DILocation(line: 0, scope: !411, inlinedAt: !1871)
!1871 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1868)
!1872 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1871)
!1873 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1871, atomGroup: 1, atomRank: 2)
!1874 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1866, atomGroup: 1, atomRank: 2)
!1875 = !DILocation(line: 705, column: 41, scope: !1859, atomGroup: 1, atomRank: 2)
!1876 = !DILocation(line: 707, column: 19, scope: !1859, atomGroup: 2, atomRank: 2)
!1877 = !DILocation(line: 707, column: 8, scope: !1859)
!1878 = !DILocation(line: 707, column: 17, scope: !1859, atomGroup: 2, atomRank: 1)
!1879 = !DILocation(line: 708, column: 1, scope: !1859, atomGroup: 3, atomRank: 1)
!1880 = !DISubprogram(name: "BtlUtil_Clamp", scope: !41, file: !41, line: 35, type: !1881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1881 = !DISubroutineType(types: !1882)
!1882 = !{!11, !11, !11, !11}
!1883 = distinct !DISubprogram(name: "BtlMember_GetHealthRatio", scope: !41, file: !41, line: 711, type: !1884, scopeLine: 711, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1886, keyInstructions: true)
!1884 = !DISubroutineType(types: !1885)
!1885 = !{!18, !44}
!1886 = !{!1887, !1888}
!1887 = !DILocalVariable(name: "chr", arg: 1, scope: !1883, file: !41, line: 711, type: !44)
!1888 = !DILocalVariable(name: "g", scope: !1883, file: !41, line: 712, type: !157)
!1889 = !DILocation(line: 0, scope: !1883)
!1890 = !DILocation(line: 0, scope: !737, inlinedAt: !1891)
!1891 = distinct !DILocation(line: 712, column: 41, scope: !1883)
!1892 = !DILocation(line: 0, scope: !657, inlinedAt: !1893)
!1893 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1891)
!1894 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1893)
!1895 = !DILocation(line: 0, scope: !411, inlinedAt: !1896)
!1896 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1893)
!1897 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1896)
!1898 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1896, atomGroup: 1, atomRank: 2)
!1899 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1891, atomGroup: 1, atomRank: 2)
!1900 = !DILocation(line: 712, column: 41, scope: !1883, atomGroup: 1, atomRank: 2)
!1901 = !DILocation(line: 714, column: 12, scope: !1902)
!1902 = distinct !DILexicalBlock(scope: !1883, file: !41, line: 714, column: 9)
!1903 = !DILocation(line: 714, column: 22, scope: !1902, atomGroup: 2, atomRank: 2)
!1904 = !DILocation(line: 714, column: 22, scope: !1902, atomGroup: 2, atomRank: 1)
!1905 = !DILocation(line: 715, column: 24, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1902, file: !41, line: 714, column: 27)
!1907 = !DILocation(line: 715, column: 16, scope: !1906)
!1908 = !DILocation(line: 715, column: 33, scope: !1906)
!1909 = !DILocation(line: 715, column: 31, scope: !1906, atomGroup: 3, atomRank: 2)
!1910 = !DILocation(line: 715, column: 9, scope: !1906, atomGroup: 3, atomRank: 1)
!1911 = !DILocation(line: 718, column: 1, scope: !1883, atomGroup: 5, atomRank: 1)
!1912 = distinct !DISubprogram(name: "BtlMember_GetTeamHealthRatio", scope: !41, file: !41, line: 721, type: !1884, scopeLine: 721, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1913, keyInstructions: true)
!1913 = !{!1914, !1915, !1916, !1917, !1918}
!1914 = !DILocalVariable(name: "chr", arg: 1, scope: !1912, file: !41, line: 721, type: !44)
!1915 = !DILocalVariable(name: "max", scope: !1912, file: !41, line: 722, type: !11)
!1916 = !DILocalVariable(name: "cur", scope: !1912, file: !41, line: 723, type: !11)
!1917 = !DILocalVariable(name: "i", scope: !1912, file: !41, line: 724, type: !11)
!1918 = !DILocalVariable(name: "g", scope: !1919, file: !41, line: 727, type: !157)
!1919 = distinct !DILexicalBlock(scope: !1920, file: !41, line: 726, column: 44)
!1920 = distinct !DILexicalBlock(scope: !1912, file: !41, line: 726, column: 5)
!1921 = !DILocation(line: 0, scope: !1912)
!1922 = !DILocation(line: 726, column: 19, scope: !1920, atomGroup: 193, atomRank: 1)
!1923 = !DILocation(line: 726, column: 5, scope: !1912, atomGroup: 194, atomRank: 1)
!1924 = !DILocation(line: 726, column: 19, scope: !1920, atomGroup: 4, atomRank: 1)
!1925 = !DILocation(line: 726, column: 5, scope: !1912)
!1926 = !DILocation(line: 0, scope: !286, inlinedAt: !1927)
!1927 = distinct !DILocation(line: 727, column: 45, scope: !1919)
!1928 = !DILocation(line: 0, scope: !411, inlinedAt: !1929)
!1929 = distinct !DILocation(line: 231, column: 13, scope: !286, inlinedAt: !1927)
!1930 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1929, atomGroup: 1, atomRank: 2)
!1931 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1927, atomGroup: 1, atomRank: 2)
!1932 = !DILocation(line: 727, column: 45, scope: !1919, atomGroup: 6, atomRank: 2)
!1933 = !DILocation(line: 0, scope: !1919)
!1934 = !DILocation(line: 729, column: 19, scope: !1919)
!1935 = !DILocation(line: 729, column: 13, scope: !1919, atomGroup: 7, atomRank: 2)
!1936 = !DILocation(line: 730, column: 19, scope: !1919)
!1937 = !DILocation(line: 730, column: 13, scope: !1919, atomGroup: 8, atomRank: 2)
!1938 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1929, atomGroup: 293, atomRank: 2)
!1939 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1927, atomGroup: 294, atomRank: 2)
!1940 = !DILocation(line: 727, column: 45, scope: !1919, atomGroup: 295, atomRank: 2)
!1941 = !DILocation(line: 729, column: 13, scope: !1919, atomGroup: 296, atomRank: 2)
!1942 = !DILocation(line: 730, column: 13, scope: !1919, atomGroup: 297, atomRank: 2)
!1943 = !DILocation(line: 726, column: 40, scope: !1920, atomGroup: 298, atomRank: 2)
!1944 = !DILocation(line: 726, column: 5, scope: !1912, atomGroup: 300, atomRank: 1)
!1945 = distinct !{!1945, !1925, !1946}
!1946 = !DILocation(line: 731, column: 5, scope: !1912)
!1947 = !DILocation(line: 726, column: 5, scope: !1912, atomGroup: 5, atomRank: 1)
!1948 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1929, atomGroup: 285, atomRank: 2)
!1949 = !DILocation(line: 231, column: 36, scope: !286, inlinedAt: !1927, atomGroup: 286, atomRank: 2)
!1950 = !DILocation(line: 727, column: 45, scope: !1919, atomGroup: 287, atomRank: 2)
!1951 = !DILocation(line: 729, column: 13, scope: !1919, atomGroup: 288, atomRank: 2)
!1952 = !DILocation(line: 730, column: 13, scope: !1919, atomGroup: 289, atomRank: 2)
!1953 = !DILocation(line: 732, column: 13, scope: !1954, atomGroup: 11, atomRank: 2)
!1954 = distinct !DILexicalBlock(scope: !1912, file: !41, line: 732, column: 9)
!1955 = !DILocation(line: 732, column: 13, scope: !1954, atomGroup: 11, atomRank: 1)
!1956 = !DILocation(line: 733, column: 16, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1954, file: !41, line: 732, column: 18)
!1958 = !DILocation(line: 733, column: 27, scope: !1957)
!1959 = !DILocation(line: 733, column: 25, scope: !1957, atomGroup: 12, atomRank: 2)
!1960 = !DILocation(line: 733, column: 9, scope: !1957, atomGroup: 12, atomRank: 1)
!1961 = !DILocation(line: 736, column: 1, scope: !1912, atomGroup: 14, atomRank: 1)
!1962 = distinct !DISubprogram(name: "BtlMember_GetKiRatio", scope: !41, file: !41, line: 739, type: !1884, scopeLine: 739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1963, keyInstructions: true)
!1963 = !{!1964, !1965}
!1964 = !DILocalVariable(name: "chr", arg: 1, scope: !1962, file: !41, line: 739, type: !44)
!1965 = !DILocalVariable(name: "g", scope: !1962, file: !41, line: 740, type: !157)
!1966 = !DILocation(line: 0, scope: !1962)
!1967 = !DILocation(line: 0, scope: !737, inlinedAt: !1968)
!1968 = distinct !DILocation(line: 740, column: 41, scope: !1962)
!1969 = !DILocation(line: 0, scope: !657, inlinedAt: !1970)
!1970 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1968)
!1971 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1970)
!1972 = !DILocation(line: 0, scope: !411, inlinedAt: !1973)
!1973 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1970)
!1974 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1973)
!1975 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !1973, atomGroup: 1, atomRank: 2)
!1976 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1968, atomGroup: 1, atomRank: 2)
!1977 = !DILocation(line: 740, column: 41, scope: !1962, atomGroup: 1, atomRank: 2)
!1978 = !DILocation(line: 742, column: 12, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1962, file: !41, line: 742, column: 9)
!1980 = !DILocation(line: 742, column: 18, scope: !1979, atomGroup: 2, atomRank: 2)
!1981 = !DILocation(line: 742, column: 18, scope: !1979, atomGroup: 2, atomRank: 1)
!1982 = !DILocation(line: 743, column: 24, scope: !1983)
!1983 = distinct !DILexicalBlock(scope: !1979, file: !41, line: 742, column: 23)
!1984 = !DILocation(line: 743, column: 16, scope: !1983)
!1985 = !DILocation(line: 743, column: 29, scope: !1983)
!1986 = !DILocation(line: 743, column: 27, scope: !1983, atomGroup: 3, atomRank: 2)
!1987 = !DILocation(line: 743, column: 9, scope: !1983, atomGroup: 3, atomRank: 1)
!1988 = !DILocation(line: 746, column: 1, scope: !1962, atomGroup: 5, atomRank: 1)
!1989 = distinct !DISubprogram(name: "BtlMember_IsHealthFull", scope: !41, file: !41, line: 749, type: !792, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1990, keyInstructions: true)
!1990 = !{!1991, !1992}
!1991 = !DILocalVariable(name: "chr", arg: 1, scope: !1989, file: !41, line: 749, type: !44)
!1992 = !DILocalVariable(name: "g", scope: !1989, file: !41, line: 750, type: !157)
!1993 = !DILocation(line: 0, scope: !1989)
!1994 = !DILocation(line: 0, scope: !737, inlinedAt: !1995)
!1995 = distinct !DILocation(line: 750, column: 41, scope: !1989)
!1996 = !DILocation(line: 0, scope: !657, inlinedAt: !1997)
!1997 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !1995)
!1998 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !1997)
!1999 = !DILocation(line: 0, scope: !411, inlinedAt: !2000)
!2000 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !1997)
!2001 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2000)
!2002 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2000, atomGroup: 1, atomRank: 2)
!2003 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !1995, atomGroup: 1, atomRank: 2)
!2004 = !DILocation(line: 750, column: 41, scope: !1989, atomGroup: 1, atomRank: 2)
!2005 = !DILocation(line: 752, column: 12, scope: !2006)
!2006 = distinct !DILexicalBlock(scope: !1989, file: !41, line: 752, column: 9)
!2007 = !DILocation(line: 752, column: 24, scope: !2006)
!2008 = !DILocation(line: 752, column: 19, scope: !2006, atomGroup: 2, atomRank: 2)
!2009 = !DILocation(line: 756, column: 1, scope: !1989, atomGroup: 5, atomRank: 1)
!2010 = distinct !DISubprogram(name: "BtlMember_IsKiFull", scope: !41, file: !41, line: 759, type: !792, scopeLine: 759, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2011, keyInstructions: true)
!2011 = !{!2012, !2013}
!2012 = !DILocalVariable(name: "chr", arg: 1, scope: !2010, file: !41, line: 759, type: !44)
!2013 = !DILocalVariable(name: "g", scope: !2010, file: !41, line: 760, type: !157)
!2014 = !DILocation(line: 0, scope: !2010)
!2015 = !DILocation(line: 0, scope: !737, inlinedAt: !2016)
!2016 = distinct !DILocation(line: 760, column: 41, scope: !2010)
!2017 = !DILocation(line: 0, scope: !657, inlinedAt: !2018)
!2018 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2016)
!2019 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2018)
!2020 = !DILocation(line: 0, scope: !411, inlinedAt: !2021)
!2021 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2018)
!2022 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2021)
!2023 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2021, atomGroup: 1, atomRank: 2)
!2024 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2016, atomGroup: 1, atomRank: 2)
!2025 = !DILocation(line: 760, column: 41, scope: !2010, atomGroup: 1, atomRank: 2)
!2026 = !DILocation(line: 762, column: 12, scope: !2027)
!2027 = distinct !DILexicalBlock(scope: !2010, file: !41, line: 762, column: 9)
!2028 = !DILocation(line: 762, column: 20, scope: !2027)
!2029 = !DILocation(line: 762, column: 15, scope: !2027, atomGroup: 2, atomRank: 2)
!2030 = !DILocation(line: 766, column: 1, scope: !2010, atomGroup: 5, atomRank: 1)
!2031 = distinct !DISubprogram(name: "BtlMember_IsMaxPowerFull", scope: !41, file: !41, line: 769, type: !792, scopeLine: 769, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2032, keyInstructions: true)
!2032 = !{!2033}
!2033 = !DILocalVariable(name: "chr", arg: 1, scope: !2031, file: !41, line: 769, type: !44)
!2034 = !DILocation(line: 0, scope: !2031)
!2035 = !DILocation(line: 0, scope: !737, inlinedAt: !2036)
!2036 = distinct !DILocation(line: 770, column: 9, scope: !2037)
!2037 = distinct !DILexicalBlock(scope: !2031, file: !41, line: 770, column: 9)
!2038 = !DILocation(line: 0, scope: !657, inlinedAt: !2039)
!2039 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2036)
!2040 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2039)
!2041 = !DILocation(line: 0, scope: !411, inlinedAt: !2042)
!2042 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2039)
!2043 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2042)
!2044 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2042, atomGroup: 1, atomRank: 2)
!2045 = !DILocation(line: 770, column: 40, scope: !2037)
!2046 = !DILocation(line: 770, column: 49, scope: !2037, atomGroup: 1, atomRank: 2)
!2047 = !DILocation(line: 774, column: 1, scope: !2031, atomGroup: 4, atomRank: 1)
!2048 = distinct !DISubprogram(name: "BtlMember_IsHealthEmpty", scope: !41, file: !41, line: 777, type: !792, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2049, keyInstructions: true)
!2049 = !{!2050}
!2050 = !DILocalVariable(name: "chr", arg: 1, scope: !2048, file: !41, line: 777, type: !44)
!2051 = !DILocation(line: 0, scope: !2048)
!2052 = !DILocation(line: 0, scope: !737, inlinedAt: !2053)
!2053 = distinct !DILocation(line: 778, column: 12, scope: !2048)
!2054 = !DILocation(line: 0, scope: !657, inlinedAt: !2055)
!2055 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2053)
!2056 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2055)
!2057 = !DILocation(line: 0, scope: !411, inlinedAt: !2058)
!2058 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2055)
!2059 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2058)
!2060 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2058, atomGroup: 1, atomRank: 2)
!2061 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2053, atomGroup: 1, atomRank: 2)
!2062 = !DILocation(line: 778, column: 43, scope: !2048)
!2063 = !DILocation(line: 778, column: 50, scope: !2048, atomGroup: 1, atomRank: 3)
!2064 = !DILocation(line: 778, column: 50, scope: !2048, atomGroup: 1, atomRank: 2)
!2065 = !DILocation(line: 778, column: 5, scope: !2048, atomGroup: 1, atomRank: 1)
!2066 = distinct !DISubprogram(name: "BtlMember_IsKiEmpty", scope: !41, file: !41, line: 782, type: !792, scopeLine: 782, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2067, keyInstructions: true)
!2067 = !{!2068}
!2068 = !DILocalVariable(name: "chr", arg: 1, scope: !2066, file: !41, line: 782, type: !44)
!2069 = !DILocation(line: 0, scope: !2066)
!2070 = !DILocation(line: 0, scope: !737, inlinedAt: !2071)
!2071 = distinct !DILocation(line: 783, column: 12, scope: !2066)
!2072 = !DILocation(line: 0, scope: !657, inlinedAt: !2073)
!2073 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2071)
!2074 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2073)
!2075 = !DILocation(line: 0, scope: !411, inlinedAt: !2076)
!2076 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2073)
!2077 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2076)
!2078 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2076, atomGroup: 1, atomRank: 2)
!2079 = !DILocation(line: 783, column: 43, scope: !2066)
!2080 = !DILocation(line: 783, column: 46, scope: !2066, atomGroup: 1, atomRank: 3)
!2081 = !DILocation(line: 783, column: 46, scope: !2066, atomGroup: 1, atomRank: 2)
!2082 = !DILocation(line: 783, column: 5, scope: !2066, atomGroup: 1, atomRank: 1)
!2083 = distinct !DISubprogram(name: "BtlMember_IsMaxPowerEmpty", scope: !41, file: !41, line: 787, type: !792, scopeLine: 787, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2084, keyInstructions: true)
!2084 = !{!2085}
!2085 = !DILocalVariable(name: "chr", arg: 1, scope: !2083, file: !41, line: 787, type: !44)
!2086 = !DILocation(line: 0, scope: !2083)
!2087 = !DILocation(line: 0, scope: !737, inlinedAt: !2088)
!2088 = distinct !DILocation(line: 788, column: 12, scope: !2083)
!2089 = !DILocation(line: 0, scope: !657, inlinedAt: !2090)
!2090 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2088)
!2091 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2090)
!2092 = !DILocation(line: 0, scope: !411, inlinedAt: !2093)
!2093 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2090)
!2094 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2093)
!2095 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2093, atomGroup: 1, atomRank: 2)
!2096 = !DILocation(line: 788, column: 43, scope: !2083)
!2097 = !DILocation(line: 788, column: 52, scope: !2083, atomGroup: 1, atomRank: 3)
!2098 = !DILocation(line: 788, column: 52, scope: !2083, atomGroup: 1, atomRank: 2)
!2099 = !DILocation(line: 788, column: 5, scope: !2083, atomGroup: 1, atomRank: 1)
!2100 = !DILocation(line: 0, scope: !1283)
!2101 = !DILocation(line: 0, scope: !1282)
!2102 = !DILocation(line: 0, scope: !840, inlinedAt: !2103)
!2103 = distinct !DILocation(line: 793, column: 63, scope: !1282)
!2104 = !DILocation(line: 311, column: 17, scope: !840, inlinedAt: !2103)
!2105 = !DILocation(line: 311, column: 17, scope: !840, inlinedAt: !2103, atomGroup: 1, atomRank: 2)
!2106 = !DILocation(line: 0, scope: !454, inlinedAt: !2107)
!2107 = distinct !DILocation(line: 793, column: 123, scope: !1282)
!2108 = !DILocation(line: 0, scope: !411, inlinedAt: !2109)
!2109 = distinct !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !2107)
!2110 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !2109)
!2111 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2109)
!2112 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2109, atomGroup: 1, atomRank: 2)
!2113 = !DILocation(line: 798, column: 36, scope: !454, inlinedAt: !2107, atomGroup: 1, atomRank: 2)
!2114 = !DILocation(line: 799, column: 24, scope: !454, inlinedAt: !2107)
!2115 = !DILocation(line: 801, column: 16, scope: !454, inlinedAt: !2107)
!2116 = !DILocation(line: 801, column: 26, scope: !454, inlinedAt: !2107)
!2117 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !2107)
!2118 = !DILocation(line: 801, column: 40, scope: !454, inlinedAt: !2107, atomGroup: 4, atomRank: 2)
!2119 = !DILocation(line: 793, column: 5, scope: !1283, atomGroup: 1, atomRank: 1)
!2120 = distinct !DISubprogram(name: "BtlMember_HasAnyListedAbility", scope: !41, file: !41, line: 805, type: !792, scopeLine: 805, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2121, keyInstructions: true)
!2121 = !{!2122, !2123, !2127}
!2122 = !DILocalVariable(name: "chr", arg: 1, scope: !2120, file: !41, line: 805, type: !44)
!2123 = !DILocalVariable(name: "list", scope: !2120, file: !41, line: 806, type: !2124)
!2124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 352, elements: !2125)
!2125 = !{!2126}
!2126 = !DISubrange(count: 11)
!2127 = !DILocalVariable(name: "i", scope: !2120, file: !41, line: 807, type: !11)
!2128 = distinct !DIAssignID()
!2129 = !DILocation(line: 0, scope: !2120)
!2130 = distinct !DIAssignID()
!2131 = !DILocation(line: 0, scope: !1283, inlinedAt: !2132)
!2132 = distinct !DILocation(line: 810, column: 13, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2134, file: !41, line: 810, column: 13)
!2134 = distinct !DILexicalBlock(scope: !2135, file: !41, line: 809, column: 30)
!2135 = distinct !DILexicalBlock(scope: !2120, file: !41, line: 809, column: 5)
!2136 = !DILocation(line: 0, scope: !1282, inlinedAt: !2132)
!2137 = !DILocation(line: 0, scope: !454, inlinedAt: !2138)
!2138 = distinct !DILocation(line: 793, column: 123, scope: !1282, inlinedAt: !2132)
!2139 = !DILocation(line: 801, column: 13, scope: !454, inlinedAt: !2138)
!2140 = !DILocation(line: 810, column: 13, scope: !2133, atomGroup: 5, atomRank: 1)
!2141 = !DILocation(line: 810, column: 13, scope: !2133, atomGroup: 234, atomRank: 1)
!2142 = !DILocation(line: 815, column: 1, scope: !2120, atomGroup: 10, atomRank: 1)
!2143 = distinct !DISubprogram(name: "Port_CombatDamageFrom", scope: !41, file: !41, line: 846, type: !2144, scopeLine: 846, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2146, keyInstructions: true)
!2144 = !DISubroutineType(types: !2145)
!2145 = !{!13, !755, !13, !13, !13}
!2146 = !{!2147, !2148, !2149, !2150}
!2147 = !DILocalVariable(name: "victim", arg: 1, scope: !2143, file: !41, line: 846, type: !755)
!2148 = !DILocalVariable(name: "amount", arg: 2, scope: !2143, file: !41, line: 846, type: !13)
!2149 = !DILocalVariable(name: "flags", arg: 3, scope: !2143, file: !41, line: 846, type: !13)
!2150 = !DILocalVariable(name: "attacker", arg: 4, scope: !2143, file: !41, line: 846, type: !13)
!2151 = !DILocation(line: 0, scope: !2143)
!2152 = !DILocalVariable(name: "victim", arg: 1, scope: !2153, file: !41, line: 828, type: !755)
!2153 = distinct !DISubprogram(name: "combat_damage_with_profile", scope: !41, file: !41, line: 828, type: !2154, scopeLine: 828, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2156, keyInstructions: true)
!2154 = !DISubroutineType(types: !2155)
!2155 = !{!13, !755, !13, !13, !13, !13, !13}
!2156 = !{!2152, !2157, !2158, !2159, !2160, !2161, !2162, !2164, !2165, !2167}
!2157 = !DILocalVariable(name: "amount", arg: 2, scope: !2153, file: !41, line: 828, type: !13)
!2158 = !DILocalVariable(name: "flags", arg: 3, scope: !2153, file: !41, line: 828, type: !13)
!2159 = !DILocalVariable(name: "attacker", arg: 4, scope: !2153, file: !41, line: 828, type: !13)
!2160 = !DILocalVariable(name: "profile", arg: 5, scope: !2153, file: !41, line: 828, type: !13)
!2161 = !DILocalVariable(name: "costume", arg: 6, scope: !2153, file: !41, line: 828, type: !13)
!2162 = !DILocalVariable(name: "chr", scope: !2153, file: !41, line: 830, type: !2163)
!2163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!2164 = !DILocalVariable(name: "gap", scope: !2153, file: !41, line: 832, type: !35)
!2165 = !DILocalVariable(name: "before", scope: !2166, file: !41, line: 843, type: !13)
!2166 = distinct !DILexicalBlock(scope: !2153, file: !41, line: 843, column: 5)
!2167 = !DILocalVariable(name: "result", scope: !2166, file: !41, line: 843, type: !13)
!2168 = !DILocation(line: 0, scope: !2153, inlinedAt: !2169)
!2169 = distinct !DILocation(line: 847, column: 12, scope: !2143)
!2170 = !DILocation(line: 830, column: 41, scope: !2153, inlinedAt: !2169, atomGroup: 1, atomRank: 2)
!2171 = !DILocation(line: 835, column: 18, scope: !2153, inlinedAt: !2169, atomGroup: 3, atomRank: 2)
!2172 = !DILocation(line: 835, column: 11, scope: !2153, inlinedAt: !2169, atomGroup: 3, atomRank: 1)
!2173 = !DILocation(line: 835, column: 68, scope: !2153, inlinedAt: !2169)
!2174 = !DILocation(line: 835, column: 24, scope: !2153, inlinedAt: !2169)
!2175 = !DILocation(line: 836, column: 9, scope: !2176, inlinedAt: !2169, atomGroup: 4, atomRank: 2)
!2176 = distinct !DILexicalBlock(scope: !2153, file: !41, line: 836, column: 9)
!2177 = !DILocation(line: 836, column: 9, scope: !2176, inlinedAt: !2169, atomGroup: 4, atomRank: 1)
!2178 = !DILocation(line: 0, scope: !737, inlinedAt: !2179)
!2179 = distinct !DILocation(line: 837, column: 13, scope: !2180, inlinedAt: !2169)
!2180 = distinct !DILexicalBlock(scope: !2181, file: !41, line: 837, column: 13)
!2181 = distinct !DILexicalBlock(scope: !2176, file: !41, line: 836, column: 14)
!2182 = !DILocation(line: 0, scope: !657, inlinedAt: !2183)
!2183 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2179)
!2184 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2183)
!2185 = !DILocation(line: 0, scope: !411, inlinedAt: !2186)
!2186 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2183)
!2187 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2186)
!2188 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2186, atomGroup: 1, atomRank: 2)
!2189 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2179, atomGroup: 1, atomRank: 2)
!2190 = !DILocation(line: 837, column: 44, scope: !2180, inlinedAt: !2169)
!2191 = !DILocation(line: 837, column: 51, scope: !2180, inlinedAt: !2169, atomGroup: 5, atomRank: 2)
!2192 = !DILocation(line: 837, column: 51, scope: !2180, inlinedAt: !2169, atomGroup: 5, atomRank: 1)
!2193 = !DILocation(line: 840, column: 24, scope: !2181, inlinedAt: !2169)
!2194 = !DILocation(line: 840, column: 22, scope: !2181, inlinedAt: !2169, atomGroup: 8, atomRank: 2)
!2195 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2169, atomGroup: 8, atomRank: 1)
!2196 = !DILocation(line: 840, column: 46, scope: !2181, inlinedAt: !2169)
!2197 = !DILocation(line: 840, column: 44, scope: !2181, inlinedAt: !2169)
!2198 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2169)
!2199 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2169, atomGroup: 7, atomRank: 2)
!2200 = !DILocation(line: 841, column: 15, scope: !2181, inlinedAt: !2169, atomGroup: 9, atomRank: 2)
!2201 = !DILocation(line: 842, column: 5, scope: !2181, inlinedAt: !2169)
!2202 = !DILocation(line: 0, scope: !737, inlinedAt: !2203)
!2203 = distinct !DILocation(line: 843, column: 57, scope: !2166, inlinedAt: !2169)
!2204 = !DILocation(line: 0, scope: !657, inlinedAt: !2205)
!2205 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2203)
!2206 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2205)
!2207 = !DILocation(line: 0, scope: !411, inlinedAt: !2208)
!2208 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2205)
!2209 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2208)
!2210 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2208, atomGroup: 1, atomRank: 2)
!2211 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2203, atomGroup: 1, atomRank: 2)
!2212 = !DILocation(line: 843, column: 88, scope: !2166, inlinedAt: !2169, atomGroup: 10, atomRank: 2)
!2213 = !DILocation(line: 0, scope: !2166, inlinedAt: !2169)
!2214 = !DILocation(line: 843, column: 106, scope: !2166, inlinedAt: !2169, atomGroup: 11, atomRank: 2)
!2215 = !DILocation(line: 0, scope: !737, inlinedAt: !2216)
!2216 = distinct !DILocation(line: 843, column: 164, scope: !2217, inlinedAt: !2169)
!2217 = distinct !DILexicalBlock(scope: !2166, file: !41, line: 843, column: 164)
!2218 = !DILocation(line: 0, scope: !657, inlinedAt: !2219)
!2219 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2216)
!2220 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2219)
!2221 = !DILocation(line: 0, scope: !411, inlinedAt: !2222)
!2222 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2219)
!2223 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2222)
!2224 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2222, atomGroup: 1, atomRank: 2)
!2225 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2216, atomGroup: 1, atomRank: 2)
!2226 = !DILocation(line: 843, column: 195, scope: !2217, inlinedAt: !2169)
!2227 = !DILocation(line: 843, column: 201, scope: !2217, inlinedAt: !2169, atomGroup: 12, atomRank: 2)
!2228 = !DILocation(line: 843, column: 201, scope: !2217, inlinedAt: !2169, atomGroup: 12, atomRank: 1)
!2229 = !DILocation(line: 843, column: 242, scope: !2217, inlinedAt: !2169)
!2230 = !DILocation(line: 843, column: 209, scope: !2217, inlinedAt: !2169)
!2231 = !DILocation(line: 847, column: 5, scope: !2143, atomGroup: 1, atomRank: 1)
!2232 = distinct !DISubprogram(name: "Port_GrabDiscardDamage", scope: !41, file: !41, line: 885, type: !2233, scopeLine: 885, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2235, keyInstructions: true)
!2233 = !DISubroutineType(types: !2234)
!2234 = !{null, !13}
!2235 = !{!2236, !2237}
!2236 = !DILocalVariable(name: "actor", arg: 1, scope: !2232, file: !41, line: 885, type: !13)
!2237 = !DILocalVariable(name: "chr", scope: !2232, file: !41, line: 886, type: !2163)
!2238 = !DILocation(line: 0, scope: !2232)
!2239 = !DILocation(line: 886, column: 41, scope: !2232, atomGroup: 1, atomRank: 3)
!2240 = !DILocation(line: 886, column: 41, scope: !2232, atomGroup: 1, atomRank: 2)
!2241 = !DILocation(line: 888, column: 18, scope: !2232)
!2242 = !DILocation(line: 888, column: 12, scope: !2232)
!2243 = !DILocation(line: 888, column: 5, scope: !2232)
!2244 = !DILocation(line: 889, column: 16, scope: !2232)
!2245 = !DILocation(line: 889, column: 26, scope: !2232, atomGroup: 2, atomRank: 1)
!2246 = !DILocation(line: 890, column: 1, scope: !2232, atomGroup: 3, atomRank: 1)
!2247 = !DISubprogram(name: "BtlChar_Get", scope: !41, file: !41, line: 40, type: !2248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2248 = !DISubroutineType(types: !2249)
!2249 = !{!44, !11}
!2250 = distinct !DISubprogram(name: "BtlMembers_UpdateQueuedDamage", scope: !41, file: !41, line: 894, type: !2251, scopeLine: 894, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2253, keyInstructions: true)
!2251 = !DISubroutineType(types: !2252)
!2252 = !{null}
!2253 = !{!2254, !2255, !2258, !2259, !2260, !2261, !2266, !2267, !2268, !2271}
!2254 = !DILocalVariable(name: "i", scope: !2250, file: !41, line: 895, type: !11)
!2255 = !DILocalVariable(name: "chr", scope: !2256, file: !41, line: 898, type: !2163)
!2256 = distinct !DILexicalBlock(scope: !2257, file: !41, line: 897, column: 46)
!2257 = distinct !DILexicalBlock(scope: !2250, file: !41, line: 897, column: 5)
!2258 = !DILocalVariable(name: "other", scope: !2256, file: !41, line: 899, type: !2163)
!2259 = !DILocalVariable(name: "active", scope: !2256, file: !41, line: 900, type: !11)
!2260 = !DILocalVariable(name: "frame", scope: !2256, file: !41, line: 901, type: !11)
!2261 = !DILocalVariable(name: "amount", scope: !2262, file: !41, line: 940, type: !11)
!2262 = distinct !DILexicalBlock(scope: !2263, file: !41, line: 939, column: 45)
!2263 = distinct !DILexicalBlock(scope: !2264, file: !41, line: 939, column: 17)
!2264 = distinct !DILexicalBlock(scope: !2265, file: !41, line: 938, column: 53)
!2265 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 938, column: 13)
!2266 = !DILocalVariable(name: "flags", scope: !2262, file: !41, line: 941, type: !11)
!2267 = !DILocalVariable(name: "lost", scope: !2262, file: !41, line: 942, type: !11)
!2268 = !DILocalVariable(name: "amount", scope: !2269, file: !41, line: 964, type: !11)
!2269 = distinct !DILexicalBlock(scope: !2270, file: !41, line: 963, column: 41)
!2270 = distinct !DILexicalBlock(scope: !2264, file: !41, line: 963, column: 17)
!2271 = !DILocalVariable(name: "lost", scope: !2269, file: !41, line: 965, type: !11)
!2272 = !DILocation(line: 0, scope: !2250)
!2273 = !DILocation(line: 897, column: 21, scope: !2257)
!2274 = !DILocation(line: 897, column: 19, scope: !2257, atomGroup: 255, atomRank: 1)
!2275 = !DILocation(line: 897, column: 5, scope: !2250, atomGroup: 256, atomRank: 1)
!2276 = !DILocation(line: 898, column: 45, scope: !2256, atomGroup: 4, atomRank: 3)
!2277 = !DILocation(line: 898, column: 45, scope: !2256, atomGroup: 4, atomRank: 2)
!2278 = !DILocation(line: 0, scope: !2256)
!2279 = !DILocation(line: 903, column: 13, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 903, column: 13)
!2281 = !DILocation(line: 903, column: 13, scope: !2280, atomGroup: 5, atomRank: 2)
!2282 = !DILocation(line: 903, column: 13, scope: !2280, atomGroup: 5, atomRank: 1)
!2283 = !DILocation(line: 0, scope: !40, inlinedAt: !2284)
!2284 = distinct !DILocation(line: 907, column: 9, scope: !2256)
!2285 = !DILocation(line: 872, column: 5, scope: !2286, inlinedAt: !2284)
!2286 = distinct !DILexicalBlock(scope: !40, file: !41, line: 872, column: 5)
!2287 = !DILocation(line: 872, column: 5, scope: !2286, inlinedAt: !2284, atomGroup: 2, atomRank: 2)
!2288 = !DILocation(line: 872, column: 25, scope: !2286, inlinedAt: !2284, atomGroup: 2, atomRank: 1)
!2289 = !DILocation(line: 872, column: 27, scope: !2286, inlinedAt: !2284)
!2290 = !DILocation(line: 872, column: 27, scope: !2286, inlinedAt: !2284, atomGroup: 3, atomRank: 2)
!2291 = !DILocation(line: 872, column: 51, scope: !2286, inlinedAt: !2284, atomGroup: 3, atomRank: 1)
!2292 = !DILocation(line: 872, column: 54, scope: !2286, inlinedAt: !2284)
!2293 = !DILocation(line: 872, column: 54, scope: !2286, inlinedAt: !2284, atomGroup: 4, atomRank: 2)
!2294 = !DILocation(line: 872, column: 72, scope: !2286, inlinedAt: !2284, atomGroup: 4, atomRank: 1)
!2295 = !DILocation(line: 872, column: 74, scope: !2286, inlinedAt: !2284)
!2296 = !DILocation(line: 872, column: 74, scope: !2286, inlinedAt: !2284, atomGroup: 5, atomRank: 2)
!2297 = !DILocation(line: 872, column: 90, scope: !2286, inlinedAt: !2284, atomGroup: 5, atomRank: 1)
!2298 = !DILocation(line: 872, column: 92, scope: !2286, inlinedAt: !2284)
!2299 = !DILocation(line: 872, column: 92, scope: !2286, inlinedAt: !2284, atomGroup: 6, atomRank: 2)
!2300 = !DILocation(line: 872, column: 90, scope: !2286, inlinedAt: !2284, atomGroup: 6, atomRank: 1)
!2301 = !DILocation(line: 873, column: 6, scope: !2302, inlinedAt: !2284)
!2302 = distinct !DILexicalBlock(scope: !40, file: !41, line: 873, column: 5)
!2303 = !DILocation(line: 873, column: 6, scope: !2302, inlinedAt: !2284, atomGroup: 8, atomRank: 2)
!2304 = !DILocation(line: 873, column: 29, scope: !2302, inlinedAt: !2284, atomGroup: 8, atomRank: 1)
!2305 = !DILocation(line: 873, column: 51, scope: !2302, inlinedAt: !2284)
!2306 = !DILocation(line: 873, column: 31, scope: !2302, inlinedAt: !2284)
!2307 = !DILocation(line: 873, column: 31, scope: !2302, inlinedAt: !2284, atomGroup: 9, atomRank: 2)
!2308 = !DILocation(line: 873, column: 56, scope: !2302, inlinedAt: !2284, atomGroup: 9, atomRank: 1)
!2309 = !DILocation(line: 873, column: 83, scope: !2302, inlinedAt: !2284)
!2310 = !DILocation(line: 873, column: 58, scope: !2302, inlinedAt: !2284)
!2311 = !DILocation(line: 873, column: 58, scope: !2302, inlinedAt: !2284, atomGroup: 10, atomRank: 2)
!2312 = !DILocation(line: 873, column: 56, scope: !2302, inlinedAt: !2284, atomGroup: 10, atomRank: 1)
!2313 = !DILocation(line: 0, scope: !737, inlinedAt: !2314)
!2314 = distinct !DILocation(line: 874, column: 4, scope: !40, inlinedAt: !2284)
!2315 = !DILocation(line: 0, scope: !657, inlinedAt: !2316)
!2316 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2314)
!2317 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2316)
!2318 = !DILocation(line: 0, scope: !411, inlinedAt: !2319)
!2319 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2316)
!2320 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2319)
!2321 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2319, atomGroup: 1, atomRank: 2)
!2322 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2314, atomGroup: 1, atomRank: 2)
!2323 = !DILocation(line: 874, column: 4, scope: !40, inlinedAt: !2284, atomGroup: 12, atomRank: 2)
!2324 = !DILocation(line: 874, column: 40, scope: !2325, inlinedAt: !2284)
!2325 = distinct !DILexicalBlock(scope: !40, file: !41, line: 874, column: 37)
!2326 = !DILocation(line: 874, column: 46, scope: !2325, inlinedAt: !2284, atomGroup: 13, atomRank: 2)
!2327 = !DILocation(line: 874, column: 46, scope: !2325, inlinedAt: !2284, atomGroup: 13, atomRank: 1)
!2328 = !DILocation(line: 875, column: 8, scope: !40, inlinedAt: !2284, atomGroup: 15, atomRank: 2)
!2329 = !DILocation(line: 875, column: 28, scope: !40, inlinedAt: !2284, atomGroup: 16, atomRank: 3)
!2330 = !DILocation(line: 875, column: 28, scope: !40, inlinedAt: !2284, atomGroup: 16, atomRank: 2)
!2331 = !DILocation(line: 877, column: 10, scope: !185, inlinedAt: !2284, atomGroup: 17, atomRank: 2)
!2332 = !DILocation(line: 877, column: 13, scope: !185, inlinedAt: !2284, atomGroup: 17, atomRank: 1)
!2333 = !DILocation(line: 0, scope: !184, inlinedAt: !2284)
!2334 = !DILocation(line: 877, column: 73, scope: !184, inlinedAt: !2284, atomGroup: 19, atomRank: 2)
!2335 = !DILocalVariable(name: "stage", arg: 1, scope: !2336, file: !2337, line: 7, type: !13)
!2336 = distinct !DISubprogram(name: "ENV_Liquid", scope: !2337, file: !2337, line: 7, type: !2338, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2340, keyInstructions: true)
!2337 = !DIFile(filename: "port/include/mod_environment_rules.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!2338 = !DISubroutineType(types: !2339)
!2339 = !{!13, !13, !13, !19, !19, !186}
!2340 = !{!2335, !2341, !2342, !2343, !2344}
!2341 = !DILocalVariable(name: "has", arg: 2, scope: !2336, file: !2337, line: 7, type: !13)
!2342 = !DILocalVariable(name: "native", arg: 3, scope: !2336, file: !2337, line: 7, type: !19)
!2343 = !DILocalVariable(name: "radius", arg: 4, scope: !2336, file: !2337, line: 7, type: !19)
!2344 = !DILocalVariable(name: "out", arg: 5, scope: !2336, file: !2337, line: 7, type: !186)
!2345 = !DILocation(line: 0, scope: !2336, inlinedAt: !2346)
!2346 = distinct !DILocation(line: 877, column: 127, scope: !184, inlinedAt: !2284)
!2347 = !DILocation(line: 10, column: 12, scope: !2348, inlinedAt: !2346, atomGroup: 3, atomRank: 2)
!2348 = distinct !DILexicalBlock(scope: !2349, file: !2337, line: 10, column: 6)
!2349 = distinct !DILexicalBlock(scope: !2350, file: !2337, line: 8, column: 14)
!2350 = distinct !DILexicalBlock(scope: !2336, file: !2337, line: 8, column: 5)
!2351 = !DILocation(line: 10, column: 12, scope: !2348, inlinedAt: !2346, atomGroup: 3, atomRank: 1)
!2352 = !DILocation(line: 11, column: 12, scope: !2353, inlinedAt: !2346, atomGroup: 5, atomRank: 2)
!2353 = distinct !DILexicalBlock(scope: !2349, file: !2337, line: 11, column: 6)
!2354 = !DILocation(line: 11, column: 12, scope: !2353, inlinedAt: !2346, atomGroup: 5, atomRank: 1)
!2355 = !DILocation(line: 877, column: 174, scope: !185, inlinedAt: !2284, atomGroup: 21, atomRank: 1)
!2356 = !DILocation(line: 877, column: 190, scope: !185, inlinedAt: !2284)
!2357 = !DILocation(line: 877, column: 198, scope: !185, inlinedAt: !2284)
!2358 = !DILocation(line: 877, column: 191, scope: !185, inlinedAt: !2284, atomGroup: 23, atomRank: 3)
!2359 = !DILocation(line: 877, column: 191, scope: !185, inlinedAt: !2284, atomGroup: 23, atomRank: 2)
!2360 = !DILocation(line: 877, column: 178, scope: !185, inlinedAt: !2284)
!2361 = !DILocation(line: 878, column: 68, scope: !190, inlinedAt: !2284)
!2362 = !DILocation(line: 878, column: 43, scope: !190, inlinedAt: !2284)
!2363 = !DILocalVariable(name: "id", arg: 1, scope: !2364, file: !2337, line: 4, type: !13)
!2364 = distinct !DISubprogram(name: "ENV_Buu", scope: !2337, file: !2337, line: 4, type: !628, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2365, keyInstructions: true)
!2365 = !{!2363}
!2366 = !DILocation(line: 0, scope: !2364, inlinedAt: !2367)
!2367 = distinct !DILocation(line: 878, column: 35, scope: !190, inlinedAt: !2284)
!2368 = !DILocation(line: 4, column: 43, scope: !2364, inlinedAt: !2367, atomGroup: 2, atomRank: 1)
!2369 = !DILocation(line: 878, column: 106, scope: !190, inlinedAt: !2284, atomGroup: 26, atomRank: 3)
!2370 = !DILocation(line: 0, scope: !190, inlinedAt: !2284)
!2371 = !DILocation(line: 878, column: 169, scope: !190, inlinedAt: !2284)
!2372 = !DILocation(line: 878, column: 169, scope: !190, inlinedAt: !2284, atomGroup: 28, atomRank: 2)
!2373 = !DILocalVariable(name: "maxHp", arg: 1, scope: !2374, file: !2337, line: 18, type: !13)
!2374 = distinct !DISubprogram(name: "ENV_Amount", scope: !2337, file: !2337, line: 18, type: !2375, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2377, keyInstructions: true)
!2375 = !DISubroutineType(types: !2376)
!2376 = !{!13, !13, !13, !13, !13}
!2377 = !{!2373, !2378, !2379, !2380, !2381}
!2378 = !DILocalVariable(name: "lava", arg: 2, scope: !2374, file: !2337, line: 18, type: !13)
!2379 = !DILocalVariable(name: "inside", arg: 3, scope: !2374, file: !2337, line: 18, type: !13)
!2380 = !DILocalVariable(name: "buu", arg: 4, scope: !2374, file: !2337, line: 18, type: !13)
!2381 = !DILocalVariable(name: "amount", scope: !2374, file: !2337, line: 19, type: !13)
!2382 = !DILocation(line: 0, scope: !2374, inlinedAt: !2383)
!2383 = distinct !DILocation(line: 878, column: 181, scope: !190, inlinedAt: !2284)
!2384 = !DILocation(line: 19, column: 21, scope: !2385, inlinedAt: !2383, atomGroup: 1, atomRank: 2)
!2385 = distinct !DILexicalBlock(scope: !2374, file: !2337, line: 19, column: 16)
!2386 = !DILocation(line: 19, column: 21, scope: !2385, inlinedAt: !2383, atomGroup: 1, atomRank: 1)
!2387 = !DILocation(line: 20, column: 5, scope: !2388, inlinedAt: !2383, atomGroup: 3, atomRank: 2)
!2388 = distinct !DILexicalBlock(scope: !2374, file: !2337, line: 20, column: 5)
!2389 = !DILocation(line: 20, column: 5, scope: !2388, inlinedAt: !2383, atomGroup: 3, atomRank: 1)
!2390 = !DILocation(line: 20, column: 23, scope: !2391, inlinedAt: !2383, atomGroup: 4, atomRank: 2)
!2391 = distinct !DILexicalBlock(scope: !2388, file: !2337, line: 20, column: 10)
!2392 = !DILocation(line: 20, column: 40, scope: !2391, inlinedAt: !2383, atomGroup: 6, atomRank: 2)
!2393 = !DILocation(line: 20, column: 34, scope: !2391, inlinedAt: !2383, atomGroup: 6, atomRank: 1)
!2394 = !DILocation(line: 20, column: 27, scope: !2391, inlinedAt: !2383, atomGroup: 5, atomRank: 1)
!2395 = !DILocation(line: 21, column: 5, scope: !2396, inlinedAt: !2383, atomGroup: 7, atomRank: 1)
!2396 = distinct !DILexicalBlock(scope: !2374, file: !2337, line: 21, column: 5)
!2397 = !DILocation(line: 879, column: 101, scope: !2398, inlinedAt: !2284, atomGroup: 29, atomRank: 1)
!2398 = distinct !DILexicalBlock(scope: !2399, file: !41, line: 879, column: 93)
!2399 = distinct !DILexicalBlock(scope: !40, file: !41, line: 879, column: 2)
!2400 = !DILocation(line: 879, column: 108, scope: !2398, inlinedAt: !2284)
!2401 = !DILocation(line: 879, column: 115, scope: !2398, inlinedAt: !2284, atomGroup: 30, atomRank: 1)
!2402 = !DILocation(line: 879, column: 133, scope: !2398, inlinedAt: !2284)
!2403 = !DILocation(line: 879, column: 133, scope: !2398, inlinedAt: !2284, atomGroup: 32, atomRank: 2)
!2404 = !DILocation(line: 879, column: 148, scope: !2398, inlinedAt: !2284, atomGroup: 32, atomRank: 1)
!2405 = !DILocation(line: 879, column: 150, scope: !2398, inlinedAt: !2284)
!2406 = !DILocation(line: 879, column: 165, scope: !2398, inlinedAt: !2284, atomGroup: 33, atomRank: 2)
!2407 = !DILocation(line: 879, column: 129, scope: !2398, inlinedAt: !2284, atomGroup: 33, atomRank: 1)
!2408 = !DILocation(line: 879, column: 189, scope: !2409, inlinedAt: !2284, atomGroup: 34, atomRank: 1)
!2409 = distinct !DILexicalBlock(scope: !2398, file: !41, line: 879, column: 173)
!2410 = !DILocation(line: 879, column: 192, scope: !2409, inlinedAt: !2284)
!2411 = !DILocation(line: 879, column: 207, scope: !2409, inlinedAt: !2284, atomGroup: 35, atomRank: 1)
!2412 = !DILocation(line: 879, column: 283, scope: !2409, inlinedAt: !2284, atomGroup: 36, atomRank: 2)
!2413 = !DILocation(line: 879, column: 283, scope: !2409, inlinedAt: !2284, atomGroup: 36, atomRank: 1)
!2414 = !DILocation(line: 879, column: 298, scope: !2409, inlinedAt: !2284)
!2415 = !DILocation(line: 879, column: 299, scope: !2409, inlinedAt: !2284)
!2416 = !DILocation(line: 879, column: 285, scope: !2409, inlinedAt: !2284)
!2417 = !DILocation(line: 879, column: 283, scope: !2409, inlinedAt: !2284)
!2418 = !DILocation(line: 879, column: 318, scope: !2409, inlinedAt: !2284)
!2419 = !DILocation(line: 879, column: 307, scope: !2409, inlinedAt: !2284)
!2420 = !DILocation(line: 879, column: 213, scope: !2409, inlinedAt: !2284)
!2421 = !DILocation(line: 879, column: 330, scope: !2409, inlinedAt: !2284)
!2422 = !DILocation(line: 22, column: 14, scope: !2374, inlinedAt: !2383, atomGroup: 9, atomRank: 2)
!2423 = !DILocation(line: 22, column: 29, scope: !2424, inlinedAt: !2383, atomGroup: 10, atomRank: 2)
!2424 = distinct !DILexicalBlock(scope: !2374, file: !2337, line: 22, column: 23)
!2425 = !DILocation(line: 22, column: 50, scope: !2426, inlinedAt: !2383, atomGroup: 12, atomRank: 1)
!2426 = distinct !DILexicalBlock(scope: !2374, file: !2337, line: 22, column: 44)
!2427 = !DILocation(line: 22, column: 29, scope: !2424, inlinedAt: !2383, atomGroup: 10, atomRank: 1)
!2428 = !DILocation(line: 22, column: 73, scope: !2374, inlinedAt: !2383, atomGroup: 15, atomRank: 1)
!2429 = !DILocation(line: 880, column: 11, scope: !196, inlinedAt: !2284, atomGroup: 37, atomRank: 2)
!2430 = !DILocation(line: 880, column: 11, scope: !196, inlinedAt: !2284, atomGroup: 37, atomRank: 1)
!2431 = !DILocation(line: 0, scope: !195, inlinedAt: !2284)
!2432 = !DILocation(line: 880, column: 53, scope: !195, inlinedAt: !2284)
!2433 = !DILocation(line: 880, column: 49, scope: !195, inlinedAt: !2284, atomGroup: 39, atomRank: 2)
!2434 = !DILocation(line: 880, column: 90, scope: !2435, inlinedAt: !2284, atomGroup: 42, atomRank: 2)
!2435 = distinct !DILexicalBlock(scope: !195, file: !41, line: 880, column: 86)
!2436 = !DILocation(line: 880, column: 90, scope: !2435, inlinedAt: !2284, atomGroup: 42, atomRank: 1)
!2437 = !DILocation(line: 880, column: 24, scope: !195, inlinedAt: !2284, atomGroup: 38, atomRank: 2)
!2438 = !DILocation(line: 880, column: 67, scope: !2439, inlinedAt: !2284, atomGroup: 40, atomRank: 1)
!2439 = distinct !DILexicalBlock(scope: !195, file: !41, line: 880, column: 63)
!2440 = !DILocation(line: 0, scope: !1581, inlinedAt: !2441)
!2441 = distinct !DILocation(line: 880, column: 93, scope: !2435, inlinedAt: !2284)
!2442 = !DILocation(line: 0, scope: !737, inlinedAt: !2443)
!2443 = distinct !DILocation(line: 579, column: 41, scope: !1581, inlinedAt: !2441)
!2444 = !DILocation(line: 0, scope: !657, inlinedAt: !2445)
!2445 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2443)
!2446 = !DILocation(line: 0, scope: !411, inlinedAt: !2447)
!2447 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2445)
!2448 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2445)
!2449 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2447)
!2450 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2447, atomGroup: 1, atomRank: 2)
!2451 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2443, atomGroup: 1, atomRank: 2)
!2452 = !DILocation(line: 579, column: 41, scope: !1581, inlinedAt: !2441, atomGroup: 1, atomRank: 2)
!2453 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2441)
!2454 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2441, atomGroup: 3, atomRank: 2)
!2455 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2441, atomGroup: 3, atomRank: 1)
!2456 = !DILocation(line: 583, column: 28, scope: !1606, inlinedAt: !2441)
!2457 = !DILocation(line: 583, column: 23, scope: !1606, inlinedAt: !2441, atomGroup: 4, atomRank: 1)
!2458 = !DILocation(line: 0, scope: !1606, inlinedAt: !2441)
!2459 = !DILocation(line: 880, column: 93, scope: !2435, inlinedAt: !2284)
!2460 = !DILocation(line: 881, column: 16, scope: !2461, inlinedAt: !2284, atomGroup: 43, atomRank: 2)
!2461 = distinct !DILexicalBlock(scope: !196, file: !41, line: 881, column: 10)
!2462 = !DILocation(line: 881, column: 16, scope: !2461, inlinedAt: !2284, atomGroup: 43, atomRank: 1)
!2463 = !DILocation(line: 0, scope: !1076, inlinedAt: !2464)
!2464 = distinct !DILocation(line: 881, column: 19, scope: !2461, inlinedAt: !2284)
!2465 = !DILocation(line: 575, column: 72, scope: !1076, inlinedAt: !2464, atomGroup: 1, atomRank: 2)
!2466 = !DILocation(line: 881, column: 19, scope: !2461, inlinedAt: !2284)
!2467 = !DILocation(line: 909, column: 29, scope: !2256)
!2468 = !DILocation(line: 909, column: 17, scope: !2256, atomGroup: 7, atomRank: 3)
!2469 = !DILocation(line: 909, column: 17, scope: !2256, atomGroup: 7, atomRank: 2)
!2470 = !DILocation(line: 910, column: 13, scope: !2471)
!2471 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 910, column: 13)
!2472 = !DILocation(line: 910, column: 13, scope: !2471, atomGroup: 8, atomRank: 2)
!2473 = !DILocation(line: 910, column: 13, scope: !2471, atomGroup: 8, atomRank: 1)
!2474 = !DILocation(line: 911, column: 28, scope: !2475)
!2475 = distinct !DILexicalBlock(scope: !2476, file: !41, line: 911, column: 17)
!2476 = distinct !DILexicalBlock(scope: !2471, file: !41, line: 910, column: 49)
!2477 = !DILocation(line: 911, column: 33, scope: !2475, atomGroup: 9, atomRank: 2)
!2478 = !DILocation(line: 0, scope: !2475)
!2479 = !DILocation(line: 911, column: 33, scope: !2475, atomGroup: 9, atomRank: 1)
!2480 = !DILocation(line: 912, column: 58, scope: !2481)
!2481 = distinct !DILexicalBlock(scope: !2475, file: !41, line: 911, column: 39)
!2482 = !DILocation(line: 912, column: 17, scope: !2481)
!2483 = !DILocation(line: 913, column: 48, scope: !2481)
!2484 = !DILocation(line: 913, column: 28, scope: !2481)
!2485 = !DILocation(line: 913, column: 34, scope: !2481)
!2486 = !DILocation(line: 913, column: 34, scope: !2481, atomGroup: 10, atomRank: 2)
!2487 = !DILocation(line: 913, column: 34, scope: !2481, atomGroup: 10, atomRank: 1)
!2488 = !DILocation(line: 916, column: 13, scope: !2481)
!2489 = !DILocation(line: 917, column: 58, scope: !2490)
!2490 = distinct !DILexicalBlock(scope: !2475, file: !41, line: 916, column: 20)
!2491 = !DILocation(line: 917, column: 17, scope: !2490)
!2492 = !DILocation(line: 918, column: 34, scope: !2490, atomGroup: 11, atomRank: 1)
!2493 = !DILocation(line: 922, column: 28, scope: !2476)
!2494 = !DILocation(line: 922, column: 28, scope: !2476, atomGroup: 12, atomRank: 2)
!2495 = !DILocation(line: 922, column: 28, scope: !2476, atomGroup: 12, atomRank: 1)
!2496 = !DILocation(line: 923, column: 20, scope: !2476)
!2497 = !DILocation(line: 923, column: 27, scope: !2476, atomGroup: 13, atomRank: 1)
!2498 = !DILocation(line: 924, column: 17, scope: !2499)
!2499 = distinct !DILexicalBlock(scope: !2476, file: !41, line: 924, column: 17)
!2500 = !DILocation(line: 924, column: 17, scope: !2499, atomGroup: 14, atomRank: 2)
!2501 = !DILocation(line: 924, column: 17, scope: !2499, atomGroup: 14, atomRank: 1)
!2502 = !DILocation(line: 925, column: 31, scope: !2503, atomGroup: 15, atomRank: 1)
!2503 = distinct !DILexicalBlock(scope: !2499, file: !41, line: 924, column: 47)
!2504 = !DILocation(line: 926, column: 13, scope: !2503)
!2505 = !DILocation(line: 930, column: 31, scope: !2506)
!2506 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 930, column: 13)
!2507 = !DILocation(line: 930, column: 14, scope: !2506)
!2508 = !DILocation(line: 930, column: 51, scope: !2506)
!2509 = !DILocation(line: 930, column: 51, scope: !2506, atomGroup: 18, atomRank: 2)
!2510 = !DILocation(line: 930, column: 56, scope: !2506, atomGroup: 18, atomRank: 1)
!2511 = !DILocation(line: 930, column: 78, scope: !2506)
!2512 = !DILocation(line: 930, column: 61, scope: !2506)
!2513 = !DILocation(line: 930, column: 98, scope: !2506)
!2514 = !DILocation(line: 930, column: 98, scope: !2506, atomGroup: 19, atomRank: 2)
!2515 = !DILocation(line: 930, column: 56, scope: !2506, atomGroup: 19, atomRank: 1)
!2516 = !DILocation(line: 932, column: 21, scope: !2517, atomGroup: 21, atomRank: 3)
!2517 = distinct !DILexicalBlock(scope: !2506, file: !41, line: 930, column: 107)
!2518 = !DILocation(line: 932, column: 21, scope: !2517, atomGroup: 21, atomRank: 2)
!2519 = !DILocation(line: 933, column: 9, scope: !2517)
!2520 = !DILocation(line: 934, column: 43, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 934, column: 13)
!2522 = !DILocation(line: 934, column: 13, scope: !2521)
!2523 = !DILocation(line: 934, column: 13, scope: !2521, atomGroup: 22, atomRank: 2)
!2524 = !DILocation(line: 934, column: 50, scope: !2521, atomGroup: 22, atomRank: 1)
!2525 = !DILocation(line: 934, column: 86, scope: !2521)
!2526 = !DILocation(line: 934, column: 53, scope: !2521)
!2527 = !DILocation(line: 934, column: 53, scope: !2521, atomGroup: 23, atomRank: 2)
!2528 = !DILocation(line: 934, column: 50, scope: !2521, atomGroup: 23, atomRank: 1)
!2529 = !DILocation(line: 936, column: 54, scope: !2530)
!2530 = distinct !DILexicalBlock(scope: !2521, file: !41, line: 934, column: 94)
!2531 = !DILocation(line: 936, column: 21, scope: !2530, atomGroup: 25, atomRank: 3)
!2532 = !DILocation(line: 936, column: 21, scope: !2530, atomGroup: 25, atomRank: 2)
!2533 = !DILocation(line: 938, column: 20, scope: !2265, atomGroup: 252, atomRank: 1)
!2534 = !DILocation(line: 938, column: 20, scope: !2265, atomGroup: 26, atomRank: 1)
!2535 = !DILocation(line: 938, column: 34, scope: !2265)
!2536 = !DILocation(line: 938, column: 44, scope: !2265, atomGroup: 27, atomRank: 2)
!2537 = !DILocation(line: 938, column: 20, scope: !2265, atomGroup: 27, atomRank: 1)
!2538 = !DILocation(line: 939, column: 28, scope: !2263)
!2539 = !DILocation(line: 939, column: 40, scope: !2263, atomGroup: 28, atomRank: 2)
!2540 = !DILocation(line: 939, column: 40, scope: !2263, atomGroup: 28, atomRank: 1)
!2541 = !DILocation(line: 944, column: 32, scope: !2542)
!2542 = distinct !DILexicalBlock(scope: !2262, file: !41, line: 944, column: 21)
!2543 = !DILocation(line: 944, column: 48, scope: !2542, atomGroup: 29, atomRank: 2)
!2544 = !DILocation(line: 944, column: 48, scope: !2542, atomGroup: 29, atomRank: 1)
!2545 = !DILocation(line: 0, scope: !2542)
!2546 = !DILocation(line: 0, scope: !2262)
!2547 = !DILocation(line: 951, column: 36, scope: !2262)
!2548 = !DILocation(line: 951, column: 36, scope: !2262, atomGroup: 34, atomRank: 2)
!2549 = !DILocation(line: 952, column: 34, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2262, file: !41, line: 952, column: 21)
!2551 = !DILocation(line: 952, column: 39, scope: !2550, atomGroup: 35, atomRank: 2)
!2552 = !DILocation(line: 952, column: 39, scope: !2550, atomGroup: 35, atomRank: 1)
!2553 = !DILocation(line: 957, column: 24, scope: !2262, atomGroup: 38, atomRank: 2)
!2554 = !DILocation(line: 958, column: 22, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2262, file: !41, line: 958, column: 21)
!2556 = !DILocation(line: 958, column: 22, scope: !2555, atomGroup: 39, atomRank: 2)
!2557 = !DILocation(line: 0, scope: !1581, inlinedAt: !2558)
!2558 = distinct !DILocation(line: 959, column: 21, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2555, file: !41, line: 958, column: 52)
!2560 = !DILocation(line: 0, scope: !737, inlinedAt: !2561)
!2561 = distinct !DILocation(line: 579, column: 41, scope: !1581, inlinedAt: !2558)
!2562 = !DILocation(line: 0, scope: !657, inlinedAt: !2563)
!2563 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2561)
!2564 = !DILocation(line: 0, scope: !411, inlinedAt: !2565)
!2565 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2563)
!2566 = !DILocation(line: 958, column: 21, scope: !2555, atomGroup: 39, atomRank: 1)
!2567 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2563)
!2568 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2565)
!2569 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2565, atomGroup: 1, atomRank: 2)
!2570 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2561, atomGroup: 1, atomRank: 2)
!2571 = !DILocation(line: 579, column: 41, scope: !1581, inlinedAt: !2558, atomGroup: 1, atomRank: 2)
!2572 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2558)
!2573 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2558, atomGroup: 3, atomRank: 2)
!2574 = !DILocation(line: 582, column: 19, scope: !1602, inlinedAt: !2558, atomGroup: 3, atomRank: 1)
!2575 = !DILocation(line: 583, column: 28, scope: !1606, inlinedAt: !2558)
!2576 = !DILocation(line: 583, column: 23, scope: !1606, inlinedAt: !2558, atomGroup: 4, atomRank: 1)
!2577 = !DILocation(line: 0, scope: !1606, inlinedAt: !2558)
!2578 = !DILocation(line: 961, column: 24, scope: !2262)
!2579 = !DILocation(line: 961, column: 31, scope: !2262, atomGroup: 40, atomRank: 1)
!2580 = !DILocation(line: 962, column: 13, scope: !2262)
!2581 = !DILocation(line: 963, column: 28, scope: !2270)
!2582 = !DILocation(line: 963, column: 36, scope: !2270, atomGroup: 41, atomRank: 2)
!2583 = !DILocation(line: 963, column: 36, scope: !2270, atomGroup: 41, atomRank: 1)
!2584 = !DILocation(line: 967, column: 32, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2269, file: !41, line: 967, column: 21)
!2586 = !DILocation(line: 967, column: 44, scope: !2585, atomGroup: 42, atomRank: 2)
!2587 = !DILocation(line: 967, column: 44, scope: !2585, atomGroup: 42, atomRank: 1)
!2588 = !DILocation(line: 0, scope: !2585)
!2589 = !DILocation(line: 0, scope: !2269)
!2590 = !DILocation(line: 0, scope: !1716, inlinedAt: !2591)
!2591 = distinct !DILocation(line: 974, column: 24, scope: !2269)
!2592 = !DILocation(line: 0, scope: !737, inlinedAt: !2593)
!2593 = distinct !DILocation(line: 640, column: 41, scope: !1716, inlinedAt: !2591)
!2594 = !DILocation(line: 0, scope: !657, inlinedAt: !2595)
!2595 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2593)
!2596 = !DILocation(line: 0, scope: !411, inlinedAt: !2597)
!2597 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2595)
!2598 = !DILocation(line: 643, column: 16, scope: !1730, inlinedAt: !2591, atomGroup: 2, atomRank: 2)
!2599 = !DILocation(line: 643, column: 16, scope: !1730, inlinedAt: !2591, atomGroup: 2, atomRank: 1)
!2600 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2595)
!2601 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2597)
!2602 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2597, atomGroup: 1, atomRank: 2)
!2603 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2593, atomGroup: 1, atomRank: 2)
!2604 = !DILocation(line: 640, column: 41, scope: !1716, inlinedAt: !2591, atomGroup: 1, atomRank: 2)
!2605 = !DILocation(line: 646, column: 17, scope: !1716, inlinedAt: !2591)
!2606 = !DILocation(line: 646, column: 17, scope: !1716, inlinedAt: !2591, atomGroup: 4, atomRank: 2)
!2607 = !DILocation(line: 647, column: 8, scope: !1716, inlinedAt: !2591)
!2608 = !DILocation(line: 647, column: 17, scope: !1716, inlinedAt: !2591, atomGroup: 5, atomRank: 1)
!2609 = !DILocation(line: 648, column: 20, scope: !1716, inlinedAt: !2591, atomGroup: 6, atomRank: 2)
!2610 = !DILocation(line: 649, column: 15, scope: !1743, inlinedAt: !2591, atomGroup: 7, atomRank: 1)
!2611 = !DILocation(line: 652, column: 19, scope: !1716, inlinedAt: !2591, atomGroup: 9, atomRank: 2)
!2612 = !DILocation(line: 975, column: 22, scope: !2613)
!2613 = distinct !DILexicalBlock(scope: !2269, file: !41, line: 975, column: 21)
!2614 = !DILocation(line: 975, column: 22, scope: !2613, atomGroup: 48, atomRank: 2)
!2615 = !DILocation(line: 0, scope: !1629, inlinedAt: !2616)
!2616 = distinct !DILocation(line: 976, column: 21, scope: !2617)
!2617 = distinct !DILexicalBlock(scope: !2613, file: !41, line: 975, column: 52)
!2618 = !DILocation(line: 0, scope: !737, inlinedAt: !2619)
!2619 = distinct !DILocation(line: 599, column: 41, scope: !1629, inlinedAt: !2616)
!2620 = !DILocation(line: 0, scope: !657, inlinedAt: !2621)
!2621 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2619)
!2622 = !DILocation(line: 0, scope: !411, inlinedAt: !2623)
!2623 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2621)
!2624 = !DILocation(line: 975, column: 21, scope: !2613, atomGroup: 48, atomRank: 1)
!2625 = !DILocation(line: 975, column: 21, scope: !2613, atomGroup: 253, atomRank: 1)
!2626 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2621)
!2627 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2623)
!2628 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2623, atomGroup: 1, atomRank: 2)
!2629 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2619, atomGroup: 1, atomRank: 2)
!2630 = !DILocation(line: 599, column: 41, scope: !1629, inlinedAt: !2616, atomGroup: 1, atomRank: 2)
!2631 = !DILocation(line: 605, column: 8, scope: !1629, inlinedAt: !2616)
!2632 = !DILocation(line: 605, column: 11, scope: !1629, inlinedAt: !2616)
!2633 = !DILocation(line: 605, column: 11, scope: !1629, inlinedAt: !2616, atomGroup: 5, atomRank: 2)
!2634 = !DILocation(line: 606, column: 20, scope: !1655, inlinedAt: !2616)
!2635 = !DILocation(line: 606, column: 15, scope: !1655, inlinedAt: !2616, atomGroup: 6, atomRank: 1)
!2636 = !DILocation(line: 0, scope: !1655, inlinedAt: !2616)
!2637 = !DILocation(line: 978, column: 24, scope: !2269)
!2638 = !DILocation(line: 978, column: 31, scope: !2269, atomGroup: 49, atomRank: 1)
!2639 = !DILocation(line: 979, column: 13, scope: !2269)
!2640 = !DILocation(line: 981, column: 13, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2256, file: !41, line: 981, column: 13)
!2642 = !DILocation(line: 981, column: 13, scope: !2641, atomGroup: 50, atomRank: 2)
!2643 = !DILocation(line: 981, column: 13, scope: !2641, atomGroup: 50, atomRank: 1)
!2644 = !DILocation(line: 982, column: 22, scope: !2645)
!2645 = distinct !DILexicalBlock(scope: !2646, file: !41, line: 982, column: 17)
!2646 = distinct !DILexicalBlock(scope: !2641, file: !41, line: 981, column: 42)
!2647 = !DILocation(line: 982, column: 28, scope: !2645)
!2648 = !DILocation(line: 982, column: 34, scope: !2645, atomGroup: 51, atomRank: 2)
!2649 = !DILocation(line: 982, column: 34, scope: !2645, atomGroup: 51, atomRank: 1)
!2650 = !DILocation(line: 983, column: 75, scope: !2651)
!2651 = distinct !DILexicalBlock(scope: !2645, file: !41, line: 982, column: 39)
!2652 = !DILocation(line: 983, column: 17, scope: !2651)
!2653 = !DILocation(line: 984, column: 13, scope: !2651)
!2654 = !DILocation(line: 985, column: 29, scope: !2646, atomGroup: 52, atomRank: 1)
!2655 = !DILocation(line: 986, column: 30, scope: !2646, atomGroup: 53, atomRank: 1)
!2656 = !DILocation(line: 987, column: 24, scope: !2646)
!2657 = !DILocation(line: 987, column: 29, scope: !2646, atomGroup: 54, atomRank: 1)
!2658 = !DILocation(line: 988, column: 24, scope: !2646)
!2659 = !DILocation(line: 988, column: 31, scope: !2646, atomGroup: 55, atomRank: 1)
!2660 = !DILocation(line: 989, column: 24, scope: !2646)
!2661 = !DILocation(line: 989, column: 30, scope: !2646, atomGroup: 56, atomRank: 1)
!2662 = !DILocation(line: 990, column: 24, scope: !2646)
!2663 = !DILocation(line: 990, column: 30, scope: !2646, atomGroup: 57, atomRank: 1)
!2664 = !DILocation(line: 991, column: 24, scope: !2646)
!2665 = !DILocation(line: 991, column: 36, scope: !2646, atomGroup: 58, atomRank: 1)
!2666 = !DILocation(line: 992, column: 24, scope: !2646)
!2667 = !DILocation(line: 992, column: 40, scope: !2646, atomGroup: 59, atomRank: 1)
!2668 = !DILocation(line: 993, column: 24, scope: !2646)
!2669 = !DILocation(line: 993, column: 30, scope: !2646, atomGroup: 60, atomRank: 1)
!2670 = !DILocation(line: 994, column: 24, scope: !2646)
!2671 = !DILocation(line: 994, column: 32, scope: !2646, atomGroup: 61, atomRank: 1)
!2672 = !DILocation(line: 995, column: 24, scope: !2646)
!2673 = !DILocation(line: 995, column: 36, scope: !2646, atomGroup: 62, atomRank: 1)
!2674 = !DILocation(line: 996, column: 24, scope: !2646)
!2675 = !DILocation(line: 996, column: 34, scope: !2646, atomGroup: 63, atomRank: 1)
!2676 = !DILocation(line: 998, column: 52, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2646, file: !41, line: 998, column: 13)
!2678 = !DILocation(line: 1000, column: 9, scope: !2646)
!2679 = !DILocation(line: 897, column: 42, scope: !2257, atomGroup: 64, atomRank: 2)
!2680 = !DILocation(line: 897, column: 19, scope: !2257, atomGroup: 2, atomRank: 1)
!2681 = !DILocation(line: 897, column: 5, scope: !2250, atomGroup: 3, atomRank: 1)
!2682 = distinct !{!2682, !2683, !2684}
!2683 = !DILocation(line: 897, column: 5, scope: !2250)
!2684 = !DILocation(line: 1001, column: 5, scope: !2250)
!2685 = !DILocation(line: 1002, column: 1, scope: !2250, atomGroup: 66, atomRank: 1)
!2686 = !DISubprogram(name: "BtlChar_GetCount", scope: !41, file: !41, line: 39, type: !2687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2687 = !DISubroutineType(types: !2688)
!2688 = !{!11}
!2689 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !41, file: !41, line: 43, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2690 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !41, file: !41, line: 58, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2691 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !41, file: !41, line: 56, type: !2692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2692 = !DISubroutineType(types: !2693)
!2693 = !{!11, !44, !2694}
!2694 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !2695)
!2695 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!2696 = distinct !DISubprogram(name: "Port_StoryQueuedHit", scope: !41, file: !41, line: 851, type: !2697, scopeLine: 851, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2699, keyInstructions: true)
!2697 = !DISubroutineType(types: !2698)
!2698 = !{!11, !44, !44, !11, !11}
!2699 = !{!2700, !2701, !2702, !2703, !2704, !2705, !2706, !2709, !2710, !2711}
!2700 = !DILocalVariable(name: "source", arg: 1, scope: !2696, file: !41, line: 851, type: !44)
!2701 = !DILocalVariable(name: "victim", arg: 2, scope: !2696, file: !41, line: 851, type: !44)
!2702 = !DILocalVariable(name: "damage", arg: 3, scope: !2696, file: !41, line: 851, type: !11)
!2703 = !DILocalVariable(name: "flags", arg: 4, scope: !2696, file: !41, line: 851, type: !11)
!2704 = !DILocalVariable(name: "costume", scope: !2696, file: !41, line: 853, type: !13)
!2705 = !DILocalVariable(name: "profile", scope: !2696, file: !41, line: 853, type: !13)
!2706 = !DILocalVariable(name: "assist", scope: !2707, file: !41, line: 855, type: !13)
!2707 = distinct !DILexicalBlock(scope: !2708, file: !41, line: 854, column: 66)
!2708 = distinct !DILexicalBlock(scope: !2696, file: !41, line: 854, column: 8)
!2709 = !DILocalVariable(name: "amount", scope: !2696, file: !41, line: 858, type: !13)
!2710 = !DILocalVariable(name: "lost", scope: !2696, file: !41, line: 859, type: !11)
!2711 = !DILocalVariable(name: "slot", scope: !2696, file: !41, line: 860, type: !11)
!2712 = distinct !DIAssignID()
!2713 = !DILocation(line: 0, scope: !2696)
!2714 = !DILocation(line: 853, column: 5, scope: !2696)
!2715 = !DILocation(line: 853, column: 9, scope: !2696, atomGroup: 1, atomRank: 1)
!2716 = distinct !DIAssignID()
!2717 = !DILocation(line: 854, column: 14, scope: !2708)
!2718 = !DILocation(line: 854, column: 14, scope: !2708, atomGroup: 3, atomRank: 2)
!2719 = !DILocation(line: 854, column: 25, scope: !2708, atomGroup: 3, atomRank: 1)
!2720 = !DILocation(line: 0, scope: !657, inlinedAt: !2721)
!2721 = distinct !DILocation(line: 854, column: 27, scope: !2708)
!2722 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2721)
!2723 = !DILocation(line: 0, scope: !411, inlinedAt: !2724)
!2724 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2721)
!2725 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !2724)
!2726 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2724)
!2727 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2724, atomGroup: 1, atomRank: 2)
!2728 = !DILocation(line: 854, column: 56, scope: !2708)
!2729 = !DILocation(line: 854, column: 61, scope: !2708, atomGroup: 4, atomRank: 2)
!2730 = !DILocation(line: 854, column: 25, scope: !2708, atomGroup: 4, atomRank: 1)
!2731 = !DILocation(line: 855, column: 20, scope: !2707, atomGroup: 5, atomRank: 2)
!2732 = !DILocation(line: 0, scope: !2707)
!2733 = !DILocation(line: 856, column: 18, scope: !2734, atomGroup: 6, atomRank: 2)
!2734 = distinct !DILexicalBlock(scope: !2707, file: !41, line: 856, column: 12)
!2735 = !DILocation(line: 856, column: 18, scope: !2734, atomGroup: 6, atomRank: 1)
!2736 = !DILocation(line: 857, column: 5, scope: !2707)
!2737 = !DILocalVariable(name: "source", arg: 1, scope: !2738, file: !41, line: 818, type: !44)
!2738 = distinct !DISubprogram(name: "Port_AssistQueuedDamage", scope: !41, file: !41, line: 818, type: !455, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2739, keyInstructions: true)
!2739 = !{!2737, !2740, !2741, !2742, !2744, !2745}
!2740 = !DILocalVariable(name: "damage", arg: 2, scope: !2738, file: !41, line: 818, type: !11)
!2741 = !DILocalVariable(name: "flags", arg: 3, scope: !2738, file: !41, line: 818, type: !11)
!2742 = !DILocalVariable(name: "__r2l8", scope: !2743, file: !41, line: 820, type: !11)
!2743 = distinct !DILexicalBlock(scope: !2738, file: !41, line: 820, column: 13)
!2744 = !DILocalVariable(name: "__r2l9", scope: !2743, file: !41, line: 820, type: !11)
!2745 = !DILocalVariable(name: "__r2l10", scope: !2743, file: !41, line: 820, type: !11)
!2746 = !DILocation(line: 0, scope: !2738, inlinedAt: !2747)
!2747 = distinct !DILocation(line: 858, column: 16, scope: !2696)
!2748 = !DILocation(line: 0, scope: !2743, inlinedAt: !2747)
!2749 = !DILocation(line: 820, column: 68, scope: !2743, inlinedAt: !2747, atomGroup: 3, atomRank: 2)
!2750 = !DILocation(line: 820, column: 126, scope: !2743, inlinedAt: !2747, atomGroup: 4, atomRank: 2)
!2751 = !DILocation(line: 820, column: 133, scope: !2743, inlinedAt: !2747, atomGroup: 1, atomRank: 2)
!2752 = !DILocation(line: 821, column: 12, scope: !2738, inlinedAt: !2747, atomGroup: 6, atomRank: 1)
!2753 = !DILocation(line: 821, column: 56, scope: !2738, inlinedAt: !2747)
!2754 = !DILocation(line: 821, column: 30, scope: !2738, inlinedAt: !2747)
!2755 = !DILocation(line: 821, column: 12, scope: !2738, inlinedAt: !2747)
!2756 = !DILocation(line: 821, column: 12, scope: !2738, inlinedAt: !2747, atomGroup: 5, atomRank: 2)
!2757 = !DILocation(line: 859, column: 69, scope: !2696)
!2758 = !DILocation(line: 859, column: 82, scope: !2696)
!2759 = !DILocation(line: 0, scope: !2153, inlinedAt: !2760)
!2760 = distinct !DILocation(line: 859, column: 14, scope: !2696)
!2761 = !DILocation(line: 830, column: 41, scope: !2153, inlinedAt: !2760, atomGroup: 1, atomRank: 2)
!2762 = !DILocation(line: 835, column: 18, scope: !2153, inlinedAt: !2760, atomGroup: 3, atomRank: 2)
!2763 = !DILocation(line: 835, column: 11, scope: !2153, inlinedAt: !2760, atomGroup: 3, atomRank: 1)
!2764 = !DILocation(line: 835, column: 68, scope: !2153, inlinedAt: !2760)
!2765 = !DILocation(line: 835, column: 24, scope: !2153, inlinedAt: !2760)
!2766 = !DILocation(line: 836, column: 9, scope: !2176, inlinedAt: !2760, atomGroup: 4, atomRank: 2)
!2767 = !DILocation(line: 836, column: 9, scope: !2176, inlinedAt: !2760, atomGroup: 4, atomRank: 1)
!2768 = !DILocation(line: 0, scope: !737, inlinedAt: !2769)
!2769 = distinct !DILocation(line: 837, column: 13, scope: !2180, inlinedAt: !2760)
!2770 = !DILocation(line: 0, scope: !657, inlinedAt: !2771)
!2771 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2769)
!2772 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2771)
!2773 = !DILocation(line: 0, scope: !411, inlinedAt: !2774)
!2774 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2771)
!2775 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2774)
!2776 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2774, atomGroup: 1, atomRank: 2)
!2777 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2769, atomGroup: 1, atomRank: 2)
!2778 = !DILocation(line: 837, column: 44, scope: !2180, inlinedAt: !2760)
!2779 = !DILocation(line: 837, column: 51, scope: !2180, inlinedAt: !2760, atomGroup: 5, atomRank: 2)
!2780 = !DILocation(line: 837, column: 51, scope: !2180, inlinedAt: !2760, atomGroup: 5, atomRank: 1)
!2781 = !DILocation(line: 840, column: 24, scope: !2181, inlinedAt: !2760)
!2782 = !DILocation(line: 840, column: 22, scope: !2181, inlinedAt: !2760, atomGroup: 8, atomRank: 2)
!2783 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2760, atomGroup: 8, atomRank: 1)
!2784 = !DILocation(line: 840, column: 46, scope: !2181, inlinedAt: !2760)
!2785 = !DILocation(line: 840, column: 44, scope: !2181, inlinedAt: !2760)
!2786 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2760)
!2787 = !DILocation(line: 840, column: 18, scope: !2181, inlinedAt: !2760, atomGroup: 7, atomRank: 2)
!2788 = !DILocation(line: 841, column: 15, scope: !2181, inlinedAt: !2760, atomGroup: 9, atomRank: 2)
!2789 = !DILocation(line: 842, column: 5, scope: !2181, inlinedAt: !2760)
!2790 = !DILocation(line: 0, scope: !737, inlinedAt: !2791)
!2791 = distinct !DILocation(line: 843, column: 57, scope: !2166, inlinedAt: !2760)
!2792 = !DILocation(line: 0, scope: !657, inlinedAt: !2793)
!2793 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2791)
!2794 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2793)
!2795 = !DILocation(line: 0, scope: !411, inlinedAt: !2796)
!2796 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2793)
!2797 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2796)
!2798 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2796, atomGroup: 1, atomRank: 2)
!2799 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2791, atomGroup: 1, atomRank: 2)
!2800 = !DILocation(line: 843, column: 88, scope: !2166, inlinedAt: !2760, atomGroup: 10, atomRank: 2)
!2801 = !DILocation(line: 0, scope: !2166, inlinedAt: !2760)
!2802 = !DILocation(line: 843, column: 106, scope: !2166, inlinedAt: !2760, atomGroup: 11, atomRank: 2)
!2803 = !DILocation(line: 0, scope: !737, inlinedAt: !2804)
!2804 = distinct !DILocation(line: 843, column: 164, scope: !2217, inlinedAt: !2760)
!2805 = !DILocation(line: 0, scope: !657, inlinedAt: !2806)
!2806 = distinct !DILocation(line: 236, column: 13, scope: !737, inlinedAt: !2804)
!2807 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2806)
!2808 = !DILocation(line: 0, scope: !411, inlinedAt: !2809)
!2809 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2806)
!2810 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2809)
!2811 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2809, atomGroup: 1, atomRank: 2)
!2812 = !DILocation(line: 236, column: 39, scope: !737, inlinedAt: !2804, atomGroup: 1, atomRank: 2)
!2813 = !DILocation(line: 843, column: 195, scope: !2217, inlinedAt: !2760)
!2814 = !DILocation(line: 843, column: 201, scope: !2217, inlinedAt: !2760, atomGroup: 12, atomRank: 2)
!2815 = !DILocation(line: 843, column: 201, scope: !2217, inlinedAt: !2760, atomGroup: 12, atomRank: 1)
!2816 = !DILocation(line: 843, column: 242, scope: !2217, inlinedAt: !2760)
!2817 = !DILocation(line: 843, column: 209, scope: !2217, inlinedAt: !2760)
!2818 = !DILocation(line: 860, column: 14, scope: !2696, atomGroup: 12, atomRank: 1)
!2819 = !DILocation(line: 860, column: 40, scope: !2696)
!2820 = !DILocation(line: 860, column: 40, scope: !2696, atomGroup: 13, atomRank: 2)
!2821 = !DILocation(line: 860, column: 34, scope: !2696, atomGroup: 13, atomRank: 1)
!2822 = !DILocation(line: 860, column: 60, scope: !2696)
!2823 = !DILocation(line: 860, column: 54, scope: !2696)
!2824 = !DILocation(line: 860, scope: !2696)
!2825 = !DILocation(line: 861, column: 76, scope: !2826, atomGroup: 15, atomRank: 2)
!2826 = distinct !DILexicalBlock(scope: !2827, file: !41, line: 861, column: 72)
!2827 = distinct !DILexicalBlock(scope: !2828, file: !41, line: 861, column: 16)
!2828 = distinct !DILexicalBlock(scope: !2696, file: !41, line: 861, column: 8)
!2829 = !DILocation(line: 861, column: 78, scope: !2826, atomGroup: 15, atomRank: 1)
!2830 = !DILocation(line: 861, column: 116, scope: !2826)
!2831 = !DILocation(line: 861, column: 129, scope: !2826)
!2832 = !DILocation(line: 861, column: 80, scope: !2826)
!2833 = !DILocation(line: 861, column: 80, scope: !2826, atomGroup: 16, atomRank: 2)
!2834 = !DILocation(line: 861, column: 78, scope: !2826, atomGroup: 16, atomRank: 1)
!2835 = !DILocation(line: 861, column: 222, scope: !2836)
!2836 = distinct !DILexicalBlock(scope: !2826, file: !41, line: 861, column: 140)
!2837 = !DILocation(line: 861, column: 235, scope: !2836)
!2838 = !DILocation(line: 861, column: 245, scope: !2836)
!2839 = !DILocation(line: 861, column: 190, scope: !2836)
!2840 = !DILocation(line: 861, column: 252, scope: !2836)
!2841 = !DILocation(line: 863, column: 1, scope: !2696)
!2842 = !DILocation(line: 862, column: 5, scope: !2696, atomGroup: 18, atomRank: 1)
!2843 = !DISubprogram(name: "BtlChar_Vibrate", scope: !41, file: !41, line: 45, type: !2844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2844 = !DISubroutineType(types: !2845)
!2845 = !{null, !44, !18, !18}
!2846 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !41, file: !41, line: 54, type: !2847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2847 = !DISubroutineType(types: !2848)
!2848 = !{!11, !11}
!2849 = !DISubprogram(name: "BtlAnim_GetId", scope: !41, file: !41, line: 53, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2850 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !41, file: !41, line: 55, type: !1884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2851 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !41, file: !41, line: 61, type: !2847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2852 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !41, file: !41, line: 62, type: !2847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2853 = !DISubprogram(name: "BtlCharApi_GetChargedUnkC78", scope: !41, file: !41, line: 50, type: !2854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2854 = !DISubroutineType(types: !2855)
!2855 = !{!18, !11}
!2856 = !DISubprogram(name: "Port_AssistQueueDone", scope: !41, file: !41, line: 998, type: !2233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2857 = distinct !DISubprogram(name: "Port_StoryResourceIO", scope: !41, file: !41, line: 1006, type: !2858, scopeLine: 1006, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2861, keyInstructions: true)
!2858 = !DISubroutineType(types: !2859)
!2859 = !{!13, !13, !13, !2860}
!2860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!2861 = !{!2862, !2863, !2864, !2865, !2866, !2867}
!2862 = !DILocalVariable(name: "actor", arg: 1, scope: !2857, file: !41, line: 1006, type: !13)
!2863 = !DILocalVariable(name: "write", arg: 2, scope: !2857, file: !41, line: 1006, type: !13)
!2864 = !DILocalVariable(name: "v", arg: 3, scope: !2857, file: !41, line: 1006, type: !2860)
!2865 = !DILocalVariable(name: "c", scope: !2857, file: !41, line: 1007, type: !2163)
!2866 = !DILocalVariable(name: "m", scope: !2857, file: !41, line: 1007, type: !277)
!2867 = !DILocalVariable(name: "g", scope: !2857, file: !41, line: 1007, type: !157)
!2868 = !DILocation(line: 0, scope: !2857)
!2869 = !DILocation(line: 1008, column: 12, scope: !2870, atomGroup: 1, atomRank: 1)
!2870 = distinct !DILexicalBlock(scope: !2857, file: !41, line: 1008, column: 5)
!2871 = !DILocation(line: 1008, column: 32, scope: !2870, atomGroup: 4, atomRank: 3)
!2872 = !DILocation(line: 1008, column: 32, scope: !2870, atomGroup: 4, atomRank: 2)
!2873 = !DILocation(line: 1008, column: 51, scope: !2870, atomGroup: 5, atomRank: 2)
!2874 = !DILocation(line: 1008, column: 54, scope: !2870, atomGroup: 5, atomRank: 1)
!2875 = !DILocation(line: 0, scope: !657, inlinedAt: !2876)
!2876 = distinct !DILocation(line: 1008, column: 59, scope: !2870)
!2877 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2876)
!2878 = !DILocation(line: 0, scope: !411, inlinedAt: !2879)
!2879 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2876)
!2880 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !2879)
!2881 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2879)
!2882 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2879, atomGroup: 1, atomRank: 2)
!2883 = !DILocation(line: 1008, column: 59, scope: !2870, atomGroup: 6, atomRank: 2)
!2884 = !DILocation(line: 1008, column: 82, scope: !2870, atomGroup: 7, atomRank: 2)
!2885 = !DILocation(line: 1008, column: 54, scope: !2870, atomGroup: 7, atomRank: 1)
!2886 = !DILocation(line: 1009, column: 8, scope: !2857, atomGroup: 9, atomRank: 2)
!2887 = !DILocation(line: 1010, column: 6, scope: !2888, atomGroup: 10, atomRank: 2)
!2888 = distinct !DILexicalBlock(scope: !2857, file: !41, line: 1010, column: 5)
!2889 = !DILocation(line: 1010, column: 5, scope: !2888, atomGroup: 10, atomRank: 1)
!2890 = !DILocation(line: 1010, column: 17, scope: !2891, atomGroup: 11, atomRank: 1)
!2891 = distinct !DILexicalBlock(scope: !2888, file: !41, line: 1010, column: 12)
!2892 = !DILocation(line: 1010, column: 35, scope: !2891)
!2893 = !DILocation(line: 1010, column: 35, scope: !2891, atomGroup: 12, atomRank: 2)
!2894 = !DILocation(line: 1010, column: 27, scope: !2891)
!2895 = !DILocation(line: 1010, column: 31, scope: !2891, atomGroup: 12, atomRank: 1)
!2896 = !DILocation(line: 1010, column: 51, scope: !2891, atomGroup: 13, atomRank: 2)
!2897 = !DILocation(line: 1010, column: 43, scope: !2891)
!2898 = !DILocation(line: 1010, column: 47, scope: !2891, atomGroup: 13, atomRank: 1)
!2899 = !DILocation(line: 1010, column: 66, scope: !2891)
!2900 = !DILocation(line: 1010, column: 66, scope: !2891, atomGroup: 14, atomRank: 2)
!2901 = !DILocation(line: 1010, column: 58, scope: !2891)
!2902 = !DILocation(line: 1010, column: 62, scope: !2891, atomGroup: 14, atomRank: 1)
!2903 = !DILocation(line: 1010, column: 84, scope: !2891)
!2904 = !DILocation(line: 1010, column: 84, scope: !2891, atomGroup: 15, atomRank: 2)
!2905 = !DILocation(line: 1010, column: 76, scope: !2891)
!2906 = !DILocation(line: 1010, column: 80, scope: !2891, atomGroup: 15, atomRank: 1)
!2907 = !DILocation(line: 1010, column: 95, scope: !2891)
!2908 = !DILocation(line: 1010, column: 95, scope: !2891, atomGroup: 16, atomRank: 2)
!2909 = !DILocation(line: 1010, column: 87, scope: !2891)
!2910 = !DILocation(line: 1010, column: 91, scope: !2891, atomGroup: 16, atomRank: 1)
!2911 = !DILocation(line: 1010, column: 109, scope: !2891)
!2912 = !DILocation(line: 1010, column: 109, scope: !2891, atomGroup: 17, atomRank: 2)
!2913 = !DILocation(line: 1010, column: 101, scope: !2891)
!2914 = !DILocation(line: 1010, column: 105, scope: !2891, atomGroup: 17, atomRank: 1)
!2915 = !DILocation(line: 1010, column: 123, scope: !2891)
!2916 = !DILocation(line: 1010, column: 123, scope: !2891, atomGroup: 18, atomRank: 2)
!2917 = !DILocation(line: 1010, column: 115, scope: !2891)
!2918 = !DILocation(line: 1010, column: 119, scope: !2891, atomGroup: 18, atomRank: 1)
!2919 = !DILocation(line: 1010, column: 140, scope: !2891)
!2920 = !DILocation(line: 1010, column: 140, scope: !2891, atomGroup: 19, atomRank: 2)
!2921 = !DILocation(line: 1010, column: 132, scope: !2891)
!2922 = !DILocation(line: 1010, column: 136, scope: !2891, atomGroup: 19, atomRank: 1)
!2923 = !DILocation(line: 1010, column: 149, scope: !2891, atomGroup: 20, atomRank: 1)
!2924 = !DILocation(line: 1011, column: 15, scope: !2925)
!2925 = distinct !DILexicalBlock(scope: !2857, file: !41, line: 1011, column: 5)
!2926 = !DILocation(line: 1011, column: 13, scope: !2925, atomGroup: 21, atomRank: 2)
!2927 = !DILocation(line: 1011, column: 13, scope: !2925, atomGroup: 21, atomRank: 1)
!2928 = !DILocation(line: 1012, column: 15, scope: !2857)
!2929 = !DILocation(line: 1012, column: 19, scope: !2857, atomGroup: 24, atomRank: 2)
!2930 = !DILocation(line: 1012, column: 15, scope: !2857, atomGroup: 24, atomRank: 1)
!2931 = !DILocation(line: 1012, column: 30, scope: !2857)
!2932 = !DILocation(line: 1012, column: 15, scope: !2857, atomGroup: 23, atomRank: 2)
!2933 = !DILocation(line: 1012, column: 5, scope: !2857)
!2934 = !DILocation(line: 1012, column: 14, scope: !2857, atomGroup: 23, atomRank: 1)
!2935 = !DILocation(line: 1012, column: 50, scope: !2857)
!2936 = !DILocation(line: 1012, column: 54, scope: !2857, atomGroup: 26, atomRank: 2)
!2937 = !DILocation(line: 1012, column: 50, scope: !2857, atomGroup: 26, atomRank: 1)
!2938 = !DILocation(line: 1012, column: 49, scope: !2857, atomGroup: 25, atomRank: 1)
!2939 = !DILocation(line: 1013, column: 8, scope: !2857)
!2940 = !DILocation(line: 1013, column: 12, scope: !2857, atomGroup: 29, atomRank: 2)
!2941 = !DILocation(line: 1013, column: 8, scope: !2857, atomGroup: 29, atomRank: 1)
!2942 = !DILocation(line: 1013, column: 25, scope: !2857)
!2943 = !DILocation(line: 1013, column: 17, scope: !2857)
!2944 = !DILocation(line: 1013, column: 8, scope: !2857, atomGroup: 28, atomRank: 2)
!2945 = !DILocation(line: 1013, column: 5, scope: !2857)
!2946 = !DILocation(line: 1013, column: 7, scope: !2857, atomGroup: 28, atomRank: 1)
!2947 = !DILocation(line: 1013, column: 54, scope: !2857)
!2948 = !DILocation(line: 1013, column: 58, scope: !2857, atomGroup: 32, atomRank: 2)
!2949 = !DILocation(line: 1013, column: 54, scope: !2857, atomGroup: 32, atomRank: 1)
!2950 = !DILocation(line: 1013, column: 71, scope: !2857)
!2951 = !DILocation(line: 1013, column: 63, scope: !2857)
!2952 = !DILocation(line: 1013, column: 54, scope: !2857, atomGroup: 31, atomRank: 2)
!2953 = !DILocation(line: 1013, column: 48, scope: !2857)
!2954 = !DILocation(line: 1013, column: 53, scope: !2857, atomGroup: 31, atomRank: 1)
!2955 = !DILocation(line: 1014, column: 14, scope: !2857)
!2956 = !DILocation(line: 1014, column: 14, scope: !2857, atomGroup: 35, atomRank: 1)
!2957 = !DILocation(line: 1014, column: 5, scope: !2857)
!2958 = !DILocation(line: 1014, column: 13, scope: !2857, atomGroup: 34, atomRank: 1)
!2959 = !DILocation(line: 1014, column: 45, scope: !2857, atomGroup: 37, atomRank: 1)
!2960 = !DILocation(line: 1015, column: 1, scope: !2857, atomGroup: 38, atomRank: 1)
!2961 = distinct !DISubprogram(name: "Port_StoryTailOutfit", scope: !41, file: !41, line: 1020, type: !2233, scopeLine: 1020, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2962, keyInstructions: true)
!2962 = !{!2963}
!2963 = !DILocalVariable(name: "actor", arg: 1, scope: !2961, file: !41, line: 1020, type: !13)
!2964 = !DILocation(line: 0, scope: !2961)
!2965 = !DILocalVariable(name: "actor", arg: 1, scope: !2966, file: !41, line: 1028, type: !13)
!2966 = distinct !DISubprogram(name: "Port_StoryScriptDamage", scope: !41, file: !41, line: 1028, type: !628, scopeLine: 1028, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2967, keyInstructions: true)
!2967 = !{!2965, !2968, !2969}
!2968 = !DILocalVariable(name: "c", scope: !2966, file: !41, line: 1028, type: !2163)
!2969 = !DILocalVariable(name: "m", scope: !2966, file: !41, line: 1028, type: !277)
!2970 = !DILocation(line: 0, scope: !2966, inlinedAt: !2971)
!2971 = distinct !DILocation(line: 1020, column: 38, scope: !2961)
!2972 = !DILocation(line: 1029, column: 6, scope: !2973, inlinedAt: !2971)
!2973 = distinct !DILexicalBlock(scope: !2966, file: !41, line: 1029, column: 5)
!2974 = !DILocation(line: 1029, column: 6, scope: !2973, inlinedAt: !2971, atomGroup: 1, atomRank: 2)
!2975 = !DILocation(line: 1029, column: 24, scope: !2973, inlinedAt: !2971, atomGroup: 1, atomRank: 1)
!2976 = !DILocation(line: 1029, column: 50, scope: !2973, inlinedAt: !2971, atomGroup: 4, atomRank: 3)
!2977 = !DILocation(line: 1029, column: 50, scope: !2973, inlinedAt: !2971, atomGroup: 4, atomRank: 2)
!2978 = !DILocation(line: 1029, column: 49, scope: !2973, inlinedAt: !2971, atomGroup: 5, atomRank: 2)
!2979 = !DILocation(line: 1029, column: 69, scope: !2973, inlinedAt: !2971, atomGroup: 5, atomRank: 1)
!2980 = !DILocation(line: 0, scope: !657, inlinedAt: !2981)
!2981 = distinct !DILocation(line: 1029, column: 75, scope: !2973, inlinedAt: !2971)
!2982 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !2981)
!2983 = !DILocation(line: 0, scope: !411, inlinedAt: !2984)
!2984 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !2981)
!2985 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !2984)
!2986 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2984)
!2987 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !2984, atomGroup: 1, atomRank: 2)
!2988 = !DILocation(line: 1029, column: 75, scope: !2973, inlinedAt: !2971, atomGroup: 6, atomRank: 2)
!2989 = !DILocation(line: 1029, column: 74, scope: !2973, inlinedAt: !2971, atomGroup: 7, atomRank: 2)
!2990 = !DILocation(line: 1029, column: 69, scope: !2973, inlinedAt: !2971, atomGroup: 7, atomRank: 1)
!2991 = !DILocation(line: 1030, column: 14, scope: !2992, inlinedAt: !2971)
!2992 = distinct !DILexicalBlock(scope: !2966, file: !41, line: 1030, column: 5)
!2993 = !DILocation(line: 1030, column: 5, scope: !2992, inlinedAt: !2971, atomGroup: 9, atomRank: 2)
!2994 = !DILocation(line: 1030, column: 5, scope: !2992, inlinedAt: !2971, atomGroup: 9, atomRank: 1)
!2995 = !DILocation(line: 1032, column: 19, scope: !2966, inlinedAt: !2971, atomGroup: 13, atomRank: 1)
!2996 = !DILocation(line: 1032, column: 47, scope: !2966, inlinedAt: !2971, atomGroup: 14, atomRank: 2)
!2997 = !DILocation(line: 1032, column: 43, scope: !2966, inlinedAt: !2971, atomGroup: 14, atomRank: 1)
!2998 = !DILocation(line: 1032, column: 76, scope: !2966, inlinedAt: !2971)
!2999 = !DILocation(line: 1032, column: 76, scope: !2966, inlinedAt: !2971, atomGroup: 15, atomRank: 2)
!3000 = !DILocation(line: 1032, column: 72, scope: !2966, inlinedAt: !2971, atomGroup: 15, atomRank: 1)
!3001 = !DILocation(line: 1033, column: 2, scope: !2966, inlinedAt: !2971)
!3002 = !DILocation(line: 1033, column: 81, scope: !2966, inlinedAt: !2971, atomGroup: 16, atomRank: 1)
!3003 = !DILocation(line: 1020, column: 68, scope: !2961, atomGroup: 1, atomRank: 1)
!3004 = !DILocation(line: 0, scope: !2966)
!3005 = !DILocation(line: 1029, column: 6, scope: !2973)
!3006 = !DILocation(line: 1029, column: 6, scope: !2973, atomGroup: 1, atomRank: 2)
!3007 = !DILocation(line: 1029, column: 24, scope: !2973, atomGroup: 1, atomRank: 1)
!3008 = !DILocation(line: 1029, column: 50, scope: !2973, atomGroup: 4, atomRank: 3)
!3009 = !DILocation(line: 1029, column: 50, scope: !2973, atomGroup: 4, atomRank: 2)
!3010 = !DILocation(line: 1029, column: 49, scope: !2973, atomGroup: 5, atomRank: 2)
!3011 = !DILocation(line: 1029, column: 69, scope: !2973, atomGroup: 5, atomRank: 1)
!3012 = !DILocation(line: 0, scope: !657, inlinedAt: !3013)
!3013 = distinct !DILocation(line: 1029, column: 75, scope: !2973)
!3014 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3013)
!3015 = !DILocation(line: 0, scope: !411, inlinedAt: !3016)
!3016 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3013)
!3017 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3016)
!3018 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3016)
!3019 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3016, atomGroup: 1, atomRank: 2)
!3020 = !DILocation(line: 1029, column: 75, scope: !2973, atomGroup: 6, atomRank: 2)
!3021 = !DILocation(line: 1029, column: 74, scope: !2973, atomGroup: 7, atomRank: 2)
!3022 = !DILocation(line: 1029, column: 69, scope: !2973, atomGroup: 7, atomRank: 1)
!3023 = !DILocation(line: 1030, column: 14, scope: !2992)
!3024 = !DILocation(line: 1030, column: 5, scope: !2992, atomGroup: 9, atomRank: 2)
!3025 = !DILocation(line: 1030, column: 5, scope: !2992, atomGroup: 9, atomRank: 1)
!3026 = !DILocation(line: 1031, column: 5, scope: !3027)
!3027 = distinct !DILexicalBlock(scope: !2966, file: !41, line: 1031, column: 5)
!3028 = !DILocation(line: 1031, column: 22, scope: !3027, atomGroup: 11, atomRank: 2)
!3029 = !DILocation(line: 1031, column: 22, scope: !3027, atomGroup: 11, atomRank: 1)
!3030 = !DILocation(line: 1031, column: 50, scope: !3027, atomGroup: 12, atomRank: 3)
!3031 = !DILocation(line: 1031, column: 50, scope: !3027, atomGroup: 12, atomRank: 2)
!3032 = !DILocation(line: 1031, column: 26, scope: !3027, atomGroup: 12, atomRank: 1)
!3033 = !DILocation(line: 1032, column: 19, scope: !2966, atomGroup: 13, atomRank: 1)
!3034 = !DILocation(line: 1032, column: 47, scope: !2966, atomGroup: 14, atomRank: 2)
!3035 = !DILocation(line: 1032, column: 43, scope: !2966, atomGroup: 14, atomRank: 1)
!3036 = !DILocation(line: 1032, column: 76, scope: !2966)
!3037 = !DILocation(line: 1032, column: 76, scope: !2966, atomGroup: 15, atomRank: 2)
!3038 = !DILocation(line: 1032, column: 72, scope: !2966, atomGroup: 15, atomRank: 1)
!3039 = !DILocation(line: 1033, column: 2, scope: !2966)
!3040 = !DILocation(line: 1033, column: 81, scope: !2966, atomGroup: 16, atomRank: 1)
!3041 = !DILocation(line: 1034, column: 1, scope: !2966, atomGroup: 17, atomRank: 1)
!3042 = distinct !DISubprogram(name: "Port_StoryWardrobeBusy", scope: !41, file: !41, line: 1027, type: !628, scopeLine: 1027, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3043, keyInstructions: true)
!3043 = !{!3044}
!3044 = !DILocalVariable(name: "actor", arg: 1, scope: !3042, file: !41, line: 1027, type: !13)
!3045 = !DILocation(line: 0, scope: !3042)
!3046 = !DILocation(line: 1027, column: 51, scope: !3042, atomGroup: 2, atomRank: 2)
!3047 = !DILocation(line: 1027, column: 54, scope: !3042, atomGroup: 2, atomRank: 1)
!3048 = !DILocation(line: 1027, column: 54, scope: !3042, atomGroup: 1, atomRank: 2)
!3049 = !DILocation(line: 1027, column: 39, scope: !3042, atomGroup: 1, atomRank: 1)
!3050 = !DISubprogram(name: "Port_StoryActive", scope: !41, file: !41, line: 1028, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3051 = !DISubprogram(name: "BtlChange_RequestChara", scope: !41, file: !41, line: 1028, type: !3052, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3052 = !DISubroutineType(types: !3053)
!3053 = !{null, !13, !13, !13, !13, !13, !13, !13}
!3054 = distinct !DISubprogram(name: "Port_StoryNappaOutfitReset", scope: !41, file: !41, line: 1035, type: !2251, scopeLine: 1035, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3055 = !DILocation(line: 1035, column: 94, scope: !3054, atomGroup: 3, atomRank: 1)
!3056 = !DILocation(line: 1035, column: 74, scope: !3054, atomGroup: 2, atomRank: 1)
!3057 = !DILocation(line: 1035, column: 56, scope: !3054, atomGroup: 1, atomRank: 1)
!3058 = !DILocation(line: 1035, column: 98, scope: !3054, atomGroup: 4, atomRank: 1)
!3059 = distinct !DISubprogram(name: "Port_StoryNappaOutfit", scope: !41, file: !41, line: 1036, type: !2233, scopeLine: 1036, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3060, keyInstructions: true)
!3060 = !{!3061, !3062, !3063}
!3061 = !DILocalVariable(name: "actor", arg: 1, scope: !3059, file: !41, line: 1036, type: !13)
!3062 = !DILocalVariable(name: "c", scope: !3059, file: !41, line: 1037, type: !2163)
!3063 = !DILocalVariable(name: "m", scope: !3059, file: !41, line: 1037, type: !277)
!3064 = !DILocation(line: 0, scope: !3059)
!3065 = !DILocation(line: 1039, column: 6, scope: !3066)
!3066 = distinct !DILexicalBlock(scope: !3059, file: !41, line: 1039, column: 5)
!3067 = !DILocation(line: 1039, column: 6, scope: !3066, atomGroup: 1, atomRank: 2)
!3068 = !DILocation(line: 1039, column: 24, scope: !3066, atomGroup: 1, atomRank: 1)
!3069 = !DILocation(line: 1040, column: 9, scope: !3066, atomGroup: 5, atomRank: 3)
!3070 = !DILocation(line: 1040, column: 9, scope: !3066, atomGroup: 5, atomRank: 2)
!3071 = !DILocation(line: 1040, column: 8, scope: !3066, atomGroup: 6, atomRank: 2)
!3072 = !DILocation(line: 1040, column: 28, scope: !3066, atomGroup: 6, atomRank: 1)
!3073 = !DILocation(line: 0, scope: !657, inlinedAt: !3074)
!3074 = distinct !DILocation(line: 1040, column: 34, scope: !3066)
!3075 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3074)
!3076 = !DILocation(line: 0, scope: !411, inlinedAt: !3077)
!3077 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3074)
!3078 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3077)
!3079 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3077)
!3080 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3077, atomGroup: 1, atomRank: 2)
!3081 = !DILocation(line: 1040, column: 34, scope: !3066, atomGroup: 7, atomRank: 2)
!3082 = !DILocation(line: 1040, column: 33, scope: !3066, atomGroup: 8, atomRank: 2)
!3083 = !DILocation(line: 1040, column: 57, scope: !3066, atomGroup: 8, atomRank: 1)
!3084 = !DILocation(line: 1040, column: 62, scope: !3066)
!3085 = !DILocation(line: 1040, column: 67, scope: !3066, atomGroup: 9, atomRank: 2)
!3086 = !DILocation(line: 1040, column: 71, scope: !3066, atomGroup: 9, atomRank: 1)
!3087 = !DILocation(line: 1040, column: 76, scope: !3066)
!3088 = !DILocation(line: 1040, column: 82, scope: !3066)
!3089 = !DILocation(line: 1040, column: 88, scope: !3066, atomGroup: 10, atomRank: 2)
!3090 = !DILocation(line: 1040, column: 71, scope: !3066, atomGroup: 10, atomRank: 1)
!3091 = !DILocation(line: 1041, column: 8, scope: !3092)
!3092 = distinct !DILexicalBlock(scope: !3059, file: !41, line: 1041, column: 5)
!3093 = !DILocation(line: 1041, column: 15, scope: !3092, atomGroup: 12, atomRank: 2)
!3094 = !DILocation(line: 1041, column: 18, scope: !3092, atomGroup: 12, atomRank: 1)
!3095 = !DILocation(line: 1041, column: 29, scope: !3092)
!3096 = !DILocation(line: 1041, column: 36, scope: !3092, atomGroup: 13, atomRank: 2)
!3097 = !DILocation(line: 1041, column: 18, scope: !3092, atomGroup: 13, atomRank: 1)
!3098 = !DILocation(line: 1042, column: 19, scope: !3059, atomGroup: 15, atomRank: 1)
!3099 = !DILocation(line: 1042, column: 43, scope: !3059, atomGroup: 16, atomRank: 1)
!3100 = !DILocation(line: 1042, column: 66, scope: !3059, atomGroup: 17, atomRank: 1)
!3101 = !DILocation(line: 1043, column: 2, scope: !3059)
!3102 = !DILocation(line: 1044, column: 1, scope: !3059)
!3103 = !DILocation(line: 1044, column: 1, scope: !3059, atomGroup: 18, atomRank: 1)
!3104 = distinct !DISubprogram(name: "Port_StoryTienArmOutfit", scope: !41, file: !41, line: 1045, type: !2233, scopeLine: 1045, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3105, keyInstructions: true)
!3105 = !{!3106, !3107, !3108}
!3106 = !DILocalVariable(name: "actor", arg: 1, scope: !3104, file: !41, line: 1045, type: !13)
!3107 = !DILocalVariable(name: "c", scope: !3104, file: !41, line: 1046, type: !2163)
!3108 = !DILocalVariable(name: "m", scope: !3104, file: !41, line: 1046, type: !277)
!3109 = !DILocation(line: 0, scope: !3104)
!3110 = !DILocation(line: 1047, column: 5, scope: !3111)
!3111 = distinct !DILexicalBlock(scope: !3104, file: !41, line: 1047, column: 5)
!3112 = !DILocation(line: 1047, column: 24, scope: !3111, atomGroup: 1, atomRank: 2)
!3113 = !DILocation(line: 1047, column: 27, scope: !3111, atomGroup: 1, atomRank: 1)
!3114 = !DILocation(line: 1047, column: 75, scope: !3111, atomGroup: 5, atomRank: 3)
!3115 = !DILocation(line: 1047, column: 75, scope: !3111, atomGroup: 5, atomRank: 2)
!3116 = !DILocation(line: 1047, column: 74, scope: !3111, atomGroup: 6, atomRank: 2)
!3117 = !DILocation(line: 1047, column: 94, scope: !3111, atomGroup: 6, atomRank: 1)
!3118 = !DILocation(line: 0, scope: !657, inlinedAt: !3119)
!3119 = distinct !DILocation(line: 1047, column: 100, scope: !3111)
!3120 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3119)
!3121 = !DILocation(line: 0, scope: !411, inlinedAt: !3122)
!3122 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3119)
!3123 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3122)
!3124 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3122)
!3125 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3122, atomGroup: 1, atomRank: 2)
!3126 = !DILocation(line: 1047, column: 100, scope: !3111, atomGroup: 7, atomRank: 2)
!3127 = !DILocation(line: 1047, column: 99, scope: !3111, atomGroup: 8, atomRank: 2)
!3128 = !DILocation(line: 1047, column: 123, scope: !3111, atomGroup: 8, atomRank: 1)
!3129 = !DILocation(line: 1047, column: 128, scope: !3111)
!3130 = !DILocation(line: 1047, column: 133, scope: !3111, atomGroup: 9, atomRank: 2)
!3131 = !DILocation(line: 1047, column: 137, scope: !3111, atomGroup: 9, atomRank: 1)
!3132 = !DILocation(line: 1047, column: 148, scope: !3111)
!3133 = !DILocation(line: 1047, column: 139, scope: !3111, atomGroup: 10, atomRank: 2)
!3134 = !DILocation(line: 1047, column: 137, scope: !3111, atomGroup: 10, atomRank: 1)
!3135 = !DILocation(line: 1048, column: 19, scope: !3104, atomGroup: 12, atomRank: 1)
!3136 = !DILocation(line: 1048, column: 43, scope: !3104, atomGroup: 13, atomRank: 1)
!3137 = !DILocation(line: 1048, column: 70, scope: !3104)
!3138 = !DILocation(line: 1048, column: 70, scope: !3104, atomGroup: 14, atomRank: 2)
!3139 = !DILocation(line: 1048, column: 66, scope: !3104, atomGroup: 14, atomRank: 1)
!3140 = !DILocation(line: 1048, column: 78, scope: !3104)
!3141 = !DILocation(line: 1049, column: 1, scope: !3104)
!3142 = !DILocation(line: 1049, column: 1, scope: !3104, atomGroup: 15, atomRank: 1)
!3143 = !DISubprogram(name: "Port_StoryChapter", scope: !41, file: !41, line: 1046, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3144 = distinct !DISubprogram(name: "Port_StoryRaditzOutfit", scope: !41, file: !41, line: 1051, type: !2233, scopeLine: 1051, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3145, keyInstructions: true)
!3145 = !{!3146, !3147, !3148}
!3146 = !DILocalVariable(name: "actor", arg: 1, scope: !3144, file: !41, line: 1051, type: !13)
!3147 = !DILocalVariable(name: "c", scope: !3144, file: !41, line: 1052, type: !2163)
!3148 = !DILocalVariable(name: "m", scope: !3144, file: !41, line: 1052, type: !277)
!3149 = !DILocation(line: 0, scope: !3144)
!3150 = !DILocation(line: 1054, column: 6, scope: !3151)
!3151 = distinct !DILexicalBlock(scope: !3144, file: !41, line: 1054, column: 5)
!3152 = !DILocation(line: 1054, column: 6, scope: !3151, atomGroup: 1, atomRank: 2)
!3153 = !DILocation(line: 1054, column: 24, scope: !3151, atomGroup: 1, atomRank: 1)
!3154 = !DILocation(line: 1054, column: 26, scope: !3151)
!3155 = !DILocation(line: 1054, column: 45, scope: !3151, atomGroup: 2, atomRank: 2)
!3156 = !DILocation(line: 1054, column: 48, scope: !3151, atomGroup: 2, atomRank: 1)
!3157 = !DILocation(line: 1055, column: 9, scope: !3151, atomGroup: 6, atomRank: 3)
!3158 = !DILocation(line: 1055, column: 9, scope: !3151, atomGroup: 6, atomRank: 2)
!3159 = !DILocation(line: 1055, column: 8, scope: !3151, atomGroup: 7, atomRank: 2)
!3160 = !DILocation(line: 1055, column: 28, scope: !3151, atomGroup: 7, atomRank: 1)
!3161 = !DILocation(line: 0, scope: !657, inlinedAt: !3162)
!3162 = distinct !DILocation(line: 1055, column: 34, scope: !3151)
!3163 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3162)
!3164 = !DILocation(line: 0, scope: !411, inlinedAt: !3165)
!3165 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3162)
!3166 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3165)
!3167 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3165)
!3168 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3165, atomGroup: 1, atomRank: 2)
!3169 = !DILocation(line: 1055, column: 34, scope: !3151, atomGroup: 8, atomRank: 2)
!3170 = !DILocation(line: 1055, column: 33, scope: !3151, atomGroup: 9, atomRank: 2)
!3171 = !DILocation(line: 1055, column: 57, scope: !3151, atomGroup: 9, atomRank: 1)
!3172 = !DILocation(line: 1055, column: 62, scope: !3151)
!3173 = !DILocation(line: 1055, column: 67, scope: !3151, atomGroup: 10, atomRank: 2)
!3174 = !DILocation(line: 1055, column: 71, scope: !3151, atomGroup: 10, atomRank: 1)
!3175 = !DILocation(line: 1055, column: 76, scope: !3151)
!3176 = !DILocation(line: 1055, column: 82, scope: !3151)
!3177 = !DILocation(line: 1055, column: 88, scope: !3151, atomGroup: 11, atomRank: 2)
!3178 = !DILocation(line: 1055, column: 91, scope: !3151, atomGroup: 11, atomRank: 1)
!3179 = !DILocation(line: 1055, column: 102, scope: !3151)
!3180 = !DILocation(line: 1055, column: 93, scope: !3151, atomGroup: 12, atomRank: 2)
!3181 = !DILocation(line: 1055, column: 91, scope: !3151, atomGroup: 12, atomRank: 1)
!3182 = !DILocation(line: 1056, column: 19, scope: !3144, atomGroup: 14, atomRank: 1)
!3183 = !DILocation(line: 1056, column: 43, scope: !3144, atomGroup: 15, atomRank: 1)
!3184 = !DILocation(line: 1056, column: 70, scope: !3144)
!3185 = !DILocation(line: 1056, column: 70, scope: !3144, atomGroup: 16, atomRank: 2)
!3186 = !DILocation(line: 1056, column: 66, scope: !3144, atomGroup: 16, atomRank: 1)
!3187 = !DILocation(line: 1057, column: 2, scope: !3144)
!3188 = !DILocation(line: 1058, column: 1, scope: !3144)
!3189 = !DILocation(line: 1058, column: 1, scope: !3144, atomGroup: 17, atomRank: 1)
!3190 = distinct !DISubprogram(name: "Port_StoryStompOutfit", scope: !41, file: !41, line: 1059, type: !2233, scopeLine: 1059, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3191, keyInstructions: true)
!3191 = !{!3192, !3193, !3194}
!3192 = !DILocalVariable(name: "actor", arg: 1, scope: !3190, file: !41, line: 1059, type: !13)
!3193 = !DILocalVariable(name: "c", scope: !3190, file: !41, line: 1060, type: !2163)
!3194 = !DILocalVariable(name: "m", scope: !3190, file: !41, line: 1060, type: !277)
!3195 = !DILocation(line: 0, scope: !3190)
!3196 = !DILocation(line: 1062, column: 6, scope: !3197)
!3197 = distinct !DILexicalBlock(scope: !3190, file: !41, line: 1062, column: 5)
!3198 = !DILocation(line: 1062, column: 6, scope: !3197, atomGroup: 1, atomRank: 2)
!3199 = !DILocation(line: 1062, column: 24, scope: !3197, atomGroup: 1, atomRank: 1)
!3200 = !DILocation(line: 1062, column: 26, scope: !3197)
!3201 = !DILocation(line: 1062, column: 45, scope: !3197, atomGroup: 2, atomRank: 2)
!3202 = !DILocation(line: 1062, column: 48, scope: !3197, atomGroup: 2, atomRank: 1)
!3203 = !DILocation(line: 1063, column: 9, scope: !3197, atomGroup: 6, atomRank: 3)
!3204 = !DILocation(line: 1063, column: 9, scope: !3197, atomGroup: 6, atomRank: 2)
!3205 = !DILocation(line: 1063, column: 8, scope: !3197, atomGroup: 7, atomRank: 2)
!3206 = !DILocation(line: 1063, column: 28, scope: !3197, atomGroup: 7, atomRank: 1)
!3207 = !DILocation(line: 0, scope: !657, inlinedAt: !3208)
!3208 = distinct !DILocation(line: 1063, column: 34, scope: !3197)
!3209 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3208)
!3210 = !DILocation(line: 0, scope: !411, inlinedAt: !3211)
!3211 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3208)
!3212 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3211)
!3213 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3211)
!3214 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3211, atomGroup: 1, atomRank: 2)
!3215 = !DILocation(line: 1063, column: 34, scope: !3197, atomGroup: 8, atomRank: 2)
!3216 = !DILocation(line: 1063, column: 33, scope: !3197, atomGroup: 9, atomRank: 2)
!3217 = !DILocation(line: 1063, column: 57, scope: !3197, atomGroup: 9, atomRank: 1)
!3218 = !DILocation(line: 1063, column: 62, scope: !3197)
!3219 = !DILocation(line: 1063, column: 68, scope: !3197)
!3220 = !DILocation(line: 1063, column: 74, scope: !3197, atomGroup: 10, atomRank: 2)
!3221 = !DILocation(line: 1063, column: 77, scope: !3197, atomGroup: 10, atomRank: 1)
!3222 = !DILocation(line: 1063, column: 88, scope: !3197)
!3223 = !DILocation(line: 1063, column: 79, scope: !3197, atomGroup: 11, atomRank: 2)
!3224 = !DILocation(line: 1063, column: 77, scope: !3197, atomGroup: 11, atomRank: 1)
!3225 = !DILocation(line: 1064, column: 19, scope: !3190, atomGroup: 13, atomRank: 1)
!3226 = !DILocation(line: 1064, column: 47, scope: !3190, atomGroup: 14, atomRank: 2)
!3227 = !DILocation(line: 1064, column: 43, scope: !3190, atomGroup: 14, atomRank: 1)
!3228 = !DILocation(line: 1064, column: 76, scope: !3190)
!3229 = !DILocation(line: 1064, column: 76, scope: !3190, atomGroup: 15, atomRank: 2)
!3230 = !DILocation(line: 1064, column: 72, scope: !3190, atomGroup: 15, atomRank: 1)
!3231 = !DILocation(line: 1065, column: 2, scope: !3190)
!3232 = !DILocation(line: 1066, column: 1, scope: !3190)
!3233 = !DILocation(line: 1066, column: 1, scope: !3190, atomGroup: 16, atomRank: 1)
!3234 = distinct !DISubprogram(name: "Port_StoryCh4Outfit", scope: !41, file: !41, line: 1068, type: !2233, scopeLine: 1068, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3235, keyInstructions: true)
!3235 = !{!3236, !3237, !3238}
!3236 = !DILocalVariable(name: "actor", arg: 1, scope: !3234, file: !41, line: 1068, type: !13)
!3237 = !DILocalVariable(name: "c", scope: !3234, file: !41, line: 1069, type: !2163)
!3238 = !DILocalVariable(name: "m", scope: !3234, file: !41, line: 1069, type: !277)
!3239 = !DILocation(line: 0, scope: !3234)
!3240 = !DILocation(line: 1070, column: 5, scope: !3241)
!3241 = distinct !DILexicalBlock(scope: !3234, file: !41, line: 1070, column: 5)
!3242 = !DILocation(line: 1070, column: 24, scope: !3241, atomGroup: 1, atomRank: 2)
!3243 = !DILocation(line: 1070, column: 27, scope: !3241, atomGroup: 1, atomRank: 1)
!3244 = !DILocation(line: 1070, column: 75, scope: !3241, atomGroup: 5, atomRank: 3)
!3245 = !DILocation(line: 1070, column: 75, scope: !3241, atomGroup: 5, atomRank: 2)
!3246 = !DILocation(line: 1070, column: 74, scope: !3241, atomGroup: 6, atomRank: 2)
!3247 = !DILocation(line: 1070, column: 94, scope: !3241, atomGroup: 6, atomRank: 1)
!3248 = !DILocation(line: 0, scope: !657, inlinedAt: !3249)
!3249 = distinct !DILocation(line: 1070, column: 100, scope: !3241)
!3250 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3249)
!3251 = !DILocation(line: 0, scope: !411, inlinedAt: !3252)
!3252 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3249)
!3253 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3252)
!3254 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3252)
!3255 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3252, atomGroup: 1, atomRank: 2)
!3256 = !DILocation(line: 1070, column: 100, scope: !3241, atomGroup: 7, atomRank: 2)
!3257 = !DILocation(line: 1070, column: 99, scope: !3241, atomGroup: 8, atomRank: 2)
!3258 = !DILocation(line: 1070, column: 123, scope: !3241, atomGroup: 8, atomRank: 1)
!3259 = !DILocation(line: 1070, column: 128, scope: !3241)
!3260 = !DILocation(line: 1070, column: 133, scope: !3241, atomGroup: 9, atomRank: 2)
!3261 = !DILocation(line: 1070, column: 137, scope: !3241, atomGroup: 9, atomRank: 1)
!3262 = !DILocation(line: 1070, column: 148, scope: !3241)
!3263 = !DILocation(line: 1070, column: 139, scope: !3241, atomGroup: 10, atomRank: 2)
!3264 = !DILocation(line: 1070, column: 137, scope: !3241, atomGroup: 10, atomRank: 1)
!3265 = !DILocation(line: 1071, column: 19, scope: !3234, atomGroup: 12, atomRank: 1)
!3266 = !DILocation(line: 1071, column: 43, scope: !3234, atomGroup: 13, atomRank: 1)
!3267 = !DILocation(line: 1071, column: 70, scope: !3234)
!3268 = !DILocation(line: 1071, column: 70, scope: !3234, atomGroup: 14, atomRank: 2)
!3269 = !DILocation(line: 1071, column: 66, scope: !3234, atomGroup: 14, atomRank: 1)
!3270 = !DILocation(line: 1072, column: 2, scope: !3234)
!3271 = !DILocation(line: 1073, column: 1, scope: !3234)
!3272 = !DILocation(line: 1073, column: 1, scope: !3234, atomGroup: 15, atomRank: 1)
!3273 = distinct !DISubprogram(name: "Port_StoryCh4OutfitReady", scope: !41, file: !41, line: 1074, type: !628, scopeLine: 1074, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3274, keyInstructions: true)
!3274 = !{!3275, !3276, !3277}
!3275 = !DILocalVariable(name: "actor", arg: 1, scope: !3273, file: !41, line: 1074, type: !13)
!3276 = !DILocalVariable(name: "c", scope: !3273, file: !41, line: 1075, type: !2163)
!3277 = !DILocalVariable(name: "m", scope: !3273, file: !41, line: 1075, type: !277)
!3278 = !DILocation(line: 0, scope: !3273)
!3279 = !DILocation(line: 1076, column: 9, scope: !3273)
!3280 = !DILocation(line: 1076, column: 28, scope: !3273, atomGroup: 2, atomRank: 2)
!3281 = !DILocation(line: 1076, column: 31, scope: !3273, atomGroup: 2, atomRank: 1)
!3282 = !DILocation(line: 1076, column: 56, scope: !3273, atomGroup: 5, atomRank: 3)
!3283 = !DILocation(line: 1076, column: 56, scope: !3273, atomGroup: 5, atomRank: 2)
!3284 = !DILocation(line: 1076, column: 55, scope: !3273, atomGroup: 6, atomRank: 2)
!3285 = !DILocation(line: 1076, column: 75, scope: !3273, atomGroup: 6, atomRank: 1)
!3286 = !DILocation(line: 0, scope: !657, inlinedAt: !3287)
!3287 = distinct !DILocation(line: 1076, column: 80, scope: !3273)
!3288 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3287)
!3289 = !DILocation(line: 0, scope: !411, inlinedAt: !3290)
!3290 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3287)
!3291 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3290)
!3292 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3290)
!3293 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3290, atomGroup: 1, atomRank: 2)
!3294 = !DILocation(line: 1076, column: 80, scope: !3273, atomGroup: 7, atomRank: 2)
!3295 = !DILocation(line: 1076, column: 79, scope: !3273, atomGroup: 8, atomRank: 2)
!3296 = !DILocation(line: 1076, column: 103, scope: !3273, atomGroup: 8, atomRank: 1)
!3297 = !DILocation(line: 1076, column: 108, scope: !3273)
!3298 = !DILocation(line: 1076, column: 113, scope: !3273, atomGroup: 9, atomRank: 2)
!3299 = !DILocation(line: 1076, column: 117, scope: !3273, atomGroup: 9, atomRank: 1)
!3300 = !DILocation(line: 1076, column: 128, scope: !3273)
!3301 = !DILocation(line: 1076, column: 135, scope: !3273, atomGroup: 10, atomRank: 2)
!3302 = !DILocation(line: 1076, column: 138, scope: !3273, atomGroup: 10, atomRank: 1)
!3303 = !DILocation(line: 1076, column: 140, scope: !3273)
!3304 = !DILocation(line: 1076, column: 157, scope: !3273)
!3305 = !DILocation(line: 1076, column: 138, scope: !3273, atomGroup: 11, atomRank: 2)
!3306 = !DILocation(line: 1076, column: 2, scope: !3273, atomGroup: 11, atomRank: 1)
!3307 = distinct !DISubprogram(name: "Port_StoryAdoptWardrobeLoad", scope: !41, file: !41, line: 1080, type: !2375, scopeLine: 1080, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3308, keyInstructions: true)
!3308 = !{!3309, !3310, !3311, !3312, !3313, !3314}
!3309 = !DILocalVariable(name: "actor", arg: 1, scope: !3307, file: !41, line: 1080, type: !13)
!3310 = !DILocalVariable(name: "chara", arg: 2, scope: !3307, file: !41, line: 1080, type: !13)
!3311 = !DILocalVariable(name: "costume", arg: 3, scope: !3307, file: !41, line: 1080, type: !13)
!3312 = !DILocalVariable(name: "variant", arg: 4, scope: !3307, file: !41, line: 1080, type: !13)
!3313 = !DILocalVariable(name: "c", scope: !3307, file: !41, line: 1081, type: !2163)
!3314 = !DILocalVariable(name: "m", scope: !3307, file: !41, line: 1081, type: !277)
!3315 = !DILocation(line: 0, scope: !3307)
!3316 = !DILocation(line: 1083, column: 6, scope: !3317)
!3317 = distinct !DILexicalBlock(scope: !3307, file: !41, line: 1083, column: 5)
!3318 = !DILocation(line: 1083, column: 6, scope: !3317, atomGroup: 1, atomRank: 2)
!3319 = !DILocation(line: 1083, column: 24, scope: !3317, atomGroup: 1, atomRank: 1)
!3320 = !DILocation(line: 1084, column: 6, scope: !3317)
!3321 = !DILocation(line: 1084, column: 6, scope: !3317, atomGroup: 6, atomRank: 2)
!3322 = !DILocation(line: 1084, column: 38, scope: !3317, atomGroup: 6, atomRank: 1)
!3323 = !DILocation(line: 1084, column: 44, scope: !3317, atomGroup: 7, atomRank: 3)
!3324 = !DILocation(line: 1084, column: 44, scope: !3317, atomGroup: 7, atomRank: 2)
!3325 = !DILocation(line: 1084, column: 43, scope: !3317, atomGroup: 8, atomRank: 2)
!3326 = !DILocation(line: 1084, column: 63, scope: !3317, atomGroup: 8, atomRank: 1)
!3327 = !DILocation(line: 0, scope: !657, inlinedAt: !3328)
!3328 = distinct !DILocation(line: 1084, column: 69, scope: !3317)
!3329 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3328)
!3330 = !DILocation(line: 0, scope: !411, inlinedAt: !3331)
!3331 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3328)
!3332 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3331)
!3333 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3331)
!3334 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3331, atomGroup: 1, atomRank: 2)
!3335 = !DILocation(line: 1084, column: 69, scope: !3317, atomGroup: 9, atomRank: 2)
!3336 = !DILocation(line: 1084, column: 68, scope: !3317, atomGroup: 10, atomRank: 2)
!3337 = !DILocation(line: 1084, column: 92, scope: !3317, atomGroup: 10, atomRank: 1)
!3338 = !DILocation(line: 1085, column: 8, scope: !3317)
!3339 = !DILocation(line: 1085, column: 13, scope: !3317, atomGroup: 11, atomRank: 2)
!3340 = !DILocation(line: 1085, column: 20, scope: !3317, atomGroup: 11, atomRank: 1)
!3341 = !DILocation(line: 1085, column: 25, scope: !3317)
!3342 = !DILocation(line: 1085, column: 32, scope: !3317, atomGroup: 12, atomRank: 2)
!3343 = !DILocation(line: 1085, column: 41, scope: !3317, atomGroup: 12, atomRank: 1)
!3344 = !DILocation(line: 1085, column: 52, scope: !3317)
!3345 = !DILocation(line: 1085, column: 59, scope: !3317, atomGroup: 13, atomRank: 2)
!3346 = !DILocation(line: 1085, column: 41, scope: !3317, atomGroup: 13, atomRank: 1)
!3347 = !DILocation(line: 1087, column: 5, scope: !3348)
!3348 = distinct !DILexicalBlock(scope: !3307, file: !41, line: 1087, column: 5)
!3349 = !DILocation(line: 1087, column: 24, scope: !3348, atomGroup: 15, atomRank: 2)
!3350 = !DILocation(line: 1087, column: 27, scope: !3348, atomGroup: 15, atomRank: 1)
!3351 = !DILocation(line: 1087, column: 29, scope: !3348)
!3352 = !DILocation(line: 1087, column: 56, scope: !3348, atomGroup: 16, atomRank: 2)
!3353 = !DILocation(line: 1087, column: 27, scope: !3348, atomGroup: 16, atomRank: 1)
!3354 = !DILocation(line: 1088, column: 19, scope: !3307, atomGroup: 18, atomRank: 1)
!3355 = !DILocation(line: 1088, column: 43, scope: !3307, atomGroup: 19, atomRank: 1)
!3356 = !DILocation(line: 1088, column: 69, scope: !3307, atomGroup: 20, atomRank: 1)
!3357 = !DILocation(line: 1088, column: 78, scope: !3307, atomGroup: 21, atomRank: 1)
!3358 = !DILocation(line: 1089, column: 1, scope: !3307, atomGroup: 22, atomRank: 1)
!3359 = !DISubprogram(name: "Port_StorySceneActorShown", scope: !41, file: !41, line: 1081, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3360 = !DISubprogram(name: "Port_SequencePartner", scope: !41, file: !41, line: 1082, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3361 = distinct !DISubprogram(name: "Port_StoryNappaOutfitOwns", scope: !41, file: !41, line: 1090, type: !2375, scopeLine: 1090, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3362, keyInstructions: true)
!3362 = !{!3363, !3364, !3365, !3366}
!3363 = !DILocalVariable(name: "actor", arg: 1, scope: !3361, file: !41, line: 1090, type: !13)
!3364 = !DILocalVariable(name: "chara", arg: 2, scope: !3361, file: !41, line: 1090, type: !13)
!3365 = !DILocalVariable(name: "costume", arg: 3, scope: !3361, file: !41, line: 1090, type: !13)
!3366 = !DILocalVariable(name: "variant", arg: 4, scope: !3361, file: !41, line: 1090, type: !13)
!3367 = !DILocation(line: 0, scope: !3361)
!3368 = !DILocation(line: 1091, column: 14, scope: !3361, atomGroup: 2, atomRank: 2)
!3369 = !DILocation(line: 1091, column: 17, scope: !3361, atomGroup: 2, atomRank: 1)
!3370 = !DILocation(line: 1091, column: 2, scope: !3361, atomGroup: 1, atomRank: 1)
!3371 = distinct !DISubprogram(name: "Port_StoryNappaOutfitLoaded", scope: !41, file: !41, line: 1095, type: !3372, scopeLine: 1095, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3374, keyInstructions: true)
!3372 = !DISubroutineType(types: !3373)
!3373 = !{!13, !755, !13}
!3374 = !{!3375, !3376, !3377, !3378, !3379, !3380, !3381}
!3375 = !DILocalVariable(name: "ptr", arg: 1, scope: !3371, file: !41, line: 1095, type: !755)
!3376 = !DILocalVariable(name: "actor", arg: 2, scope: !3371, file: !41, line: 1095, type: !13)
!3377 = !DILocalVariable(name: "c", scope: !3371, file: !41, line: 1096, type: !2163)
!3378 = !DILocalVariable(name: "m", scope: !3371, file: !41, line: 1096, type: !277)
!3379 = !DILocalVariable(name: "chara", scope: !3371, file: !41, line: 1096, type: !13)
!3380 = !DILocalVariable(name: "costume", scope: !3371, file: !41, line: 1096, type: !13)
!3381 = !DILocalVariable(name: "variant", scope: !3371, file: !41, line: 1096, type: !13)
!3382 = distinct !DIAssignID()
!3383 = !DILocation(line: 0, scope: !3371)
!3384 = distinct !DIAssignID()
!3385 = distinct !DIAssignID()
!3386 = !DILocation(line: 1096, column: 61, scope: !3371)
!3387 = !DILocation(line: 1096, column: 65, scope: !3371, atomGroup: 1, atomRank: 1)
!3388 = distinct !DIAssignID()
!3389 = !DILocation(line: 1096, column: 74, scope: !3371, atomGroup: 2, atomRank: 1)
!3390 = distinct !DIAssignID()
!3391 = !DILocation(line: 1096, column: 85, scope: !3371, atomGroup: 3, atomRank: 1)
!3392 = distinct !DIAssignID()
!3393 = !DILocation(line: 1099, column: 12, scope: !3394)
!3394 = distinct !DILexicalBlock(scope: !3371, file: !41, line: 1099, column: 5)
!3395 = !DILocation(line: 1099, column: 10, scope: !3394, atomGroup: 4, atomRank: 2)
!3396 = !DILocation(line: 1099, column: 29, scope: !3394, atomGroup: 4, atomRank: 1)
!3397 = !DILocation(line: 1099, column: 40, scope: !3394)
!3398 = !DILocation(line: 1099, column: 61, scope: !3394, atomGroup: 6, atomRank: 2)
!3399 = !DILocation(line: 1099, column: 68, scope: !3394, atomGroup: 6, atomRank: 1)
!3400 = !DILocation(line: 1099, column: 78, scope: !3394, atomGroup: 7, atomRank: 3)
!3401 = !DILocation(line: 1099, column: 73, scope: !3394, atomGroup: 8, atomRank: 2)
!3402 = !DILocation(line: 1099, column: 68, scope: !3394, atomGroup: 8, atomRank: 1)
!3403 = !DILocation(line: 1100, column: 2, scope: !3371)
!3404 = !DILocation(line: 1101, column: 38, scope: !3405)
!3405 = distinct !DILexicalBlock(scope: !3371, file: !41, line: 1101, column: 5)
!3406 = !DILocation(line: 1101, column: 44, scope: !3405)
!3407 = !DILocation(line: 1101, column: 52, scope: !3405)
!3408 = !DILocation(line: 0, scope: !3361, inlinedAt: !3409)
!3409 = distinct !DILocation(line: 1101, column: 6, scope: !3405)
!3410 = !DILocation(line: 1091, column: 17, scope: !3361, inlinedAt: !3409, atomGroup: 2, atomRank: 1)
!3411 = !DILocation(line: 1101, column: 6, scope: !3405, atomGroup: 10, atomRank: 2)
!3412 = !DILocation(line: 1101, column: 5, scope: !3405, atomGroup: 10, atomRank: 1)
!3413 = !DILocation(line: 0, scope: !657, inlinedAt: !3414)
!3414 = distinct !DILocation(line: 1102, column: 4, scope: !3371)
!3415 = !DILocation(line: 202, column: 36, scope: !657, inlinedAt: !3414)
!3416 = !DILocation(line: 0, scope: !411, inlinedAt: !3417)
!3417 = distinct !DILocation(line: 202, column: 12, scope: !657, inlinedAt: !3414)
!3418 = !DILocation(line: 197, column: 18, scope: !411, inlinedAt: !3417)
!3419 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3417)
!3420 = !DILocation(line: 197, column: 13, scope: !411, inlinedAt: !3417, atomGroup: 1, atomRank: 2)
!3421 = !DILocation(line: 1102, column: 4, scope: !3371, atomGroup: 12, atomRank: 2)
!3422 = !DILocation(line: 1102, column: 30, scope: !3371)
!3423 = !DILocation(line: 1102, column: 37, scope: !3371, atomGroup: 13, atomRank: 1)
!3424 = !DILocation(line: 1102, column: 55, scope: !3371)
!3425 = !DILocation(line: 1102, column: 62, scope: !3371, atomGroup: 14, atomRank: 1)
!3426 = !DILocation(line: 1103, column: 2, scope: !3371)
!3427 = !DILocation(line: 1103, column: 44, scope: !3371, atomGroup: 15, atomRank: 1)
!3428 = !DILocation(line: 1103, column: 48, scope: !3371, atomGroup: 16, atomRank: 1)
!3429 = !DILocation(line: 1104, column: 1, scope: !3371)
!3430 = !DILocation(line: 1104, column: 1, scope: !3371, atomGroup: 17, atomRank: 1)
!3431 = !DISubprogram(name: "BtlChange_GetPlayer", scope: !41, file: !41, line: 1098, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3432 = !DISubprogram(name: "BtlChange_GetArgs", scope: !41, file: !41, line: 1097, type: !3433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3433 = !DISubroutineType(types: !3434)
!3434 = !{null, !2860, !2860, !2860, !2860, !2860, !2860, !2860}
!3435 = !DISubprogram(name: "BtlChange_SetDone", scope: !41, file: !41, line: 1097, type: !2233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3436 = !DISubprogram(name: "Port_DragonPowerTier", scope: !41, file: !41, line: 394, type: !653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3437 = !DISubprogram(name: "Port_ReviveProtected", scope: !41, file: !41, line: 396, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3438 = !DISubprogram(name: "Port_StoryProtectedDamage", scope: !41, file: !41, line: 399, type: !653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3439 = !DISubprogram(name: "BtlOpp_HasAbility", scope: !41, file: !41, line: 59, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3440 = !DISubprogram(name: "BtlParam_GetDamageTakenScale", scope: !41, file: !41, line: 60, type: !1884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3441 = !DISubprogram(name: "BtlStat_GetScale7", scope: !41, file: !41, line: 57, type: !1884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3442 = !DISubprogram(name: "Port_BattleScaleDamageCap", scope: !41, file: !41, line: 447, type: !653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3443 = !DISubprogram(name: "Port_PercentImpact", scope: !41, file: !41, line: 477, type: !3444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3444 = !DISubroutineType(types: !3445)
!3445 = !{!13, !13, !13, !13, !13, !13}
!3446 = !DISubprogram(name: "Battle_GetMode", scope: !41, file: !41, line: 49, type: !2687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3447 = !DISubprogram(name: "Port_TrainingNoKO", scope: !41, file: !41, line: 479, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3448 = distinct !DISubprogram(name: "MD_ComboTimer", scope: !1192, file: !1192, line: 11, type: !628, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3449, keyInstructions: true)
!3449 = !{!3450, !3451}
!3450 = !DILocalVariable(name: "damage", arg: 1, scope: !3448, file: !1192, line: 11, type: !13)
!3451 = !DILocalVariable(name: "v", scope: !3448, file: !1192, line: 11, type: !13)
!3452 = !DILocation(line: 0, scope: !3448)
!3453 = !DILocation(line: 11, column: 53, scope: !3454, atomGroup: 1, atomRank: 2)
!3454 = distinct !DILexicalBlock(scope: !3448, file: !1192, line: 11, column: 47)
!3455 = !DILocation(line: 11, column: 53, scope: !3454, atomGroup: 1, atomRank: 1)
!3456 = !DILocation(line: 11, column: 79, scope: !3448)
!3457 = !DILocation(line: 11, column: 85, scope: !3448)
!3458 = !DILocation(line: 11, column: 99, scope: !3448)
!3459 = !DILocation(line: 11, column: 73, scope: !3448)
!3460 = !DILocation(line: 11, column: 125, scope: !3448, atomGroup: 5, atomRank: 1)
!3461 = !DILocation(line: 11, column: 118, scope: !3448, atomGroup: 4, atomRank: 1)
!3462 = !DILocation(line: 11, scope: !3448, atomGroup: 2, atomRank: 1)
!3463 = !DILocation(line: 11, column: 135, scope: !3448, atomGroup: 6, atomRank: 1)
!3464 = !DISubprogram(name: "BtlEvent_Raise", scope: !41, file: !41, line: 48, type: !3465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3465 = !DISubroutineType(types: !3466)
!3466 = !{null, !11, !11}
!3467 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !41, file: !41, line: 47, type: !782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3468 = !DISubprogram(name: "Port_CombatPowerGapForProfile", scope: !41, file: !41, line: 829, type: !3469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3469 = !DISubroutineType(types: !3470)
!3470 = !{!35, !13, !13, !13, !13}
!3471 = !DISubprogram(name: "BulmaCombatContact", scope: !41, file: !41, line: 843, type: !3472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3472 = !DISubroutineType(types: !3473)
!3473 = !{null, !13, !13}
!3474 = !DISubprogram(name: "BtlChar_FrameMod", scope: !41, file: !41, line: 44, type: !2847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3475 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !41, file: !41, line: 867, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3476 = !DISubprogram(name: "BtlStage_IsReady", scope: !41, file: !41, line: 867, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3477 = !DISubprogram(name: "Port_NetActive", scope: !41, file: !41, line: 868, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3478 = !DISubprogram(name: "BattleReplay_IsActive", scope: !41, file: !41, line: 868, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3479 = !DISubprogram(name: "Port_StoryHeld", scope: !41, file: !41, line: 868, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3480 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !41, file: !41, line: 869, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3481 = !DISubprogram(name: "Battle_GetStage", scope: !41, file: !41, line: 867, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3482 = !DISubprogram(name: "BtlChar_GetPos", scope: !41, file: !41, line: 42, type: !3483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3483 = !DISubroutineType(types: !3484)
!3484 = !{!3485, !44}
!3485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !160, size: 64)
!3486 = !DISubprogram(name: "BtlStage_GetRadius", scope: !41, file: !41, line: 870, type: !3487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3487 = !DISubroutineType(types: !3488)
!3488 = !{!19}
!3489 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !41, file: !41, line: 869, type: !628, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3490 = !DISubprogram(name: "Port_GroundTrace", scope: !41, file: !41, line: 879, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3491 = !DISubroutineType(types: !3492)
!3492 = !{null, !3493, !13, !13, !13, !13}
!3493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3494, size: 64)
!3494 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !204)
!3495 = !DISubprogram(name: "Port_SatanBuuRushHit", scope: !41, file: !41, line: 852, type: !3496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3496 = !DISubroutineType(types: !3497)
!3497 = !{!13, !755, !2860}
!3498 = !DISubprogram(name: "Port_StoryGenkiCinematicHit", scope: !41, file: !41, line: 861, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3499 = !DISubprogram(name: "Port_StoryAttackContact", scope: !41, file: !41, line: 861, type: !3500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3500 = !DISubroutineType(types: !3501)
!3501 = !{null, !13, !13, !13}
!3502 = !DISubprogram(name: "Port_AssistBeamQueuedDamage", scope: !41, file: !41, line: 819, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3503 = !DISubprogram(name: "Port_AssistDamage", scope: !41, file: !41, line: 819, type: !634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
