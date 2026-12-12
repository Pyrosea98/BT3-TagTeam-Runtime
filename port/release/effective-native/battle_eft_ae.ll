; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftSprSlot = type { [16 x %struct.EftSprLayer], i32, i32, [2 x i32] }
%struct.EftSprLayer = type { float, float, float, float, float, float, float, i32, i32, i32, i32, float, %struct.Vec4, %struct.Vec4, i32, [3 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.EftSprKey = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, [4 x i8], i32, [2 x i32] }
%struct.EftAeMtx = type { [4 x [4 x float]] }
%struct.EftAeTex = type { i64, i32, i32 }
%struct.EftAeVramEntry = type { i32, i32, i32, i32 }
%struct.StgColSeg = type { %struct.StgColVec, %struct.StgColVec }
%struct.StgColVec = type { float, float, float, float }
%struct.TdEvent = type { i32, i32, i32, i32, float, float, float, float, float, float, float, float, float }
%struct.StgColSphere = type { %struct.StgColVec, float, float, [2 x float] }
%struct.StgColHit = type { i32, [12 x i8], %struct.StgColVec, %struct.StgColPoly, i32, [12 x i8] }
%struct.StgColPoly = type { i32, i32, [2 x i32], %struct.StgColVec }
%struct.EftAeClipVtx = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.EftAeScr = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.BtlTask = type { i8, i8, i16, i32, i16, i8, i8, i32, %struct.Vec4, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.EftAeImage = type { [16 x i8], i32, i32, [24 x i8], i64, [8 x i8] }

@gEftSprAnimPool = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [36 x i8] c"case06 floor frame layer/last/found\00", align 1, !dbg !0
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [44 x i8] c"case06 floor gap/offset/centerY/radius x100\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [50 x i8] c"case06 sphere objects touchingLo/Hi nearby24Lo/Hi\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [57 x i8] c"cinematic sphere floor frame centerY100 radius100 result\00", align 1, !dbg !17
@gOtZ = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gEftSprGridUv2x2 = external local_unnamed_addr global [4 x [4 x float]], align 16
@gEftSprGridUv4x2 = external local_unnamed_addr global [8 x [4 x float]], align 16
@gEftSprGridUv4x4 = external local_unnamed_addr global [16 x [4 x float]], align 16
@gEftSprGridUv3x3 = external local_unnamed_addr global [9 x [4 x float]], align 16
@gEftSprSubdivCorner = external local_unnamed_addr global [4 x [4 x i32]], align 16
@gBtlTaskRoot = external local_unnamed_addr global i32, align 4
@gBtlTaskCur = external local_unnamed_addr global i32, align 4
@gEftVram = external local_unnamed_addr global i32, align 4
@.str.4 = private unnamed_addr constant [94 x i8] c"effect textures of a frame, the most: textures / blocks of palettes / images end at block / -\00", align 1, !dbg !22
@sPortVramPeak = internal global [3 x i32] zeroinitializer, align 4, !dbg !27
@sPortVramSaid = internal global [2 x i8] zeroinitializer, align 1, !dbg !194
@sPortClutTop = internal unnamed_addr global i32 13440, align 4, !dbg !197
@switch.table.EftSprAnim_GetGridCells = private unnamed_addr constant [4 x i32] [i32 4, i32 8, i32 16, i32 9], align 4
@switch.table.EftSprAnim_SetGridUv = private unnamed_addr constant [4 x ptr] [ptr @gEftSprGridUv2x2, ptr @gEftSprGridUv4x2, ptr @gEftSprGridUv4x4, ptr @gEftSprGridUv3x3], align 8

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftSpr_IsOffScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !208 {
    #dbg_value(i32 %0, !212, !DIExpression(), !215)
    #dbg_value(i32 %1, !213, !DIExpression(), !215)
    #dbg_value(i32 %2, !214, !DIExpression(), !215)
  %4 = icmp slt i32 %2, 1, !dbg !216
  %5 = add i32 %0, -65520, !dbg !218
  %6 = icmp ult i32 %5, -65519, !dbg !218
  %7 = or i1 %6, %4, !dbg !218
  %8 = add i32 %1, -65520, !dbg !218
  %9 = icmp ult i32 %8, -65519, !dbg !218
  %10 = or i1 %9, %7, !dbg !218
  %11 = zext i1 %10 to i32, !dbg !218
  ret i32 %11, !dbg !219
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_InitPool() local_unnamed_addr #1 !dbg !220 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 49664, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !223
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !224
  store ptr addrspace(271) %2, ptr @gEftSprAnimPool, align 4, !dbg !225
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 49664) #20, !dbg !226
  ret void, !dbg !227
}

; Function Attrs: noimplicitfloat
declare !dbg !228 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_TermPool() local_unnamed_addr #1 !dbg !234 {
  %1 = load ptr addrspace(271), ptr @gEftSprAnimPool, align 4, !dbg !235
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !235
  tail call void @Heap_Free(ptr noundef %2) #20, !dbg !236
  store ptr addrspace(271) null, ptr @gEftSprAnimPool, align 4, !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noimplicitfloat
declare !dbg !239 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftSprAnim_AllocSlot() local_unnamed_addr #3 !dbg !242 {
  %1 = load ptr addrspace(271), ptr @gEftSprAnimPool, align 4, !dbg !301
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1536, !dbg !302
    #dbg_value(i32 0, !300, !DIExpression(), !303)
    #dbg_value(ptr addrspace(271) %2, !299, !DIExpression(), !303)
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !304
  %4 = icmp eq i32 %3, 0, !dbg !308
  br i1 %4, label %5, label %11, !dbg !309

5:                                                ; preds = %131, %127, %123, %119, %115, %111, %107, %103, %99, %95, %91, %87, %83, %79, %75, %71, %67, %63, %59, %55, %51, %47, %43, %39, %35, %31, %27, %23, %19, %15, %11, %0
  %6 = phi i32 [ 0, %0 ], [ 1, %11 ], [ 2, %15 ], [ 3, %19 ], [ 4, %23 ], [ 5, %27 ], [ 6, %31 ], [ 7, %35 ], [ 8, %39 ], [ 9, %43 ], [ 10, %47 ], [ 11, %51 ], [ 12, %55 ], [ 13, %59 ], [ 14, %63 ], [ 15, %67 ], [ 16, %71 ], [ 17, %75 ], [ 18, %79 ], [ 19, %83 ], [ 20, %87 ], [ 21, %91 ], [ 22, %95 ], [ 23, %99 ], [ 24, %103 ], [ 25, %107 ], [ 26, %111 ], [ 27, %115 ], [ 28, %119 ], [ 29, %123 ], [ 30, %127 ], [ 31, %131 ]
  %7 = phi ptr addrspace(271) [ %2, %0 ], [ %12, %11 ], [ %16, %15 ], [ %20, %19 ], [ %24, %23 ], [ %28, %27 ], [ %32, %31 ], [ %36, %35 ], [ %40, %39 ], [ %44, %43 ], [ %48, %47 ], [ %52, %51 ], [ %56, %55 ], [ %60, %59 ], [ %64, %63 ], [ %68, %67 ], [ %72, %71 ], [ %76, %75 ], [ %80, %79 ], [ %84, %83 ], [ %88, %87 ], [ %92, %91 ], [ %96, %95 ], [ %100, %99 ], [ %104, %103 ], [ %108, %107 ], [ %112, %111 ], [ %116, %115 ], [ %120, %119 ], [ %124, %123 ], [ %128, %127 ], [ %132, %131 ]
  store i32 1, ptr addrspace(271) %7, align 4, !dbg !310
  %8 = load ptr addrspace(271), ptr @gEftSprAnimPool, align 4, !dbg !312
  %9 = getelementptr inbounds nuw %struct.EftSprSlot, ptr addrspace(271) %8, i32 %6, !dbg !313
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !314
  br label %135, !dbg !315

11:                                               ; preds = %0
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 3088, !dbg !316
    #dbg_value(ptr addrspace(271) %12, !299, !DIExpression(), !303)
    #dbg_value(i32 1, !300, !DIExpression(), !303)
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !304
  %14 = icmp eq i32 %13, 0, !dbg !317
  br i1 %14, label %5, label %15, !dbg !318

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4640, !dbg !319
    #dbg_value(ptr addrspace(271) %16, !299, !DIExpression(), !303)
    #dbg_value(i32 2, !300, !DIExpression(), !303)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !304
  %18 = icmp eq i32 %17, 0, !dbg !320
  br i1 %18, label %5, label %19, !dbg !321

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6192, !dbg !322
    #dbg_value(ptr addrspace(271) %20, !299, !DIExpression(), !303)
    #dbg_value(i32 3, !300, !DIExpression(), !303)
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !304
  %22 = icmp eq i32 %21, 0, !dbg !323
  br i1 %22, label %5, label %23, !dbg !324

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7744, !dbg !325
    #dbg_value(ptr addrspace(271) %24, !299, !DIExpression(), !303)
    #dbg_value(i32 4, !300, !DIExpression(), !303)
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !304
  %26 = icmp eq i32 %25, 0, !dbg !326
  br i1 %26, label %5, label %27, !dbg !327

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 9296, !dbg !328
    #dbg_value(ptr addrspace(271) %28, !299, !DIExpression(), !303)
    #dbg_value(i32 5, !300, !DIExpression(), !303)
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !304
  %30 = icmp eq i32 %29, 0, !dbg !329
  br i1 %30, label %5, label %31, !dbg !330

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 10848, !dbg !331
    #dbg_value(ptr addrspace(271) %32, !299, !DIExpression(), !303)
    #dbg_value(i32 6, !300, !DIExpression(), !303)
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !304
  %34 = icmp eq i32 %33, 0, !dbg !332
  br i1 %34, label %5, label %35, !dbg !333

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12400, !dbg !334
    #dbg_value(ptr addrspace(271) %36, !299, !DIExpression(), !303)
    #dbg_value(i32 7, !300, !DIExpression(), !303)
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !304
  %38 = icmp eq i32 %37, 0, !dbg !335
  br i1 %38, label %5, label %39, !dbg !336

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 13952, !dbg !337
    #dbg_value(ptr addrspace(271) %40, !299, !DIExpression(), !303)
    #dbg_value(i32 8, !300, !DIExpression(), !303)
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !304
  %42 = icmp eq i32 %41, 0, !dbg !338
  br i1 %42, label %5, label %43, !dbg !339

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 15504, !dbg !340
    #dbg_value(ptr addrspace(271) %44, !299, !DIExpression(), !303)
    #dbg_value(i32 9, !300, !DIExpression(), !303)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !304
  %46 = icmp eq i32 %45, 0, !dbg !341
  br i1 %46, label %5, label %47, !dbg !342

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 17056, !dbg !343
    #dbg_value(ptr addrspace(271) %48, !299, !DIExpression(), !303)
    #dbg_value(i32 10, !300, !DIExpression(), !303)
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !304
  %50 = icmp eq i32 %49, 0, !dbg !344
  br i1 %50, label %5, label %51, !dbg !345

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 18608, !dbg !346
    #dbg_value(ptr addrspace(271) %52, !299, !DIExpression(), !303)
    #dbg_value(i32 11, !300, !DIExpression(), !303)
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !304
  %54 = icmp eq i32 %53, 0, !dbg !347
  br i1 %54, label %5, label %55, !dbg !348

55:                                               ; preds = %51
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20160, !dbg !349
    #dbg_value(ptr addrspace(271) %56, !299, !DIExpression(), !303)
    #dbg_value(i32 12, !300, !DIExpression(), !303)
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !304
  %58 = icmp eq i32 %57, 0, !dbg !350
  br i1 %58, label %5, label %59, !dbg !351

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 21712, !dbg !352
    #dbg_value(ptr addrspace(271) %60, !299, !DIExpression(), !303)
    #dbg_value(i32 13, !300, !DIExpression(), !303)
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !304
  %62 = icmp eq i32 %61, 0, !dbg !353
  br i1 %62, label %5, label %63, !dbg !354

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 23264, !dbg !355
    #dbg_value(ptr addrspace(271) %64, !299, !DIExpression(), !303)
    #dbg_value(i32 14, !300, !DIExpression(), !303)
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !304
  %66 = icmp eq i32 %65, 0, !dbg !356
  br i1 %66, label %5, label %67, !dbg !357

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24816, !dbg !358
    #dbg_value(ptr addrspace(271) %68, !299, !DIExpression(), !303)
    #dbg_value(i32 15, !300, !DIExpression(), !303)
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !304
  %70 = icmp eq i32 %69, 0, !dbg !359
  br i1 %70, label %5, label %71, !dbg !360

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 26368, !dbg !361
    #dbg_value(ptr addrspace(271) %72, !299, !DIExpression(), !303)
    #dbg_value(i32 16, !300, !DIExpression(), !303)
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !304
  %74 = icmp eq i32 %73, 0, !dbg !362
  br i1 %74, label %5, label %75, !dbg !363

75:                                               ; preds = %71
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 27920, !dbg !364
    #dbg_value(ptr addrspace(271) %76, !299, !DIExpression(), !303)
    #dbg_value(i32 17, !300, !DIExpression(), !303)
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !304
  %78 = icmp eq i32 %77, 0, !dbg !365
  br i1 %78, label %5, label %79, !dbg !366

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 29472, !dbg !367
    #dbg_value(ptr addrspace(271) %80, !299, !DIExpression(), !303)
    #dbg_value(i32 18, !300, !DIExpression(), !303)
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !304
  %82 = icmp eq i32 %81, 0, !dbg !368
  br i1 %82, label %5, label %83, !dbg !369

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 31024, !dbg !370
    #dbg_value(ptr addrspace(271) %84, !299, !DIExpression(), !303)
    #dbg_value(i32 19, !300, !DIExpression(), !303)
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !304
  %86 = icmp eq i32 %85, 0, !dbg !371
  br i1 %86, label %5, label %87, !dbg !372

87:                                               ; preds = %83
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32576, !dbg !373
    #dbg_value(ptr addrspace(271) %88, !299, !DIExpression(), !303)
    #dbg_value(i32 20, !300, !DIExpression(), !303)
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !304
  %90 = icmp eq i32 %89, 0, !dbg !374
  br i1 %90, label %5, label %91, !dbg !375

91:                                               ; preds = %87
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 34128, !dbg !376
    #dbg_value(ptr addrspace(271) %92, !299, !DIExpression(), !303)
    #dbg_value(i32 21, !300, !DIExpression(), !303)
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !304
  %94 = icmp eq i32 %93, 0, !dbg !377
  br i1 %94, label %5, label %95, !dbg !378

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 35680, !dbg !379
    #dbg_value(ptr addrspace(271) %96, !299, !DIExpression(), !303)
    #dbg_value(i32 22, !300, !DIExpression(), !303)
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !304
  %98 = icmp eq i32 %97, 0, !dbg !380
  br i1 %98, label %5, label %99, !dbg !381

99:                                               ; preds = %95
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 37232, !dbg !382
    #dbg_value(ptr addrspace(271) %100, !299, !DIExpression(), !303)
    #dbg_value(i32 23, !300, !DIExpression(), !303)
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !304
  %102 = icmp eq i32 %101, 0, !dbg !383
  br i1 %102, label %5, label %103, !dbg !384

103:                                              ; preds = %99
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 38784, !dbg !385
    #dbg_value(ptr addrspace(271) %104, !299, !DIExpression(), !303)
    #dbg_value(i32 24, !300, !DIExpression(), !303)
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !304
  %106 = icmp eq i32 %105, 0, !dbg !386
  br i1 %106, label %5, label %107, !dbg !387

107:                                              ; preds = %103
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40336, !dbg !388
    #dbg_value(ptr addrspace(271) %108, !299, !DIExpression(), !303)
    #dbg_value(i32 25, !300, !DIExpression(), !303)
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !304
  %110 = icmp eq i32 %109, 0, !dbg !389
  br i1 %110, label %5, label %111, !dbg !390

111:                                              ; preds = %107
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 41888, !dbg !391
    #dbg_value(ptr addrspace(271) %112, !299, !DIExpression(), !303)
    #dbg_value(i32 26, !300, !DIExpression(), !303)
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !304
  %114 = icmp eq i32 %113, 0, !dbg !392
  br i1 %114, label %5, label %115, !dbg !393

115:                                              ; preds = %111
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 43440, !dbg !394
    #dbg_value(ptr addrspace(271) %116, !299, !DIExpression(), !303)
    #dbg_value(i32 27, !300, !DIExpression(), !303)
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !304
  %118 = icmp eq i32 %117, 0, !dbg !395
  br i1 %118, label %5, label %119, !dbg !396

119:                                              ; preds = %115
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44992, !dbg !397
    #dbg_value(ptr addrspace(271) %120, !299, !DIExpression(), !303)
    #dbg_value(i32 28, !300, !DIExpression(), !303)
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !304
  %122 = icmp eq i32 %121, 0, !dbg !398
  br i1 %122, label %5, label %123, !dbg !399

123:                                              ; preds = %119
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 46544, !dbg !400
    #dbg_value(ptr addrspace(271) %124, !299, !DIExpression(), !303)
    #dbg_value(i32 29, !300, !DIExpression(), !303)
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !304
  %126 = icmp eq i32 %125, 0, !dbg !401
  br i1 %126, label %5, label %127, !dbg !402

127:                                              ; preds = %123
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48096, !dbg !403
    #dbg_value(ptr addrspace(271) %128, !299, !DIExpression(), !303)
    #dbg_value(i32 30, !300, !DIExpression(), !303)
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !304
  %130 = icmp eq i32 %129, 0, !dbg !404
  br i1 %130, label %5, label %131, !dbg !405

131:                                              ; preds = %127
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 49648, !dbg !406
    #dbg_value(ptr addrspace(271) %132, !299, !DIExpression(), !303)
    #dbg_value(i32 31, !300, !DIExpression(), !303)
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !304
  %134 = icmp eq i32 %133, 0, !dbg !407
  br i1 %134, label %5, label %135, !dbg !408

135:                                              ; preds = %131, %5
  %136 = phi ptr [ %10, %5 ], [ null, %131 ], !dbg !303
  ret ptr %136, !dbg !409
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftSprAnim_FreeSlot(ptr noundef writeonly captures(none) initializes((1536, 1540)) %0) local_unnamed_addr #5 !dbg !410 {
    #dbg_value(ptr %0, !414, !DIExpression(), !415)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1536, !dbg !416
  store i32 0, ptr %2, align 4, !dbg !417
  ret void, !dbg !418
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_Create(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !419 {
    #dbg_value(ptr %0, !488, !DIExpression(), !491)
    #dbg_value(ptr %1, !489, !DIExpression(), !491)
    #dbg_value(ptr %2, !490, !DIExpression(), !491)
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 80) #20, !dbg !492
  %5 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !493
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !494
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !495
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !496
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !497
  %8 = tail call ptr @EftSprAnim_AllocSlot() #21, !dbg !498
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !499
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !500
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !501
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1540, !dbg !502
  store i32 1, ptr addrspace(271) %11, align 4, !dbg !503
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !504
  tail call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !505
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !506
  tail call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 1.000000e+00) #20, !dbg !507
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !508
  tail call void @Vec4_Set(ptr noundef nonnull %14, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !509
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !510
  tail call void @Vec4_Set(ptr noundef nonnull %15, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !511
  %16 = load ptr addrspace(271), ptr %0, align 4, !dbg !512
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !513
    #dbg_value(ptr %17, !514, !DIExpression(), !522)
    #dbg_value(ptr %17, !524, !DIExpression(), !530)
    #dbg_value(ptr addrspace(271) poison, !519, !DIExpression(), !522)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !520, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !522)
    #dbg_value(i32 0, !521, !DIExpression(), !522)
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 4
  %19 = load i8, ptr %18, align 4, !dbg !532
  %20 = icmp eq i8 %19, 0, !dbg !534
  br i1 %20, label %41, label %21, !dbg !535

21:                                               ; preds = %3
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !536
  %23 = load i32, ptr %22, align 4, !dbg !536
    #dbg_value(!DIArgList(ptr addrspace(271) %16, i32 %23), !520, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !522)
  %24 = getelementptr inbounds i8, ptr addrspace(271) %16, i32 %23, !dbg !537
    #dbg_value(ptr addrspace(271) %24, !520, !DIExpression(), !522)
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !538
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !539
    #dbg_value(ptr addrspace(271) %26, !519, !DIExpression(), !522)
  br label %27, !dbg !540

27:                                               ; preds = %27, %21
  %28 = phi i32 [ %37, %27 ], [ 0, %21 ]
  %29 = phi ptr addrspace(271) [ %35, %27 ], [ %24, %21 ]
  %30 = phi ptr addrspace(271) [ %36, %27 ], [ %26, %21 ]
    #dbg_value(i32 %28, !521, !DIExpression(), !522)
    #dbg_value(ptr addrspace(271) %29, !520, !DIExpression(), !522)
    #dbg_value(ptr addrspace(271) %30, !519, !DIExpression(), !522)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 20, !dbg !541
  store ptr addrspace(271) %29, ptr addrspace(271) %31, align 4, !dbg !543
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !544
  %33 = load i8, ptr addrspace(271) %32, align 4, !dbg !544
  %34 = zext i8 %33 to i32, !dbg !545
  %35 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %29, i32 %34, !dbg !546
    #dbg_value(ptr addrspace(271) %35, !520, !DIExpression(), !522)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !547
    #dbg_value(ptr addrspace(271) %36, !519, !DIExpression(), !522)
  %37 = add nuw nsw i32 %28, 1, !dbg !548
    #dbg_value(i32 %37, !521, !DIExpression(), !522)
  %38 = load i8, ptr %18, align 4, !dbg !532
  %39 = zext i8 %38 to i32, !dbg !549
  %40 = icmp samesign ult i32 %37, %39, !dbg !550
  br i1 %40, label %27, label %41, !dbg !551, !llvm.loop !552

41:                                               ; preds = %27, %3
  tail call void @EftSprAnim_Start(ptr noundef nonnull %0) #21, !dbg !554
  ret void, !dbg !555
}

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @EftSprPack_Bind(ptr noundef %0) local_unnamed_addr #6 !dbg !515 {
    #dbg_value(ptr %0, !514, !DIExpression(), !560)
    #dbg_value(ptr %0, !524, !DIExpression(), !561)
    #dbg_value(ptr addrspace(271) poison, !519, !DIExpression(), !560)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !520, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !560)
    #dbg_value(i32 0, !521, !DIExpression(), !560)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i8, ptr %2, align 4, !dbg !563
  %4 = icmp eq i8 %3, 0, !dbg !564
  br i1 %4, label %26, label %5, !dbg !565

5:                                                ; preds = %1
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !566
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !567
  %8 = load i32, ptr %7, align 4, !dbg !567
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %8), !520, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !560)
  %9 = getelementptr inbounds i8, ptr addrspace(271) %6, i32 %8, !dbg !568
    #dbg_value(ptr addrspace(271) %9, !520, !DIExpression(), !560)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !569
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !570
    #dbg_value(ptr addrspace(271) %11, !519, !DIExpression(), !560)
  br label %12, !dbg !571

12:                                               ; preds = %5, %12
  %13 = phi i32 [ %22, %12 ], [ 0, %5 ]
  %14 = phi ptr addrspace(271) [ %20, %12 ], [ %9, %5 ]
  %15 = phi ptr addrspace(271) [ %21, %12 ], [ %11, %5 ]
    #dbg_value(i32 %13, !521, !DIExpression(), !560)
    #dbg_value(ptr addrspace(271) %14, !520, !DIExpression(), !560)
    #dbg_value(ptr addrspace(271) %15, !519, !DIExpression(), !560)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !572
  store ptr addrspace(271) %14, ptr addrspace(271) %16, align 4, !dbg !573
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !574
  %18 = load i8, ptr addrspace(271) %17, align 4, !dbg !574
  %19 = zext i8 %18 to i32, !dbg !575
  %20 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %14, i32 %19, !dbg !576
    #dbg_value(ptr addrspace(271) %20, !520, !DIExpression(), !560)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !577
    #dbg_value(ptr addrspace(271) %21, !519, !DIExpression(), !560)
  %22 = add nuw nsw i32 %13, 1, !dbg !578
    #dbg_value(i32 %22, !521, !DIExpression(), !560)
  %23 = load i8, ptr %2, align 4, !dbg !563
  %24 = zext i8 %23 to i32, !dbg !579
  %25 = icmp samesign ult i32 %22, %24, !dbg !580
  br i1 %25, label %12, label %26, !dbg !581, !llvm.loop !582

26:                                               ; preds = %12, %1
  ret void, !dbg !584
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_Start(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !585 {
    #dbg_value(ptr %0, !589, !DIExpression(), !601)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !602
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !603
    #dbg_value(ptr addrspace(271) poison, !590, !DIExpression(), !601)
    #dbg_value(ptr %3, !524, !DIExpression(), !604)
    #dbg_value(ptr addrspace(271) poison, !591, !DIExpression(), !601)
    #dbg_value(ptr %3, !606, !DIExpression(), !611)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !613
  %5 = load i8, ptr %4, align 4, !dbg !614
  %6 = zext i8 %5 to i32, !dbg !615
    #dbg_value(i32 %6, !592, !DIExpression(), !601)
    #dbg_value(ptr addrspace(271) poison, !593, !DIExpression(), !601)
    #dbg_value(i32 0, !595, !DIExpression(), !601)
  %7 = icmp eq i8 %5, 0, !dbg !616
  br i1 %7, label %89, label %8, !dbg !617

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !618
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !618
    #dbg_value(ptr addrspace(271) %10, !593, !DIExpression(), !601)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !619
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !620
    #dbg_value(ptr addrspace(271) %12, !591, !DIExpression(), !601)
  br label %13, !dbg !621

13:                                               ; preds = %8, %84
  %14 = phi ptr addrspace(271) [ %86, %84 ], [ %12, %8 ]
  %15 = phi i32 [ %87, %84 ], [ 0, %8 ]
  %16 = phi ptr addrspace(271) [ %85, %84 ], [ %10, %8 ]
    #dbg_value(ptr addrspace(271) %14, !591, !DIExpression(), !601)
    #dbg_value(i32 %15, !595, !DIExpression(), !601)
    #dbg_value(ptr addrspace(271) %16, !593, !DIExpression(), !601)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 80, !dbg !622
  store ptr addrspace(271) %14, ptr addrspace(271) %17, align 4, !dbg !623
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !624
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !625
  %19 = load i16, ptr addrspace(271) %18, align 4, !dbg !625
  %20 = sext i16 %19 to i32, !dbg !626
  %21 = add nsw i32 %20, -1, !dbg !627
  %22 = sitofp i32 %21 to float, !dbg !628
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !629
  store float %22, ptr addrspace(271) %23, align 4, !dbg !630
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !631
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !632
  %26 = sitofp i32 %25 to float, !dbg !633
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !634
  store float %26, ptr addrspace(271) %27, align 4, !dbg !635
  %28 = load i32, ptr addrspace(271) %24, align 4, !dbg !636
  %29 = sitofp i32 %28 to float, !dbg !637
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !638
  store float %29, ptr addrspace(271) %30, align 4, !dbg !639
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !640
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !641
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !642
  store float 1.000000e+00, ptr addrspace(271) %32, align 4, !dbg !643
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !644
  store float 0.000000e+00, ptr addrspace(271) %33, align 4, !dbg !645
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3, !dbg !646
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !647
  %36 = uitofp i8 %35 to float, !dbg !648
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !649
  store float %36, ptr addrspace(271) %37, align 4, !dbg !650
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 40, !dbg !651
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !652
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !653
  store i32 0, ptr addrspace(271) %39, align 4, !dbg !654
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !655
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !655
  %42 = and i32 %41, 1, !dbg !657
  %43 = icmp eq i32 %42, 0, !dbg !658
  br i1 %43, label %67, label %44, !dbg !659

44:                                               ; preds = %13
  %45 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !660
    #dbg_value(ptr %45, !662, !DIExpression(), !667)
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 20, !dbg !669
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !669
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 6, !dbg !670
  %49 = load i8, ptr %48, align 2, !dbg !670
  %50 = zext i8 %49 to i32, !dbg !671
  %51 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %47, i32 %50, !dbg !671
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 52, !dbg !672
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !673
  %54 = sitofp i32 %53 to float, !dbg !674
  store float %54, ptr addrspace(271) %16, align 4, !dbg !675
    #dbg_value(ptr %45, !676, !DIExpression(), !679)
  %55 = load ptr addrspace(271), ptr %46, align 4, !dbg !681
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 5, !dbg !682
  %57 = load i8, ptr %56, align 1, !dbg !682
  %58 = zext i8 %57 to i32, !dbg !683
  %59 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %55, i32 %58, !dbg !683
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 52, !dbg !684
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !685
  %62 = sitofp i32 %61 to float, !dbg !686
  store float %62, ptr addrspace(271) %23, align 4, !dbg !687
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 7, !dbg !688
  %64 = load i8, ptr addrspace(271) %63, align 1, !dbg !689
  %65 = sext i8 %64 to i32, !dbg !690
  store i32 %65, ptr addrspace(271) %39, align 4, !dbg !691
  %66 = load i32, ptr addrspace(271) %40, align 4, !dbg !692
  br label %67, !dbg !693

67:                                               ; preds = %44, %13
  %68 = phi i32 [ %66, %44 ], [ %41, %13 ], !dbg !692
  %69 = and i32 %68, 64, !dbg !694
  %70 = icmp eq i32 %69, 0, !dbg !695
  br i1 %70, label %84, label %71, !dbg !696

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !697
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !698
    #dbg_value(ptr addrspace(271) %73, !596, !DIExpression(), !699)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !700
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !701
  tail call void @Vec4_Set(ptr noundef %75, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !702
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !703
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !704
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !705
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !706
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 20, !dbg !707
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !707
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !708
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !708
  tail call void @Vec4_Set(ptr noundef %77, float noundef %79, float noundef %81, float noundef %83, float noundef 1.000000e+00) #20, !dbg !709
  br label %84, !dbg !710

84:                                               ; preds = %71, %67
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 96, !dbg !711
    #dbg_value(ptr addrspace(271) %85, !593, !DIExpression(), !601)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !712
    #dbg_value(ptr addrspace(271) %86, !591, !DIExpression(), !601)
  %87 = add nuw nsw i32 %15, 1, !dbg !713
    #dbg_value(i32 %87, !595, !DIExpression(), !601)
  %88 = icmp eq i32 %87, %6, !dbg !714
  br i1 %88, label %89, label %13, !dbg !715, !llvm.loop !716

89:                                               ; preds = %84, %1
  ret void, !dbg !718
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSprAnim_Destroy(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 !dbg !719 {
    #dbg_value(ptr %0, !721, !DIExpression(), !722)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !723
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !723
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !724
    #dbg_value(ptr %4, !414, !DIExpression(), !725)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 1536, !dbg !727
  store i32 0, ptr %5, align 4, !dbg !728
  ret void, !dbg !729
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef ptr @EftSprPack_Get(ptr noundef readonly returned captures(ret: address, provenance) %0) local_unnamed_addr #0 !dbg !730 {
    #dbg_value(ptr %0, !734, !DIExpression(), !735)
  ret ptr %0, !dbg !736
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @EftSprPack_GetLayers(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #0 !dbg !525 {
    #dbg_value(ptr %0, !524, !DIExpression(), !737)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !738
  ret ptr %2, !dbg !739
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 256) i32 @EftSprPack_GetLayerCount(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !607 {
    #dbg_value(ptr %0, !606, !DIExpression(), !740)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !741
  %3 = load i8, ptr %2, align 4, !dbg !742
  %4 = zext i8 %3 to i32, !dbg !743
  ret i32 %4, !dbg !744
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftSprPack_GetLoopStartFrame(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !663 {
    #dbg_value(ptr %0, !662, !DIExpression(), !745)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !746
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !746
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !747
  %5 = load i8, ptr %4, align 2, !dbg !747
  %6 = zext i8 %5 to i32, !dbg !748
  %7 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %3, i32 %6, !dbg !748
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !749
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !750
  ret i32 %9, !dbg !751
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftSprPack_GetLoopEndFrame(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !677 {
    #dbg_value(ptr %0, !676, !DIExpression(), !752)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !753
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !753
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !754
  %5 = load i8, ptr %4, align 1, !dbg !754
  %6 = zext i8 %5 to i32, !dbg !755
  %7 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %3, i32 %6, !dbg !755
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !756
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !757
  ret i32 %9, !dbg !758
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EftSprAnim_Step(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !759 {
    #dbg_value(ptr %0, !763, !DIExpression(), !768)
    #dbg_value(i32 0, !764, !DIExpression(), !768)
    #dbg_value(i32 0, !765, !DIExpression(), !768)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !769
    #dbg_value(ptr addrspace(271) %2, !766, !DIExpression(), !768)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !770
    #dbg_value(ptr addrspace(271) poison, !767, !DIExpression(), !768)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4
  %5 = load i8, ptr addrspace(271) %4, align 4, !dbg !771
  %6 = icmp eq i8 %5, 0, !dbg !773
  br i1 %6, label %77, label %7, !dbg !774

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr %3, align 4, !dbg !770
    #dbg_value(ptr addrspace(271) %8, !767, !DIExpression(), !768)
  br label %9, !dbg !775

9:                                                ; preds = %7, %63
  %10 = phi ptr addrspace(271) [ %72, %63 ], [ %8, %7 ]
  %11 = phi i32 [ %71, %63 ], [ 0, %7 ]
  %12 = phi i32 [ %73, %63 ], [ 0, %7 ]
    #dbg_value(ptr addrspace(271) %10, !767, !DIExpression(), !768)
    #dbg_value(i32 %11, !764, !DIExpression(), !768)
    #dbg_value(i32 %12, !765, !DIExpression(), !768)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !776
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !776
  %15 = fadd float %14, %14, !dbg !778
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !779
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !780
  %18 = fadd float %17, %15, !dbg !781
  store float %18, ptr addrspace(271) %16, align 4, !dbg !782
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !783
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !784
  %21 = fadd float %15, %20, !dbg !785
  store float %21, ptr addrspace(271) %19, align 4, !dbg !786
  %22 = tail call i32 @Port_Rand() #20, !dbg !787
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !788
  store i32 %22, ptr addrspace(271) %23, align 4, !dbg !789
  %24 = tail call i32 @Port_Rand() #20, !dbg !790
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !791
  store i32 %24, ptr addrspace(271) %25, align 4, !dbg !792
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !793
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !794
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !795
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !796
  tail call void @Vec3_Add(ptr noundef %27, ptr noundef %27, ptr noundef %29) #20, !dbg !797
  tail call void @EftSprAnim_WrapDegrees(ptr noundef %27) #21, !dbg !798
  %30 = load float, ptr addrspace(271) %16, align 4, !dbg !799
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !801
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !801
  %33 = fcmp ult float %30, %32, !dbg !802
  br i1 %33, label %63, label %34, !dbg !803

34:                                               ; preds = %9
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !804
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !804
  %37 = icmp sgt i32 %36, 0, !dbg !807
  %38 = icmp eq i32 %36, -1
  %39 = or i1 %37, %38, !dbg !808
  br i1 %39, label %40, label %44, !dbg !808

40:                                               ; preds = %34
  %41 = load float, ptr addrspace(271) %10, align 4, !dbg !809
  store float %41, ptr addrspace(271) %16, align 4, !dbg !811
  br i1 %38, label %63, label %42, !dbg !812

42:                                               ; preds = %40
  %43 = add nsw i32 %36, -1, !dbg !814
  store i32 %43, ptr addrspace(271) %35, align 4, !dbg !816
  br label %63, !dbg !817

44:                                               ; preds = %34
  store float %32, ptr addrspace(271) %16, align 4, !dbg !818
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !820
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !820
  %47 = fcmp ogt float %46, 0.000000e+00, !dbg !822
  br i1 %47, label %48, label %56, !dbg !823

48:                                               ; preds = %44
  %49 = fadd float %46, -1.000000e+00, !dbg !824
  store float %49, ptr addrspace(271) %45, align 4, !dbg !826
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !827
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !827
  %52 = fdiv float %49, %51, !dbg !828
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !829
  %54 = fcmp ugt float %49, 0.000000e+00, !dbg !830
  %55 = select i1 %54, float %52, float 0.000000e+00, !dbg !832
  store float %55, ptr addrspace(271) %53, align 4, !dbg !833
  br label %56, !dbg !834

56:                                               ; preds = %48, %44
  %57 = phi float [ %49, %48 ], [ %46, %44 ], !dbg !834
  %58 = fcmp ugt float %57, 0.000000e+00, !dbg !836
  br i1 %58, label %63, label %59, !dbg !837

59:                                               ; preds = %56
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !838
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !840
  %62 = or i32 %61, 1, !dbg !841
  store i32 %62, ptr addrspace(271) %60, align 4, !dbg !842
  br label %63, !dbg !843

63:                                               ; preds = %42, %40, %59, %56, %9
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 80, !dbg !844
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !844
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !846
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !846
  %68 = and i32 %67, 8, !dbg !847
  %69 = icmp eq i32 %68, 0, !dbg !848
  %70 = select i1 %69, i32 1, i32 4, !dbg !849
  %71 = add nuw nsw i32 %70, %11, !dbg !849
    #dbg_value(i32 %71, !764, !DIExpression(), !768)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 96, !dbg !850
    #dbg_value(ptr addrspace(271) %72, !767, !DIExpression(), !768)
  %73 = add nuw nsw i32 %12, 1, !dbg !851
    #dbg_value(i32 %73, !765, !DIExpression(), !768)
  %74 = load i8, ptr addrspace(271) %4, align 4, !dbg !771
  %75 = zext i8 %74 to i32, !dbg !852
  %76 = icmp samesign ult i32 %73, %75, !dbg !853
  br i1 %76, label %9, label %77, !dbg !854, !llvm.loop !855

77:                                               ; preds = %63, %1
  %78 = phi i32 [ 0, %1 ], [ %71, %63 ], !dbg !768
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5, !dbg !857
  %80 = load i8, ptr addrspace(271) %79, align 1, !dbg !857
  %81 = icmp eq i8 %80, 0, !dbg !859
  br i1 %81, label %102, label %82, !dbg !860

82:                                               ; preds = %77
    #dbg_value(ptr %0, !861, !DIExpression(), !867)
  %83 = load ptr addrspace(271), ptr %0, align 4, !dbg !869
    #dbg_value(ptr addrspace(271) %83, !864, !DIExpression(), !867)
    #dbg_value(ptr addrspace(271) poison, !865, !DIExpression(), !867)
    #dbg_value(i32 0, !866, !DIExpression(), !867)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4
  %85 = load i8, ptr addrspace(271) %84, align 4
  %86 = zext i8 %85 to i32
  %87 = icmp eq i8 %85, 0, !dbg !870
  br i1 %87, label %101, label %88, !dbg !872

88:                                               ; preds = %82
  %89 = load ptr addrspace(271), ptr %3, align 4, !dbg !873
    #dbg_value(ptr addrspace(271) %89, !865, !DIExpression(), !867)
  br label %90, !dbg !874

90:                                               ; preds = %97, %88
  %91 = phi i32 [ %99, %97 ], [ 0, %88 ]
  %92 = phi ptr addrspace(271) [ %98, %97 ], [ %89, %88 ]
    #dbg_value(i32 %91, !866, !DIExpression(), !867)
    #dbg_value(ptr addrspace(271) %92, !865, !DIExpression(), !867)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 40, !dbg !875
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !875
  %95 = and i32 %94, 1, !dbg !878
  %96 = icmp eq i32 %95, 0, !dbg !879
  br i1 %96, label %102, label %97, !dbg !880

97:                                               ; preds = %90
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 96, !dbg !881
    #dbg_value(ptr addrspace(271) %98, !865, !DIExpression(), !867)
  %99 = add nuw nsw i32 %91, 1, !dbg !882
    #dbg_value(i32 %99, !866, !DIExpression(), !867)
  %100 = icmp eq i32 %99, %86, !dbg !883
  br i1 %100, label %101, label %90, !dbg !884, !llvm.loop !885

101:                                              ; preds = %97, %82
  tail call void @EftSprAnim_Restart(ptr noundef nonnull %0) #21, !dbg !887
  br label %102, !dbg !889

102:                                              ; preds = %90, %101, %77
  ret i32 %78, !dbg !890
}

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !894 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_WrapDegrees(ptr noundef captures(none) %0) local_unnamed_addr #10 !dbg !897 {
    #dbg_value(ptr %0, !901, !DIExpression(), !902)
  %2 = load float, ptr %0, align 4, !dbg !903
  %3 = fcmp ogt float %2, 3.600000e+02, !dbg !905
  %4 = fadd float %2, -3.600000e+02, !dbg !906
  %5 = select i1 %3, float %4, float %2, !dbg !906
  %6 = fcmp olt float %5, 0.000000e+00, !dbg !907
  %7 = or i1 %3, %6, !dbg !909
  br i1 %7, label %8, label %11, !dbg !909

8:                                                ; preds = %1
  %9 = fadd float %5, 3.600000e+02, !dbg !911
  %10 = select i1 %6, float %9, float %5, !dbg !911
  store float %10, ptr %0, align 4, !dbg !909
  br label %11, !dbg !909

11:                                               ; preds = %1, %8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !909
  %13 = load float, ptr %12, align 4, !dbg !909
  %14 = fcmp ogt float %13, 3.600000e+02, !dbg !912
  %15 = fadd float %13, -3.600000e+02, !dbg !913
  %16 = select i1 %14, float %15, float %13, !dbg !913
  %17 = fcmp olt float %16, 0.000000e+00, !dbg !914
  %18 = or i1 %14, %17, !dbg !916
  br i1 %18, label %19, label %22, !dbg !916

19:                                               ; preds = %11
  %20 = fadd float %16, 3.600000e+02, !dbg !918
  %21 = select i1 %17, float %20, float %16, !dbg !918
  store float %21, ptr %12, align 4, !dbg !916
  br label %22, !dbg !916

22:                                               ; preds = %11, %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !916
  %24 = load float, ptr %23, align 4, !dbg !916
  %25 = fcmp ogt float %24, 3.600000e+02, !dbg !919
  %26 = fadd float %24, -3.600000e+02, !dbg !920
  %27 = select i1 %25, float %26, float %24, !dbg !920
  %28 = fcmp olt float %27, 0.000000e+00, !dbg !921
  %29 = or i1 %25, %28, !dbg !923
  br i1 %29, label %30, label %33, !dbg !924

30:                                               ; preds = %22
  %31 = fadd float %27, 3.600000e+02, !dbg !925
  %32 = select i1 %28, float %31, float %27, !dbg !925
  store float %32, ptr %23, align 4, !dbg !923
  br label %33, !dbg !923

33:                                               ; preds = %22, %30
  ret void, !dbg !923
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @EftSprAnim_IsPlaying(ptr noundef readonly captures(none) %0) local_unnamed_addr #11 !dbg !862 {
    #dbg_value(ptr %0, !861, !DIExpression(), !926)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !927
    #dbg_value(ptr addrspace(271) %2, !864, !DIExpression(), !926)
    #dbg_value(ptr addrspace(271) poison, !865, !DIExpression(), !926)
    #dbg_value(i32 0, !866, !DIExpression(), !926)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4
  %4 = load i8, ptr addrspace(271) %3, align 4
  %5 = zext i8 %4 to i32
  %6 = icmp eq i8 %4, 0, !dbg !928
  br i1 %6, label %21, label %7, !dbg !929

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !930
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !930
    #dbg_value(ptr addrspace(271) %9, !865, !DIExpression(), !926)
  br label %10, !dbg !931

10:                                               ; preds = %7, %17
  %11 = phi i32 [ %19, %17 ], [ 0, %7 ]
  %12 = phi ptr addrspace(271) [ %18, %17 ], [ %9, %7 ]
    #dbg_value(i32 %11, !866, !DIExpression(), !926)
    #dbg_value(ptr addrspace(271) %12, !865, !DIExpression(), !926)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !932
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !932
  %15 = and i32 %14, 1, !dbg !933
  %16 = icmp eq i32 %15, 0, !dbg !934
  br i1 %16, label %21, label %17, !dbg !935

17:                                               ; preds = %10
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !936
    #dbg_value(ptr addrspace(271) %18, !865, !DIExpression(), !926)
  %19 = add nuw nsw i32 %11, 1, !dbg !937
    #dbg_value(i32 %19, !866, !DIExpression(), !926)
  %20 = icmp eq i32 %19, %5, !dbg !938
  br i1 %20, label %21, label %10, !dbg !939, !llvm.loop !940

21:                                               ; preds = %10, %17, %1
  %22 = phi i32 [ 0, %1 ], [ 0, %17 ], [ 1, %10 ], !dbg !926
  ret i32 %22, !dbg !942
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSprAnim_Restart(ptr noundef readonly captures(none) %0) local_unnamed_addr #12 !dbg !943 {
    #dbg_value(ptr %0, !945, !DIExpression(), !951)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !952
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !953
    #dbg_value(ptr addrspace(271) poison, !946, !DIExpression(), !951)
    #dbg_value(ptr %3, !524, !DIExpression(), !954)
    #dbg_value(ptr addrspace(271) poison, !947, !DIExpression(), !951)
    #dbg_value(ptr %3, !606, !DIExpression(), !956)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !958
  %5 = load i8, ptr %4, align 4, !dbg !959
  %6 = zext i8 %5 to i32, !dbg !960
    #dbg_value(i32 %6, !948, !DIExpression(), !951)
    #dbg_value(ptr addrspace(271) poison, !949, !DIExpression(), !951)
    #dbg_value(i32 0, !950, !DIExpression(), !951)
  %7 = icmp eq i8 %5, 0, !dbg !961
  br i1 %7, label %70, label %8, !dbg !963

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !964
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !964
    #dbg_value(ptr addrspace(271) %10, !949, !DIExpression(), !951)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !965
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !966
    #dbg_value(ptr addrspace(271) %12, !947, !DIExpression(), !951)
  br label %13, !dbg !967

13:                                               ; preds = %8, %65
  %14 = phi i32 [ %68, %65 ], [ 0, %8 ]
  %15 = phi ptr addrspace(271) [ %66, %65 ], [ %10, %8 ]
  %16 = phi ptr addrspace(271) [ %67, %65 ], [ %12, %8 ]
    #dbg_value(i32 %14, !950, !DIExpression(), !951)
    #dbg_value(ptr addrspace(271) %15, !949, !DIExpression(), !951)
    #dbg_value(ptr addrspace(271) %16, !947, !DIExpression(), !951)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 80, !dbg !968
  store ptr addrspace(271) %16, ptr addrspace(271) %17, align 4, !dbg !970
  store float 0.000000e+00, ptr addrspace(271) %15, align 4, !dbg !971
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !972
  %19 = load i16, ptr addrspace(271) %18, align 4, !dbg !972
  %20 = sext i16 %19 to i32, !dbg !973
  %21 = add nsw i32 %20, -1, !dbg !974
  %22 = sitofp i32 %21 to float, !dbg !975
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !976
  store float %22, ptr addrspace(271) %23, align 4, !dbg !977
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !978
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !979
  %26 = sitofp i32 %25 to float, !dbg !980
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !981
  store float %26, ptr addrspace(271) %27, align 4, !dbg !982
  %28 = load i32, ptr addrspace(271) %24, align 4, !dbg !983
  %29 = sitofp i32 %28 to float, !dbg !984
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !985
  store float %29, ptr addrspace(271) %30, align 4, !dbg !986
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !987
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !988
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 44, !dbg !989
  store float 1.000000e+00, ptr addrspace(271) %32, align 4, !dbg !990
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 3, !dbg !991
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !992
  %35 = uitofp i8 %34 to float, !dbg !993
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !994
  store float %35, ptr addrspace(271) %36, align 4, !dbg !995
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !996
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !997
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 28, !dbg !998
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !999
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !1000
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1000
  %41 = and i32 %40, 1, !dbg !1002
  %42 = icmp eq i32 %41, 0, !dbg !1003
  br i1 %42, label %65, label %43, !dbg !1004

43:                                               ; preds = %13
  %44 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1005
    #dbg_value(ptr %44, !662, !DIExpression(), !1007)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 20, !dbg !1009
  %46 = load ptr addrspace(271), ptr %45, align 4, !dbg !1009
  %47 = getelementptr inbounds nuw i8, ptr %44, i64 6, !dbg !1010
  %48 = load i8, ptr %47, align 2, !dbg !1010
  %49 = zext i8 %48 to i32, !dbg !1011
  %50 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %46, i32 %49, !dbg !1011
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 52, !dbg !1012
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1013
  %53 = sitofp i32 %52 to float, !dbg !1014
  store float %53, ptr addrspace(271) %15, align 4, !dbg !1015
    #dbg_value(ptr %44, !676, !DIExpression(), !1016)
  %54 = load ptr addrspace(271), ptr %45, align 4, !dbg !1018
  %55 = getelementptr inbounds nuw i8, ptr %44, i64 5, !dbg !1019
  %56 = load i8, ptr %55, align 1, !dbg !1019
  %57 = zext i8 %56 to i32, !dbg !1020
  %58 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %54, i32 %57, !dbg !1020
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 52, !dbg !1021
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1022
  %61 = sitofp i32 %60 to float, !dbg !1023
  store float %61, ptr addrspace(271) %23, align 4, !dbg !1024
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 7, !dbg !1025
  %63 = load i8, ptr addrspace(271) %62, align 1, !dbg !1026
  %64 = sext i8 %63 to i32, !dbg !1027
  store i32 %64, ptr addrspace(271) %38, align 4, !dbg !1028
  br label %65, !dbg !1029

65:                                               ; preds = %43, %13
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 96, !dbg !1030
    #dbg_value(ptr addrspace(271) %66, !949, !DIExpression(), !951)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !1031
    #dbg_value(ptr addrspace(271) %67, !947, !DIExpression(), !951)
  %68 = add nuw nsw i32 %14, 1, !dbg !1032
    #dbg_value(i32 %68, !950, !DIExpression(), !951)
  %69 = icmp eq i32 %68, %6, !dbg !1033
  br i1 %69, label %70, label %13, !dbg !1034, !llvm.loop !1035

70:                                               ; preds = %65, %1
  ret void, !dbg !1037
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_Draw(ptr noundef %0) local_unnamed_addr #1 !dbg !1038 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1057
    #dbg_assign(i1 poison, !1041, !DIExpression(), !1057, ptr %2, !DIExpression(), !1058)
  %3 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1059
    #dbg_assign(i1 poison, !1042, !DIExpression(), !1059, ptr %3, !DIExpression(), !1058)
  %4 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1060
    #dbg_assign(i1 poison, !1049, !DIExpression(), !1060, ptr %4, !DIExpression(), !1058)
    #dbg_value(ptr %0, !1040, !DIExpression(), !1058)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22, !dbg !1061
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !1062
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22, !dbg !1063
    #dbg_value(i32 0, !1056, !DIExpression(), !1058)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %3) #20, !dbg !1064
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #20, !dbg !1065
  %5 = call i32 @EftSprAnim_BuildMatrices(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #21, !dbg !1066
    #dbg_value(i32 1, !1050, !DIExpression(), !1058)
  call void @Vu0Cur_Push() #20, !dbg !1067
  %6 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1068
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 320, !dbg !1069
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1070
  call void @Vu0Cur_LoadMtx(ptr noundef %8) #20, !dbg !1071
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !1072
    #dbg_value(ptr addrspace(271) %9, !1051, !DIExpression(), !1058)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1073
    #dbg_value(ptr addrspace(271) poison, !1052, !DIExpression(), !1058)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4
  %12 = load i8, ptr addrspace(271) %11, align 4, !dbg !1074
  %13 = icmp eq i8 %12, 0, !dbg !1076
  br i1 %13, label %82, label %14, !dbg !1077

14:                                               ; preds = %1
  %15 = load ptr addrspace(271), ptr %10, align 4, !dbg !1073
    #dbg_value(ptr addrspace(271) %15, !1052, !DIExpression(), !1058)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %21, !dbg !1077

21:                                               ; preds = %14, %38
  %22 = phi i32 [ 0, %14 ], [ %78, %38 ]
  %23 = phi ptr addrspace(271) [ %15, %14 ], [ %77, %38 ]
    #dbg_value(i32 %22, !1056, !DIExpression(), !1058)
    #dbg_value(ptr addrspace(271) %23, !1052, !DIExpression(), !1058)
    #dbg_value(ptr addrspace(271) poison, !1053, !DIExpression(), !1058)
    #dbg_value(i32 0, !1055, !DIExpression(), !1058)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !1078
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1078
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1081
    #dbg_value(ptr %26, !1082, !DIExpression(), !1090)
    #dbg_value(i32 4, !1089, !DIExpression(), !1090)
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 16, !dbg !1092
  %28 = load i32, ptr %27, align 4, !dbg !1092
  %29 = and i32 %28, 4, !dbg !1093
    #dbg_value(ptr %26, !1082, !DIExpression(), !1094)
    #dbg_value(i32 2, !1089, !DIExpression(), !1094)
  %30 = and i32 %28, 2, !dbg !1097
  %31 = icmp eq i32 %30, 0, !dbg !1097
  br i1 %31, label %38, label %32, !dbg !1098

32:                                               ; preds = %21
  %33 = load ptr addrspace(271), ptr %10, align 4, !dbg !1099
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1540, !dbg !1101
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1101
  %36 = icmp ne i32 %35, 0, !dbg !1102
  %37 = zext i1 %36 to i32, !dbg !1103
    #dbg_value(i32 %37, !1055, !DIExpression(), !1058)
  br label %38, !dbg !1104

38:                                               ; preds = %32, %21
  %39 = phi i32 [ %37, %32 ], [ 0, %21 ], !dbg !1105
    #dbg_value(i32 %39, !1055, !DIExpression(), !1058)
  %40 = load i32, ptr %16, align 4, !dbg !1106
  %41 = and i32 %40, 1, !dbg !1108
  %42 = or disjoint i32 %41, %29, !dbg !1109
  %43 = icmp eq i32 %42, 0, !dbg !1109
    #dbg_value(ptr addrspace(271) poison, !1053, !DIExpression(), !1058)
  %44 = and i32 %40, 2, !dbg !1110
  %45 = icmp eq i32 %44, 0, !dbg !1112
  %46 = and i32 %40, 4, !dbg !1113
  %47 = icmp eq i32 %46, 0, !dbg !1115
  %48 = select i1 %47, i32 %39, i32 1, !dbg !1116
    #dbg_value(i32 %48, !1055, !DIExpression(), !1058)
  %49 = and i32 %40, 8, !dbg !1117
  %50 = icmp eq i32 %49, 0, !dbg !1119
  %51 = select i1 %50, i32 %48, i32 0, !dbg !1120
    #dbg_value(i32 %51, !1055, !DIExpression(), !1058)
  %52 = and i32 %40, 16, !dbg !1121
  %53 = icmp eq i32 %52, 0, !dbg !1123
  %54 = select i1 %53, i32 %51, i32 2, !dbg !1124
    #dbg_value(i32 %54, !1055, !DIExpression(), !1058)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %17) #20, !dbg !1125
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 44, !dbg !1126
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !1126
  %57 = load float, ptr %18, align 4, !dbg !1127
  %58 = fmul float %56, %57, !dbg !1128
  store float %58, ptr %18, align 4, !dbg !1129, !DIAssignID !1130
    #dbg_assign(float %58, !1041, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1130, ptr %18, !DIExpression(), !1058)
  %59 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1131
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1134
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !1135
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !1135
  %63 = fptosi float %62 to i32, !dbg !1136
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !1137
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !1137
  %66 = fptosi float %65 to i32, !dbg !1138
  %67 = load ptr addrspace(271), ptr %19, align 4, !dbg !1139
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1140
  %69 = select i1 %43, ptr %3, ptr %4, !dbg !1109
  %70 = select i1 %45, ptr %69, ptr %3, !dbg !1141
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !1142
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !1143
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 32, !dbg !1144
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1144
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 36, !dbg !1145
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1145
    #dbg_value(ptr %60, !1146, !DIExpression(), !1163)
    #dbg_value(i32 %63, !1152, !DIExpression(), !1163)
    #dbg_value(i32 %66, !1153, !DIExpression(), !1163)
    #dbg_value(ptr %68, !1154, !DIExpression(), !1163)
    #dbg_value(ptr %70, !1155, !DIExpression(), !1163)
    #dbg_value(ptr %3, !1156, !DIExpression(), !1163)
    #dbg_value(ptr %20, !1157, !DIExpression(), !1163)
    #dbg_value(ptr %72, !1158, !DIExpression(), !1163)
    #dbg_value(ptr %2, !1159, !DIExpression(), !1163)
    #dbg_value(i32 %54, !1160, !DIExpression(), !1163)
    #dbg_value(i32 %74, !1161, !DIExpression(), !1163)
    #dbg_value(i32 %76, !1162, !DIExpression(), !1163)
  call void @EftSprAnim_DrawLayerAt(ptr noundef nonnull %70, ptr noundef nonnull %3, ptr noundef nonnull %20, ptr noundef readonly %60, i32 noundef %63, i32 noundef %66, ptr noundef readonly %68, ptr noundef readonly %72, ptr noundef nonnull %2, i32 noundef %54, i32 noundef %74, i32 noundef %76) #21, !dbg !1165
    #dbg_value(ptr addrspace(271) %23, !1052, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1058)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 96, !dbg !1166
    #dbg_value(ptr addrspace(271) %77, !1052, !DIExpression(), !1058)
  %78 = add nuw nsw i32 %22, 1, !dbg !1167
    #dbg_value(i32 %78, !1056, !DIExpression(), !1058)
  %79 = load i8, ptr addrspace(271) %11, align 4, !dbg !1074
  %80 = zext i8 %79 to i32, !dbg !1168
  %81 = icmp samesign ult i32 %78, %80, !dbg !1169
  br i1 %81, label %21, label %82, !dbg !1170, !llvm.loop !1171

82:                                               ; preds = %38, %1
  call void @Vu0Cur_Pop() #20, !dbg !1174
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22, !dbg !1175
  ret void, !dbg !1176
}

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @EftSprAnim_BuildMatrices(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1180 {
  %4 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1190
    #dbg_assign(i1 poison, !1187, !DIExpression(), !1190, ptr %4, !DIExpression(), !1191)
  %5 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1192
    #dbg_assign(i1 poison, !1188, !DIExpression(), !1192, ptr %5, !DIExpression(), !1191)
  %6 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1193
    #dbg_assign(i1 poison, !1189, !DIExpression(), !1193, ptr %6, !DIExpression(), !1191)
    #dbg_value(ptr %0, !1184, !DIExpression(), !1191)
    #dbg_value(ptr %1, !1185, !DIExpression(), !1191)
    #dbg_value(ptr %2, !1186, !DIExpression(), !1191)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22, !dbg !1194
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #22, !dbg !1195
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !1196
  tail call void @Mtx_StoreIdentity(ptr noundef %1) #20, !dbg !1197
  call void @Mtx_StoreIdentity(ptr noundef nonnull %5) #20, !dbg !1198
  call void @Mtx_StoreIdentity(ptr noundef nonnull %4) #20, !dbg !1199
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #20, !dbg !1200
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1201
  %8 = call i32 @EftSprAnim_BuildDirMtx(ptr noundef nonnull %4, ptr noundef nonnull %7) #21, !dbg !1202
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1203
  call void @Mtx_ScaleDiag(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %9) #20, !dbg !1204
  call void @Mtx_Mul(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %5) #20, !dbg !1205
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %1, ptr noundef nonnull align 16 dereferenceable(64) %6, i64 64, i1 false), !dbg !1206
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1207
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1207
  store float 0.000000e+00, ptr %11, align 8, !dbg !1208
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1209
  store float 0.000000e+00, ptr %12, align 4, !dbg !1210
  store float 0.000000e+00, ptr %10, align 16, !dbg !1211
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1212
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !1213
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1214
  call void @Mtx_InverseRT(ptr noundef %2, ptr noundef %15) #20, !dbg !1215
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1216
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !1216
  store float 0.000000e+00, ptr %17, align 8, !dbg !1217
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1218
  store float 0.000000e+00, ptr %18, align 4, !dbg !1219
  store float 0.000000e+00, ptr %16, align 16, !dbg !1220
  call void @Mtx_Mul(ptr noundef %2, ptr noundef %2, ptr noundef nonnull %5) #20, !dbg !1221
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !1222
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #22, !dbg !1222
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1222
  ret i32 1, !dbg !1223
}

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1225 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1226 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_DrawLayer(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef readonly captures(none) %7, ptr noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #1 !dbg !1147 {
    #dbg_value(ptr %0, !1146, !DIExpression(), !1229)
    #dbg_value(i32 %1, !1152, !DIExpression(), !1229)
    #dbg_value(i32 %2, !1153, !DIExpression(), !1229)
    #dbg_value(ptr %3, !1154, !DIExpression(), !1229)
    #dbg_value(ptr %4, !1155, !DIExpression(), !1229)
    #dbg_value(ptr %5, !1156, !DIExpression(), !1229)
    #dbg_value(ptr %6, !1157, !DIExpression(), !1229)
    #dbg_value(ptr %7, !1158, !DIExpression(), !1229)
    #dbg_value(ptr %8, !1159, !DIExpression(), !1229)
    #dbg_value(i32 %9, !1160, !DIExpression(), !1229)
    #dbg_value(i32 %10, !1161, !DIExpression(), !1229)
    #dbg_value(i32 %11, !1162, !DIExpression(), !1229)
  tail call void @EftSprAnim_DrawLayerAt(ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %7, ptr noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) #21, !dbg !1230
  ret void, !dbg !1231
}

; Function Attrs: noimplicitfloat
declare !dbg !1232 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_SetPos(ptr noundef writeonly captures(none) initializes((16, 32)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #10 !dbg !1233 {
    #dbg_value(ptr %0, !1237, !DIExpression(), !1239)
    #dbg_value(ptr %1, !1238, !DIExpression(), !1239)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1240
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 12, i1 false), !dbg !1241
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1242
  store float 1.000000e+00, ptr %4, align 4, !dbg !1243
  ret void, !dbg !1244
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #13

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_SetDir(ptr noundef writeonly captures(none) initializes((32, 48)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #10 !dbg !1245 {
    #dbg_value(ptr %0, !1247, !DIExpression(), !1249)
    #dbg_value(ptr %1, !1248, !DIExpression(), !1249)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1250
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 12, i1 false), !dbg !1251
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1252
  store float 1.000000e+00, ptr %4, align 4, !dbg !1253
  ret void, !dbg !1254
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_SetScale(ptr noundef writeonly captures(none) initializes((48, 64)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #10 !dbg !1255 {
    #dbg_value(ptr %0, !1257, !DIExpression(), !1259)
    #dbg_value(ptr %1, !1258, !DIExpression(), !1259)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1260
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 12, i1 false), !dbg !1261
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1262
  store float 1.000000e+00, ptr %4, align 4, !dbg !1263
  ret void, !dbg !1264
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_SetColor(ptr noundef writeonly captures(none) initializes((64, 80)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #10 !dbg !1265 {
    #dbg_value(ptr %0, !1267, !DIExpression(), !1269)
    #dbg_value(ptr %1, !1268, !DIExpression(), !1269)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1270
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !1271
  ret void, !dbg !1272
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSprAnim_SetSlotFlag(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !1273 {
    #dbg_value(ptr %0, !1277, !DIExpression(), !1279)
    #dbg_value(i32 %1, !1278, !DIExpression(), !1279)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1280
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1280
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1540, !dbg !1281
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !1282
  ret void, !dbg !1283
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @EftSprAnim_SetDrawFlags(ptr noundef writeonly captures(none) initializes((12, 16)) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !1284 {
    #dbg_value(ptr %0, !1286, !DIExpression(), !1288)
    #dbg_value(i32 %1, !1287, !DIExpression(), !1288)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1289
  store i32 %1, ptr %3, align 4, !dbg !1290
  ret void, !dbg !1291
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_KeepTextures(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !1292 {
    #dbg_value(ptr %0, !1294, !DIExpression(), !1300)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !1301
    #dbg_value(ptr addrspace(271) %2, !1295, !DIExpression(), !1300)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1302
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1303
    #dbg_value(ptr addrspace(271) %4, !1296, !DIExpression(), !1300)
    #dbg_value(ptr addrspace(271) poison, !1297, !DIExpression(), !1300)
    #dbg_value(i32 0, !1299, !DIExpression(), !1300)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4
  %6 = load i8, ptr addrspace(271) %5, align 4, !dbg !1304
  %7 = icmp eq i8 %6, 0, !dbg !1306
  br i1 %7, label %45, label %8, !dbg !1307

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1308
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !1308
    #dbg_value(ptr addrspace(271) %10, !1297, !DIExpression(), !1300)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 516
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1309
  br label %13, !dbg !1307

13:                                               ; preds = %8, %39
  %14 = phi i8 [ %6, %8 ], [ %40, %39 ]
  %15 = phi i32 [ %12, %8 ], [ %41, %39 ], !dbg !1309
  %16 = phi i32 [ 0, %8 ], [ %42, %39 ]
  %17 = phi ptr addrspace(271) [ %10, %8 ], [ %20, %39 ]
    #dbg_value(i32 %16, !1299, !DIExpression(), !1300)
    #dbg_value(ptr addrspace(271) %17, !1297, !DIExpression(), !1300)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !1312
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1313
    #dbg_value(ptr addrspace(271) %19, !1298, !DIExpression(), !1300)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 96, !dbg !1314
    #dbg_value(ptr addrspace(271) %20, !1297, !DIExpression(), !1300)
  %21 = load i8, ptr addrspace(271) %19, align 4, !dbg !1315
  %22 = zext nneg i8 %21 to i32, !dbg !1316
  %23 = shl nuw i32 1, %22, !dbg !1317
  %24 = and i32 %23, %15, !dbg !1318
  %25 = icmp eq i32 %24, 0, !dbg !1319
  br i1 %25, label %26, label %39, !dbg !1320

26:                                               ; preds = %13
  %27 = getelementptr inbounds nuw %struct.EftAeTex, ptr addrspace(271) %4, i32 %22, !dbg !1321
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1323
  %29 = tail call i64 @EftVram_AddTex(ptr noundef %28, i32 noundef 1, i32 noundef 0) #21, !dbg !1324
  %30 = load i8, ptr addrspace(271) %19, align 4, !dbg !1325
  %31 = zext i8 %30 to i32, !dbg !1326
  %32 = getelementptr inbounds nuw %struct.EftAeTex, ptr addrspace(271) %4, i32 %31, !dbg !1326
  store i64 %29, ptr addrspace(271) %32, align 8, !dbg !1327
  %33 = load i8, ptr addrspace(271) %19, align 4, !dbg !1328
  %34 = zext nneg i8 %33 to i32, !dbg !1329
  %35 = shl nuw i32 1, %34, !dbg !1330
  %36 = load i32, ptr addrspace(271) %11, align 4, !dbg !1331
  %37 = or i32 %35, %36, !dbg !1332
  store i32 %37, ptr addrspace(271) %11, align 4, !dbg !1333
  %38 = load i8, ptr addrspace(271) %5, align 4, !dbg !1304
  br label %39, !dbg !1334

39:                                               ; preds = %13, %26
  %40 = phi i8 [ %14, %13 ], [ %38, %26 ], !dbg !1304
  %41 = phi i32 [ %15, %13 ], [ %37, %26 ]
  %42 = add nuw nsw i32 %16, 1, !dbg !1335
    #dbg_value(i32 %42, !1299, !DIExpression(), !1300)
    #dbg_value(ptr addrspace(271) %20, !1297, !DIExpression(), !1300)
  %43 = zext i8 %40 to i32, !dbg !1336
  %44 = icmp samesign ult i32 %42, %43, !dbg !1337
  br i1 %44, label %13, label %45, !dbg !1338, !llvm.loop !1339

45:                                               ; preds = %39, %1
  ret void, !dbg !1342
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @EftVram_AddTex(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1343 {
  %4 = alloca i32, align 4, !DIAssignID !1364
    #dbg_assign(i1 poison, !1362, !DIExpression(), !1364, ptr %4, !DIExpression(), !1365)
    #dbg_value(ptr %0, !1348, !DIExpression(), !1366)
    #dbg_value(i32 %1, !1349, !DIExpression(), !1366)
    #dbg_value(i32 %2, !1350, !DIExpression(), !1366)
  %5 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1367
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8192, !dbg !1368
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1368
  %8 = getelementptr inbounds nuw %struct.EftAeVramEntry, ptr addrspace(271) %5, i32 %7, !dbg !1369
    #dbg_value(ptr addrspace(271) %8, !1351, !DIExpression(), !1366)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22, !dbg !1370
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1371
  %10 = load ptr addrspace(271), ptr %9, align 8, !dbg !1371
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1373
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1373
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1374
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1374
  %15 = call fastcc i32 @Port_VramRoom(i32 noundef %12, i32 noundef %14, ptr noundef %4) #21, !dbg !1375
  %16 = icmp eq i32 %15, 0, !dbg !1376
  br i1 %16, label %17, label %19, !dbg !1377

17:                                               ; preds = %3
  %18 = load i64, ptr %0, align 8, !dbg !1378
  br label %57, !dbg !1380

19:                                               ; preds = %3
  %20 = load i32, ptr %4, align 4, !dbg !1381
  %21 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1383
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8200, !dbg !1384
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1384
  %24 = icmp eq i32 %20, %23, !dbg !1385
  br i1 %24, label %59, label %25, !dbg !1386

25:                                               ; preds = %19
  %26 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1387
  store ptr addrspace(271) %26, ptr addrspace(271) %8, align 4, !dbg !1389
  %27 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1390
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8196, !dbg !1391
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1392
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1393
  store i32 %29, ptr addrspace(271) %30, align 4, !dbg !1394
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !1395
  store i32 %20, ptr addrspace(271) %31, align 4, !dbg !1396
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1397
  store i32 3, ptr addrspace(271) %32, align 4, !dbg !1398
  %33 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1399
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8192, !dbg !1400
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1401
  %36 = add i32 %35, 1, !dbg !1402
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !1403
  %37 = load i64, ptr %0, align 8, !dbg !1404
  %38 = and i64 %37, -2251782633832448, !dbg !1405
  store i64 %38, ptr %0, align 8, !dbg !1406
  %39 = zext i32 %1 to i64, !dbg !1407
  %40 = shl i64 %39, 34, !dbg !1408
  %41 = zext i32 %2 to i64, !dbg !1409
  %42 = shl i64 %41, 35, !dbg !1410
  %43 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1411
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8196, !dbg !1412
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1412
  %46 = zext i32 %45 to i64, !dbg !1413
  %47 = or disjoint i64 %42, %46, !dbg !1414
  %48 = zext i32 %20 to i64, !dbg !1415
  %49 = shl i64 %48, 37, !dbg !1416
  %50 = or i64 %49, %40, !dbg !1417
  %51 = or i64 %50, %47, !dbg !1418
  %52 = or i64 %51, %38, !dbg !1418
    #dbg_value(i64 %52, !1361, !DIExpression(), !1366)
  %53 = load ptr addrspace(271), ptr %9, align 8, !dbg !1419
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !1420
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !1420
  %56 = add nsw i32 %55, %45, !dbg !1421
  store i32 %56, ptr addrspace(271) %44, align 4, !dbg !1422
  br label %57, !dbg !1423

57:                                               ; preds = %25, %17
  %58 = phi i64 [ %18, %17 ], [ %52, %25 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1424
  br label %103

59:                                               ; preds = %19
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1424
  %60 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1425
  store ptr addrspace(271) %60, ptr addrspace(271) %8, align 4, !dbg !1426
  %61 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1427
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8196, !dbg !1428
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1429
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1430
  store i32 %63, ptr addrspace(271) %64, align 4, !dbg !1431
  %65 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1432
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 8200, !dbg !1433
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1434
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !1435
  store i32 %67, ptr addrspace(271) %68, align 4, !dbg !1436
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1437
  store i32 3, ptr addrspace(271) %69, align 4, !dbg !1438
  %70 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1439
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8192, !dbg !1440
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1441
  %73 = add i32 %72, 1, !dbg !1442
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !1443
  %74 = load i64, ptr %0, align 8, !dbg !1444
  %75 = and i64 %74, -2251782633832448, !dbg !1445
  store i64 %75, ptr %0, align 8, !dbg !1446
  %76 = zext i32 %1 to i64, !dbg !1447
  %77 = shl i64 %76, 34, !dbg !1448
  %78 = zext i32 %2 to i64, !dbg !1449
  %79 = shl i64 %78, 35, !dbg !1450
  %80 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1451
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8196, !dbg !1452
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1452
  %83 = zext i32 %82 to i64, !dbg !1453
  %84 = or disjoint i64 %79, %83, !dbg !1454
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8200, !dbg !1455
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1455
  %87 = zext i32 %86 to i64, !dbg !1456
  %88 = shl i64 %87, 37, !dbg !1457
  %89 = or i64 %77, %84, !dbg !1458
  %90 = or i64 %89, %88, !dbg !1458
  %91 = or i64 %90, %75, !dbg !1458
    #dbg_value(i64 %91, !1361, !DIExpression(), !1366)
  %92 = load ptr addrspace(271), ptr %9, align 8, !dbg !1459
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !1460
  %94 = load i32, ptr addrspace(271) %93, align 8, !dbg !1460
  %95 = add nsw i32 %94, %82, !dbg !1461
  store i32 %95, ptr addrspace(271) %81, align 4, !dbg !1462
  %96 = load ptr addrspace(271), ptr %9, align 8, !dbg !1463
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 20, !dbg !1464
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1464
  %99 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !1465
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 8200, !dbg !1466
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1467
  %102 = add nsw i32 %101, %98, !dbg !1468
  store i32 %102, ptr addrspace(271) %100, align 4, !dbg !1469
  br label %103, !dbg !1470

103:                                              ; preds = %57, %59
  %104 = phi i64 [ %91, %59 ], [ %58, %57 ], !dbg !1366
  ret i64 %104, !dbg !1471
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSprAnim_BuildDirMtx(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !1472 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1481
    #dbg_assign(i1 poison, !1478, !DIExpression(), !1481, ptr %3, !DIExpression(), !1482)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1483
    #dbg_assign(i1 poison, !1479, !DIExpression(), !1483, ptr %4, !DIExpression(), !1482)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1484
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1484, ptr %5, !DIExpression(), !1482)
    #dbg_value(ptr %0, !1476, !DIExpression(), !1482)
    #dbg_value(ptr %1, !1477, !DIExpression(), !1482)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !1485
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #22, !dbg !1486
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #22, !dbg !1487
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #20, !dbg !1488
  %6 = load float, ptr %1, align 4, !dbg !1489
  %7 = fcmp oeq float %6, 0.000000e+00, !dbg !1491
  br i1 %7, label %8, label %18, !dbg !1492

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1493
  %10 = load float, ptr %9, align 4, !dbg !1493
  %11 = fcmp oeq float %10, -1.000000e+00, !dbg !1494
  br i1 %11, label %12, label %18, !dbg !1495

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1496
  %14 = load float, ptr %13, align 4, !dbg !1496
  %15 = fcmp oeq float %14, 0.000000e+00, !dbg !1497
  br i1 %15, label %16, label %18, !dbg !1498

16:                                               ; preds = %12
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef -1.000000e+00, float noundef 0.000000e+00) #20, !dbg !1499
  %17 = load float, ptr %1, align 4, !dbg !1501
  br label %18, !dbg !1503

18:                                               ; preds = %16, %12, %8, %2
  %19 = phi float [ %6, %2 ], [ %6, %8 ], [ %6, %12 ], [ %17, %16 ], !dbg !1501
  %20 = fcmp oeq float %19, 0.000000e+00, !dbg !1504
  br i1 %20, label %21, label %30, !dbg !1505

21:                                               ; preds = %18
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1506
  %23 = load float, ptr %22, align 4, !dbg !1506
  %24 = fcmp oeq float %23, -1.000000e+00, !dbg !1507
  br i1 %24, label %25, label %30, !dbg !1508

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1509
  %27 = load float, ptr %26, align 4, !dbg !1509
  %28 = fcmp oeq float %27, 0.000000e+00, !dbg !1510
  br i1 %28, label %29, label %30, !dbg !1511

29:                                               ; preds = %25
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #20, !dbg !1512
  br label %30, !dbg !1514

30:                                               ; preds = %29, %25, %21, %18
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %1) #20, !dbg !1515
  %31 = load float, ptr %5, align 4, !dbg !1516
  %32 = fcmp oeq float %31, 0.000000e+00, !dbg !1518
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %34 = load float, ptr %33, align 4
  %35 = fcmp oeq float %34, 0.000000e+00
  %36 = select i1 %32, i1 %35, i1 false, !dbg !1519
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %38 = load float, ptr %37, align 4
  %39 = fcmp oeq float %38, 0.000000e+00
  %40 = select i1 %36, i1 %39, i1 false, !dbg !1519
  br i1 %40, label %63, label %41, !dbg !1519

41:                                               ; preds = %30
  call void @Vec3_Cross(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %5) #20, !dbg !1520
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #20, !dbg !1521
  call void @Vec3_Cross(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #20, !dbg !1522
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #20, !dbg !1523
  call void @Mtx_StoreIdentity(ptr noundef %0) #20, !dbg !1524
  %42 = load float, ptr %4, align 4, !dbg !1525
  store float %42, ptr %0, align 16, !dbg !1526
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1527
  %44 = load float, ptr %43, align 4, !dbg !1528
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1529
  store float %44, ptr %45, align 4, !dbg !1530
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1531
  %47 = load float, ptr %46, align 4, !dbg !1532
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1533
  store float %47, ptr %48, align 8, !dbg !1534
  %49 = load float, ptr %3, align 4, !dbg !1535
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1536
  store float %49, ptr %50, align 16, !dbg !1537
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1538
  %52 = load float, ptr %51, align 4, !dbg !1539
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1540
  store float %52, ptr %53, align 4, !dbg !1541
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1542
  %55 = load float, ptr %54, align 4, !dbg !1543
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1544
  store float %55, ptr %56, align 8, !dbg !1545
  %57 = load float, ptr %5, align 4, !dbg !1546
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1547
  store float %57, ptr %58, align 16, !dbg !1548
  %59 = load float, ptr %33, align 4, !dbg !1549
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1550
  store float %59, ptr %60, align 4, !dbg !1551
  %61 = load float, ptr %37, align 4, !dbg !1552
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1553
  store float %61, ptr %62, align 8, !dbg !1554
  br label %63, !dbg !1555

63:                                               ; preds = %30, %41
  %64 = phi i32 [ 1, %41 ], [ 0, %30 ], !dbg !1482
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #22, !dbg !1556
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #22, !dbg !1556
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !1556
  ret i32 %64, !dbg !1557
}

; Function Attrs: noimplicitfloat
declare !dbg !1558 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1559 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1560 dso_local void @Mtx_ScaleDiag(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1563 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1566 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_EftSprAnimTerrainContact(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #1 !dbg !1569 {
  %6 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1688
    #dbg_assign(i1 poison, !1584, !DIExpression(), !1688, ptr %6, !DIExpression(), !1689)
  %7 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1690
    #dbg_assign(i1 poison, !1585, !DIExpression(), !1690, ptr %7, !DIExpression(), !1689)
  %8 = alloca %struct.EftAeMtx, align 16, !DIAssignID !1691
    #dbg_assign(i1 poison, !1586, !DIExpression(), !1691, ptr %8, !DIExpression(), !1689)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1692
    #dbg_assign(i1 poison, !1587, !DIExpression(), !1692, ptr %9, !DIExpression(), !1689)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1693
    #dbg_assign(i1 poison, !1588, !DIExpression(), !1693, ptr %10, !DIExpression(), !1689)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !1694
    #dbg_assign(i1 poison, !1589, !DIExpression(), !1694, ptr %11, !DIExpression(), !1689)
  %12 = alloca %struct.StgColSeg, align 16, !DIAssignID !1695
    #dbg_assign(i1 poison, !1590, !DIExpression(), !1695, ptr %12, !DIExpression(), !1689)
  %13 = alloca %struct.TdEvent, align 4, !DIAssignID !1696
    #dbg_assign(i1 poison, !1620, !DIExpression(), !1696, ptr %13, !DIExpression(), !1689)
  %14 = alloca float, align 4, !DIAssignID !1697
    #dbg_assign(i1 poison, !1640, !DIExpression(), !1697, ptr %14, !DIExpression(), !1689)
  %15 = alloca %struct.StgColSeg, align 16, !DIAssignID !1698
    #dbg_assign(i1 poison, !1648, !DIExpression(), !1698, ptr %15, !DIExpression(), !1699)
  %16 = alloca %struct.StgColSphere, align 16, !DIAssignID !1700
    #dbg_assign(i1 poison, !1666, !DIExpression(), !1700, ptr %16, !DIExpression(), !1701)
  %17 = alloca %struct.StgColSeg, align 16, !DIAssignID !1702
    #dbg_assign(i1 poison, !1677, !DIExpression(), !1702, ptr %17, !DIExpression(), !1703)
  %18 = alloca %struct.StgColSphere, align 16, !DIAssignID !1704
    #dbg_assign(i1 poison, !1680, !DIExpression(), !1704, ptr %18, !DIExpression(), !1705)
    #dbg_value(ptr %0, !1575, !DIExpression(), !1689)
    #dbg_value(i32 %1, !1576, !DIExpression(), !1689)
    #dbg_value(i32 %2, !1577, !DIExpression(), !1689)
    #dbg_value(ptr %3, !1578, !DIExpression(), !1689)
    #dbg_value(ptr %4, !1579, !DIExpression(), !1689)
  %19 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1706
    #dbg_value(ptr addrspace(271) %19, !1580, !DIExpression(), !1689)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !1707
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #22, !dbg !1707
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #22, !dbg !1707
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #22, !dbg !1708
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #22, !dbg !1708
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #22, !dbg !1708
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #22, !dbg !1709
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #22, !dbg !1710
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) %13, i8 0, i64 52, i1 false), !dbg !1711, !DIAssignID !1712
    #dbg_assign(i8 0, !1620, !DIExpression(), !1712, ptr %13, !DIExpression(), !1689)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #22, !dbg !1713
    #dbg_value(i32 0, !1641, !DIExpression(), !1689)
    #dbg_value(i32 0, !1642, !DIExpression(), !1689)
  %20 = tail call i32 @Port_TerrainEnabled() #20, !dbg !1714
  %21 = icmp eq i32 %20, 0, !dbg !1716
  br i1 %21, label %339, label %22, !dbg !1717

22:                                               ; preds = %5
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !1718
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1718
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !1719
  br i1 %25, label %339, label %26, !dbg !1720

26:                                               ; preds = %22
    #dbg_value(ptr addrspace(271) %24, !1582, !DIExpression(), !1689)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 80, !dbg !1721
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1722
    #dbg_value(ptr addrspace(271) %28, !1583, !DIExpression(), !1689)
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !1723
  br i1 %29, label %339, label %30, !dbg !1725

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 44, !dbg !1726
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1726
  %33 = fcmp ugt float %32, 0.000000e+00, !dbg !1727
  br i1 %33, label %34, label %339, !dbg !1728

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40, !dbg !1729
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1729
  %37 = and i32 %36, 1, !dbg !1730
  %38 = icmp eq i32 %37, 0, !dbg !1731
  br i1 %38, label %39, label %339, !dbg !1732

39:                                               ; preds = %34
  %40 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1733
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1734
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1734
  %43 = fptosi float %42 to i32, !dbg !1735
    #dbg_value(ptr %40, !1736, !DIExpression(), !1744)
    #dbg_value(i32 %43, !1741, !DIExpression(), !1744)
    #dbg_value(i32 -1, !1742, !DIExpression(), !1744)
    #dbg_value(i32 0, !1743, !DIExpression(), !1744)
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 4
  %45 = load i8, ptr %44, align 4
  %46 = icmp ugt i8 %45, 1, !dbg !1746
  br i1 %46, label %47, label %339, !dbg !1748

47:                                               ; preds = %39
  %48 = zext i8 %45 to i32
  %49 = getelementptr inbounds nuw i8, ptr %40, i64 20
  %50 = load ptr addrspace(271), ptr %49, align 4
  %51 = add nsw i32 %48, -2
  br label %52, !dbg !1748

52:                                               ; preds = %62, %47
  %53 = phi i32 [ 0, %47 ], [ %63, %62 ]
    #dbg_value(i32 %53, !1743, !DIExpression(), !1744)
  %54 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %50, i32 %53, !dbg !1749
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 52, !dbg !1752
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1752
  %57 = icmp sgt i32 %56, %43, !dbg !1753
  br i1 %57, label %62, label %58, !dbg !1754

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 116, !dbg !1755
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1755
  %61 = icmp slt i32 %60, %43, !dbg !1756
  br i1 %61, label %62, label %65, !dbg !1757

62:                                               ; preds = %58, %52
  %63 = add nuw nsw i32 %53, 1, !dbg !1758
    #dbg_value(i32 %63, !1743, !DIExpression(), !1744)
  %64 = icmp eq i32 %53, %51, !dbg !1759
  br i1 %64, label %339, label %52, !dbg !1760, !llvm.loop !1761

65:                                               ; preds = %58
    #dbg_value(i32 %53, !1742, !DIExpression(), !1744)
    #dbg_value(i32 %53, !1643, !DIExpression(), !1689)
    #dbg_value(ptr %40, !1764, !DIExpression(), !1777)
    #dbg_value(i32 %43, !1769, !DIExpression(), !1777)
    #dbg_value(i32 %53, !1770, !DIExpression(), !1777)
    #dbg_value(float 0.000000e+00, !1771, !DIExpression(), !1777)
    #dbg_value(i32 %56, !1773, !DIExpression(), !1779)
    #dbg_value(float poison, !1775, !DIExpression(), !1779)
    #dbg_value(float poison, !1776, !DIExpression(), !1779)
    #dbg_value(float 1.000000e+00, !1772, !DIExpression(), !1777)
  %66 = icmp eq i32 %60, %56, !dbg !1780
  br i1 %66, label %73, label %67, !dbg !1782

67:                                               ; preds = %65
  %68 = sub nsw i32 %60, %56, !dbg !1783
  %69 = sitofp i32 %68 to float, !dbg !1784
    #dbg_value(float %69, !1775, !DIExpression(), !1779)
  %70 = sub nsw i32 %43, %56, !dbg !1785
  %71 = sitofp i32 %70 to float, !dbg !1786
    #dbg_value(float %71, !1776, !DIExpression(), !1779)
  %72 = fdiv float %71, %69, !dbg !1787
    #dbg_value(float %72, !1772, !DIExpression(), !1777)
  br label %73, !dbg !1789

73:                                               ; preds = %65, %67
  %74 = phi float [ 1.000000e+00, %65 ], [ %72, %67 ], !dbg !1777
    #dbg_value(float %74, !1638, !DIExpression(), !1689)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !1790
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1790
  %77 = add nuw nsw i32 %53, 1, !dbg !1791
  %78 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %76, i32 %77, !dbg !1792
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1793
  %80 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %76, i32 %53, !dbg !1794
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1795
  call void @Vec3_Lerp(ptr noundef nonnull %9, ptr noundef %79, ptr noundef %81, float noundef %74) #20, !dbg !1796
  %82 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1797
  %83 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %82, i32 %77, !dbg !1798
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 32, !dbg !1799
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !1800
  %86 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %82, i32 %53, !dbg !1801
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 32, !dbg !1802
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1803
  call void @Vec3_Lerp(ptr noundef nonnull %11, ptr noundef %85, ptr noundef %88, float noundef %74) #20, !dbg !1804
  %89 = load float, ptr %11, align 4, !dbg !1805
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !1806
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !1807
  %92 = fmul float %89, %91, !dbg !1808
  %93 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1809
  %94 = load float, ptr %93, align 4, !dbg !1809
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !1810
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !1810
  %97 = fmul float %94, %96, !dbg !1811
    #dbg_value(float %92, !1812, !DIExpression(), !1818)
    #dbg_value(float %97, !1817, !DIExpression(), !1818)
  %98 = fcmp olt float %92, %97, !dbg !1820
  %99 = select i1 %98, float %92, float %97, !dbg !1821
  %100 = fmul float %99, 5.000000e+00, !dbg !1822
    #dbg_value(float %100, !1639, !DIExpression(), !1689)
  %101 = call i32 @__fpclassifyf(float noundef %100) #20, !dbg !1823
  %102 = and i32 %101, 256, !dbg !1825
  %103 = icmp ne i32 %102, 0, !dbg !1826
  %104 = fcmp olt float %100, 1.000000e+00
  %105 = or i1 %103, %104, !dbg !1827
  br i1 %105, label %339, label %106, !dbg !1827

106:                                              ; preds = %73
  call void @Mtx_StoreIdentity(ptr noundef nonnull %6) #20, !dbg !1828
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !1829
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !1830
  %109 = call i32 @EftSprAnim_BuildDirMtx(ptr noundef nonnull %6, ptr noundef %108) #21, !dbg !1831
  call void @Mtx_StoreIdentity(ptr noundef nonnull %7) #20, !dbg !1832
  %110 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !1833
  call void @Mtx_ScaleDiag(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef %110) #20, !dbg !1834
  call void @Mtx_Mul(ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %7) #20, !dbg !1835
  call void @Mtx_MulVec4(ptr noundef nonnull %10, ptr noundef nonnull %8, ptr noundef nonnull %9) #20, !dbg !1836
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1837
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !1838
  call void @Vec3_Add(ptr noundef nonnull %10, ptr noundef nonnull %10, ptr noundef %112) #20, !dbg !1839
  %113 = load float, ptr %10, align 4, !dbg !1840
  %114 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !1841
  %115 = load float, ptr %114, align 4, !dbg !1842
  %116 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1843
  %117 = load float, ptr %116, align 4, !dbg !1844
  store float %113, ptr %12, align 16, !dbg !1845, !DIAssignID !1846
  %118 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !1845
  store float %115, ptr %118, align 4, !dbg !1845, !DIAssignID !1847
  %119 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !1845
  store float %117, ptr %119, align 8, !dbg !1845, !DIAssignID !1848
  %120 = getelementptr inbounds nuw i8, ptr %12, i64 12, !dbg !1845
  store float 1.000000e+00, ptr %120, align 4, !dbg !1845, !DIAssignID !1849
    #dbg_assign(float %113, !1590, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1846, ptr %12, !DIExpression(), !1689)
    #dbg_assign(float %115, !1590, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1847, ptr %118, !DIExpression(), !1689)
    #dbg_assign(float %117, !1590, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1848, ptr %119, !DIExpression(), !1689)
    #dbg_assign(float 1.000000e+00, !1590, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1849, ptr %120, !DIExpression(), !1689)
  %121 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !1850
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %121, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !1851, !DIAssignID !1852
    #dbg_assign(i1 poison, !1590, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1852, ptr %121, !DIExpression(), !1689)
  %122 = getelementptr inbounds nuw i8, ptr %12, i64 20, !dbg !1853
  %123 = load float, ptr %122, align 4, !dbg !1854
  %124 = fadd float %100, %123, !dbg !1855
  store float %124, ptr %122, align 4, !dbg !1856, !DIAssignID !1857
    #dbg_assign(float %124, !1590, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1857, ptr %122, !DIExpression(), !1689)
  %125 = call i32 @Battle_GetStage() #20, !dbg !1858
    #dbg_value(i32 %125, !1644, !DIExpression(), !1859)
  %126 = call i32 @Port_LocalCinematicsEnabled() #20, !dbg !1860
    #dbg_value(i32 %126, !1647, !DIExpression(), !1859)
  %127 = icmp ne i32 %126, 0, !dbg !1861
  %128 = icmp eq i32 %2, 614
  %129 = and i1 %128, %127, !dbg !1863
  br i1 %129, label %130, label %137, !dbg !1863

130:                                              ; preds = %106
  %131 = load i32, ptr %4, align 4, !dbg !1864
  %132 = icmp eq i32 %131, 0, !dbg !1865
  br i1 %132, label %133, label %142, !dbg !1866

133:                                              ; preds = %130
  %134 = call i32 @EftShot_TestBits(i32 noundef %1, i32 noundef 16) #20, !dbg !1867
  %135 = icmp eq i32 %134, 0, !dbg !1868
  br i1 %135, label %140, label %136, !dbg !1869

136:                                              ; preds = %133
  store i32 1, ptr %4, align 4, !dbg !1870
  br label %145, !dbg !1871

137:                                              ; preds = %106
  br i1 %127, label %138, label %246, !dbg !1872

138:                                              ; preds = %137
  %139 = icmp eq i32 %2, 698, !dbg !1873
  br i1 %139, label %145, label %140, !dbg !1874

140:                                              ; preds = %138, %133
  %141 = load i32, ptr %4, align 4, !dbg !1875
  br label %142, !dbg !1875

142:                                              ; preds = %140, %130
  %143 = phi i32 [ %141, %140 ], [ %131, %130 ], !dbg !1875
  %144 = icmp sgt i32 %143, 0, !dbg !1876
  br i1 %144, label %145, label %246, !dbg !1877

145:                                              ; preds = %136, %142, %138
  %146 = phi i1 [ false, %142 ], [ true, %138 ], [ false, %136 ]
  %147 = and i32 %125, -5, !dbg !1878
  %148 = icmp eq i32 %147, 1, !dbg !1878
  %149 = icmp eq i32 %125, 10
  %150 = and i1 %149, %146
  %151 = or i1 %148, %150, !dbg !1878
  br i1 %151, label %152, label %246, !dbg !1878

152:                                              ; preds = %145
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #22, !dbg !1879
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %15, ptr noundef nonnull align 16 dereferenceable(32) %12, i64 32, i1 false), !dbg !1880, !DIAssignID !1881
    #dbg_assign(i1 poison, !1648, !DIExpression(), !1881, ptr %15, !DIExpression(), !1699)
    #dbg_value(float 0.000000e+00, !1651, !DIExpression(), !1699)
    #dbg_value(i32 0, !1652, !DIExpression(), !1699)
    #dbg_value(float 0.000000e+00, !1653, !DIExpression(), !1699)
    #dbg_value(i1 %146, !1641, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1689)
  %153 = icmp ne i32 %125, 10, !dbg !1882
    #dbg_value(i1 %153, !1642, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1689)
  %154 = call float @BtlStage_GetBottom() #20, !dbg !1883
  %155 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !1884
  store float %154, ptr %155, align 4, !dbg !1885, !DIAssignID !1886
    #dbg_assign(float %154, !1648, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1886, ptr %155, !DIExpression(), !1699)
  %156 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1887
  %157 = load float, ptr %156, align 4, !dbg !1887
  %158 = fcmp ogt float %154, %157, !dbg !1888
  br i1 %158, label %159, label %194, !dbg !1889

159:                                              ; preds = %152
  %160 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %15) #20, !dbg !1890
  %161 = icmp eq i32 %160, 0, !dbg !1891
  br i1 %161, label %194, label %162, !dbg !1892

162:                                              ; preds = %159
  %163 = call ptr @StgCol_GetHit() #20, !dbg !1893
  %164 = addrspacecast ptr %163 to ptr addrspace(271), !dbg !1894
    #dbg_value(ptr addrspace(271) %164, !1654, !DIExpression(), !1895)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 64, !dbg !1896
  %166 = load i32, ptr addrspace(271) %165, align 16, !dbg !1896
  %167 = icmp slt i32 %166, 0, !dbg !1898
  %168 = or i1 %146, %167, !dbg !1899
  br i1 %168, label %169, label %188, !dbg !1899

169:                                              ; preds = %162
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 52, !dbg !1900
  %171 = load float, ptr addrspace(271) %170, align 4, !dbg !1900
  %172 = fcmp olt float %171, 0xBFEA3D70A0000000, !dbg !1901
  br i1 %172, label %173, label %188, !dbg !1902

173:                                              ; preds = %169
  %174 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %14) #20, !dbg !1903
  %175 = icmp eq i32 %174, 0, !dbg !1904
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 20
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !1905
  %178 = load float, ptr %14, align 4
  %179 = fcmp ult float %177, %178
  %180 = select i1 %175, i1 true, i1 %179, !dbg !1906
  br i1 %180, label %181, label %188, !dbg !1906

181:                                              ; preds = %173
    #dbg_value(i32 1, !1652, !DIExpression(), !1699)
  %182 = load float, ptr %114, align 4, !dbg !1907
  %183 = fsub float %177, %182, !dbg !1909
  %184 = fsub float %183, %100, !dbg !1910
    #dbg_value(float %184, !1653, !DIExpression(), !1699)
  %185 = fcmp ogt float %184, 0.000000e+00, !dbg !1911
  br i1 %185, label %186, label %188, !dbg !1913

186:                                              ; preds = %181
  %187 = fadd float %184, 2.500000e-01, !dbg !1914
    #dbg_value(float %187, !1651, !DIExpression(), !1699)
  br label %188, !dbg !1915

188:                                              ; preds = %173, %181, %186, %162, %169
  %189 = phi float [ 0.000000e+00, %173 ], [ %184, %186 ], [ %184, %181 ], [ 0.000000e+00, %169 ], [ 0.000000e+00, %162 ], !dbg !1699
  %190 = phi i32 [ 0, %173 ], [ 1, %186 ], [ 1, %181 ], [ 0, %169 ], [ 0, %162 ], !dbg !1699
  %191 = phi float [ 0.000000e+00, %173 ], [ %187, %186 ], [ 0.000000e+00, %181 ], [ 0.000000e+00, %169 ], [ 0.000000e+00, %162 ], !dbg !1699
    #dbg_value(float %191, !1651, !DIExpression(), !1699)
    #dbg_value(i32 %190, !1652, !DIExpression(), !1699)
    #dbg_value(float %189, !1653, !DIExpression(), !1699)
  %192 = fmul float %189, 1.000000e+02, !dbg !1916
  %193 = fptosi float %192 to i32, !dbg !1917
  br label %194, !dbg !1918

194:                                              ; preds = %188, %159, %152
  %195 = phi i32 [ %193, %188 ], [ 0, %159 ], [ 0, %152 ], !dbg !1919
  %196 = phi i32 [ %190, %188 ], [ 0, %159 ], [ 0, %152 ], !dbg !1920
  %197 = phi float [ %191, %188 ], [ 0.000000e+00, %159 ], [ 0.000000e+00, %152 ], !dbg !1921
    #dbg_value(float %197, !1651, !DIExpression(), !1699)
    #dbg_value(i32 %196, !1652, !DIExpression(), !1699)
    #dbg_value(float poison, !1653, !DIExpression(), !1699)
    #dbg_value(float 1.000000e+00, !1662, !DIExpression(), !1922)
    #dbg_value(float 0.000000e+00, !1664, !DIExpression(), !1922)
  br i1 %146, label %198, label %200, !dbg !1923

198:                                              ; preds = %194
  %199 = load float, ptr addrspace(271) %41, align 4, !dbg !1924
  br label %204, !dbg !1925

200:                                              ; preds = %194
  %201 = load i32, ptr %4, align 4, !dbg !1926
  %202 = add nsw i32 %201, 1, !dbg !1927
  store i32 %202, ptr %4, align 4, !dbg !1928
  %203 = sitofp i32 %201 to float, !dbg !1929
  br label %204, !dbg !1925

204:                                              ; preds = %200, %198
  %205 = phi float [ %199, %198 ], [ %203, %200 ], !dbg !1925
    #dbg_value(float poison, !1665, !DIExpression(), !1922)
    #dbg_value(float poison, !1930, !DIExpression(), !1937)
    #dbg_value(float 0.000000e+00, !1935, !DIExpression(), !1937)
    #dbg_value(float 1.000000e+00, !1936, !DIExpression(), !1937)
    #dbg_value(float poison, !1659, !DIExpression(), !1939)
  %206 = icmp eq i32 %196, 0, !dbg !1940
  br i1 %206, label %218, label %207, !dbg !1941

207:                                              ; preds = %204
  %208 = fmul float %205, 1.250000e-01, !dbg !1942
    #dbg_value(float %208, !1665, !DIExpression(), !1922)
    #dbg_value(float %208, !1930, !DIExpression(), !1937)
  %209 = fcmp olt float %208, 0.000000e+00, !dbg !1943
  %210 = fcmp ogt float %208, 1.000000e+00, !dbg !1944
  %211 = select i1 %210, float 1.000000e+00, float %208, !dbg !1944
  %212 = select i1 %209, float 0.000000e+00, float %211, !dbg !1944
    #dbg_value(float %212, !1659, !DIExpression(), !1939)
  %213 = fmul float %197, %212, !dbg !1945
  %214 = fmul float %212, %213, !dbg !1946
  %215 = fmul float %212, 2.000000e+00, !dbg !1947
  %216 = fsub float 3.000000e+00, %215, !dbg !1948
  %217 = fmul float %214, %216, !dbg !1949
  br label %218, !dbg !1950

218:                                              ; preds = %207, %204
  %219 = phi float [ %217, %207 ], [ 0.000000e+00, %204 ], !dbg !1951
  store float %219, ptr %3, align 4, !dbg !1952
  %220 = load i32, ptr @gGsFrame, align 4, !dbg !1953
  %221 = load float, ptr addrspace(271) %41, align 4, !dbg !1954
  %222 = fptosi float %221 to i32, !dbg !1955
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !1956
  %224 = load float, ptr addrspace(271) %223, align 4, !dbg !1956
  %225 = fptosi float %224 to i32, !dbg !1957
  call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %220, i32 noundef %222, i32 noundef %225, i32 noundef %196) #20, !dbg !1958
  %226 = load float, ptr %3, align 4, !dbg !1959
  %227 = fmul float %226, 1.000000e+02, !dbg !1960
  %228 = fptosi float %227 to i32, !dbg !1961
  %229 = load float, ptr %114, align 4, !dbg !1962
  %230 = fmul float %229, 1.000000e+02, !dbg !1963
  %231 = fptosi float %230 to i32, !dbg !1964
  %232 = fmul float %100, 1.000000e+02, !dbg !1965
  %233 = fptosi float %232 to i32, !dbg !1966
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %195, i32 noundef %228, i32 noundef %231, i32 noundef %233) #20, !dbg !1967
  %234 = load float, ptr %3, align 4, !dbg !1968
  %235 = fadd float %234, %115, !dbg !1969
  store float %235, ptr %118, align 4, !dbg !1970, !DIAssignID !1971
    #dbg_assign(float %235, !1590, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1971, ptr %118, !DIExpression(), !1689)
  %236 = fadd float %234, %124, !dbg !1972
  store float %236, ptr %122, align 4, !dbg !1973, !DIAssignID !1974
    #dbg_assign(float %236, !1590, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1974, ptr %122, !DIExpression(), !1689)
  %237 = load float, ptr %114, align 4, !dbg !1975
  %238 = fadd float %234, %237, !dbg !1976
  store float %238, ptr %114, align 4, !dbg !1977, !DIAssignID !1978
    #dbg_assign(float %238, !1588, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1978, ptr %114, !DIExpression(), !1689)
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #22, !dbg !1979
    #dbg_value(i1 %146, !1641, !DIExpression(DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1689)
    #dbg_value(i1 %153, !1642, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1689)
  br i1 %146, label %239, label %246, !dbg !1980

239:                                              ; preds = %218
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #22, !dbg !1981
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !1982, !DIAssignID !1983
    #dbg_assign(i1 poison, !1666, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1983, ptr %16, !DIExpression(), !1701)
  %240 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !1984
  store float %100, ptr %240, align 16, !dbg !1985, !DIAssignID !1986
    #dbg_assign(float %100, !1666, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1986, ptr %240, !DIExpression(), !1701)
  %241 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !1984
  %242 = fmul float %100, %100, !dbg !1987
  store float %242, ptr %241, align 4, !dbg !1985, !DIAssignID !1988
    #dbg_assign(float %242, !1666, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1988, ptr %241, !DIExpression(), !1701)
  %243 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !1984
  store float 0.000000e+00, ptr %243, align 8, !dbg !1989, !DIAssignID !1990
    #dbg_assign(float 0.000000e+00, !1666, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1990, ptr %243, !DIExpression(), !1701)
  %244 = getelementptr inbounds nuw i8, ptr %16, i64 28, !dbg !1991
  store float 0.000000e+00, ptr %244, align 4, !dbg !1989, !DIAssignID !1992
    #dbg_assign(float 0.000000e+00, !1666, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1992, ptr %244, !DIExpression(), !1701)
  %245 = call i32 @Port_Case06BreakSphere(ptr noundef nonnull %16) #20, !dbg !1993
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #22, !dbg !1994
  br label %246, !dbg !1995

246:                                              ; preds = %137, %142, %145, %239, %218
  %247 = phi i1 [ %153, %218 ], [ %153, %239 ], [ true, %145 ], [ true, %142 ], [ true, %137 ]
  %248 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %12) #20, !dbg !1996
  %249 = icmp eq i32 %248, 0, !dbg !1997
  br i1 %249, label %250, label %259, !dbg !1998

250:                                              ; preds = %246
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #22, !dbg !1999
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(32) %17, ptr noundef nonnull align 16 dereferenceable(32) %12, i64 32, i1 false), !dbg !2000, !DIAssignID !2001
    #dbg_assign(i1 poison, !1677, !DIExpression(), !2001, ptr %17, !DIExpression(), !1703)
  br i1 %247, label %338, label %251, !dbg !2002

251:                                              ; preds = %250
  %252 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !2004
  %253 = load float, ptr %252, align 4, !dbg !2005
  %254 = fsub float %253, %100, !dbg !2006
  store float %254, ptr %252, align 4, !dbg !2007, !DIAssignID !2008
    #dbg_assign(float %254, !1677, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2008, ptr %252, !DIExpression(), !1703)
  %255 = load float, ptr %118, align 4, !dbg !2009
  %256 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !2010
  store float %255, ptr %256, align 4, !dbg !2011, !DIAssignID !2012
    #dbg_assign(float %255, !1677, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2012, ptr %256, !DIExpression(), !1703)
  %257 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %17) #20, !dbg !2013
  %258 = icmp eq i32 %257, 0, !dbg !2015
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #22, !dbg !2016
  br i1 %258, label %339, label %259

259:                                              ; preds = %251, %246
  %260 = call ptr @StgCol_GetHit() #20, !dbg !2017
  %261 = addrspacecast ptr %260 to ptr addrspace(271), !dbg !2018
    #dbg_value(ptr addrspace(271) %261, !1604, !DIExpression(), !1689)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 64, !dbg !2019
  %263 = load i32, ptr addrspace(271) %262, align 16, !dbg !2019
  %264 = icmp sgt i32 %263, -1, !dbg !2021
  br i1 %264, label %339, label %265, !dbg !2022

265:                                              ; preds = %259
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 48, !dbg !2023
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 52, !dbg !2024
  %268 = load float, ptr addrspace(271) %267, align 4, !dbg !2024
  %269 = fcmp ult float %268, 0xBFEA3D70A0000000, !dbg !2025
  br i1 %269, label %270, label %339, !dbg !2026

270:                                              ; preds = %265
  %271 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %14) #20, !dbg !2027
  %272 = icmp eq i32 %271, 0, !dbg !2028
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 20
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !1689
  %275 = load float, ptr %14, align 4
  %276 = fcmp ult float %274, %275
  %277 = select i1 %272, i1 true, i1 %276, !dbg !2029
  br i1 %277, label %278, label %339, !dbg !2029

278:                                              ; preds = %270
  %279 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !2030
  store i32 %1, ptr %279, align 4, !dbg !2031, !DIAssignID !2032
    #dbg_assign(i32 %1, !1620, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2032, ptr %279, !DIExpression(), !1689)
  %280 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !2033
  store i32 12, ptr %280, align 4, !dbg !2034, !DIAssignID !2035
    #dbg_assign(i32 12, !1620, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2035, ptr %280, !DIExpression(), !1689)
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 16, !dbg !2036
  %282 = load float, ptr addrspace(271) %281, align 16, !dbg !2037
  %283 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !2038
  store float %282, ptr %283, align 4, !dbg !2039, !DIAssignID !2040
    #dbg_assign(float %282, !1620, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2040, ptr %283, !DIExpression(), !1689)
  %284 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !2041
  store float %282, ptr %284, align 4, !dbg !2042, !DIAssignID !2043
    #dbg_assign(float %282, !1620, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2043, ptr %284, !DIExpression(), !1689)
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 24, !dbg !2044
  %286 = load float, ptr addrspace(271) %285, align 8, !dbg !2045
  %287 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !2046
  store float %286, ptr %287, align 4, !dbg !2047, !DIAssignID !2048
    #dbg_assign(float %286, !1620, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2048, ptr %287, !DIExpression(), !1689)
  %288 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !2049
  store float %286, ptr %288, align 4, !dbg !2050, !DIAssignID !2051
    #dbg_assign(float %286, !1620, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2051, ptr %288, !DIExpression(), !1689)
  %289 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !2052
  store float %274, ptr %289, align 4, !dbg !2053, !DIAssignID !2054
    #dbg_assign(float %274, !1620, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2054, ptr %289, !DIExpression(), !1689)
  %290 = load float, ptr addrspace(271) %266, align 16, !dbg !2055
  %291 = fneg float %290, !dbg !2056
  %292 = load float, ptr addrspace(271) %267, align 4, !dbg !2057
  %293 = fdiv float %291, %292, !dbg !2058
  %294 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !2059
  store float %293, ptr %294, align 4, !dbg !2060, !DIAssignID !2061
    #dbg_assign(float %293, !1620, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2061, ptr %294, !DIExpression(), !1689)
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 56, !dbg !2062
  %296 = load float, ptr addrspace(271) %295, align 8, !dbg !2062
  %297 = fneg float %296, !dbg !2063
  %298 = fdiv float %297, %292, !dbg !2064
  %299 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !2065
  store float %298, ptr %299, align 4, !dbg !2066, !DIAssignID !2067
    #dbg_assign(float %298, !1620, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2067, ptr %299, !DIExpression(), !1689)
  %300 = fmul float %100, 0x3FE1999980000000, !dbg !2068
    #dbg_value(float %300, !1930, !DIExpression(), !2069)
    #dbg_value(float 1.000000e+01, !1935, !DIExpression(), !2069)
    #dbg_value(float 1.800000e+02, !1936, !DIExpression(), !2069)
  %301 = fcmp olt float %300, 1.000000e+01, !dbg !2071
  %302 = fcmp ogt float %300, 1.800000e+02, !dbg !2072
  %303 = select i1 %302, float 1.800000e+02, float %300, !dbg !2072
  %304 = select i1 %301, float 1.000000e+01, float %303, !dbg !2072
  %305 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !2073
  store float %304, ptr %305, align 4, !dbg !2074, !DIAssignID !2075
    #dbg_assign(float %304, !1620, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2075, ptr %305, !DIExpression(), !1689)
  %306 = fmul float %304, 0x3FD6666660000000, !dbg !2076
  %307 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !2077
  store float %306, ptr %307, align 4, !dbg !2078, !DIAssignID !2079
    #dbg_assign(float %306, !1620, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2079, ptr %307, !DIExpression(), !1689)
  %308 = icmp eq i32 %2, 698, !dbg !2080
  br i1 %308, label %311, label %309, !dbg !2081

309:                                              ; preds = %278
  %310 = call i32 @Port_TerrainImpact(ptr noundef nonnull %13) #20, !dbg !2082
    #dbg_value(i32 %310, !1687, !DIExpression(), !2083)
  br label %330, !dbg !2084

311:                                              ; preds = %278
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #22, !dbg !2086
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %18, ptr noundef nonnull align 16 dereferenceable(16) %12, i64 16, i1 false), !dbg !2087, !DIAssignID !2088
    #dbg_assign(i1 poison, !1680, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !2088, ptr %18, !DIExpression(), !1705)
  %312 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !2089
  store float %100, ptr %312, align 16, !dbg !2090, !DIAssignID !2091
    #dbg_assign(float %100, !1680, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2091, ptr %312, !DIExpression(), !1705)
  %313 = getelementptr inbounds nuw i8, ptr %18, i64 20, !dbg !2089
  %314 = fmul float %100, %100, !dbg !2092
  store float %314, ptr %313, align 4, !dbg !2090, !DIAssignID !2093
    #dbg_assign(float %314, !1680, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2093, ptr %313, !DIExpression(), !1705)
  %315 = getelementptr inbounds nuw i8, ptr %18, i64 24, !dbg !2089
  store float 0.000000e+00, ptr %315, align 8, !dbg !2094, !DIAssignID !2095
    #dbg_assign(float 0.000000e+00, !1680, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2095, ptr %315, !DIExpression(), !1705)
  %316 = getelementptr inbounds nuw i8, ptr %18, i64 28, !dbg !2096
  store float 0.000000e+00, ptr %316, align 4, !dbg !2094, !DIAssignID !2097
    #dbg_assign(float 0.000000e+00, !1680, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2097, ptr %316, !DIExpression(), !1705)
  %317 = call i64 @Port_Case06SphereObjectMask(ptr noundef nonnull %18) #20, !dbg !2098
    #dbg_value(i64 %317, !1684, !DIExpression(), !1705)
  %318 = load float, ptr %312, align 16, !dbg !2099
  %319 = fadd float %318, 2.400000e+01, !dbg !2100
  store float %319, ptr %312, align 16, !dbg !2101, !DIAssignID !2102
    #dbg_assign(float %319, !1680, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2102, ptr %312, !DIExpression(), !1705)
  %320 = fmul float %319, %319, !dbg !2103
  store float %320, ptr %313, align 4, !dbg !2104, !DIAssignID !2105
    #dbg_assign(float %320, !1680, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2105, ptr %313, !DIExpression(), !1705)
  %321 = call i64 @Port_Case06SphereObjectMask(ptr noundef nonnull %18) #20, !dbg !2106
    #dbg_value(i64 %321, !1686, !DIExpression(), !1705)
  %322 = trunc i64 %317 to i32, !dbg !2107
  %323 = lshr i64 %317, 32, !dbg !2108
  %324 = trunc nuw i64 %323 to i32, !dbg !2109
  %325 = trunc i64 %321 to i32, !dbg !2110
  %326 = lshr i64 %321, 32, !dbg !2111
  %327 = trunc nuw i64 %326 to i32, !dbg !2112
  call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %322, i32 noundef %324, i32 noundef %325, i32 noundef %327) #20, !dbg !2113
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #22, !dbg !2114
  %328 = call i32 @Port_TerrainImpact(ptr noundef nonnull %13) #20, !dbg !2115
    #dbg_value(i32 %328, !1687, !DIExpression(), !2083)
  %329 = load i32, ptr @gGsFrame, align 4, !dbg !2116
  call void @Port_Case06TurlesFloorImpact(i32 noundef %329) #20, !dbg !2118
  br label %330, !dbg !2119

330:                                              ; preds = %309, %311
  %331 = phi i32 [ %328, %311 ], [ %310, %309 ]
  %332 = load i32, ptr @gGsFrame, align 4, !dbg !2120
  %333 = load float, ptr %114, align 4, !dbg !2121
  %334 = fmul float %333, 1.000000e+02, !dbg !2122
  %335 = fptosi float %334 to i32, !dbg !2123
  %336 = fmul float %100, 1.000000e+02, !dbg !2124
  %337 = fptosi float %336 to i32, !dbg !2125
  call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %332, i32 noundef %335, i32 noundef %337, i32 noundef %331) #20, !dbg !2126
  br label %339, !dbg !2127

338:                                              ; preds = %250
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #22, !dbg !2016
  br label %339

339:                                              ; preds = %62, %270, %39, %259, %265, %338, %73, %26, %30, %34, %5, %22, %251, %330
  %340 = phi i32 [ 0, %5 ], [ 0, %26 ], [ 0, %259 ], [ 0, %338 ], [ 1, %330 ], [ 0, %251 ], [ 0, %22 ], [ 0, %34 ], [ 0, %30 ], [ 0, %73 ], [ 0, %270 ], [ 0, %265 ], [ 0, %39 ], [ 0, %62 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #22, !dbg !2128
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !2128
  ret i32 %340, !dbg !2129
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #14

; Function Attrs: noimplicitfloat
declare !dbg !2130 dso_local i32 @Port_TerrainEnabled() local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483648, 254) i32 @EftSprPack_FindKey(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #11 !dbg !1737 {
    #dbg_value(ptr %0, !1736, !DIExpression(), !2134)
    #dbg_value(i32 %1, !1741, !DIExpression(), !2134)
    #dbg_value(i32 -1, !1742, !DIExpression(), !2134)
    #dbg_value(i32 0, !1743, !DIExpression(), !2134)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i8, ptr %3, align 4
  %5 = icmp ugt i8 %4, 1, !dbg !2135
  br i1 %5, label %6, label %24, !dbg !2136

6:                                                ; preds = %2
  %7 = zext i8 %4 to i32
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %9 = load ptr addrspace(271), ptr %8, align 4
  %10 = add nsw i32 %7, -2
  br label %11, !dbg !2136

11:                                               ; preds = %6, %21
  %12 = phi i32 [ 0, %6 ], [ %22, %21 ]
    #dbg_value(i32 %12, !1743, !DIExpression(), !2134)
  %13 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %9, i32 %12, !dbg !2137
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 52, !dbg !2138
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2138
  %16 = icmp slt i32 %1, %15, !dbg !2139
  br i1 %16, label %21, label %17, !dbg !2140

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 116, !dbg !2141
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2141
  %20 = icmp sgt i32 %1, %19, !dbg !2142
  br i1 %20, label %21, label %24, !dbg !2143

21:                                               ; preds = %11, %17
  %22 = add nuw nsw i32 %12, 1, !dbg !2144
    #dbg_value(i32 %22, !1743, !DIExpression(), !2134)
  %23 = icmp eq i32 %12, %10, !dbg !2145
  br i1 %23, label %24, label %11, !dbg !2146, !llvm.loop !2147

24:                                               ; preds = %21, %17, %2
  %25 = phi i32 [ -1, %2 ], [ %12, %17 ], [ -1, %21 ], !dbg !2134
    #dbg_value(i32 %25, !1742, !DIExpression(), !2134)
  ret i32 %25, !dbg !2150
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftSprPack_GetKeyT(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #9 !dbg !1765 {
    #dbg_value(ptr %0, !1764, !DIExpression(), !2151)
    #dbg_value(i32 %1, !1769, !DIExpression(), !2151)
    #dbg_value(i32 %2, !1770, !DIExpression(), !2151)
    #dbg_value(float 0.000000e+00, !1771, !DIExpression(), !2151)
  %4 = icmp slt i32 %2, 0, !dbg !2152
  br i1 %4, label %20, label %5, !dbg !2154

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2155
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2155
  %8 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %7, i32 %2, !dbg !2156
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !2157
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2158
    #dbg_value(i32 %10, !1773, !DIExpression(), !2159)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 116, !dbg !2160
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2160
    #dbg_value(float poison, !1775, !DIExpression(), !2159)
    #dbg_value(float poison, !1776, !DIExpression(), !2159)
    #dbg_value(float 1.000000e+00, !1772, !DIExpression(), !2151)
  %13 = icmp eq i32 %12, %10, !dbg !2161
  br i1 %13, label %20, label %14, !dbg !2162

14:                                               ; preds = %5
  %15 = sub nsw i32 %12, %10, !dbg !2163
  %16 = sitofp i32 %15 to float, !dbg !2164
    #dbg_value(float %16, !1775, !DIExpression(), !2159)
  %17 = sub nsw i32 %1, %10, !dbg !2165
  %18 = sitofp i32 %17 to float, !dbg !2166
    #dbg_value(float %18, !1776, !DIExpression(), !2159)
  %19 = fdiv float %18, %16, !dbg !2167
    #dbg_value(float %19, !1772, !DIExpression(), !2151)
  br label %20, !dbg !2168

20:                                               ; preds = %5, %14, %3
  %21 = phi float [ 0.000000e+00, %3 ], [ %19, %14 ], [ 1.000000e+00, %5 ], !dbg !2151
  ret float %21, !dbg !2169
}

; Function Attrs: noimplicitfloat
declare !dbg !2170 dso_local void @Vec3_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2173 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2177 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2180 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2181 dso_local i32 @Port_LocalCinematicsEnabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2182 dso_local i32 @EftShot_TestBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2185 dso_local float @BtlStage_GetBottom() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2188 dso_local i32 @StgCol_TraceSegment(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2192 dso_local ptr @StgCol_GetHit() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2196 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2199 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2204 dso_local i32 @Port_Case06BreakSphere(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2209 dso_local i64 @Port_Case06SphereObjectMask(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2212 dso_local i32 @Port_TerrainImpact(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2215 dso_local void @Port_Case06TurlesFloorImpact(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_Case06Support(ptr noundef readonly captures(none) %0, float noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(address_is_null) %3) local_unnamed_addr #1 !dbg !2218 {
  %5 = alloca %struct.StgColSeg, align 16, !DIAssignID !2232
    #dbg_assign(i1 poison, !2229, !DIExpression(), !2232, ptr %5, !DIExpression(), !2233)
  %6 = alloca float, align 4, !DIAssignID !2234
    #dbg_assign(i1 poison, !2231, !DIExpression(), !2234, ptr %6, !DIExpression(), !2233)
    #dbg_value(ptr %0, !2225, !DIExpression(), !2233)
    #dbg_value(float %1, !2226, !DIExpression(), !2233)
    #dbg_value(ptr %2, !2227, !DIExpression(), !2233)
    #dbg_value(ptr %3, !2228, !DIExpression(), !2233)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #22, !dbg !2235
  %7 = load float, ptr %0, align 4, !dbg !2236
  store float %7, ptr %5, align 16, !dbg !2237, !DIAssignID !2238
    #dbg_assign(float %7, !2229, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2238, ptr %5, !DIExpression(), !2233)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2239
  %9 = fadd float %1, -8.000000e+00, !dbg !2240
  store float %9, ptr %8, align 4, !dbg !2237, !DIAssignID !2241
    #dbg_assign(float %9, !2229, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2241, ptr %8, !DIExpression(), !2233)
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2239
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2242
  %12 = load float, ptr %11, align 4, !dbg !2243
  store float %12, ptr %10, align 8, !dbg !2237, !DIAssignID !2244
    #dbg_assign(float %12, !2229, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2244, ptr %10, !DIExpression(), !2233)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2239
  store float 1.000000e+00, ptr %13, align 4, !dbg !2237, !DIAssignID !2245
    #dbg_assign(float 1.000000e+00, !2229, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2245, ptr %13, !DIExpression(), !2233)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2246
  store float %7, ptr %14, align 16, !dbg !2247, !DIAssignID !2248
    #dbg_assign(float %7, !2229, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2248, ptr %14, !DIExpression(), !2233)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2249
  %16 = tail call float @BtlStage_GetBottom() #20, !dbg !2250
  store float %16, ptr %15, align 4, !dbg !2247, !DIAssignID !2251
    #dbg_assign(float %16, !2229, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2251, ptr %15, !DIExpression(), !2233)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2249
  %18 = load float, ptr %11, align 4, !dbg !2252
  store float %18, ptr %17, align 8, !dbg !2247, !DIAssignID !2253
    #dbg_assign(float %18, !2229, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2253, ptr %17, !DIExpression(), !2233)
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !2249
  store float 1.000000e+00, ptr %19, align 4, !dbg !2247, !DIAssignID !2254
    #dbg_assign(float 1.000000e+00, !2229, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2254, ptr %19, !DIExpression(), !2233)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !2255
  %20 = fcmp ugt float %16, %9, !dbg !2256
  br i1 %20, label %21, label %43, !dbg !2258

21:                                               ; preds = %4
  %22 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %5) #20, !dbg !2259
  %23 = icmp eq i32 %22, 0, !dbg !2260
  br i1 %23, label %43, label %24, !dbg !2261

24:                                               ; preds = %21
  %25 = call ptr @StgCol_GetHit() #20, !dbg !2262
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !2263
    #dbg_value(ptr addrspace(271) %26, !2230, !DIExpression(), !2233)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 52, !dbg !2264
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !2264
  %29 = fcmp ult float %28, 0xBFEA3D70A0000000, !dbg !2266
  br i1 %29, label %30, label %43, !dbg !2267

30:                                               ; preds = %24
  %31 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %6) #20, !dbg !2268
  %32 = icmp eq i32 %31, 0, !dbg !2269
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 20
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !2233
  %35 = load float, ptr %6, align 4
  %36 = fcmp ult float %34, %35
  %37 = select i1 %32, i1 true, i1 %36, !dbg !2270
  br i1 %37, label %38, label %43, !dbg !2270

38:                                               ; preds = %30
  store float %34, ptr %2, align 4, !dbg !2271
  %39 = icmp eq ptr %3, null, !dbg !2272
  br i1 %39, label %43, label %40, !dbg !2274

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !2275
  %42 = load i32, ptr addrspace(271) %41, align 16, !dbg !2276
  store i32 %42, ptr %3, align 4, !dbg !2277
  br label %43, !dbg !2278

43:                                               ; preds = %30, %38, %40, %24, %4, %21
  %44 = phi i32 [ 0, %24 ], [ 0, %4 ], [ 0, %21 ], [ 0, %30 ], [ 1, %40 ], [ 1, %38 ], !dbg !2233
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !2279
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #22, !dbg !2279
  ret i32 %44, !dbg !2280
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_Case06BreakSupport(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !2281 {
  %5 = alloca %struct.StgColSeg, align 16, !DIAssignID !2291
    #dbg_assign(i1 poison, !2289, !DIExpression(), !2291, ptr %5, !DIExpression(), !2292)
  %6 = alloca %struct.StgColHit, align 16, !DIAssignID !2293
    #dbg_assign(i1 poison, !2290, !DIExpression(), !2293, ptr %6, !DIExpression(), !2292)
    #dbg_value(ptr %0, !2285, !DIExpression(), !2292)
    #dbg_value(float %1, !2286, !DIExpression(), !2292)
    #dbg_value(float %2, !2287, !DIExpression(), !2292)
    #dbg_value(i32 %3, !2288, !DIExpression(), !2292)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #22, !dbg !2294
  %7 = load float, ptr %0, align 4, !dbg !2295
  store float %7, ptr %5, align 16, !dbg !2296, !DIAssignID !2297
    #dbg_assign(float %7, !2289, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2297, ptr %5, !DIExpression(), !2292)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2298
  %9 = fadd float %1, -2.500000e-01, !dbg !2299
  store float %9, ptr %8, align 4, !dbg !2296, !DIAssignID !2300
    #dbg_assign(float %9, !2289, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2300, ptr %8, !DIExpression(), !2292)
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2298
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2301
  %12 = load float, ptr %11, align 4, !dbg !2302
  store float %12, ptr %10, align 8, !dbg !2296, !DIAssignID !2303
    #dbg_assign(float %12, !2289, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2303, ptr %10, !DIExpression(), !2292)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2298
  store float 1.000000e+00, ptr %13, align 4, !dbg !2296, !DIAssignID !2304
    #dbg_assign(float 1.000000e+00, !2289, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2304, ptr %13, !DIExpression(), !2292)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2305
  store float %7, ptr %14, align 16, !dbg !2306, !DIAssignID !2307
    #dbg_assign(float %7, !2289, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2307, ptr %14, !DIExpression(), !2292)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2308
  %16 = fadd float %2, 2.500000e-01, !dbg !2309
  store float %16, ptr %15, align 4, !dbg !2306, !DIAssignID !2310
    #dbg_assign(float %16, !2289, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2310, ptr %15, !DIExpression(), !2292)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2308
  store float %12, ptr %17, align 8, !dbg !2306, !DIAssignID !2311
    #dbg_assign(float %12, !2289, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2311, ptr %17, !DIExpression(), !2292)
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !2308
  store float 1.000000e+00, ptr %18, align 4, !dbg !2306, !DIAssignID !2312
    #dbg_assign(float 1.000000e+00, !2289, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2312, ptr %18, !DIExpression(), !2292)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !2313
  %19 = icmp sgt i32 %3, -1, !dbg !2314
  %20 = fcmp ugt float %2, %1
  %21 = and i1 %20, %19, !dbg !2316
  br i1 %21, label %22, label %35, !dbg !2316

22:                                               ; preds = %4
  %23 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %5) #20, !dbg !2317
  %24 = icmp eq i32 %23, 0, !dbg !2318
  br i1 %24, label %35, label %25, !dbg !2319

25:                                               ; preds = %22
  %26 = call ptr @StgCol_GetHit() #20, !dbg !2320
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %6, ptr noundef nonnull align 16 dereferenceable(80) %26, i64 80, i1 false), !dbg !2321, !DIAssignID !2322
    #dbg_assign(i1 poison, !2290, !DIExpression(), !2322, ptr %6, !DIExpression(), !2292)
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 64, !dbg !2323
  %28 = load i32, ptr %27, align 16, !dbg !2323
  %29 = icmp eq i32 %28, %3, !dbg !2324
  br i1 %29, label %30, label %35, !dbg !2325

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !2326
  %32 = call i32 @Port_Case06BreakObject(i32 noundef %3, ptr noundef nonnull %31) #20, !dbg !2327
  %33 = icmp ne i32 %32, 0, !dbg !2328
  %34 = zext i1 %33 to i32, !dbg !2329
  br label %35

35:                                               ; preds = %25, %30, %4, %22
  %36 = phi i32 [ 0, %4 ], [ 0, %22 ], [ 0, %25 ], [ %34, %30 ], !dbg !2292
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !2330
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #22, !dbg !2330
  ret i32 %36, !dbg !2331
}

; Function Attrs: noimplicitfloat
declare !dbg !2332 dso_local i32 @Port_Case06BreakObject(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_DrawLayerAt(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef readonly captures(none) %3, i32 noundef %4, i32 noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #1 !dbg !2337 {
  %13 = alloca [9 x %struct.EftAeClipVtx], align 16, !DIAssignID !2404
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !2405
    #dbg_assign(i1 poison, !2353, !DIExpression(), !2405, ptr %14, !DIExpression(), !2406)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !2407
    #dbg_assign(i1 poison, !2354, !DIExpression(), !2407, ptr %15, !DIExpression(), !2406)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !2408
    #dbg_assign(i1 poison, !2355, !DIExpression(), !2408, ptr %16, !DIExpression(), !2406)
  %17 = alloca %struct.Vec4, align 4, !DIAssignID !2409
    #dbg_assign(i1 poison, !2356, !DIExpression(), !2409, ptr %17, !DIExpression(), !2406)
  %18 = alloca %struct.Vec4, align 4, !DIAssignID !2410
    #dbg_assign(i1 poison, !2357, !DIExpression(), !2410, ptr %18, !DIExpression(), !2406)
  %19 = alloca %struct.Vec4, align 4, !DIAssignID !2411
    #dbg_assign(i1 poison, !2358, !DIExpression(), !2411, ptr %19, !DIExpression(), !2406)
  %20 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2412
    #dbg_assign(i1 poison, !2359, !DIExpression(), !2412, ptr %20, !DIExpression(), !2406)
  %21 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2413
    #dbg_assign(i1 poison, !2361, !DIExpression(), !2413, ptr %21, !DIExpression(), !2406)
  %22 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2414
    #dbg_assign(i1 poison, !2362, !DIExpression(), !2414, ptr %22, !DIExpression(), !2406)
  %23 = alloca %struct.EftAeMtx, align 16, !DIAssignID !2415
    #dbg_assign(i1 poison, !2363, !DIExpression(), !2415, ptr %23, !DIExpression(), !2406)
  %24 = alloca %struct.EftAeMtx, align 16, !DIAssignID !2416
    #dbg_assign(i1 poison, !2364, !DIExpression(), !2416, ptr %24, !DIExpression(), !2406)
  %25 = alloca %struct.Vec4, align 4, !DIAssignID !2417
    #dbg_assign(i1 poison, !2365, !DIExpression(), !2417, ptr %25, !DIExpression(), !2406)
  %26 = alloca %struct.EftAeScr, align 4, !DIAssignID !2418
    #dbg_assign(i1 poison, !2366, !DIExpression(), !2418, ptr %26, !DIExpression(), !2406)
    #dbg_value(ptr %0, !2341, !DIExpression(), !2406)
    #dbg_value(ptr %1, !2342, !DIExpression(), !2406)
    #dbg_value(ptr %2, !2343, !DIExpression(), !2406)
    #dbg_value(ptr %3, !2344, !DIExpression(), !2406)
    #dbg_value(i32 %4, !2345, !DIExpression(), !2406)
    #dbg_value(i32 %5, !2346, !DIExpression(), !2406)
    #dbg_value(ptr %6, !2347, !DIExpression(), !2406)
    #dbg_value(ptr %7, !2348, !DIExpression(), !2406)
    #dbg_value(ptr %8, !2349, !DIExpression(), !2406)
    #dbg_value(i32 %9, !2350, !DIExpression(), !2406)
    #dbg_value(i32 %10, !2351, !DIExpression(), !2406)
    #dbg_value(i32 %11, !2352, !DIExpression(), !2406)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #22, !dbg !2419
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #22, !dbg !2420
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #22, !dbg !2421
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #22, !dbg !2422
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #22, !dbg !2423
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #22, !dbg !2424
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #22, !dbg !2425
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #22, !dbg !2426
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #22, !dbg !2427
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #22, !dbg !2428
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #22, !dbg !2429
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #22, !dbg !2430
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #22, !dbg !2431
    #dbg_value(ptr %3, !1736, !DIExpression(), !2432)
    #dbg_value(i32 %4, !1741, !DIExpression(), !2432)
    #dbg_value(i32 -1, !1742, !DIExpression(), !2432)
    #dbg_value(i32 0, !1743, !DIExpression(), !2432)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %28 = load i8, ptr %27, align 4
  %29 = icmp ugt i8 %28, 1, !dbg !2434
  br i1 %29, label %30, label %301, !dbg !2435

30:                                               ; preds = %12
  %31 = zext i8 %28 to i32
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %33 = load ptr addrspace(271), ptr %32, align 4
  %34 = add nsw i32 %31, -2
  br label %35, !dbg !2435

35:                                               ; preds = %45, %30
  %36 = phi i32 [ 0, %30 ], [ %46, %45 ]
    #dbg_value(i32 %36, !1743, !DIExpression(), !2432)
  %37 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %33, i32 %36, !dbg !2436
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 52, !dbg !2437
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2437
  %40 = icmp slt i32 %4, %39, !dbg !2438
  br i1 %40, label %45, label %41, !dbg !2439

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 116, !dbg !2440
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2440
  %44 = icmp sgt i32 %4, %43, !dbg !2441
  br i1 %44, label %45, label %48, !dbg !2442

45:                                               ; preds = %41, %35
  %46 = add nuw nsw i32 %36, 1, !dbg !2443
    #dbg_value(i32 %46, !1743, !DIExpression(), !2432)
  %47 = icmp eq i32 %36, %34, !dbg !2444
  br i1 %47, label %301, label %35, !dbg !2445, !llvm.loop !2446

48:                                               ; preds = %41
    #dbg_value(i32 %36, !1742, !DIExpression(), !2432)
    #dbg_value(i32 %36, !2385, !DIExpression(), !2406)
    #dbg_value(ptr %3, !1764, !DIExpression(), !2449)
    #dbg_value(i32 %4, !1769, !DIExpression(), !2449)
    #dbg_value(i32 %36, !1770, !DIExpression(), !2449)
    #dbg_value(float 0.000000e+00, !1771, !DIExpression(), !2449)
    #dbg_value(i32 %39, !1773, !DIExpression(), !2451)
    #dbg_value(float poison, !1775, !DIExpression(), !2451)
    #dbg_value(float poison, !1776, !DIExpression(), !2451)
    #dbg_value(float 1.000000e+00, !1772, !DIExpression(), !2449)
  %49 = icmp eq i32 %43, %39, !dbg !2452
  br i1 %49, label %56, label %50, !dbg !2453

50:                                               ; preds = %48
  %51 = sub nsw i32 %43, %39, !dbg !2454
  %52 = sitofp i32 %51 to float, !dbg !2455
    #dbg_value(float %52, !1775, !DIExpression(), !2451)
  %53 = sub nsw i32 %4, %39, !dbg !2456
  %54 = sitofp i32 %53 to float, !dbg !2457
    #dbg_value(float %54, !1776, !DIExpression(), !2451)
  %55 = fdiv float %54, %52, !dbg !2458
    #dbg_value(float %55, !1772, !DIExpression(), !2449)
  br label %56, !dbg !2459

56:                                               ; preds = %48, %50
  %57 = phi float [ 1.000000e+00, %48 ], [ %55, %50 ], !dbg !2449
    #dbg_value(float %57, !2384, !DIExpression(), !2406)
  %58 = add nuw nsw i32 %36, 1, !dbg !2460
  %59 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %33, i32 %58, !dbg !2461
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !2462
  %61 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2463
  call void @Vec3_Lerp(ptr noundef nonnull %14, ptr noundef %60, ptr noundef %61, float noundef %57) #20, !dbg !2464
  %62 = load ptr addrspace(271), ptr %32, align 4, !dbg !2465
  %63 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %62, i32 %58, !dbg !2466
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !2467
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !2468
  %66 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %62, i32 %36, !dbg !2469
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16, !dbg !2470
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !2471
  call void @Vec3_Lerp(ptr noundef nonnull %15, ptr noundef %65, ptr noundef %68, float noundef %57) #20, !dbg !2472
  %69 = load ptr addrspace(271), ptr %32, align 4, !dbg !2473
  %70 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %69, i32 %58, !dbg !2474
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 32, !dbg !2475
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2476
  %73 = getelementptr inbounds nuw %struct.EftSprKey, ptr addrspace(271) %69, i32 %36, !dbg !2477
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 32, !dbg !2478
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2479
  call void @Vec3_Lerp(ptr noundef nonnull %16, ptr noundef %72, ptr noundef %75, float noundef %57) #20, !dbg !2480
  %76 = shl i32 %36, 6, !dbg !2481
  %77 = load ptr addrspace(271), ptr %32, align 4, !dbg !2482
  %78 = ptrtoint ptr addrspace(271) %77 to i32, !dbg !2483
  %79 = add i32 %76, %78, !dbg !2484
  %80 = inttoptr i32 %79 to ptr addrspace(271), !dbg !2485
    #dbg_value(ptr addrspace(271) %80, !2374, !DIExpression(), !2406)
    #dbg_value(ptr addrspace(271) %80, !2375, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2406)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 112, !dbg !2486
  %82 = load i8, ptr addrspace(271) %81, align 4, !dbg !2487
  %83 = uitofp i8 %82 to float, !dbg !2488
  store float %83, ptr %18, align 4, !dbg !2489, !DIAssignID !2490
    #dbg_assign(float %83, !2357, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2490, ptr %18, !DIExpression(), !2406)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 113, !dbg !2491
  %85 = load i8, ptr addrspace(271) %84, align 1, !dbg !2492
  %86 = uitofp i8 %85 to float, !dbg !2493
  %87 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !2494
  store float %86, ptr %87, align 4, !dbg !2495, !DIAssignID !2496
    #dbg_assign(float %86, !2357, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2496, ptr %87, !DIExpression(), !2406)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 114, !dbg !2497
  %89 = load i8, ptr addrspace(271) %88, align 2, !dbg !2498
  %90 = uitofp i8 %89 to float, !dbg !2499
  %91 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !2500
  store float %90, ptr %91, align 4, !dbg !2501, !DIAssignID !2502
    #dbg_assign(float %90, !2357, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2502, ptr %91, !DIExpression(), !2406)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 115, !dbg !2503
  %93 = load i8, ptr addrspace(271) %92, align 1, !dbg !2504
  %94 = uitofp i8 %93 to float, !dbg !2505
  %95 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !2506
  store float %94, ptr %95, align 4, !dbg !2507, !DIAssignID !2508
    #dbg_assign(float %94, !2357, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2508, ptr %95, !DIExpression(), !2406)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 48, !dbg !2509
  %97 = load i8, ptr addrspace(271) %96, align 4, !dbg !2510
  %98 = uitofp i8 %97 to float, !dbg !2511
  store float %98, ptr %19, align 4, !dbg !2512, !DIAssignID !2513
    #dbg_assign(float %98, !2358, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2513, ptr %19, !DIExpression(), !2406)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 49, !dbg !2514
  %100 = load i8, ptr addrspace(271) %99, align 1, !dbg !2515
  %101 = uitofp i8 %100 to float, !dbg !2516
  %102 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !2517
  store float %101, ptr %102, align 4, !dbg !2518, !DIAssignID !2519
    #dbg_assign(float %101, !2358, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2519, ptr %102, !DIExpression(), !2406)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 50, !dbg !2520
  %104 = load i8, ptr addrspace(271) %103, align 2, !dbg !2521
  %105 = uitofp i8 %104 to float, !dbg !2522
  %106 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !2523
  store float %105, ptr %106, align 4, !dbg !2524, !DIAssignID !2525
    #dbg_assign(float %105, !2358, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2525, ptr %106, !DIExpression(), !2406)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 51, !dbg !2526
  %108 = load i8, ptr addrspace(271) %107, align 1, !dbg !2527
  %109 = uitofp i8 %108 to float, !dbg !2528
  %110 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !2529
  store float %109, ptr %110, align 4, !dbg !2530, !DIAssignID !2531
    #dbg_assign(float %109, !2358, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2531, ptr %110, !DIExpression(), !2406)
  call void @Vec4_Lerp(ptr noundef nonnull %17, ptr noundef nonnull %18, ptr noundef nonnull %19, float noundef %57) #20, !dbg !2532
  call void @Vec4_Mul(ptr noundef nonnull %17, ptr noundef nonnull %17, ptr noundef %8) #20, !dbg !2533
  %111 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2534
  %112 = load i32, ptr %111, align 4, !dbg !2534
  %113 = and i32 %112, 1792, !dbg !2536
  %114 = icmp eq i32 %113, 0, !dbg !2537
  br i1 %114, label %116, label %115, !dbg !2538

115:                                              ; preds = %56
  call void @EftSprAnim_Jitter(ptr noundef nonnull %16, ptr noundef nonnull %3, i32 noundef %4, i32 noundef %10, i32 noundef %11) #21, !dbg !2539
  br label %116, !dbg !2541

116:                                              ; preds = %115, %56
  %117 = and i32 %112, 64, !dbg !2542
  %118 = icmp eq i32 %117, 0, !dbg !2544
  br i1 %118, label %120, label %119, !dbg !2545

119:                                              ; preds = %116
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %15, ptr noundef nonnull align 4 dereferenceable(16) %7, i64 16, i1 false), !dbg !2546, !DIAssignID !2548
    #dbg_assign(i1 poison, !2354, !DIExpression(), !2548, ptr %15, !DIExpression(), !2406)
  br label %120, !dbg !2549

120:                                              ; preds = %119, %116
  %121 = load float, ptr %15, align 4, !dbg !2550
  %122 = fmul float %121, 0x400921FB40000000, !dbg !2551
  %123 = fdiv float %122, 1.800000e+02, !dbg !2552
  %124 = call float @EftMath_WrapAngle(float noundef %123) #20, !dbg !2553
  store float %124, ptr %15, align 4, !dbg !2554, !DIAssignID !2555
    #dbg_assign(float %124, !2354, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2555, ptr %15, !DIExpression(), !2406)
  %125 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !2556
  %126 = load float, ptr %125, align 4, !dbg !2556
  %127 = fmul float %126, 0x400921FB40000000, !dbg !2557
  %128 = fdiv float %127, 1.800000e+02, !dbg !2558
  %129 = call float @EftMath_WrapAngle(float noundef %128) #20, !dbg !2559
  store float %129, ptr %125, align 4, !dbg !2560, !DIAssignID !2561
    #dbg_assign(float %129, !2354, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2561, ptr %125, !DIExpression(), !2406)
  %130 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !2562
  %131 = load float, ptr %130, align 4, !dbg !2562
  %132 = fmul float %131, 0x400921FB40000000, !dbg !2563
  %133 = fdiv float %132, 1.800000e+02, !dbg !2564
  %134 = call float @EftMath_WrapAngle(float noundef %133) #20, !dbg !2565
  store float %134, ptr %130, align 4, !dbg !2566, !DIAssignID !2567
    #dbg_assign(float %134, !2354, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2567, ptr %130, !DIExpression(), !2406)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %23) #20, !dbg !2568
  call void @Mtx_ScaleDiag(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef nonnull %16) #20, !dbg !2569
  call void @Mtx_RotateXYZ(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef nonnull %15) #20, !dbg !2570
  call void @Mtx_Mul(ptr noundef nonnull %24, ptr noundef %0, ptr noundef nonnull %23) #20, !dbg !2571
  call void @Mtx_MulVec4(ptr noundef nonnull %25, ptr noundef %1, ptr noundef nonnull %14) #20, !dbg !2572
  call void @Vec3_Add(ptr noundef nonnull %25, ptr noundef nonnull %25, ptr noundef %2) #20, !dbg !2573
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef -5.000000e+00, float noundef -5.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !2574
  %135 = getelementptr inbounds nuw i8, ptr %20, i64 16, !dbg !2575
  call void @Vec4_Set(ptr noundef nonnull %135, float noundef 5.000000e+00, float noundef -5.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !2576
  %136 = getelementptr inbounds nuw i8, ptr %20, i64 32, !dbg !2577
  call void @Vec4_Set(ptr noundef nonnull %136, float noundef -5.000000e+00, float noundef 5.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !2578
  %137 = getelementptr inbounds nuw i8, ptr %20, i64 48, !dbg !2579
  call void @Vec4_Set(ptr noundef nonnull %137, float noundef 5.000000e+00, float noundef 5.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #20, !dbg !2580
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !2581
  %138 = getelementptr inbounds nuw i8, ptr %21, i64 16, !dbg !2582
  call void @Vec4_Set(ptr noundef nonnull %138, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !2583
  %139 = getelementptr inbounds nuw i8, ptr %21, i64 32, !dbg !2584
  call void @Vec4_Set(ptr noundef nonnull %139, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !2585
  %140 = getelementptr inbounds nuw i8, ptr %21, i64 48, !dbg !2586
  call void @Vec4_Set(ptr noundef nonnull %140, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #20, !dbg !2587
  %141 = load float, ptr %17, align 4, !dbg !2588
  %142 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !2589
  %143 = load float, ptr %142, align 4, !dbg !2589
  %144 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !2590
  %145 = load float, ptr %144, align 4, !dbg !2590
  %146 = getelementptr inbounds nuw i8, ptr %17, i64 12, !dbg !2591
  %147 = load float, ptr %146, align 4, !dbg !2591
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef %141, float noundef %143, float noundef %145, float noundef %147) #20, !dbg !2592
  %148 = getelementptr inbounds nuw i8, ptr %22, i64 16, !dbg !2593
  %149 = load float, ptr %17, align 4, !dbg !2594
  %150 = load float, ptr %142, align 4, !dbg !2595
  %151 = load float, ptr %144, align 4, !dbg !2596
  %152 = load float, ptr %146, align 4, !dbg !2597
  call void @Vec4_Set(ptr noundef nonnull %148, float noundef %149, float noundef %150, float noundef %151, float noundef %152) #20, !dbg !2598
  %153 = getelementptr inbounds nuw i8, ptr %22, i64 32, !dbg !2599
  %154 = load float, ptr %17, align 4, !dbg !2600
  %155 = load float, ptr %142, align 4, !dbg !2601
  %156 = load float, ptr %144, align 4, !dbg !2602
  %157 = load float, ptr %146, align 4, !dbg !2603
  call void @Vec4_Set(ptr noundef nonnull %153, float noundef %154, float noundef %155, float noundef %156, float noundef %157) #20, !dbg !2604
  %158 = getelementptr inbounds nuw i8, ptr %22, i64 48, !dbg !2605
  %159 = load float, ptr %17, align 4, !dbg !2606
  %160 = load float, ptr %142, align 4, !dbg !2607
  %161 = load float, ptr %144, align 4, !dbg !2608
  %162 = load float, ptr %146, align 4, !dbg !2609
  call void @Vec4_Set(ptr noundef nonnull %158, float noundef %159, float noundef %160, float noundef %161, float noundef %162) #20, !dbg !2610
    #dbg_value(i64 0, !2390, !DIExpression(), !2406)
  call void @Mtx_MulVec4(ptr noundef nonnull %20, ptr noundef nonnull %24, ptr noundef nonnull %20) #20, !dbg !2611
  call void @Vec3_Add(ptr noundef nonnull %20, ptr noundef nonnull %20, ptr noundef nonnull %25) #20, !dbg !2614
  %163 = getelementptr inbounds nuw i8, ptr %20, i64 12, !dbg !2615
  store float 1.000000e+00, ptr %163, align 4, !dbg !2616
    #dbg_value(i64 1, !2390, !DIExpression(), !2406)
  call void @Mtx_MulVec4(ptr noundef nonnull %135, ptr noundef nonnull %24, ptr noundef nonnull %135) #20, !dbg !2611
  call void @Vec3_Add(ptr noundef nonnull %135, ptr noundef nonnull %135, ptr noundef nonnull %25) #20, !dbg !2614
  %164 = getelementptr inbounds nuw i8, ptr %20, i64 28, !dbg !2615
  store float 1.000000e+00, ptr %164, align 4, !dbg !2617
    #dbg_value(i64 2, !2390, !DIExpression(), !2406)
  call void @Mtx_MulVec4(ptr noundef nonnull %136, ptr noundef nonnull %24, ptr noundef nonnull %136) #20, !dbg !2611
  call void @Vec3_Add(ptr noundef nonnull %136, ptr noundef nonnull %136, ptr noundef nonnull %25) #20, !dbg !2614
  %165 = getelementptr inbounds nuw i8, ptr %20, i64 44, !dbg !2615
  store float 1.000000e+00, ptr %165, align 4, !dbg !2618
    #dbg_value(i64 3, !2390, !DIExpression(), !2406)
  call void @Mtx_MulVec4(ptr noundef nonnull %137, ptr noundef nonnull %24, ptr noundef nonnull %137) #20, !dbg !2611
  call void @Vec3_Add(ptr noundef nonnull %137, ptr noundef nonnull %137, ptr noundef nonnull %25) #20, !dbg !2614
  %166 = getelementptr inbounds nuw i8, ptr %20, i64 60, !dbg !2615
  store float 1.000000e+00, ptr %166, align 4, !dbg !2619
    #dbg_value(i64 4, !2390, !DIExpression(), !2406)
    #dbg_value(i32 0, !2386, !DIExpression(), !2406)
  %167 = load i32, ptr %111, align 4, !dbg !2620
  %168 = and i32 %167, 16, !dbg !2621
  %169 = icmp eq i32 %168, 0, !dbg !2622
  br i1 %169, label %226, label %170, !dbg !2623

170:                                              ; preds = %120
  %171 = getelementptr inbounds nuw i8, ptr %3, i64 13, !dbg !2624
  %172 = load i8, ptr %171, align 1, !dbg !2625
  %173 = sext i8 %172 to i32, !dbg !2626
    #dbg_value(i32 %173, !2391, !DIExpression(), !2627)
  %174 = getelementptr inbounds nuw i8, ptr %3, i64 14, !dbg !2628
  %175 = load i8, ptr %174, align 2, !dbg !2629
  %176 = sext i8 %175 to i32, !dbg !2630
    #dbg_value(i32 %176, !2394, !DIExpression(), !2627)
  %177 = getelementptr inbounds nuw i8, ptr %3, i64 15, !dbg !2631
  %178 = load i8, ptr %177, align 1, !dbg !2632
  %179 = sext i8 %178 to i32, !dbg !2633
    #dbg_value(i32 %179, !2395, !DIExpression(), !2627)
  %180 = add nsw i32 %176, %173, !dbg !2634
  %181 = icmp eq i32 %180, 0, !dbg !2636
  br i1 %181, label %186, label %182, !dbg !2637

182:                                              ; preds = %170
  %183 = ashr i32 %5, 1, !dbg !2638
  %184 = srem i32 %183, %180, !dbg !2639
  %185 = icmp slt i32 %184, %173, !dbg !2640
  br i1 %185, label %186, label %301, !dbg !2641

186:                                              ; preds = %182, %170
  %187 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2642
  %188 = load i8, ptr %187, align 4, !dbg !2642
    #dbg_value(i8 %188, !2643, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2649)
    #dbg_value(i32 0, !2648, !DIExpression(), !2649)
  %189 = icmp ult i8 %188, 4, !dbg !2651
  br i1 %189, label %190, label %194, !dbg !2651

190:                                              ; preds = %186
  %191 = zext nneg i8 %188 to i64, !dbg !2651
  %192 = getelementptr inbounds nuw i32, ptr @switch.table.EftSprAnim_GetGridCells, i64 %191, !dbg !2651
  %193 = load i32, ptr %192, align 4, !dbg !2651
  br label %194, !dbg !2651

194:                                              ; preds = %190, %186
  %195 = phi i32 [ 0, %186 ], [ %193, %190 ], !dbg !2649
    #dbg_value(i32 %195, !2648, !DIExpression(), !2649)
    #dbg_value(i32 %195, !2396, !DIExpression(), !2627)
  %196 = and i32 %167, 32, !dbg !2652
  %197 = icmp eq i32 %196, 0, !dbg !2654
  br i1 %197, label %198, label %203, !dbg !2655

198:                                              ; preds = %194
  %199 = icmp eq i8 %178, 0, !dbg !2656
  br i1 %199, label %207, label %200, !dbg !2658

200:                                              ; preds = %198
  %201 = ashr i32 %5, 1, !dbg !2659
  %202 = sdiv i32 %201, %179, !dbg !2661
    #dbg_value(i32 %205, !2386, !DIExpression(), !2406)
  br label %203, !dbg !2662

203:                                              ; preds = %194, %200
  %204 = phi i32 [ %202, %200 ], [ %10, %194 ]
  %205 = srem i32 %204, %195, !dbg !2663
  %206 = sext i32 %205 to i64, !dbg !2664
  br label %207, !dbg !2674

207:                                              ; preds = %203, %198
  %208 = phi i64 [ 0, %198 ], [ %206, %203 ], !dbg !2406
    #dbg_value(i64 %208, !2386, !DIExpression(), !2406)
    #dbg_value(ptr %21, !2670, !DIExpression(), !2675)
    #dbg_value(i8 %188, !2671, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2675)
    #dbg_value(i64 %208, !2672, !DIExpression(), !2675)
  %209 = icmp ult i8 %188, 4, !dbg !2674
  br i1 %209, label %210, label %251, !dbg !2674

210:                                              ; preds = %207
  %211 = zext nneg i8 %188 to i64, !dbg !2674
  %212 = getelementptr inbounds nuw ptr, ptr @switch.table.EftSprAnim_SetGridUv, i64 %211, !dbg !2674
  %213 = load ptr, ptr %212, align 8, !dbg !2674
  %214 = getelementptr inbounds [4 x float], ptr %213, i64 %208, !dbg !2664
  %215 = load float, ptr %214, align 16, !dbg !2664
  store float %215, ptr %21, align 16, !dbg !2664, !DIAssignID !2676
    #dbg_assign(float %215, !2361, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2676, ptr %21, !DIExpression(), !2406)
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 4, !dbg !2664
  %217 = load float, ptr %216, align 4, !dbg !2664
  %218 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !2664
  store float %217, ptr %218, align 4, !dbg !2664, !DIAssignID !2677
    #dbg_assign(float %217, !2361, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2677, ptr %218, !DIExpression(), !2406)
  %219 = getelementptr inbounds nuw i8, ptr %214, i64 8, !dbg !2664
  %220 = load float, ptr %219, align 8, !dbg !2664
  store float %220, ptr %138, align 16, !dbg !2664, !DIAssignID !2678
    #dbg_assign(float %220, !2361, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2678, ptr %138, !DIExpression(), !2406)
  %221 = getelementptr inbounds nuw i8, ptr %21, i64 20, !dbg !2664
  store float %217, ptr %221, align 4, !dbg !2664, !DIAssignID !2679
    #dbg_assign(float %217, !2361, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2679, ptr %221, !DIExpression(), !2406)
  store float %215, ptr %139, align 16, !dbg !2664, !DIAssignID !2680
    #dbg_assign(float %215, !2361, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2680, ptr %139, !DIExpression(), !2406)
  %222 = getelementptr inbounds nuw i8, ptr %214, i64 12, !dbg !2664
  %223 = load float, ptr %222, align 4, !dbg !2664
  %224 = getelementptr inbounds nuw i8, ptr %21, i64 36, !dbg !2664
  store float %223, ptr %224, align 4, !dbg !2664, !DIAssignID !2681
    #dbg_assign(float %223, !2361, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2681, ptr %224, !DIExpression(), !2406)
  store float %220, ptr %140, align 16, !dbg !2664, !DIAssignID !2682
    #dbg_assign(float %220, !2361, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2682, ptr %140, !DIExpression(), !2406)
  %225 = getelementptr inbounds nuw i8, ptr %21, i64 52, !dbg !2664
  store float %223, ptr %225, align 4, !dbg !2664, !DIAssignID !2683
    #dbg_assign(float %223, !2361, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2683, ptr %225, !DIExpression(), !2406)
  br label %251, !dbg !2684

226:                                              ; preds = %120
  %227 = and i32 %167, 128, !dbg !2685
  %228 = icmp eq i32 %227, 0, !dbg !2686
  br i1 %228, label %251, label %229, !dbg !2687

229:                                              ; preds = %226
  %230 = getelementptr inbounds nuw i8, ptr %3, i64 15, !dbg !2688
  %231 = load i8, ptr %230, align 1, !dbg !2689
    #dbg_value(i8 %231, !2397, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2690)
  %232 = icmp sgt i8 %231, 0, !dbg !2691
  br i1 %232, label %233, label %251, !dbg !2692

233:                                              ; preds = %229
  %234 = zext nneg i8 %231 to i32, !dbg !2693
    #dbg_value(i32 %234, !2397, !DIExpression(), !2690)
  %235 = getelementptr inbounds nuw i8, ptr %3, i64 13, !dbg !2694
  %236 = load i8, ptr %235, align 1, !dbg !2694
  %237 = sext i8 %236 to i32, !dbg !2695
  %238 = srem i32 %10, %234, !dbg !2696
  %239 = add nsw i32 %238, %237, !dbg !2697
    #dbg_value(i32 %239, !2400, !DIExpression(), !2698)
  %240 = getelementptr inbounds nuw i8, ptr %3, i64 14, !dbg !2699
  %241 = load i8, ptr %240, align 2, !dbg !2699
  %242 = sext i8 %241 to i32, !dbg !2700
  %243 = srem i32 %11, %234, !dbg !2701
    #dbg_value(i32 poison, !2403, !DIExpression(), !2698)
  %244 = add nsw i32 %239, %242, !dbg !2702
  %245 = add nsw i32 %244, %243, !dbg !2703
  %246 = icmp eq i32 %245, 0, !dbg !2705
  br i1 %246, label %251, label %247, !dbg !2706

247:                                              ; preds = %233
  %248 = ashr i32 %4, 1, !dbg !2707
  %249 = srem i32 %248, %245, !dbg !2708
  %250 = icmp slt i32 %249, %239, !dbg !2709
  br i1 %250, label %251, label %301, !dbg !2710

251:                                              ; preds = %207, %210, %233, %247, %229, %226
  %252 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %26, ptr noundef nonnull %25) #20, !dbg !2711
  %253 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !2712
  %254 = load i32, ptr %253, align 4, !dbg !2712
  %255 = ashr i32 %254, 8, !dbg !2713
    #dbg_value(i32 %255, !2387, !DIExpression(), !2406)
  %256 = icmp eq i32 %9, 2, !dbg !2714
  %257 = select i1 %256, i32 4095, i32 %255, !dbg !2716
    #dbg_value(i32 %257, !2387, !DIExpression(), !2406)
  %258 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !2717
  %259 = load i8, ptr %258, align 2, !dbg !2718
  %260 = zext i8 %259 to i32, !dbg !2719
    #dbg_value(i32 %260, !2388, !DIExpression(), !2406)
    #dbg_value(i32 %260, !2389, !DIExpression(), !2406)
  %261 = icmp ugt i8 %259, 1, !dbg !2720
  %262 = add nsw i32 %260, -2
  %263 = select i1 %261, i32 %262, i32 %260, !dbg !2722
    #dbg_value(i32 %263, !2389, !DIExpression(), !2406)
  %264 = icmp slt i32 %257, 0, !dbg !2723
  br i1 %264, label %265, label %267, !dbg !2725

265:                                              ; preds = %251
  %266 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2726
    #dbg_value(ptr addrspace(271) %276, !2377, !DIExpression(), !2406)
  br label %274, !dbg !2728

267:                                              ; preds = %251
  %268 = icmp samesign ugt i32 %257, 4095, !dbg !2729
  %269 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2731
    #dbg_value(ptr addrspace(271) %276, !2377, !DIExpression(), !2406)
    #dbg_value(ptr addrspace(271) %276, !2377, !DIExpression(), !2406)
  br i1 %268, label %270, label %272, !dbg !2732

270:                                              ; preds = %267
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 65520, !dbg !2733
  br label %274, !dbg !2735

272:                                              ; preds = %267
  %273 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %269, i32 %257, !dbg !2736
  br label %274

274:                                              ; preds = %270, %272, %265
  %275 = phi ptr addrspace(271) [ %271, %270 ], [ %273, %272 ], [ %266, %265 ]
  %276 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %275, i32 %263, !dbg !2738
    #dbg_value(ptr addrspace(271) %276, !2377, !DIExpression(), !2406)
  %277 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2739
    #dbg_value(ptr addrspace(271) %277, !2376, !DIExpression(), !2406)
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 64, !dbg !2740
  store ptr addrspace(271) %278, ptr @gOtCur, align 4, !dbg !2741
  store i32 536870915, ptr addrspace(271) %277, align 8, !dbg !2742
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 8, !dbg !2743
  store i32 268435456, ptr addrspace(271) %279, align 8, !dbg !2744
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 12, !dbg !2745
  store i32 1342177283, ptr addrspace(271) %280, align 4, !dbg !2746
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 16, !dbg !2747
  store i64 1152921504606879746, ptr addrspace(271) %281, align 8, !dbg !2748
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 24, !dbg !2749
  store i64 14, ptr addrspace(271) %282, align 8, !dbg !2750
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 40, !dbg !2751
  store i64 8, ptr addrspace(271) %283, align 8, !dbg !2752
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 56, !dbg !2753
  store i64 9, ptr addrspace(271) %284, align 8, !dbg !2754
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 4, !dbg !2755
  store i32 0, ptr addrspace(271) %285, align 4, !dbg !2756
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 32, !dbg !2757
  store i64 0, ptr addrspace(271) %286, align 8, !dbg !2758
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 48, !dbg !2759
  store i64 0, ptr addrspace(271) %287, align 8, !dbg !2760
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 4, !dbg !2761
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !2761
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 4, !dbg !2762
  store ptr addrspace(271) %277, ptr addrspace(271) %290, align 4, !dbg !2763
  store ptr addrspace(271) %277, ptr addrspace(271) %288, align 4, !dbg !2764
  %291 = load i32, ptr %111, align 4, !dbg !2765
  %292 = and i32 %291, 8, !dbg !2767
  %293 = icmp eq i32 %292, 0, !dbg !2768
  %294 = load i8, ptr %3, align 4, !dbg !2769
  %295 = zext i8 %294 to i64, !dbg !2769
  %296 = getelementptr inbounds nuw %struct.EftAeTex, ptr %6, i64 %295, !dbg !2769
  %297 = load i64, ptr %296, align 8, !dbg !2769
  br i1 %293, label %299, label %298, !dbg !2770

298:                                              ; preds = %274
  call void @EftSprAnim_DrawQuadSubdiv(i64 noundef %297, ptr noundef nonnull %20, ptr noundef nonnull %21, ptr noundef nonnull %22, i32 noundef %260, i32 noundef %257, i32 noundef %9) #21, !dbg !2771
  br label %301, !dbg !2773

299:                                              ; preds = %274
    #dbg_assign(i1 poison, !2774, !DIExpression(), !2404, ptr %13, !DIExpression(), !2796)
    #dbg_value(i64 %297, !2779, !DIExpression(), !2796)
    #dbg_value(ptr %20, !2780, !DIExpression(), !2796)
    #dbg_value(ptr %21, !2781, !DIExpression(), !2796)
    #dbg_value(ptr %22, !2782, !DIExpression(), !2796)
    #dbg_value(i32 %260, !2783, !DIExpression(), !2796)
    #dbg_value(i32 %257, !2784, !DIExpression(), !2796)
    #dbg_value(i32 %9, !2785, !DIExpression(), !2796)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #22, !dbg !2799
  %300 = call ptr @memset(ptr noundef nonnull %13, i32 noundef 0, i32 noundef 432) #20, !dbg !2800
    #dbg_value(i64 0, !2786, !DIExpression(), !2796)
  call void @ClipVtx_SetArray(ptr noundef nonnull %13, ptr noundef nonnull %20, ptr noundef nonnull %21, ptr noundef nonnull %22, i32 noundef 3) #20, !dbg !2801
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %13, i32 noundef %260, i32 noundef %257, i64 noundef %297, i32 noundef %9) #21, !dbg !2804
    #dbg_value(i64 1, !2786, !DIExpression(), !2796)
  call void @ClipVtx_SetArray(ptr noundef nonnull %13, ptr noundef nonnull %135, ptr noundef nonnull %138, ptr noundef nonnull %148, i32 noundef 3) #20, !dbg !2801
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %13, i32 noundef %260, i32 noundef %257, i64 noundef %297, i32 noundef %9) #21, !dbg !2804
    #dbg_value(i64 2, !2786, !DIExpression(), !2796)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #22, !dbg !2805
  br label %301

301:                                              ; preds = %45, %12, %247, %298, %299, %182
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #22, !dbg !2806
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #22, !dbg !2806
  ret void, !dbg !2807
}

; Function Attrs: noimplicitfloat
declare !dbg !2808 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2809 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftSprAnim_Jitter(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #10 !dbg !2810 {
    #dbg_value(ptr %0, !2814, !DIExpression(), !2823)
    #dbg_value(ptr %1, !2815, !DIExpression(), !2823)
    #dbg_value(i32 %2, !2816, !DIExpression(), !2823)
    #dbg_value(i32 %3, !2817, !DIExpression(), !2823)
    #dbg_value(i32 %4, !2818, !DIExpression(), !2823)
    #dbg_value(i32 0, !2819, !DIExpression(), !2823)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 10, !dbg !2824
  %7 = load i16, ptr %6, align 2, !dbg !2824
  %8 = icmp sgt i16 %7, 0, !dbg !2826
  br i1 %8, label %9, label %13, !dbg !2827

9:                                                ; preds = %5
  %10 = zext nneg i16 %7 to i32, !dbg !2828
  %11 = srem i32 %2, %10, !dbg !2829
  %12 = icmp eq i32 %11, 0, !dbg !2831
    #dbg_value(i1 %12, !2819, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2823)
  br label %13, !dbg !2832

13:                                               ; preds = %9, %5
  %14 = phi i1 [ %12, %9 ], [ false, %5 ], !dbg !2823
    #dbg_value(i32 poison, !2819, !DIExpression(), !2823)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2833
  %16 = load i32, ptr %15, align 4, !dbg !2833
  %17 = and i32 %16, 256, !dbg !2834
  %18 = icmp eq i32 %17, 0, !dbg !2835
  br i1 %18, label %35, label %19, !dbg !2836

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2837
  %21 = load i16, ptr %20, align 4, !dbg !2837
  %22 = icmp sgt i16 %21, 0, !dbg !2838
  %23 = and i1 %14, %22, !dbg !2839
  br i1 %23, label %24, label %35, !dbg !2839

24:                                               ; preds = %19
  %25 = zext nneg i16 %21 to i32, !dbg !2840
  %26 = srem i32 %3, %25, !dbg !2841
  %27 = sitofp i32 %26 to float, !dbg !2842
  %28 = fmul float %27, 0x3F50624DC0000000, !dbg !2843
    #dbg_value(float %28, !2820, !DIExpression(), !2844)
  %29 = load float, ptr %0, align 4, !dbg !2845
  %30 = fadd float %29, %28, !dbg !2846
  store float %30, ptr %0, align 4, !dbg !2847
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2848
  %32 = load float, ptr %31, align 4, !dbg !2849
  %33 = fadd float %28, %32, !dbg !2850
  store float %33, ptr %31, align 4, !dbg !2851
  %34 = load i32, ptr %15, align 4, !dbg !2852
  br label %35, !dbg !2854

35:                                               ; preds = %24, %19, %13
  %36 = phi i32 [ %34, %24 ], [ %16, %19 ], [ %16, %13 ], !dbg !2852
  %37 = and i32 %36, 512, !dbg !2855
  %38 = icmp eq i32 %37, 0, !dbg !2856
  br i1 %38, label %52, label %39, !dbg !2857

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2858
  %41 = load i16, ptr %40, align 4, !dbg !2858
  %42 = icmp sgt i16 %41, 0, !dbg !2859
  %43 = and i1 %14, %42, !dbg !2860
  br i1 %43, label %44, label %52, !dbg !2860

44:                                               ; preds = %39
  %45 = zext nneg i16 %41 to i32, !dbg !2861
  %46 = srem i32 %3, %45, !dbg !2862
  %47 = sitofp i32 %46 to float, !dbg !2864
  %48 = fmul float %47, 0x3F50624DC0000000, !dbg !2865
  %49 = load float, ptr %0, align 4, !dbg !2866
  %50 = fadd float %49, %48, !dbg !2867
  store float %50, ptr %0, align 4, !dbg !2868
  %51 = load i32, ptr %15, align 4, !dbg !2869
  br label %52, !dbg !2871

52:                                               ; preds = %44, %39, %35
  %53 = phi i32 [ %51, %44 ], [ %36, %39 ], [ %36, %35 ], !dbg !2869
  %54 = and i32 %53, 1024, !dbg !2872
  %55 = icmp eq i32 %54, 0, !dbg !2873
  br i1 %55, label %69, label %56, !dbg !2874

56:                                               ; preds = %52
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 30, !dbg !2875
  %58 = load i16, ptr %57, align 2, !dbg !2875
  %59 = icmp sgt i16 %58, 0, !dbg !2876
  %60 = and i1 %14, %59, !dbg !2877
  br i1 %60, label %61, label %69, !dbg !2877

61:                                               ; preds = %56
  %62 = zext nneg i16 %58 to i32, !dbg !2878
  %63 = srem i32 %4, %62, !dbg !2879
  %64 = sitofp i32 %63 to float, !dbg !2881
  %65 = fmul float %64, 0x3F50624DC0000000, !dbg !2882
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2883
  %67 = load float, ptr %66, align 4, !dbg !2884
  %68 = fadd float %67, %65, !dbg !2885
  store float %68, ptr %66, align 4, !dbg !2886
  br label %69, !dbg !2887

69:                                               ; preds = %61, %56, %52
  ret void, !dbg !2888
}

; Function Attrs: noimplicitfloat
declare !dbg !2889 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2892 dso_local void @Mtx_RotateXYZ(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 17) i32 @EftSprAnim_GetGridCells(i32 noundef %0) local_unnamed_addr #0 !dbg !2644 {
    #dbg_value(i32 %0, !2643, !DIExpression(), !2893)
    #dbg_value(i32 0, !2648, !DIExpression(), !2893)
  %2 = icmp ult i32 %0, 4, !dbg !2894
  br i1 %2, label %3, label %7, !dbg !2894

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !2894
  %5 = getelementptr inbounds nuw i32, ptr @switch.table.EftSprAnim_GetGridCells, i64 %4, !dbg !2894
  %6 = load i32, ptr %5, align 4, !dbg !2894
  br label %7, !dbg !2894

7:                                                ; preds = %3, %1
  %8 = phi i32 [ 0, %1 ], [ %6, %3 ], !dbg !2893
    #dbg_value(i32 %8, !2648, !DIExpression(), !2893)
  ret i32 %8, !dbg !2895
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftSprAnim_SetGridUv(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #15 !dbg !2666 {
    #dbg_value(ptr %0, !2670, !DIExpression(), !2896)
    #dbg_value(i32 %1, !2671, !DIExpression(), !2896)
    #dbg_value(i32 %2, !2672, !DIExpression(), !2896)
  %4 = icmp ult i32 %1, 4, !dbg !2897
  br i1 %4, label %5, label %29, !dbg !2897

5:                                                ; preds = %3
  %6 = zext nneg i32 %1 to i64, !dbg !2897
  %7 = getelementptr inbounds nuw ptr, ptr @switch.table.EftSprAnim_SetGridUv, i64 %6, !dbg !2897
  %8 = load ptr, ptr %7, align 8, !dbg !2897
  %9 = sext i32 %2 to i64, !dbg !2898
  %10 = getelementptr inbounds [4 x float], ptr %8, i64 %9, !dbg !2898
  %11 = load float, ptr %10, align 16, !dbg !2898
  store float %11, ptr %0, align 4, !dbg !2898
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !2898
  %13 = load float, ptr %12, align 4, !dbg !2898
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2898
  store float %13, ptr %14, align 4, !dbg !2898
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2898
  %16 = load float, ptr %15, align 8, !dbg !2898
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2898
  store float %16, ptr %17, align 4, !dbg !2898
  %18 = load float, ptr %12, align 4, !dbg !2898
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2898
  store float %18, ptr %19, align 4, !dbg !2898
  %20 = load float, ptr %10, align 16, !dbg !2898
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2898
  store float %20, ptr %21, align 4, !dbg !2898
  %22 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !2898
  %23 = load float, ptr %22, align 4, !dbg !2898
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2898
  store float %23, ptr %24, align 4, !dbg !2898
  %25 = load float, ptr %15, align 8, !dbg !2898
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2898
  store float %25, ptr %26, align 4, !dbg !2898
  %27 = load float, ptr %22, align 4, !dbg !2898
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2898
  store float %27, ptr %28, align 4, !dbg !2898
  br label %29, !dbg !2899

29:                                               ; preds = %3, %5
  ret void, !dbg !2899
}

; Function Attrs: noimplicitfloat
declare !dbg !2900 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_DrawQuadSubdiv(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #1 !dbg !2904 {
  %8 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2924
    #dbg_assign(i1 poison, !2913, !DIExpression(), !2924, ptr %8, !DIExpression(), !2925)
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2926
    #dbg_assign(i1 poison, !2914, !DIExpression(), !2926, ptr %9, !DIExpression(), !2925)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2927
    #dbg_assign(i1 poison, !2915, !DIExpression(), !2927, ptr %10, !DIExpression(), !2925)
  %11 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2928
    #dbg_assign(i1 poison, !2916, !DIExpression(), !2928, ptr %11, !DIExpression(), !2925)
  %12 = alloca [15 x %struct.EftAeClipVtx], align 16, !DIAssignID !2929
    #dbg_assign(i1 poison, !2917, !DIExpression(), !2929, ptr %12, !DIExpression(), !2925)
    #dbg_value(i64 %0, !2906, !DIExpression(), !2925)
    #dbg_value(ptr %1, !2907, !DIExpression(), !2925)
    #dbg_value(ptr %2, !2908, !DIExpression(), !2925)
    #dbg_value(ptr %3, !2909, !DIExpression(), !2925)
    #dbg_value(i32 %4, !2910, !DIExpression(), !2925)
    #dbg_value(i32 %5, !2911, !DIExpression(), !2925)
    #dbg_value(i32 %6, !2912, !DIExpression(), !2925)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #22, !dbg !2930
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #22, !dbg !2931
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #22, !dbg !2932
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #22, !dbg !2933
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #22, !dbg !2934
  %13 = load float, ptr %1, align 4, !dbg !2935
  store float %13, ptr %8, align 16, !dbg !2936, !DIAssignID !2937
    #dbg_assign(float %13, !2913, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2937, ptr %8, !DIExpression(), !2925)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2938
  %15 = load float, ptr %14, align 4, !dbg !2939
  %16 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2940
  store float %15, ptr %16, align 4, !dbg !2941, !DIAssignID !2942
    #dbg_assign(float %15, !2913, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2942, ptr %16, !DIExpression(), !2925)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2943
  %18 = load float, ptr %17, align 4, !dbg !2944
  %19 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2945
  store float %18, ptr %19, align 8, !dbg !2946, !DIAssignID !2947
    #dbg_assign(float %18, !2913, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2947, ptr %19, !DIExpression(), !2925)
  %20 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !2948
  store float 1.000000e+00, ptr %20, align 4, !dbg !2949, !DIAssignID !2950
    #dbg_assign(float 1.000000e+00, !2913, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2950, ptr %20, !DIExpression(), !2925)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2951
  %22 = load float, ptr %21, align 4, !dbg !2952
  %23 = fadd float %13, %22, !dbg !2953
  %24 = fmul float %23, 5.000000e-01, !dbg !2954
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !2955
  store float %24, ptr %25, align 16, !dbg !2956, !DIAssignID !2957
    #dbg_assign(float %24, !2913, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2957, ptr %25, !DIExpression(), !2925)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2958
  %27 = load float, ptr %26, align 4, !dbg !2958
  %28 = fadd float %15, %27, !dbg !2959
  %29 = fmul float %28, 5.000000e-01, !dbg !2960
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !2961
  store float %29, ptr %30, align 4, !dbg !2962, !DIAssignID !2963
    #dbg_assign(float %29, !2913, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2963, ptr %30, !DIExpression(), !2925)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2964
  %32 = load float, ptr %31, align 4, !dbg !2964
  %33 = fadd float %18, %32, !dbg !2965
  %34 = fmul float %33, 5.000000e-01, !dbg !2966
  %35 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !2967
  store float %34, ptr %35, align 8, !dbg !2968, !DIAssignID !2969
    #dbg_assign(float %34, !2913, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2969, ptr %35, !DIExpression(), !2925)
  %36 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !2970
  store float 1.000000e+00, ptr %36, align 4, !dbg !2971, !DIAssignID !2972
    #dbg_assign(float 1.000000e+00, !2913, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2972, ptr %36, !DIExpression(), !2925)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2973
  %38 = load float, ptr %37, align 4, !dbg !2974
  %39 = fadd float %13, %38, !dbg !2975
  %40 = fmul float %39, 5.000000e-01, !dbg !2976
  %41 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2977
  store float %40, ptr %41, align 16, !dbg !2978, !DIAssignID !2979
    #dbg_assign(float %40, !2913, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2979, ptr %41, !DIExpression(), !2925)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2980
  %43 = load float, ptr %42, align 4, !dbg !2980
  %44 = fadd float %15, %43, !dbg !2981
  %45 = fmul float %44, 5.000000e-01, !dbg !2982
  %46 = getelementptr inbounds nuw i8, ptr %8, i64 36, !dbg !2983
  store float %45, ptr %46, align 4, !dbg !2984, !DIAssignID !2985
    #dbg_assign(float %45, !2913, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2985, ptr %46, !DIExpression(), !2925)
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2986
  %48 = load float, ptr %47, align 4, !dbg !2986
  %49 = fadd float %18, %48, !dbg !2987
  %50 = fmul float %49, 5.000000e-01, !dbg !2988
  %51 = getelementptr inbounds nuw i8, ptr %8, i64 40, !dbg !2989
  store float %50, ptr %51, align 8, !dbg !2990, !DIAssignID !2991
    #dbg_assign(float %50, !2913, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2991, ptr %51, !DIExpression(), !2925)
  %52 = getelementptr inbounds nuw i8, ptr %8, i64 44, !dbg !2992
  store float 1.000000e+00, ptr %52, align 4, !dbg !2993, !DIAssignID !2994
    #dbg_assign(float 1.000000e+00, !2913, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2994, ptr %52, !DIExpression(), !2925)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2995
  %54 = load float, ptr %53, align 4, !dbg !2996
  %55 = fadd float %13, %54, !dbg !2997
  %56 = fmul float %55, 5.000000e-01, !dbg !2998
  %57 = getelementptr inbounds nuw i8, ptr %8, i64 48, !dbg !2999
  store float %56, ptr %57, align 16, !dbg !3000, !DIAssignID !3001
    #dbg_assign(float %56, !2913, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3001, ptr %57, !DIExpression(), !2925)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3002
  %59 = load float, ptr %58, align 4, !dbg !3002
  %60 = fadd float %15, %59, !dbg !3003
  %61 = fmul float %60, 5.000000e-01, !dbg !3004
  %62 = getelementptr inbounds nuw i8, ptr %8, i64 52, !dbg !3005
  store float %61, ptr %62, align 4, !dbg !3006, !DIAssignID !3007
    #dbg_assign(float %61, !2913, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3007, ptr %62, !DIExpression(), !2925)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3008
  %64 = load float, ptr %63, align 4, !dbg !3008
  %65 = fadd float %18, %64, !dbg !3009
  %66 = fmul float %65, 5.000000e-01, !dbg !3010
  %67 = getelementptr inbounds nuw i8, ptr %8, i64 56, !dbg !3011
  store float %66, ptr %67, align 8, !dbg !3012, !DIAssignID !3013
    #dbg_assign(float %66, !2913, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3013, ptr %67, !DIExpression(), !2925)
  %68 = getelementptr inbounds nuw i8, ptr %8, i64 60, !dbg !3014
  store float 1.000000e+00, ptr %68, align 4, !dbg !3015, !DIAssignID !3016
    #dbg_assign(float 1.000000e+00, !2913, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3016, ptr %68, !DIExpression(), !2925)
  store float 0.000000e+00, ptr %11, align 16, !dbg !3017, !DIAssignID !3018
    #dbg_assign(float 0.000000e+00, !2916, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3018, ptr %11, !DIExpression(), !2925)
  %69 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3019
  store float 0.000000e+00, ptr %69, align 4, !dbg !3020, !DIAssignID !3021
    #dbg_assign(float 0.000000e+00, !2916, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3021, ptr %69, !DIExpression(), !2925)
  %70 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !3022
  store float 0.000000e+00, ptr %70, align 8, !dbg !3023, !DIAssignID !3024
    #dbg_assign(float 0.000000e+00, !2916, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3024, ptr %70, !DIExpression(), !2925)
  %71 = fsub float %24, %13, !dbg !3025
  %72 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !3026
  store float %71, ptr %72, align 16, !dbg !3027, !DIAssignID !3028
    #dbg_assign(float %71, !2916, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3028, ptr %72, !DIExpression(), !2925)
  %73 = fsub float %29, %15, !dbg !3029
  %74 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !3030
  store float %73, ptr %74, align 4, !dbg !3031, !DIAssignID !3032
    #dbg_assign(float %73, !2916, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3032, ptr %74, !DIExpression(), !2925)
  %75 = fsub float %34, %18, !dbg !3033
  %76 = getelementptr inbounds nuw i8, ptr %11, i64 24, !dbg !3034
  store float %75, ptr %76, align 8, !dbg !3035, !DIAssignID !3036
    #dbg_assign(float %75, !2916, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3036, ptr %76, !DIExpression(), !2925)
  %77 = fsub float %40, %13, !dbg !3037
  %78 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !3038
  store float %77, ptr %78, align 16, !dbg !3039, !DIAssignID !3040
    #dbg_assign(float %77, !2916, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3040, ptr %78, !DIExpression(), !2925)
  %79 = fsub float %45, %15, !dbg !3041
  %80 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !3042
  store float %79, ptr %80, align 4, !dbg !3043, !DIAssignID !3044
    #dbg_assign(float %79, !2916, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3044, ptr %80, !DIExpression(), !2925)
  %81 = fsub float %50, %18, !dbg !3045
  %82 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !3046
  store float %81, ptr %82, align 8, !dbg !3047, !DIAssignID !3048
    #dbg_assign(float %81, !2916, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3048, ptr %82, !DIExpression(), !2925)
  %83 = fsub float %56, %13, !dbg !3049
  %84 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !3050
  store float %83, ptr %84, align 16, !dbg !3051, !DIAssignID !3052
    #dbg_assign(float %83, !2916, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3052, ptr %84, !DIExpression(), !2925)
  %85 = fsub float %61, %15, !dbg !3053
  %86 = getelementptr inbounds nuw i8, ptr %11, i64 52, !dbg !3054
  store float %85, ptr %86, align 4, !dbg !3055, !DIAssignID !3056
    #dbg_assign(float %85, !2916, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3056, ptr %86, !DIExpression(), !2925)
  %87 = fsub float %66, %18, !dbg !3057
  %88 = getelementptr inbounds nuw i8, ptr %11, i64 56, !dbg !3058
  store float %87, ptr %88, align 8, !dbg !3059, !DIAssignID !3060
    #dbg_assign(float %87, !2916, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3060, ptr %88, !DIExpression(), !2925)
    #dbg_value(i32 0, !2921, !DIExpression(), !2925)
  %89 = getelementptr inbounds nuw i8, ptr %9, i64 12
  %90 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %91 = getelementptr inbounds nuw i8, ptr %10, i64 12
  %92 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %93 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %94 = getelementptr inbounds nuw i8, ptr %9, i64 28
  %95 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %96 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %97 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %98 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %99 = getelementptr inbounds nuw i8, ptr %9, i64 44
  %100 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %101 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %102 = getelementptr inbounds nuw i8, ptr %9, i64 48
  %103 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %104 = getelementptr inbounds nuw i8, ptr %9, i64 60
  %105 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %106 = getelementptr inbounds nuw i8, ptr %10, i64 60
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 16
  br label %108, !dbg !3061

108:                                              ; preds = %7, %108
  %109 = phi i64 [ 0, %7 ], [ %127, %108 ]
    #dbg_value(i64 %109, !2921, !DIExpression(), !2925)
  %110 = getelementptr inbounds nuw %struct.Vec4, ptr %11, i64 %109
    #dbg_value(i32 0, !2922, !DIExpression(), !2925)
  %111 = getelementptr inbounds nuw [4 x i32], ptr @gEftSprSubdivCorner, i64 %109
    #dbg_value(i64 0, !2922, !DIExpression(), !2925)
  call void @Vec3_Add(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef nonnull %110) #20, !dbg !3062
  %112 = load i32, ptr %111, align 16, !dbg !3067
  %113 = sext i32 %112 to i64, !dbg !3068
  %114 = getelementptr inbounds %struct.Vec4, ptr %2, i64 %113, !dbg !3068
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef %114) #20, !dbg !3069
  store float 1.000000e+00, ptr %89, align 4, !dbg !3070
  store float 1.000000e+00, ptr %90, align 8, !dbg !3071
  store float 1.000000e+00, ptr %91, align 4, !dbg !3072
    #dbg_value(i64 1, !2922, !DIExpression(), !2925)
  call void @Vec3_Add(ptr noundef nonnull %92, ptr noundef nonnull %25, ptr noundef nonnull %110) #20, !dbg !3062
  %115 = getelementptr inbounds nuw i8, ptr %111, i64 4, !dbg !3067
  %116 = load i32, ptr %115, align 4, !dbg !3067
  %117 = sext i32 %116 to i64, !dbg !3068
  %118 = getelementptr inbounds %struct.Vec4, ptr %2, i64 %117, !dbg !3068
  call void @Vec4_Copy(ptr noundef nonnull %93, ptr noundef %118) #20, !dbg !3069
  store float 1.000000e+00, ptr %94, align 4, !dbg !3073
  store float 1.000000e+00, ptr %95, align 8, !dbg !3074
  store float 1.000000e+00, ptr %96, align 4, !dbg !3075
    #dbg_value(i64 2, !2922, !DIExpression(), !2925)
  call void @Vec3_Add(ptr noundef nonnull %97, ptr noundef nonnull %41, ptr noundef nonnull %110) #20, !dbg !3062
  %119 = getelementptr inbounds nuw i8, ptr %111, i64 8, !dbg !3067
  %120 = load i32, ptr %119, align 8, !dbg !3067
  %121 = sext i32 %120 to i64, !dbg !3068
  %122 = getelementptr inbounds %struct.Vec4, ptr %2, i64 %121, !dbg !3068
  call void @Vec4_Copy(ptr noundef nonnull %98, ptr noundef %122) #20, !dbg !3069
  store float 1.000000e+00, ptr %99, align 4, !dbg !3076
  store float 1.000000e+00, ptr %100, align 8, !dbg !3077
  store float 1.000000e+00, ptr %101, align 4, !dbg !3078
    #dbg_value(i64 3, !2922, !DIExpression(), !2925)
  call void @Vec3_Add(ptr noundef nonnull %102, ptr noundef nonnull %57, ptr noundef nonnull %110) #20, !dbg !3062
  %123 = getelementptr inbounds nuw i8, ptr %111, i64 12, !dbg !3067
  %124 = load i32, ptr %123, align 4, !dbg !3067
  %125 = sext i32 %124 to i64, !dbg !3068
  %126 = getelementptr inbounds %struct.Vec4, ptr %2, i64 %125, !dbg !3068
  call void @Vec4_Copy(ptr noundef nonnull %103, ptr noundef %126) #20, !dbg !3069
  store float 1.000000e+00, ptr %104, align 4, !dbg !3079
  store float 1.000000e+00, ptr %105, align 8, !dbg !3080
  store float 1.000000e+00, ptr %106, align 4, !dbg !3081
    #dbg_value(i64 4, !2922, !DIExpression(), !2925)
    #dbg_value(i64 0, !2923, !DIExpression(), !2925)
  call void @ClipVtx_SetArray(ptr noundef nonnull %12, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef %3, i32 noundef 3) #20, !dbg !3082
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %12, i32 noundef %4, i32 noundef %5, i64 noundef %0, i32 noundef %6) #21, !dbg !3085
    #dbg_value(i64 1, !2923, !DIExpression(), !2925)
  call void @ClipVtx_SetArray(ptr noundef nonnull %12, ptr noundef nonnull %92, ptr noundef nonnull %93, ptr noundef nonnull %107, i32 noundef 3) #20, !dbg !3082
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %12, i32 noundef %4, i32 noundef %5, i64 noundef %0, i32 noundef %6) #21, !dbg !3085
    #dbg_value(i64 2, !2923, !DIExpression(), !2925)
  %127 = add nuw nsw i64 %109, 1, !dbg !3086
    #dbg_value(i64 %127, !2921, !DIExpression(), !2925)
  %128 = icmp eq i64 %127, 4, !dbg !3087
  br i1 %128, label %129, label %108, !dbg !3088, !llvm.loop !3089

129:                                              ; preds = %108
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #22, !dbg !3092
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #22, !dbg !3092
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #22, !dbg !3092
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #22, !dbg !3092
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #22, !dbg !3092
  ret void, !dbg !3093
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSprAnim_DrawQuad(i64 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #1 !dbg !2775 {
  %8 = alloca [9 x %struct.EftAeClipVtx], align 16, !DIAssignID !3094
    #dbg_assign(i1 poison, !2774, !DIExpression(), !3094, ptr %8, !DIExpression(), !3095)
    #dbg_value(i64 %0, !2779, !DIExpression(), !3095)
    #dbg_value(ptr %1, !2780, !DIExpression(), !3095)
    #dbg_value(ptr %2, !2781, !DIExpression(), !3095)
    #dbg_value(ptr %3, !2782, !DIExpression(), !3095)
    #dbg_value(i32 %4, !2783, !DIExpression(), !3095)
    #dbg_value(i32 %5, !2784, !DIExpression(), !3095)
    #dbg_value(i32 %6, !2785, !DIExpression(), !3095)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #22, !dbg !3096
  %9 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 432) #20, !dbg !3097
    #dbg_value(i32 0, !2786, !DIExpression(), !3095)
    #dbg_value(i64 0, !2786, !DIExpression(), !3095)
  call void @ClipVtx_SetArray(ptr noundef nonnull %8, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef 3) #20, !dbg !3098
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %8, i32 noundef %4, i32 noundef %5, i64 noundef %0, i32 noundef %6) #21, !dbg !3099
    #dbg_value(i64 1, !2786, !DIExpression(), !3095)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3100
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3101
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3102
  call void @ClipVtx_SetArray(ptr noundef nonnull %8, ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef nonnull %12, i32 noundef 3) #20, !dbg !3098
  call fastcc void @EftSprAnim_DrawTriClip(ptr noundef %8, i32 noundef %4, i32 noundef %5, i64 noundef %0, i32 noundef %6) #21, !dbg !3099
    #dbg_value(i64 2, !2786, !DIExpression(), !3095)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #22, !dbg !3103
  ret void, !dbg !3104
}

; Function Attrs: noimplicitfloat
declare !dbg !3105 dso_local void @ClipVtx_SetArray(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @EftSprAnim_DrawTriClip(ptr noundef nonnull readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, i32 noundef %4) unnamed_addr #16 !dbg !3109 {
  %6 = alloca [16 x %struct.EftAeClipVtx], align 16, !DIAssignID !3130
    #dbg_assign(i1 poison, !3118, !DIExpression(), !3130, ptr %6, !DIExpression(), !3131)
  %7 = alloca [9 x %struct.EftAeScr], align 16, !DIAssignID !3132
    #dbg_assign(i1 poison, !3120, !DIExpression(), !3132, ptr %7, !DIExpression(), !3131)
  %8 = alloca [9 x %struct.Vec4], align 16, !DIAssignID !3133
    #dbg_assign(i1 poison, !3122, !DIExpression(), !3133, ptr %8, !DIExpression(), !3131)
    #dbg_value(ptr %0, !3113, !DIExpression(), !3131)
    #dbg_value(i32 %1, !3114, !DIExpression(), !3131)
    #dbg_value(i32 %2, !3115, !DIExpression(), !3131)
    #dbg_value(i64 %3, !3116, !DIExpression(), !3131)
    #dbg_value(i32 %4, !3117, !DIExpression(), !3131)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #22, !dbg !3134
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(144) %6, ptr noundef nonnull align 4 dereferenceable(144) %0, i64 144, i1 false), !dbg !3135, !DIAssignID !3136
    #dbg_assign(i1 poison, !3118, !DIExpression(DW_OP_LLVM_fragment, 0, 1152), !3136, ptr %6, !DIExpression(), !3131)
    #dbg_value(ptr %6, !3113, !DIExpression(), !3131)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #22, !dbg !3137
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #22, !dbg !3138
    #dbg_value(i32 3, !3125, !DIExpression(), !3131)
  tail call void @EftGfx_UpdateClipPlanes() #20, !dbg !3139
  %9 = tail call ptr @EftGfx_GetClipPlanes() #20, !dbg !3140
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !3141
    #dbg_value(i32 0, !3126, !DIExpression(), !3131)
    #dbg_value(ptr addrspace(271) %10, !3124, !DIExpression(), !3131)
  %11 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %9, i32 noundef 3) #20, !dbg !3142
    #dbg_value(i32 %11, !3125, !DIExpression(), !3131)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !3145
    #dbg_value(ptr addrspace(271) %12, !3124, !DIExpression(), !3131)
    #dbg_value(i32 1, !3126, !DIExpression(), !3131)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3146
  %14 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %13, i32 noundef %11) #20, !dbg !3147
    #dbg_value(i32 %14, !3125, !DIExpression(), !3131)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !3148
    #dbg_value(ptr addrspace(271) %15, !3124, !DIExpression(), !3131)
    #dbg_value(i32 2, !3126, !DIExpression(), !3131)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3146
  %17 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %16, i32 noundef %14) #20, !dbg !3149
    #dbg_value(i32 %17, !3125, !DIExpression(), !3131)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !3150
    #dbg_value(ptr addrspace(271) %18, !3124, !DIExpression(), !3131)
    #dbg_value(i32 3, !3126, !DIExpression(), !3131)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3146
  %20 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %19, i32 noundef %17) #20, !dbg !3151
    #dbg_value(i32 %20, !3125, !DIExpression(), !3131)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !3152
    #dbg_value(ptr addrspace(271) %21, !3124, !DIExpression(), !3131)
    #dbg_value(i32 4, !3126, !DIExpression(), !3131)
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3146
  %23 = call i32 @ClipPoly_ClipPlane(ptr noundef nonnull %6, ptr noundef %22, i32 noundef %20) #20, !dbg !3153
    #dbg_value(i32 %23, !3125, !DIExpression(), !3131)
    #dbg_value(ptr addrspace(271) %21, !3124, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !3131)
    #dbg_value(i32 5, !3126, !DIExpression(), !3131)
  %24 = icmp eq i32 %23, 0, !dbg !3154
  br i1 %24, label %263, label %25, !dbg !3155

25:                                               ; preds = %5
  call void @ClipPoly_ProjectCur(ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %6, i32 noundef %23) #20, !dbg !3156
    #dbg_value(i32 %1, !3127, !DIExpression(DW_OP_consts, 1, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3157)
    #dbg_value(i32 2, !3126, !DIExpression(), !3131)
  %26 = icmp sgt i32 %23, 2, !dbg !3158
  br i1 %26, label %27, label %263, !dbg !3160

27:                                               ; preds = %25
  %28 = icmp sgt i32 %1, 1, !dbg !3161
    #dbg_value(i1 %28, !3127, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3157)
  %29 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %32 = select i1 %28, i64 603, i64 91
  %33 = select i1 %28, i64 70159923425712496, i64 69878448449001568
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %35 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %36 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %37 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %38 = icmp eq i32 %4, 0
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %40 = add nsw i32 %1, -2
  %41 = select i1 %28, i32 %40, i32 %1
  %42 = icmp slt i32 %2, 0
  %43 = icmp samesign ugt i32 %2, 4095
  %44 = zext nneg i32 %23 to i64, !dbg !3162
  br label %45, !dbg !3160

45:                                               ; preds = %27, %260
  %46 = phi i64 [ 2, %27 ], [ %261, %260 ]
    #dbg_value(i64 %46, !3126, !DIExpression(), !3131)
  %47 = load i32, ptr %29, align 8, !dbg !3163
  %48 = icmp sgt i32 %47, 16777215, !dbg !3166
  br i1 %48, label %49, label %50, !dbg !3167

49:                                               ; preds = %45
  store i32 16777215, ptr %29, align 8, !dbg !3168, !DIAssignID !3170
    #dbg_assign(i32 16777215, !3120, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3170, ptr %29, !DIExpression(), !3131)
  br label %50, !dbg !3171

50:                                               ; preds = %49, %45
  %51 = add nsw i64 %46, -1, !dbg !3172
  %52 = getelementptr inbounds %struct.EftAeScr, ptr %7, i64 %51, !dbg !3174
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 8, !dbg !3175
  %54 = load i32, ptr %53, align 8, !dbg !3175
  %55 = icmp sgt i32 %54, 16777215, !dbg !3176
  br i1 %55, label %56, label %57, !dbg !3177

56:                                               ; preds = %50
  store i32 16777215, ptr %53, align 8, !dbg !3178
  br label %57, !dbg !3180

57:                                               ; preds = %56, %50
  %58 = getelementptr inbounds nuw %struct.EftAeScr, ptr %7, i64 %46, !dbg !3181
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 8, !dbg !3183
  %60 = load i32, ptr %59, align 8, !dbg !3183
  %61 = icmp sgt i32 %60, 16777215, !dbg !3184
  br i1 %61, label %62, label %63, !dbg !3185

62:                                               ; preds = %57
  store i32 16777215, ptr %59, align 8, !dbg !3186
  br label %63, !dbg !3188

63:                                               ; preds = %62, %57
  %64 = getelementptr inbounds %struct.EftAeClipVtx, ptr %6, i64 %51, !dbg !3189
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 32, !dbg !3190
  %66 = getelementptr inbounds nuw %struct.EftAeClipVtx, ptr %6, i64 %46, !dbg !3191
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 32, !dbg !3192
  %68 = getelementptr inbounds %struct.Vec4, ptr %8, i64 %51, !dbg !3193
  %69 = getelementptr inbounds nuw %struct.Vec4, ptr %8, i64 %46, !dbg !3194
    #dbg_value(ptr %7, !3195, !DIExpression(), !3217)
    #dbg_value(ptr %52, !3200, !DIExpression(), !3217)
    #dbg_value(ptr %58, !3201, !DIExpression(), !3217)
    #dbg_value(ptr %30, !3202, !DIExpression(), !3217)
    #dbg_value(ptr %65, !3203, !DIExpression(), !3217)
    #dbg_value(ptr %67, !3204, !DIExpression(), !3217)
    #dbg_value(ptr %8, !3205, !DIExpression(), !3217)
    #dbg_value(ptr %68, !3206, !DIExpression(), !3217)
    #dbg_value(ptr %69, !3207, !DIExpression(), !3217)
    #dbg_value(i32 %1, !3208, !DIExpression(), !3217)
    #dbg_value(i32 %2, !3209, !DIExpression(), !3217)
    #dbg_value(i64 %3, !3210, !DIExpression(), !3217)
    #dbg_value(i32 %4, !3211, !DIExpression(), !3217)
    #dbg_value(i32 %1, !3212, !DIExpression(DW_OP_consts, 1, DW_OP_gt, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3217)
    #dbg_value(i32 1, !3213, !DIExpression(), !3217)
  %70 = load float, ptr %31, align 4, !dbg !3219
  %71 = fcmp ugt float %70, 0.000000e+00, !dbg !3221
  br i1 %71, label %80, label %72, !dbg !3222

72:                                               ; preds = %63
  %73 = getelementptr inbounds nuw i8, ptr %64, i64 44, !dbg !3223
  %74 = load float, ptr %73, align 4, !dbg !3223
  %75 = fcmp ugt float %74, 0.000000e+00, !dbg !3224
  br i1 %75, label %80, label %76, !dbg !3225

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr %66, i64 44, !dbg !3226
  %78 = load float, ptr %77, align 4, !dbg !3226
  %79 = fcmp ugt float %78, 0.000000e+00, !dbg !3227
  br i1 %79, label %80, label %260, !dbg !3228

80:                                               ; preds = %76, %72, %63
  %81 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !3229
    #dbg_value(ptr addrspace(271) %81, !3215, !DIExpression(), !3217)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 144, !dbg !3230
  store ptr addrspace(271) %82, ptr @gOtCur, align 4, !dbg !3231
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 32, !dbg !3232
  store i64 %32, ptr addrspace(271) %83, align 8, !dbg !3233
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 24, !dbg !3234
  store i64 %33, ptr addrspace(271) %84, align 8, !dbg !3235
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 12, !dbg !3236
  store i32 1342177288, ptr addrspace(271) %85, align 4, !dbg !3237
  store i32 536870920, ptr addrspace(271) %81, align 8, !dbg !3238
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !3239
  store i32 268435456, ptr addrspace(271) %86, align 8, !dbg !3240
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !3241
  store i64 -2017612633061949439, ptr addrspace(271) %87, align 8, !dbg !3242
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 48, !dbg !3243
  store i64 5, ptr addrspace(271) %88, align 8, !dbg !3244
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !3245
  store i32 0, ptr addrspace(271) %89, align 4, !dbg !3246
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 136, !dbg !3247
  store i64 0, ptr addrspace(271) %90, align 8, !dbg !3248
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 128, !dbg !3249
  store i64 0, ptr addrspace(271) %91, align 8, !dbg !3250
  %92 = load float, ptr %30, align 16, !dbg !3251
  %93 = fptoui float %92 to i8, !dbg !3252
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 56, !dbg !3253
  store i8 %93, ptr addrspace(271) %94, align 8, !dbg !3254
  %95 = load float, ptr %34, align 4, !dbg !3255
  %96 = fptoui float %95 to i8, !dbg !3256
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 57, !dbg !3257
  store i8 %96, ptr addrspace(271) %97, align 1, !dbg !3258
  %98 = load float, ptr %35, align 8, !dbg !3259
  %99 = fptoui float %98 to i8, !dbg !3260
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 58, !dbg !3261
  store i8 %99, ptr addrspace(271) %100, align 2, !dbg !3262
  %101 = load float, ptr %31, align 4, !dbg !3263
  %102 = fptoui float %101 to i8, !dbg !3264
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 59, !dbg !3265
  store i8 %102, ptr addrspace(271) %103, align 1, !dbg !3266
  %104 = load float, ptr %36, align 8, !dbg !3267
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 60, !dbg !3268
  store float %104, ptr addrspace(271) %105, align 4, !dbg !3269
  %106 = load float, ptr %65, align 16, !dbg !3270
  %107 = fptoui float %106 to i8, !dbg !3271
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 80, !dbg !3272
  store i8 %107, ptr addrspace(271) %108, align 8, !dbg !3273
  %109 = getelementptr inbounds nuw i8, ptr %64, i64 36, !dbg !3274
  %110 = load float, ptr %109, align 4, !dbg !3275
  %111 = fptoui float %110 to i8, !dbg !3276
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 81, !dbg !3277
  store i8 %111, ptr addrspace(271) %112, align 1, !dbg !3278
  %113 = getelementptr inbounds nuw i8, ptr %64, i64 40, !dbg !3279
  %114 = load float, ptr %113, align 8, !dbg !3280
  %115 = fptoui float %114 to i8, !dbg !3281
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 82, !dbg !3282
  store i8 %115, ptr addrspace(271) %116, align 2, !dbg !3283
  %117 = getelementptr inbounds nuw i8, ptr %64, i64 44, !dbg !3284
  %118 = load float, ptr %117, align 4, !dbg !3285
  %119 = fptoui float %118 to i8, !dbg !3286
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 83, !dbg !3287
  store i8 %119, ptr addrspace(271) %120, align 1, !dbg !3288
  %121 = getelementptr inbounds nuw i8, ptr %68, i64 8, !dbg !3289
  %122 = load float, ptr %121, align 8, !dbg !3290
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 84, !dbg !3291
  store float %122, ptr addrspace(271) %123, align 4, !dbg !3292
  %124 = load float, ptr %67, align 16, !dbg !3293
  %125 = fptoui float %124 to i8, !dbg !3294
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 104, !dbg !3295
  store i8 %125, ptr addrspace(271) %126, align 8, !dbg !3296
  %127 = getelementptr inbounds nuw i8, ptr %66, i64 36, !dbg !3297
  %128 = load float, ptr %127, align 4, !dbg !3298
  %129 = fptoui float %128 to i8, !dbg !3299
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 105, !dbg !3300
  store i8 %129, ptr addrspace(271) %130, align 1, !dbg !3301
  %131 = getelementptr inbounds nuw i8, ptr %66, i64 40, !dbg !3302
  %132 = load float, ptr %131, align 8, !dbg !3303
  %133 = fptoui float %132 to i8, !dbg !3304
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 106, !dbg !3305
  store i8 %133, ptr addrspace(271) %134, align 2, !dbg !3306
  %135 = getelementptr inbounds nuw i8, ptr %66, i64 44, !dbg !3307
  %136 = load float, ptr %135, align 4, !dbg !3308
  %137 = fptoui float %136 to i8, !dbg !3309
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 107, !dbg !3310
  store i8 %137, ptr addrspace(271) %138, align 1, !dbg !3311
  %139 = getelementptr inbounds nuw i8, ptr %69, i64 8, !dbg !3312
  %140 = load float, ptr %139, align 8, !dbg !3313
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 108, !dbg !3314
  store float %140, ptr addrspace(271) %141, align 4, !dbg !3315
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 40, !dbg !3316
  store i64 %3, ptr addrspace(271) %142, align 8, !dbg !3317
  %143 = load float, ptr %8, align 16, !dbg !3318
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 64, !dbg !3319
  store float %143, ptr addrspace(271) %144, align 8, !dbg !3320
  %145 = load float, ptr %37, align 4, !dbg !3321
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 68, !dbg !3322
  store float %145, ptr addrspace(271) %146, align 4, !dbg !3323
  %147 = load float, ptr %68, align 16, !dbg !3324
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 88, !dbg !3325
  store float %147, ptr addrspace(271) %148, align 8, !dbg !3326
  %149 = getelementptr inbounds nuw i8, ptr %68, i64 4, !dbg !3327
  %150 = load float, ptr %149, align 4, !dbg !3328
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 92, !dbg !3329
  store float %150, ptr addrspace(271) %151, align 4, !dbg !3330
  %152 = load float, ptr %69, align 16, !dbg !3331
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 112, !dbg !3332
  store float %152, ptr addrspace(271) %153, align 8, !dbg !3333
  %154 = getelementptr inbounds nuw i8, ptr %69, i64 4, !dbg !3334
  %155 = load float, ptr %154, align 4, !dbg !3335
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 116, !dbg !3336
  store float %155, ptr addrspace(271) %156, align 4, !dbg !3337
  %157 = load i32, ptr %7, align 16, !dbg !3338
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 72, !dbg !3338
  %159 = load i64, ptr addrspace(271) %158, align 8, !dbg !3338
  %160 = and i32 %157, 65535, !dbg !3338
  %161 = zext nneg i32 %160 to i64, !dbg !3338
  %162 = and i64 %159, -65536, !dbg !3338
  %163 = or disjoint i64 %162, %161, !dbg !3338
  store i64 %163, ptr addrspace(271) %158, align 8, !dbg !3338
  %164 = load i32, ptr %39, align 4, !dbg !3338
  %165 = shl i32 %164, 16, !dbg !3338
  br i1 %38, label %196, label %166, !dbg !3340

166:                                              ; preds = %80
  %167 = or disjoint i32 %165, %160, !dbg !3341
  %168 = zext i32 %167 to i64, !dbg !3341
  %169 = or disjoint i64 %168, -4294967296, !dbg !3343
  store i64 %169, ptr addrspace(271) %158, align 8, !dbg !3344
  %170 = load i32, ptr %52, align 16, !dbg !3345
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 96, !dbg !3346
  %172 = load i64, ptr addrspace(271) %171, align 8, !dbg !3347
  %173 = and i32 %170, 65535, !dbg !3347
  %174 = zext nneg i32 %173 to i64, !dbg !3347
  %175 = and i64 %172, -65536, !dbg !3347
  %176 = or disjoint i64 %175, %174, !dbg !3348
  store i64 %176, ptr addrspace(271) %171, align 8, !dbg !3349
  %177 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !3350
  %178 = load i32, ptr %177, align 4, !dbg !3350
  %179 = shl i32 %178, 16, !dbg !3351
  %180 = or disjoint i32 %179, %173, !dbg !3352
  %181 = zext i32 %180 to i64, !dbg !3352
  %182 = or disjoint i64 %181, -4294967296, !dbg !3353
  store i64 %182, ptr addrspace(271) %171, align 8, !dbg !3354
  %183 = load i32, ptr %58, align 16, !dbg !3355
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 120, !dbg !3356
  %185 = load i64, ptr addrspace(271) %184, align 8, !dbg !3357
  %186 = and i32 %183, 65535, !dbg !3357
  %187 = zext nneg i32 %186 to i64, !dbg !3357
  %188 = and i64 %185, -65536, !dbg !3357
  %189 = or disjoint i64 %188, %187, !dbg !3358
  store i64 %189, ptr addrspace(271) %184, align 8, !dbg !3359
  %190 = getelementptr inbounds nuw i8, ptr %58, i64 4, !dbg !3360
  %191 = load i32, ptr %190, align 4, !dbg !3360
  %192 = shl i32 %191, 16, !dbg !3361
  %193 = or disjoint i32 %192, %186, !dbg !3362
  %194 = zext i32 %193 to i64, !dbg !3362
  %195 = or disjoint i64 %194, -4294967296, !dbg !3363
  store i64 %195, ptr addrspace(271) %184, align 8, !dbg !3364
  br label %247, !dbg !3365

196:                                              ; preds = %80
  %197 = zext i32 %165 to i64, !dbg !3366
  %198 = and i64 %163, -4294901761, !dbg !3366
  %199 = or disjoint i64 %198, %197, !dbg !3368
  store i64 %199, ptr addrspace(271) %158, align 8, !dbg !3369
  %200 = load i32, ptr %29, align 8, !dbg !3370
  %201 = and i32 %200, 16777215, !dbg !3371
  %202 = zext nneg i32 %201 to i64, !dbg !3371
  %203 = shl nuw nsw i64 %202, 32, !dbg !3371
  %204 = and i64 %199, 4294967295, !dbg !3371
  %205 = or disjoint i64 %203, %204, !dbg !3372
  %206 = or disjoint i64 %205, -72057594037927936, !dbg !3373
  store i64 %206, ptr addrspace(271) %158, align 8, !dbg !3374
  %207 = load i32, ptr %52, align 16, !dbg !3375
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 96, !dbg !3376
  %209 = load i64, ptr addrspace(271) %208, align 8, !dbg !3377
  %210 = and i32 %207, 65535, !dbg !3377
  %211 = zext nneg i32 %210 to i64, !dbg !3377
  %212 = and i64 %209, -65536, !dbg !3377
  %213 = or disjoint i64 %212, %211, !dbg !3378
  store i64 %213, ptr addrspace(271) %208, align 8, !dbg !3379
  %214 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !3380
  %215 = load i32, ptr %214, align 4, !dbg !3380
  %216 = shl i32 %215, 16, !dbg !3381
  %217 = zext i32 %216 to i64, !dbg !3381
  %218 = and i64 %213, -4294901761, !dbg !3381
  %219 = or disjoint i64 %218, %217, !dbg !3382
  store i64 %219, ptr addrspace(271) %208, align 8, !dbg !3383
  %220 = load i32, ptr %53, align 8, !dbg !3384
  %221 = and i32 %220, 16777215, !dbg !3385
  %222 = zext nneg i32 %221 to i64, !dbg !3385
  %223 = shl nuw nsw i64 %222, 32, !dbg !3385
  %224 = and i64 %219, 4294967295, !dbg !3385
  %225 = or disjoint i64 %223, %224, !dbg !3386
  %226 = or disjoint i64 %225, -72057594037927936, !dbg !3387
  store i64 %226, ptr addrspace(271) %208, align 8, !dbg !3388
  %227 = load i32, ptr %58, align 16, !dbg !3389
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 120, !dbg !3390
  %229 = load i64, ptr addrspace(271) %228, align 8, !dbg !3391
  %230 = and i32 %227, 65535, !dbg !3391
  %231 = zext nneg i32 %230 to i64, !dbg !3391
  %232 = and i64 %229, -65536, !dbg !3391
  %233 = or disjoint i64 %232, %231, !dbg !3392
  store i64 %233, ptr addrspace(271) %228, align 8, !dbg !3393
  %234 = getelementptr inbounds nuw i8, ptr %58, i64 4, !dbg !3394
  %235 = load i32, ptr %234, align 4, !dbg !3394
  %236 = shl i32 %235, 16, !dbg !3395
  %237 = zext i32 %236 to i64, !dbg !3395
  %238 = and i64 %233, -4294901761, !dbg !3395
  %239 = or disjoint i64 %238, %237, !dbg !3396
  store i64 %239, ptr addrspace(271) %228, align 8, !dbg !3397
  %240 = load i32, ptr %59, align 8, !dbg !3398
  %241 = and i32 %240, 16777215, !dbg !3399
  %242 = zext nneg i32 %241 to i64, !dbg !3399
  %243 = shl nuw nsw i64 %242, 32, !dbg !3399
  %244 = and i64 %239, 4294967295, !dbg !3399
  %245 = or disjoint i64 %243, %244, !dbg !3400
  %246 = or disjoint i64 %245, -72057594037927936, !dbg !3401
  store i64 %246, ptr addrspace(271) %228, align 8, !dbg !3402
  br label %247

247:                                              ; preds = %196, %166
    #dbg_value(i32 %41, !3214, !DIExpression(), !3217)
  %248 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !3403
    #dbg_value(ptr addrspace(271) %256, !3216, !DIExpression(), !3217)
    #dbg_value(ptr addrspace(271) %256, !3216, !DIExpression(), !3217)
  br i1 %42, label %254, label %249, !dbg !3405

249:                                              ; preds = %247
  br i1 %43, label %250, label %252, !dbg !3406

250:                                              ; preds = %249
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 65520, !dbg !3408
  br label %254, !dbg !3410

252:                                              ; preds = %249
  %253 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %248, i32 %2, !dbg !3411
  br label %254

254:                                              ; preds = %247, %252, %250
  %255 = phi ptr addrspace(271) [ %251, %250 ], [ %253, %252 ], [ %248, %247 ]
  %256 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %255, i32 %41, !dbg !3403
    #dbg_value(ptr addrspace(271) %256, !3216, !DIExpression(), !3217)
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 4, !dbg !3413
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4, !dbg !3413
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 4, !dbg !3414
  store ptr addrspace(271) %81, ptr addrspace(271) %259, align 4, !dbg !3415
  store ptr addrspace(271) %81, ptr addrspace(271) %257, align 4, !dbg !3416
  br label %260, !dbg !3417

260:                                              ; preds = %76, %254
  %261 = add nuw nsw i64 %46, 1, !dbg !3418
    #dbg_value(i64 %261, !3126, !DIExpression(), !3131)
  %262 = icmp eq i64 %261, %44, !dbg !3162
  br i1 %262, label %263, label %45, !dbg !3419, !llvm.loop !3420

263:                                              ; preds = %260, %25, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #22, !dbg !3423
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #22, !dbg !3423
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #22, !dbg !3423
  ret void, !dbg !3424
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftSprPack_IsValid(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !3425 {
    #dbg_value(ptr %0, !3427, !DIExpression(), !3428)
  %2 = load i32, ptr %0, align 4, !dbg !3429
  %3 = icmp eq i32 %2, 808464470, !dbg !3430
  %4 = zext i1 %3 to i32, !dbg !3431
  ret i32 %4, !dbg !3432
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 256) i32 @EftSprPack_GetKeyCount(ptr noundef readonly captures(none) %0) local_unnamed_addr #8 !dbg !3433 {
    #dbg_value(ptr %0, !3435, !DIExpression(), !3436)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3437
  %3 = load i8, ptr %2, align 4, !dbg !3438
  %4 = zext i8 %3 to i32, !dbg !3439
  ret i32 %4, !dbg !3440
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftSprPack_GetFirstFrame(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !3441 {
    #dbg_value(ptr %0, !3443, !DIExpression(), !3444)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3445
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3445
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !3446
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3447
  ret i32 %5, !dbg !3448
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @EftSprPack_GetLastFrame(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !3449 {
    #dbg_value(ptr %0, !3451, !DIExpression(), !3452)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3453
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3453
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3454
  %5 = load i8, ptr %4, align 4, !dbg !3454
  %6 = zext i8 %5 to i32, !dbg !3455
  %7 = getelementptr %struct.EftSprKey, ptr addrspace(271) %3, i32 %6, !dbg !3456
  %8 = getelementptr i8, ptr addrspace(271) %7, i32 -12, !dbg !3457
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3458
  ret i32 %9, !dbg !3459
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_UpdateRoot() local_unnamed_addr #1 !dbg !3460 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskRoot, align 4, !dbg !3461
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3461
  tail call void @BtlTaskList_Update(ptr noundef %2) #21, !dbg !3462
  ret void, !dbg !3463
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_Update(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !3464 {
    #dbg_value(ptr %0, !3470, !DIExpression(), !3473)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3474
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3475
    #dbg_value(ptr addrspace(271) %3, !3471, !DIExpression(), !3473)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3476
  br i1 %4, label %40, label %5, !dbg !3477

5:                                                ; preds = %1, %38
  %6 = phi ptr addrspace(271) [ %27, %38 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %6, !3471, !DIExpression(), !3473)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !3478
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3478
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3481
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !3482
  br i1 %10, label %11, label %13, !dbg !3483

11:                                               ; preds = %5
  %12 = load i8, ptr addrspace(271) %6, align 1, !dbg !3484
  br label %24, !dbg !3483

13:                                               ; preds = %5
  store ptr addrspace(271) %6, ptr @gBtlTaskCur, align 4, !dbg !3486
  %14 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3488
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !3489
  %16 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3490
  %p32fix.1 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void %p32fix.1(ptr noundef %16) #20, !dbg !3491
  %17 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3492
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !3494
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !3494
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3495
  %21 = load i8, ptr addrspace(271) %6, align 4, !dbg !3484
  br i1 %20, label %24, label %22, !dbg !3496

22:                                               ; preds = %13
  %23 = or i8 %21, 2, !dbg !3497
  store i8 %23, ptr addrspace(271) %6, align 1, !dbg !3499
  br label %24, !dbg !3500

24:                                               ; preds = %11, %13, %22
  %25 = phi i8 [ %12, %11 ], [ %21, %13 ], [ %23, %22 ], !dbg !3484
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3501
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3502
    #dbg_value(ptr addrspace(271) %27, !3472, !DIExpression(), !3473)
  %28 = and i8 %25, 1, !dbg !3484
  %29 = icmp eq i8 %28, 0, !dbg !3503
  br i1 %29, label %32, label %30, !dbg !3504

30:                                               ; preds = %24
  %31 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3505
  tail call void @BtlTask_Kill(ptr noundef %31) #21, !dbg !3507
  br label %38, !dbg !3508

32:                                               ; preds = %24
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !3509
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !3509
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !3511
  br i1 %35, label %38, label %36, !dbg !3512

36:                                               ; preds = %32
  %37 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3513
  tail call void @BtlTaskList_Update(ptr noundef %37) #21, !dbg !3515
  br label %38, !dbg !3516

38:                                               ; preds = %32, %36, %30
    #dbg_value(ptr addrspace(271) %27, !3471, !DIExpression(), !3473)
  %39 = icmp eq ptr addrspace(271) %27, null, !dbg !3517
  br i1 %39, label %40, label %5, !dbg !3518, !llvm.loop !3519

40:                                               ; preds = %38, %1
  ret void, !dbg !3522
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTask_Kill(ptr noundef %0) local_unnamed_addr #1 !dbg !3523 {
    #dbg_value(ptr %0, !3528, !DIExpression(), !3531)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3532
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3533
    #dbg_value(ptr addrspace(271) %3, !3529, !DIExpression(), !3531)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3534
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3534
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !3536
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !3536
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3537
  br i1 %8, label %10, label %9, !dbg !3538

9:                                                ; preds = %1
  %p32fix.2 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void %p32fix.2(ptr noundef nonnull %0) #20, !dbg !3539
  br label %10, !dbg !3541

10:                                               ; preds = %9, %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3542
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !3542
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3544
  br i1 %13, label %29, label %14, !dbg !3545

14:                                               ; preds = %10
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3546
    #dbg_value(ptr %15, !3548, !DIExpression(), !3551)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 4
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !3553
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3554
  br i1 %18, label %27, label %19, !dbg !3555

19:                                               ; preds = %14, %19
  %20 = phi ptr addrspace(271) [ %22, %19 ], [ %17, %14 ]
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3556
  tail call void @BtlTask_Kill(ptr noundef %21) #21, !dbg !3558
  %22 = load ptr addrspace(271), ptr %16, align 4, !dbg !3553
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !3559
  br i1 %23, label %24, label %19, !dbg !3560, !llvm.loop !3561

24:                                               ; preds = %19
  %25 = load ptr addrspace(271), ptr %11, align 4, !dbg !3564
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3565
  br label %27, !dbg !3564

27:                                               ; preds = %24, %14
  %28 = phi ptr [ %26, %24 ], [ %15, %14 ], !dbg !3565
  tail call void @BtlTaskList_Destroy(ptr noundef %28) #21, !dbg !3566
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !3567
  br label %29, !dbg !3568

29:                                               ; preds = %27, %10
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3569
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !3569
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3571
  %33 = icmp eq ptr %0, %32, !dbg !3572
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3573
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !3573
  br i1 %33, label %36, label %37, !dbg !3574

36:                                               ; preds = %29
  store ptr addrspace(271) %35, ptr addrspace(271) %30, align 4, !dbg !3575
  br label %41, !dbg !3577

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3578
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !3578
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 48, !dbg !3580
  store ptr addrspace(271) %35, ptr addrspace(271) %40, align 4, !dbg !3581
  br label %41

41:                                               ; preds = %37, %36
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !3582
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !3582
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3584
  %45 = icmp eq ptr %0, %44, !dbg !3585
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3586
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !3586
  br i1 %45, label %48, label %49, !dbg !3587

48:                                               ; preds = %41
  store ptr addrspace(271) %47, ptr addrspace(271) %42, align 4, !dbg !3588
  br label %51, !dbg !3590

49:                                               ; preds = %41
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 44, !dbg !3591
  store ptr addrspace(271) %47, ptr addrspace(271) %50, align 4, !dbg !3593
  br label %51

51:                                               ; preds = %49, %48
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !3594
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !3595
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3596
  store ptr addrspace(271) %53, ptr %54, align 4, !dbg !3597
  %55 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3598
  store ptr addrspace(271) %55, ptr addrspace(271) %52, align 4, !dbg !3599
  ret void, !dbg !3600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !3601 {
    #dbg_value(ptr %0, !3603, !DIExpression(), !3606)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3607
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3608
    #dbg_value(ptr addrspace(271) %3, !3604, !DIExpression(), !3606)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3609
  br i1 %4, label %28, label %5, !dbg !3610

5:                                                ; preds = %1, %26
  %6 = phi ptr addrspace(271) [ %16, %26 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %6, !3604, !DIExpression(), !3606)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !3611
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3611
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !3614
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3614
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3615
  br i1 %11, label %14, label %12, !dbg !3616

12:                                               ; preds = %5
  %13 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3617
  %p32fix.3 = addrspacecast ptr addrspace(271) %10 to ptr
  tail call void %p32fix.3(ptr noundef %13) #20, !dbg !3619
  br label %14, !dbg !3620

14:                                               ; preds = %12, %5
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3621
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !3622
    #dbg_value(ptr addrspace(271) %16, !3605, !DIExpression(), !3606)
  %17 = load i8, ptr addrspace(271) %6, align 4, !dbg !3623
  %18 = and i8 %17, 1, !dbg !3623
  %19 = icmp eq i8 %18, 0, !dbg !3625
  br i1 %19, label %20, label %26, !dbg !3626

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !3627
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !3627
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !3628
  br i1 %23, label %26, label %24, !dbg !3629

24:                                               ; preds = %20
  %25 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !3630
  tail call void @BtlTaskList_PostUpdate(ptr noundef %25) #21, !dbg !3632
  br label %26, !dbg !3633

26:                                               ; preds = %24, %20, %14
    #dbg_value(ptr addrspace(271) %16, !3604, !DIExpression(), !3606)
  %27 = icmp eq ptr addrspace(271) %16, null, !dbg !3634
  br i1 %27, label %28, label %5, !dbg !3635, !llvm.loop !3636

28:                                               ; preds = %26, %1
  ret void, !dbg !3639
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_Reset(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !3640 {
    #dbg_value(ptr %0, !3644, !DIExpression(), !3648)
    #dbg_value(i32 %1, !3645, !DIExpression(), !3648)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3649
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3650
    #dbg_value(ptr addrspace(271) %4, !3646, !DIExpression(), !3648)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3651
  br i1 %5, label %90, label %6, !dbg !3652

6:                                                ; preds = %2
  %7 = tail call i32 @llvm.fshl.i32(i32 %1, i32 %1, i32 21)
  %8 = icmp eq i32 %1, 8192
  %9 = and i32 %1, 32505856
  %10 = icmp eq i32 %9, 0
  br label %11, !dbg !3652

11:                                               ; preds = %6, %88
  %12 = phi ptr addrspace(271) [ %4, %6 ], [ %76, %88 ]
    #dbg_value(ptr addrspace(271) %12, !3646, !DIExpression(), !3648)
  switch i32 %7, label %59 [
    i32 0, label %16
    i32 1, label %22
    i32 2, label %34
    i32 4, label %13
  ], !dbg !3653

13:                                               ; preds = %11
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !3656
  br label %49, !dbg !3653

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !3660
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !3660
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !3663
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !3663
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !3664
  br i1 %21, label %74, label %71, !dbg !3665

22:                                               ; preds = %11
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3666
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !3666
  %25 = and i32 %24, 2048, !dbg !3667
  %26 = icmp eq i32 %25, 0, !dbg !3668
  br i1 %26, label %33, label %27, !dbg !3669

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !3670
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3670
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !3673
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !3673
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !3674
  br i1 %32, label %74, label %71, !dbg !3675

33:                                               ; preds = %22
  switch i32 %1, label %59 [
    i32 4096, label %39
    i32 8192, label %49
  ], !dbg !3676

34:                                               ; preds = %11
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3677
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !3677
  %37 = and i32 %36, 4096, !dbg !3678
  %38 = icmp eq i32 %37, 0, !dbg !3679
  br i1 %38, label %48, label %42, !dbg !3680

39:                                               ; preds = %33
  %40 = and i32 %24, 4096, !dbg !3678
  %41 = icmp eq i32 %40, 0, !dbg !3681
  br i1 %41, label %74, label %42, !dbg !3682

42:                                               ; preds = %39, %34
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !3683
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3683
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !3686
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !3686
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !3687
  br i1 %47, label %74, label %71, !dbg !3688

48:                                               ; preds = %34
  br i1 %8, label %49, label %59, !dbg !3689

49:                                               ; preds = %13, %33, %48
  %50 = phi i32 [ %15, %13 ], [ %24, %33 ], [ %36, %48 ], !dbg !3656
  %51 = and i32 %50, 8192, !dbg !3690
  %52 = icmp eq i32 %51, 0, !dbg !3691
  br i1 %52, label %59, label %53, !dbg !3692

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !3693
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !3693
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !3696
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !3696
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !3697
  br i1 %58, label %74, label %71, !dbg !3698

59:                                               ; preds = %11, %33, %49, %48
  br i1 %10, label %74, label %60, !dbg !3699

60:                                               ; preds = %59
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3701
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !3701
  %63 = and i32 %62, 32505856, !dbg !3702
  %64 = icmp eq i32 %63, %9, !dbg !3703
  br i1 %64, label %65, label %74, !dbg !3704

65:                                               ; preds = %60
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !3705
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !3705
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !3708
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !3708
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !3709
  br i1 %70, label %74, label %71, !dbg !3710

71:                                               ; preds = %65, %53, %42, %27, %16
  %72 = phi ptr addrspace(271) [ %20, %16 ], [ %46, %42 ], [ %57, %53 ], [ %31, %27 ], [ %69, %65 ]
  %73 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3711
  %p32fix.4 = addrspacecast ptr addrspace(271) %72 to ptr
  tail call void %p32fix.4(ptr noundef %73) #20, !dbg !3711
  br label %74, !dbg !3712

74:                                               ; preds = %71, %39, %27, %53, %65, %60, %59, %42, %16
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !3712
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !3713
    #dbg_value(ptr addrspace(271) %76, !3647, !DIExpression(), !3648)
  %77 = load i8, ptr addrspace(271) %12, align 4, !dbg !3714
  %78 = and i8 %77, 1, !dbg !3714
  %79 = icmp eq i8 %78, 0, !dbg !3716
  br i1 %79, label %82, label %80, !dbg !3717

80:                                               ; preds = %74
  %81 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !3718
  tail call void @BtlTask_Kill(ptr noundef %81) #21, !dbg !3720
  br label %88, !dbg !3721

82:                                               ; preds = %74
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !3722
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !3722
  %85 = icmp eq ptr addrspace(271) %84, null, !dbg !3724
  br i1 %85, label %88, label %86, !dbg !3725

86:                                               ; preds = %82
  %87 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !3726
  tail call void @BtlTaskList_Reset(ptr noundef %87, i32 noundef %1) #21, !dbg !3728
  br label %88, !dbg !3729

88:                                               ; preds = %82, %86, %80
    #dbg_value(ptr addrspace(271) %76, !3646, !DIExpression(), !3648)
  %89 = icmp eq ptr addrspace(271) %76, null, !dbg !3730
  br i1 %89, label %90, label %11, !dbg !3731, !llvm.loop !3732

90:                                               ; preds = %88, %2
  ret void, !dbg !3735
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !3736 {
    #dbg_value(ptr %0, !3738, !DIExpression(), !3741)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3742
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3743
    #dbg_value(ptr addrspace(271) %3, !3739, !DIExpression(), !3741)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3744
  br i1 %4, label %33, label %5, !dbg !3745

5:                                                ; preds = %1, %31
  %6 = phi ptr addrspace(271) [ %22, %31 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %6, !3739, !DIExpression(), !3741)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !3746
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3746
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !3749
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3749
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3750
  %12 = load i8, ptr addrspace(271) %6, align 4, !dbg !3751
  %13 = and i8 %12, 2
  %14 = icmp eq i8 %13, 0
  %15 = select i1 %11, i1 true, i1 %14, !dbg !3753
  br i1 %15, label %19, label %16, !dbg !3753

16:                                               ; preds = %5
  %17 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3754
  %p32fix.5 = addrspacecast ptr addrspace(271) %10 to ptr
  tail call void %p32fix.5(ptr noundef %17) #20, !dbg !3756
  %18 = load i8, ptr addrspace(271) %6, align 1, !dbg !3751
  br label %19, !dbg !3757

19:                                               ; preds = %16, %5
  %20 = phi i8 [ %18, %16 ], [ %12, %5 ], !dbg !3751
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3758
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !3759
    #dbg_value(ptr addrspace(271) %22, !3740, !DIExpression(), !3741)
  %23 = and i8 %20, 1, !dbg !3751
  %24 = icmp eq i8 %23, 0, !dbg !3760
  br i1 %24, label %25, label %31, !dbg !3761

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !3762
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !3762
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !3763
  br i1 %28, label %31, label %29, !dbg !3764

29:                                               ; preds = %25
  %30 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !3765
  tail call void @BtlTaskList_Draw(ptr noundef %30) #21, !dbg !3767
  br label %31, !dbg !3768

31:                                               ; preds = %29, %25, %19
    #dbg_value(ptr addrspace(271) %22, !3739, !DIExpression(), !3741)
  %32 = icmp eq ptr addrspace(271) %22, null, !dbg !3769
  br i1 %32, label %33, label %5, !dbg !3770, !llvm.loop !3771

33:                                               ; preds = %31, %1
  ret void, !dbg !3774
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_CreateRoot(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !3775 {
    #dbg_value(i32 %0, !3779, !DIExpression(), !3781)
    #dbg_value(i32 %1, !3780, !DIExpression(), !3781)
  %3 = tail call ptr @BtlTaskList_Create(ptr noundef null, i32 noundef %0, i32 noundef %1) #21, !dbg !3782
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3783
  store ptr addrspace(271) %4, ptr @gBtlTaskRoot, align 4, !dbg !3784
  ret void, !dbg !3785
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlTaskList_Create(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !3786 {
    #dbg_value(ptr %0, !3790, !DIExpression(), !3823)
    #dbg_value(i32 %1, !3791, !DIExpression(), !3823)
    #dbg_value(i32 %2, !3792, !DIExpression(), !3823)
  %4 = icmp eq ptr %0, null, !dbg !3824
  br i1 %4, label %9, label %5, !dbg !3826

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3827
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !3827
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !3828
  br i1 %8, label %9, label %64, !dbg !3829

9:                                                ; preds = %5, %3
    #dbg_value(i64 24, !3797, !DIExpression(), !3830)
  %10 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3831
    #dbg_value(i32 %10, !3799, !DIExpression(), !3830)
  %11 = tail call ptr @BtlPool_Alloc(i32 noundef %10, i32 noundef 24) #20, !dbg !3832
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !3833
    #dbg_value(ptr addrspace(271) %12, !3793, !DIExpression(), !3823)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !3834
  br i1 %13, label %64, label %14, !dbg !3836

14:                                               ; preds = %9
    #dbg_value(ptr addrspace(271) null, !3794, !DIExpression(), !3823)
  %15 = icmp eq i32 %1, 0, !dbg !3837
  br i1 %15, label %22, label %16, !dbg !3838

16:                                               ; preds = %14
  %17 = shl i32 %1, 6, !dbg !3839
    #dbg_value(i32 %1, !3800, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 6, DW_OP_shl, DW_OP_stack_value), !3840)
  %18 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3841
    #dbg_value(i32 %18, !3804, !DIExpression(), !3840)
  %19 = tail call ptr @BtlPool_Alloc(i32 noundef %18, i32 noundef %17) #20, !dbg !3842
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3843
    #dbg_value(ptr addrspace(271) %20, !3794, !DIExpression(), !3823)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !3844
  br i1 %21, label %22, label %24, !dbg !3845

22:                                               ; preds = %14, %16
    #dbg_value(ptr addrspace(271) %12, !3805, !DIExpression(), !3846)
  %23 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3847
    #dbg_value(i32 %23, !3809, !DIExpression(), !3846)
  tail call void @BtlPool_Free(i32 noundef %23, ptr noundef %11) #20, !dbg !3848
  br label %64, !dbg !3849

24:                                               ; preds = %16
  %25 = add i32 %2, 3, !dbg !3850
  %26 = and i32 %25, -4, !dbg !3851
    #dbg_value(i32 %26, !3792, !DIExpression(), !3823)
    #dbg_value(ptr addrspace(271) null, !3795, !DIExpression(), !3823)
  %27 = icmp eq i32 %26, 0, !dbg !3852
  br i1 %27, label %37, label %28, !dbg !3853

28:                                               ; preds = %24
  %29 = mul i32 %26, %1, !dbg !3854
    #dbg_value(i32 %29, !3810, !DIExpression(), !3855)
  %30 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3856
    #dbg_value(i32 %30, !3814, !DIExpression(), !3855)
  %31 = tail call ptr @BtlPool_Alloc(i32 noundef %30, i32 noundef %29) #20, !dbg !3857
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !3858
    #dbg_value(ptr addrspace(271) %32, !3795, !DIExpression(), !3823)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !3859
  br i1 %33, label %34, label %37, !dbg !3860

34:                                               ; preds = %28
    #dbg_value(ptr addrspace(271) %20, !3815, !DIExpression(), !3861)
  %35 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3862
    #dbg_value(i32 %35, !3819, !DIExpression(), !3861)
  tail call void @BtlPool_Free(i32 noundef %35, ptr noundef %19) #20, !dbg !3863
    #dbg_value(ptr addrspace(271) %12, !3820, !DIExpression(), !3864)
  %36 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3865
    #dbg_value(i32 %36, !3822, !DIExpression(), !3864)
  tail call void @BtlPool_Free(i32 noundef %36, ptr noundef %11) #20, !dbg !3866
  br label %64, !dbg !3867

37:                                               ; preds = %28, %24
  %38 = phi ptr addrspace(271) [ %32, %28 ], [ null, %24 ], !dbg !3823
    #dbg_value(ptr addrspace(271) %38, !3795, !DIExpression(), !3823)
  %39 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3868
  store ptr addrspace(271) %39, ptr addrspace(271) %12, align 4, !dbg !3869
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !3870
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !3871
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !3872
  store ptr addrspace(271) null, ptr addrspace(271) %41, align 4, !dbg !3873
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !3874
  store ptr addrspace(271) %20, ptr addrspace(271) %42, align 4, !dbg !3875
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !3876
  store ptr addrspace(271) %20, ptr addrspace(271) %43, align 4, !dbg !3877
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !3878
  store ptr addrspace(271) %38, ptr addrspace(271) %44, align 4, !dbg !3879
    #dbg_value(i16 0, !3796, !DIExpression(), !3823)
    #dbg_value(ptr addrspace(271) %20, !3794, !DIExpression(), !3823)
    #dbg_value(ptr addrspace(271) %38, !3795, !DIExpression(), !3823)
  br label %45, !dbg !3880

45:                                               ; preds = %37, %45
  %46 = phi ptr addrspace(271) [ %20, %37 ], [ %54, %45 ]
  %47 = phi ptr addrspace(271) [ %38, %37 ], [ %53, %45 ]
  %48 = phi i16 [ 0, %37 ], [ %57, %45 ]
    #dbg_value(ptr addrspace(271) %46, !3794, !DIExpression(), !3823)
    #dbg_value(ptr addrspace(271) %47, !3795, !DIExpression(), !3823)
    #dbg_value(i16 %48, !3796, !DIExpression(), !3823)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 2, !dbg !3881
  store i16 %48, ptr addrspace(271) %49, align 2, !dbg !3884
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 56, !dbg !3885
  store ptr addrspace(271) %47, ptr addrspace(271) %50, align 4, !dbg !3886
  %51 = icmp eq ptr addrspace(271) %47, null, !dbg !3887
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 %26
  %53 = select i1 %51, ptr addrspace(271) null, ptr addrspace(271) %52, !dbg !3889
    #dbg_value(ptr addrspace(271) %53, !3795, !DIExpression(), !3823)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 64, !dbg !3890
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 52, !dbg !3891
  store ptr addrspace(271) %54, ptr addrspace(271) %55, align 4, !dbg !3892
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 32, !dbg !3893
  store ptr addrspace(271) %12, ptr addrspace(271) %56, align 4, !dbg !3894
    #dbg_value(ptr addrspace(271) %54, !3794, !DIExpression(), !3823)
  %57 = add i16 %48, 1, !dbg !3895
    #dbg_value(i16 %57, !3796, !DIExpression(), !3823)
  %58 = zext i16 %57 to i32, !dbg !3896
  %59 = icmp ugt i32 %1, %58, !dbg !3897
  br i1 %59, label %45, label %60, !dbg !3898, !llvm.loop !3899

60:                                               ; preds = %45
  %61 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !3902
  %62 = getelementptr %struct.BtlTask, ptr addrspace(271) %61, i32 %1, !dbg !3903
  %63 = getelementptr i8, ptr addrspace(271) %62, i32 -12, !dbg !3904
  store ptr addrspace(271) null, ptr addrspace(271) %63, align 4, !dbg !3905
  br label %64, !dbg !3906

64:                                               ; preds = %9, %5, %60, %34, %22
  %65 = phi ptr [ %11, %60 ], [ null, %5 ], [ null, %22 ], [ null, %34 ], [ null, %9 ], !dbg !3823
  ret ptr %65, !dbg !3907
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !3908 {
    #dbg_value(ptr %0, !3910, !DIExpression(), !3913)
    #dbg_value(i32 %1, !3911, !DIExpression(), !3913)
    #dbg_value(i32 %2, !3912, !DIExpression(), !3913)
  %4 = tail call ptr @BtlTaskList_Create(ptr noundef %0, i32 noundef %1, i32 noundef %2) #21, !dbg !3914
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3915
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3916
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !3917
  ret ptr %4, !dbg !3918
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlTask_CreateChildListCur(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !3919 {
    #dbg_value(i32 %0, !3923, !DIExpression(), !3925)
    #dbg_value(i32 %1, !3924, !DIExpression(), !3925)
  %3 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !3926
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3926
  %5 = tail call ptr @BtlTaskList_Create(ptr noundef %4, i32 noundef %0, i32 noundef %1) #21, !dbg !3927
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3928
  %7 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !3929
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !3930
  store ptr addrspace(271) %6, ptr addrspace(271) %8, align 4, !dbg !3931
  %9 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !3932
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !3933
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3934
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3935
  ret ptr %12, !dbg !3936
}

; Function Attrs: noimplicitfloat
declare !dbg !3937 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3938 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3941 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_DestroyRoot() local_unnamed_addr #1 !dbg !3944 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskRoot, align 4, !dbg !3945
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3945
  tail call void @BtlTaskList_Destroy(ptr noundef %2) #21, !dbg !3946
  store ptr addrspace(271) null, ptr @gBtlTaskRoot, align 4, !dbg !3947
  ret void, !dbg !3948
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_Destroy(ptr noundef %0) local_unnamed_addr #1 !dbg !3949 {
    #dbg_value(ptr %0, !3951, !DIExpression(), !3965)
  %2 = icmp eq ptr %0, null, !dbg !3966
  br i1 %2, label %25, label %3, !dbg !3967

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3968
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3970
  br i1 %6, label %12, label %7, !dbg !3971

7:                                                ; preds = %3, %7
  %8 = phi ptr addrspace(271) [ %10, %7 ], [ %5, %3 ]
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3972
  tail call void @BtlTask_Kill(ptr noundef %9) #21, !dbg !3973
  %10 = load ptr addrspace(271), ptr %4, align 4, !dbg !3968
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3974
  br i1 %11, label %12, label %7, !dbg !3975, !llvm.loop !3976

12:                                               ; preds = %7, %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3979
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3979
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3980
  br i1 %15, label %19, label %16, !dbg !3981

16:                                               ; preds = %12
    #dbg_value(ptr addrspace(271) %14, !3952, !DIExpression(), !3982)
  %17 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3983
    #dbg_value(i32 %17, !3958, !DIExpression(), !3982)
  %18 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !3984
  tail call void @BtlPool_Free(i32 noundef %17, ptr noundef %18) #20, !dbg !3985
  br label %19, !dbg !3986

19:                                               ; preds = %16, %12
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3987
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !3988
    #dbg_value(ptr addrspace(271) %21, !3959, !DIExpression(), !3989)
  %22 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3990
    #dbg_value(i32 %22, !3961, !DIExpression(), !3989)
  %23 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3991
  tail call void @BtlPool_Free(i32 noundef %22, ptr noundef %23) #20, !dbg !3992
    #dbg_value(ptr %0, !3962, !DIExpression(), !3993)
  %24 = tail call i32 @BtlPool_GetCurrent() #20, !dbg !3994
    #dbg_value(i32 %24, !3964, !DIExpression(), !3993)
  tail call void @BtlPool_Free(i32 noundef %24, ptr noundef nonnull %0) #20, !dbg !3995
  br label %25, !dbg !3996

25:                                               ; preds = %19, %1
  ret void, !dbg !3997
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTask_DestroyChildList(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !3998 {
    #dbg_value(ptr %0, !4000, !DIExpression(), !4001)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4002
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4002
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4003
  tail call void @BtlTaskList_Destroy(ptr noundef %4) #21, !dbg !4004
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !4005
  ret void, !dbg !4006
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTaskList_KillAll(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !3549 {
    #dbg_value(ptr %0, !3548, !DIExpression(), !4007)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4008
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4009
  br i1 %4, label %10, label %5, !dbg !4010

5:                                                ; preds = %1, %5
  %6 = phi ptr addrspace(271) [ %8, %5 ], [ %3, %1 ]
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4011
  tail call void @BtlTask_Kill(ptr noundef %7) #21, !dbg !4012
  %8 = load ptr addrspace(271), ptr %2, align 4, !dbg !4008
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !4013
  br i1 %9, label %10, label %5, !dbg !4014, !llvm.loop !4015

10:                                               ; preds = %5, %1
  ret void, !dbg !4018
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTaskList_AddFirst(ptr noundef captures(none) initializes((4, 12)) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4019 {
    #dbg_value(ptr %0, !4024, !DIExpression(), !4028)
    #dbg_value(ptr %1, !4025, !DIExpression(), !4028)
    #dbg_value(ptr %2, !4026, !DIExpression(), !4028)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4029
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4030
    #dbg_value(ptr addrspace(271) %5, !4027, !DIExpression(), !4028)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4031
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !4032
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4033
  store ptr addrspace(271) %5, ptr %7, align 4, !dbg !4034
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !4035
  store ptr addrspace(271) null, ptr addrspace(271) %8, align 4, !dbg !4036
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !4037
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !4038
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !4039
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4040
  store ptr addrspace(271) %11, ptr %4, align 4, !dbg !4041
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !4042
  %12 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4043
    #dbg_value(ptr %12, !4044, !DIExpression(), !4051)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4051)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4051)
  store i8 -4, ptr %12, align 4, !dbg !4053
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !4054
  %14 = getelementptr inbounds nuw i8, ptr %12, i64 28, !dbg !4055
  store float 1.000000e+00, ptr %14, align 4, !dbg !4056
  %15 = getelementptr inbounds nuw i8, ptr %12, i64 1, !dbg !4057
  store i8 0, ptr %15, align 1, !dbg !4058
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 36, !dbg !4059
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !4060
  %17 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4061
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 40, !dbg !4062
  store ptr addrspace(271) %17, ptr %18, align 4, !dbg !4063
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !4064
  store i32 0, ptr %19, align 4, !dbg !4065
  %20 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !4066
  store i16 0, ptr %20, align 4, !dbg !4067
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 10, !dbg !4068
  store i8 0, ptr %21, align 2, !dbg !4069
  %22 = getelementptr inbounds nuw i8, ptr %12, i64 11, !dbg !4070
  store i8 0, ptr %22, align 1, !dbg !4071
  %23 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !4072
  store float 0.000000e+00, ptr %23, align 4, !dbg !4073
  %24 = getelementptr inbounds nuw i8, ptr %12, i64 20, !dbg !4074
  store float 0.000000e+00, ptr %24, align 4, !dbg !4075
  store float 0.000000e+00, ptr %13, align 4, !dbg !4076
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4077
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !4077
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !4079
  br i1 %27, label %29, label %28, !dbg !4080

28:                                               ; preds = %3
  %p32fix.6 = addrspacecast ptr addrspace(271) %26 to ptr
  tail call void %p32fix.6(ptr noundef nonnull %12, ptr noundef %2) #20, !dbg !4081
  br label %29, !dbg !4083

29:                                               ; preds = %3, %28
  ret ptr %12, !dbg !4084
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTask_Init(ptr noundef initializes((0, 2), (4, 12), (16, 32), (36, 44)) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4045 {
    #dbg_value(ptr %0, !4044, !DIExpression(), !4085)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4085)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4085)
  store i8 -4, ptr %0, align 4, !dbg !4086
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4087
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !4088
  store float 1.000000e+00, ptr %5, align 4, !dbg !4089
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !4090
  store i8 0, ptr %6, align 1, !dbg !4091
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4092
  store ptr addrspace(271) null, ptr %7, align 4, !dbg !4093
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4094
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4095
  store ptr addrspace(271) %8, ptr %9, align 4, !dbg !4096
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4097
  store i32 0, ptr %10, align 4, !dbg !4098
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4099
  store i16 0, ptr %11, align 4, !dbg !4100
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !4101
  store i8 0, ptr %12, align 2, !dbg !4102
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 11, !dbg !4103
  store i8 0, ptr %13, align 1, !dbg !4104
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4105
  store float 0.000000e+00, ptr %14, align 4, !dbg !4106
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4107
  store float 0.000000e+00, ptr %15, align 4, !dbg !4108
  store float 0.000000e+00, ptr %4, align 4, !dbg !4109
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4110
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !4110
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !4111
  br i1 %18, label %20, label %19, !dbg !4112

19:                                               ; preds = %3
  %p32fix.7 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void %p32fix.7(ptr noundef nonnull %0, ptr noundef %2) #20, !dbg !4113
  br label %20, !dbg !4114

20:                                               ; preds = %19, %3
  ret void, !dbg !4115
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTaskList_AddHead(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4116 {
    #dbg_value(ptr %0, !4118, !DIExpression(), !4122)
    #dbg_value(ptr %1, !4119, !DIExpression(), !4122)
    #dbg_value(ptr %2, !4120, !DIExpression(), !4122)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4123
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4123
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4125
  br i1 %6, label %7, label %32, !dbg !4126

7:                                                ; preds = %3
    #dbg_value(ptr %0, !4024, !DIExpression(), !4127)
    #dbg_value(ptr %1, !4025, !DIExpression(), !4127)
    #dbg_value(ptr %2, !4026, !DIExpression(), !4127)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4130
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !4131
    #dbg_value(ptr addrspace(271) %9, !4027, !DIExpression(), !4127)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4132
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !4133
  store ptr addrspace(271) %9, ptr %4, align 4, !dbg !4134
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !4135
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !4136
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !4137
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !4138
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !4139
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !4140
  store ptr addrspace(271) %14, ptr %8, align 4, !dbg !4141
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 4, !dbg !4142
  %15 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4143
    #dbg_value(ptr %15, !4044, !DIExpression(), !4144)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4144)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4144)
  store i8 -4, ptr %15, align 4, !dbg !4146
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !4147
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !4148
  store float 1.000000e+00, ptr %17, align 4, !dbg !4149
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 1, !dbg !4150
  store i8 0, ptr %18, align 1, !dbg !4151
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !4152
  store ptr addrspace(271) null, ptr %19, align 4, !dbg !4153
  %20 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4154
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !4155
  store ptr addrspace(271) %20, ptr %21, align 4, !dbg !4156
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !4157
  store i32 0, ptr %22, align 4, !dbg !4158
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !4159
  store i16 0, ptr %23, align 4, !dbg !4160
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 10, !dbg !4161
  store i8 0, ptr %24, align 2, !dbg !4162
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 11, !dbg !4163
  store i8 0, ptr %25, align 1, !dbg !4164
  %26 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !4165
  store float 0.000000e+00, ptr %26, align 4, !dbg !4166
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !4167
  store float 0.000000e+00, ptr %27, align 4, !dbg !4168
  store float 0.000000e+00, ptr %16, align 4, !dbg !4169
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4170
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !4170
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4171
  br i1 %30, label %35, label %31, !dbg !4172

31:                                               ; preds = %7
  %p32fix.8 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void %p32fix.8(ptr noundef nonnull %15, ptr noundef %2) #20, !dbg !4173
  br label %35, !dbg !4174

32:                                               ; preds = %3
  %33 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4175
  %34 = tail call ptr @BtlTask_AddBefore(ptr noundef %33, ptr noundef %1, ptr noundef %2) #21, !dbg !4177
    #dbg_value(ptr addrspace(271) poison, !4121, !DIExpression(), !4122)
  br label %35

35:                                               ; preds = %31, %7, %32
  %36 = phi ptr [ %34, %32 ], [ %15, %7 ], [ %15, %31 ]
    #dbg_value(ptr addrspace(271) poison, !4121, !DIExpression(), !4122)
  ret ptr %36, !dbg !4178
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTask_AddBefore(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4179 {
    #dbg_value(ptr %0, !4183, !DIExpression(), !4188)
    #dbg_value(ptr %1, !4184, !DIExpression(), !4188)
    #dbg_value(ptr %2, !4185, !DIExpression(), !4188)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4189
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4190
    #dbg_value(ptr addrspace(271) %5, !4186, !DIExpression(), !4188)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !4191
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4192
    #dbg_value(ptr addrspace(271) %7, !4187, !DIExpression(), !4188)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4193
  br i1 %8, label %72, label %9, !dbg !4195

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !4196
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4196
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !4198
  br i1 %12, label %13, label %40, !dbg !4199

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4200
    #dbg_value(ptr %14, !4024, !DIExpression(), !4202)
    #dbg_value(ptr %1, !4025, !DIExpression(), !4202)
    #dbg_value(ptr %2, !4026, !DIExpression(), !4202)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !4204
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !4205
    #dbg_value(ptr addrspace(271) %16, !4027, !DIExpression(), !4202)
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !4206
  store ptr addrspace(271) %16, ptr %17, align 4, !dbg !4207
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !4208
  store ptr addrspace(271) %16, ptr %18, align 4, !dbg !4209
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !4210
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !4211
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !4212
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !4213
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 52, !dbg !4214
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !4215
  store ptr addrspace(271) %22, ptr %15, align 4, !dbg !4216
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !4217
  %23 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4218
    #dbg_value(ptr %23, !4044, !DIExpression(), !4219)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4219)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4219)
  store i8 -4, ptr %23, align 4, !dbg !4221
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 16, !dbg !4222
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 28, !dbg !4223
  store float 1.000000e+00, ptr %25, align 4, !dbg !4224
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 1, !dbg !4225
  store i8 0, ptr %26, align 1, !dbg !4226
  %27 = getelementptr inbounds nuw i8, ptr %23, i64 36, !dbg !4227
  store ptr addrspace(271) null, ptr %27, align 4, !dbg !4228
  %28 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4229
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 40, !dbg !4230
  store ptr addrspace(271) %28, ptr %29, align 4, !dbg !4231
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !4232
  store i32 0, ptr %30, align 4, !dbg !4233
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !4234
  store i16 0, ptr %31, align 4, !dbg !4235
  %32 = getelementptr inbounds nuw i8, ptr %23, i64 10, !dbg !4236
  store i8 0, ptr %32, align 2, !dbg !4237
  %33 = getelementptr inbounds nuw i8, ptr %23, i64 11, !dbg !4238
  store i8 0, ptr %33, align 1, !dbg !4239
  %34 = getelementptr inbounds nuw i8, ptr %23, i64 24, !dbg !4240
  store float 0.000000e+00, ptr %34, align 4, !dbg !4241
  %35 = getelementptr inbounds nuw i8, ptr %23, i64 20, !dbg !4242
  store float 0.000000e+00, ptr %35, align 4, !dbg !4243
  store float 0.000000e+00, ptr %24, align 4, !dbg !4244
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4245
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !4245
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !4246
  br i1 %38, label %72, label %39, !dbg !4247

39:                                               ; preds = %13
  %p32fix.9 = addrspacecast ptr addrspace(271) %37 to ptr
  tail call void %p32fix.9(ptr noundef nonnull %23, ptr noundef %2) #20, !dbg !4248
  br label %72, !dbg !4249

40:                                               ; preds = %9
  %41 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4250
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !4251
  store ptr addrspace(271) %41, ptr addrspace(271) %42, align 4, !dbg !4252
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !4253
  %44 = load ptr addrspace(271), ptr %43, align 4, !dbg !4254
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !4255
  store ptr addrspace(271) %44, ptr addrspace(271) %45, align 4, !dbg !4256
  %46 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4257
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !4259
  %48 = icmp eq ptr %0, %47, !dbg !4260
  br i1 %48, label %49, label %50, !dbg !4261

49:                                               ; preds = %40
  store ptr addrspace(271) %7, ptr addrspace(271) %10, align 4, !dbg !4262
  br label %52, !dbg !4264

50:                                               ; preds = %40
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !4265
  store ptr addrspace(271) %7, ptr addrspace(271) %51, align 4, !dbg !4267
  br label %52

52:                                               ; preds = %50, %49
  store ptr addrspace(271) %7, ptr %43, align 4, !dbg !4268
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !4269
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !4270
  store ptr addrspace(271) %54, ptr addrspace(271) %6, align 4, !dbg !4271
  store ptr addrspace(271) null, ptr addrspace(271) %53, align 4, !dbg !4272
  %55 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4273
    #dbg_value(ptr %55, !4044, !DIExpression(), !4274)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4274)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4274)
  store i8 -4, ptr %55, align 4, !dbg !4276
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 16, !dbg !4277
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 28, !dbg !4278
  store float 1.000000e+00, ptr %57, align 4, !dbg !4279
  %58 = getelementptr inbounds nuw i8, ptr %55, i64 1, !dbg !4280
  store i8 0, ptr %58, align 1, !dbg !4281
  %59 = getelementptr inbounds nuw i8, ptr %55, i64 36, !dbg !4282
  store ptr addrspace(271) null, ptr %59, align 4, !dbg !4283
  %60 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4284
  %61 = getelementptr inbounds nuw i8, ptr %55, i64 40, !dbg !4285
  store ptr addrspace(271) %60, ptr %61, align 4, !dbg !4286
  %62 = getelementptr inbounds nuw i8, ptr %55, i64 4, !dbg !4287
  store i32 0, ptr %62, align 4, !dbg !4288
  %63 = getelementptr inbounds nuw i8, ptr %55, i64 8, !dbg !4289
  store i16 0, ptr %63, align 4, !dbg !4290
  %64 = getelementptr inbounds nuw i8, ptr %55, i64 10, !dbg !4291
  store i8 0, ptr %64, align 2, !dbg !4292
  %65 = getelementptr inbounds nuw i8, ptr %55, i64 11, !dbg !4293
  store i8 0, ptr %65, align 1, !dbg !4294
  %66 = getelementptr inbounds nuw i8, ptr %55, i64 24, !dbg !4295
  store float 0.000000e+00, ptr %66, align 4, !dbg !4296
  %67 = getelementptr inbounds nuw i8, ptr %55, i64 20, !dbg !4297
  store float 0.000000e+00, ptr %67, align 4, !dbg !4298
  store float 0.000000e+00, ptr %56, align 4, !dbg !4299
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4300
  %69 = load ptr addrspace(271), ptr %68, align 4, !dbg !4300
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !4301
  br i1 %70, label %72, label %71, !dbg !4302

71:                                               ; preds = %52
  %p32fix.10 = addrspacecast ptr addrspace(271) %69 to ptr
  tail call void %p32fix.10(ptr noundef nonnull %55, ptr noundef %2) #20, !dbg !4303
  br label %72, !dbg !4304

72:                                               ; preds = %71, %52, %39, %13, %3
  %73 = phi ptr [ %23, %39 ], [ null, %3 ], [ %23, %13 ], [ %55, %52 ], [ %55, %71 ], !dbg !4188
  ret ptr %73, !dbg !4305
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTaskList_AddTail(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4306 {
    #dbg_value(ptr %0, !4308, !DIExpression(), !4312)
    #dbg_value(ptr %1, !4309, !DIExpression(), !4312)
    #dbg_value(ptr %2, !4310, !DIExpression(), !4312)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4313
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4313
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4315
  br i1 %6, label %7, label %32, !dbg !4316

7:                                                ; preds = %3
    #dbg_value(ptr %0, !4024, !DIExpression(), !4317)
    #dbg_value(ptr %1, !4025, !DIExpression(), !4317)
    #dbg_value(ptr %2, !4026, !DIExpression(), !4317)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4320
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !4321
    #dbg_value(ptr addrspace(271) %9, !4027, !DIExpression(), !4317)
  store ptr addrspace(271) %9, ptr %4, align 4, !dbg !4322
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4323
  store ptr addrspace(271) %9, ptr %10, align 4, !dbg !4324
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !4325
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !4326
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !4327
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !4328
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !4329
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !4330
  store ptr addrspace(271) %14, ptr %8, align 4, !dbg !4331
  store ptr addrspace(271) null, ptr addrspace(271) %13, align 4, !dbg !4332
  %15 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4333
    #dbg_value(ptr %15, !4044, !DIExpression(), !4334)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4334)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4334)
  store i8 -4, ptr %15, align 4, !dbg !4336
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !4337
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !4338
  store float 1.000000e+00, ptr %17, align 4, !dbg !4339
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 1, !dbg !4340
  store i8 0, ptr %18, align 1, !dbg !4341
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !4342
  store ptr addrspace(271) null, ptr %19, align 4, !dbg !4343
  %20 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4344
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !4345
  store ptr addrspace(271) %20, ptr %21, align 4, !dbg !4346
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !4347
  store i32 0, ptr %22, align 4, !dbg !4348
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !4349
  store i16 0, ptr %23, align 4, !dbg !4350
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 10, !dbg !4351
  store i8 0, ptr %24, align 2, !dbg !4352
  %25 = getelementptr inbounds nuw i8, ptr %15, i64 11, !dbg !4353
  store i8 0, ptr %25, align 1, !dbg !4354
  %26 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !4355
  store float 0.000000e+00, ptr %26, align 4, !dbg !4356
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !4357
  store float 0.000000e+00, ptr %27, align 4, !dbg !4358
  store float 0.000000e+00, ptr %16, align 4, !dbg !4359
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4360
  %29 = load ptr addrspace(271), ptr %28, align 4, !dbg !4360
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4361
  br i1 %30, label %35, label %31, !dbg !4362

31:                                               ; preds = %7
  %p32fix.11 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void %p32fix.11(ptr noundef nonnull %15, ptr noundef %2) #20, !dbg !4363
  br label %35, !dbg !4364

32:                                               ; preds = %3
  %33 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4365
  %34 = tail call ptr @BtlTask_AddAfter(ptr noundef %33, ptr noundef %1, ptr noundef %2) #21, !dbg !4367
    #dbg_value(ptr addrspace(271) poison, !4311, !DIExpression(), !4312)
  br label %35

35:                                               ; preds = %31, %7, %32
  %36 = phi ptr [ %34, %32 ], [ %15, %7 ], [ %15, %31 ]
    #dbg_value(ptr addrspace(271) poison, !4311, !DIExpression(), !4312)
  ret ptr %36, !dbg !4368
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTask_AddAfter(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !4369 {
    #dbg_value(ptr %0, !4371, !DIExpression(), !4377)
    #dbg_value(ptr %1, !4372, !DIExpression(), !4377)
    #dbg_value(ptr %2, !4373, !DIExpression(), !4377)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4378
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4379
    #dbg_value(ptr addrspace(271) %5, !4374, !DIExpression(), !4377)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !4380
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !4381
    #dbg_value(ptr addrspace(271) %7, !4375, !DIExpression(), !4377)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4382
  br i1 %8, label %74, label %9, !dbg !4384

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !4385
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4385
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !4387
  br i1 %12, label %13, label %40, !dbg !4388

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4389
    #dbg_value(ptr %14, !4024, !DIExpression(), !4391)
    #dbg_value(ptr %1, !4025, !DIExpression(), !4391)
    #dbg_value(ptr %2, !4026, !DIExpression(), !4391)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !4393
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !4394
    #dbg_value(ptr addrspace(271) %16, !4027, !DIExpression(), !4391)
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !4395
  store ptr addrspace(271) %16, ptr %17, align 4, !dbg !4396
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !4397
  store ptr addrspace(271) %16, ptr %18, align 4, !dbg !4398
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !4399
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !4400
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !4401
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !4402
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 52, !dbg !4403
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !4404
  store ptr addrspace(271) %22, ptr %15, align 4, !dbg !4405
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !4406
  %23 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4407
    #dbg_value(ptr %23, !4044, !DIExpression(), !4408)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4408)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4408)
  store i8 -4, ptr %23, align 4, !dbg !4410
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 16, !dbg !4411
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 28, !dbg !4412
  store float 1.000000e+00, ptr %25, align 4, !dbg !4413
  %26 = getelementptr inbounds nuw i8, ptr %23, i64 1, !dbg !4414
  store i8 0, ptr %26, align 1, !dbg !4415
  %27 = getelementptr inbounds nuw i8, ptr %23, i64 36, !dbg !4416
  store ptr addrspace(271) null, ptr %27, align 4, !dbg !4417
  %28 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4418
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 40, !dbg !4419
  store ptr addrspace(271) %28, ptr %29, align 4, !dbg !4420
  %30 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !4421
  store i32 0, ptr %30, align 4, !dbg !4422
  %31 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !4423
  store i16 0, ptr %31, align 4, !dbg !4424
  %32 = getelementptr inbounds nuw i8, ptr %23, i64 10, !dbg !4425
  store i8 0, ptr %32, align 2, !dbg !4426
  %33 = getelementptr inbounds nuw i8, ptr %23, i64 11, !dbg !4427
  store i8 0, ptr %33, align 1, !dbg !4428
  %34 = getelementptr inbounds nuw i8, ptr %23, i64 24, !dbg !4429
  store float 0.000000e+00, ptr %34, align 4, !dbg !4430
  %35 = getelementptr inbounds nuw i8, ptr %23, i64 20, !dbg !4431
  store float 0.000000e+00, ptr %35, align 4, !dbg !4432
  store float 0.000000e+00, ptr %24, align 4, !dbg !4433
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4434
  %37 = load ptr addrspace(271), ptr %36, align 4, !dbg !4434
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !4435
  br i1 %38, label %74, label %39, !dbg !4436

39:                                               ; preds = %13
  %p32fix.12 = addrspacecast ptr addrspace(271) %37 to ptr
  tail call void %p32fix.12(ptr noundef nonnull %23, ptr noundef %2) #20, !dbg !4437
  br label %74, !dbg !4438

40:                                               ; preds = %9
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !4439
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !4440
    #dbg_value(ptr addrspace(271) %42, !4376, !DIExpression(), !4377)
  %43 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4441
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !4442
  store ptr addrspace(271) %43, ptr addrspace(271) %44, align 4, !dbg !4443
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !4444
  store ptr addrspace(271) %42, ptr addrspace(271) %45, align 4, !dbg !4445
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !4446
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !4446
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4448
  %49 = icmp eq ptr %0, %48, !dbg !4449
  br i1 %49, label %50, label %51, !dbg !4450

50:                                               ; preds = %40
  store ptr addrspace(271) %7, ptr addrspace(271) %46, align 4, !dbg !4451
  br label %54, !dbg !4453

51:                                               ; preds = %40
  %52 = load ptr addrspace(271), ptr %41, align 4, !dbg !4454
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 44, !dbg !4456
  store ptr addrspace(271) %7, ptr addrspace(271) %53, align 4, !dbg !4457
  br label %54

54:                                               ; preds = %51, %50
  store ptr addrspace(271) %7, ptr %41, align 4, !dbg !4458
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !4459
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !4460
  store ptr addrspace(271) %56, ptr addrspace(271) %6, align 4, !dbg !4461
  store ptr addrspace(271) null, ptr addrspace(271) %55, align 4, !dbg !4462
  %57 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4463
    #dbg_value(ptr %57, !4044, !DIExpression(), !4464)
    #dbg_value(ptr %1, !4049, !DIExpression(), !4464)
    #dbg_value(ptr %2, !4050, !DIExpression(), !4464)
  store i8 -4, ptr %57, align 4, !dbg !4466
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 16, !dbg !4467
  %59 = getelementptr inbounds nuw i8, ptr %57, i64 28, !dbg !4468
  store float 1.000000e+00, ptr %59, align 4, !dbg !4469
  %60 = getelementptr inbounds nuw i8, ptr %57, i64 1, !dbg !4470
  store i8 0, ptr %60, align 1, !dbg !4471
  %61 = getelementptr inbounds nuw i8, ptr %57, i64 36, !dbg !4472
  store ptr addrspace(271) null, ptr %61, align 4, !dbg !4473
  %62 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4474
  %63 = getelementptr inbounds nuw i8, ptr %57, i64 40, !dbg !4475
  store ptr addrspace(271) %62, ptr %63, align 4, !dbg !4476
  %64 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !4477
  store i32 0, ptr %64, align 4, !dbg !4478
  %65 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !4479
  store i16 0, ptr %65, align 4, !dbg !4480
  %66 = getelementptr inbounds nuw i8, ptr %57, i64 10, !dbg !4481
  store i8 0, ptr %66, align 2, !dbg !4482
  %67 = getelementptr inbounds nuw i8, ptr %57, i64 11, !dbg !4483
  store i8 0, ptr %67, align 1, !dbg !4484
  %68 = getelementptr inbounds nuw i8, ptr %57, i64 24, !dbg !4485
  store float 0.000000e+00, ptr %68, align 4, !dbg !4486
  %69 = getelementptr inbounds nuw i8, ptr %57, i64 20, !dbg !4487
  store float 0.000000e+00, ptr %69, align 4, !dbg !4488
  store float 0.000000e+00, ptr %58, align 4, !dbg !4489
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4490
  %71 = load ptr addrspace(271), ptr %70, align 4, !dbg !4490
  %72 = icmp eq ptr addrspace(271) %71, null, !dbg !4491
  br i1 %72, label %74, label %73, !dbg !4492

73:                                               ; preds = %54
  %p32fix.13 = addrspacecast ptr addrspace(271) %71 to ptr
  tail call void %p32fix.13(ptr noundef nonnull %57, ptr noundef %2) #20, !dbg !4493
  br label %74, !dbg !4494

74:                                               ; preds = %73, %54, %39, %13, %3
  %75 = phi ptr [ %23, %39 ], [ null, %3 ], [ %23, %13 ], [ %57, %54 ], [ %57, %73 ], !dbg !4377
  ret ptr %75, !dbg !4495
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTask_AddAfterCur(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !4496 {
    #dbg_value(ptr %0, !4500, !DIExpression(), !4502)
    #dbg_value(ptr %1, !4501, !DIExpression(), !4502)
  %3 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !4503
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4503
  %5 = tail call ptr @BtlTask_AddAfter(ptr noundef %4, ptr noundef %0, ptr noundef %1) #21, !dbg !4504
  ret ptr %5, !dbg !4505
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlTask_AddBeforeCur(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !4506 {
    #dbg_value(ptr %0, !4508, !DIExpression(), !4510)
    #dbg_value(ptr %1, !4509, !DIExpression(), !4510)
  %3 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !4511
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4511
  %5 = tail call ptr @BtlTask_AddBefore(ptr noundef %4, ptr noundef %0, ptr noundef %1) #21, !dbg !4512
  ret ptr %5, !dbg !4513
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlTask_SetDeadCur() local_unnamed_addr #3 !dbg !4514 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !4515
    #dbg_value(ptr poison, !4516, !DIExpression(), !4519)
  %2 = load i8, ptr addrspace(271) %1, align 1, !dbg !4521
  %3 = or i8 %2, 1, !dbg !4522
  store i8 %3, ptr addrspace(271) %1, align 1, !dbg !4523
  ret void, !dbg !4524
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlTask_SetDead(ptr noundef captures(none) %0) local_unnamed_addr #10 !dbg !4517 {
    #dbg_value(ptr %0, !4516, !DIExpression(), !4525)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4526
  %3 = load i8, ptr addrspace(271) %2, align 1, !dbg !4527
  %4 = or i8 %3, 1, !dbg !4528
  store i8 %4, ptr addrspace(271) %2, align 1, !dbg !4529
  ret void, !dbg !4530
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTask_KillCur() local_unnamed_addr #1 !dbg !4531 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !4532
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4532
  tail call void @BtlTask_Kill(ptr noundef %2) #21, !dbg !4533
  ret void, !dbg !4534
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlTask_SetTagBits(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !4535 {
    #dbg_value(ptr %0, !4539, !DIExpression(), !4541)
    #dbg_value(i32 %1, !4540, !DIExpression(), !4541)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4542
  %4 = load i32, ptr %3, align 4, !dbg !4543
  %5 = or i32 %4, %1, !dbg !4544
  store i32 %5, ptr %3, align 4, !dbg !4545
  ret void, !dbg !4546
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlTask_SetPos(ptr noundef %0, ptr dead_on_return noundef %1) local_unnamed_addr #1 !dbg !4547 {
    #dbg_value(ptr %0, !4563, !DIExpression(), !4565)
    #dbg_value(ptr %1, !4564, !DIExpression(DW_OP_deref), !4565)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4566
  tail call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #20, !dbg !4567
  ret void, !dbg !4568
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlTask_SetOwnerTag(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #10 !dbg !4569 {
    #dbg_value(ptr %0, !4571, !DIExpression(), !4573)
    #dbg_value(i32 %1, !4572, !DIExpression(), !4573)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4574
  %4 = load i32, ptr %3, align 4, !dbg !4574
  %5 = and i32 %4, -32505857, !dbg !4575
  %6 = or i32 %5, %1, !dbg !4576
  store i32 %6, ptr %3, align 4, !dbg !4577
  ret void, !dbg !4578
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlTaskList_GetRoot() local_unnamed_addr #17 !dbg !4579 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskRoot, align 4, !dbg !4582
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4583
  ret ptr %2, !dbg !4584
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlTask_GetCurrent() local_unnamed_addr #17 !dbg !4585 {
  %1 = load ptr addrspace(271), ptr @gBtlTaskCur, align 4, !dbg !4588
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4589
  ret ptr %2, !dbg !4590
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlTask_GetParent(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !4591 {
    #dbg_value(ptr %0, !4595, !DIExpression(), !4596)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4597
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4597
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !4598
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4599
  ret ptr %5, !dbg !4600
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVram_Init() local_unnamed_addr #1 !dbg !4601 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 8204, i32 noundef 32, i32 noundef 0, i32 noundef 2) #20, !dbg !4602
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4603
  store ptr addrspace(271) %2, ptr @gEftVram, align 4, !dbg !4604
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 8204) #20, !dbg !4605
  %4 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4606
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8196, !dbg !4607
  store i32 11008, ptr addrspace(271) %5, align 4, !dbg !4608
  %6 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4609
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8200, !dbg !4610
  store i32 10752, ptr addrspace(271) %7, align 4, !dbg !4611
  ret void, !dbg !4612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVram_Term() local_unnamed_addr #1 !dbg !4613 {
  %1 = load i32, ptr @sPortVramPeak, align 4, !dbg !4614
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4615
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4616
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef 0) #20, !dbg !4617
  %4 = tail call ptr @memset(ptr noundef nonnull @sPortVramPeak, i32 noundef 0, i32 noundef 12) #20, !dbg !4618
  %5 = tail call ptr @memset(ptr noundef nonnull @sPortVramSaid, i32 noundef 0, i32 noundef 2) #20, !dbg !4619
  %6 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4620
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !4622
  br i1 %7, label %10, label %8, !dbg !4623

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !4624
  tail call void @Heap_Free(ptr noundef %9) #20, !dbg !4626
  store ptr addrspace(271) null, ptr @gEftVram, align 4, !dbg !4627
  br label %10, !dbg !4628

10:                                               ; preds = %8, %0
  ret void, !dbg !4629
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftVram_SetCursor(i32 noundef %0, i32 noundef %1) local_unnamed_addr #18 !dbg !4630 {
    #dbg_value(i32 %0, !4634, !DIExpression(), !4636)
    #dbg_value(i32 %1, !4635, !DIExpression(), !4636)
  %3 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4637
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8196, !dbg !4638
  store i32 %0, ptr addrspace(271) %4, align 4, !dbg !4639
  %5 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4640
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8200, !dbg !4641
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !4642
  ret void, !dbg !4643
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftVram_GetCursor(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #15 !dbg !4644 {
    #dbg_value(ptr %0, !4649, !DIExpression(), !4651)
    #dbg_value(ptr %1, !4650, !DIExpression(), !4651)
  %3 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4652
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8196, !dbg !4653
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4654
  store i32 %5, ptr %0, align 4, !dbg !4655
  %6 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4656
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8200, !dbg !4657
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4658
  store i32 %8, ptr %1, align 4, !dbg !4659
  ret void, !dbg !4660
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Port_VramRoom(i32 noundef %0, i32 noundef %1, ptr noundef nonnull captures(none) initializes((0, 4)) %2) unnamed_addr #1 !dbg !4661 {
    #dbg_value(i32 %0, !4665, !DIExpression(), !4670)
    #dbg_value(i32 %1, !4666, !DIExpression(), !4670)
    #dbg_value(ptr %2, !4667, !DIExpression(), !4670)
    #dbg_value(i32 -1, !4668, !DIExpression(), !4670)
  %4 = load i32, ptr @sPortClutTop, align 4, !dbg !4671
    #dbg_value(i32 %4, !4669, !DIExpression(), !4670)
  %5 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4672
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8200, !dbg !4673
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4674
  store i32 %7, ptr %2, align 4, !dbg !4675
  %8 = icmp eq i32 %1, 0, !dbg !4676
  %9 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4678
  br i1 %8, label %18, label %10, !dbg !4680

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8200, !dbg !4681
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !4681
  %13 = add nsw i32 %12, %1, !dbg !4682
  %14 = icmp sgt i32 %13, 11008, !dbg !4683
  br i1 %14, label %15, label %18, !dbg !4684

15:                                               ; preds = %10
  %16 = sub nsw i32 %4, %1, !dbg !4685
    #dbg_value(i32 %16, !4669, !DIExpression(), !4670)
  store i32 %16, ptr %2, align 4, !dbg !4687
  %17 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4678
  br label %18, !dbg !4688

18:                                               ; preds = %15, %10, %3
  %19 = phi i32 [ %16, %15 ], [ %7, %10 ], [ %7, %3 ]
  %20 = phi ptr addrspace(271) [ %17, %15 ], [ %9, %10 ], [ %9, %3 ], !dbg !4678
  %21 = phi i32 [ %16, %15 ], [ %4, %10 ], [ %4, %3 ], !dbg !4670
    #dbg_value(i32 %21, !4669, !DIExpression(), !4670)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8192, !dbg !4689
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4689
  %24 = icmp ugt i32 %23, 511, !dbg !4690
  br i1 %24, label %30, label %25, !dbg !4691

25:                                               ; preds = %18
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8196, !dbg !4692
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !4692
  %28 = add nsw i32 %27, %0, !dbg !4694
  %29 = icmp sgt i32 %28, %21, !dbg !4695
    #dbg_value(i32 poison, !4668, !DIExpression(), !4670)
  br i1 %29, label %33, label %43, !dbg !4696

30:                                               ; preds = %18
    #dbg_value(i32 0, !4668, !DIExpression(), !4670)
  %31 = load i8, ptr @sPortVramSaid, align 1, !dbg !4698
  %32 = icmp eq i8 %31, 0, !dbg !4701
  br i1 %32, label %36, label %67, !dbg !4702

33:                                               ; preds = %25
  %34 = load i8, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4698
  %35 = icmp eq i8 %34, 0, !dbg !4703
  br i1 %35, label %38, label %67, !dbg !4704

36:                                               ; preds = %30
  store i8 1, ptr @sPortVramSaid, align 1, !dbg !4705
  %37 = add nsw i32 %23, 1, !dbg !4707
  br label %39, !dbg !4708

38:                                               ; preds = %33
  store i8 1, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4709
  br label %39, !dbg !4708

39:                                               ; preds = %38, %36
  %40 = phi i32 [ 0, %36 ], [ 1, %38 ]
  %41 = phi i32 [ 512, %36 ], [ %21, %38 ], !dbg !4708
  %42 = phi i32 [ %37, %36 ], [ %28, %38 ], !dbg !4708
  tail call void @Port_VramFull(i32 noundef %40, i32 noundef %42, i32 noundef %41) #20, !dbg !4710
  br label %67, !dbg !4711

43:                                               ; preds = %25
  store i32 %21, ptr @sPortClutTop, align 4, !dbg !4712
  %44 = load i32, ptr @sPortVramPeak, align 4, !dbg !4713
  %45 = icmp slt i32 %23, %44, !dbg !4715
  br i1 %45, label %49, label %46, !dbg !4716

46:                                               ; preds = %43
  %47 = add nuw nsw i32 %23, 1, !dbg !4717
  store i32 %47, ptr @sPortVramPeak, align 4, !dbg !4718
  %48 = load i32, ptr %2, align 4, !dbg !4720
  br label %49, !dbg !4722

49:                                               ; preds = %46, %43
  %50 = phi i32 [ %48, %46 ], [ %19, %43 ], !dbg !4720
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8200, !dbg !4723
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !4723
  %53 = icmp eq i32 %50, %21, !dbg !4724
  %54 = select i1 %53, i32 0, i32 %1, !dbg !4725
  %55 = sub i32 %52, %21, !dbg !4726
  %56 = add i32 %55, 2688, !dbg !4726
  %57 = add nsw i32 %56, %54, !dbg !4727
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4728
  %59 = icmp sgt i32 %57, %58, !dbg !4729
  br i1 %59, label %60, label %61, !dbg !4730

60:                                               ; preds = %49
  store i32 %57, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4731
  br label %61, !dbg !4733

61:                                               ; preds = %60, %49
  %62 = load i32, ptr addrspace(271) %26, align 4, !dbg !4734
  %63 = add nsw i32 %62, %0, !dbg !4736
  %64 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4737
  %65 = icmp sgt i32 %63, %64, !dbg !4738
  br i1 %65, label %66, label %67, !dbg !4739

66:                                               ; preds = %61
  store i32 %63, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4740
  br label %67, !dbg !4742

67:                                               ; preds = %33, %61, %66, %30, %39
  %68 = phi i32 [ 0, %30 ], [ 0, %39 ], [ 1, %66 ], [ 1, %61 ], [ 0, %33 ], !dbg !4670
  ret i32 %68, !dbg !4743
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @EftVram_AddImage(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !4744 {
    #dbg_value(ptr %0, !4746, !DIExpression(), !4753)
    #dbg_value(i32 %1, !4747, !DIExpression(), !4753)
    #dbg_value(i32 %2, !4748, !DIExpression(), !4753)
  %4 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4754
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8192, !dbg !4755
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !4755
  %7 = getelementptr inbounds nuw %struct.EftAeVramEntry, ptr addrspace(271) %4, i32 %6, !dbg !4756
    #dbg_value(ptr addrspace(271) %7, !4749, !DIExpression(), !4753)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4757
  %9 = load ptr addrspace(271), ptr %8, align 8, !dbg !4757
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !4759
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !4759
    #dbg_value(i32 %11, !4665, !DIExpression(), !4760)
    #dbg_value(i32 0, !4666, !DIExpression(), !4760)
    #dbg_value(ptr poison, !4667, !DIExpression(), !4760)
    #dbg_value(i32 -1, !4668, !DIExpression(), !4760)
  %12 = load i32, ptr @sPortClutTop, align 4, !dbg !4762
    #dbg_value(i32 %12, !4669, !DIExpression(), !4760)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8200, !dbg !4763
    #dbg_value(i32 poison, !4751, !DIExpression(), !4764)
  %14 = icmp ugt i32 %6, 511, !dbg !4765
  br i1 %14, label %20, label %15, !dbg !4766

15:                                               ; preds = %3
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8196, !dbg !4767
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !4767
  %18 = add nsw i32 %17, %11, !dbg !4768
  %19 = icmp sgt i32 %18, %12, !dbg !4769
    #dbg_value(i32 poison, !4668, !DIExpression(), !4760)
  br i1 %19, label %23, label %33, !dbg !4770

20:                                               ; preds = %3
    #dbg_value(i32 0, !4668, !DIExpression(), !4760)
  %21 = load i8, ptr @sPortVramSaid, align 1, !dbg !4771
  %22 = icmp eq i8 %21, 0, !dbg !4772
  br i1 %22, label %26, label %51, !dbg !4773

23:                                               ; preds = %15
  %24 = load i8, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4771
  %25 = icmp eq i8 %24, 0, !dbg !4774
  br i1 %25, label %28, label %51, !dbg !4775

26:                                               ; preds = %20
  store i8 1, ptr @sPortVramSaid, align 1, !dbg !4776
  %27 = add nsw i32 %6, 1, !dbg !4777
  br label %29, !dbg !4778

28:                                               ; preds = %23
  store i8 1, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4779
  br label %29, !dbg !4778

29:                                               ; preds = %28, %26
  %30 = phi i32 [ 0, %26 ], [ 1, %28 ]
  %31 = phi i32 [ 512, %26 ], [ %12, %28 ], !dbg !4778
  %32 = phi i32 [ %27, %26 ], [ %18, %28 ], !dbg !4778
  tail call void @Port_VramFull(i32 noundef %30, i32 noundef %32, i32 noundef %31) #20, !dbg !4780
  br label %51, !dbg !4781

33:                                               ; preds = %15
  %34 = load i32, ptr @sPortVramPeak, align 4, !dbg !4782
  %35 = icmp slt i32 %6, %34, !dbg !4783
  br i1 %35, label %38, label %36, !dbg !4784

36:                                               ; preds = %33
  %37 = add nuw nsw i32 %6, 1, !dbg !4785
  store i32 %37, ptr @sPortVramPeak, align 4, !dbg !4786
  br label %38, !dbg !4787

38:                                               ; preds = %36, %33
  %39 = load i32, ptr addrspace(271) %13, align 4, !dbg !4788
  %40 = sub i32 %39, %12, !dbg !4789
  %41 = add i32 %40, 2688, !dbg !4789
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4790
  %43 = icmp sgt i32 %41, %42, !dbg !4791
  br i1 %43, label %44, label %45, !dbg !4792

44:                                               ; preds = %38
  store i32 %41, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4793
  br label %45, !dbg !4794

45:                                               ; preds = %44, %38
  %46 = load i32, ptr addrspace(271) %16, align 4, !dbg !4795
  %47 = add nsw i32 %46, %11, !dbg !4796
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4797
  %49 = icmp sgt i32 %47, %48, !dbg !4798
  br i1 %49, label %50, label %53, !dbg !4799

50:                                               ; preds = %45
  store i32 %47, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4800
  br label %53, !dbg !4801

51:                                               ; preds = %23, %29, %20
  %52 = load i64, ptr %0, align 8, !dbg !4802
  br label %82

53:                                               ; preds = %45, %50
  %54 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4804
  store ptr addrspace(271) %54, ptr addrspace(271) %7, align 4, !dbg !4805
  %55 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4806
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8196, !dbg !4807
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !4808
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !4809
  store i32 %57, ptr addrspace(271) %58, align 4, !dbg !4810
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !4811
  store i32 1, ptr addrspace(271) %59, align 4, !dbg !4812
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !4813
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !4814
  %61 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4815
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8192, !dbg !4816
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !4817
  %64 = add i32 %63, 1, !dbg !4818
  store i32 %64, ptr addrspace(271) %62, align 4, !dbg !4819
  %65 = load i64, ptr %0, align 8, !dbg !4820
  %66 = and i64 %65, -2251782633832448, !dbg !4821
  store i64 %66, ptr %0, align 8, !dbg !4822
  %67 = zext i32 %1 to i64, !dbg !4823
  %68 = shl i64 %67, 34, !dbg !4824
  %69 = zext i32 %2 to i64, !dbg !4825
  %70 = shl i64 %69, 35, !dbg !4826
  %71 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4827
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8196, !dbg !4828
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !4828
  %74 = zext i32 %73 to i64, !dbg !4829
  %75 = or disjoint i64 %70, %74, !dbg !4830
  %76 = or i64 %68, %75, !dbg !4831
  %77 = or i64 %76, %66, !dbg !4831
    #dbg_value(i64 %77, !4750, !DIExpression(), !4753)
  %78 = load ptr addrspace(271), ptr %8, align 8, !dbg !4832
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 16, !dbg !4833
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !4833
  %81 = add nsw i32 %80, %73, !dbg !4834
  store i32 %81, ptr addrspace(271) %72, align 4, !dbg !4835
  br label %82, !dbg !4836

82:                                               ; preds = %51, %53
  %83 = phi i64 [ %77, %53 ], [ %52, %51 ]
  ret i64 %83, !dbg !4837
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 0, 4294967296) i64 @EftVram_AddClut(ptr noundef %0) local_unnamed_addr #1 !dbg !4838 {
  %2 = alloca i32, align 4, !DIAssignID !4847
    #dbg_assign(i1 poison, !4845, !DIExpression(), !4847, ptr %2, !DIExpression(), !4848)
    #dbg_value(ptr %0, !4842, !DIExpression(), !4849)
  %3 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4850
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8192, !dbg !4851
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4851
  %6 = getelementptr inbounds nuw %struct.EftAeVramEntry, ptr addrspace(271) %3, i32 %5, !dbg !4852
    #dbg_value(ptr addrspace(271) %6, !4843, !DIExpression(), !4849)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #22, !dbg !4853
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4854
  %8 = load ptr addrspace(271), ptr %7, align 8, !dbg !4854
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !4856
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !4856
  %11 = call fastcc i32 @Port_VramRoom(i32 noundef 0, i32 noundef %10, ptr noundef %2) #21, !dbg !4857
  %12 = icmp eq i32 %11, 0, !dbg !4858
  br i1 %12, label %13, label %17, !dbg !4859

13:                                               ; preds = %1
  %14 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4860
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8200, !dbg !4862
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !4863
  br label %32, !dbg !4864

17:                                               ; preds = %1
  %18 = load i32, ptr %2, align 4, !dbg !4865
  %19 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4867
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8200, !dbg !4868
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !4868
  %22 = icmp eq i32 %18, %21, !dbg !4869
  br i1 %22, label %34, label %23, !dbg !4870

23:                                               ; preds = %17
  %24 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4871
  store ptr addrspace(271) %24, ptr addrspace(271) %6, align 4, !dbg !4873
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4874
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !4875
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !4876
  store i32 %18, ptr addrspace(271) %26, align 4, !dbg !4877
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !4878
  store i32 2, ptr addrspace(271) %27, align 4, !dbg !4879
  %28 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4880
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8192, !dbg !4881
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !4882
  %31 = add i32 %30, 1, !dbg !4883
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !4884
  br label %32, !dbg !4885

32:                                               ; preds = %23, %13
  %33 = phi i32 [ %16, %13 ], [ %18, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22, !dbg !4886
  br label %53

34:                                               ; preds = %17
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #22, !dbg !4886
  %35 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4887
  store ptr addrspace(271) %35, ptr addrspace(271) %6, align 4, !dbg !4888
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !4889
  store i32 0, ptr addrspace(271) %36, align 4, !dbg !4890
  %37 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4891
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8200, !dbg !4892
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !4893
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !4894
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !4895
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !4896
  store i32 2, ptr addrspace(271) %41, align 4, !dbg !4897
  %42 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4898
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8192, !dbg !4899
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !4900
  %45 = add i32 %44, 1, !dbg !4901
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !4902
  %46 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4903
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8200, !dbg !4904
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !4905
    #dbg_value(i32 %48, !4844, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !4849)
  %49 = load ptr addrspace(271), ptr %7, align 8, !dbg !4906
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 20, !dbg !4907
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !4907
  %52 = add nsw i32 %51, %48, !dbg !4908
  store i32 %52, ptr addrspace(271) %47, align 4, !dbg !4909
  br label %53, !dbg !4910

53:                                               ; preds = %32, %34
  %54 = phi i32 [ %48, %34 ], [ %33, %32 ]
  %55 = zext i32 %54 to i64, !dbg !4849
  ret i64 %55, !dbg !4911
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @EftVram_AddTexAt(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !4912 {
    #dbg_value(ptr %0, !4916, !DIExpression(), !4924)
    #dbg_value(i32 %1, !4917, !DIExpression(), !4924)
    #dbg_value(i32 %2, !4918, !DIExpression(), !4924)
    #dbg_value(i32 %3, !4919, !DIExpression(), !4924)
    #dbg_value(i32 %4, !4920, !DIExpression(), !4924)
  %6 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4925
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8192, !dbg !4926
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !4926
  %9 = getelementptr inbounds nuw %struct.EftAeVramEntry, ptr addrspace(271) %6, i32 %8, !dbg !4927
    #dbg_value(ptr addrspace(271) %9, !4921, !DIExpression(), !4924)
    #dbg_value(i32 0, !4665, !DIExpression(), !4928)
    #dbg_value(i32 0, !4666, !DIExpression(), !4928)
    #dbg_value(ptr poison, !4667, !DIExpression(), !4928)
    #dbg_value(i32 -1, !4668, !DIExpression(), !4928)
  %10 = load i32, ptr @sPortClutTop, align 4, !dbg !4931
    #dbg_value(i32 %10, !4669, !DIExpression(), !4928)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8200, !dbg !4932
    #dbg_value(i32 poison, !4922, !DIExpression(), !4933)
  %12 = icmp ugt i32 %8, 511, !dbg !4934
  br i1 %12, label %17, label %13, !dbg !4935

13:                                               ; preds = %5
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8196, !dbg !4936
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !4936
  %16 = icmp sgt i32 %15, %10, !dbg !4937
    #dbg_value(i32 poison, !4668, !DIExpression(), !4928)
  br i1 %16, label %20, label %30, !dbg !4938

17:                                               ; preds = %5
    #dbg_value(i32 0, !4668, !DIExpression(), !4928)
  %18 = load i8, ptr @sPortVramSaid, align 1, !dbg !4939
  %19 = icmp eq i8 %18, 0, !dbg !4940
  br i1 %19, label %23, label %47, !dbg !4941

20:                                               ; preds = %13
  %21 = load i8, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4939
  %22 = icmp eq i8 %21, 0, !dbg !4942
  br i1 %22, label %25, label %47, !dbg !4943

23:                                               ; preds = %17
  store i8 1, ptr @sPortVramSaid, align 1, !dbg !4944
  %24 = add nsw i32 %8, 1, !dbg !4945
  br label %26, !dbg !4946

25:                                               ; preds = %20
  store i8 1, ptr getelementptr inbounds nuw (i8, ptr @sPortVramSaid, i64 1), align 1, !dbg !4947
  br label %26, !dbg !4946

26:                                               ; preds = %25, %23
  %27 = phi i32 [ 0, %23 ], [ 1, %25 ]
  %28 = phi i32 [ 512, %23 ], [ %10, %25 ], !dbg !4946
  %29 = phi i32 [ %24, %23 ], [ %15, %25 ], !dbg !4946
  tail call void @Port_VramFull(i32 noundef %27, i32 noundef %29, i32 noundef %28) #20, !dbg !4948
  br label %47, !dbg !4949

30:                                               ; preds = %13
  %31 = load i32, ptr @sPortVramPeak, align 4, !dbg !4950
  %32 = icmp slt i32 %8, %31, !dbg !4951
  br i1 %32, label %35, label %33, !dbg !4952

33:                                               ; preds = %30
  %34 = add nuw nsw i32 %8, 1, !dbg !4953
  store i32 %34, ptr @sPortVramPeak, align 4, !dbg !4954
  br label %35, !dbg !4955

35:                                               ; preds = %33, %30
  %36 = load i32, ptr addrspace(271) %11, align 4, !dbg !4956
  %37 = sub i32 %36, %10, !dbg !4957
  %38 = add i32 %37, 2688, !dbg !4957
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4958
  %40 = icmp sgt i32 %38, %39, !dbg !4959
  br i1 %40, label %41, label %42, !dbg !4960

41:                                               ; preds = %35
  store i32 %38, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 4), align 4, !dbg !4961
  br label %42, !dbg !4962

42:                                               ; preds = %41, %35
  %43 = load i32, ptr addrspace(271) %14, align 4, !dbg !4963
  %44 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4964
  %45 = icmp sgt i32 %43, %44, !dbg !4965
  br i1 %45, label %46, label %49, !dbg !4966

46:                                               ; preds = %42
  store i32 %43, ptr getelementptr inbounds nuw (i8, ptr @sPortVramPeak, i64 8), align 4, !dbg !4967
  br label %49, !dbg !4968

47:                                               ; preds = %20, %26, %17
  %48 = load i64, ptr %0, align 8, !dbg !4969
  br label %71

49:                                               ; preds = %42, %46
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !4971
  store i32 3, ptr addrspace(271) %50, align 4, !dbg !4972
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !4973
  store i32 %1, ptr addrspace(271) %51, align 4, !dbg !4974
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !4975
  store i32 %2, ptr addrspace(271) %52, align 4, !dbg !4976
  %53 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4977
  store ptr addrspace(271) %53, ptr addrspace(271) %9, align 4, !dbg !4978
  %54 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !4979
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 8192, !dbg !4980
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !4981
  %57 = add i32 %56, 1, !dbg !4982
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !4983
  %58 = load i64, ptr %0, align 8, !dbg !4984
  %59 = and i64 %58, -2251782633832448, !dbg !4985
  store i64 %59, ptr %0, align 8, !dbg !4986
  %60 = zext i32 %3 to i64, !dbg !4987
  %61 = shl i64 %60, 34, !dbg !4988
  %62 = zext i32 %4 to i64, !dbg !4989
  %63 = shl i64 %62, 35, !dbg !4990
  %64 = zext i32 %1 to i64, !dbg !4991
  %65 = or disjoint i64 %63, %64, !dbg !4992
  %66 = zext i32 %2 to i64, !dbg !4993
  %67 = shl i64 %66, 37, !dbg !4994
  %68 = or i64 %61, %67, !dbg !4995
  %69 = or i64 %68, %65, !dbg !4996
  %70 = or i64 %69, %59, !dbg !4996
  br label %71, !dbg !4997

71:                                               ; preds = %47, %49
  %72 = phi i64 [ %70, %49 ], [ %48, %47 ]
  ret i64 %72, !dbg !4998
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Keep32(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !4999 {
    #dbg_value(ptr %0, !5003, !DIExpression(), !5007)
    #dbg_value(i32 %1, !5004, !DIExpression(), !5007)
    #dbg_value(i32 %2, !5005, !DIExpression(), !5007)
    #dbg_value(i32 0, !5006, !DIExpression(), !5007)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 512
  %5 = load i32, ptr %4, align 8, !dbg !5008
  %6 = icmp sgt i32 %5, 0, !dbg !5010
  br i1 %6, label %7, label %15, !dbg !5011

7:                                                ; preds = %3, %7
  %8 = phi i64 [ %11, %7 ], [ 0, %3 ]
    #dbg_value(i64 %8, !5006, !DIExpression(), !5007)
  %9 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %8, !dbg !5012
  %10 = tail call i64 @EftVram_AddTex(ptr noundef %9, i32 noundef %1, i32 noundef %2) #21, !dbg !5014
  store i64 %10, ptr %9, align 8, !dbg !5015
  %11 = add nuw nsw i64 %8, 1, !dbg !5016
    #dbg_value(i64 %11, !5006, !DIExpression(), !5007)
  %12 = load i32, ptr %4, align 8, !dbg !5008
  %13 = sext i32 %12 to i64, !dbg !5017
  %14 = icmp slt i64 %11, %13, !dbg !5017
  br i1 %14, label %7, label %15, !dbg !5018, !llvm.loop !5019

15:                                               ; preds = %7, %3
  ret void, !dbg !5022
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Keep4(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !5023 {
    #dbg_value(ptr %0, !5034, !DIExpression(), !5038)
    #dbg_value(i32 %1, !5035, !DIExpression(), !5038)
    #dbg_value(i32 %2, !5036, !DIExpression(), !5038)
    #dbg_value(i32 0, !5037, !DIExpression(), !5038)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %5 = load i32, ptr %4, align 8, !dbg !5039
  %6 = icmp sgt i32 %5, 0, !dbg !5041
  br i1 %6, label %7, label %15, !dbg !5042

7:                                                ; preds = %3, %7
  %8 = phi i64 [ %11, %7 ], [ 0, %3 ]
    #dbg_value(i64 %8, !5037, !DIExpression(), !5038)
  %9 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %8, !dbg !5043
  %10 = tail call i64 @EftVram_AddTex(ptr noundef %9, i32 noundef %1, i32 noundef %2) #21, !dbg !5045
  store i64 %10, ptr %9, align 8, !dbg !5046
  %11 = add nuw nsw i64 %8, 1, !dbg !5047
    #dbg_value(i64 %11, !5037, !DIExpression(), !5038)
  %12 = load i32, ptr %4, align 8, !dbg !5039
  %13 = sext i32 %12 to i64, !dbg !5048
  %14 = icmp slt i64 %11, %13, !dbg !5048
  br i1 %14, label %7, label %15, !dbg !5049, !llvm.loop !5050

15:                                               ; preds = %7, %3
  ret void, !dbg !5053
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Keep8(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !5054 {
    #dbg_value(ptr %0, !5065, !DIExpression(), !5069)
    #dbg_value(i32 %1, !5066, !DIExpression(), !5069)
    #dbg_value(i32 %2, !5067, !DIExpression(), !5069)
    #dbg_value(i32 0, !5068, !DIExpression(), !5069)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %5 = load i32, ptr %4, align 8, !dbg !5070
  %6 = icmp sgt i32 %5, 0, !dbg !5072
  br i1 %6, label %7, label %15, !dbg !5073

7:                                                ; preds = %3, %7
  %8 = phi i64 [ %11, %7 ], [ 0, %3 ]
    #dbg_value(i64 %8, !5068, !DIExpression(), !5069)
  %9 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %8, !dbg !5074
  %10 = tail call i64 @EftVram_AddTex(ptr noundef %9, i32 noundef %1, i32 noundef %2) #21, !dbg !5076
  store i64 %10, ptr %9, align 8, !dbg !5077
  %11 = add nuw nsw i64 %8, 1, !dbg !5078
    #dbg_value(i64 %11, !5068, !DIExpression(), !5069)
  %12 = load i32, ptr %4, align 8, !dbg !5070
  %13 = sext i32 %12 to i64, !dbg !5079
  %14 = icmp slt i64 %11, %13, !dbg !5079
  br i1 %14, label %7, label %15, !dbg !5080, !llvm.loop !5081

15:                                               ; preds = %7, %3
  ret void, !dbg !5084
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Keep16(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !5085 {
    #dbg_value(ptr %0, !5096, !DIExpression(), !5100)
    #dbg_value(i32 %1, !5097, !DIExpression(), !5100)
    #dbg_value(i32 %2, !5098, !DIExpression(), !5100)
    #dbg_value(i32 0, !5099, !DIExpression(), !5100)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 256
  %5 = load i32, ptr %4, align 8, !dbg !5101
  %6 = icmp sgt i32 %5, 0, !dbg !5103
  br i1 %6, label %7, label %15, !dbg !5104

7:                                                ; preds = %3, %7
  %8 = phi i64 [ %11, %7 ], [ 0, %3 ]
    #dbg_value(i64 %8, !5099, !DIExpression(), !5100)
  %9 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %8, !dbg !5105
  %10 = tail call i64 @EftVram_AddTex(ptr noundef %9, i32 noundef %1, i32 noundef %2) #21, !dbg !5107
  store i64 %10, ptr %9, align 8, !dbg !5108
  %11 = add nuw nsw i64 %8, 1, !dbg !5109
    #dbg_value(i64 %11, !5099, !DIExpression(), !5100)
  %12 = load i32, ptr %4, align 8, !dbg !5101
  %13 = sext i32 %12 to i64, !dbg !5110
  %14 = icmp slt i64 %11, %13, !dbg !5110
  br i1 %14, label %7, label %15, !dbg !5111, !llvm.loop !5112

15:                                               ; preds = %7, %3
  ret void, !dbg !5115
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftVram_UploadAll() local_unnamed_addr #1 !dbg !5116 {
    #dbg_value(i32 0, !5118, !DIExpression(), !5124)
  %1 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !5125
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8192, !dbg !5126
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !5126
  %4 = icmp eq i32 %3, 0, !dbg !5127
  br i1 %4, label %32, label %5, !dbg !5128

5:                                                ; preds = %0, %23
  %6 = phi ptr addrspace(271) [ %28, %23 ], [ %1, %0 ]
  %7 = phi i32 [ %27, %23 ], [ 0, %0 ]
    #dbg_value(i32 %7, !5118, !DIExpression(), !5124)
  %8 = getelementptr inbounds nuw %struct.EftAeVramEntry, ptr addrspace(271) %6, i32 %7, !dbg !5129
    #dbg_value(ptr addrspace(271) %8, !5119, !DIExpression(), !5130)
    #dbg_value(i32 -1, !5122, !DIExpression(), !5130)
    #dbg_value(i32 -1, !5123, !DIExpression(), !5130)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !5131
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !5131
  %11 = and i32 %10, 1, !dbg !5133
  %12 = icmp eq i32 %11, 0, !dbg !5134
  br i1 %12, label %16, label %13, !dbg !5135

13:                                               ; preds = %5
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !5136
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !5138
    #dbg_value(i32 %15, !5123, !DIExpression(), !5130)
  br label %16, !dbg !5139

16:                                               ; preds = %13, %5
  %17 = phi i32 [ %15, %13 ], [ -1, %5 ], !dbg !5130
    #dbg_value(i32 %17, !5123, !DIExpression(), !5130)
  %18 = and i32 %10, 2, !dbg !5140
  %19 = icmp eq i32 %18, 0, !dbg !5142
  br i1 %19, label %23, label %20, !dbg !5143

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !5144
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !5146
    #dbg_value(i32 %22, !5122, !DIExpression(), !5130)
  br label %23, !dbg !5147

23:                                               ; preds = %20, %16
  %24 = phi i32 [ %22, %20 ], [ -1, %16 ], !dbg !5130
    #dbg_value(i32 %24, !5122, !DIExpression(), !5130)
  %25 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !5148
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !5149
  tail call void @EftVram_Upload(ptr noundef %26, i32 noundef %17, i32 noundef %24) #20, !dbg !5150
  %27 = add nuw i32 %7, 1, !dbg !5151
    #dbg_value(i32 %27, !5118, !DIExpression(), !5124)
  %28 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !5125
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8192, !dbg !5126
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !5126
  %31 = icmp ult i32 %27, %30, !dbg !5152
  br i1 %31, label %5, label %32, !dbg !5153, !llvm.loop !5154

32:                                               ; preds = %23, %0
  ret void, !dbg !5157
}

; Function Attrs: noimplicitfloat
declare !dbg !5158 dso_local void @EftVram_Upload(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftVram_Reset() local_unnamed_addr #18 !dbg !5161 {
  %1 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !5162
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8196, !dbg !5163
  store i32 11008, ptr addrspace(271) %2, align 4, !dbg !5164
  %3 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !5165
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8200, !dbg !5166
  store i32 10752, ptr addrspace(271) %4, align 4, !dbg !5167
  %5 = load ptr addrspace(271), ptr @gEftVram, align 4, !dbg !5168
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8192, !dbg !5169
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !5170
  store i32 13440, ptr @sPortClutTop, align 4, !dbg !5171
  ret void, !dbg !5172
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftTexSet_CheckCount(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5173 {
    #dbg_value(i32 %0, !5175, !DIExpression(), !5177)
    #dbg_value(i32 %1, !5176, !DIExpression(), !5177)
  ret void, !dbg !5178
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Load32(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !5179 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !5195
    #dbg_assign(i1 poison, !5185, !DIExpression(), !5195, ptr %3, !DIExpression(), !5196)
    #dbg_value(ptr %0, !5183, !DIExpression(), !5196)
    #dbg_value(ptr %1, !5184, !DIExpression(), !5196)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !5197
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 520) #20, !dbg !5198
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %1) #20, !dbg !5199
  %5 = load ptr addrspace(271), ptr %3, align 4, !dbg !5200
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !5201
    #dbg_value(i32 %6, !5193, !DIExpression(), !5196)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !5202
  store i32 %6, ptr %7, align 8, !dbg !5203
    #dbg_value(i32 0, !5194, !DIExpression(), !5196)
  %8 = icmp sgt i32 %6, 0, !dbg !5204
  br i1 %8, label %9, label %26, !dbg !5206

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  br label %11, !dbg !5206

11:                                               ; preds = %9, %11
  %12 = phi i64 [ 0, %9 ], [ %22, %11 ]
    #dbg_value(i64 %12, !5194, !DIExpression(), !5196)
  %13 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !5207
  %14 = trunc nuw nsw i64 %12 to i32, !dbg !5209
  %15 = getelementptr inbounds nuw %struct.EftAeImage, ptr addrspace(271) %13, i32 %14, !dbg !5209
  %16 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %12, !dbg !5210
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !5211
  store ptr addrspace(271) %15, ptr %17, align 8, !dbg !5212
  %18 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !5213
  %19 = getelementptr inbounds nuw %struct.EftAeImage, ptr addrspace(271) %18, i32 %14, !dbg !5214
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !5215
  %21 = load i64, ptr addrspace(271) %20, align 8, !dbg !5216
  store i64 %21, ptr %16, align 8, !dbg !5217
  %22 = add nuw nsw i64 %12, 1, !dbg !5218
    #dbg_value(i64 %22, !5194, !DIExpression(), !5196)
  %23 = load i32, ptr %7, align 8, !dbg !5219
  %24 = sext i32 %23 to i64, !dbg !5220
  %25 = icmp slt i64 %22, %24, !dbg !5220
  br i1 %25, label %11, label %26, !dbg !5221, !llvm.loop !5222

26:                                               ; preds = %11, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !5225
  ret void, !dbg !5226
}

; Function Attrs: noimplicitfloat
declare !dbg !5227 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftTexSet_Load4(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !5230 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !5239
    #dbg_assign(i1 poison, !5236, !DIExpression(), !5239, ptr %3, !DIExpression(), !5240)
    #dbg_value(ptr %0, !5234, !DIExpression(), !5240)
    #dbg_value(ptr %1, !5235, !DIExpression(), !5240)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #22, !dbg !5241
  %4 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 72) #20, !dbg !5242
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %1) #20, !dbg !5243
  %5 = load ptr addrspace(271), ptr %3, align 4, !dbg !5244
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !5245
    #dbg_value(i32 %6, !5237, !DIExpression(), !5240)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !5246
  store i32 %6, ptr %7, align 8, !dbg !5247
    #dbg_value(i32 0, !5238, !DIExpression(), !5240)
  %8 = icmp sgt i32 %6, 0, !dbg !5248
  br i1 %8, label %9, label %26, !dbg !5250

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  br label %11, !dbg !5250

11:                                               ; preds = %9, %11
  %12 = phi i64 [ 0, %9 ], [ %22, %11 ]
    #dbg_value(i64 %12, !5238, !DIExpression(), !5240)
  %13 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !5251
  %14 = trunc nuw nsw i64 %12 to i32, !dbg !5253
  %15 = getelementptr inbounds nuw %struct.EftAeImage, ptr addrspace(271) %13, i32 %14, !dbg !5253
  %16 = getelementptr inbounds nuw %struct.EftAeTex, ptr %0, i64 %12, !dbg !5254
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !5255
  store ptr addrspace(271) %15, ptr %17, align 8, !dbg !5256
  %18 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !5257
  %19 = getelementptr inbounds nuw %struct.EftAeImage, ptr addrspace(271) %18, i32 %14, !dbg !5258
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !5259
  %21 = load i64, ptr addrspace(271) %20, align 8, !dbg !5260
  store i64 %21, ptr %16, align 8, !dbg !5261
  %22 = add nuw nsw i64 %12, 1, !dbg !5262
    #dbg_value(i64 %22, !5238, !DIExpression(), !5240)
  %23 = load i32, ptr %7, align 8, !dbg !5263
  %24 = sext i32 %23 to i64, !dbg !5264
  %25 = icmp slt i64 %22, %24, !dbg !5264
  br i1 %25, label %11, label %26, !dbg !5265, !llvm.loop !5266

26:                                               ; preds = %11, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #22, !dbg !5269
  ret void, !dbg !5270
}

; Function Attrs: noimplicitfloat
declare !dbg !5271 dso_local void @EftGfx_UpdateClipPlanes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5272 dso_local ptr @EftGfx_GetClipPlanes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5275 dso_local i32 @ClipPoly_ClipPlane(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5278 dso_local void @ClipPoly_ProjectCur(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5281 dso_local void @Port_VramFull(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #19

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #14 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #16 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #17 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #18 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #19 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #20 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #21 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #22 = { nounwind }

!llvm.dbg.cu = !{!29}
!llvm.module.flags = !{!200, !201, !202, !203, !204, !205, !206}
!llvm.ident = !{!207}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 659, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/build/gen/src/src/battle/eft_ae.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 288, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 36)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 661, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 352, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 44)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 707, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 400, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 50)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 714, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 456, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 57)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1808, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 752, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 94)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "sPortVramPeak", scope: !29, file: !2, line: 1759, type: !199, isLocal: true, isDefinition: true)
!29 = distinct !DICompileUnit(language: DW_LANG_C89, file: !30, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !31, globals: !193, splitDebugInlining: false, nameTableKind: None)
!30 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!31 = !{!32, !36, !35, !39, !40, !65, !67, !87, !88, !101, !153, !139, !162, !80, !163, !33}
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !34, line: 17, baseType: !35)
!34 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!35 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !34, line: 14, baseType: !38)
!38 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprKey", file: !42, line: 160, baseType: !43)
!42 = !DIFile(filename: "include/battle/eft_ae.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprKey", file: !42, line: 153, size: 512, elements: !44)
!44 = !{!45, !54, !55, !56, !60, !61}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !43, file: !42, line: 154, baseType: !46, size: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !47, line: 13, baseType: !48)
!47 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !47, line: 8, size: 128, elements: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !48, file: !47, line: 9, baseType: !39, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !48, file: !47, line: 10, baseType: !39, size: 32, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !48, file: !47, line: 11, baseType: !39, size: 32, offset: 64)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !48, file: !47, line: 12, baseType: !39, size: 32, offset: 96)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !43, file: !42, line: 155, baseType: !46, size: 128, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !43, file: !42, line: 156, baseType: !46, size: 128, offset: 256)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !43, file: !42, line: 157, baseType: !57, size: 32, offset: 384)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 32, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 4)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !43, file: !42, line: 158, baseType: !33, size: 32, offset: 416)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !43, file: !42, line: 159, baseType: !62, size: 64, offset: 448)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 2)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !34, line: 18, baseType: !66)
!66 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeRegPkt", file: !2, line: 66, baseType: !69)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeRegPkt", file: !2, line: 60, size: 512, elements: !70)
!70 = !{!71, !83, !84, !85, !86}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !69, file: !2, line: 61, baseType: !72, size: 256)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAePktHead", file: !2, line: 57, baseType: !73)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAePktHead", file: !2, line: 50, size: 256, elements: !74)
!74 = !{!75, !76, !77, !78, !79, !82}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !73, file: !2, line: 51, baseType: !65, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !73, file: !2, line: 52, baseType: !65, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !73, file: !2, line: 53, baseType: !65, size: 32, offset: 64)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !73, file: !2, line: 54, baseType: !65, size: 32, offset: 96)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "gif0", scope: !73, file: !2, line: 55, baseType: !80, size: 64, offset: 128)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !34, line: 20, baseType: !81)
!81 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "gif1", scope: !73, file: !2, line: 56, baseType: !80, size: 64, offset: 192)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "data0", scope: !69, file: !2, line: 62, baseType: !80, size: 64, offset: 256)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "reg0", scope: !69, file: !2, line: 63, baseType: !80, size: 64, offset: 320)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "data1", scope: !69, file: !2, line: 64, baseType: !80, size: 64, offset: 384)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "reg1", scope: !69, file: !2, line: 65, baseType: !80, size: 64, offset: 448)
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !90, line: 24, baseType: !91)
!90 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !90, line: 19, size: 128, elements: !92)
!92 = !{!93, !96, !97, !99}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !91, file: !90, line: 20, baseType: !94, size: 16)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !34, line: 16, baseType: !95)
!95 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !91, file: !90, line: 21, baseType: !94, size: 16, offset: 16)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !91, file: !90, line: 22, baseType: !98, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !91, file: !90, line: 23, baseType: !100, size: 64, offset: 64)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 64, elements: !63)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!102 = !DISubroutineType(types: !103)
!103 = !{null, !104}
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTask", file: !42, line: 50, size: 512, elements: !106)
!106 = !{!107, !108, !109, !110, !111, !114, !115, !116, !117, !118, !131, !132, !147, !149, !150, !151, !152}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !105, file: !42, line: 51, baseType: !37, size: 8)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !105, file: !42, line: 52, baseType: !37, size: 8, offset: 8)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !105, file: !42, line: 53, baseType: !94, size: 16, offset: 16)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !105, file: !42, line: 54, baseType: !65, size: 32, offset: 32)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !105, file: !42, line: 55, baseType: !112, size: 16, offset: 64)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !34, line: 15, baseType: !113)
!113 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !105, file: !42, line: 56, baseType: !37, size: 8, offset: 80)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkB", scope: !105, file: !42, line: 57, baseType: !37, size: 8, offset: 88)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !105, file: !42, line: 58, baseType: !33, size: 32, offset: 96)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !105, file: !42, line: 59, baseType: !46, size: 128, offset: 128)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !105, file: !42, line: 60, baseType: !119, size: 32, offset: 256)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTaskList", file: !42, line: 70, size: 192, elements: !121)
!121 = !{!122, !125, !126, !127, !128, !129}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !120, file: !42, line: 71, baseType: !123, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTask", file: !42, line: 68, baseType: !105)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !120, file: !42, line: 72, baseType: !123, size: 32, offset: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !120, file: !42, line: 73, baseType: !123, size: 32, offset: 64)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !120, file: !42, line: 74, baseType: !123, size: 32, offset: 96)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "tasks", scope: !120, file: !42, line: 75, baseType: !123, size: 32, offset: 128)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !120, file: !42, line: 76, baseType: !130, size: 32, offset: 160)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !105, file: !42, line: 61, baseType: !119, size: 32, offset: 288)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !105, file: !42, line: 62, baseType: !133, size: 32, offset: 320)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 32)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTaskCls", file: !42, line: 34, baseType: !135)
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTaskCls", file: !42, line: 27, size: 192, elements: !136)
!136 = !{!137, !138, !143, !144, !145, !146}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !135, file: !42, line: 28, baseType: !101, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !135, file: !42, line: 29, baseType: !139, size: 32, offset: 32)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 32)
!140 = !DISubroutineType(types: !141)
!141 = !{null, !104, !142}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "term", scope: !135, file: !42, line: 30, baseType: !101, size: 32, offset: 64)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "postUpdate", scope: !135, file: !42, line: 31, baseType: !101, size: 32, offset: 96)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !135, file: !42, line: 32, baseType: !101, size: 32, offset: 128)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !135, file: !42, line: 33, baseType: !101, size: 32, offset: 160)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !105, file: !42, line: 63, baseType: !148, size: 32, offset: 352)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !105, file: !42, line: 64, baseType: !148, size: 32, offset: 384)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "nextFree", scope: !105, file: !42, line: 65, baseType: !148, size: 32, offset: 416)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !105, file: !42, line: 66, baseType: !130, size: 32, offset: 448)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !105, file: !42, line: 67, baseType: !33, size: 32, offset: 480)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTaskBits", file: !42, line: 46, baseType: !155)
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlTaskBits", file: !42, line: 42, size: 8, elements: !156)
!156 = !{!157, !158, !159}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "dead", scope: !155, file: !42, line: 43, baseType: !37, size: 1, flags: DIFlagBitField, extraData: i64 0)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "updated", scope: !155, file: !42, line: 44, baseType: !37, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "rest", scope: !155, file: !42, line: 45, baseType: !160, size: 6, offset: 2, flags: DIFlagBitField, extraData: i64 0)
!160 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !34, line: 13, baseType: !161)
!161 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 32)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTriPkt", file: !2, line: 93, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTriPkt", file: !2, line: 85, size: 1152, elements: !166)
!166 = !{!167, !168, !169, !170, !171, !191, !192}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !165, file: !2, line: 86, baseType: !72, size: 256)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !165, file: !2, line: 87, baseType: !80, size: 64, offset: 256)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !165, file: !2, line: 88, baseType: !80, size: 64, offset: 320)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "clamp", scope: !165, file: !2, line: 89, baseType: !80, size: 64, offset: 384)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !165, file: !2, line: 90, baseType: !172, size: 576, offset: 448)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !173, size: 576, elements: !189)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeGsVtx", file: !2, line: 82, baseType: !174)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeGsVtx", file: !2, line: 76, size: 192, elements: !175)
!175 = !{!176, !177, !179, !180, !181}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !174, file: !2, line: 77, baseType: !57, size: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !174, file: !2, line: 78, baseType: !178, size: 32, offset: 32)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !34, line: 21, baseType: !39)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !174, file: !2, line: 79, baseType: !178, size: 32, offset: 64)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !174, file: !2, line: 80, baseType: !178, size: 32, offset: 96)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "xyz", scope: !174, file: !2, line: 81, baseType: !182, size: 64, offset: 128)
!182 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeXyzf", file: !2, line: 74, baseType: !183)
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeXyzf", file: !2, line: 69, size: 64, elements: !184)
!184 = !{!185, !186, !187, !188}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !183, file: !2, line: 70, baseType: !80, size: 16, flags: DIFlagBitField, extraData: i64 0)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !183, file: !2, line: 71, baseType: !80, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !183, file: !2, line: 72, baseType: !80, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !183, file: !2, line: 73, baseType: !80, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!189 = !{!190}
!190 = !DISubrange(count: 3)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "clampEnd", scope: !165, file: !2, line: 91, baseType: !80, size: 64, offset: 1024)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !165, file: !2, line: 92, baseType: !80, size: 64, offset: 1088)
!193 = !{!0, !7, !12, !17, !22, !27, !194, !197}
!194 = !DIGlobalVariableExpression(var: !195, expr: !DIExpression())
!195 = distinct !DIGlobalVariable(name: "sPortVramSaid", scope: !29, file: !2, line: 1760, type: !196, isLocal: true, isDefinition: true)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 16, elements: !63)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(name: "sPortClutTop", scope: !29, file: !2, line: 1762, type: !33, isLocal: true, isDefinition: true)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !189)
!200 = !{i32 7, !"Dwarf Version", i32 4}
!201 = !{i32 2, !"Debug Info Version", i32 3}
!202 = !{i32 1, !"wchar_size", i32 2}
!203 = !{i32 8, !"PIC Level", i32 2}
!204 = !{i32 7, !"uwtable", i32 2}
!205 = !{i32 1, !"MaxTLSAlign", i32 65536}
!206 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!207 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!208 = distinct !DISubprogram(name: "EftSpr_IsOffScreen", scope: !2, file: !2, line: 185, type: !209, scopeLine: 185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !211, keyInstructions: true)
!209 = !DISubroutineType(types: !210)
!210 = !{!33, !33, !33, !33}
!211 = !{!212, !213, !214}
!212 = !DILocalVariable(name: "x", arg: 1, scope: !208, file: !2, line: 185, type: !33)
!213 = !DILocalVariable(name: "y", arg: 2, scope: !208, file: !2, line: 185, type: !33)
!214 = !DILocalVariable(name: "z", arg: 3, scope: !208, file: !2, line: 185, type: !33)
!215 = !DILocation(line: 0, scope: !208)
!216 = !DILocation(line: 186, column: 11, scope: !217, atomGroup: 1, atomRank: 2)
!217 = distinct !DILexicalBlock(scope: !208, file: !2, line: 186, column: 9)
!218 = !DILocation(line: 186, column: 11, scope: !217, atomGroup: 1, atomRank: 1)
!219 = !DILocation(line: 202, column: 1, scope: !208, atomGroup: 12, atomRank: 1)
!220 = distinct !DISubprogram(name: "EftSprAnim_InitPool", scope: !2, file: !2, line: 205, type: !221, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{null}
!223 = !DILocation(line: 206, column: 23, scope: !220, atomGroup: 1, atomRank: 3)
!224 = !DILocation(line: 206, column: 23, scope: !220, atomGroup: 1, atomRank: 2)
!225 = !DILocation(line: 206, column: 21, scope: !220, atomGroup: 1, atomRank: 1)
!226 = !DILocation(line: 207, column: 5, scope: !220)
!227 = !DILocation(line: 208, column: 1, scope: !220, atomGroup: 2, atomRank: 1)
!228 = !DISubprogram(name: "Heap_Alloc", scope: !2, file: !2, line: 122, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!229 = !DISubroutineType(types: !230)
!230 = !{!142, !33, !33, !33, !33}
!231 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 120, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubroutineType(types: !233)
!233 = !{!142, !142, !33, !65}
!234 = distinct !DISubprogram(name: "EftSprAnim_TermPool", scope: !2, file: !2, line: 211, type: !221, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!235 = !DILocation(line: 212, column: 15, scope: !234)
!236 = !DILocation(line: 212, column: 5, scope: !234)
!237 = !DILocation(line: 213, column: 21, scope: !234, atomGroup: 1, atomRank: 1)
!238 = !DILocation(line: 214, column: 1, scope: !234, atomGroup: 2, atomRank: 1)
!239 = !DISubprogram(name: "Heap_Free", scope: !2, file: !2, line: 123, type: !240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!240 = !DISubroutineType(types: !241)
!241 = !{null, !142}
!242 = distinct !DISubprogram(name: "EftSprAnim_AllocSlot", scope: !2, file: !2, line: 217, type: !243, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !298, keyInstructions: true)
!243 = !DISubroutineType(types: !244)
!244 = !{!245}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !246, size: 64)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprSlot", file: !42, line: 232, baseType: !247)
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprSlot", file: !42, line: 227, size: 12416, elements: !248)
!248 = !{!249, !295, !296, !297}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !247, file: !42, line: 228, baseType: !250, size: 12288)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !251, size: 12288, elements: !293)
!251 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprLayer", file: !42, line: 224, baseType: !252)
!252 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprLayer", file: !42, line: 207, size: 768, elements: !253)
!253 = !{!254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !292}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "loopStart", scope: !252, file: !42, line: 208, baseType: !178, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !252, file: !42, line: 209, baseType: !178, size: 32, offset: 32)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !252, file: !42, line: 210, baseType: !178, size: 32, offset: 64)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "lastFrame", scope: !252, file: !42, line: 211, baseType: !178, size: 32, offset: 96)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLen", scope: !252, file: !42, line: 212, baseType: !178, size: 32, offset: 128)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "fadeLeft", scope: !252, file: !42, line: 213, baseType: !178, size: 32, offset: 160)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !252, file: !42, line: 214, baseType: !178, size: 32, offset: 192)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "loops", scope: !252, file: !42, line: 215, baseType: !33, size: 32, offset: 224)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "rand1", scope: !252, file: !42, line: 216, baseType: !33, size: 32, offset: 256)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "rand2", scope: !252, file: !42, line: 217, baseType: !33, size: 32, offset: 288)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !252, file: !42, line: 218, baseType: !33, size: 32, offset: 320)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !252, file: !42, line: 219, baseType: !178, size: 32, offset: 352)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !252, file: !42, line: 220, baseType: !46, size: 128, offset: 384)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !252, file: !42, line: 221, baseType: !46, size: 128, offset: 512)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !252, file: !42, line: 222, baseType: !269, size: 32, offset: 640)
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 32)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprLayerDef", file: !42, line: 194, baseType: !271)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprLayerDef", file: !42, line: 174, size: 256, elements: !272)
!272 = !{!273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !271, file: !42, line: 175, baseType: !37, size: 8)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !271, file: !42, line: 176, baseType: !37, size: 8, offset: 8)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "otLayer", scope: !271, file: !42, line: 177, baseType: !37, size: 8, offset: 16)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !271, file: !42, line: 178, baseType: !37, size: 8, offset: 24)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !271, file: !42, line: 179, baseType: !37, size: 8, offset: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "loopEndKey", scope: !271, file: !42, line: 180, baseType: !37, size: 8, offset: 40)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "loopStartKey", scope: !271, file: !42, line: 181, baseType: !37, size: 8, offset: 48)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "loopCount", scope: !271, file: !42, line: 182, baseType: !160, size: 8, offset: 56)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !271, file: !42, line: 183, baseType: !112, size: 16, offset: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "jitterPeriod", scope: !271, file: !42, line: 184, baseType: !112, size: 16, offset: 80)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "grid", scope: !271, file: !42, line: 185, baseType: !160, size: 8, offset: 96)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "blinkOn", scope: !271, file: !42, line: 186, baseType: !160, size: 8, offset: 104)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "blinkOff", scope: !271, file: !42, line: 187, baseType: !160, size: 8, offset: 112)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "gridStep", scope: !271, file: !42, line: 188, baseType: !160, size: 8, offset: 120)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !271, file: !42, line: 189, baseType: !65, size: 32, offset: 128)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !271, file: !42, line: 190, baseType: !40, size: 32, offset: 160)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !271, file: !42, line: 191, baseType: !33, size: 32, offset: 192)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "jitterX", scope: !271, file: !42, line: 192, baseType: !112, size: 16, offset: 224)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "jitterY", scope: !271, file: !42, line: 193, baseType: !112, size: 16, offset: 240)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !252, file: !42, line: 223, baseType: !199, size: 96, offset: 672)
!293 = !{!294}
!294 = !DISubrange(count: 16)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !247, file: !42, line: 229, baseType: !33, size: 32, offset: 12288)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "flag", scope: !247, file: !42, line: 230, baseType: !33, size: 32, offset: 12320)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "unk608", scope: !247, file: !42, line: 231, baseType: !62, size: 64, offset: 12352)
!298 = !{!299, !300}
!299 = !DILocalVariable(name: "used", scope: !242, file: !2, line: 218, type: !32)
!300 = !DILocalVariable(name: "i", scope: !242, file: !2, line: 219, type: !33)
!301 = !DILocation(line: 218, column: 34, scope: !242)
!302 = !DILocation(line: 218, column: 51, scope: !242, atomGroup: 1, atomRank: 2)
!303 = !DILocation(line: 0, scope: !242)
!304 = !DILocation(line: 222, column: 13, scope: !305)
!305 = distinct !DILexicalBlock(scope: !306, file: !2, line: 222, column: 13)
!306 = distinct !DILexicalBlock(scope: !307, file: !2, line: 221, column: 30)
!307 = distinct !DILexicalBlock(scope: !242, file: !2, line: 221, column: 5)
!308 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 5, atomRank: 2)
!309 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 5, atomRank: 1)
!310 = !DILocation(line: 223, column: 19, scope: !311, atomGroup: 6, atomRank: 1)
!311 = distinct !DILexicalBlock(scope: !305, file: !2, line: 222, column: 25)
!312 = !DILocation(line: 224, column: 21, scope: !311)
!313 = !DILocation(line: 224, column: 21, scope: !311, atomGroup: 7, atomRank: 3)
!314 = !DILocation(line: 224, column: 20, scope: !311, atomGroup: 7, atomRank: 2)
!315 = !DILocation(line: 224, column: 13, scope: !311, atomGroup: 7, atomRank: 1)
!316 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 8, atomRank: 2)
!317 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 108, atomRank: 2)
!318 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 108, atomRank: 1)
!319 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 109, atomRank: 2)
!320 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 113, atomRank: 2)
!321 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 113, atomRank: 1)
!322 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 114, atomRank: 2)
!323 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 118, atomRank: 2)
!324 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 118, atomRank: 1)
!325 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 119, atomRank: 2)
!326 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 123, atomRank: 2)
!327 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 123, atomRank: 1)
!328 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 124, atomRank: 2)
!329 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 128, atomRank: 2)
!330 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 128, atomRank: 1)
!331 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 129, atomRank: 2)
!332 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 133, atomRank: 2)
!333 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 133, atomRank: 1)
!334 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 134, atomRank: 2)
!335 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 138, atomRank: 2)
!336 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 138, atomRank: 1)
!337 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 139, atomRank: 2)
!338 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 143, atomRank: 2)
!339 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 143, atomRank: 1)
!340 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 144, atomRank: 2)
!341 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 148, atomRank: 2)
!342 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 148, atomRank: 1)
!343 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 149, atomRank: 2)
!344 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 153, atomRank: 2)
!345 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 153, atomRank: 1)
!346 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 154, atomRank: 2)
!347 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 158, atomRank: 2)
!348 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 158, atomRank: 1)
!349 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 159, atomRank: 2)
!350 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 163, atomRank: 2)
!351 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 163, atomRank: 1)
!352 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 164, atomRank: 2)
!353 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 168, atomRank: 2)
!354 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 168, atomRank: 1)
!355 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 169, atomRank: 2)
!356 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 173, atomRank: 2)
!357 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 173, atomRank: 1)
!358 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 174, atomRank: 2)
!359 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 178, atomRank: 2)
!360 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 178, atomRank: 1)
!361 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 179, atomRank: 2)
!362 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 183, atomRank: 2)
!363 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 183, atomRank: 1)
!364 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 184, atomRank: 2)
!365 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 188, atomRank: 2)
!366 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 188, atomRank: 1)
!367 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 189, atomRank: 2)
!368 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 193, atomRank: 2)
!369 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 193, atomRank: 1)
!370 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 194, atomRank: 2)
!371 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 198, atomRank: 2)
!372 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 198, atomRank: 1)
!373 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 199, atomRank: 2)
!374 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 203, atomRank: 2)
!375 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 203, atomRank: 1)
!376 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 204, atomRank: 2)
!377 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 208, atomRank: 2)
!378 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 208, atomRank: 1)
!379 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 209, atomRank: 2)
!380 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 213, atomRank: 2)
!381 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 213, atomRank: 1)
!382 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 214, atomRank: 2)
!383 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 218, atomRank: 2)
!384 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 218, atomRank: 1)
!385 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 219, atomRank: 2)
!386 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 223, atomRank: 2)
!387 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 223, atomRank: 1)
!388 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 224, atomRank: 2)
!389 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 228, atomRank: 2)
!390 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 228, atomRank: 1)
!391 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 229, atomRank: 2)
!392 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 233, atomRank: 2)
!393 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 233, atomRank: 1)
!394 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 234, atomRank: 2)
!395 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 238, atomRank: 2)
!396 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 238, atomRank: 1)
!397 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 239, atomRank: 2)
!398 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 243, atomRank: 2)
!399 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 243, atomRank: 1)
!400 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 244, atomRank: 2)
!401 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 248, atomRank: 2)
!402 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 248, atomRank: 1)
!403 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 249, atomRank: 2)
!404 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 253, atomRank: 2)
!405 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 253, atomRank: 1)
!406 = !DILocation(line: 226, column: 67, scope: !306, atomGroup: 254, atomRank: 2)
!407 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 258, atomRank: 2)
!408 = !DILocation(line: 222, column: 19, scope: !305, atomGroup: 258, atomRank: 1)
!409 = !DILocation(line: 229, column: 1, scope: !242, atomGroup: 12, atomRank: 1)
!410 = distinct !DISubprogram(name: "EftSprAnim_FreeSlot", scope: !2, file: !2, line: 232, type: !411, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !413, keyInstructions: true)
!411 = !DISubroutineType(types: !412)
!412 = !{null, !245}
!413 = !{!414}
!414 = !DILocalVariable(name: "slot", arg: 1, scope: !410, file: !2, line: 232, type: !245)
!415 = !DILocation(line: 0, scope: !410)
!416 = !DILocation(line: 233, column: 11, scope: !410)
!417 = !DILocation(line: 233, column: 16, scope: !410, atomGroup: 1, atomRank: 1)
!418 = !DILocation(line: 234, column: 1, scope: !410, atomGroup: 2, atomRank: 1)
!419 = distinct !DISubprogram(name: "EftSprAnim_Create", scope: !2, file: !2, line: 237, type: !420, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !487, keyInstructions: true)
!420 = !DISubroutineType(types: !421)
!421 = !{null, !422, !485, !486}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 64)
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprAnim", file: !42, line: 250, baseType: !424)
!424 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprAnim", file: !42, line: 241, size: 640, elements: !425)
!425 = !{!426, !444, !478, !480, !481, !482, !483, !484}
!426 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !424, file: !42, line: 242, baseType: !427, size: 32)
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !428, size: 32)
!428 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSprPack", file: !42, line: 204, baseType: !429)
!429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSprPack", file: !42, line: 196, size: 512, elements: !430)
!430 = !{!431, !432, !433, !434, !435, !436, !440}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !429, file: !42, line: 197, baseType: !65, size: 32)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "layerCount", scope: !429, file: !42, line: 198, baseType: !37, size: 8, offset: 32)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "loop", scope: !429, file: !42, line: 199, baseType: !37, size: 8, offset: 40)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !429, file: !42, line: 200, baseType: !196, size: 16, offset: 48)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "keysOfs", scope: !429, file: !42, line: 201, baseType: !33, size: 32, offset: 64)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !429, file: !42, line: 202, baseType: !437, size: 160, offset: 96)
!437 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 160, elements: !438)
!438 = !{!439}
!439 = !DISubrange(count: 20)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !429, file: !42, line: 203, baseType: !441, size: 256, offset: 256)
!441 = !DICompositeType(tag: DW_TAG_array_type, baseType: !270, size: 256, elements: !442)
!442 = !{!443}
!443 = !DISubrange(count: 1)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !424, file: !42, line: 243, baseType: !445, size: 32, offset: 32)
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !446, size: 32)
!446 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTexSet32", file: !42, line: 117, baseType: !447)
!447 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTexSet32", file: !42, line: 113, size: 4160, elements: !448)
!448 = !{!449, !476, !477}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !447, file: !42, line: 114, baseType: !450, size: 4096)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !451, size: 4096, elements: !474)
!451 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTex", file: !42, line: 96, baseType: !452)
!452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTex", file: !42, line: 92, size: 128, elements: !453)
!453 = !{!454, !455, !473}
!454 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !452, file: !42, line: 93, baseType: !80, size: 64)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !452, file: !42, line: 94, baseType: !456, size: 32, offset: 64)
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !457, size: 32)
!457 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeImage", file: !42, line: 89, baseType: !458)
!458 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeImage", file: !42, line: 82, size: 512, elements: !459)
!459 = !{!460, !462, !463, !464, !468, !469}
!460 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !458, file: !42, line: 83, baseType: !461, size: 128)
!461 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !293)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "imageBlocks", scope: !458, file: !42, line: 84, baseType: !33, size: 32, offset: 128)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlocks", scope: !458, file: !42, line: 85, baseType: !33, size: 32, offset: 160)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !458, file: !42, line: 86, baseType: !465, size: 192, offset: 192)
!465 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 192, elements: !466)
!466 = !{!467}
!467 = !DISubrange(count: 24)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !458, file: !42, line: 87, baseType: !80, size: 64, offset: 384)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !458, file: !42, line: 88, baseType: !470, size: 64, offset: 448)
!470 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !471)
!471 = !{!472}
!472 = !DISubrange(count: 8)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !452, file: !42, line: 95, baseType: !33, size: 32, offset: 96)
!474 = !{!475}
!475 = !DISubrange(count: 32)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !447, file: !42, line: 115, baseType: !33, size: 32, offset: 4096)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "kept", scope: !447, file: !42, line: 116, baseType: !65, size: 32, offset: 4128)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !424, file: !42, line: 244, baseType: !479, size: 32, offset: 64)
!479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !246, size: 32)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "drawFlags", scope: !424, file: !42, line: 245, baseType: !33, size: 32, offset: 96)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !424, file: !42, line: 246, baseType: !46, size: 128, offset: 128)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !424, file: !42, line: 247, baseType: !46, size: 128, offset: 256)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !424, file: !42, line: 248, baseType: !46, size: 128, offset: 384)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !424, file: !42, line: 249, baseType: !46, size: 128, offset: 512)
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !428, size: 64)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !446, size: 64)
!487 = !{!488, !489, !490}
!488 = !DILocalVariable(name: "anim", arg: 1, scope: !419, file: !2, line: 237, type: !422)
!489 = !DILocalVariable(name: "pack", arg: 2, scope: !419, file: !2, line: 237, type: !485)
!490 = !DILocalVariable(name: "tex", arg: 3, scope: !419, file: !2, line: 237, type: !486)
!491 = !DILocation(line: 0, scope: !419)
!492 = !DILocation(line: 238, column: 5, scope: !419)
!493 = !DILocation(line: 239, column: 18, scope: !419, atomGroup: 1, atomRank: 2)
!494 = !DILocation(line: 239, column: 16, scope: !419, atomGroup: 1, atomRank: 1)
!495 = !DILocation(line: 240, column: 17, scope: !419, atomGroup: 2, atomRank: 2)
!496 = !DILocation(line: 240, column: 11, scope: !419)
!497 = !DILocation(line: 240, column: 15, scope: !419, atomGroup: 2, atomRank: 1)
!498 = !DILocation(line: 241, column: 18, scope: !419, atomGroup: 3, atomRank: 3)
!499 = !DILocation(line: 241, column: 18, scope: !419, atomGroup: 3, atomRank: 2)
!500 = !DILocation(line: 241, column: 11, scope: !419)
!501 = !DILocation(line: 241, column: 16, scope: !419, atomGroup: 3, atomRank: 1)
!502 = !DILocation(line: 242, column: 17, scope: !419)
!503 = !DILocation(line: 242, column: 22, scope: !419, atomGroup: 4, atomRank: 1)
!504 = !DILocation(line: 243, column: 21, scope: !419)
!505 = !DILocation(line: 243, column: 5, scope: !419)
!506 = !DILocation(line: 244, column: 21, scope: !419)
!507 = !DILocation(line: 244, column: 5, scope: !419)
!508 = !DILocation(line: 245, column: 21, scope: !419)
!509 = !DILocation(line: 245, column: 5, scope: !419)
!510 = !DILocation(line: 246, column: 21, scope: !419)
!511 = !DILocation(line: 246, column: 5, scope: !419)
!512 = !DILocation(line: 247, column: 27, scope: !419)
!513 = !DILocation(line: 247, column: 21, scope: !419)
!514 = !DILocalVariable(name: "pack", arg: 1, scope: !515, file: !2, line: 1262, type: !485)
!515 = distinct !DISubprogram(name: "EftSprPack_Bind", scope: !2, file: !2, line: 1262, type: !516, scopeLine: 1262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !518, keyInstructions: true)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !485}
!518 = !{!514, !519, !520, !521}
!519 = !DILocalVariable(name: "def", scope: !515, file: !2, line: 1263, type: !269)
!520 = !DILocalVariable(name: "key", scope: !515, file: !2, line: 1264, type: !40)
!521 = !DILocalVariable(name: "i", scope: !515, file: !2, line: 1265, type: !33)
!522 = !DILocation(line: 0, scope: !515, inlinedAt: !523)
!523 = distinct !DILocation(line: 247, column: 5, scope: !419)
!524 = !DILocalVariable(name: "pack", arg: 1, scope: !525, file: !2, line: 1281, type: !485)
!525 = distinct !DISubprogram(name: "EftSprPack_GetLayers", scope: !2, file: !2, line: 1281, type: !526, scopeLine: 1281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !529, keyInstructions: true)
!526 = !DISubroutineType(types: !527)
!527 = !{!528, !485}
!528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 64)
!529 = !{!524}
!530 = !DILocation(line: 0, scope: !525, inlinedAt: !531)
!531 = distinct !DILocation(line: 1263, column: 43, scope: !515, inlinedAt: !523)
!532 = !DILocation(line: 1267, column: 27, scope: !533, inlinedAt: !523)
!533 = distinct !DILexicalBlock(scope: !515, file: !2, line: 1267, column: 5)
!534 = !DILocation(line: 1267, column: 19, scope: !533, inlinedAt: !523, atomGroup: 263, atomRank: 1)
!535 = !DILocation(line: 1267, column: 5, scope: !515, inlinedAt: !523, atomGroup: 264, atomRank: 1)
!536 = !DILocation(line: 1264, column: 103, scope: !515, inlinedAt: !523)
!537 = !DILocation(line: 1264, column: 95, scope: !515, inlinedAt: !523, atomGroup: 2, atomRank: 2)
!538 = !DILocation(line: 1283, column: 18, scope: !525, inlinedAt: !531)
!539 = !DILocation(line: 1263, column: 43, scope: !515, inlinedAt: !523, atomGroup: 1, atomRank: 2)
!540 = !DILocation(line: 1267, column: 5, scope: !515, inlinedAt: !523)
!541 = !DILocation(line: 1268, column: 14, scope: !542, inlinedAt: !523)
!542 = distinct !DILexicalBlock(scope: !533, file: !2, line: 1267, column: 44)
!543 = !DILocation(line: 1268, column: 19, scope: !542, inlinedAt: !523, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 1269, column: 21, scope: !542, inlinedAt: !523)
!545 = !DILocation(line: 1269, column: 16, scope: !542, inlinedAt: !523)
!546 = !DILocation(line: 1269, column: 13, scope: !542, inlinedAt: !523, atomGroup: 7, atomRank: 2)
!547 = !DILocation(line: 1270, column: 12, scope: !542, inlinedAt: !523, atomGroup: 8, atomRank: 2)
!548 = !DILocation(line: 1267, column: 40, scope: !533, inlinedAt: !523, atomGroup: 9, atomRank: 2)
!549 = !DILocation(line: 1267, column: 21, scope: !533, inlinedAt: !523)
!550 = !DILocation(line: 1267, column: 19, scope: !533, inlinedAt: !523, atomGroup: 4, atomRank: 1)
!551 = !DILocation(line: 1267, column: 5, scope: !515, inlinedAt: !523, atomGroup: 5, atomRank: 1)
!552 = distinct !{!552, !540, !553}
!553 = !DILocation(line: 1271, column: 5, scope: !515, inlinedAt: !523)
!554 = !DILocation(line: 248, column: 5, scope: !419)
!555 = !DILocation(line: 249, column: 1, scope: !419, atomGroup: 5, atomRank: 1)
!556 = !DISubprogram(name: "Vec4_Set", scope: !2, file: !2, line: 128, type: !557, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubroutineType(types: !558)
!558 = !{null, !559, !178, !178, !178, !178}
!559 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!560 = !DILocation(line: 0, scope: !515)
!561 = !DILocation(line: 0, scope: !525, inlinedAt: !562)
!562 = distinct !DILocation(line: 1263, column: 43, scope: !515)
!563 = !DILocation(line: 1267, column: 27, scope: !533)
!564 = !DILocation(line: 1267, column: 19, scope: !533, atomGroup: 263, atomRank: 1)
!565 = !DILocation(line: 1267, column: 5, scope: !515, atomGroup: 264, atomRank: 1)
!566 = !DILocation(line: 1264, column: 68, scope: !515)
!567 = !DILocation(line: 1264, column: 103, scope: !515)
!568 = !DILocation(line: 1264, column: 95, scope: !515, atomGroup: 2, atomRank: 2)
!569 = !DILocation(line: 1283, column: 18, scope: !525, inlinedAt: !562)
!570 = !DILocation(line: 1263, column: 43, scope: !515, atomGroup: 1, atomRank: 2)
!571 = !DILocation(line: 1267, column: 5, scope: !515)
!572 = !DILocation(line: 1268, column: 14, scope: !542)
!573 = !DILocation(line: 1268, column: 19, scope: !542, atomGroup: 6, atomRank: 1)
!574 = !DILocation(line: 1269, column: 21, scope: !542)
!575 = !DILocation(line: 1269, column: 16, scope: !542)
!576 = !DILocation(line: 1269, column: 13, scope: !542, atomGroup: 7, atomRank: 2)
!577 = !DILocation(line: 1270, column: 12, scope: !542, atomGroup: 8, atomRank: 2)
!578 = !DILocation(line: 1267, column: 40, scope: !533, atomGroup: 9, atomRank: 2)
!579 = !DILocation(line: 1267, column: 21, scope: !533)
!580 = !DILocation(line: 1267, column: 19, scope: !533, atomGroup: 4, atomRank: 1)
!581 = !DILocation(line: 1267, column: 5, scope: !515, atomGroup: 5, atomRank: 1)
!582 = distinct !{!582, !571, !583}
!583 = !DILocation(line: 1271, column: 5, scope: !515)
!584 = !DILocation(line: 1272, column: 1, scope: !515, atomGroup: 11, atomRank: 1)
!585 = distinct !DISubprogram(name: "EftSprAnim_Start", scope: !2, file: !2, line: 257, type: !586, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !588, keyInstructions: true)
!586 = !DISubroutineType(types: !587)
!587 = !{null, !422}
!588 = !{!589, !590, !591, !592, !593, !595, !596}
!589 = !DILocalVariable(name: "anim", arg: 1, scope: !585, file: !2, line: 257, type: !422)
!590 = !DILocalVariable(name: "pack", scope: !585, file: !2, line: 258, type: !427)
!591 = !DILocalVariable(name: "def", scope: !585, file: !2, line: 259, type: !269)
!592 = !DILocalVariable(name: "n", scope: !585, file: !2, line: 260, type: !33)
!593 = !DILocalVariable(name: "st", scope: !585, file: !2, line: 261, type: !594)
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 32)
!595 = !DILocalVariable(name: "i", scope: !585, file: !2, line: 262, type: !33)
!596 = !DILocalVariable(name: "key", scope: !597, file: !2, line: 282, type: !40)
!597 = distinct !DILexicalBlock(scope: !598, file: !2, line: 281, column: 36)
!598 = distinct !DILexicalBlock(scope: !599, file: !2, line: 281, column: 13)
!599 = distinct !DILexicalBlock(scope: !600, file: !2, line: 264, column: 29)
!600 = distinct !DILexicalBlock(scope: !585, file: !2, line: 264, column: 5)
!601 = !DILocation(line: 0, scope: !585)
!602 = !DILocation(line: 258, column: 61, scope: !585)
!603 = !DILocation(line: 258, column: 55, scope: !585)
!604 = !DILocation(line: 0, scope: !525, inlinedAt: !605)
!605 = distinct !DILocation(line: 259, column: 43, scope: !585)
!606 = !DILocalVariable(name: "pack", arg: 1, scope: !607, file: !2, line: 1275, type: !485)
!607 = distinct !DISubprogram(name: "EftSprPack_GetLayerCount", scope: !2, file: !2, line: 1275, type: !608, scopeLine: 1275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !610, keyInstructions: true)
!608 = !DISubroutineType(types: !609)
!609 = !{!33, !485}
!610 = !{!606}
!611 = !DILocation(line: 0, scope: !607, inlinedAt: !612)
!612 = distinct !DILocation(line: 260, column: 13, scope: !585)
!613 = !DILocation(line: 1277, column: 18, scope: !607, inlinedAt: !612)
!614 = !DILocation(line: 1277, column: 18, scope: !607, inlinedAt: !612, atomGroup: 1, atomRank: 3)
!615 = !DILocation(line: 1277, column: 12, scope: !607, inlinedAt: !612, atomGroup: 1, atomRank: 2)
!616 = !DILocation(line: 264, column: 19, scope: !600, atomGroup: 265, atomRank: 1)
!617 = !DILocation(line: 264, column: 5, scope: !585, atomGroup: 266, atomRank: 1)
!618 = !DILocation(line: 261, column: 45, scope: !585)
!619 = !DILocation(line: 1283, column: 18, scope: !525, inlinedAt: !605)
!620 = !DILocation(line: 259, column: 43, scope: !585, atomGroup: 2, atomRank: 2)
!621 = !DILocation(line: 264, column: 5, scope: !585)
!622 = !DILocation(line: 265, column: 13, scope: !599)
!623 = !DILocation(line: 265, column: 17, scope: !599, atomGroup: 8, atomRank: 1)
!624 = !DILocation(line: 266, column: 23, scope: !599, atomGroup: 9, atomRank: 1)
!625 = !DILocation(line: 267, column: 30, scope: !599)
!626 = !DILocation(line: 267, column: 25, scope: !599)
!627 = !DILocation(line: 267, column: 37, scope: !599, atomGroup: 10, atomRank: 3)
!628 = !DILocation(line: 267, column: 25, scope: !599, atomGroup: 10, atomRank: 2)
!629 = !DILocation(line: 267, column: 13, scope: !599)
!630 = !DILocation(line: 267, column: 23, scope: !599, atomGroup: 10, atomRank: 1)
!631 = !DILocation(line: 268, column: 28, scope: !599)
!632 = !DILocation(line: 268, column: 28, scope: !599, atomGroup: 11, atomRank: 3)
!633 = !DILocation(line: 268, column: 23, scope: !599, atomGroup: 11, atomRank: 2)
!634 = !DILocation(line: 268, column: 13, scope: !599)
!635 = !DILocation(line: 268, column: 21, scope: !599, atomGroup: 11, atomRank: 1)
!636 = !DILocation(line: 269, column: 29, scope: !599, atomGroup: 12, atomRank: 3)
!637 = !DILocation(line: 269, column: 24, scope: !599, atomGroup: 12, atomRank: 2)
!638 = !DILocation(line: 269, column: 13, scope: !599)
!639 = !DILocation(line: 269, column: 22, scope: !599, atomGroup: 12, atomRank: 1)
!640 = !DILocation(line: 270, column: 13, scope: !599)
!641 = !DILocation(line: 270, column: 19, scope: !599, atomGroup: 13, atomRank: 1)
!642 = !DILocation(line: 271, column: 13, scope: !599)
!643 = !DILocation(line: 271, column: 19, scope: !599, atomGroup: 14, atomRank: 1)
!644 = !DILocation(line: 272, column: 13, scope: !599)
!645 = !DILocation(line: 272, column: 18, scope: !599, atomGroup: 15, atomRank: 1)
!646 = !DILocation(line: 273, column: 26, scope: !599)
!647 = !DILocation(line: 273, column: 26, scope: !599, atomGroup: 16, atomRank: 3)
!648 = !DILocation(line: 273, column: 21, scope: !599, atomGroup: 16, atomRank: 2)
!649 = !DILocation(line: 273, column: 13, scope: !599)
!650 = !DILocation(line: 273, column: 19, scope: !599, atomGroup: 16, atomRank: 1)
!651 = !DILocation(line: 274, column: 13, scope: !599)
!652 = !DILocation(line: 274, column: 19, scope: !599, atomGroup: 17, atomRank: 1)
!653 = !DILocation(line: 275, column: 13, scope: !599)
!654 = !DILocation(line: 275, column: 19, scope: !599, atomGroup: 18, atomRank: 1)
!655 = !DILocation(line: 276, column: 18, scope: !656)
!656 = distinct !DILexicalBlock(scope: !599, file: !2, line: 276, column: 13)
!657 = !DILocation(line: 276, column: 24, scope: !656)
!658 = !DILocation(line: 276, column: 24, scope: !656, atomGroup: 19, atomRank: 2)
!659 = !DILocation(line: 276, column: 24, scope: !656, atomGroup: 19, atomRank: 1)
!660 = !DILocation(line: 277, column: 58, scope: !661)
!661 = distinct !DILexicalBlock(scope: !656, file: !2, line: 276, column: 31)
!662 = !DILocalVariable(name: "def", arg: 1, scope: !663, file: !2, line: 1292, type: !528)
!663 = distinct !DISubprogram(name: "EftSprPack_GetLoopStartFrame", scope: !2, file: !2, line: 1292, type: !664, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !666, keyInstructions: true)
!664 = !DISubroutineType(types: !665)
!665 = !{!33, !528}
!666 = !{!662}
!667 = !DILocation(line: 0, scope: !663, inlinedAt: !668)
!668 = distinct !DILocation(line: 277, column: 29, scope: !661)
!669 = !DILocation(line: 1293, column: 17, scope: !663, inlinedAt: !668)
!670 = !DILocation(line: 1293, column: 27, scope: !663, inlinedAt: !668)
!671 = !DILocation(line: 1293, column: 12, scope: !663, inlinedAt: !668)
!672 = !DILocation(line: 1293, column: 41, scope: !663, inlinedAt: !668)
!673 = !DILocation(line: 1293, column: 41, scope: !663, inlinedAt: !668, atomGroup: 1, atomRank: 2)
!674 = !DILocation(line: 277, column: 29, scope: !661, atomGroup: 20, atomRank: 2)
!675 = !DILocation(line: 277, column: 27, scope: !661, atomGroup: 20, atomRank: 1)
!676 = !DILocalVariable(name: "def", arg: 1, scope: !677, file: !2, line: 1287, type: !528)
!677 = distinct !DISubprogram(name: "EftSprPack_GetLoopEndFrame", scope: !2, file: !2, line: 1287, type: !664, scopeLine: 1287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !678, keyInstructions: true)
!678 = !{!676}
!679 = !DILocation(line: 0, scope: !677, inlinedAt: !680)
!680 = distinct !DILocation(line: 278, column: 29, scope: !661)
!681 = !DILocation(line: 1288, column: 17, scope: !677, inlinedAt: !680)
!682 = !DILocation(line: 1288, column: 27, scope: !677, inlinedAt: !680)
!683 = !DILocation(line: 1288, column: 12, scope: !677, inlinedAt: !680)
!684 = !DILocation(line: 1288, column: 39, scope: !677, inlinedAt: !680)
!685 = !DILocation(line: 1288, column: 39, scope: !677, inlinedAt: !680, atomGroup: 1, atomRank: 2)
!686 = !DILocation(line: 278, column: 29, scope: !661, atomGroup: 21, atomRank: 2)
!687 = !DILocation(line: 278, column: 27, scope: !661, atomGroup: 21, atomRank: 1)
!688 = !DILocation(line: 279, column: 34, scope: !661)
!689 = !DILocation(line: 279, column: 34, scope: !661, atomGroup: 22, atomRank: 3)
!690 = !DILocation(line: 279, column: 25, scope: !661, atomGroup: 22, atomRank: 2)
!691 = !DILocation(line: 279, column: 23, scope: !661, atomGroup: 22, atomRank: 1)
!692 = !DILocation(line: 281, column: 22, scope: !598)
!693 = !DILocation(line: 280, column: 9, scope: !661)
!694 = !DILocation(line: 281, column: 28, scope: !598)
!695 = !DILocation(line: 281, column: 28, scope: !598, atomGroup: 23, atomRank: 2)
!696 = !DILocation(line: 281, column: 28, scope: !598, atomGroup: 23, atomRank: 1)
!697 = !DILocation(line: 282, column: 55, scope: !597)
!698 = !DILocation(line: 282, column: 55, scope: !597, atomGroup: 24, atomRank: 2)
!699 = !DILocation(line: 0, scope: !597)
!700 = !DILocation(line: 284, column: 27, scope: !597)
!701 = !DILocation(line: 284, column: 22, scope: !597)
!702 = !DILocation(line: 284, column: 13, scope: !597)
!703 = !DILocation(line: 285, column: 27, scope: !597)
!704 = !DILocation(line: 285, column: 22, scope: !597)
!705 = !DILocation(line: 285, column: 38, scope: !597)
!706 = !DILocation(line: 285, column: 42, scope: !597)
!707 = !DILocation(line: 285, column: 54, scope: !597)
!708 = !DILocation(line: 285, column: 66, scope: !597)
!709 = !DILocation(line: 285, column: 13, scope: !597)
!710 = !DILocation(line: 286, column: 9, scope: !597)
!711 = !DILocation(line: 287, column: 11, scope: !599, atomGroup: 25, atomRank: 2)
!712 = !DILocation(line: 288, column: 12, scope: !599, atomGroup: 26, atomRank: 2)
!713 = !DILocation(line: 264, column: 25, scope: !600, atomGroup: 27, atomRank: 2)
!714 = !DILocation(line: 264, column: 19, scope: !600, atomGroup: 6, atomRank: 1)
!715 = !DILocation(line: 264, column: 5, scope: !585, atomGroup: 7, atomRank: 1)
!716 = distinct !{!716, !621, !717}
!717 = !DILocation(line: 289, column: 5, scope: !585)
!718 = !DILocation(line: 290, column: 1, scope: !585, atomGroup: 29, atomRank: 1)
!719 = distinct !DISubprogram(name: "EftSprAnim_Destroy", scope: !2, file: !2, line: 252, type: !586, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !720, keyInstructions: true)
!720 = !{!721}
!721 = !DILocalVariable(name: "anim", arg: 1, scope: !719, file: !2, line: 252, type: !422)
!722 = !DILocation(line: 0, scope: !719)
!723 = !DILocation(line: 253, column: 31, scope: !719)
!724 = !DILocation(line: 253, column: 25, scope: !719)
!725 = !DILocation(line: 0, scope: !410, inlinedAt: !726)
!726 = distinct !DILocation(line: 253, column: 5, scope: !719)
!727 = !DILocation(line: 233, column: 11, scope: !410, inlinedAt: !726)
!728 = !DILocation(line: 233, column: 16, scope: !410, inlinedAt: !726, atomGroup: 1, atomRank: 1)
!729 = !DILocation(line: 254, column: 1, scope: !719, atomGroup: 1, atomRank: 1)
!730 = distinct !DISubprogram(name: "EftSprPack_Get", scope: !2, file: !2, line: 1256, type: !731, scopeLine: 1256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !733, keyInstructions: true)
!731 = !DISubroutineType(types: !732)
!732 = !{!485, !485}
!733 = !{!734}
!734 = !DILocalVariable(name: "pack", arg: 1, scope: !730, file: !2, line: 1256, type: !485)
!735 = !DILocation(line: 0, scope: !730)
!736 = !DILocation(line: 1258, column: 5, scope: !730, atomGroup: 1, atomRank: 1)
!737 = !DILocation(line: 0, scope: !525)
!738 = !DILocation(line: 1283, column: 18, scope: !525)
!739 = !DILocation(line: 1283, column: 5, scope: !525, atomGroup: 1, atomRank: 1)
!740 = !DILocation(line: 0, scope: !607)
!741 = !DILocation(line: 1277, column: 18, scope: !607)
!742 = !DILocation(line: 1277, column: 18, scope: !607, atomGroup: 1, atomRank: 3)
!743 = !DILocation(line: 1277, column: 12, scope: !607, atomGroup: 1, atomRank: 2)
!744 = !DILocation(line: 1277, column: 5, scope: !607, atomGroup: 1, atomRank: 1)
!745 = !DILocation(line: 0, scope: !663)
!746 = !DILocation(line: 1293, column: 17, scope: !663)
!747 = !DILocation(line: 1293, column: 27, scope: !663)
!748 = !DILocation(line: 1293, column: 12, scope: !663)
!749 = !DILocation(line: 1293, column: 41, scope: !663)
!750 = !DILocation(line: 1293, column: 41, scope: !663, atomGroup: 1, atomRank: 2)
!751 = !DILocation(line: 1293, column: 5, scope: !663, atomGroup: 1, atomRank: 1)
!752 = !DILocation(line: 0, scope: !677)
!753 = !DILocation(line: 1288, column: 17, scope: !677)
!754 = !DILocation(line: 1288, column: 27, scope: !677)
!755 = !DILocation(line: 1288, column: 12, scope: !677)
!756 = !DILocation(line: 1288, column: 39, scope: !677)
!757 = !DILocation(line: 1288, column: 39, scope: !677, atomGroup: 1, atomRank: 2)
!758 = !DILocation(line: 1288, column: 5, scope: !677, atomGroup: 1, atomRank: 1)
!759 = distinct !DISubprogram(name: "EftSprAnim_Step", scope: !2, file: !2, line: 294, type: !760, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !762, keyInstructions: true)
!760 = !DISubroutineType(types: !761)
!761 = !{!33, !422}
!762 = !{!763, !764, !765, !766, !767}
!763 = !DILocalVariable(name: "anim", arg: 1, scope: !759, file: !2, line: 294, type: !422)
!764 = !DILocalVariable(name: "quads", scope: !759, file: !2, line: 295, type: !33)
!765 = !DILocalVariable(name: "i", scope: !759, file: !2, line: 296, type: !33)
!766 = !DILocalVariable(name: "pack", scope: !759, file: !2, line: 297, type: !427)
!767 = !DILocalVariable(name: "st", scope: !759, file: !2, line: 298, type: !594)
!768 = !DILocation(line: 0, scope: !759)
!769 = !DILocation(line: 297, column: 61, scope: !759)
!770 = !DILocation(line: 298, column: 45, scope: !759)
!771 = !DILocation(line: 300, column: 22, scope: !772)
!772 = distinct !DILexicalBlock(scope: !759, file: !2, line: 300, column: 5)
!773 = !DILocation(line: 300, column: 14, scope: !772, atomGroup: 272, atomRank: 1)
!774 = !DILocation(line: 300, column: 5, scope: !759, atomGroup: 273, atomRank: 1)
!775 = !DILocation(line: 300, column: 5, scope: !759)
!776 = !DILocation(line: 301, column: 26, scope: !777)
!777 = distinct !DILexicalBlock(scope: !772, file: !2, line: 300, column: 39)
!778 = !DILocation(line: 301, column: 32, scope: !777)
!779 = !DILocation(line: 301, column: 13, scope: !777)
!780 = !DILocation(line: 301, column: 19, scope: !777)
!781 = !DILocation(line: 301, column: 19, scope: !777, atomGroup: 7, atomRank: 2)
!782 = !DILocation(line: 301, column: 19, scope: !777, atomGroup: 7, atomRank: 1)
!783 = !DILocation(line: 302, column: 13, scope: !777)
!784 = !DILocation(line: 302, column: 18, scope: !777)
!785 = !DILocation(line: 302, column: 18, scope: !777, atomGroup: 8, atomRank: 2)
!786 = !DILocation(line: 302, column: 18, scope: !777, atomGroup: 8, atomRank: 1)
!787 = !DILocation(line: 303, column: 21, scope: !777, atomGroup: 9, atomRank: 2)
!788 = !DILocation(line: 303, column: 13, scope: !777)
!789 = !DILocation(line: 303, column: 19, scope: !777, atomGroup: 9, atomRank: 1)
!790 = !DILocation(line: 304, column: 21, scope: !777, atomGroup: 10, atomRank: 2)
!791 = !DILocation(line: 304, column: 13, scope: !777)
!792 = !DILocation(line: 304, column: 19, scope: !777, atomGroup: 10, atomRank: 1)
!793 = !DILocation(line: 305, column: 23, scope: !777)
!794 = !DILocation(line: 305, column: 18, scope: !777)
!795 = !DILocation(line: 305, column: 43, scope: !777)
!796 = !DILocation(line: 305, column: 38, scope: !777)
!797 = !DILocation(line: 305, column: 9, scope: !777)
!798 = !DILocation(line: 306, column: 9, scope: !777)
!799 = !DILocation(line: 307, column: 17, scope: !800)
!800 = distinct !DILexicalBlock(scope: !777, file: !2, line: 307, column: 13)
!801 = !DILocation(line: 307, column: 30, scope: !800)
!802 = !DILocation(line: 307, column: 23, scope: !800, atomGroup: 11, atomRank: 2)
!803 = !DILocation(line: 307, column: 23, scope: !800, atomGroup: 11, atomRank: 1)
!804 = !DILocation(line: 308, column: 21, scope: !805)
!805 = distinct !DILexicalBlock(scope: !806, file: !2, line: 308, column: 17)
!806 = distinct !DILexicalBlock(scope: !800, file: !2, line: 307, column: 41)
!807 = !DILocation(line: 308, column: 27, scope: !805, atomGroup: 12, atomRank: 2)
!808 = !DILocation(line: 308, column: 31, scope: !805, atomGroup: 12, atomRank: 1)
!809 = !DILocation(line: 309, column: 33, scope: !810, atomGroup: 14, atomRank: 2)
!810 = distinct !DILexicalBlock(scope: !805, file: !2, line: 308, column: 51)
!811 = !DILocation(line: 309, column: 27, scope: !810, atomGroup: 14, atomRank: 1)
!812 = !DILocation(line: 310, column: 31, scope: !813, atomGroup: 15, atomRank: 1)
!813 = distinct !DILexicalBlock(scope: !810, file: !2, line: 310, column: 21)
!814 = !DILocation(line: 311, column: 30, scope: !815, atomGroup: 16, atomRank: 2)
!815 = distinct !DILexicalBlock(scope: !813, file: !2, line: 310, column: 38)
!816 = !DILocation(line: 311, column: 30, scope: !815, atomGroup: 16, atomRank: 1)
!817 = !DILocation(line: 312, column: 17, scope: !815)
!818 = !DILocation(line: 314, column: 27, scope: !819, atomGroup: 17, atomRank: 1)
!819 = distinct !DILexicalBlock(scope: !805, file: !2, line: 313, column: 20)
!820 = !DILocation(line: 315, column: 25, scope: !821)
!821 = distinct !DILexicalBlock(scope: !819, file: !2, line: 315, column: 21)
!822 = !DILocation(line: 315, column: 34, scope: !821, atomGroup: 18, atomRank: 2)
!823 = !DILocation(line: 315, column: 34, scope: !821, atomGroup: 18, atomRank: 1)
!824 = !DILocation(line: 316, column: 34, scope: !825, atomGroup: 19, atomRank: 2)
!825 = distinct !DILexicalBlock(scope: !821, file: !2, line: 315, column: 44)
!826 = !DILocation(line: 316, column: 34, scope: !825, atomGroup: 19, atomRank: 1)
!827 = !DILocation(line: 317, column: 52, scope: !825)
!828 = !DILocation(line: 317, column: 46, scope: !825, atomGroup: 20, atomRank: 2)
!829 = !DILocation(line: 317, column: 25, scope: !825)
!830 = !DILocation(line: 318, column: 38, scope: !831, atomGroup: 21, atomRank: 2)
!831 = distinct !DILexicalBlock(scope: !825, file: !2, line: 318, column: 25)
!832 = !DILocation(line: 318, column: 38, scope: !831, atomGroup: 21, atomRank: 1)
!833 = !DILocation(line: 0, scope: !825)
!834 = !DILocation(line: 322, column: 25, scope: !835)
!835 = distinct !DILexicalBlock(scope: !819, file: !2, line: 322, column: 21)
!836 = !DILocation(line: 322, column: 34, scope: !835, atomGroup: 23, atomRank: 2)
!837 = !DILocation(line: 322, column: 34, scope: !835, atomGroup: 23, atomRank: 1)
!838 = !DILocation(line: 323, column: 25, scope: !839)
!839 = distinct !DILexicalBlock(scope: !835, file: !2, line: 322, column: 45)
!840 = !DILocation(line: 323, column: 31, scope: !839)
!841 = !DILocation(line: 323, column: 31, scope: !839, atomGroup: 24, atomRank: 2)
!842 = !DILocation(line: 323, column: 31, scope: !839, atomGroup: 24, atomRank: 1)
!843 = !DILocation(line: 324, column: 17, scope: !839)
!844 = !DILocation(line: 327, column: 17, scope: !845)
!845 = distinct !DILexicalBlock(scope: !777, file: !2, line: 327, column: 13)
!846 = !DILocation(line: 327, column: 22, scope: !845)
!847 = !DILocation(line: 327, column: 28, scope: !845)
!848 = !DILocation(line: 327, column: 28, scope: !845, atomGroup: 25, atomRank: 2)
!849 = !DILocation(line: 327, column: 28, scope: !845, atomGroup: 25, atomRank: 1)
!850 = !DILocation(line: 332, column: 11, scope: !777, atomGroup: 28, atomRank: 2)
!851 = !DILocation(line: 300, column: 35, scope: !772, atomGroup: 29, atomRank: 2)
!852 = !DILocation(line: 300, column: 16, scope: !772)
!853 = !DILocation(line: 300, column: 14, scope: !772, atomGroup: 5, atomRank: 1)
!854 = !DILocation(line: 300, column: 5, scope: !759, atomGroup: 6, atomRank: 1)
!855 = distinct !{!855, !775, !856}
!856 = !DILocation(line: 333, column: 5, scope: !759)
!857 = !DILocation(line: 334, column: 15, scope: !858)
!858 = distinct !DILexicalBlock(scope: !759, file: !2, line: 334, column: 9)
!859 = !DILocation(line: 334, column: 9, scope: !858, atomGroup: 31, atomRank: 2)
!860 = !DILocation(line: 334, column: 20, scope: !858, atomGroup: 31, atomRank: 1)
!861 = !DILocalVariable(name: "anim", arg: 1, scope: !862, file: !2, line: 411, type: !422)
!862 = distinct !DISubprogram(name: "EftSprAnim_IsPlaying", scope: !2, file: !2, line: 411, type: !760, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !863, keyInstructions: true)
!863 = !{!861, !864, !865, !866}
!864 = !DILocalVariable(name: "pack", scope: !862, file: !2, line: 412, type: !427)
!865 = !DILocalVariable(name: "st", scope: !862, file: !2, line: 413, type: !594)
!866 = !DILocalVariable(name: "i", scope: !862, file: !2, line: 414, type: !33)
!867 = !DILocation(line: 0, scope: !862, inlinedAt: !868)
!868 = distinct !DILocation(line: 334, column: 24, scope: !858)
!869 = !DILocation(line: 412, column: 61, scope: !862, inlinedAt: !868)
!870 = !DILocation(line: 416, column: 19, scope: !871, inlinedAt: !868, atomGroup: 267, atomRank: 1)
!871 = distinct !DILexicalBlock(scope: !862, file: !2, line: 416, column: 5)
!872 = !DILocation(line: 416, column: 5, scope: !862, inlinedAt: !868, atomGroup: 268, atomRank: 1)
!873 = !DILocation(line: 413, column: 45, scope: !862, inlinedAt: !868)
!874 = !DILocation(line: 416, column: 5, scope: !862, inlinedAt: !868)
!875 = !DILocation(line: 417, column: 19, scope: !876, inlinedAt: !868)
!876 = distinct !DILexicalBlock(scope: !877, file: !2, line: 417, column: 13)
!877 = distinct !DILexicalBlock(scope: !871, file: !2, line: 416, column: 44)
!878 = !DILocation(line: 417, column: 25, scope: !876, inlinedAt: !868)
!879 = !DILocation(line: 417, column: 25, scope: !876, inlinedAt: !868, atomGroup: 6, atomRank: 2)
!880 = !DILocation(line: 417, column: 13, scope: !876, inlinedAt: !868, atomGroup: 6, atomRank: 1)
!881 = !DILocation(line: 420, column: 11, scope: !877, inlinedAt: !868, atomGroup: 8, atomRank: 2)
!882 = !DILocation(line: 416, column: 40, scope: !871, inlinedAt: !868, atomGroup: 9, atomRank: 2)
!883 = !DILocation(line: 416, column: 19, scope: !871, inlinedAt: !868, atomGroup: 4, atomRank: 1)
!884 = !DILocation(line: 416, column: 5, scope: !862, inlinedAt: !868, atomGroup: 5, atomRank: 1)
!885 = distinct !{!885, !874, !886}
!886 = !DILocation(line: 421, column: 5, scope: !862, inlinedAt: !868)
!887 = !DILocation(line: 335, column: 9, scope: !888)
!888 = distinct !DILexicalBlock(scope: !858, file: !2, line: 334, column: 52)
!889 = !DILocation(line: 336, column: 5, scope: !888)
!890 = !DILocation(line: 337, column: 5, scope: !759, atomGroup: 34, atomRank: 1)
!891 = !DISubprogram(name: "Port_Rand", scope: !2, file: !2, line: 121, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{!33}
!894 = !DISubprogram(name: "Vec3_Add", scope: !2, file: !2, line: 130, type: !895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!895 = !DISubroutineType(types: !896)
!896 = !{null, !559, !559, !559}
!897 = distinct !DISubprogram(name: "EftSprAnim_WrapDegrees", scope: !2, file: !2, line: 506, type: !898, scopeLine: 506, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !900, keyInstructions: true)
!898 = !DISubroutineType(types: !899)
!899 = !{null, !559}
!900 = !{!901}
!901 = !DILocalVariable(name: "v", arg: 1, scope: !897, file: !2, line: 506, type: !559)
!902 = !DILocation(line: 0, scope: !897)
!903 = !DILocation(line: 507, column: 12, scope: !904)
!904 = distinct !DILexicalBlock(scope: !897, file: !2, line: 507, column: 9)
!905 = !DILocation(line: 507, column: 14, scope: !904, atomGroup: 1, atomRank: 2)
!906 = !DILocation(line: 507, column: 14, scope: !904, atomGroup: 1, atomRank: 1)
!907 = !DILocation(line: 510, column: 14, scope: !908, atomGroup: 3, atomRank: 2)
!908 = distinct !DILexicalBlock(scope: !897, file: !2, line: 510, column: 9)
!909 = !DILocation(line: 513, column: 12, scope: !910)
!910 = distinct !DILexicalBlock(scope: !897, file: !2, line: 513, column: 9)
!911 = !DILocation(line: 510, column: 14, scope: !908, atomGroup: 3, atomRank: 1)
!912 = !DILocation(line: 513, column: 14, scope: !910, atomGroup: 5, atomRank: 2)
!913 = !DILocation(line: 513, column: 14, scope: !910, atomGroup: 5, atomRank: 1)
!914 = !DILocation(line: 516, column: 14, scope: !915, atomGroup: 7, atomRank: 2)
!915 = distinct !DILexicalBlock(scope: !897, file: !2, line: 516, column: 9)
!916 = !DILocation(line: 519, column: 12, scope: !917)
!917 = distinct !DILexicalBlock(scope: !897, file: !2, line: 519, column: 9)
!918 = !DILocation(line: 516, column: 14, scope: !915, atomGroup: 7, atomRank: 1)
!919 = !DILocation(line: 519, column: 14, scope: !917, atomGroup: 9, atomRank: 2)
!920 = !DILocation(line: 519, column: 14, scope: !917, atomGroup: 9, atomRank: 1)
!921 = !DILocation(line: 522, column: 14, scope: !922, atomGroup: 11, atomRank: 2)
!922 = distinct !DILexicalBlock(scope: !897, file: !2, line: 522, column: 9)
!923 = !DILocation(line: 525, column: 1, scope: !897, atomGroup: 13, atomRank: 1)
!924 = !DILocation(line: 525, column: 1, scope: !897)
!925 = !DILocation(line: 522, column: 14, scope: !922, atomGroup: 11, atomRank: 1)
!926 = !DILocation(line: 0, scope: !862)
!927 = !DILocation(line: 412, column: 61, scope: !862)
!928 = !DILocation(line: 416, column: 19, scope: !871, atomGroup: 267, atomRank: 1)
!929 = !DILocation(line: 416, column: 5, scope: !862, atomGroup: 268, atomRank: 1)
!930 = !DILocation(line: 413, column: 45, scope: !862)
!931 = !DILocation(line: 416, column: 5, scope: !862)
!932 = !DILocation(line: 417, column: 19, scope: !876)
!933 = !DILocation(line: 417, column: 25, scope: !876)
!934 = !DILocation(line: 417, column: 25, scope: !876, atomGroup: 6, atomRank: 2)
!935 = !DILocation(line: 417, column: 13, scope: !876, atomGroup: 6, atomRank: 1)
!936 = !DILocation(line: 420, column: 11, scope: !877, atomGroup: 8, atomRank: 2)
!937 = !DILocation(line: 416, column: 40, scope: !871, atomGroup: 9, atomRank: 2)
!938 = !DILocation(line: 416, column: 19, scope: !871, atomGroup: 4, atomRank: 1)
!939 = !DILocation(line: 416, column: 5, scope: !862, atomGroup: 5, atomRank: 1)
!940 = distinct !{!940, !931, !941}
!941 = !DILocation(line: 421, column: 5, scope: !862)
!942 = !DILocation(line: 423, column: 1, scope: !862, atomGroup: 12, atomRank: 1)
!943 = distinct !DISubprogram(name: "EftSprAnim_Restart", scope: !2, file: !2, line: 477, type: !586, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !944, keyInstructions: true)
!944 = !{!945, !946, !947, !948, !949, !950}
!945 = !DILocalVariable(name: "anim", arg: 1, scope: !943, file: !2, line: 477, type: !422)
!946 = !DILocalVariable(name: "pack", scope: !943, file: !2, line: 478, type: !427)
!947 = !DILocalVariable(name: "def", scope: !943, file: !2, line: 479, type: !269)
!948 = !DILocalVariable(name: "n", scope: !943, file: !2, line: 480, type: !33)
!949 = !DILocalVariable(name: "st", scope: !943, file: !2, line: 481, type: !594)
!950 = !DILocalVariable(name: "i", scope: !943, file: !2, line: 482, type: !33)
!951 = !DILocation(line: 0, scope: !943)
!952 = !DILocation(line: 478, column: 61, scope: !943)
!953 = !DILocation(line: 478, column: 55, scope: !943)
!954 = !DILocation(line: 0, scope: !525, inlinedAt: !955)
!955 = distinct !DILocation(line: 479, column: 43, scope: !943)
!956 = !DILocation(line: 0, scope: !607, inlinedAt: !957)
!957 = distinct !DILocation(line: 480, column: 13, scope: !943)
!958 = !DILocation(line: 1277, column: 18, scope: !607, inlinedAt: !957)
!959 = !DILocation(line: 1277, column: 18, scope: !607, inlinedAt: !957, atomGroup: 1, atomRank: 3)
!960 = !DILocation(line: 1277, column: 12, scope: !607, inlinedAt: !957, atomGroup: 1, atomRank: 2)
!961 = !DILocation(line: 484, column: 19, scope: !962, atomGroup: 269, atomRank: 1)
!962 = distinct !DILexicalBlock(scope: !943, file: !2, line: 484, column: 5)
!963 = !DILocation(line: 484, column: 5, scope: !943, atomGroup: 270, atomRank: 1)
!964 = !DILocation(line: 481, column: 45, scope: !943)
!965 = !DILocation(line: 1283, column: 18, scope: !525, inlinedAt: !955)
!966 = !DILocation(line: 479, column: 43, scope: !943, atomGroup: 2, atomRank: 2)
!967 = !DILocation(line: 484, column: 5, scope: !943)
!968 = !DILocation(line: 485, column: 13, scope: !969)
!969 = distinct !DILexicalBlock(scope: !962, file: !2, line: 484, column: 29)
!970 = !DILocation(line: 485, column: 17, scope: !969, atomGroup: 8, atomRank: 1)
!971 = !DILocation(line: 486, column: 23, scope: !969, atomGroup: 9, atomRank: 1)
!972 = !DILocation(line: 487, column: 30, scope: !969)
!973 = !DILocation(line: 487, column: 25, scope: !969)
!974 = !DILocation(line: 487, column: 37, scope: !969, atomGroup: 10, atomRank: 3)
!975 = !DILocation(line: 487, column: 25, scope: !969, atomGroup: 10, atomRank: 2)
!976 = !DILocation(line: 487, column: 13, scope: !969)
!977 = !DILocation(line: 487, column: 23, scope: !969, atomGroup: 10, atomRank: 1)
!978 = !DILocation(line: 488, column: 28, scope: !969)
!979 = !DILocation(line: 488, column: 28, scope: !969, atomGroup: 11, atomRank: 3)
!980 = !DILocation(line: 488, column: 23, scope: !969, atomGroup: 11, atomRank: 2)
!981 = !DILocation(line: 488, column: 13, scope: !969)
!982 = !DILocation(line: 488, column: 21, scope: !969, atomGroup: 11, atomRank: 1)
!983 = !DILocation(line: 489, column: 29, scope: !969, atomGroup: 12, atomRank: 3)
!984 = !DILocation(line: 489, column: 24, scope: !969, atomGroup: 12, atomRank: 2)
!985 = !DILocation(line: 489, column: 13, scope: !969)
!986 = !DILocation(line: 489, column: 22, scope: !969, atomGroup: 12, atomRank: 1)
!987 = !DILocation(line: 490, column: 13, scope: !969)
!988 = !DILocation(line: 490, column: 19, scope: !969, atomGroup: 13, atomRank: 1)
!989 = !DILocation(line: 491, column: 13, scope: !969)
!990 = !DILocation(line: 491, column: 19, scope: !969, atomGroup: 14, atomRank: 1)
!991 = !DILocation(line: 492, column: 26, scope: !969)
!992 = !DILocation(line: 492, column: 26, scope: !969, atomGroup: 15, atomRank: 3)
!993 = !DILocation(line: 492, column: 21, scope: !969, atomGroup: 15, atomRank: 2)
!994 = !DILocation(line: 492, column: 13, scope: !969)
!995 = !DILocation(line: 492, column: 19, scope: !969, atomGroup: 15, atomRank: 1)
!996 = !DILocation(line: 493, column: 13, scope: !969)
!997 = !DILocation(line: 493, column: 19, scope: !969, atomGroup: 16, atomRank: 1)
!998 = !DILocation(line: 494, column: 13, scope: !969)
!999 = !DILocation(line: 494, column: 19, scope: !969, atomGroup: 17, atomRank: 1)
!1000 = !DILocation(line: 495, column: 18, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !969, file: !2, line: 495, column: 13)
!1002 = !DILocation(line: 495, column: 24, scope: !1001)
!1003 = !DILocation(line: 495, column: 24, scope: !1001, atomGroup: 18, atomRank: 2)
!1004 = !DILocation(line: 495, column: 24, scope: !1001, atomGroup: 18, atomRank: 1)
!1005 = !DILocation(line: 496, column: 58, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !1001, file: !2, line: 495, column: 31)
!1007 = !DILocation(line: 0, scope: !663, inlinedAt: !1008)
!1008 = distinct !DILocation(line: 496, column: 29, scope: !1006)
!1009 = !DILocation(line: 1293, column: 17, scope: !663, inlinedAt: !1008)
!1010 = !DILocation(line: 1293, column: 27, scope: !663, inlinedAt: !1008)
!1011 = !DILocation(line: 1293, column: 12, scope: !663, inlinedAt: !1008)
!1012 = !DILocation(line: 1293, column: 41, scope: !663, inlinedAt: !1008)
!1013 = !DILocation(line: 1293, column: 41, scope: !663, inlinedAt: !1008, atomGroup: 1, atomRank: 2)
!1014 = !DILocation(line: 496, column: 29, scope: !1006, atomGroup: 19, atomRank: 2)
!1015 = !DILocation(line: 496, column: 27, scope: !1006, atomGroup: 19, atomRank: 1)
!1016 = !DILocation(line: 0, scope: !677, inlinedAt: !1017)
!1017 = distinct !DILocation(line: 497, column: 29, scope: !1006)
!1018 = !DILocation(line: 1288, column: 17, scope: !677, inlinedAt: !1017)
!1019 = !DILocation(line: 1288, column: 27, scope: !677, inlinedAt: !1017)
!1020 = !DILocation(line: 1288, column: 12, scope: !677, inlinedAt: !1017)
!1021 = !DILocation(line: 1288, column: 39, scope: !677, inlinedAt: !1017)
!1022 = !DILocation(line: 1288, column: 39, scope: !677, inlinedAt: !1017, atomGroup: 1, atomRank: 2)
!1023 = !DILocation(line: 497, column: 29, scope: !1006, atomGroup: 20, atomRank: 2)
!1024 = !DILocation(line: 497, column: 27, scope: !1006, atomGroup: 20, atomRank: 1)
!1025 = !DILocation(line: 498, column: 30, scope: !1006)
!1026 = !DILocation(line: 498, column: 30, scope: !1006, atomGroup: 21, atomRank: 3)
!1027 = !DILocation(line: 498, column: 25, scope: !1006, atomGroup: 21, atomRank: 2)
!1028 = !DILocation(line: 498, column: 23, scope: !1006, atomGroup: 21, atomRank: 1)
!1029 = !DILocation(line: 499, column: 9, scope: !1006)
!1030 = !DILocation(line: 500, column: 11, scope: !969, atomGroup: 22, atomRank: 2)
!1031 = !DILocation(line: 501, column: 12, scope: !969, atomGroup: 23, atomRank: 2)
!1032 = !DILocation(line: 484, column: 25, scope: !962, atomGroup: 24, atomRank: 2)
!1033 = !DILocation(line: 484, column: 19, scope: !962, atomGroup: 6, atomRank: 1)
!1034 = !DILocation(line: 484, column: 5, scope: !943, atomGroup: 7, atomRank: 1)
!1035 = distinct !{!1035, !967, !1036}
!1036 = !DILocation(line: 502, column: 5, scope: !943)
!1037 = !DILocation(line: 503, column: 1, scope: !943, atomGroup: 26, atomRank: 1)
!1038 = distinct !DISubprogram(name: "EftSprAnim_Draw", scope: !2, file: !2, line: 357, type: !586, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1039, keyInstructions: true)
!1039 = !{!1040, !1041, !1042, !1049, !1050, !1051, !1052, !1053, !1055, !1056}
!1040 = !DILocalVariable(name: "anim", arg: 1, scope: !1038, file: !2, line: 357, type: !422)
!1041 = !DILocalVariable(name: "color", scope: !1038, file: !2, line: 358, type: !46)
!1042 = !DILocalVariable(name: "oriented", scope: !1038, file: !2, line: 359, type: !1043)
!1043 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeMtx", file: !2, line: 34, baseType: !1044)
!1044 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeMtx", file: !2, line: 32, size: 512, align: 128, elements: !1045)
!1045 = !{!1046}
!1046 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1044, file: !2, line: 33, baseType: !1047, size: 512)
!1047 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 512, elements: !1048)
!1048 = !{!59, !59}
!1049 = !DILocalVariable(name: "billboard", scope: !1038, file: !2, line: 360, type: !1043)
!1050 = !DILocalVariable(name: "ok", scope: !1038, file: !2, line: 361, type: !33)
!1051 = !DILocalVariable(name: "pack", scope: !1038, file: !2, line: 362, type: !427)
!1052 = !DILocalVariable(name: "st", scope: !1038, file: !2, line: 363, type: !594)
!1053 = !DILocalVariable(name: "m", scope: !1038, file: !2, line: 364, type: !1054)
!1054 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1043, size: 32)
!1055 = !DILocalVariable(name: "mode", scope: !1038, file: !2, line: 365, type: !33)
!1056 = !DILocalVariable(name: "i", scope: !1038, file: !2, line: 366, type: !33)
!1057 = distinct !DIAssignID()
!1058 = !DILocation(line: 0, scope: !1038)
!1059 = distinct !DIAssignID()
!1060 = distinct !DIAssignID()
!1061 = !DILocation(line: 358, column: 5, scope: !1038)
!1062 = !DILocation(line: 359, column: 5, scope: !1038)
!1063 = !DILocation(line: 360, column: 5, scope: !1038)
!1064 = !DILocation(line: 368, column: 5, scope: !1038)
!1065 = !DILocation(line: 369, column: 5, scope: !1038)
!1066 = !DILocation(line: 370, column: 10, scope: !1038, atomGroup: 2, atomRank: 2)
!1067 = !DILocation(line: 371, column: 5, scope: !1038)
!1068 = !DILocation(line: 372, column: 21, scope: !1038)
!1069 = !DILocation(line: 372, column: 34, scope: !1038)
!1070 = !DILocation(line: 372, column: 20, scope: !1038)
!1071 = !DILocation(line: 372, column: 5, scope: !1038)
!1072 = !DILocation(line: 373, column: 33, scope: !1038)
!1073 = !DILocation(line: 374, column: 16, scope: !1038)
!1074 = !DILocation(line: 375, column: 22, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1038, file: !2, line: 375, column: 5)
!1076 = !DILocation(line: 375, column: 14, scope: !1075, atomGroup: 347, atomRank: 1)
!1077 = !DILocation(line: 375, column: 5, scope: !1038, atomGroup: 348, atomRank: 1)
!1078 = !DILocation(line: 378, column: 41, scope: !1079)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 378, column: 13)
!1080 = distinct !DILexicalBlock(scope: !1075, file: !2, line: 375, column: 39)
!1081 = !DILocation(line: 378, column: 37, scope: !1079)
!1082 = !DILocalVariable(name: "def", arg: 1, scope: !1083, file: !2, line: 353, type: !1086)
!1083 = distinct !DISubprogram(name: "EftSprLayerDef_TestFlag", scope: !2, file: !2, line: 353, type: !1084, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1088, keyInstructions: true)
!1084 = !DISubroutineType(types: !1085)
!1085 = !{!33, !1086, !33}
!1086 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1087, size: 64)
!1087 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !270)
!1088 = !{!1082, !1089}
!1089 = !DILocalVariable(name: "flag", arg: 2, scope: !1083, file: !2, line: 353, type: !33)
!1090 = !DILocation(line: 0, scope: !1083, inlinedAt: !1091)
!1091 = distinct !DILocation(line: 378, column: 13, scope: !1079)
!1092 = !DILocation(line: 354, column: 18, scope: !1083, inlinedAt: !1091)
!1093 = !DILocation(line: 378, column: 13, scope: !1079, atomGroup: 9, atomRank: 2)
!1094 = !DILocation(line: 0, scope: !1083, inlinedAt: !1095)
!1095 = distinct !DILocation(line: 381, column: 13, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 381, column: 13)
!1097 = !DILocation(line: 381, column: 13, scope: !1096, atomGroup: 11, atomRank: 2)
!1098 = !DILocation(line: 381, column: 13, scope: !1096, atomGroup: 11, atomRank: 1)
!1099 = !DILocation(line: 382, column: 26, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1096, file: !2, line: 381, column: 52)
!1101 = !DILocation(line: 382, column: 32, scope: !1100)
!1102 = !DILocation(line: 382, column: 37, scope: !1100, atomGroup: 12, atomRank: 3)
!1103 = !DILocation(line: 382, column: 37, scope: !1100, atomGroup: 12, atomRank: 2)
!1104 = !DILocation(line: 383, column: 9, scope: !1100)
!1105 = !DILocation(line: 0, scope: !1080)
!1106 = !DILocation(line: 384, column: 19, scope: !1107)
!1107 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 384, column: 13)
!1108 = !DILocation(line: 384, column: 29, scope: !1107)
!1109 = !DILocation(line: 384, column: 29, scope: !1107, atomGroup: 13, atomRank: 1)
!1110 = !DILocation(line: 387, column: 29, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 387, column: 13)
!1112 = !DILocation(line: 387, column: 29, scope: !1111, atomGroup: 15, atomRank: 2)
!1113 = !DILocation(line: 390, column: 29, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 390, column: 13)
!1115 = !DILocation(line: 390, column: 29, scope: !1114, atomGroup: 17, atomRank: 2)
!1116 = !DILocation(line: 390, column: 29, scope: !1114, atomGroup: 17, atomRank: 1)
!1117 = !DILocation(line: 393, column: 29, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 393, column: 13)
!1119 = !DILocation(line: 393, column: 29, scope: !1118, atomGroup: 19, atomRank: 2)
!1120 = !DILocation(line: 393, column: 29, scope: !1118, atomGroup: 19, atomRank: 1)
!1121 = !DILocation(line: 396, column: 29, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 396, column: 13)
!1123 = !DILocation(line: 396, column: 29, scope: !1122, atomGroup: 21, atomRank: 2)
!1124 = !DILocation(line: 396, column: 29, scope: !1122, atomGroup: 21, atomRank: 1)
!1125 = !DILocation(line: 399, column: 9, scope: !1080)
!1126 = !DILocation(line: 400, column: 24, scope: !1080)
!1127 = !DILocation(line: 400, column: 17, scope: !1080)
!1128 = !DILocation(line: 400, column: 17, scope: !1080, atomGroup: 23, atomRank: 2)
!1129 = !DILocation(line: 400, column: 17, scope: !1080, atomGroup: 23, atomRank: 1)
!1130 = distinct !DIAssignID()
!1131 = !DILocation(line: 402, column: 38, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !1133, file: !2, line: 401, column: 36)
!1133 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 401, column: 13)
!1134 = !DILocation(line: 402, column: 34, scope: !1132)
!1135 = !DILocation(line: 402, column: 47, scope: !1132)
!1136 = !DILocation(line: 402, column: 43, scope: !1132)
!1137 = !DILocation(line: 402, column: 58, scope: !1132)
!1138 = !DILocation(line: 402, column: 54, scope: !1132)
!1139 = !DILocation(line: 402, column: 70, scope: !1132)
!1140 = !DILocation(line: 402, column: 64, scope: !1132)
!1141 = !DILocation(line: 387, column: 29, scope: !1111, atomGroup: 15, atomRank: 1)
!1142 = !DILocation(line: 402, column: 106, scope: !1132)
!1143 = !DILocation(line: 402, column: 101, scope: !1132)
!1144 = !DILocation(line: 403, column: 44, scope: !1132)
!1145 = !DILocation(line: 403, column: 55, scope: !1132)
!1146 = !DILocalVariable(name: "def", arg: 1, scope: !1147, file: !2, line: 753, type: !528)
!1147 = distinct !DISubprogram(name: "EftSprAnim_DrawLayer", scope: !2, file: !2, line: 753, type: !1148, scopeLine: 754, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1151, keyInstructions: true)
!1148 = !DISubroutineType(types: !1149)
!1149 = !{null, !528, !33, !33, !486, !1150, !1150, !559, !559, !559, !33, !33, !33}
!1150 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1043, size: 64)
!1151 = !{!1146, !1152, !1153, !1154, !1155, !1156, !1157, !1158, !1159, !1160, !1161, !1162}
!1152 = !DILocalVariable(name: "frame", arg: 2, scope: !1147, file: !2, line: 753, type: !33)
!1153 = !DILocalVariable(name: "time", arg: 3, scope: !1147, file: !2, line: 753, type: !33)
!1154 = !DILocalVariable(name: "tex", arg: 4, scope: !1147, file: !2, line: 753, type: !486)
!1155 = !DILocalVariable(name: "m", arg: 5, scope: !1147, file: !2, line: 753, type: !1150)
!1156 = !DILocalVariable(name: "oriented", arg: 6, scope: !1147, file: !2, line: 754, type: !1150)
!1157 = !DILocalVariable(name: "pos", arg: 7, scope: !1147, file: !2, line: 754, type: !559)
!1158 = !DILocalVariable(name: "spin", arg: 8, scope: !1147, file: !2, line: 754, type: !559)
!1159 = !DILocalVariable(name: "color", arg: 9, scope: !1147, file: !2, line: 754, type: !559)
!1160 = !DILocalVariable(name: "mode", arg: 10, scope: !1147, file: !2, line: 754, type: !33)
!1161 = !DILocalVariable(name: "rand1", arg: 11, scope: !1147, file: !2, line: 754, type: !33)
!1162 = !DILocalVariable(name: "rand2", arg: 12, scope: !1147, file: !2, line: 754, type: !33)
!1163 = !DILocation(line: 0, scope: !1147, inlinedAt: !1164)
!1164 = distinct !DILocation(line: 402, column: 13, scope: !1132)
!1165 = !DILocation(line: 755, column: 5, scope: !1147, inlinedAt: !1164)
!1166 = !DILocation(line: 404, column: 15, scope: !1132, atomGroup: 26, atomRank: 2)
!1167 = !DILocation(line: 375, column: 35, scope: !1075, atomGroup: 27, atomRank: 2)
!1168 = !DILocation(line: 375, column: 16, scope: !1075)
!1169 = !DILocation(line: 375, column: 14, scope: !1075, atomGroup: 5, atomRank: 1)
!1170 = !DILocation(line: 375, column: 5, scope: !1038, atomGroup: 6, atomRank: 1)
!1171 = distinct !{!1171, !1172, !1173}
!1172 = !DILocation(line: 375, column: 5, scope: !1038)
!1173 = !DILocation(line: 406, column: 5, scope: !1038)
!1174 = !DILocation(line: 407, column: 5, scope: !1038)
!1175 = !DILocation(line: 408, column: 1, scope: !1038)
!1176 = !DILocation(line: 408, column: 1, scope: !1038, atomGroup: 29, atomRank: 1)
!1177 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !2, file: !2, line: 133, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{null, !1150}
!1180 = distinct !DISubprogram(name: "EftSprAnim_BuildMatrices", scope: !2, file: !2, line: 562, type: !1181, scopeLine: 562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1183, keyInstructions: true)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{!33, !422, !1150, !1150}
!1183 = !{!1184, !1185, !1186, !1187, !1188, !1189}
!1184 = !DILocalVariable(name: "anim", arg: 1, scope: !1180, file: !2, line: 562, type: !422)
!1185 = !DILocalVariable(name: "oriented", arg: 2, scope: !1180, file: !2, line: 562, type: !1150)
!1186 = !DILocalVariable(name: "billboard", arg: 3, scope: !1180, file: !2, line: 562, type: !1150)
!1187 = !DILocalVariable(name: "dirM", scope: !1180, file: !2, line: 563, type: !1043)
!1188 = !DILocalVariable(name: "scaleM", scope: !1180, file: !2, line: 564, type: !1043)
!1189 = !DILocalVariable(name: "m", scope: !1180, file: !2, line: 565, type: !1043)
!1190 = distinct !DIAssignID()
!1191 = !DILocation(line: 0, scope: !1180)
!1192 = distinct !DIAssignID()
!1193 = distinct !DIAssignID()
!1194 = !DILocation(line: 563, column: 5, scope: !1180)
!1195 = !DILocation(line: 564, column: 5, scope: !1180)
!1196 = !DILocation(line: 565, column: 5, scope: !1180)
!1197 = !DILocation(line: 567, column: 5, scope: !1180)
!1198 = !DILocation(line: 568, column: 5, scope: !1180)
!1199 = !DILocation(line: 569, column: 5, scope: !1180)
!1200 = !DILocation(line: 570, column: 5, scope: !1180)
!1201 = !DILocation(line: 571, column: 42, scope: !1180)
!1202 = !DILocation(line: 571, column: 5, scope: !1180)
!1203 = !DILocation(line: 572, column: 44, scope: !1180)
!1204 = !DILocation(line: 572, column: 5, scope: !1180)
!1205 = !DILocation(line: 573, column: 5, scope: !1180)
!1206 = !DILocation(line: 574, column: 17, scope: !1180, atomGroup: 1, atomRank: 1)
!1207 = !DILocation(line: 575, column: 45, scope: !1180)
!1208 = !DILocation(line: 575, column: 63, scope: !1180, atomGroup: 4, atomRank: 1)
!1209 = !DILocation(line: 575, column: 25, scope: !1180)
!1210 = !DILocation(line: 575, column: 43, scope: !1180, atomGroup: 3, atomRank: 1)
!1211 = !DILocation(line: 575, column: 23, scope: !1180, atomGroup: 2, atomRank: 1)
!1212 = !DILocation(line: 576, column: 31, scope: !1180)
!1213 = !DILocation(line: 576, column: 44, scope: !1180)
!1214 = !DILocation(line: 576, column: 30, scope: !1180)
!1215 = !DILocation(line: 576, column: 5, scope: !1180)
!1216 = !DILocation(line: 577, column: 47, scope: !1180)
!1217 = !DILocation(line: 577, column: 66, scope: !1180, atomGroup: 7, atomRank: 1)
!1218 = !DILocation(line: 577, column: 26, scope: !1180)
!1219 = !DILocation(line: 577, column: 45, scope: !1180, atomGroup: 6, atomRank: 1)
!1220 = !DILocation(line: 577, column: 24, scope: !1180, atomGroup: 5, atomRank: 1)
!1221 = !DILocation(line: 578, column: 5, scope: !1180)
!1222 = !DILocation(line: 580, column: 1, scope: !1180)
!1223 = !DILocation(line: 579, column: 5, scope: !1180, atomGroup: 9, atomRank: 1)
!1224 = !DISubprogram(name: "Vu0Cur_Push", scope: !2, file: !2, line: 139, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !2, file: !2, line: 140, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1226 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 129, type: !1227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1227 = !DISubroutineType(types: !1228)
!1228 = !{null, !559, !559}
!1229 = !DILocation(line: 0, scope: !1147)
!1230 = !DILocation(line: 755, column: 5, scope: !1147)
!1231 = !DILocation(line: 756, column: 1, scope: !1147, atomGroup: 1, atomRank: 1)
!1232 = !DISubprogram(name: "Vu0Cur_Pop", scope: !2, file: !2, line: 141, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1233 = distinct !DISubprogram(name: "EftSprAnim_SetPos", scope: !2, file: !2, line: 426, type: !1234, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1236, keyInstructions: true)
!1234 = !DISubroutineType(types: !1235)
!1235 = !{null, !422, !559}
!1236 = !{!1237, !1238}
!1237 = !DILocalVariable(name: "anim", arg: 1, scope: !1233, file: !2, line: 426, type: !422)
!1238 = !DILocalVariable(name: "pos", arg: 2, scope: !1233, file: !2, line: 426, type: !559)
!1239 = !DILocation(line: 0, scope: !1233)
!1240 = !DILocation(line: 427, column: 11, scope: !1233)
!1241 = !DILocation(line: 427, column: 17, scope: !1233, atomGroup: 1, atomRank: 1)
!1242 = !DILocation(line: 428, column: 15, scope: !1233)
!1243 = !DILocation(line: 428, column: 17, scope: !1233, atomGroup: 2, atomRank: 1)
!1244 = !DILocation(line: 429, column: 1, scope: !1233, atomGroup: 3, atomRank: 1)
!1245 = distinct !DISubprogram(name: "EftSprAnim_SetDir", scope: !2, file: !2, line: 432, type: !1234, scopeLine: 432, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1246, keyInstructions: true)
!1246 = !{!1247, !1248}
!1247 = !DILocalVariable(name: "anim", arg: 1, scope: !1245, file: !2, line: 432, type: !422)
!1248 = !DILocalVariable(name: "dir", arg: 2, scope: !1245, file: !2, line: 432, type: !559)
!1249 = !DILocation(line: 0, scope: !1245)
!1250 = !DILocation(line: 433, column: 11, scope: !1245)
!1251 = !DILocation(line: 433, column: 17, scope: !1245, atomGroup: 1, atomRank: 1)
!1252 = !DILocation(line: 434, column: 15, scope: !1245)
!1253 = !DILocation(line: 434, column: 17, scope: !1245, atomGroup: 2, atomRank: 1)
!1254 = !DILocation(line: 435, column: 1, scope: !1245, atomGroup: 3, atomRank: 1)
!1255 = distinct !DISubprogram(name: "EftSprAnim_SetScale", scope: !2, file: !2, line: 438, type: !1234, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1256, keyInstructions: true)
!1256 = !{!1257, !1258}
!1257 = !DILocalVariable(name: "anim", arg: 1, scope: !1255, file: !2, line: 438, type: !422)
!1258 = !DILocalVariable(name: "scale", arg: 2, scope: !1255, file: !2, line: 438, type: !559)
!1259 = !DILocation(line: 0, scope: !1255)
!1260 = !DILocation(line: 439, column: 11, scope: !1255)
!1261 = !DILocation(line: 439, column: 19, scope: !1255, atomGroup: 1, atomRank: 1)
!1262 = !DILocation(line: 440, column: 17, scope: !1255)
!1263 = !DILocation(line: 440, column: 19, scope: !1255, atomGroup: 2, atomRank: 1)
!1264 = !DILocation(line: 441, column: 1, scope: !1255, atomGroup: 3, atomRank: 1)
!1265 = distinct !DISubprogram(name: "EftSprAnim_SetColor", scope: !2, file: !2, line: 444, type: !1234, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1266, keyInstructions: true)
!1266 = !{!1267, !1268}
!1267 = !DILocalVariable(name: "anim", arg: 1, scope: !1265, file: !2, line: 444, type: !422)
!1268 = !DILocalVariable(name: "color", arg: 2, scope: !1265, file: !2, line: 444, type: !559)
!1269 = !DILocation(line: 0, scope: !1265)
!1270 = !DILocation(line: 445, column: 11, scope: !1265)
!1271 = !DILocation(line: 445, column: 19, scope: !1265, atomGroup: 1, atomRank: 1)
!1272 = !DILocation(line: 446, column: 1, scope: !1265, atomGroup: 2, atomRank: 1)
!1273 = distinct !DISubprogram(name: "EftSprAnim_SetSlotFlag", scope: !2, file: !2, line: 449, type: !1274, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1276, keyInstructions: true)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{null, !422, !33}
!1276 = !{!1277, !1278}
!1277 = !DILocalVariable(name: "anim", arg: 1, scope: !1273, file: !2, line: 449, type: !422)
!1278 = !DILocalVariable(name: "flag", arg: 2, scope: !1273, file: !2, line: 449, type: !33)
!1279 = !DILocation(line: 0, scope: !1273)
!1280 = !DILocation(line: 450, column: 11, scope: !1273)
!1281 = !DILocation(line: 450, column: 17, scope: !1273)
!1282 = !DILocation(line: 450, column: 22, scope: !1273, atomGroup: 1, atomRank: 1)
!1283 = !DILocation(line: 451, column: 1, scope: !1273, atomGroup: 2, atomRank: 1)
!1284 = distinct !DISubprogram(name: "EftSprAnim_SetDrawFlags", scope: !2, file: !2, line: 454, type: !1274, scopeLine: 454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1285, keyInstructions: true)
!1285 = !{!1286, !1287}
!1286 = !DILocalVariable(name: "anim", arg: 1, scope: !1284, file: !2, line: 454, type: !422)
!1287 = !DILocalVariable(name: "flags", arg: 2, scope: !1284, file: !2, line: 454, type: !33)
!1288 = !DILocation(line: 0, scope: !1284)
!1289 = !DILocation(line: 455, column: 11, scope: !1284)
!1290 = !DILocation(line: 455, column: 21, scope: !1284, atomGroup: 1, atomRank: 1)
!1291 = !DILocation(line: 456, column: 1, scope: !1284, atomGroup: 2, atomRank: 1)
!1292 = distinct !DISubprogram(name: "EftSprAnim_KeepTextures", scope: !2, file: !2, line: 459, type: !586, scopeLine: 459, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1293, keyInstructions: true)
!1293 = !{!1294, !1295, !1296, !1297, !1298, !1299}
!1294 = !DILocalVariable(name: "anim", arg: 1, scope: !1292, file: !2, line: 459, type: !422)
!1295 = !DILocalVariable(name: "pack", scope: !1292, file: !2, line: 460, type: !427)
!1296 = !DILocalVariable(name: "tex", scope: !1292, file: !2, line: 461, type: !445)
!1297 = !DILocalVariable(name: "st", scope: !1292, file: !2, line: 462, type: !594)
!1298 = !DILocalVariable(name: "def", scope: !1292, file: !2, line: 463, type: !269)
!1299 = !DILocalVariable(name: "i", scope: !1292, file: !2, line: 464, type: !33)
!1300 = !DILocation(line: 0, scope: !1292)
!1301 = !DILocation(line: 460, column: 61, scope: !1292)
!1302 = !DILocation(line: 461, column: 48, scope: !1292)
!1303 = !DILocation(line: 461, column: 48, scope: !1292, atomGroup: 2, atomRank: 2)
!1304 = !DILocation(line: 466, column: 27, scope: !1305)
!1305 = distinct !DILexicalBlock(scope: !1292, file: !2, line: 466, column: 5)
!1306 = !DILocation(line: 466, column: 19, scope: !1305, atomGroup: 351, atomRank: 1)
!1307 = !DILocation(line: 466, column: 5, scope: !1292, atomGroup: 352, atomRank: 1)
!1308 = !DILocation(line: 462, column: 45, scope: !1292)
!1309 = !DILocation(line: 469, column: 20, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1311, file: !2, line: 469, column: 13)
!1311 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 466, column: 44)
!1312 = !DILocation(line: 467, column: 19, scope: !1311)
!1313 = !DILocation(line: 467, column: 19, scope: !1311, atomGroup: 7, atomRank: 2)
!1314 = !DILocation(line: 468, column: 11, scope: !1311, atomGroup: 8, atomRank: 2)
!1315 = !DILocation(line: 469, column: 38, scope: !1310)
!1316 = !DILocation(line: 469, column: 33, scope: !1310)
!1317 = !DILocation(line: 469, column: 30, scope: !1310)
!1318 = !DILocation(line: 469, column: 25, scope: !1310)
!1319 = !DILocation(line: 469, column: 25, scope: !1310, atomGroup: 9, atomRank: 2)
!1320 = !DILocation(line: 469, column: 13, scope: !1310, atomGroup: 9, atomRank: 1)
!1321 = !DILocation(line: 470, column: 55, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1310, file: !2, line: 469, column: 45)
!1323 = !DILocation(line: 470, column: 54, scope: !1322)
!1324 = !DILocation(line: 470, column: 39, scope: !1322, atomGroup: 10, atomRank: 2)
!1325 = !DILocation(line: 470, column: 27, scope: !1322)
!1326 = !DILocation(line: 470, column: 13, scope: !1322)
!1327 = !DILocation(line: 470, column: 37, scope: !1322, atomGroup: 10, atomRank: 1)
!1328 = !DILocation(line: 471, column: 36, scope: !1322)
!1329 = !DILocation(line: 471, column: 31, scope: !1322)
!1330 = !DILocation(line: 471, column: 28, scope: !1322)
!1331 = !DILocation(line: 471, column: 23, scope: !1322)
!1332 = !DILocation(line: 471, column: 23, scope: !1322, atomGroup: 11, atomRank: 2)
!1333 = !DILocation(line: 471, column: 23, scope: !1322, atomGroup: 11, atomRank: 1)
!1334 = !DILocation(line: 472, column: 9, scope: !1322)
!1335 = !DILocation(line: 466, column: 40, scope: !1305, atomGroup: 12, atomRank: 2)
!1336 = !DILocation(line: 466, column: 21, scope: !1305)
!1337 = !DILocation(line: 466, column: 19, scope: !1305, atomGroup: 5, atomRank: 1)
!1338 = !DILocation(line: 466, column: 5, scope: !1292, atomGroup: 6, atomRank: 1)
!1339 = distinct !{!1339, !1340, !1341}
!1340 = !DILocation(line: 466, column: 5, scope: !1292)
!1341 = !DILocation(line: 473, column: 5, scope: !1292)
!1342 = !DILocation(line: 474, column: 1, scope: !1292, atomGroup: 14, atomRank: 1)
!1343 = distinct !DISubprogram(name: "EftVram_AddTex", scope: !2, file: !2, line: 1833, type: !1344, scopeLine: 1833, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1347, keyInstructions: true)
!1344 = !DISubroutineType(types: !1345)
!1345 = !{!80, !1346, !33, !33}
!1346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !451, size: 64)
!1347 = !{!1348, !1349, !1350, !1351, !1361, !1362}
!1348 = !DILocalVariable(name: "tex", arg: 1, scope: !1343, file: !2, line: 1833, type: !1346)
!1349 = !DILocalVariable(name: "tcc", arg: 2, scope: !1343, file: !2, line: 1833, type: !33)
!1350 = !DILocalVariable(name: "tfx", arg: 3, scope: !1343, file: !2, line: 1833, type: !33)
!1351 = !DILocalVariable(name: "e", scope: !1343, file: !2, line: 1834, type: !1352)
!1352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1353, size: 32)
!1353 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeVramEntry", file: !42, line: 132, baseType: !1354)
!1354 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeVramEntry", file: !42, line: 127, size: 128, elements: !1355)
!1355 = !{!1356, !1358, !1359, !1360}
!1356 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !1354, file: !42, line: 128, baseType: !1357, size: 32)
!1357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !451, size: 32)
!1358 = !DIDerivedType(tag: DW_TAG_member, name: "imageBlock", scope: !1354, file: !42, line: 129, baseType: !33, size: 32, offset: 32)
!1359 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlock", scope: !1354, file: !42, line: 130, baseType: !33, size: 32, offset: 64)
!1360 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1354, file: !42, line: 131, baseType: !33, size: 32, offset: 96)
!1361 = !DILocalVariable(name: "tex0", scope: !1343, file: !2, line: 1835, type: !80)
!1362 = !DILocalVariable(name: "clutAt", scope: !1363, file: !2, line: 1839, type: !33)
!1363 = distinct !DILexicalBlock(scope: !1343, file: !2, line: 1838, column: 5)
!1364 = distinct !DIAssignID()
!1365 = !DILocation(line: 0, scope: !1363)
!1366 = !DILocation(line: 0, scope: !1343)
!1367 = !DILocation(line: 1834, column: 42, scope: !1343)
!1368 = !DILocation(line: 1834, column: 68, scope: !1343)
!1369 = !DILocation(line: 1834, column: 42, scope: !1343, atomGroup: 1, atomRank: 2)
!1370 = !DILocation(line: 1839, column: 9, scope: !1363)
!1371 = !DILocation(line: 1841, column: 33, scope: !1372)
!1372 = distinct !DILexicalBlock(scope: !1363, file: !2, line: 1841, column: 13)
!1373 = !DILocation(line: 1841, column: 40, scope: !1372)
!1374 = !DILocation(line: 1841, column: 65, scope: !1372)
!1375 = !DILocation(line: 1841, column: 14, scope: !1372)
!1376 = !DILocation(line: 1841, column: 14, scope: !1372, atomGroup: 2, atomRank: 2)
!1377 = !DILocation(line: 1841, column: 13, scope: !1372, atomGroup: 2, atomRank: 1)
!1378 = !DILocation(line: 1842, column: 25, scope: !1379, atomGroup: 3, atomRank: 2)
!1379 = distinct !DILexicalBlock(scope: !1372, file: !2, line: 1841, column: 87)
!1380 = !DILocation(line: 1842, column: 13, scope: !1379, atomGroup: 3, atomRank: 1)
!1381 = !DILocation(line: 1844, column: 13, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1363, file: !2, line: 1844, column: 13)
!1383 = !DILocation(line: 1844, column: 23, scope: !1382)
!1384 = !DILocation(line: 1844, column: 33, scope: !1382)
!1385 = !DILocation(line: 1844, column: 20, scope: !1382, atomGroup: 4, atomRank: 2)
!1386 = !DILocation(line: 1844, column: 20, scope: !1382, atomGroup: 4, atomRank: 1)
!1387 = !DILocation(line: 1845, column: 22, scope: !1388, atomGroup: 5, atomRank: 2)
!1388 = distinct !DILexicalBlock(scope: !1382, file: !2, line: 1844, column: 43)
!1389 = !DILocation(line: 1845, column: 20, scope: !1388, atomGroup: 5, atomRank: 1)
!1390 = !DILocation(line: 1846, column: 29, scope: !1388)
!1391 = !DILocation(line: 1846, column: 39, scope: !1388)
!1392 = !DILocation(line: 1846, column: 39, scope: !1388, atomGroup: 6, atomRank: 2)
!1393 = !DILocation(line: 1846, column: 16, scope: !1388)
!1394 = !DILocation(line: 1846, column: 27, scope: !1388, atomGroup: 6, atomRank: 1)
!1395 = !DILocation(line: 1847, column: 16, scope: !1388)
!1396 = !DILocation(line: 1847, column: 26, scope: !1388, atomGroup: 7, atomRank: 1)
!1397 = !DILocation(line: 1848, column: 16, scope: !1388)
!1398 = !DILocation(line: 1848, column: 22, scope: !1388, atomGroup: 8, atomRank: 1)
!1399 = !DILocation(line: 1849, column: 13, scope: !1388)
!1400 = !DILocation(line: 1849, column: 23, scope: !1388)
!1401 = !DILocation(line: 1849, column: 28, scope: !1388)
!1402 = !DILocation(line: 1849, column: 28, scope: !1388, atomGroup: 9, atomRank: 2)
!1403 = !DILocation(line: 1849, column: 28, scope: !1388, atomGroup: 9, atomRank: 1)
!1404 = !DILocation(line: 1850, column: 23, scope: !1388)
!1405 = !DILocation(line: 1850, column: 23, scope: !1388, atomGroup: 10, atomRank: 2)
!1406 = !DILocation(line: 1850, column: 23, scope: !1388, atomGroup: 10, atomRank: 1)
!1407 = !DILocation(line: 1851, column: 35, scope: !1388)
!1408 = !DILocation(line: 1851, column: 44, scope: !1388)
!1409 = !DILocation(line: 1851, column: 56, scope: !1388)
!1410 = !DILocation(line: 1851, column: 65, scope: !1388)
!1411 = !DILocation(line: 1851, column: 79, scope: !1388)
!1412 = !DILocation(line: 1851, column: 89, scope: !1388)
!1413 = !DILocation(line: 1851, column: 74, scope: !1388)
!1414 = !DILocation(line: 1851, column: 72, scope: !1388)
!1415 = !DILocation(line: 1851, column: 104, scope: !1388)
!1416 = !DILocation(line: 1851, column: 121, scope: !1388)
!1417 = !DILocation(line: 1851, column: 52, scope: !1388)
!1418 = !DILocation(line: 1851, column: 101, scope: !1388, atomGroup: 11, atomRank: 2)
!1419 = !DILocation(line: 1852, column: 41, scope: !1388)
!1420 = !DILocation(line: 1852, column: 48, scope: !1388)
!1421 = !DILocation(line: 1852, column: 33, scope: !1388, atomGroup: 12, atomRank: 2)
!1422 = !DILocation(line: 1852, column: 33, scope: !1388, atomGroup: 12, atomRank: 1)
!1423 = !DILocation(line: 1853, column: 13, scope: !1388, atomGroup: 13, atomRank: 1)
!1424 = !DILocation(line: 1855, column: 5, scope: !1343)
!1425 = !DILocation(line: 1857, column: 14, scope: !1343, atomGroup: 14, atomRank: 2)
!1426 = !DILocation(line: 1857, column: 12, scope: !1343, atomGroup: 14, atomRank: 1)
!1427 = !DILocation(line: 1858, column: 21, scope: !1343)
!1428 = !DILocation(line: 1858, column: 31, scope: !1343)
!1429 = !DILocation(line: 1858, column: 31, scope: !1343, atomGroup: 15, atomRank: 2)
!1430 = !DILocation(line: 1858, column: 8, scope: !1343)
!1431 = !DILocation(line: 1858, column: 19, scope: !1343, atomGroup: 15, atomRank: 1)
!1432 = !DILocation(line: 1859, column: 20, scope: !1343)
!1433 = !DILocation(line: 1859, column: 30, scope: !1343)
!1434 = !DILocation(line: 1859, column: 30, scope: !1343, atomGroup: 16, atomRank: 2)
!1435 = !DILocation(line: 1859, column: 8, scope: !1343)
!1436 = !DILocation(line: 1859, column: 18, scope: !1343, atomGroup: 16, atomRank: 1)
!1437 = !DILocation(line: 1860, column: 8, scope: !1343)
!1438 = !DILocation(line: 1860, column: 14, scope: !1343, atomGroup: 17, atomRank: 1)
!1439 = !DILocation(line: 1861, column: 5, scope: !1343)
!1440 = !DILocation(line: 1861, column: 15, scope: !1343)
!1441 = !DILocation(line: 1861, column: 20, scope: !1343)
!1442 = !DILocation(line: 1861, column: 20, scope: !1343, atomGroup: 18, atomRank: 2)
!1443 = !DILocation(line: 1861, column: 20, scope: !1343, atomGroup: 18, atomRank: 1)
!1444 = !DILocation(line: 1862, column: 15, scope: !1343)
!1445 = !DILocation(line: 1862, column: 15, scope: !1343, atomGroup: 19, atomRank: 2)
!1446 = !DILocation(line: 1862, column: 15, scope: !1343, atomGroup: 19, atomRank: 1)
!1447 = !DILocation(line: 1863, column: 27, scope: !1343)
!1448 = !DILocation(line: 1863, column: 36, scope: !1343)
!1449 = !DILocation(line: 1863, column: 48, scope: !1343)
!1450 = !DILocation(line: 1863, column: 57, scope: !1343)
!1451 = !DILocation(line: 1863, column: 71, scope: !1343)
!1452 = !DILocation(line: 1863, column: 81, scope: !1343)
!1453 = !DILocation(line: 1863, column: 66, scope: !1343)
!1454 = !DILocation(line: 1863, column: 64, scope: !1343)
!1455 = !DILocation(line: 1864, column: 33, scope: !1343)
!1456 = !DILocation(line: 1864, column: 13, scope: !1343)
!1457 = !DILocation(line: 1864, column: 42, scope: !1343)
!1458 = !DILocation(line: 1863, column: 93, scope: !1343, atomGroup: 20, atomRank: 2)
!1459 = !DILocation(line: 1865, column: 33, scope: !1343)
!1460 = !DILocation(line: 1865, column: 40, scope: !1343)
!1461 = !DILocation(line: 1865, column: 25, scope: !1343, atomGroup: 21, atomRank: 2)
!1462 = !DILocation(line: 1865, column: 25, scope: !1343, atomGroup: 21, atomRank: 1)
!1463 = !DILocation(line: 1866, column: 32, scope: !1343)
!1464 = !DILocation(line: 1866, column: 39, scope: !1343)
!1465 = !DILocation(line: 1866, column: 5, scope: !1343)
!1466 = !DILocation(line: 1866, column: 15, scope: !1343)
!1467 = !DILocation(line: 1866, column: 24, scope: !1343)
!1468 = !DILocation(line: 1866, column: 24, scope: !1343, atomGroup: 22, atomRank: 2)
!1469 = !DILocation(line: 1866, column: 24, scope: !1343, atomGroup: 22, atomRank: 1)
!1470 = !DILocation(line: 1867, column: 5, scope: !1343, atomGroup: 23, atomRank: 1)
!1471 = !DILocation(line: 1868, column: 1, scope: !1343, atomGroup: 24, atomRank: 1)
!1472 = distinct !DISubprogram(name: "EftSprAnim_BuildDirMtx", scope: !2, file: !2, line: 528, type: !1473, scopeLine: 528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1475, keyInstructions: true)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{!33, !1150, !559}
!1475 = !{!1476, !1477, !1478, !1479, !1480}
!1476 = !DILocalVariable(name: "out", arg: 1, scope: !1472, file: !2, line: 528, type: !1150)
!1477 = !DILocalVariable(name: "dir", arg: 2, scope: !1472, file: !2, line: 528, type: !559)
!1478 = !DILocalVariable(name: "up", scope: !1472, file: !2, line: 529, type: !46)
!1479 = !DILocalVariable(name: "right", scope: !1472, file: !2, line: 530, type: !46)
!1480 = !DILocalVariable(name: "fwd", scope: !1472, file: !2, line: 531, type: !46)
!1481 = distinct !DIAssignID()
!1482 = !DILocation(line: 0, scope: !1472)
!1483 = distinct !DIAssignID()
!1484 = distinct !DIAssignID()
!1485 = !DILocation(line: 529, column: 5, scope: !1472)
!1486 = !DILocation(line: 530, column: 5, scope: !1472)
!1487 = !DILocation(line: 531, column: 5, scope: !1472)
!1488 = !DILocation(line: 533, column: 5, scope: !1472)
!1489 = !DILocation(line: 534, column: 14, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 534, column: 9)
!1491 = !DILocation(line: 534, column: 16, scope: !1490, atomGroup: 1, atomRank: 2)
!1492 = !DILocation(line: 534, column: 26, scope: !1490, atomGroup: 1, atomRank: 1)
!1493 = !DILocation(line: 534, column: 34, scope: !1490)
!1494 = !DILocation(line: 534, column: 36, scope: !1490, atomGroup: 2, atomRank: 2)
!1495 = !DILocation(line: 534, column: 56, scope: !1490, atomGroup: 2, atomRank: 1)
!1496 = !DILocation(line: 534, column: 64, scope: !1490)
!1497 = !DILocation(line: 534, column: 66, scope: !1490, atomGroup: 3, atomRank: 2)
!1498 = !DILocation(line: 534, column: 56, scope: !1490, atomGroup: 3, atomRank: 1)
!1499 = !DILocation(line: 535, column: 9, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1490, file: !2, line: 534, column: 77)
!1501 = !DILocation(line: 537, column: 14, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 537, column: 9)
!1503 = !DILocation(line: 536, column: 5, scope: !1500)
!1504 = !DILocation(line: 537, column: 16, scope: !1502, atomGroup: 4, atomRank: 2)
!1505 = !DILocation(line: 537, column: 26, scope: !1502, atomGroup: 4, atomRank: 1)
!1506 = !DILocation(line: 537, column: 34, scope: !1502)
!1507 = !DILocation(line: 537, column: 36, scope: !1502, atomGroup: 5, atomRank: 2)
!1508 = !DILocation(line: 537, column: 56, scope: !1502, atomGroup: 5, atomRank: 1)
!1509 = !DILocation(line: 537, column: 64, scope: !1502)
!1510 = !DILocation(line: 537, column: 66, scope: !1502, atomGroup: 6, atomRank: 2)
!1511 = !DILocation(line: 537, column: 56, scope: !1502, atomGroup: 6, atomRank: 1)
!1512 = !DILocation(line: 538, column: 9, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1502, file: !2, line: 537, column: 77)
!1514 = !DILocation(line: 539, column: 5, scope: !1513)
!1515 = !DILocation(line: 540, column: 5, scope: !1472)
!1516 = !DILocation(line: 541, column: 13, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1472, file: !2, line: 541, column: 9)
!1518 = !DILocation(line: 541, column: 15, scope: !1517, atomGroup: 7, atomRank: 2)
!1519 = !DILocation(line: 541, column: 25, scope: !1517, atomGroup: 7, atomRank: 1)
!1520 = !DILocation(line: 544, column: 5, scope: !1472)
!1521 = !DILocation(line: 545, column: 5, scope: !1472)
!1522 = !DILocation(line: 546, column: 5, scope: !1472)
!1523 = !DILocation(line: 547, column: 5, scope: !1472)
!1524 = !DILocation(line: 548, column: 5, scope: !1472)
!1525 = !DILocation(line: 549, column: 26, scope: !1472, atomGroup: 11, atomRank: 2)
!1526 = !DILocation(line: 549, column: 18, scope: !1472, atomGroup: 11, atomRank: 1)
!1527 = !DILocation(line: 550, column: 26, scope: !1472)
!1528 = !DILocation(line: 550, column: 26, scope: !1472, atomGroup: 12, atomRank: 2)
!1529 = !DILocation(line: 550, column: 5, scope: !1472)
!1530 = !DILocation(line: 550, column: 18, scope: !1472, atomGroup: 12, atomRank: 1)
!1531 = !DILocation(line: 551, column: 26, scope: !1472)
!1532 = !DILocation(line: 551, column: 26, scope: !1472, atomGroup: 13, atomRank: 2)
!1533 = !DILocation(line: 551, column: 5, scope: !1472)
!1534 = !DILocation(line: 551, column: 18, scope: !1472, atomGroup: 13, atomRank: 1)
!1535 = !DILocation(line: 552, column: 23, scope: !1472, atomGroup: 14, atomRank: 2)
!1536 = !DILocation(line: 552, column: 5, scope: !1472)
!1537 = !DILocation(line: 552, column: 18, scope: !1472, atomGroup: 14, atomRank: 1)
!1538 = !DILocation(line: 553, column: 23, scope: !1472)
!1539 = !DILocation(line: 553, column: 23, scope: !1472, atomGroup: 15, atomRank: 2)
!1540 = !DILocation(line: 553, column: 5, scope: !1472)
!1541 = !DILocation(line: 553, column: 18, scope: !1472, atomGroup: 15, atomRank: 1)
!1542 = !DILocation(line: 554, column: 23, scope: !1472)
!1543 = !DILocation(line: 554, column: 23, scope: !1472, atomGroup: 16, atomRank: 2)
!1544 = !DILocation(line: 554, column: 5, scope: !1472)
!1545 = !DILocation(line: 554, column: 18, scope: !1472, atomGroup: 16, atomRank: 1)
!1546 = !DILocation(line: 555, column: 24, scope: !1472, atomGroup: 17, atomRank: 2)
!1547 = !DILocation(line: 555, column: 5, scope: !1472)
!1548 = !DILocation(line: 555, column: 18, scope: !1472, atomGroup: 17, atomRank: 1)
!1549 = !DILocation(line: 556, column: 24, scope: !1472, atomGroup: 18, atomRank: 2)
!1550 = !DILocation(line: 556, column: 5, scope: !1472)
!1551 = !DILocation(line: 556, column: 18, scope: !1472, atomGroup: 18, atomRank: 1)
!1552 = !DILocation(line: 557, column: 24, scope: !1472, atomGroup: 19, atomRank: 2)
!1553 = !DILocation(line: 557, column: 5, scope: !1472)
!1554 = !DILocation(line: 557, column: 18, scope: !1472, atomGroup: 19, atomRank: 1)
!1555 = !DILocation(line: 558, column: 5, scope: !1472, atomGroup: 20, atomRank: 1)
!1556 = !DILocation(line: 559, column: 1, scope: !1472)
!1557 = !DILocation(line: 559, column: 1, scope: !1472, atomGroup: 21, atomRank: 1)
!1558 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 131, type: !1227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1559 = !DISubprogram(name: "Vec3_Cross", scope: !2, file: !2, line: 132, type: !895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1560 = !DISubprogram(name: "Mtx_ScaleDiag", scope: !2, file: !2, line: 138, type: !1561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{null, !1150, !1150, !559}
!1563 = !DISubprogram(name: "Mtx_Mul", scope: !2, file: !2, line: 135, type: !1564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1564 = !DISubroutineType(types: !1565)
!1565 = !{null, !1150, !1150, !1150}
!1566 = !DISubprogram(name: "Mtx_InverseRT", scope: !2, file: !2, line: 136, type: !1567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1567 = !DISubroutineType(types: !1568)
!1568 = !{null, !1150, !1150}
!1569 = distinct !DISubprogram(name: "Port_EftSprAnimTerrainContact", scope: !2, file: !2, line: 585, type: !1570, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1574, keyInstructions: true)
!1570 = !DISubroutineType(types: !1571)
!1571 = !{!35, !142, !35, !35, !1572, !1573}
!1572 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!1573 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!1574 = !{!1575, !1576, !1577, !1578, !1579, !1580, !1582, !1583, !1584, !1585, !1586, !1587, !1588, !1589, !1590, !1604, !1620, !1638, !1639, !1640, !1641, !1642, !1643, !1644, !1647, !1648, !1651, !1652, !1653, !1654, !1659, !1662, !1664, !1665, !1666, !1677, !1680, !1684, !1686, !1687}
!1575 = !DILocalVariable(name: "raw", arg: 1, scope: !1569, file: !2, line: 585, type: !142)
!1576 = !DILocalVariable(name: "owner", arg: 2, scope: !1569, file: !2, line: 585, type: !35)
!1577 = !DILocalVariable(name: "technique", arg: 3, scope: !1569, file: !2, line: 585, type: !35)
!1578 = !DILocalVariable(name: "floorOffset", arg: 4, scope: !1569, file: !2, line: 585, type: !1572)
!1579 = !DILocalVariable(name: "floorAge", arg: 5, scope: !1569, file: !2, line: 585, type: !1573)
!1580 = !DILocalVariable(name: "anim", scope: !1569, file: !2, line: 586, type: !1581)
!1581 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 32)
!1582 = !DILocalVariable(name: "layer", scope: !1569, file: !2, line: 587, type: !594)
!1583 = !DILocalVariable(name: "def", scope: !1569, file: !2, line: 588, type: !269)
!1584 = !DILocalVariable(name: "orientation", scope: !1569, file: !2, line: 589, type: !1043)
!1585 = !DILocalVariable(name: "scaleMatrix", scope: !1569, file: !2, line: 589, type: !1043)
!1586 = !DILocalVariable(name: "scaledOrientation", scope: !1569, file: !2, line: 589, type: !1043)
!1587 = !DILocalVariable(name: "offset", scope: !1569, file: !2, line: 590, type: !46)
!1588 = !DILocalVariable(name: "center", scope: !1569, file: !2, line: 590, type: !46)
!1589 = !DILocalVariable(name: "size", scope: !1569, file: !2, line: 590, type: !46)
!1590 = !DILocalVariable(name: "segment", scope: !1569, file: !2, line: 591, type: !1591)
!1591 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSeg", file: !1592, line: 57, baseType: !1593)
!1592 = !DIFile(filename: "include/battle/eft_det_b.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!1593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSeg", file: !1592, line: 54, size: 256, elements: !1594)
!1594 = !{!1595, !1603}
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1593, file: !1592, line: 55, baseType: !1596, size: 128, align: 128)
!1596 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColVec", file: !1592, line: 37, baseType: !1597)
!1597 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColVec", file: !1592, line: 32, size: 128, align: 128, elements: !1598)
!1598 = !{!1599, !1600, !1601, !1602}
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !1597, file: !1592, line: 33, baseType: !178, size: 32)
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !1597, file: !1592, line: 34, baseType: !178, size: 32, offset: 32)
!1601 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !1597, file: !1592, line: 35, baseType: !178, size: 32, offset: 64)
!1602 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !1597, file: !1592, line: 36, baseType: !178, size: 32, offset: 96)
!1603 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1593, file: !1592, line: 56, baseType: !1596, size: 128, align: 128, offset: 128)
!1604 = !DILocalVariable(name: "hit", scope: !1569, file: !2, line: 592, type: !1605)
!1605 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1606, size: 32)
!1606 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColHit", file: !1592, line: 202, baseType: !1607)
!1607 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColHit", file: !1592, line: 197, size: 640, elements: !1608)
!1608 = !{!1609, !1610, !1611, !1619}
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !1607, file: !1592, line: 198, baseType: !33, size: 32)
!1610 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1607, file: !1592, line: 199, baseType: !1596, size: 128, align: 128, offset: 128)
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "poly", scope: !1607, file: !1592, line: 200, baseType: !1612, size: 256, offset: 256)
!1612 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColPoly", file: !1592, line: 79, baseType: !1613)
!1613 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColPoly", file: !1592, line: 74, size: 256, elements: !1614)
!1614 = !{!1615, !1616, !1617, !1618}
!1615 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1613, file: !1592, line: 75, baseType: !33, size: 32)
!1616 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1613, file: !1592, line: 76, baseType: !33, size: 32, offset: 32)
!1617 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1613, file: !1592, line: 77, baseType: !62, size: 64, offset: 64)
!1618 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !1613, file: !1592, line: 78, baseType: !1596, size: 128, align: 128, offset: 128)
!1619 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !1607, file: !1592, line: 201, baseType: !33, size: 32, offset: 512)
!1620 = !DILocalVariable(name: "event", scope: !1569, file: !2, line: 593, type: !1621)
!1621 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEvent", file: !1622, line: 28, baseType: !1623)
!1622 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!1623 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1622, line: 28, size: 416, elements: !1624)
!1624 = !{!1625, !1626, !1627, !1628, !1629, !1630, !1631, !1632, !1633, !1634, !1635, !1636, !1637}
!1625 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1623, file: !1622, line: 28, baseType: !35, size: 32)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !1623, file: !1622, line: 28, baseType: !35, size: 32, offset: 32)
!1627 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !1623, file: !1622, line: 28, baseType: !35, size: 32, offset: 64)
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1623, file: !1622, line: 28, baseType: !35, size: 32, offset: 96)
!1629 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 128)
!1630 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 160)
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 192)
!1632 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 224)
!1633 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 256)
!1634 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 288)
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 320)
!1636 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 352)
!1637 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !1623, file: !1622, line: 28, baseType: !39, size: 32, offset: 384)
!1638 = !DILocalVariable(name: "t", scope: !1569, file: !2, line: 594, type: !39)
!1639 = !DILocalVariable(name: "radius", scope: !1569, file: !2, line: 594, type: !39)
!1640 = !DILocalVariable(name: "water", scope: !1569, file: !2, line: 594, type: !39)
!1641 = !DILocalVariable(name: "turlesScenery", scope: !1569, file: !2, line: 595, type: !35)
!1642 = !DILocalVariable(name: "mountainRoad", scope: !1569, file: !2, line: 596, type: !35)
!1643 = !DILocalVariable(name: "key", scope: !1569, file: !2, line: 597, type: !35)
!1644 = !DILocalVariable(name: "stage", scope: !1645, file: !2, line: 629, type: !1646)
!1645 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 625, column: 5)
!1646 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !35)
!1647 = !DILocalVariable(name: "local", scope: !1645, file: !2, line: 630, type: !1646)
!1648 = !DILocalVariable(name: "below", scope: !1649, file: !2, line: 635, type: !1591)
!1649 = distinct !DILexicalBlock(scope: !1650, file: !2, line: 634, column: 78)
!1650 = distinct !DILexicalBlock(scope: !1645, file: !2, line: 633, column: 13)
!1651 = !DILocalVariable(name: "desired", scope: !1649, file: !2, line: 636, type: !39)
!1652 = !DILocalVariable(name: "found", scope: !1649, file: !2, line: 637, type: !35)
!1653 = !DILocalVariable(name: "gap", scope: !1649, file: !2, line: 638, type: !39)
!1654 = !DILocalVariable(name: "floor", scope: !1655, file: !2, line: 645, type: !1657)
!1655 = distinct !DILexicalBlock(scope: !1656, file: !2, line: 644, column: 71)
!1656 = distinct !DILexicalBlock(scope: !1649, file: !2, line: 644, column: 17)
!1657 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1658, size: 32)
!1658 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1606)
!1659 = !DILocalVariable(name: "t", scope: !1660, file: !2, line: 656, type: !1661)
!1660 = distinct !DILexicalBlock(scope: !1649, file: !2, line: 654, column: 13)
!1661 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!1662 = !DILocalVariable(name: "__r2l1", scope: !1663, file: !2, line: 656, type: !39)
!1663 = distinct !DILexicalBlock(scope: !1660, file: !2, line: 656, column: 34)
!1664 = !DILocalVariable(name: "__r2l2", scope: !1663, file: !2, line: 656, type: !39)
!1665 = !DILocalVariable(name: "__r2l3", scope: !1663, file: !2, line: 656, type: !39)
!1666 = !DILocalVariable(name: "sphere", scope: !1667, file: !2, line: 670, type: !1669)
!1667 = distinct !DILexicalBlock(scope: !1668, file: !2, line: 668, column: 24)
!1668 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 668, column: 9)
!1669 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgColSphere", file: !1592, line: 51, baseType: !1670)
!1670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgColSphere", file: !1592, line: 46, size: 256, elements: !1671)
!1671 = !{!1672, !1673, !1674, !1675}
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1670, file: !1592, line: 47, baseType: !1596, size: 128, align: 128)
!1673 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !1670, file: !1592, line: 48, baseType: !178, size: 32, offset: 128)
!1674 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !1670, file: !1592, line: 49, baseType: !178, size: 32, offset: 160)
!1675 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1670, file: !1592, line: 50, baseType: !1676, size: 64, offset: 192)
!1676 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 64, elements: !63)
!1677 = !DILocalVariable(name: "upper", scope: !1678, file: !2, line: 674, type: !1591)
!1678 = distinct !DILexicalBlock(scope: !1679, file: !2, line: 673, column: 41)
!1679 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 673, column: 9)
!1680 = !DILocalVariable(name: "sphere", scope: !1681, file: !2, line: 702, type: !1669)
!1681 = distinct !DILexicalBlock(scope: !1682, file: !2, line: 701, column: 31)
!1682 = distinct !DILexicalBlock(scope: !1683, file: !2, line: 701, column: 13)
!1683 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 696, column: 5)
!1684 = !DILocalVariable(name: "touching", scope: !1681, file: !2, line: 703, type: !1685)
!1685 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !80)
!1686 = !DILocalVariable(name: "nearby", scope: !1681, file: !2, line: 706, type: !1685)
!1687 = !DILocalVariable(name: "result", scope: !1683, file: !2, line: 710, type: !35)
!1688 = distinct !DIAssignID()
!1689 = !DILocation(line: 0, scope: !1569)
!1690 = distinct !DIAssignID()
!1691 = distinct !DIAssignID()
!1692 = distinct !DIAssignID()
!1693 = distinct !DIAssignID()
!1694 = distinct !DIAssignID()
!1695 = distinct !DIAssignID()
!1696 = distinct !DIAssignID()
!1697 = distinct !DIAssignID()
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 0, scope: !1649)
!1700 = distinct !DIAssignID()
!1701 = !DILocation(line: 0, scope: !1667)
!1702 = distinct !DIAssignID()
!1703 = !DILocation(line: 0, scope: !1678)
!1704 = distinct !DIAssignID()
!1705 = !DILocation(line: 0, scope: !1681)
!1706 = !DILocation(line: 586, column: 40, scope: !1569, atomGroup: 1, atomRank: 2)
!1707 = !DILocation(line: 589, column: 5, scope: !1569)
!1708 = !DILocation(line: 590, column: 5, scope: !1569)
!1709 = !DILocation(line: 591, column: 5, scope: !1569)
!1710 = !DILocation(line: 593, column: 5, scope: !1569)
!1711 = !DILocation(line: 593, column: 13, scope: !1569, atomGroup: 2, atomRank: 1)
!1712 = distinct !DIAssignID()
!1713 = !DILocation(line: 594, column: 5, scope: !1569)
!1714 = !DILocation(line: 600, column: 10, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 600, column: 9)
!1716 = !DILocation(line: 600, column: 10, scope: !1715, atomGroup: 5, atomRank: 2)
!1717 = !DILocation(line: 600, column: 32, scope: !1715, atomGroup: 5, atomRank: 1)
!1718 = !DILocation(line: 600, column: 42, scope: !1715)
!1719 = !DILocation(line: 600, column: 36, scope: !1715, atomGroup: 6, atomRank: 2)
!1720 = !DILocation(line: 600, column: 32, scope: !1715, atomGroup: 6, atomRank: 1)
!1721 = !DILocation(line: 603, column: 18, scope: !1569)
!1722 = !DILocation(line: 603, column: 18, scope: !1569, atomGroup: 9, atomRank: 2)
!1723 = !DILocation(line: 604, column: 10, scope: !1724, atomGroup: 10, atomRank: 2)
!1724 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 604, column: 9)
!1725 = !DILocation(line: 604, column: 14, scope: !1724, atomGroup: 10, atomRank: 1)
!1726 = !DILocation(line: 604, column: 24, scope: !1724)
!1727 = !DILocation(line: 604, column: 30, scope: !1724, atomGroup: 11, atomRank: 2)
!1728 = !DILocation(line: 604, column: 40, scope: !1724, atomGroup: 11, atomRank: 1)
!1729 = !DILocation(line: 604, column: 51, scope: !1724)
!1730 = !DILocation(line: 604, column: 57, scope: !1724)
!1731 = !DILocation(line: 604, column: 57, scope: !1724, atomGroup: 12, atomRank: 2)
!1732 = !DILocation(line: 604, column: 40, scope: !1724, atomGroup: 12, atomRank: 1)
!1733 = !DILocation(line: 606, column: 30, scope: !1569)
!1734 = !DILocation(line: 606, column: 47, scope: !1569)
!1735 = !DILocation(line: 606, column: 35, scope: !1569)
!1736 = !DILocalVariable(name: "def", arg: 1, scope: !1737, file: !2, line: 1302, type: !528)
!1737 = distinct !DISubprogram(name: "EftSprPack_FindKey", scope: !2, file: !2, line: 1302, type: !1738, scopeLine: 1302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1740, keyInstructions: true)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{!33, !528, !33}
!1740 = !{!1736, !1741, !1742, !1743}
!1741 = !DILocalVariable(name: "frame", arg: 2, scope: !1737, file: !2, line: 1302, type: !33)
!1742 = !DILocalVariable(name: "found", scope: !1737, file: !2, line: 1303, type: !33)
!1743 = !DILocalVariable(name: "i", scope: !1737, file: !2, line: 1304, type: !33)
!1744 = !DILocation(line: 0, scope: !1737, inlinedAt: !1745)
!1745 = distinct !DILocation(line: 606, column: 11, scope: !1569)
!1746 = !DILocation(line: 1306, column: 19, scope: !1747, inlinedAt: !1745, atomGroup: 274, atomRank: 1)
!1747 = distinct !DILexicalBlock(scope: !1737, file: !2, line: 1306, column: 5)
!1748 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !1745, atomGroup: 275, atomRank: 1)
!1749 = !DILocation(line: 1307, column: 22, scope: !1750, inlinedAt: !1745)
!1750 = distinct !DILexicalBlock(scope: !1751, file: !2, line: 1307, column: 13)
!1751 = distinct !DILexicalBlock(scope: !1747, file: !2, line: 1306, column: 45)
!1752 = !DILocation(line: 1307, column: 35, scope: !1750, inlinedAt: !1745)
!1753 = !DILocation(line: 1307, column: 19, scope: !1750, inlinedAt: !1745, atomGroup: 5, atomRank: 2)
!1754 = !DILocation(line: 1307, column: 41, scope: !1750, inlinedAt: !1745, atomGroup: 5, atomRank: 1)
!1755 = !DILocation(line: 1307, column: 70, scope: !1750, inlinedAt: !1745)
!1756 = !DILocation(line: 1307, column: 50, scope: !1750, inlinedAt: !1745, atomGroup: 6, atomRank: 2)
!1757 = !DILocation(line: 1307, column: 41, scope: !1750, inlinedAt: !1745, atomGroup: 6, atomRank: 1)
!1758 = !DILocation(line: 1306, column: 41, scope: !1747, inlinedAt: !1745, atomGroup: 9, atomRank: 2)
!1759 = !DILocation(line: 1306, column: 19, scope: !1747, inlinedAt: !1745, atomGroup: 3, atomRank: 1)
!1760 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !1745, atomGroup: 4, atomRank: 1)
!1761 = distinct !{!1761, !1762, !1763}
!1762 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !1745)
!1763 = !DILocation(line: 1311, column: 5, scope: !1737, inlinedAt: !1745)
!1764 = !DILocalVariable(name: "def", arg: 1, scope: !1765, file: !2, line: 1316, type: !528)
!1765 = distinct !DISubprogram(name: "EftSprPack_GetKeyT", scope: !2, file: !2, line: 1316, type: !1766, scopeLine: 1316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1768, keyInstructions: true)
!1766 = !DISubroutineType(types: !1767)
!1767 = !{!178, !528, !33, !33}
!1768 = !{!1764, !1769, !1770, !1771, !1772, !1773, !1775, !1776}
!1769 = !DILocalVariable(name: "frame", arg: 2, scope: !1765, file: !2, line: 1316, type: !33)
!1770 = !DILocalVariable(name: "key", arg: 3, scope: !1765, file: !2, line: 1316, type: !33)
!1771 = !DILocalVariable(name: "zero", scope: !1765, file: !2, line: 1317, type: !178)
!1772 = !DILocalVariable(name: "t", scope: !1765, file: !2, line: 1318, type: !178)
!1773 = !DILocalVariable(name: "first", scope: !1774, file: !2, line: 1324, type: !33)
!1774 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1323, column: 5)
!1775 = !DILocalVariable(name: "span", scope: !1774, file: !2, line: 1325, type: !178)
!1776 = !DILocalVariable(name: "at", scope: !1774, file: !2, line: 1326, type: !178)
!1777 = !DILocation(line: 0, scope: !1765, inlinedAt: !1778)
!1778 = distinct !DILocation(line: 609, column: 9, scope: !1569)
!1779 = !DILocation(line: 0, scope: !1774, inlinedAt: !1778)
!1780 = !DILocation(line: 1329, column: 18, scope: !1781, inlinedAt: !1778, atomGroup: 8, atomRank: 2)
!1781 = distinct !DILexicalBlock(scope: !1774, file: !2, line: 1329, column: 13)
!1782 = !DILocation(line: 1329, column: 18, scope: !1781, inlinedAt: !1778, atomGroup: 8, atomRank: 1)
!1783 = !DILocation(line: 1325, column: 45, scope: !1774, inlinedAt: !1778, atomGroup: 5, atomRank: 3)
!1784 = !DILocation(line: 1325, column: 20, scope: !1774, inlinedAt: !1778, atomGroup: 5, atomRank: 2)
!1785 = !DILocation(line: 1326, column: 24, scope: !1774, inlinedAt: !1778, atomGroup: 6, atomRank: 3)
!1786 = !DILocation(line: 1326, column: 18, scope: !1774, inlinedAt: !1778, atomGroup: 6, atomRank: 2)
!1787 = !DILocation(line: 1330, column: 20, scope: !1788, inlinedAt: !1778, atomGroup: 9, atomRank: 2)
!1788 = distinct !DILexicalBlock(scope: !1781, file: !2, line: 1329, column: 27)
!1789 = !DILocation(line: 1331, column: 9, scope: !1788, inlinedAt: !1778)
!1790 = !DILocation(line: 610, column: 30, scope: !1569)
!1791 = !DILocation(line: 610, column: 39, scope: !1569)
!1792 = !DILocation(line: 610, column: 25, scope: !1569)
!1793 = !DILocation(line: 610, column: 24, scope: !1569)
!1794 = !DILocation(line: 610, column: 50, scope: !1569)
!1795 = !DILocation(line: 610, column: 49, scope: !1569)
!1796 = !DILocation(line: 610, column: 5, scope: !1569)
!1797 = !DILocation(line: 611, column: 28, scope: !1569)
!1798 = !DILocation(line: 611, column: 23, scope: !1569)
!1799 = !DILocation(line: 611, column: 42, scope: !1569)
!1800 = !DILocation(line: 611, column: 22, scope: !1569)
!1801 = !DILocation(line: 611, column: 50, scope: !1569)
!1802 = !DILocation(line: 611, column: 65, scope: !1569)
!1803 = !DILocation(line: 611, column: 49, scope: !1569)
!1804 = !DILocation(line: 611, column: 5, scope: !1569)
!1805 = !DILocation(line: 612, column: 42, scope: !1569)
!1806 = !DILocation(line: 612, column: 52, scope: !1569)
!1807 = !DILocation(line: 612, column: 58, scope: !1569)
!1808 = !DILocation(line: 612, column: 44, scope: !1569)
!1809 = !DILocation(line: 612, column: 66, scope: !1569)
!1810 = !DILocation(line: 612, column: 82, scope: !1569)
!1811 = !DILocation(line: 612, column: 68, scope: !1569)
!1812 = !DILocalVariable(name: "a", arg: 1, scope: !1813, file: !1622, line: 34, type: !39)
!1813 = distinct !DISubprogram(name: "td_min", scope: !1622, file: !1622, line: 34, type: !1814, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1816, keyInstructions: true)
!1814 = !DISubroutineType(types: !1815)
!1815 = !{!39, !39, !39}
!1816 = !{!1812, !1817}
!1817 = !DILocalVariable(name: "b", arg: 2, scope: !1813, file: !1622, line: 34, type: !39)
!1818 = !DILocation(line: 0, scope: !1813, inlinedAt: !1819)
!1819 = distinct !DILocation(line: 612, column: 30, scope: !1569)
!1820 = !DILocation(line: 34, column: 46, scope: !1813, inlinedAt: !1819, atomGroup: 2, atomRank: 2)
!1821 = !DILocation(line: 34, column: 45, scope: !1813, inlinedAt: !1819, atomGroup: 2, atomRank: 1)
!1822 = !DILocation(line: 612, column: 28, scope: !1569, atomGroup: 18, atomRank: 2)
!1823 = !DILocation(line: 613, column: 201, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 613, column: 9)
!1825 = !DILocation(line: 613, column: 360, scope: !1824)
!1826 = !DILocation(line: 613, column: 370, scope: !1824, atomGroup: 19, atomRank: 2)
!1827 = !DILocation(line: 613, column: 376, scope: !1824, atomGroup: 19, atomRank: 1)
!1828 = !DILocation(line: 615, column: 5, scope: !1569)
!1829 = !DILocation(line: 616, column: 49, scope: !1569)
!1830 = !DILocation(line: 616, column: 42, scope: !1569)
!1831 = !DILocation(line: 616, column: 5, scope: !1569)
!1832 = !DILocation(line: 617, column: 5, scope: !1569)
!1833 = !DILocation(line: 618, column: 47, scope: !1569)
!1834 = !DILocation(line: 618, column: 5, scope: !1569)
!1835 = !DILocation(line: 619, column: 5, scope: !1569)
!1836 = !DILocation(line: 620, column: 5, scope: !1569)
!1837 = !DILocation(line: 621, column: 39, scope: !1569)
!1838 = !DILocation(line: 621, column: 32, scope: !1569)
!1839 = !DILocation(line: 621, column: 5, scope: !1569)
!1840 = !DILocation(line: 622, column: 36, scope: !1569, atomGroup: 22, atomRank: 2)
!1841 = !DILocation(line: 622, column: 46, scope: !1569)
!1842 = !DILocation(line: 622, column: 46, scope: !1569, atomGroup: 22, atomRank: 2)
!1843 = !DILocation(line: 622, column: 56, scope: !1569)
!1844 = !DILocation(line: 622, column: 56, scope: !1569, atomGroup: 22, atomRank: 2)
!1845 = !DILocation(line: 622, column: 17, scope: !1569, atomGroup: 22, atomRank: 1)
!1846 = distinct !DIAssignID()
!1847 = distinct !DIAssignID()
!1848 = distinct !DIAssignID()
!1849 = distinct !DIAssignID()
!1850 = !DILocation(line: 623, column: 13, scope: !1569)
!1851 = !DILocation(line: 623, column: 25, scope: !1569, atomGroup: 23, atomRank: 1)
!1852 = distinct !DIAssignID()
!1853 = !DILocation(line: 624, column: 15, scope: !1569)
!1854 = !DILocation(line: 624, column: 17, scope: !1569)
!1855 = !DILocation(line: 624, column: 17, scope: !1569, atomGroup: 24, atomRank: 2)
!1856 = !DILocation(line: 624, column: 17, scope: !1569, atomGroup: 24, atomRank: 1)
!1857 = distinct !DIAssignID()
!1858 = !DILocation(line: 629, column: 27, scope: !1645, atomGroup: 25, atomRank: 2)
!1859 = !DILocation(line: 0, scope: !1645)
!1860 = !DILocation(line: 630, column: 27, scope: !1645, atomGroup: 26, atomRank: 2)
!1861 = !DILocation(line: 631, column: 13, scope: !1862, atomGroup: 27, atomRank: 2)
!1862 = distinct !DILexicalBlock(scope: !1645, file: !2, line: 631, column: 13)
!1863 = !DILocation(line: 631, column: 19, scope: !1862, atomGroup: 27, atomRank: 1)
!1864 = !DILocation(line: 631, column: 42, scope: !1862)
!1865 = !DILocation(line: 631, column: 52, scope: !1862, atomGroup: 29, atomRank: 2)
!1866 = !DILocation(line: 631, column: 57, scope: !1862, atomGroup: 29, atomRank: 1)
!1867 = !DILocation(line: 631, column: 60, scope: !1862)
!1868 = !DILocation(line: 631, column: 60, scope: !1862, atomGroup: 30, atomRank: 2)
!1869 = !DILocation(line: 631, column: 57, scope: !1862, atomGroup: 30, atomRank: 1)
!1870 = !DILocation(line: 632, column: 23, scope: !1862, atomGroup: 31, atomRank: 1)
!1871 = !DILocation(line: 633, column: 58, scope: !1650, atomGroup: 356, atomRank: 1)
!1872 = !DILocation(line: 633, column: 19, scope: !1650, atomGroup: 32, atomRank: 1)
!1873 = !DILocation(line: 633, column: 33, scope: !1650, atomGroup: 33, atomRank: 2)
!1874 = !DILocation(line: 633, column: 40, scope: !1650, atomGroup: 33, atomRank: 1)
!1875 = !DILocation(line: 633, column: 43, scope: !1650)
!1876 = !DILocation(line: 633, column: 53, scope: !1650, atomGroup: 34, atomRank: 2)
!1877 = !DILocation(line: 633, column: 58, scope: !1650, atomGroup: 34, atomRank: 1)
!1878 = !DILocation(line: 634, column: 25, scope: !1650, atomGroup: 35, atomRank: 1)
!1879 = !DILocation(line: 635, column: 13, scope: !1649)
!1880 = !DILocation(line: 635, column: 31, scope: !1649, atomGroup: 39, atomRank: 1)
!1881 = distinct !DIAssignID()
!1882 = !DILocation(line: 642, column: 34, scope: !1649, atomGroup: 44, atomRank: 3)
!1883 = !DILocation(line: 643, column: 25, scope: !1649, atomGroup: 45, atomRank: 2)
!1884 = !DILocation(line: 643, column: 21, scope: !1649)
!1885 = !DILocation(line: 643, column: 23, scope: !1649, atomGroup: 45, atomRank: 1)
!1886 = distinct !DIAssignID()
!1887 = !DILocation(line: 644, column: 37, scope: !1656)
!1888 = !DILocation(line: 644, column: 27, scope: !1656, atomGroup: 46, atomRank: 2)
!1889 = !DILocation(line: 644, column: 39, scope: !1656, atomGroup: 46, atomRank: 1)
!1890 = !DILocation(line: 644, column: 42, scope: !1656)
!1891 = !DILocation(line: 644, column: 42, scope: !1656, atomGroup: 47, atomRank: 2)
!1892 = !DILocation(line: 644, column: 39, scope: !1656, atomGroup: 47, atomRank: 1)
!1893 = !DILocation(line: 645, column: 58, scope: !1655, atomGroup: 48, atomRank: 3)
!1894 = !DILocation(line: 645, column: 58, scope: !1655, atomGroup: 48, atomRank: 2)
!1895 = !DILocation(line: 0, scope: !1655)
!1896 = !DILocation(line: 646, column: 29, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1655, file: !2, line: 646, column: 21)
!1898 = !DILocation(line: 646, column: 33, scope: !1897, atomGroup: 49, atomRank: 2)
!1899 = !DILocation(line: 646, column: 37, scope: !1897, atomGroup: 49, atomRank: 1)
!1900 = !DILocation(line: 646, column: 77, scope: !1897)
!1901 = !DILocation(line: 646, column: 79, scope: !1897, atomGroup: 51, atomRank: 2)
!1902 = !DILocation(line: 646, column: 98, scope: !1897, atomGroup: 51, atomRank: 1)
!1903 = !DILocation(line: 647, column: 23, scope: !1897)
!1904 = !DILocation(line: 647, column: 23, scope: !1897, atomGroup: 52, atomRank: 2)
!1905 = !DILocation(line: 0, scope: !1897)
!1906 = !DILocation(line: 647, column: 54, scope: !1897, atomGroup: 52, atomRank: 1)
!1907 = !DILocation(line: 649, column: 49, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1897, file: !2, line: 647, column: 81)
!1909 = !DILocation(line: 649, column: 40, scope: !1908)
!1910 = !DILocation(line: 649, column: 51, scope: !1908, atomGroup: 55, atomRank: 2)
!1911 = !DILocation(line: 650, column: 29, scope: !1912, atomGroup: 56, atomRank: 2)
!1912 = distinct !DILexicalBlock(scope: !1908, file: !2, line: 650, column: 25)
!1913 = !DILocation(line: 650, column: 29, scope: !1912, atomGroup: 56, atomRank: 1)
!1914 = !DILocation(line: 651, column: 39, scope: !1912, atomGroup: 57, atomRank: 2)
!1915 = !DILocation(line: 651, column: 25, scope: !1912)
!1916 = !DILocation(line: 661, column: 79, scope: !1649)
!1917 = !DILocation(line: 661, column: 70, scope: !1649)
!1918 = !DILocation(line: 653, column: 13, scope: !1655)
!1919 = !DILocation(line: 638, column: 19, scope: !1649, atomGroup: 42, atomRank: 1)
!1920 = !DILocation(line: 637, column: 17, scope: !1649, atomGroup: 41, atomRank: 1)
!1921 = !DILocation(line: 636, column: 19, scope: !1649, atomGroup: 40, atomRank: 1)
!1922 = !DILocation(line: 0, scope: !1663)
!1923 = !DILocation(line: 656, column: 128, scope: !1663, atomGroup: 62, atomRank: 1)
!1924 = !DILocation(line: 656, column: 154, scope: !1663)
!1925 = !DILocation(line: 656, column: 128, scope: !1663)
!1926 = !DILocation(line: 656, column: 180, scope: !1663)
!1927 = !DILocation(line: 656, column: 180, scope: !1663, atomGroup: 63, atomRank: 2)
!1928 = !DILocation(line: 656, column: 180, scope: !1663, atomGroup: 63, atomRank: 1)
!1929 = !DILocation(line: 656, column: 162, scope: !1663)
!1930 = !DILocalVariable(name: "a", arg: 1, scope: !1931, file: !1622, line: 36, type: !39)
!1931 = distinct !DISubprogram(name: "td_clamp", scope: !1622, file: !1622, line: 36, type: !1932, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !1934, keyInstructions: true)
!1932 = !DISubroutineType(types: !1933)
!1933 = !{!39, !39, !39, !39}
!1934 = !{!1930, !1935, !1936}
!1935 = !DILocalVariable(name: "l", arg: 2, scope: !1931, file: !1622, line: 36, type: !39)
!1936 = !DILocalVariable(name: "h", arg: 3, scope: !1931, file: !1622, line: 36, type: !39)
!1937 = !DILocation(line: 0, scope: !1931, inlinedAt: !1938)
!1938 = distinct !DILocation(line: 656, column: 202, scope: !1663)
!1939 = !DILocation(line: 0, scope: !1660)
!1940 = !DILocation(line: 657, column: 32, scope: !1660, atomGroup: 65, atomRank: 2)
!1941 = !DILocation(line: 657, column: 32, scope: !1660, atomGroup: 65, atomRank: 1)
!1942 = !DILocation(line: 656, column: 184, scope: !1663, atomGroup: 61, atomRank: 2)
!1943 = !DILocation(line: 36, column: 56, scope: !1931, inlinedAt: !1938, atomGroup: 2, atomRank: 2)
!1944 = !DILocation(line: 36, column: 55, scope: !1931, inlinedAt: !1938, atomGroup: 2, atomRank: 1)
!1945 = !DILocation(line: 657, column: 48, scope: !1660)
!1946 = !DILocation(line: 657, column: 52, scope: !1660)
!1947 = !DILocation(line: 657, column: 89, scope: !1660)
!1948 = !DILocation(line: 657, column: 73, scope: !1660)
!1949 = !DILocation(line: 657, column: 56, scope: !1660)
!1950 = !DILocation(line: 657, column: 32, scope: !1660)
!1951 = !DILocation(line: 657, column: 32, scope: !1660, atomGroup: 64, atomRank: 2)
!1952 = !DILocation(line: 657, column: 30, scope: !1660, atomGroup: 64, atomRank: 1)
!1953 = !DILocation(line: 659, column: 62, scope: !1649)
!1954 = !DILocation(line: 660, column: 35, scope: !1649)
!1955 = !DILocation(line: 660, column: 23, scope: !1649)
!1956 = !DILocation(line: 660, column: 54, scope: !1649)
!1957 = !DILocation(line: 660, column: 42, scope: !1649)
!1958 = !DILocation(line: 659, column: 13, scope: !1649)
!1959 = !DILocation(line: 662, column: 29, scope: !1649)
!1960 = !DILocation(line: 662, column: 41, scope: !1649)
!1961 = !DILocation(line: 662, column: 23, scope: !1649)
!1962 = !DILocation(line: 662, column: 71, scope: !1649)
!1963 = !DILocation(line: 662, column: 72, scope: !1649)
!1964 = !DILocation(line: 662, column: 58, scope: !1649)
!1965 = !DILocation(line: 662, column: 101, scope: !1649)
!1966 = !DILocation(line: 662, column: 89, scope: !1649)
!1967 = !DILocation(line: 661, column: 13, scope: !1649)
!1968 = !DILocation(line: 663, column: 28, scope: !1649)
!1969 = !DILocation(line: 663, column: 25, scope: !1649, atomGroup: 66, atomRank: 2)
!1970 = !DILocation(line: 663, column: 25, scope: !1649, atomGroup: 66, atomRank: 1)
!1971 = distinct !DIAssignID()
!1972 = !DILocation(line: 664, column: 25, scope: !1649, atomGroup: 67, atomRank: 2)
!1973 = !DILocation(line: 664, column: 25, scope: !1649, atomGroup: 67, atomRank: 1)
!1974 = distinct !DIAssignID()
!1975 = !DILocation(line: 665, column: 22, scope: !1649)
!1976 = !DILocation(line: 665, column: 22, scope: !1649, atomGroup: 68, atomRank: 2)
!1977 = !DILocation(line: 665, column: 22, scope: !1649, atomGroup: 68, atomRank: 1)
!1978 = distinct !DIAssignID()
!1979 = !DILocation(line: 666, column: 9, scope: !1650)
!1980 = !DILocation(line: 668, column: 9, scope: !1668, atomGroup: 69, atomRank: 1)
!1981 = !DILocation(line: 670, column: 9, scope: !1667)
!1982 = !DILocation(line: 670, column: 40, scope: !1667, atomGroup: 70, atomRank: 1)
!1983 = distinct !DIAssignID()
!1984 = !DILocation(line: 670, column: 31, scope: !1667)
!1985 = !DILocation(line: 670, column: 31, scope: !1667, atomGroup: 70, atomRank: 1)
!1986 = distinct !DIAssignID()
!1987 = !DILocation(line: 670, column: 58, scope: !1667, atomGroup: 70, atomRank: 2)
!1988 = distinct !DIAssignID()
!1989 = !DILocation(line: 670, column: 68, scope: !1667, atomGroup: 70, atomRank: 1)
!1990 = distinct !DIAssignID()
!1991 = !DILocation(line: 670, column: 68, scope: !1667)
!1992 = distinct !DIAssignID()
!1993 = !DILocation(line: 671, column: 9, scope: !1667)
!1994 = !DILocation(line: 672, column: 5, scope: !1668)
!1995 = !DILocation(line: 672, column: 5, scope: !1667)
!1996 = !DILocation(line: 673, column: 10, scope: !1679)
!1997 = !DILocation(line: 673, column: 10, scope: !1679, atomGroup: 71, atomRank: 2)
!1998 = !DILocation(line: 673, column: 9, scope: !1679, atomGroup: 71, atomRank: 1)
!1999 = !DILocation(line: 674, column: 9, scope: !1678)
!2000 = !DILocation(line: 674, column: 27, scope: !1678, atomGroup: 72, atomRank: 1)
!2001 = distinct !DIAssignID()
!2002 = !DILocation(line: 675, column: 13, scope: !2003, atomGroup: 73, atomRank: 1)
!2003 = distinct !DILexicalBlock(scope: !1678, file: !2, line: 675, column: 13)
!2004 = !DILocation(line: 678, column: 17, scope: !1678)
!2005 = !DILocation(line: 678, column: 19, scope: !1678)
!2006 = !DILocation(line: 678, column: 19, scope: !1678, atomGroup: 75, atomRank: 2)
!2007 = !DILocation(line: 678, column: 19, scope: !1678, atomGroup: 75, atomRank: 1)
!2008 = distinct !DIAssignID()
!2009 = !DILocation(line: 679, column: 31, scope: !1678, atomGroup: 76, atomRank: 2)
!2010 = !DILocation(line: 679, column: 17, scope: !1678)
!2011 = !DILocation(line: 679, column: 19, scope: !1678, atomGroup: 76, atomRank: 1)
!2012 = distinct !DIAssignID()
!2013 = !DILocation(line: 680, column: 14, scope: !2014)
!2014 = distinct !DILexicalBlock(scope: !1678, file: !2, line: 680, column: 13)
!2015 = !DILocation(line: 680, column: 14, scope: !2014, atomGroup: 77, atomRank: 2)
!2016 = !DILocation(line: 682, column: 5, scope: !1679)
!2017 = !DILocation(line: 683, column: 11, scope: !1569, atomGroup: 79, atomRank: 3)
!2018 = !DILocation(line: 683, column: 11, scope: !1569, atomGroup: 79, atomRank: 2)
!2019 = !DILocation(line: 684, column: 14, scope: !2020)
!2020 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 684, column: 9)
!2021 = !DILocation(line: 684, column: 18, scope: !2020, atomGroup: 80, atomRank: 2)
!2022 = !DILocation(line: 684, column: 23, scope: !2020, atomGroup: 80, atomRank: 1)
!2023 = !DILocation(line: 684, column: 36, scope: !2020)
!2024 = !DILocation(line: 684, column: 40, scope: !2020)
!2025 = !DILocation(line: 684, column: 42, scope: !2020, atomGroup: 81, atomRank: 2)
!2026 = !DILocation(line: 684, column: 62, scope: !2020, atomGroup: 81, atomRank: 1)
!2027 = !DILocation(line: 685, column: 10, scope: !2020)
!2028 = !DILocation(line: 685, column: 10, scope: !2020, atomGroup: 82, atomRank: 2)
!2029 = !DILocation(line: 685, column: 41, scope: !2020, atomGroup: 82, atomRank: 1)
!2030 = !DILocation(line: 687, column: 11, scope: !1569)
!2031 = !DILocation(line: 687, column: 17, scope: !1569, atomGroup: 85, atomRank: 1)
!2032 = distinct !DIAssignID()
!2033 = !DILocation(line: 688, column: 11, scope: !1569)
!2034 = !DILocation(line: 688, column: 14, scope: !1569, atomGroup: 86, atomRank: 1)
!2035 = distinct !DIAssignID()
!2036 = !DILocation(line: 689, column: 32, scope: !1569)
!2037 = !DILocation(line: 689, column: 36, scope: !1569, atomGroup: 87, atomRank: 2)
!2038 = !DILocation(line: 689, column: 22, scope: !1569)
!2039 = !DILocation(line: 689, column: 25, scope: !1569, atomGroup: 88, atomRank: 1)
!2040 = distinct !DIAssignID()
!2041 = !DILocation(line: 689, column: 11, scope: !1569)
!2042 = !DILocation(line: 689, column: 14, scope: !1569, atomGroup: 87, atomRank: 1)
!2043 = distinct !DIAssignID()
!2044 = !DILocation(line: 690, column: 36, scope: !1569)
!2045 = !DILocation(line: 690, column: 36, scope: !1569, atomGroup: 89, atomRank: 2)
!2046 = !DILocation(line: 690, column: 22, scope: !1569)
!2047 = !DILocation(line: 690, column: 25, scope: !1569, atomGroup: 90, atomRank: 1)
!2048 = distinct !DIAssignID()
!2049 = !DILocation(line: 690, column: 11, scope: !1569)
!2050 = !DILocation(line: 690, column: 14, scope: !1569, atomGroup: 89, atomRank: 1)
!2051 = distinct !DIAssignID()
!2052 = !DILocation(line: 691, column: 11, scope: !1569)
!2053 = !DILocation(line: 691, column: 14, scope: !1569, atomGroup: 91, atomRank: 1)
!2054 = distinct !DIAssignID()
!2055 = !DILocation(line: 692, column: 31, scope: !1569)
!2056 = !DILocation(line: 692, column: 16, scope: !1569)
!2057 = !DILocation(line: 692, column: 49, scope: !1569)
!2058 = !DILocation(line: 692, column: 33, scope: !1569, atomGroup: 92, atomRank: 2)
!2059 = !DILocation(line: 692, column: 11, scope: !1569)
!2060 = !DILocation(line: 692, column: 14, scope: !1569, atomGroup: 92, atomRank: 1)
!2061 = distinct !DIAssignID()
!2062 = !DILocation(line: 693, column: 31, scope: !1569)
!2063 = !DILocation(line: 693, column: 16, scope: !1569)
!2064 = !DILocation(line: 693, column: 33, scope: !1569, atomGroup: 93, atomRank: 2)
!2065 = !DILocation(line: 693, column: 11, scope: !1569)
!2066 = !DILocation(line: 693, column: 14, scope: !1569, atomGroup: 93, atomRank: 1)
!2067 = distinct !DIAssignID()
!2068 = !DILocation(line: 694, column: 31, scope: !1569)
!2069 = !DILocation(line: 0, scope: !1931, inlinedAt: !2070)
!2070 = distinct !DILocation(line: 694, column: 15, scope: !1569)
!2071 = !DILocation(line: 36, column: 56, scope: !1931, inlinedAt: !2070, atomGroup: 2, atomRank: 2)
!2072 = !DILocation(line: 36, column: 55, scope: !1931, inlinedAt: !2070, atomGroup: 2, atomRank: 1)
!2073 = !DILocation(line: 694, column: 11, scope: !1569)
!2074 = !DILocation(line: 694, column: 13, scope: !1569, atomGroup: 94, atomRank: 1)
!2075 = distinct !DIAssignID()
!2076 = !DILocation(line: 695, column: 27, scope: !1569, atomGroup: 95, atomRank: 2)
!2077 = !DILocation(line: 695, column: 11, scope: !1569)
!2078 = !DILocation(line: 695, column: 17, scope: !1569, atomGroup: 95, atomRank: 1)
!2079 = distinct !DIAssignID()
!2080 = !DILocation(line: 701, column: 23, scope: !1682, atomGroup: 96, atomRank: 2)
!2081 = !DILocation(line: 701, column: 23, scope: !1682, atomGroup: 96, atomRank: 1)
!2082 = !DILocation(line: 710, column: 22, scope: !1683, atomGroup: 102, atomRank: 2)
!2083 = !DILocation(line: 0, scope: !1683)
!2084 = !DILocation(line: 711, column: 23, scope: !2085, atomGroup: 103, atomRank: 1)
!2085 = distinct !DILexicalBlock(scope: !1683, file: !2, line: 711, column: 13)
!2086 = !DILocation(line: 702, column: 13, scope: !1681)
!2087 = !DILocation(line: 702, column: 44, scope: !1681, atomGroup: 97, atomRank: 1)
!2088 = distinct !DIAssignID()
!2089 = !DILocation(line: 702, column: 35, scope: !1681)
!2090 = !DILocation(line: 702, column: 35, scope: !1681, atomGroup: 97, atomRank: 1)
!2091 = distinct !DIAssignID()
!2092 = !DILocation(line: 702, column: 62, scope: !1681, atomGroup: 97, atomRank: 2)
!2093 = distinct !DIAssignID()
!2094 = !DILocation(line: 702, column: 72, scope: !1681, atomGroup: 97, atomRank: 1)
!2095 = distinct !DIAssignID()
!2096 = !DILocation(line: 702, column: 72, scope: !1681)
!2097 = distinct !DIAssignID()
!2098 = !DILocation(line: 703, column: 34, scope: !1681, atomGroup: 98, atomRank: 2)
!2099 = !DILocation(line: 704, column: 27, scope: !1681)
!2100 = !DILocation(line: 704, column: 27, scope: !1681, atomGroup: 99, atomRank: 2)
!2101 = !DILocation(line: 704, column: 27, scope: !1681, atomGroup: 99, atomRank: 1)
!2102 = distinct !DIAssignID()
!2103 = !DILocation(line: 705, column: 45, scope: !1681, atomGroup: 100, atomRank: 2)
!2104 = !DILocation(line: 705, column: 29, scope: !1681, atomGroup: 100, atomRank: 1)
!2105 = distinct !DIAssignID()
!2106 = !DILocation(line: 706, column: 32, scope: !1681, atomGroup: 101, atomRank: 2)
!2107 = !DILocation(line: 707, column: 76, scope: !1681)
!2108 = !DILocation(line: 708, column: 38, scope: !1681)
!2109 = !DILocation(line: 708, column: 23, scope: !1681)
!2110 = !DILocation(line: 708, column: 46, scope: !1681)
!2111 = !DILocation(line: 708, column: 72, scope: !1681)
!2112 = !DILocation(line: 708, column: 59, scope: !1681)
!2113 = !DILocation(line: 707, column: 13, scope: !1681)
!2114 = !DILocation(line: 709, column: 9, scope: !1682)
!2115 = !DILocation(line: 710, column: 22, scope: !1683, atomGroup: 355, atomRank: 2)
!2116 = !DILocation(line: 712, column: 42, scope: !2117)
!2117 = distinct !DILexicalBlock(scope: !2085, file: !2, line: 711, column: 31)
!2118 = !DILocation(line: 712, column: 13, scope: !2117)
!2119 = !DILocation(line: 713, column: 9, scope: !2117)
!2120 = !DILocation(line: 714, column: 79, scope: !1683)
!2121 = !DILocation(line: 715, column: 32, scope: !1683)
!2122 = !DILocation(line: 715, column: 34, scope: !1683)
!2123 = !DILocation(line: 715, column: 19, scope: !1683)
!2124 = !DILocation(line: 715, column: 65, scope: !1683)
!2125 = !DILocation(line: 715, column: 52, scope: !1683)
!2126 = !DILocation(line: 714, column: 9, scope: !1683)
!2127 = !DILocation(line: 717, column: 5, scope: !1569, atomGroup: 104, atomRank: 1)
!2128 = !DILocation(line: 718, column: 1, scope: !1569)
!2129 = !DILocation(line: 718, column: 1, scope: !1569, atomGroup: 105, atomRank: 1)
!2130 = !DISubprogram(name: "Port_TerrainEnabled", scope: !2131, file: !2131, line: 8, type: !2132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2131 = !DIFile(filename: "port/include/mod_terrain_bridge.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!2132 = !DISubroutineType(types: !2133)
!2133 = !{!35}
!2134 = !DILocation(line: 0, scope: !1737)
!2135 = !DILocation(line: 1306, column: 19, scope: !1747, atomGroup: 274, atomRank: 1)
!2136 = !DILocation(line: 1306, column: 5, scope: !1737, atomGroup: 275, atomRank: 1)
!2137 = !DILocation(line: 1307, column: 22, scope: !1750)
!2138 = !DILocation(line: 1307, column: 35, scope: !1750)
!2139 = !DILocation(line: 1307, column: 19, scope: !1750, atomGroup: 5, atomRank: 2)
!2140 = !DILocation(line: 1307, column: 41, scope: !1750, atomGroup: 5, atomRank: 1)
!2141 = !DILocation(line: 1307, column: 70, scope: !1750)
!2142 = !DILocation(line: 1307, column: 50, scope: !1750, atomGroup: 6, atomRank: 2)
!2143 = !DILocation(line: 1307, column: 41, scope: !1750, atomGroup: 6, atomRank: 1)
!2144 = !DILocation(line: 1306, column: 41, scope: !1747, atomGroup: 9, atomRank: 2)
!2145 = !DILocation(line: 1306, column: 19, scope: !1747, atomGroup: 3, atomRank: 1)
!2146 = !DILocation(line: 1306, column: 5, scope: !1737, atomGroup: 4, atomRank: 1)
!2147 = distinct !{!2147, !2148, !2149}
!2148 = !DILocation(line: 1306, column: 5, scope: !1737)
!2149 = !DILocation(line: 1311, column: 5, scope: !1737)
!2150 = !DILocation(line: 1312, column: 5, scope: !1737, atomGroup: 12, atomRank: 1)
!2151 = !DILocation(line: 0, scope: !1765)
!2152 = !DILocation(line: 1320, column: 13, scope: !2153, atomGroup: 2, atomRank: 2)
!2153 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1320, column: 9)
!2154 = !DILocation(line: 1320, column: 13, scope: !2153, atomGroup: 2, atomRank: 1)
!2155 = !DILocation(line: 1324, column: 26, scope: !1774)
!2156 = !DILocation(line: 1324, column: 21, scope: !1774)
!2157 = !DILocation(line: 1324, column: 36, scope: !1774)
!2158 = !DILocation(line: 1324, column: 36, scope: !1774, atomGroup: 4, atomRank: 2)
!2159 = !DILocation(line: 0, scope: !1774)
!2160 = !DILocation(line: 1325, column: 39, scope: !1774)
!2161 = !DILocation(line: 1329, column: 18, scope: !1781, atomGroup: 8, atomRank: 2)
!2162 = !DILocation(line: 1329, column: 18, scope: !1781, atomGroup: 8, atomRank: 1)
!2163 = !DILocation(line: 1325, column: 45, scope: !1774, atomGroup: 5, atomRank: 3)
!2164 = !DILocation(line: 1325, column: 20, scope: !1774, atomGroup: 5, atomRank: 2)
!2165 = !DILocation(line: 1326, column: 24, scope: !1774, atomGroup: 6, atomRank: 3)
!2166 = !DILocation(line: 1326, column: 18, scope: !1774, atomGroup: 6, atomRank: 2)
!2167 = !DILocation(line: 1330, column: 20, scope: !1788, atomGroup: 9, atomRank: 2)
!2168 = !DILocation(line: 1331, column: 9, scope: !1788)
!2169 = !DILocation(line: 1334, column: 1, scope: !1765, atomGroup: 11, atomRank: 1)
!2170 = !DISubprogram(name: "Vec3_Lerp", scope: !2, file: !2, line: 145, type: !2171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2171 = !DISubroutineType(types: !2172)
!2172 = !{null, !559, !559, !559, !178}
!2173 = !DISubprogram(name: "__fpclassifyf", scope: !2174, file: !2174, line: 398, type: !2175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2174 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!2175 = !DISubroutineType(types: !2176)
!2176 = !{!35, !39}
!2177 = !DISubprogram(name: "Mtx_MulVec4", scope: !2, file: !2, line: 134, type: !2178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2178 = !DISubroutineType(types: !2179)
!2179 = !{null, !559, !1150, !559}
!2180 = !DISubprogram(name: "Battle_GetStage", scope: !2, file: !2, line: 626, type: !2132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2181 = !DISubprogram(name: "Port_LocalCinematicsEnabled", scope: !2, file: !2, line: 627, type: !2132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2182 = !DISubprogram(name: "EftShot_TestBits", scope: !2, file: !2, line: 626, type: !2183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2183 = !DISubroutineType(types: !2184)
!2184 = !{!35, !35, !66}
!2185 = !DISubprogram(name: "BtlStage_GetBottom", scope: !2, file: !2, line: 628, type: !2186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2186 = !DISubroutineType(types: !2187)
!2187 = !{!39}
!2188 = !DISubprogram(name: "StgCol_TraceSegment", scope: !1592, file: !1592, line: 399, type: !2189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2189 = !DISubroutineType(types: !2190)
!2190 = !{!33, !2191}
!2191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1591, size: 64)
!2192 = !DISubprogram(name: "StgCol_GetHit", scope: !1592, file: !1592, line: 401, type: !2193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2193 = !DISubroutineType(types: !2194)
!2194 = !{!2195}
!2195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1606, size: 64)
!2196 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !2, file: !2, line: 598, type: !2197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2197 = !DISubroutineType(types: !2198)
!2198 = !{!35, !1572}
!2199 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 639, type: !2200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2200 = !DISubroutineType(types: !2201)
!2201 = !{null, !2202, !35, !35, !35, !35}
!2202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2203, size: 64)
!2203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!2204 = !DISubprogram(name: "Port_Case06BreakSphere", scope: !2, file: !2, line: 669, type: !2205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2205 = !DISubroutineType(types: !2206)
!2206 = !{!35, !2207}
!2207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2208, size: 64)
!2208 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1669)
!2209 = !DISubprogram(name: "Port_Case06SphereObjectMask", scope: !2, file: !2, line: 700, type: !2210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2210 = !DISubroutineType(types: !2211)
!2211 = !{!80, !2207}
!2212 = !DISubprogram(name: "Port_TerrainImpact", scope: !2131, file: !2131, line: 12, type: !2213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2213 = !DISubroutineType(types: !2214)
!2214 = !{!35, !142}
!2215 = !DISubprogram(name: "Port_Case06TurlesFloorImpact", scope: !2, file: !2, line: 699, type: !2216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2216 = !DISubroutineType(types: !2217)
!2217 = !{null, !66}
!2218 = distinct !DISubprogram(name: "Port_Case06Support", scope: !2, file: !2, line: 722, type: !2219, scopeLine: 722, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2224, keyInstructions: true)
!2219 = !DISubroutineType(types: !2220)
!2220 = !{!35, !2221, !178, !2223, !1573}
!2221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2222, size: 64)
!2222 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !178)
!2223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 64)
!2224 = !{!2225, !2226, !2227, !2228, !2229, !2230, !2231}
!2225 = !DILocalVariable(name: "pos", arg: 1, scope: !2218, file: !2, line: 722, type: !2221)
!2226 = !DILocalVariable(name: "referenceY", arg: 2, scope: !2218, file: !2, line: 722, type: !178)
!2227 = !DILocalVariable(name: "floorY", arg: 3, scope: !2218, file: !2, line: 722, type: !2223)
!2228 = !DILocalVariable(name: "object", arg: 4, scope: !2218, file: !2, line: 722, type: !1573)
!2229 = !DILocalVariable(name: "ray", scope: !2218, file: !2, line: 724, type: !1591)
!2230 = !DILocalVariable(name: "hit", scope: !2218, file: !2, line: 726, type: !1657)
!2231 = !DILocalVariable(name: "water", scope: !2218, file: !2, line: 727, type: !178)
!2232 = distinct !DIAssignID()
!2233 = !DILocation(line: 0, scope: !2218)
!2234 = distinct !DIAssignID()
!2235 = !DILocation(line: 724, column: 5, scope: !2218)
!2236 = !DILocation(line: 724, column: 23, scope: !2218, atomGroup: 1, atomRank: 2)
!2237 = !DILocation(line: 724, column: 22, scope: !2218, atomGroup: 1, atomRank: 1)
!2238 = distinct !DIAssignID()
!2239 = !DILocation(line: 724, column: 22, scope: !2218)
!2240 = !DILocation(line: 724, column: 42, scope: !2218, atomGroup: 1, atomRank: 2)
!2241 = distinct !DIAssignID()
!2242 = !DILocation(line: 724, column: 59, scope: !2218)
!2243 = !DILocation(line: 724, column: 59, scope: !2218, atomGroup: 1, atomRank: 2)
!2244 = distinct !DIAssignID()
!2245 = distinct !DIAssignID()
!2246 = !DILocation(line: 724, column: 21, scope: !2218)
!2247 = !DILocation(line: 725, column: 22, scope: !2218, atomGroup: 1, atomRank: 1)
!2248 = distinct !DIAssignID()
!2249 = !DILocation(line: 725, column: 22, scope: !2218)
!2250 = !DILocation(line: 725, column: 31, scope: !2218, atomGroup: 1, atomRank: 2)
!2251 = distinct !DIAssignID()
!2252 = !DILocation(line: 725, column: 53, scope: !2218, atomGroup: 1, atomRank: 2)
!2253 = distinct !DIAssignID()
!2254 = distinct !DIAssignID()
!2255 = !DILocation(line: 727, column: 5, scope: !2218)
!2256 = !DILocation(line: 728, column: 17, scope: !2257, atomGroup: 2, atomRank: 2)
!2257 = distinct !DILexicalBlock(scope: !2218, file: !2, line: 728, column: 9)
!2258 = !DILocation(line: 728, column: 28, scope: !2257, atomGroup: 2, atomRank: 1)
!2259 = !DILocation(line: 728, column: 32, scope: !2257)
!2260 = !DILocation(line: 728, column: 32, scope: !2257, atomGroup: 3, atomRank: 2)
!2261 = !DILocation(line: 728, column: 28, scope: !2257, atomGroup: 3, atomRank: 1)
!2262 = !DILocation(line: 730, column: 11, scope: !2218, atomGroup: 5, atomRank: 3)
!2263 = !DILocation(line: 730, column: 11, scope: !2218, atomGroup: 5, atomRank: 2)
!2264 = !DILocation(line: 731, column: 23, scope: !2265)
!2265 = distinct !DILexicalBlock(scope: !2218, file: !2, line: 731, column: 9)
!2266 = !DILocation(line: 731, column: 25, scope: !2265, atomGroup: 6, atomRank: 2)
!2267 = !DILocation(line: 731, column: 45, scope: !2265, atomGroup: 6, atomRank: 1)
!2268 = !DILocation(line: 731, column: 49, scope: !2265)
!2269 = !DILocation(line: 731, column: 49, scope: !2265, atomGroup: 7, atomRank: 2)
!2270 = !DILocation(line: 731, column: 80, scope: !2265, atomGroup: 7, atomRank: 1)
!2271 = !DILocation(line: 733, column: 13, scope: !2218, atomGroup: 10, atomRank: 1)
!2272 = !DILocation(line: 734, column: 9, scope: !2273, atomGroup: 11, atomRank: 2)
!2273 = distinct !DILexicalBlock(scope: !2218, file: !2, line: 734, column: 9)
!2274 = !DILocation(line: 734, column: 9, scope: !2273, atomGroup: 11, atomRank: 1)
!2275 = !DILocation(line: 735, column: 24, scope: !2273)
!2276 = !DILocation(line: 735, column: 24, scope: !2273, atomGroup: 12, atomRank: 2)
!2277 = !DILocation(line: 735, column: 17, scope: !2273, atomGroup: 12, atomRank: 1)
!2278 = !DILocation(line: 735, column: 9, scope: !2273)
!2279 = !DILocation(line: 737, column: 1, scope: !2218)
!2280 = !DILocation(line: 737, column: 1, scope: !2218, atomGroup: 14, atomRank: 1)
!2281 = distinct !DISubprogram(name: "Port_Case06BreakSupport", scope: !2, file: !2, line: 739, type: !2282, scopeLine: 739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2284, keyInstructions: true)
!2282 = !DISubroutineType(types: !2283)
!2283 = !{!35, !2221, !178, !178, !35}
!2284 = !{!2285, !2286, !2287, !2288, !2289, !2290}
!2285 = !DILocalVariable(name: "pos", arg: 1, scope: !2281, file: !2, line: 739, type: !2221)
!2286 = !DILocalVariable(name: "previous", arg: 2, scope: !2281, file: !2, line: 739, type: !178)
!2287 = !DILocalVariable(name: "proposed", arg: 3, scope: !2281, file: !2, line: 739, type: !178)
!2288 = !DILocalVariable(name: "object", arg: 4, scope: !2281, file: !2, line: 739, type: !35)
!2289 = !DILocalVariable(name: "segment", scope: !2281, file: !2, line: 741, type: !1591)
!2290 = !DILocalVariable(name: "hit", scope: !2281, file: !2, line: 743, type: !1606)
!2291 = distinct !DIAssignID()
!2292 = !DILocation(line: 0, scope: !2281)
!2293 = distinct !DIAssignID()
!2294 = !DILocation(line: 741, column: 5, scope: !2281)
!2295 = !DILocation(line: 741, column: 27, scope: !2281, atomGroup: 1, atomRank: 2)
!2296 = !DILocation(line: 741, column: 26, scope: !2281, atomGroup: 1, atomRank: 1)
!2297 = distinct !DIAssignID()
!2298 = !DILocation(line: 741, column: 26, scope: !2281)
!2299 = !DILocation(line: 741, column: 44, scope: !2281, atomGroup: 1, atomRank: 2)
!2300 = distinct !DIAssignID()
!2301 = !DILocation(line: 741, column: 61, scope: !2281)
!2302 = !DILocation(line: 741, column: 61, scope: !2281, atomGroup: 1, atomRank: 2)
!2303 = distinct !DIAssignID()
!2304 = distinct !DIAssignID()
!2305 = !DILocation(line: 741, column: 25, scope: !2281)
!2306 = !DILocation(line: 742, column: 26, scope: !2281, atomGroup: 1, atomRank: 1)
!2307 = distinct !DIAssignID()
!2308 = !DILocation(line: 742, column: 26, scope: !2281)
!2309 = !DILocation(line: 742, column: 44, scope: !2281, atomGroup: 1, atomRank: 2)
!2310 = distinct !DIAssignID()
!2311 = distinct !DIAssignID()
!2312 = distinct !DIAssignID()
!2313 = !DILocation(line: 743, column: 5, scope: !2281)
!2314 = !DILocation(line: 744, column: 16, scope: !2315, atomGroup: 2, atomRank: 2)
!2315 = distinct !DILexicalBlock(scope: !2281, file: !2, line: 744, column: 9)
!2316 = !DILocation(line: 744, column: 20, scope: !2315, atomGroup: 2, atomRank: 1)
!2317 = !DILocation(line: 744, column: 48, scope: !2315)
!2318 = !DILocation(line: 744, column: 48, scope: !2315, atomGroup: 4, atomRank: 2)
!2319 = !DILocation(line: 744, column: 44, scope: !2315, atomGroup: 4, atomRank: 1)
!2320 = !DILocation(line: 746, column: 12, scope: !2281)
!2321 = !DILocation(line: 746, column: 11, scope: !2281, atomGroup: 6, atomRank: 1)
!2322 = distinct !DIAssignID()
!2323 = !DILocation(line: 747, column: 16, scope: !2281)
!2324 = !DILocation(line: 747, column: 20, scope: !2281, atomGroup: 8, atomRank: 2)
!2325 = !DILocation(line: 747, column: 30, scope: !2281, atomGroup: 8, atomRank: 1)
!2326 = !DILocation(line: 747, column: 69, scope: !2281)
!2327 = !DILocation(line: 747, column: 33, scope: !2281)
!2328 = !DILocation(line: 747, column: 30, scope: !2281)
!2329 = !DILocation(line: 747, column: 30, scope: !2281, atomGroup: 7, atomRank: 2)
!2330 = !DILocation(line: 748, column: 1, scope: !2281)
!2331 = !DILocation(line: 748, column: 1, scope: !2281, atomGroup: 9, atomRank: 1)
!2332 = !DISubprogram(name: "Port_Case06BreakObject", scope: !2, file: !2, line: 740, type: !2333, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2333 = !DISubroutineType(types: !2334)
!2334 = !{!35, !35, !2335}
!2335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2336, size: 64)
!2336 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1596)
!2337 = distinct !DISubprogram(name: "EftSprAnim_DrawLayerAt", scope: !2, file: !2, line: 763, type: !2338, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2340, keyInstructions: true)
!2338 = !DISubroutineType(types: !2339)
!2339 = !{null, !1150, !1150, !559, !528, !33, !33, !486, !559, !559, !33, !33, !33}
!2340 = !{!2341, !2342, !2343, !2344, !2345, !2346, !2347, !2348, !2349, !2350, !2351, !2352, !2353, !2354, !2355, !2356, !2357, !2358, !2359, !2361, !2362, !2363, !2364, !2365, !2366, !2374, !2375, !2376, !2377, !2384, !2385, !2386, !2387, !2388, !2389, !2390, !2391, !2394, !2395, !2396, !2397, !2400, !2403}
!2341 = !DILocalVariable(name: "m", arg: 1, scope: !2337, file: !2, line: 763, type: !1150)
!2342 = !DILocalVariable(name: "oriented", arg: 2, scope: !2337, file: !2, line: 763, type: !1150)
!2343 = !DILocalVariable(name: "objPos", arg: 3, scope: !2337, file: !2, line: 763, type: !559)
!2344 = !DILocalVariable(name: "def", arg: 4, scope: !2337, file: !2, line: 763, type: !528)
!2345 = !DILocalVariable(name: "frame", arg: 5, scope: !2337, file: !2, line: 763, type: !33)
!2346 = !DILocalVariable(name: "time", arg: 6, scope: !2337, file: !2, line: 763, type: !33)
!2347 = !DILocalVariable(name: "tex", arg: 7, scope: !2337, file: !2, line: 764, type: !486)
!2348 = !DILocalVariable(name: "spin", arg: 8, scope: !2337, file: !2, line: 764, type: !559)
!2349 = !DILocalVariable(name: "color", arg: 9, scope: !2337, file: !2, line: 764, type: !559)
!2350 = !DILocalVariable(name: "mode", arg: 10, scope: !2337, file: !2, line: 764, type: !33)
!2351 = !DILocalVariable(name: "rand1", arg: 11, scope: !2337, file: !2, line: 764, type: !33)
!2352 = !DILocalVariable(name: "rand2", arg: 12, scope: !2337, file: !2, line: 764, type: !33)
!2353 = !DILocalVariable(name: "pos", scope: !2337, file: !2, line: 765, type: !46)
!2354 = !DILocalVariable(name: "rot", scope: !2337, file: !2, line: 766, type: !46)
!2355 = !DILocalVariable(name: "scale", scope: !2337, file: !2, line: 767, type: !46)
!2356 = !DILocalVariable(name: "col", scope: !2337, file: !2, line: 768, type: !46)
!2357 = !DILocalVariable(name: "ca", scope: !2337, file: !2, line: 769, type: !46)
!2358 = !DILocalVariable(name: "cb", scope: !2337, file: !2, line: 770, type: !46)
!2359 = !DILocalVariable(name: "corner", scope: !2337, file: !2, line: 771, type: !2360)
!2360 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 512, elements: !58)
!2361 = !DILocalVariable(name: "uv", scope: !2337, file: !2, line: 772, type: !2360)
!2362 = !DILocalVariable(name: "colors", scope: !2337, file: !2, line: 773, type: !2360)
!2363 = !DILocalVariable(name: "local", scope: !2337, file: !2, line: 774, type: !1043)
!2364 = !DILocalVariable(name: "world", scope: !2337, file: !2, line: 775, type: !1043)
!2365 = !DILocalVariable(name: "center", scope: !2337, file: !2, line: 776, type: !46)
!2366 = !DILocalVariable(name: "scr", scope: !2337, file: !2, line: 777, type: !2367)
!2367 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeScr", file: !2, line: 39, baseType: !2368)
!2368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeScr", file: !2, line: 37, size: 128, elements: !2369)
!2369 = !{!2370, !2371, !2372, !2373}
!2370 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !2368, file: !2, line: 38, baseType: !33, size: 32)
!2371 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !2368, file: !2, line: 38, baseType: !33, size: 32, offset: 32)
!2372 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !2368, file: !2, line: 38, baseType: !33, size: 32, offset: 64)
!2373 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2368, file: !2, line: 38, baseType: !33, size: 32, offset: 96)
!2374 = !DILocalVariable(name: "k", scope: !2337, file: !2, line: 778, type: !40)
!2375 = !DILocalVariable(name: "kn", scope: !2337, file: !2, line: 779, type: !40)
!2376 = !DILocalVariable(name: "p", scope: !2337, file: !2, line: 780, type: !67)
!2377 = !DILocalVariable(name: "e", scope: !2337, file: !2, line: 781, type: !2378)
!2378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2379, size: 32)
!2379 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !90, line: 30, baseType: !2380)
!2380 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !90, line: 27, size: 64, elements: !2381)
!2381 = !{!2382, !2383}
!2382 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !2380, file: !90, line: 28, baseType: !88, size: 32)
!2383 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !2380, file: !90, line: 29, baseType: !88, size: 32, offset: 32)
!2384 = !DILocalVariable(name: "t", scope: !2337, file: !2, line: 782, type: !178)
!2385 = !DILocalVariable(name: "key", scope: !2337, file: !2, line: 783, type: !33)
!2386 = !DILocalVariable(name: "cell", scope: !2337, file: !2, line: 784, type: !33)
!2387 = !DILocalVariable(name: "z", scope: !2337, file: !2, line: 785, type: !33)
!2388 = !DILocalVariable(name: "otLayer", scope: !2337, file: !2, line: 786, type: !33)
!2389 = !DILocalVariable(name: "lay", scope: !2337, file: !2, line: 787, type: !33)
!2390 = !DILocalVariable(name: "i", scope: !2337, file: !2, line: 788, type: !33)
!2391 = !DILocalVariable(name: "on", scope: !2392, file: !2, line: 844, type: !33)
!2392 = distinct !DILexicalBlock(scope: !2393, file: !2, line: 843, column: 28)
!2393 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 843, column: 9)
!2394 = !DILocalVariable(name: "off", scope: !2392, file: !2, line: 845, type: !33)
!2395 = !DILocalVariable(name: "step", scope: !2392, file: !2, line: 846, type: !33)
!2396 = !DILocalVariable(name: "n", scope: !2392, file: !2, line: 847, type: !33)
!2397 = !DILocalVariable(name: "step", scope: !2398, file: !2, line: 860, type: !33)
!2398 = distinct !DILexicalBlock(scope: !2399, file: !2, line: 859, column: 35)
!2399 = distinct !DILexicalBlock(scope: !2393, file: !2, line: 859, column: 16)
!2400 = !DILocalVariable(name: "on", scope: !2401, file: !2, line: 863, type: !33)
!2401 = distinct !DILexicalBlock(scope: !2402, file: !2, line: 862, column: 23)
!2402 = distinct !DILexicalBlock(scope: !2398, file: !2, line: 862, column: 13)
!2403 = !DILocalVariable(name: "off", scope: !2401, file: !2, line: 864, type: !33)
!2404 = distinct !DIAssignID()
!2405 = distinct !DIAssignID()
!2406 = !DILocation(line: 0, scope: !2337)
!2407 = distinct !DIAssignID()
!2408 = distinct !DIAssignID()
!2409 = distinct !DIAssignID()
!2410 = distinct !DIAssignID()
!2411 = distinct !DIAssignID()
!2412 = distinct !DIAssignID()
!2413 = distinct !DIAssignID()
!2414 = distinct !DIAssignID()
!2415 = distinct !DIAssignID()
!2416 = distinct !DIAssignID()
!2417 = distinct !DIAssignID()
!2418 = distinct !DIAssignID()
!2419 = !DILocation(line: 765, column: 5, scope: !2337)
!2420 = !DILocation(line: 766, column: 5, scope: !2337)
!2421 = !DILocation(line: 767, column: 5, scope: !2337)
!2422 = !DILocation(line: 768, column: 5, scope: !2337)
!2423 = !DILocation(line: 769, column: 5, scope: !2337)
!2424 = !DILocation(line: 770, column: 5, scope: !2337)
!2425 = !DILocation(line: 771, column: 5, scope: !2337)
!2426 = !DILocation(line: 772, column: 5, scope: !2337)
!2427 = !DILocation(line: 773, column: 5, scope: !2337)
!2428 = !DILocation(line: 774, column: 5, scope: !2337)
!2429 = !DILocation(line: 775, column: 5, scope: !2337)
!2430 = !DILocation(line: 776, column: 5, scope: !2337)
!2431 = !DILocation(line: 777, column: 5, scope: !2337)
!2432 = !DILocation(line: 0, scope: !1737, inlinedAt: !2433)
!2433 = distinct !DILocation(line: 790, column: 11, scope: !2337)
!2434 = !DILocation(line: 1306, column: 19, scope: !1747, inlinedAt: !2433, atomGroup: 274, atomRank: 1)
!2435 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !2433, atomGroup: 275, atomRank: 1)
!2436 = !DILocation(line: 1307, column: 22, scope: !1750, inlinedAt: !2433)
!2437 = !DILocation(line: 1307, column: 35, scope: !1750, inlinedAt: !2433)
!2438 = !DILocation(line: 1307, column: 19, scope: !1750, inlinedAt: !2433, atomGroup: 5, atomRank: 2)
!2439 = !DILocation(line: 1307, column: 41, scope: !1750, inlinedAt: !2433, atomGroup: 5, atomRank: 1)
!2440 = !DILocation(line: 1307, column: 70, scope: !1750, inlinedAt: !2433)
!2441 = !DILocation(line: 1307, column: 50, scope: !1750, inlinedAt: !2433, atomGroup: 6, atomRank: 2)
!2442 = !DILocation(line: 1307, column: 41, scope: !1750, inlinedAt: !2433, atomGroup: 6, atomRank: 1)
!2443 = !DILocation(line: 1306, column: 41, scope: !1747, inlinedAt: !2433, atomGroup: 9, atomRank: 2)
!2444 = !DILocation(line: 1306, column: 19, scope: !1747, inlinedAt: !2433, atomGroup: 3, atomRank: 1)
!2445 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !2433, atomGroup: 4, atomRank: 1)
!2446 = distinct !{!2446, !2447, !2448}
!2447 = !DILocation(line: 1306, column: 5, scope: !1737, inlinedAt: !2433)
!2448 = !DILocation(line: 1311, column: 5, scope: !1737, inlinedAt: !2433)
!2449 = !DILocation(line: 0, scope: !1765, inlinedAt: !2450)
!2450 = distinct !DILocation(line: 794, column: 9, scope: !2337)
!2451 = !DILocation(line: 0, scope: !1774, inlinedAt: !2450)
!2452 = !DILocation(line: 1329, column: 18, scope: !1781, inlinedAt: !2450, atomGroup: 8, atomRank: 2)
!2453 = !DILocation(line: 1329, column: 18, scope: !1781, inlinedAt: !2450, atomGroup: 8, atomRank: 1)
!2454 = !DILocation(line: 1325, column: 45, scope: !1774, inlinedAt: !2450, atomGroup: 5, atomRank: 3)
!2455 = !DILocation(line: 1325, column: 20, scope: !1774, inlinedAt: !2450, atomGroup: 5, atomRank: 2)
!2456 = !DILocation(line: 1326, column: 24, scope: !1774, inlinedAt: !2450, atomGroup: 6, atomRank: 3)
!2457 = !DILocation(line: 1326, column: 18, scope: !1774, inlinedAt: !2450, atomGroup: 6, atomRank: 2)
!2458 = !DILocation(line: 1330, column: 20, scope: !1788, inlinedAt: !2450, atomGroup: 9, atomRank: 2)
!2459 = !DILocation(line: 1331, column: 9, scope: !1788, inlinedAt: !2450)
!2460 = !DILocation(line: 795, column: 36, scope: !2337)
!2461 = !DILocation(line: 795, column: 22, scope: !2337)
!2462 = !DILocation(line: 795, column: 21, scope: !2337)
!2463 = !DILocation(line: 795, column: 46, scope: !2337)
!2464 = !DILocation(line: 795, column: 5, scope: !2337)
!2465 = !DILocation(line: 796, column: 27, scope: !2337)
!2466 = !DILocation(line: 796, column: 22, scope: !2337)
!2467 = !DILocation(line: 796, column: 41, scope: !2337)
!2468 = !DILocation(line: 796, column: 21, scope: !2337)
!2469 = !DILocation(line: 796, column: 47, scope: !2337)
!2470 = !DILocation(line: 796, column: 62, scope: !2337)
!2471 = !DILocation(line: 796, column: 46, scope: !2337)
!2472 = !DILocation(line: 796, column: 5, scope: !2337)
!2473 = !DILocation(line: 797, column: 29, scope: !2337)
!2474 = !DILocation(line: 797, column: 24, scope: !2337)
!2475 = !DILocation(line: 797, column: 43, scope: !2337)
!2476 = !DILocation(line: 797, column: 23, scope: !2337)
!2477 = !DILocation(line: 797, column: 51, scope: !2337)
!2478 = !DILocation(line: 797, column: 66, scope: !2337)
!2479 = !DILocation(line: 797, column: 50, scope: !2337)
!2480 = !DILocation(line: 797, column: 5, scope: !2337)
!2481 = !DILocation(line: 798, column: 44, scope: !2337)
!2482 = !DILocation(line: 798, column: 62, scope: !2337)
!2483 = !DILocation(line: 798, column: 52, scope: !2337)
!2484 = !DILocation(line: 798, column: 50, scope: !2337, atomGroup: 5, atomRank: 3)
!2485 = !DILocation(line: 798, column: 9, scope: !2337, atomGroup: 5, atomRank: 2)
!2486 = !DILocation(line: 800, column: 16, scope: !2337)
!2487 = !DILocation(line: 800, column: 12, scope: !2337, atomGroup: 7, atomRank: 3)
!2488 = !DILocation(line: 800, column: 12, scope: !2337, atomGroup: 7, atomRank: 2)
!2489 = !DILocation(line: 800, column: 10, scope: !2337, atomGroup: 7, atomRank: 1)
!2490 = distinct !DIAssignID()
!2491 = !DILocation(line: 801, column: 12, scope: !2337)
!2492 = !DILocation(line: 801, column: 12, scope: !2337, atomGroup: 8, atomRank: 3)
!2493 = !DILocation(line: 801, column: 12, scope: !2337, atomGroup: 8, atomRank: 2)
!2494 = !DILocation(line: 801, column: 8, scope: !2337)
!2495 = !DILocation(line: 801, column: 10, scope: !2337, atomGroup: 8, atomRank: 1)
!2496 = distinct !DIAssignID()
!2497 = !DILocation(line: 802, column: 12, scope: !2337)
!2498 = !DILocation(line: 802, column: 12, scope: !2337, atomGroup: 9, atomRank: 3)
!2499 = !DILocation(line: 802, column: 12, scope: !2337, atomGroup: 9, atomRank: 2)
!2500 = !DILocation(line: 802, column: 8, scope: !2337)
!2501 = !DILocation(line: 802, column: 10, scope: !2337, atomGroup: 9, atomRank: 1)
!2502 = distinct !DIAssignID()
!2503 = !DILocation(line: 803, column: 12, scope: !2337)
!2504 = !DILocation(line: 803, column: 12, scope: !2337, atomGroup: 10, atomRank: 3)
!2505 = !DILocation(line: 803, column: 12, scope: !2337, atomGroup: 10, atomRank: 2)
!2506 = !DILocation(line: 803, column: 8, scope: !2337)
!2507 = !DILocation(line: 803, column: 10, scope: !2337, atomGroup: 10, atomRank: 1)
!2508 = distinct !DIAssignID()
!2509 = !DILocation(line: 804, column: 17, scope: !2337)
!2510 = !DILocation(line: 804, column: 12, scope: !2337, atomGroup: 11, atomRank: 3)
!2511 = !DILocation(line: 804, column: 12, scope: !2337, atomGroup: 11, atomRank: 2)
!2512 = !DILocation(line: 804, column: 10, scope: !2337, atomGroup: 11, atomRank: 1)
!2513 = distinct !DIAssignID()
!2514 = !DILocation(line: 805, column: 12, scope: !2337)
!2515 = !DILocation(line: 805, column: 12, scope: !2337, atomGroup: 12, atomRank: 3)
!2516 = !DILocation(line: 805, column: 12, scope: !2337, atomGroup: 12, atomRank: 2)
!2517 = !DILocation(line: 805, column: 8, scope: !2337)
!2518 = !DILocation(line: 805, column: 10, scope: !2337, atomGroup: 12, atomRank: 1)
!2519 = distinct !DIAssignID()
!2520 = !DILocation(line: 806, column: 12, scope: !2337)
!2521 = !DILocation(line: 806, column: 12, scope: !2337, atomGroup: 13, atomRank: 3)
!2522 = !DILocation(line: 806, column: 12, scope: !2337, atomGroup: 13, atomRank: 2)
!2523 = !DILocation(line: 806, column: 8, scope: !2337)
!2524 = !DILocation(line: 806, column: 10, scope: !2337, atomGroup: 13, atomRank: 1)
!2525 = distinct !DIAssignID()
!2526 = !DILocation(line: 807, column: 12, scope: !2337)
!2527 = !DILocation(line: 807, column: 12, scope: !2337, atomGroup: 14, atomRank: 3)
!2528 = !DILocation(line: 807, column: 12, scope: !2337, atomGroup: 14, atomRank: 2)
!2529 = !DILocation(line: 807, column: 8, scope: !2337)
!2530 = !DILocation(line: 807, column: 10, scope: !2337, atomGroup: 14, atomRank: 1)
!2531 = distinct !DIAssignID()
!2532 = !DILocation(line: 808, column: 5, scope: !2337)
!2533 = !DILocation(line: 809, column: 5, scope: !2337)
!2534 = !DILocation(line: 810, column: 14, scope: !2535)
!2535 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 810, column: 9)
!2536 = !DILocation(line: 810, column: 20, scope: !2535)
!2537 = !DILocation(line: 810, column: 20, scope: !2535, atomGroup: 15, atomRank: 2)
!2538 = !DILocation(line: 810, column: 20, scope: !2535, atomGroup: 15, atomRank: 1)
!2539 = !DILocation(line: 811, column: 9, scope: !2540)
!2540 = distinct !DILexicalBlock(scope: !2535, file: !2, line: 810, column: 47)
!2541 = !DILocation(line: 812, column: 5, scope: !2540)
!2542 = !DILocation(line: 813, column: 20, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 813, column: 9)
!2544 = !DILocation(line: 813, column: 20, scope: !2543, atomGroup: 16, atomRank: 2)
!2545 = !DILocation(line: 813, column: 20, scope: !2543, atomGroup: 16, atomRank: 1)
!2546 = !DILocation(line: 814, column: 15, scope: !2547, atomGroup: 17, atomRank: 1)
!2547 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 813, column: 28)
!2548 = distinct !DIAssignID()
!2549 = !DILocation(line: 815, column: 5, scope: !2547)
!2550 = !DILocation(line: 816, column: 35, scope: !2337)
!2551 = !DILocation(line: 816, column: 37, scope: !2337)
!2552 = !DILocation(line: 816, column: 53, scope: !2337)
!2553 = !DILocation(line: 816, column: 13, scope: !2337, atomGroup: 18, atomRank: 2)
!2554 = !DILocation(line: 816, column: 11, scope: !2337, atomGroup: 18, atomRank: 1)
!2555 = distinct !DIAssignID()
!2556 = !DILocation(line: 817, column: 35, scope: !2337)
!2557 = !DILocation(line: 817, column: 37, scope: !2337)
!2558 = !DILocation(line: 817, column: 53, scope: !2337)
!2559 = !DILocation(line: 817, column: 13, scope: !2337, atomGroup: 19, atomRank: 2)
!2560 = !DILocation(line: 817, column: 11, scope: !2337, atomGroup: 19, atomRank: 1)
!2561 = distinct !DIAssignID()
!2562 = !DILocation(line: 818, column: 35, scope: !2337)
!2563 = !DILocation(line: 818, column: 37, scope: !2337)
!2564 = !DILocation(line: 818, column: 53, scope: !2337)
!2565 = !DILocation(line: 818, column: 13, scope: !2337, atomGroup: 20, atomRank: 2)
!2566 = !DILocation(line: 818, column: 11, scope: !2337, atomGroup: 20, atomRank: 1)
!2567 = distinct !DIAssignID()
!2568 = !DILocation(line: 819, column: 5, scope: !2337)
!2569 = !DILocation(line: 820, column: 5, scope: !2337)
!2570 = !DILocation(line: 821, column: 5, scope: !2337)
!2571 = !DILocation(line: 822, column: 5, scope: !2337)
!2572 = !DILocation(line: 823, column: 5, scope: !2337)
!2573 = !DILocation(line: 824, column: 5, scope: !2337)
!2574 = !DILocation(line: 825, column: 5, scope: !2337)
!2575 = !DILocation(line: 826, column: 15, scope: !2337)
!2576 = !DILocation(line: 826, column: 5, scope: !2337)
!2577 = !DILocation(line: 827, column: 15, scope: !2337)
!2578 = !DILocation(line: 827, column: 5, scope: !2337)
!2579 = !DILocation(line: 828, column: 15, scope: !2337)
!2580 = !DILocation(line: 828, column: 5, scope: !2337)
!2581 = !DILocation(line: 829, column: 5, scope: !2337)
!2582 = !DILocation(line: 830, column: 15, scope: !2337)
!2583 = !DILocation(line: 830, column: 5, scope: !2337)
!2584 = !DILocation(line: 831, column: 15, scope: !2337)
!2585 = !DILocation(line: 831, column: 5, scope: !2337)
!2586 = !DILocation(line: 832, column: 15, scope: !2337)
!2587 = !DILocation(line: 832, column: 5, scope: !2337)
!2588 = !DILocation(line: 833, column: 30, scope: !2337)
!2589 = !DILocation(line: 833, column: 37, scope: !2337)
!2590 = !DILocation(line: 833, column: 44, scope: !2337)
!2591 = !DILocation(line: 833, column: 51, scope: !2337)
!2592 = !DILocation(line: 833, column: 5, scope: !2337)
!2593 = !DILocation(line: 834, column: 15, scope: !2337)
!2594 = !DILocation(line: 834, column: 30, scope: !2337)
!2595 = !DILocation(line: 834, column: 37, scope: !2337)
!2596 = !DILocation(line: 834, column: 44, scope: !2337)
!2597 = !DILocation(line: 834, column: 51, scope: !2337)
!2598 = !DILocation(line: 834, column: 5, scope: !2337)
!2599 = !DILocation(line: 835, column: 15, scope: !2337)
!2600 = !DILocation(line: 835, column: 30, scope: !2337)
!2601 = !DILocation(line: 835, column: 37, scope: !2337)
!2602 = !DILocation(line: 835, column: 44, scope: !2337)
!2603 = !DILocation(line: 835, column: 51, scope: !2337)
!2604 = !DILocation(line: 835, column: 5, scope: !2337)
!2605 = !DILocation(line: 836, column: 15, scope: !2337)
!2606 = !DILocation(line: 836, column: 30, scope: !2337)
!2607 = !DILocation(line: 836, column: 37, scope: !2337)
!2608 = !DILocation(line: 836, column: 44, scope: !2337)
!2609 = !DILocation(line: 836, column: 51, scope: !2337)
!2610 = !DILocation(line: 836, column: 5, scope: !2337)
!2611 = !DILocation(line: 838, column: 9, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 837, column: 29)
!2613 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 837, column: 5)
!2614 = !DILocation(line: 839, column: 9, scope: !2612)
!2615 = !DILocation(line: 840, column: 19, scope: !2612)
!2616 = !DILocation(line: 840, column: 21, scope: !2612, atomGroup: 24, atomRank: 1)
!2617 = !DILocation(line: 840, column: 21, scope: !2612, atomGroup: 335, atomRank: 1)
!2618 = !DILocation(line: 840, column: 21, scope: !2612, atomGroup: 339, atomRank: 1)
!2619 = !DILocation(line: 840, column: 21, scope: !2612, atomGroup: 343, atomRank: 1)
!2620 = !DILocation(line: 843, column: 14, scope: !2393)
!2621 = !DILocation(line: 843, column: 20, scope: !2393)
!2622 = !DILocation(line: 843, column: 20, scope: !2393, atomGroup: 28, atomRank: 2)
!2623 = !DILocation(line: 843, column: 20, scope: !2393, atomGroup: 28, atomRank: 1)
!2624 = !DILocation(line: 844, column: 23, scope: !2392)
!2625 = !DILocation(line: 844, column: 23, scope: !2392, atomGroup: 29, atomRank: 3)
!2626 = !DILocation(line: 844, column: 18, scope: !2392, atomGroup: 29, atomRank: 2)
!2627 = !DILocation(line: 0, scope: !2392)
!2628 = !DILocation(line: 845, column: 24, scope: !2392)
!2629 = !DILocation(line: 845, column: 24, scope: !2392, atomGroup: 30, atomRank: 3)
!2630 = !DILocation(line: 845, column: 19, scope: !2392, atomGroup: 30, atomRank: 2)
!2631 = !DILocation(line: 846, column: 25, scope: !2392)
!2632 = !DILocation(line: 846, column: 25, scope: !2392, atomGroup: 31, atomRank: 3)
!2633 = !DILocation(line: 846, column: 20, scope: !2392, atomGroup: 31, atomRank: 2)
!2634 = !DILocation(line: 849, column: 16, scope: !2635)
!2635 = distinct !DILexicalBlock(scope: !2392, file: !2, line: 849, column: 13)
!2636 = !DILocation(line: 849, column: 22, scope: !2635, atomGroup: 32, atomRank: 2)
!2637 = !DILocation(line: 849, column: 27, scope: !2635, atomGroup: 32, atomRank: 1)
!2638 = !DILocation(line: 849, column: 36, scope: !2635)
!2639 = !DILocation(line: 849, column: 42, scope: !2635)
!2640 = !DILocation(line: 849, column: 55, scope: !2635, atomGroup: 33, atomRank: 2)
!2641 = !DILocation(line: 849, column: 27, scope: !2635, atomGroup: 33, atomRank: 1)
!2642 = !DILocation(line: 852, column: 42, scope: !2392)
!2643 = !DILocalVariable(name: "grid", arg: 1, scope: !2644, file: !2, line: 932, type: !33)
!2644 = distinct !DISubprogram(name: "EftSprAnim_GetGridCells", scope: !2, file: !2, line: 932, type: !2645, scopeLine: 932, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2647, keyInstructions: true)
!2645 = !DISubroutineType(types: !2646)
!2646 = !{!33, !33}
!2647 = !{!2643, !2648}
!2648 = !DILocalVariable(name: "n", scope: !2644, file: !2, line: 933, type: !33)
!2649 = !DILocation(line: 0, scope: !2644, inlinedAt: !2650)
!2650 = distinct !DILocation(line: 852, column: 13, scope: !2392)
!2651 = !DILocation(line: 935, column: 5, scope: !2644, inlinedAt: !2650, atomGroup: 2, atomRank: 1)
!2652 = !DILocation(line: 853, column: 24, scope: !2653)
!2653 = distinct !DILexicalBlock(scope: !2392, file: !2, line: 853, column: 13)
!2654 = !DILocation(line: 853, column: 24, scope: !2653, atomGroup: 36, atomRank: 2)
!2655 = !DILocation(line: 853, column: 24, scope: !2653, atomGroup: 36, atomRank: 1)
!2656 = !DILocation(line: 855, column: 25, scope: !2657, atomGroup: 38, atomRank: 2)
!2657 = distinct !DILexicalBlock(scope: !2653, file: !2, line: 855, column: 20)
!2658 = !DILocation(line: 855, column: 25, scope: !2657, atomGroup: 38, atomRank: 1)
!2659 = !DILocation(line: 856, column: 26, scope: !2660)
!2660 = distinct !DILexicalBlock(scope: !2657, file: !2, line: 855, column: 31)
!2661 = !DILocation(line: 856, column: 32, scope: !2660)
!2662 = !DILocation(line: 857, column: 9, scope: !2660)
!2663 = !DILocation(line: 0, scope: !2653)
!2664 = !DILocation(line: 0, scope: !2665, inlinedAt: !2673)
!2665 = distinct !DILexicalBlock(scope: !2666, file: !2, line: 954, column: 19)
!2666 = distinct !DISubprogram(name: "EftSprAnim_SetGridUv", scope: !2, file: !2, line: 953, type: !2667, scopeLine: 953, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2669, keyInstructions: true)
!2667 = !DISubroutineType(types: !2668)
!2668 = !{null, !559, !33, !33}
!2669 = !{!2670, !2671, !2672}
!2670 = !DILocalVariable(name: "uv", arg: 1, scope: !2666, file: !2, line: 953, type: !559)
!2671 = !DILocalVariable(name: "grid", arg: 2, scope: !2666, file: !2, line: 953, type: !33)
!2672 = !DILocalVariable(name: "cell", arg: 3, scope: !2666, file: !2, line: 953, type: !33)
!2673 = distinct !DILocation(line: 858, column: 9, scope: !2392)
!2674 = !DILocation(line: 954, column: 5, scope: !2666, inlinedAt: !2673, atomGroup: 1, atomRank: 1)
!2675 = !DILocation(line: 0, scope: !2666, inlinedAt: !2673)
!2676 = distinct !DIAssignID()
!2677 = distinct !DIAssignID()
!2678 = distinct !DIAssignID()
!2679 = distinct !DIAssignID()
!2680 = distinct !DIAssignID()
!2681 = distinct !DIAssignID()
!2682 = distinct !DIAssignID()
!2683 = distinct !DIAssignID()
!2684 = !DILocation(line: 996, column: 1, scope: !2666, inlinedAt: !2673, atomGroup: 38, atomRank: 1)
!2685 = !DILocation(line: 859, column: 27, scope: !2399)
!2686 = !DILocation(line: 859, column: 27, scope: !2399, atomGroup: 40, atomRank: 2)
!2687 = !DILocation(line: 859, column: 27, scope: !2399, atomGroup: 40, atomRank: 1)
!2688 = !DILocation(line: 860, column: 25, scope: !2398)
!2689 = !DILocation(line: 860, column: 25, scope: !2398, atomGroup: 41, atomRank: 3)
!2690 = !DILocation(line: 0, scope: !2398)
!2691 = !DILocation(line: 862, column: 18, scope: !2402, atomGroup: 42, atomRank: 2)
!2692 = !DILocation(line: 862, column: 18, scope: !2402, atomGroup: 42, atomRank: 1)
!2693 = !DILocation(line: 860, column: 20, scope: !2398, atomGroup: 41, atomRank: 2)
!2694 = !DILocation(line: 863, column: 27, scope: !2401)
!2695 = !DILocation(line: 863, column: 22, scope: !2401)
!2696 = !DILocation(line: 863, column: 43, scope: !2401)
!2697 = !DILocation(line: 863, column: 35, scope: !2401, atomGroup: 43, atomRank: 2)
!2698 = !DILocation(line: 0, scope: !2401)
!2699 = !DILocation(line: 864, column: 28, scope: !2401)
!2700 = !DILocation(line: 864, column: 23, scope: !2401)
!2701 = !DILocation(line: 864, column: 45, scope: !2401)
!2702 = !DILocation(line: 864, column: 37, scope: !2401, atomGroup: 44, atomRank: 2)
!2703 = !DILocation(line: 866, column: 20, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2401, file: !2, line: 866, column: 17)
!2705 = !DILocation(line: 866, column: 26, scope: !2704, atomGroup: 45, atomRank: 2)
!2706 = !DILocation(line: 866, column: 31, scope: !2704, atomGroup: 45, atomRank: 1)
!2707 = !DILocation(line: 866, column: 41, scope: !2704)
!2708 = !DILocation(line: 866, column: 47, scope: !2704)
!2709 = !DILocation(line: 866, column: 60, scope: !2704, atomGroup: 46, atomRank: 2)
!2710 = !DILocation(line: 866, column: 31, scope: !2704, atomGroup: 46, atomRank: 1)
!2711 = !DILocation(line: 871, column: 5, scope: !2337)
!2712 = !DILocation(line: 872, column: 13, scope: !2337)
!2713 = !DILocation(line: 872, column: 15, scope: !2337, atomGroup: 48, atomRank: 2)
!2714 = !DILocation(line: 873, column: 14, scope: !2715, atomGroup: 49, atomRank: 2)
!2715 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 873, column: 9)
!2716 = !DILocation(line: 873, column: 14, scope: !2715, atomGroup: 49, atomRank: 1)
!2717 = !DILocation(line: 876, column: 20, scope: !2337)
!2718 = !DILocation(line: 876, column: 20, scope: !2337, atomGroup: 51, atomRank: 3)
!2719 = !DILocation(line: 876, column: 15, scope: !2337, atomGroup: 51, atomRank: 2)
!2720 = !DILocation(line: 878, column: 17, scope: !2721, atomGroup: 53, atomRank: 2)
!2721 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 878, column: 9)
!2722 = !DILocation(line: 878, column: 17, scope: !2721, atomGroup: 53, atomRank: 1)
!2723 = !DILocation(line: 881, column: 11, scope: !2724, atomGroup: 55, atomRank: 2)
!2724 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 881, column: 9)
!2725 = !DILocation(line: 881, column: 11, scope: !2724, atomGroup: 55, atomRank: 1)
!2726 = !DILocation(line: 882, column: 14, scope: !2727)
!2727 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 881, column: 16)
!2728 = !DILocation(line: 883, column: 5, scope: !2727)
!2729 = !DILocation(line: 883, column: 18, scope: !2730, atomGroup: 57, atomRank: 2)
!2730 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 883, column: 16)
!2731 = !DILocation(line: 0, scope: !2730)
!2732 = !DILocation(line: 883, column: 18, scope: !2730, atomGroup: 57, atomRank: 1)
!2733 = !DILocation(line: 884, column: 14, scope: !2734)
!2734 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 883, column: 29)
!2735 = !DILocation(line: 885, column: 5, scope: !2734)
!2736 = !DILocation(line: 886, column: 14, scope: !2737)
!2737 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 885, column: 12)
!2738 = !DILocation(line: 0, scope: !2724)
!2739 = !DILocation(line: 888, column: 40, scope: !2337, atomGroup: 60, atomRank: 2)
!2740 = !DILocation(line: 889, column: 40, scope: !2337, atomGroup: 61, atomRank: 2)
!2741 = !DILocation(line: 889, column: 12, scope: !2337, atomGroup: 61, atomRank: 1)
!2742 = !DILocation(line: 890, column: 14, scope: !2337, atomGroup: 62, atomRank: 1)
!2743 = !DILocation(line: 891, column: 10, scope: !2337)
!2744 = !DILocation(line: 891, column: 15, scope: !2337, atomGroup: 63, atomRank: 1)
!2745 = !DILocation(line: 892, column: 10, scope: !2337)
!2746 = !DILocation(line: 892, column: 15, scope: !2337, atomGroup: 64, atomRank: 1)
!2747 = !DILocation(line: 893, column: 10, scope: !2337)
!2748 = !DILocation(line: 893, column: 15, scope: !2337, atomGroup: 65, atomRank: 1)
!2749 = !DILocation(line: 894, column: 10, scope: !2337)
!2750 = !DILocation(line: 894, column: 15, scope: !2337, atomGroup: 66, atomRank: 1)
!2751 = !DILocation(line: 895, column: 8, scope: !2337)
!2752 = !DILocation(line: 895, column: 13, scope: !2337, atomGroup: 67, atomRank: 1)
!2753 = !DILocation(line: 896, column: 8, scope: !2337)
!2754 = !DILocation(line: 896, column: 13, scope: !2337, atomGroup: 68, atomRank: 1)
!2755 = !DILocation(line: 897, column: 10, scope: !2337)
!2756 = !DILocation(line: 897, column: 15, scope: !2337, atomGroup: 69, atomRank: 1)
!2757 = !DILocation(line: 898, column: 8, scope: !2337)
!2758 = !DILocation(line: 898, column: 14, scope: !2337, atomGroup: 70, atomRank: 1)
!2759 = !DILocation(line: 899, column: 8, scope: !2337)
!2760 = !DILocation(line: 899, column: 14, scope: !2337, atomGroup: 71, atomRank: 1)
!2761 = !DILocation(line: 900, column: 8, scope: !2337)
!2762 = !DILocation(line: 900, column: 14, scope: !2337)
!2763 = !DILocation(line: 900, column: 19, scope: !2337, atomGroup: 72, atomRank: 1)
!2764 = !DILocation(line: 901, column: 13, scope: !2337, atomGroup: 73, atomRank: 1)
!2765 = !DILocation(line: 902, column: 14, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2337, file: !2, line: 902, column: 9)
!2767 = !DILocation(line: 902, column: 20, scope: !2766)
!2768 = !DILocation(line: 902, column: 20, scope: !2766, atomGroup: 74, atomRank: 2)
!2769 = !DILocation(line: 0, scope: !2766)
!2770 = !DILocation(line: 902, column: 20, scope: !2766, atomGroup: 74, atomRank: 1)
!2771 = !DILocation(line: 903, column: 9, scope: !2772)
!2772 = distinct !DILexicalBlock(scope: !2766, file: !2, line: 902, column: 27)
!2773 = !DILocation(line: 904, column: 5, scope: !2772)
!2774 = !DILocalVariable(name: "poly", scope: !2775, file: !2, line: 1188, type: !2787)
!2775 = distinct !DISubprogram(name: "EftSprAnim_DrawQuad", scope: !2, file: !2, line: 1187, type: !2776, scopeLine: 1187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2778, keyInstructions: true)
!2776 = !DISubroutineType(types: !2777)
!2777 = !{null, !80, !559, !559, !559, !33, !33, !33}
!2778 = !{!2779, !2780, !2781, !2782, !2783, !2784, !2785, !2774, !2786}
!2779 = !DILocalVariable(name: "tex0", arg: 1, scope: !2775, file: !2, line: 1187, type: !80)
!2780 = !DILocalVariable(name: "corner", arg: 2, scope: !2775, file: !2, line: 1187, type: !559)
!2781 = !DILocalVariable(name: "uv", arg: 3, scope: !2775, file: !2, line: 1187, type: !559)
!2782 = !DILocalVariable(name: "color", arg: 4, scope: !2775, file: !2, line: 1187, type: !559)
!2783 = !DILocalVariable(name: "otLayer", arg: 5, scope: !2775, file: !2, line: 1187, type: !33)
!2784 = !DILocalVariable(name: "z", arg: 6, scope: !2775, file: !2, line: 1187, type: !33)
!2785 = !DILocalVariable(name: "mode", arg: 7, scope: !2775, file: !2, line: 1187, type: !33)
!2786 = !DILocalVariable(name: "j", scope: !2775, file: !2, line: 1189, type: !33)
!2787 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2788, size: 3456, elements: !2794)
!2788 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeClipVtx", file: !2, line: 100, baseType: !2789)
!2789 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeClipVtx", file: !2, line: 96, size: 384, elements: !2790)
!2790 = !{!2791, !2792, !2793}
!2791 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2789, file: !2, line: 97, baseType: !46, size: 128)
!2792 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !2789, file: !2, line: 98, baseType: !46, size: 128, offset: 128)
!2793 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !2789, file: !2, line: 99, baseType: !46, size: 128, offset: 256)
!2794 = !{!2795}
!2795 = !DISubrange(count: 9)
!2796 = !DILocation(line: 0, scope: !2775, inlinedAt: !2797)
!2797 = distinct !DILocation(line: 905, column: 9, scope: !2798)
!2798 = distinct !DILexicalBlock(scope: !2766, file: !2, line: 904, column: 12)
!2799 = !DILocation(line: 1188, column: 5, scope: !2775, inlinedAt: !2797)
!2800 = !DILocation(line: 1191, column: 5, scope: !2775, inlinedAt: !2797)
!2801 = !DILocation(line: 1193, column: 9, scope: !2802, inlinedAt: !2797)
!2802 = distinct !DILexicalBlock(scope: !2803, file: !2, line: 1192, column: 29)
!2803 = distinct !DILexicalBlock(scope: !2775, file: !2, line: 1192, column: 5)
!2804 = !DILocation(line: 1194, column: 9, scope: !2802, inlinedAt: !2797)
!2805 = !DILocation(line: 1196, column: 1, scope: !2775, inlinedAt: !2797)
!2806 = !DILocation(line: 907, column: 1, scope: !2337)
!2807 = !DILocation(line: 907, column: 1, scope: !2337, atomGroup: 75, atomRank: 1)
!2808 = !DISubprogram(name: "Vec4_Lerp", scope: !2, file: !2, line: 144, type: !2171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2809 = !DISubprogram(name: "Vec4_Mul", scope: !2, file: !2, line: 143, type: !895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2810 = distinct !DISubprogram(name: "EftSprAnim_Jitter", scope: !2, file: !2, line: 911, type: !2811, scopeLine: 911, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2813, keyInstructions: true)
!2811 = !DISubroutineType(types: !2812)
!2812 = !{null, !559, !528, !33, !33, !33}
!2813 = !{!2814, !2815, !2816, !2817, !2818, !2819, !2820}
!2814 = !DILocalVariable(name: "scale", arg: 1, scope: !2810, file: !2, line: 911, type: !559)
!2815 = !DILocalVariable(name: "def", arg: 2, scope: !2810, file: !2, line: 911, type: !528)
!2816 = !DILocalVariable(name: "frame", arg: 3, scope: !2810, file: !2, line: 911, type: !33)
!2817 = !DILocalVariable(name: "rand1", arg: 4, scope: !2810, file: !2, line: 911, type: !33)
!2818 = !DILocalVariable(name: "rand2", arg: 5, scope: !2810, file: !2, line: 911, type: !33)
!2819 = !DILocalVariable(name: "on", scope: !2810, file: !2, line: 912, type: !33)
!2820 = !DILocalVariable(name: "d", scope: !2821, file: !2, line: 918, type: !178)
!2821 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 917, column: 57)
!2822 = distinct !DILexicalBlock(scope: !2810, file: !2, line: 917, column: 9)
!2823 = !DILocation(line: 0, scope: !2810)
!2824 = !DILocation(line: 914, column: 14, scope: !2825)
!2825 = distinct !DILexicalBlock(scope: !2810, file: !2, line: 914, column: 9)
!2826 = !DILocation(line: 914, column: 27, scope: !2825, atomGroup: 2, atomRank: 2)
!2827 = !DILocation(line: 914, column: 27, scope: !2825, atomGroup: 2, atomRank: 1)
!2828 = !DILocation(line: 914, column: 9, scope: !2825)
!2829 = !DILocation(line: 915, column: 20, scope: !2830)
!2830 = distinct !DILexicalBlock(scope: !2825, file: !2, line: 914, column: 32)
!2831 = !DILocation(line: 915, column: 40, scope: !2830, atomGroup: 3, atomRank: 3)
!2832 = !DILocation(line: 916, column: 5, scope: !2830)
!2833 = !DILocation(line: 917, column: 15, scope: !2822)
!2834 = !DILocation(line: 917, column: 21, scope: !2822)
!2835 = !DILocation(line: 917, column: 21, scope: !2822, atomGroup: 4, atomRank: 2)
!2836 = !DILocation(line: 917, column: 30, scope: !2822, atomGroup: 4, atomRank: 1)
!2837 = !DILocation(line: 917, column: 38, scope: !2822)
!2838 = !DILocation(line: 917, column: 46, scope: !2822, atomGroup: 5, atomRank: 2)
!2839 = !DILocation(line: 917, column: 50, scope: !2822, atomGroup: 5, atomRank: 1)
!2840 = !DILocation(line: 917, column: 33, scope: !2822)
!2841 = !DILocation(line: 918, column: 24, scope: !2821)
!2842 = !DILocation(line: 918, column: 17, scope: !2821)
!2843 = !DILocation(line: 918, column: 40, scope: !2821, atomGroup: 7, atomRank: 2)
!2844 = !DILocation(line: 0, scope: !2821)
!2845 = !DILocation(line: 920, column: 18, scope: !2821)
!2846 = !DILocation(line: 920, column: 18, scope: !2821, atomGroup: 8, atomRank: 2)
!2847 = !DILocation(line: 920, column: 18, scope: !2821, atomGroup: 8, atomRank: 1)
!2848 = !DILocation(line: 921, column: 16, scope: !2821)
!2849 = !DILocation(line: 921, column: 18, scope: !2821)
!2850 = !DILocation(line: 921, column: 18, scope: !2821, atomGroup: 9, atomRank: 2)
!2851 = !DILocation(line: 921, column: 18, scope: !2821, atomGroup: 9, atomRank: 1)
!2852 = !DILocation(line: 923, column: 15, scope: !2853)
!2853 = distinct !DILexicalBlock(scope: !2810, file: !2, line: 923, column: 9)
!2854 = !DILocation(line: 922, column: 5, scope: !2821)
!2855 = !DILocation(line: 923, column: 21, scope: !2853)
!2856 = !DILocation(line: 923, column: 21, scope: !2853, atomGroup: 10, atomRank: 2)
!2857 = !DILocation(line: 923, column: 30, scope: !2853, atomGroup: 10, atomRank: 1)
!2858 = !DILocation(line: 923, column: 38, scope: !2853)
!2859 = !DILocation(line: 923, column: 46, scope: !2853, atomGroup: 11, atomRank: 2)
!2860 = !DILocation(line: 923, column: 50, scope: !2853, atomGroup: 11, atomRank: 1)
!2861 = !DILocation(line: 923, column: 33, scope: !2853)
!2862 = !DILocation(line: 924, column: 28, scope: !2863)
!2863 = distinct !DILexicalBlock(scope: !2853, file: !2, line: 923, column: 57)
!2864 = !DILocation(line: 924, column: 21, scope: !2863)
!2865 = !DILocation(line: 924, column: 44, scope: !2863)
!2866 = !DILocation(line: 924, column: 18, scope: !2863)
!2867 = !DILocation(line: 924, column: 18, scope: !2863, atomGroup: 13, atomRank: 2)
!2868 = !DILocation(line: 924, column: 18, scope: !2863, atomGroup: 13, atomRank: 1)
!2869 = !DILocation(line: 926, column: 15, scope: !2870)
!2870 = distinct !DILexicalBlock(scope: !2810, file: !2, line: 926, column: 9)
!2871 = !DILocation(line: 925, column: 5, scope: !2863)
!2872 = !DILocation(line: 926, column: 21, scope: !2870)
!2873 = !DILocation(line: 926, column: 21, scope: !2870, atomGroup: 14, atomRank: 2)
!2874 = !DILocation(line: 926, column: 30, scope: !2870, atomGroup: 14, atomRank: 1)
!2875 = !DILocation(line: 926, column: 38, scope: !2870)
!2876 = !DILocation(line: 926, column: 46, scope: !2870, atomGroup: 15, atomRank: 2)
!2877 = !DILocation(line: 926, column: 50, scope: !2870, atomGroup: 15, atomRank: 1)
!2878 = !DILocation(line: 926, column: 33, scope: !2870)
!2879 = !DILocation(line: 927, column: 28, scope: !2880)
!2880 = distinct !DILexicalBlock(scope: !2870, file: !2, line: 926, column: 57)
!2881 = !DILocation(line: 927, column: 21, scope: !2880)
!2882 = !DILocation(line: 927, column: 44, scope: !2880)
!2883 = !DILocation(line: 927, column: 16, scope: !2880)
!2884 = !DILocation(line: 927, column: 18, scope: !2880)
!2885 = !DILocation(line: 927, column: 18, scope: !2880, atomGroup: 17, atomRank: 2)
!2886 = !DILocation(line: 927, column: 18, scope: !2880, atomGroup: 17, atomRank: 1)
!2887 = !DILocation(line: 928, column: 5, scope: !2880)
!2888 = !DILocation(line: 929, column: 1, scope: !2810, atomGroup: 18, atomRank: 1)
!2889 = !DISubprogram(name: "EftMath_WrapAngle", scope: !2, file: !2, line: 146, type: !2890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2890 = !DISubroutineType(types: !2891)
!2891 = !{!178, !178}
!2892 = !DISubprogram(name: "Mtx_RotateXYZ", scope: !2, file: !2, line: 137, type: !1561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2893 = !DILocation(line: 0, scope: !2644)
!2894 = !DILocation(line: 935, column: 5, scope: !2644, atomGroup: 2, atomRank: 1)
!2895 = !DILocation(line: 949, column: 5, scope: !2644, atomGroup: 12, atomRank: 1)
!2896 = !DILocation(line: 0, scope: !2666)
!2897 = !DILocation(line: 954, column: 5, scope: !2666, atomGroup: 1, atomRank: 1)
!2898 = !DILocation(line: 0, scope: !2665)
!2899 = !DILocation(line: 996, column: 1, scope: !2666, atomGroup: 38, atomRank: 1)
!2900 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !2, file: !2, line: 142, type: !2901, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2901 = !DISubroutineType(types: !2902)
!2902 = !{!33, !2903, !559}
!2903 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2367, size: 64)
!2904 = distinct !DISubprogram(name: "EftSprAnim_DrawQuadSubdiv", scope: !2, file: !2, line: 1198, type: !2776, scopeLine: 1198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !2905, keyInstructions: true)
!2905 = !{!2906, !2907, !2908, !2909, !2910, !2911, !2912, !2913, !2914, !2915, !2916, !2917, !2921, !2922, !2923}
!2906 = !DILocalVariable(name: "tex0", arg: 1, scope: !2904, file: !2, line: 1198, type: !80)
!2907 = !DILocalVariable(name: "corner", arg: 2, scope: !2904, file: !2, line: 1198, type: !559)
!2908 = !DILocalVariable(name: "uv", arg: 3, scope: !2904, file: !2, line: 1198, type: !559)
!2909 = !DILocalVariable(name: "color", arg: 4, scope: !2904, file: !2, line: 1198, type: !559)
!2910 = !DILocalVariable(name: "otLayer", arg: 5, scope: !2904, file: !2, line: 1198, type: !33)
!2911 = !DILocalVariable(name: "z", arg: 6, scope: !2904, file: !2, line: 1198, type: !33)
!2912 = !DILocalVariable(name: "mode", arg: 7, scope: !2904, file: !2, line: 1198, type: !33)
!2913 = !DILocalVariable(name: "quarter", scope: !2904, file: !2, line: 1199, type: !2360)
!2914 = !DILocalVariable(name: "sub", scope: !2904, file: !2, line: 1200, type: !2360)
!2915 = !DILocalVariable(name: "subUv", scope: !2904, file: !2, line: 1201, type: !2360)
!2916 = !DILocalVariable(name: "off", scope: !2904, file: !2, line: 1202, type: !2360)
!2917 = !DILocalVariable(name: "poly", scope: !2904, file: !2, line: 1203, type: !2918)
!2918 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2788, size: 5760, elements: !2919)
!2919 = !{!2920}
!2920 = !DISubrange(count: 15)
!2921 = !DILocalVariable(name: "q", scope: !2904, file: !2, line: 1204, type: !33)
!2922 = !DILocalVariable(name: "k", scope: !2904, file: !2, line: 1205, type: !33)
!2923 = !DILocalVariable(name: "j", scope: !2904, file: !2, line: 1206, type: !33)
!2924 = distinct !DIAssignID()
!2925 = !DILocation(line: 0, scope: !2904)
!2926 = distinct !DIAssignID()
!2927 = distinct !DIAssignID()
!2928 = distinct !DIAssignID()
!2929 = distinct !DIAssignID()
!2930 = !DILocation(line: 1199, column: 5, scope: !2904)
!2931 = !DILocation(line: 1200, column: 5, scope: !2904)
!2932 = !DILocation(line: 1201, column: 5, scope: !2904)
!2933 = !DILocation(line: 1202, column: 5, scope: !2904)
!2934 = !DILocation(line: 1203, column: 5, scope: !2904)
!2935 = !DILocation(line: 1208, column: 30, scope: !2904, atomGroup: 1, atomRank: 2)
!2936 = !DILocation(line: 1208, column: 18, scope: !2904, atomGroup: 1, atomRank: 1)
!2937 = distinct !DIAssignID()
!2938 = !DILocation(line: 1209, column: 30, scope: !2904)
!2939 = !DILocation(line: 1209, column: 30, scope: !2904, atomGroup: 2, atomRank: 2)
!2940 = !DILocation(line: 1209, column: 16, scope: !2904)
!2941 = !DILocation(line: 1209, column: 18, scope: !2904, atomGroup: 2, atomRank: 1)
!2942 = distinct !DIAssignID()
!2943 = !DILocation(line: 1210, column: 30, scope: !2904)
!2944 = !DILocation(line: 1210, column: 30, scope: !2904, atomGroup: 3, atomRank: 2)
!2945 = !DILocation(line: 1210, column: 16, scope: !2904)
!2946 = !DILocation(line: 1210, column: 18, scope: !2904, atomGroup: 3, atomRank: 1)
!2947 = distinct !DIAssignID()
!2948 = !DILocation(line: 1211, column: 16, scope: !2904)
!2949 = !DILocation(line: 1211, column: 18, scope: !2904, atomGroup: 4, atomRank: 1)
!2950 = distinct !DIAssignID()
!2951 = !DILocation(line: 1212, column: 35, scope: !2904)
!2952 = !DILocation(line: 1212, column: 45, scope: !2904)
!2953 = !DILocation(line: 1212, column: 33, scope: !2904)
!2954 = !DILocation(line: 1212, column: 48, scope: !2904, atomGroup: 5, atomRank: 2)
!2955 = !DILocation(line: 1212, column: 5, scope: !2904)
!2956 = !DILocation(line: 1212, column: 18, scope: !2904, atomGroup: 5, atomRank: 1)
!2957 = distinct !DIAssignID()
!2958 = !DILocation(line: 1213, column: 45, scope: !2904)
!2959 = !DILocation(line: 1213, column: 33, scope: !2904)
!2960 = !DILocation(line: 1213, column: 48, scope: !2904, atomGroup: 6, atomRank: 2)
!2961 = !DILocation(line: 1213, column: 16, scope: !2904)
!2962 = !DILocation(line: 1213, column: 18, scope: !2904, atomGroup: 6, atomRank: 1)
!2963 = distinct !DIAssignID()
!2964 = !DILocation(line: 1214, column: 45, scope: !2904)
!2965 = !DILocation(line: 1214, column: 33, scope: !2904)
!2966 = !DILocation(line: 1214, column: 48, scope: !2904, atomGroup: 7, atomRank: 2)
!2967 = !DILocation(line: 1214, column: 16, scope: !2904)
!2968 = !DILocation(line: 1214, column: 18, scope: !2904, atomGroup: 7, atomRank: 1)
!2969 = distinct !DIAssignID()
!2970 = !DILocation(line: 1215, column: 16, scope: !2904)
!2971 = !DILocation(line: 1215, column: 18, scope: !2904, atomGroup: 8, atomRank: 1)
!2972 = distinct !DIAssignID()
!2973 = !DILocation(line: 1216, column: 35, scope: !2904)
!2974 = !DILocation(line: 1216, column: 45, scope: !2904)
!2975 = !DILocation(line: 1216, column: 33, scope: !2904)
!2976 = !DILocation(line: 1216, column: 48, scope: !2904, atomGroup: 9, atomRank: 2)
!2977 = !DILocation(line: 1216, column: 5, scope: !2904)
!2978 = !DILocation(line: 1216, column: 18, scope: !2904, atomGroup: 9, atomRank: 1)
!2979 = distinct !DIAssignID()
!2980 = !DILocation(line: 1217, column: 45, scope: !2904)
!2981 = !DILocation(line: 1217, column: 33, scope: !2904)
!2982 = !DILocation(line: 1217, column: 48, scope: !2904, atomGroup: 10, atomRank: 2)
!2983 = !DILocation(line: 1217, column: 16, scope: !2904)
!2984 = !DILocation(line: 1217, column: 18, scope: !2904, atomGroup: 10, atomRank: 1)
!2985 = distinct !DIAssignID()
!2986 = !DILocation(line: 1218, column: 45, scope: !2904)
!2987 = !DILocation(line: 1218, column: 33, scope: !2904)
!2988 = !DILocation(line: 1218, column: 48, scope: !2904, atomGroup: 11, atomRank: 2)
!2989 = !DILocation(line: 1218, column: 16, scope: !2904)
!2990 = !DILocation(line: 1218, column: 18, scope: !2904, atomGroup: 11, atomRank: 1)
!2991 = distinct !DIAssignID()
!2992 = !DILocation(line: 1219, column: 16, scope: !2904)
!2993 = !DILocation(line: 1219, column: 18, scope: !2904, atomGroup: 12, atomRank: 1)
!2994 = distinct !DIAssignID()
!2995 = !DILocation(line: 1220, column: 35, scope: !2904)
!2996 = !DILocation(line: 1220, column: 45, scope: !2904)
!2997 = !DILocation(line: 1220, column: 33, scope: !2904)
!2998 = !DILocation(line: 1220, column: 48, scope: !2904, atomGroup: 13, atomRank: 2)
!2999 = !DILocation(line: 1220, column: 5, scope: !2904)
!3000 = !DILocation(line: 1220, column: 18, scope: !2904, atomGroup: 13, atomRank: 1)
!3001 = distinct !DIAssignID()
!3002 = !DILocation(line: 1221, column: 45, scope: !2904)
!3003 = !DILocation(line: 1221, column: 33, scope: !2904)
!3004 = !DILocation(line: 1221, column: 48, scope: !2904, atomGroup: 14, atomRank: 2)
!3005 = !DILocation(line: 1221, column: 16, scope: !2904)
!3006 = !DILocation(line: 1221, column: 18, scope: !2904, atomGroup: 14, atomRank: 1)
!3007 = distinct !DIAssignID()
!3008 = !DILocation(line: 1222, column: 45, scope: !2904)
!3009 = !DILocation(line: 1222, column: 33, scope: !2904)
!3010 = !DILocation(line: 1222, column: 48, scope: !2904, atomGroup: 15, atomRank: 2)
!3011 = !DILocation(line: 1222, column: 16, scope: !2904)
!3012 = !DILocation(line: 1222, column: 18, scope: !2904, atomGroup: 15, atomRank: 1)
!3013 = distinct !DIAssignID()
!3014 = !DILocation(line: 1223, column: 16, scope: !2904)
!3015 = !DILocation(line: 1223, column: 18, scope: !2904, atomGroup: 16, atomRank: 1)
!3016 = distinct !DIAssignID()
!3017 = !DILocation(line: 1224, column: 14, scope: !2904, atomGroup: 17, atomRank: 1)
!3018 = distinct !DIAssignID()
!3019 = !DILocation(line: 1225, column: 12, scope: !2904)
!3020 = !DILocation(line: 1225, column: 14, scope: !2904, atomGroup: 18, atomRank: 1)
!3021 = distinct !DIAssignID()
!3022 = !DILocation(line: 1226, column: 12, scope: !2904)
!3023 = !DILocation(line: 1226, column: 14, scope: !2904, atomGroup: 19, atomRank: 1)
!3024 = distinct !DIAssignID()
!3025 = !DILocation(line: 1227, column: 29, scope: !2904, atomGroup: 20, atomRank: 2)
!3026 = !DILocation(line: 1227, column: 5, scope: !2904)
!3027 = !DILocation(line: 1227, column: 14, scope: !2904, atomGroup: 20, atomRank: 1)
!3028 = distinct !DIAssignID()
!3029 = !DILocation(line: 1228, column: 29, scope: !2904, atomGroup: 21, atomRank: 2)
!3030 = !DILocation(line: 1228, column: 12, scope: !2904)
!3031 = !DILocation(line: 1228, column: 14, scope: !2904, atomGroup: 21, atomRank: 1)
!3032 = distinct !DIAssignID()
!3033 = !DILocation(line: 1229, column: 29, scope: !2904, atomGroup: 22, atomRank: 2)
!3034 = !DILocation(line: 1229, column: 12, scope: !2904)
!3035 = !DILocation(line: 1229, column: 14, scope: !2904, atomGroup: 22, atomRank: 1)
!3036 = distinct !DIAssignID()
!3037 = !DILocation(line: 1230, column: 29, scope: !2904, atomGroup: 23, atomRank: 2)
!3038 = !DILocation(line: 1230, column: 5, scope: !2904)
!3039 = !DILocation(line: 1230, column: 14, scope: !2904, atomGroup: 23, atomRank: 1)
!3040 = distinct !DIAssignID()
!3041 = !DILocation(line: 1231, column: 29, scope: !2904, atomGroup: 24, atomRank: 2)
!3042 = !DILocation(line: 1231, column: 12, scope: !2904)
!3043 = !DILocation(line: 1231, column: 14, scope: !2904, atomGroup: 24, atomRank: 1)
!3044 = distinct !DIAssignID()
!3045 = !DILocation(line: 1232, column: 29, scope: !2904, atomGroup: 25, atomRank: 2)
!3046 = !DILocation(line: 1232, column: 12, scope: !2904)
!3047 = !DILocation(line: 1232, column: 14, scope: !2904, atomGroup: 25, atomRank: 1)
!3048 = distinct !DIAssignID()
!3049 = !DILocation(line: 1233, column: 29, scope: !2904, atomGroup: 26, atomRank: 2)
!3050 = !DILocation(line: 1233, column: 5, scope: !2904)
!3051 = !DILocation(line: 1233, column: 14, scope: !2904, atomGroup: 26, atomRank: 1)
!3052 = distinct !DIAssignID()
!3053 = !DILocation(line: 1234, column: 29, scope: !2904, atomGroup: 27, atomRank: 2)
!3054 = !DILocation(line: 1234, column: 12, scope: !2904)
!3055 = !DILocation(line: 1234, column: 14, scope: !2904, atomGroup: 27, atomRank: 1)
!3056 = distinct !DIAssignID()
!3057 = !DILocation(line: 1235, column: 29, scope: !2904, atomGroup: 28, atomRank: 2)
!3058 = !DILocation(line: 1235, column: 12, scope: !2904)
!3059 = !DILocation(line: 1235, column: 14, scope: !2904, atomGroup: 28, atomRank: 1)
!3060 = distinct !DIAssignID()
!3061 = !DILocation(line: 1236, column: 5, scope: !2904, atomGroup: 305, atomRank: 1)
!3062 = !DILocation(line: 1238, column: 13, scope: !3063)
!3063 = distinct !DILexicalBlock(scope: !3064, file: !2, line: 1237, column: 33)
!3064 = distinct !DILexicalBlock(scope: !3065, file: !2, line: 1237, column: 9)
!3065 = distinct !DILexicalBlock(scope: !3066, file: !2, line: 1236, column: 29)
!3066 = distinct !DILexicalBlock(scope: !2904, file: !2, line: 1236, column: 5)
!3067 = !DILocation(line: 1239, column: 38, scope: !3063)
!3068 = !DILocation(line: 1239, column: 35, scope: !3063)
!3069 = !DILocation(line: 1239, column: 13, scope: !3063)
!3070 = !DILocation(line: 1240, column: 22, scope: !3063, atomGroup: 35, atomRank: 1)
!3071 = !DILocation(line: 1241, column: 24, scope: !3063, atomGroup: 36, atomRank: 1)
!3072 = !DILocation(line: 1242, column: 24, scope: !3063, atomGroup: 37, atomRank: 1)
!3073 = !DILocation(line: 1240, column: 22, scope: !3063, atomGroup: 306, atomRank: 1)
!3074 = !DILocation(line: 1241, column: 24, scope: !3063, atomGroup: 307, atomRank: 1)
!3075 = !DILocation(line: 1242, column: 24, scope: !3063, atomGroup: 308, atomRank: 1)
!3076 = !DILocation(line: 1240, column: 22, scope: !3063, atomGroup: 312, atomRank: 1)
!3077 = !DILocation(line: 1241, column: 24, scope: !3063, atomGroup: 313, atomRank: 1)
!3078 = !DILocation(line: 1242, column: 24, scope: !3063, atomGroup: 314, atomRank: 1)
!3079 = !DILocation(line: 1240, column: 22, scope: !3063, atomGroup: 318, atomRank: 1)
!3080 = !DILocation(line: 1241, column: 24, scope: !3063, atomGroup: 319, atomRank: 1)
!3081 = !DILocation(line: 1242, column: 24, scope: !3063, atomGroup: 320, atomRank: 1)
!3082 = !DILocation(line: 1245, column: 13, scope: !3083)
!3083 = distinct !DILexicalBlock(scope: !3084, file: !2, line: 1244, column: 33)
!3084 = distinct !DILexicalBlock(scope: !3065, file: !2, line: 1244, column: 9)
!3085 = !DILocation(line: 1246, column: 13, scope: !3083)
!3086 = !DILocation(line: 1236, column: 25, scope: !3066, atomGroup: 45, atomRank: 2)
!3087 = !DILocation(line: 1236, column: 19, scope: !3066, atomGroup: 30, atomRank: 1)
!3088 = !DILocation(line: 1236, column: 5, scope: !2904, atomGroup: 31, atomRank: 1)
!3089 = distinct !{!3089, !3090, !3091}
!3090 = !DILocation(line: 1236, column: 5, scope: !2904)
!3091 = !DILocation(line: 1248, column: 5, scope: !2904)
!3092 = !DILocation(line: 1249, column: 1, scope: !2904)
!3093 = !DILocation(line: 1249, column: 1, scope: !2904, atomGroup: 47, atomRank: 1)
!3094 = distinct !DIAssignID()
!3095 = !DILocation(line: 0, scope: !2775)
!3096 = !DILocation(line: 1188, column: 5, scope: !2775)
!3097 = !DILocation(line: 1191, column: 5, scope: !2775)
!3098 = !DILocation(line: 1193, column: 9, scope: !2802)
!3099 = !DILocation(line: 1194, column: 9, scope: !2802)
!3100 = !DILocation(line: 1193, column: 33, scope: !2802)
!3101 = !DILocation(line: 1193, column: 45, scope: !2802)
!3102 = !DILocation(line: 1193, column: 53, scope: !2802)
!3103 = !DILocation(line: 1196, column: 1, scope: !2775)
!3104 = !DILocation(line: 1196, column: 1, scope: !2775, atomGroup: 6, atomRank: 1)
!3105 = !DISubprogram(name: "ClipVtx_SetArray", scope: !2, file: !2, line: 102, type: !3106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3106 = !DISubroutineType(types: !3107)
!3107 = !{null, !3108, !559, !559, !559, !33}
!3108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2788, size: 64)
!3109 = distinct !DISubprogram(name: "EftSprAnim_DrawTriClip", scope: !2, file: !2, line: 1144, type: !3110, scopeLine: 1144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3112, keyInstructions: true)
!3110 = !DISubroutineType(types: !3111)
!3111 = !{null, !3108, !33, !33, !80, !33}
!3112 = !{!3113, !3114, !3115, !3116, !3117, !3118, !3120, !3122, !3124, !3125, !3126, !3127}
!3113 = !DILocalVariable(name: "poly", arg: 1, scope: !3109, file: !2, line: 1144, type: !3108)
!3114 = !DILocalVariable(name: "otLayer", arg: 2, scope: !3109, file: !2, line: 1144, type: !33)
!3115 = !DILocalVariable(name: "z", arg: 3, scope: !3109, file: !2, line: 1144, type: !33)
!3116 = !DILocalVariable(name: "tex0", arg: 4, scope: !3109, file: !2, line: 1144, type: !80)
!3117 = !DILocalVariable(name: "mode", arg: 5, scope: !3109, file: !2, line: 1144, type: !33)
!3118 = !DILocalVariable(name: "portPoly", scope: !3109, file: !2, line: 1149, type: !3119)
!3119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2788, size: 6144, elements: !293)
!3120 = !DILocalVariable(name: "scr", scope: !3109, file: !2, line: 1153, type: !3121)
!3121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2367, size: 1152, elements: !2794)
!3122 = !DILocalVariable(name: "stq", scope: !3109, file: !2, line: 1154, type: !3123)
!3123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 1152, elements: !2794)
!3124 = !DILocalVariable(name: "plane", scope: !3109, file: !2, line: 1155, type: !162)
!3125 = !DILocalVariable(name: "n", scope: !3109, file: !2, line: 1156, type: !33)
!3126 = !DILocalVariable(name: "i", scope: !3109, file: !2, line: 1157, type: !33)
!3127 = !DILocalVariable(name: "ctx", scope: !3128, file: !2, line: 1166, type: !160)
!3128 = distinct !DILexicalBlock(scope: !3129, file: !2, line: 1165, column: 17)
!3129 = distinct !DILexicalBlock(scope: !3109, file: !2, line: 1165, column: 9)
!3130 = distinct !DIAssignID()
!3131 = !DILocation(line: 0, scope: !3109)
!3132 = distinct !DIAssignID()
!3133 = distinct !DIAssignID()
!3134 = !DILocation(line: 1149, column: 5, scope: !3109)
!3135 = !DILocation(line: 1150, column: 5, scope: !3109, atomGroup: 1, atomRank: 1)
!3136 = distinct !DIAssignID()
!3137 = !DILocation(line: 1153, column: 5, scope: !3109)
!3138 = !DILocation(line: 1154, column: 5, scope: !3109)
!3139 = !DILocation(line: 1159, column: 5, scope: !3109)
!3140 = !DILocation(line: 1160, column: 13, scope: !3109, atomGroup: 4, atomRank: 3)
!3141 = !DILocation(line: 1160, column: 13, scope: !3109, atomGroup: 4, atomRank: 2)
!3142 = !DILocation(line: 1162, column: 13, scope: !3143, atomGroup: 8, atomRank: 2)
!3143 = distinct !DILexicalBlock(scope: !3144, file: !2, line: 1161, column: 29)
!3144 = distinct !DILexicalBlock(scope: !3109, file: !2, line: 1161, column: 5)
!3145 = !DILocation(line: 1163, column: 14, scope: !3143, atomGroup: 9, atomRank: 2)
!3146 = !DILocation(line: 1162, column: 38, scope: !3143)
!3147 = !DILocation(line: 1162, column: 13, scope: !3143, atomGroup: 280, atomRank: 2)
!3148 = !DILocation(line: 1163, column: 14, scope: !3143, atomGroup: 281, atomRank: 2)
!3149 = !DILocation(line: 1162, column: 13, scope: !3143, atomGroup: 285, atomRank: 2)
!3150 = !DILocation(line: 1163, column: 14, scope: !3143, atomGroup: 286, atomRank: 2)
!3151 = !DILocation(line: 1162, column: 13, scope: !3143, atomGroup: 290, atomRank: 2)
!3152 = !DILocation(line: 1163, column: 14, scope: !3143, atomGroup: 291, atomRank: 2)
!3153 = !DILocation(line: 1162, column: 13, scope: !3143, atomGroup: 295, atomRank: 2)
!3154 = !DILocation(line: 1165, column: 11, scope: !3129, atomGroup: 12, atomRank: 2)
!3155 = !DILocation(line: 1165, column: 11, scope: !3129, atomGroup: 12, atomRank: 1)
!3156 = !DILocation(line: 1168, column: 9, scope: !3128)
!3157 = !DILocation(line: 0, scope: !3128)
!3158 = !DILocation(line: 1170, column: 23, scope: !3159, atomGroup: 278, atomRank: 1)
!3159 = distinct !DILexicalBlock(scope: !3128, file: !2, line: 1170, column: 9)
!3160 = !DILocation(line: 1170, column: 9, scope: !3128, atomGroup: 279, atomRank: 1)
!3161 = !DILocation(line: 1169, column: 23, scope: !3128, atomGroup: 13, atomRank: 4)
!3162 = !DILocation(line: 1170, column: 23, scope: !3159, atomGroup: 15, atomRank: 1)
!3163 = !DILocation(line: 1171, column: 24, scope: !3164)
!3164 = distinct !DILexicalBlock(scope: !3165, file: !2, line: 1171, column: 17)
!3165 = distinct !DILexicalBlock(scope: !3159, file: !2, line: 1170, column: 33)
!3166 = !DILocation(line: 1171, column: 26, scope: !3164, atomGroup: 17, atomRank: 2)
!3167 = !DILocation(line: 1171, column: 26, scope: !3164, atomGroup: 17, atomRank: 1)
!3168 = !DILocation(line: 1172, column: 26, scope: !3169, atomGroup: 18, atomRank: 1)
!3169 = distinct !DILexicalBlock(scope: !3164, file: !2, line: 1171, column: 38)
!3170 = distinct !DIAssignID()
!3171 = !DILocation(line: 1173, column: 13, scope: !3169)
!3172 = !DILocation(line: 1174, column: 23, scope: !3173)
!3173 = distinct !DILexicalBlock(scope: !3165, file: !2, line: 1174, column: 17)
!3174 = !DILocation(line: 1174, column: 17, scope: !3173)
!3175 = !DILocation(line: 1174, column: 28, scope: !3173)
!3176 = !DILocation(line: 1174, column: 30, scope: !3173, atomGroup: 19, atomRank: 2)
!3177 = !DILocation(line: 1174, column: 30, scope: !3173, atomGroup: 19, atomRank: 1)
!3178 = !DILocation(line: 1175, column: 30, scope: !3179, atomGroup: 20, atomRank: 1)
!3179 = distinct !DILexicalBlock(scope: !3173, file: !2, line: 1174, column: 42)
!3180 = !DILocation(line: 1176, column: 13, scope: !3179)
!3181 = !DILocation(line: 1177, column: 17, scope: !3182)
!3182 = distinct !DILexicalBlock(scope: !3165, file: !2, line: 1177, column: 17)
!3183 = !DILocation(line: 1177, column: 24, scope: !3182)
!3184 = !DILocation(line: 1177, column: 26, scope: !3182, atomGroup: 21, atomRank: 2)
!3185 = !DILocation(line: 1177, column: 26, scope: !3182, atomGroup: 21, atomRank: 1)
!3186 = !DILocation(line: 1178, column: 26, scope: !3187, atomGroup: 22, atomRank: 1)
!3187 = distinct !DILexicalBlock(scope: !3182, file: !2, line: 1177, column: 38)
!3188 = !DILocation(line: 1179, column: 13, scope: !3187)
!3189 = !DILocation(line: 1180, column: 79, scope: !3165)
!3190 = !DILocation(line: 1180, column: 91, scope: !3165)
!3191 = !DILocation(line: 1180, column: 97, scope: !3165)
!3192 = !DILocation(line: 1180, column: 105, scope: !3165)
!3193 = !DILocation(line: 1181, column: 43, scope: !3165)
!3194 = !DILocation(line: 1181, column: 56, scope: !3165)
!3195 = !DILocalVariable(name: "v0", arg: 1, scope: !3196, file: !2, line: 1057, type: !2903)
!3196 = distinct !DISubprogram(name: "EftSprAnim_QueueTri", scope: !2, file: !2, line: 1057, type: !3197, scopeLine: 1058, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3199, keyInstructions: true)
!3197 = !DISubroutineType(types: !3198)
!3198 = !{null, !2903, !2903, !2903, !559, !559, !559, !559, !559, !559, !33, !33, !80, !33, !160}
!3199 = !{!3195, !3200, !3201, !3202, !3203, !3204, !3205, !3206, !3207, !3208, !3209, !3210, !3211, !3212, !3213, !3214, !3215, !3216}
!3200 = !DILocalVariable(name: "v1", arg: 2, scope: !3196, file: !2, line: 1057, type: !2903)
!3201 = !DILocalVariable(name: "v2", arg: 3, scope: !3196, file: !2, line: 1057, type: !2903)
!3202 = !DILocalVariable(name: "c0", arg: 4, scope: !3196, file: !2, line: 1057, type: !559)
!3203 = !DILocalVariable(name: "c1", arg: 5, scope: !3196, file: !2, line: 1057, type: !559)
!3204 = !DILocalVariable(name: "c2", arg: 6, scope: !3196, file: !2, line: 1057, type: !559)
!3205 = !DILocalVariable(name: "uv0", arg: 7, scope: !3196, file: !2, line: 1058, type: !559)
!3206 = !DILocalVariable(name: "uv1", arg: 8, scope: !3196, file: !2, line: 1058, type: !559)
!3207 = !DILocalVariable(name: "uv2", arg: 9, scope: !3196, file: !2, line: 1058, type: !559)
!3208 = !DILocalVariable(name: "otLayer", arg: 10, scope: !3196, file: !2, line: 1058, type: !33)
!3209 = !DILocalVariable(name: "z", arg: 11, scope: !3196, file: !2, line: 1058, type: !33)
!3210 = !DILocalVariable(name: "tex0", arg: 12, scope: !3196, file: !2, line: 1058, type: !80)
!3211 = !DILocalVariable(name: "mode", arg: 13, scope: !3196, file: !2, line: 1058, type: !33)
!3212 = !DILocalVariable(name: "ctx", arg: 14, scope: !3196, file: !2, line: 1058, type: !160)
!3213 = !DILocalVariable(name: "abe", scope: !3196, file: !2, line: 1059, type: !33)
!3214 = !DILocalVariable(name: "l", scope: !3196, file: !2, line: 1060, type: !33)
!3215 = !DILocalVariable(name: "p", scope: !3196, file: !2, line: 1061, type: !163)
!3216 = !DILocalVariable(name: "e", scope: !3196, file: !2, line: 1062, type: !2378)
!3217 = !DILocation(line: 0, scope: !3196, inlinedAt: !3218)
!3218 = distinct !DILocation(line: 1180, column: 13, scope: !3165)
!3219 = !DILocation(line: 1064, column: 13, scope: !3220, inlinedAt: !3218)
!3220 = distinct !DILexicalBlock(scope: !3196, file: !2, line: 1064, column: 9)
!3221 = !DILocation(line: 1064, column: 15, scope: !3220, inlinedAt: !3218, atomGroup: 2, atomRank: 2)
!3222 = !DILocation(line: 1064, column: 25, scope: !3220, inlinedAt: !3218, atomGroup: 2, atomRank: 1)
!3223 = !DILocation(line: 1064, column: 32, scope: !3220, inlinedAt: !3218)
!3224 = !DILocation(line: 1064, column: 34, scope: !3220, inlinedAt: !3218, atomGroup: 3, atomRank: 2)
!3225 = !DILocation(line: 1064, column: 44, scope: !3220, inlinedAt: !3218, atomGroup: 3, atomRank: 1)
!3226 = !DILocation(line: 1064, column: 51, scope: !3220, inlinedAt: !3218)
!3227 = !DILocation(line: 1064, column: 53, scope: !3220, inlinedAt: !3218, atomGroup: 4, atomRank: 2)
!3228 = !DILocation(line: 1064, column: 44, scope: !3220, inlinedAt: !3218, atomGroup: 4, atomRank: 1)
!3229 = !DILocation(line: 1067, column: 40, scope: !3196, inlinedAt: !3218, atomGroup: 6, atomRank: 2)
!3230 = !DILocation(line: 1068, column: 40, scope: !3196, inlinedAt: !3218, atomGroup: 7, atomRank: 2)
!3231 = !DILocation(line: 1068, column: 12, scope: !3196, inlinedAt: !3218, atomGroup: 7, atomRank: 1)
!3232 = !DILocation(line: 1069, column: 8, scope: !3196, inlinedAt: !3218)
!3233 = !DILocation(line: 1069, column: 13, scope: !3196, inlinedAt: !3218, atomGroup: 8, atomRank: 1)
!3234 = !DILocation(line: 1070, column: 10, scope: !3196, inlinedAt: !3218)
!3235 = !DILocation(line: 1070, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 9, atomRank: 1)
!3236 = !DILocation(line: 1071, column: 10, scope: !3196, inlinedAt: !3218)
!3237 = !DILocation(line: 1071, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 10, atomRank: 1)
!3238 = !DILocation(line: 1072, column: 14, scope: !3196, inlinedAt: !3218, atomGroup: 11, atomRank: 1)
!3239 = !DILocation(line: 1073, column: 10, scope: !3196, inlinedAt: !3218)
!3240 = !DILocation(line: 1073, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 12, atomRank: 1)
!3241 = !DILocation(line: 1074, column: 10, scope: !3196, inlinedAt: !3218)
!3242 = !DILocation(line: 1074, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 13, atomRank: 1)
!3243 = !DILocation(line: 1075, column: 8, scope: !3196, inlinedAt: !3218)
!3244 = !DILocation(line: 1075, column: 14, scope: !3196, inlinedAt: !3218, atomGroup: 14, atomRank: 1)
!3245 = !DILocation(line: 1076, column: 10, scope: !3196, inlinedAt: !3218)
!3246 = !DILocation(line: 1076, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 15, atomRank: 1)
!3247 = !DILocation(line: 1077, column: 8, scope: !3196, inlinedAt: !3218)
!3248 = !DILocation(line: 1077, column: 12, scope: !3196, inlinedAt: !3218, atomGroup: 16, atomRank: 1)
!3249 = !DILocation(line: 1078, column: 8, scope: !3196, inlinedAt: !3218)
!3250 = !DILocation(line: 1078, column: 17, scope: !3196, inlinedAt: !3218, atomGroup: 17, atomRank: 1)
!3251 = !DILocation(line: 1079, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 18, atomRank: 3)
!3252 = !DILocation(line: 1079, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 18, atomRank: 2)
!3253 = !DILocation(line: 1079, column: 8, scope: !3196, inlinedAt: !3218)
!3254 = !DILocation(line: 1079, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 18, atomRank: 1)
!3255 = !DILocation(line: 1080, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 19, atomRank: 3)
!3256 = !DILocation(line: 1080, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 19, atomRank: 2)
!3257 = !DILocation(line: 1080, column: 5, scope: !3196, inlinedAt: !3218)
!3258 = !DILocation(line: 1080, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 19, atomRank: 1)
!3259 = !DILocation(line: 1081, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 20, atomRank: 3)
!3260 = !DILocation(line: 1081, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 20, atomRank: 2)
!3261 = !DILocation(line: 1081, column: 5, scope: !3196, inlinedAt: !3218)
!3262 = !DILocation(line: 1081, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 20, atomRank: 1)
!3263 = !DILocation(line: 1082, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 21, atomRank: 3)
!3264 = !DILocation(line: 1082, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 21, atomRank: 2)
!3265 = !DILocation(line: 1082, column: 5, scope: !3196, inlinedAt: !3218)
!3266 = !DILocation(line: 1082, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 21, atomRank: 1)
!3267 = !DILocation(line: 1083, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 22, atomRank: 2)
!3268 = !DILocation(line: 1083, column: 13, scope: !3196, inlinedAt: !3218)
!3269 = !DILocation(line: 1083, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 22, atomRank: 1)
!3270 = !DILocation(line: 1084, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 23, atomRank: 3)
!3271 = !DILocation(line: 1084, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 23, atomRank: 2)
!3272 = !DILocation(line: 1084, column: 5, scope: !3196, inlinedAt: !3218)
!3273 = !DILocation(line: 1084, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 23, atomRank: 1)
!3274 = !DILocation(line: 1085, column: 27, scope: !3196, inlinedAt: !3218)
!3275 = !DILocation(line: 1085, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 24, atomRank: 3)
!3276 = !DILocation(line: 1085, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 24, atomRank: 2)
!3277 = !DILocation(line: 1085, column: 5, scope: !3196, inlinedAt: !3218)
!3278 = !DILocation(line: 1085, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 24, atomRank: 1)
!3279 = !DILocation(line: 1086, column: 27, scope: !3196, inlinedAt: !3218)
!3280 = !DILocation(line: 1086, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 25, atomRank: 3)
!3281 = !DILocation(line: 1086, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 25, atomRank: 2)
!3282 = !DILocation(line: 1086, column: 5, scope: !3196, inlinedAt: !3218)
!3283 = !DILocation(line: 1086, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 25, atomRank: 1)
!3284 = !DILocation(line: 1087, column: 27, scope: !3196, inlinedAt: !3218)
!3285 = !DILocation(line: 1087, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 26, atomRank: 3)
!3286 = !DILocation(line: 1087, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 26, atomRank: 2)
!3287 = !DILocation(line: 1087, column: 5, scope: !3196, inlinedAt: !3218)
!3288 = !DILocation(line: 1087, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 26, atomRank: 1)
!3289 = !DILocation(line: 1088, column: 22, scope: !3196, inlinedAt: !3218)
!3290 = !DILocation(line: 1088, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 27, atomRank: 2)
!3291 = !DILocation(line: 1088, column: 13, scope: !3196, inlinedAt: !3218)
!3292 = !DILocation(line: 1088, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 27, atomRank: 1)
!3293 = !DILocation(line: 1089, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 28, atomRank: 3)
!3294 = !DILocation(line: 1089, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 28, atomRank: 2)
!3295 = !DILocation(line: 1089, column: 5, scope: !3196, inlinedAt: !3218)
!3296 = !DILocation(line: 1089, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 28, atomRank: 1)
!3297 = !DILocation(line: 1090, column: 27, scope: !3196, inlinedAt: !3218)
!3298 = !DILocation(line: 1090, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 29, atomRank: 3)
!3299 = !DILocation(line: 1090, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 29, atomRank: 2)
!3300 = !DILocation(line: 1090, column: 5, scope: !3196, inlinedAt: !3218)
!3301 = !DILocation(line: 1090, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 29, atomRank: 1)
!3302 = !DILocation(line: 1091, column: 27, scope: !3196, inlinedAt: !3218)
!3303 = !DILocation(line: 1091, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 30, atomRank: 3)
!3304 = !DILocation(line: 1091, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 30, atomRank: 2)
!3305 = !DILocation(line: 1091, column: 5, scope: !3196, inlinedAt: !3218)
!3306 = !DILocation(line: 1091, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 30, atomRank: 1)
!3307 = !DILocation(line: 1092, column: 27, scope: !3196, inlinedAt: !3218)
!3308 = !DILocation(line: 1092, column: 27, scope: !3196, inlinedAt: !3218, atomGroup: 31, atomRank: 3)
!3309 = !DILocation(line: 1092, column: 23, scope: !3196, inlinedAt: !3218, atomGroup: 31, atomRank: 2)
!3310 = !DILocation(line: 1092, column: 5, scope: !3196, inlinedAt: !3218)
!3311 = !DILocation(line: 1092, column: 21, scope: !3196, inlinedAt: !3218, atomGroup: 31, atomRank: 1)
!3312 = !DILocation(line: 1093, column: 22, scope: !3196, inlinedAt: !3218)
!3313 = !DILocation(line: 1093, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 32, atomRank: 2)
!3314 = !DILocation(line: 1093, column: 13, scope: !3196, inlinedAt: !3218)
!3315 = !DILocation(line: 1093, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 32, atomRank: 1)
!3316 = !DILocation(line: 1094, column: 8, scope: !3196, inlinedAt: !3218)
!3317 = !DILocation(line: 1094, column: 13, scope: !3196, inlinedAt: !3218, atomGroup: 33, atomRank: 1)
!3318 = !DILocation(line: 1095, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 34, atomRank: 2)
!3319 = !DILocation(line: 1095, column: 13, scope: !3196, inlinedAt: !3218)
!3320 = !DILocation(line: 1095, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 34, atomRank: 1)
!3321 = !DILocation(line: 1096, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 35, atomRank: 2)
!3322 = !DILocation(line: 1096, column: 13, scope: !3196, inlinedAt: !3218)
!3323 = !DILocation(line: 1096, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 35, atomRank: 1)
!3324 = !DILocation(line: 1097, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 36, atomRank: 2)
!3325 = !DILocation(line: 1097, column: 13, scope: !3196, inlinedAt: !3218)
!3326 = !DILocation(line: 1097, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 36, atomRank: 1)
!3327 = !DILocation(line: 1098, column: 22, scope: !3196, inlinedAt: !3218)
!3328 = !DILocation(line: 1098, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 37, atomRank: 2)
!3329 = !DILocation(line: 1098, column: 13, scope: !3196, inlinedAt: !3218)
!3330 = !DILocation(line: 1098, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 37, atomRank: 1)
!3331 = !DILocation(line: 1099, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 38, atomRank: 2)
!3332 = !DILocation(line: 1099, column: 13, scope: !3196, inlinedAt: !3218)
!3333 = !DILocation(line: 1099, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 38, atomRank: 1)
!3334 = !DILocation(line: 1100, column: 22, scope: !3196, inlinedAt: !3218)
!3335 = !DILocation(line: 1100, column: 22, scope: !3196, inlinedAt: !3218, atomGroup: 39, atomRank: 2)
!3336 = !DILocation(line: 1100, column: 13, scope: !3196, inlinedAt: !3218)
!3337 = !DILocation(line: 1100, column: 15, scope: !3196, inlinedAt: !3218, atomGroup: 39, atomRank: 1)
!3338 = !DILocation(line: 0, scope: !3339, inlinedAt: !3218)
!3339 = distinct !DILexicalBlock(scope: !3196, file: !2, line: 1101, column: 9)
!3340 = !DILocation(line: 1101, column: 14, scope: !3339, inlinedAt: !3218, atomGroup: 40, atomRank: 1)
!3341 = !DILocation(line: 1103, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 42, atomRank: 2)
!3342 = distinct !DILexicalBlock(scope: !3339, file: !2, line: 1101, column: 20)
!3343 = !DILocation(line: 1105, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 44, atomRank: 2)
!3344 = !DILocation(line: 1105, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 44, atomRank: 1)
!3345 = !DILocation(line: 1106, column: 29, scope: !3342, inlinedAt: !3218)
!3346 = !DILocation(line: 1106, column: 17, scope: !3342, inlinedAt: !3218)
!3347 = !DILocation(line: 1106, column: 23, scope: !3342, inlinedAt: !3218)
!3348 = !DILocation(line: 1106, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 45, atomRank: 2)
!3349 = !DILocation(line: 1106, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 45, atomRank: 1)
!3350 = !DILocation(line: 1107, column: 29, scope: !3342, inlinedAt: !3218)
!3351 = !DILocation(line: 1107, column: 23, scope: !3342, inlinedAt: !3218)
!3352 = !DILocation(line: 1107, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 46, atomRank: 2)
!3353 = !DILocation(line: 1109, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 48, atomRank: 2)
!3354 = !DILocation(line: 1109, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 48, atomRank: 1)
!3355 = !DILocation(line: 1110, column: 29, scope: !3342, inlinedAt: !3218)
!3356 = !DILocation(line: 1110, column: 17, scope: !3342, inlinedAt: !3218)
!3357 = !DILocation(line: 1110, column: 23, scope: !3342, inlinedAt: !3218)
!3358 = !DILocation(line: 1110, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 49, atomRank: 2)
!3359 = !DILocation(line: 1110, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 49, atomRank: 1)
!3360 = !DILocation(line: 1111, column: 29, scope: !3342, inlinedAt: !3218)
!3361 = !DILocation(line: 1111, column: 23, scope: !3342, inlinedAt: !3218)
!3362 = !DILocation(line: 1111, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 50, atomRank: 2)
!3363 = !DILocation(line: 1113, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 52, atomRank: 2)
!3364 = !DILocation(line: 1113, column: 23, scope: !3342, inlinedAt: !3218, atomGroup: 52, atomRank: 1)
!3365 = !DILocation(line: 1114, column: 5, scope: !3342, inlinedAt: !3218)
!3366 = !DILocation(line: 1116, column: 23, scope: !3367, inlinedAt: !3218)
!3367 = distinct !DILexicalBlock(scope: !3339, file: !2, line: 1114, column: 12)
!3368 = !DILocation(line: 1116, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 54, atomRank: 2)
!3369 = !DILocation(line: 1116, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 54, atomRank: 1)
!3370 = !DILocation(line: 1117, column: 29, scope: !3367, inlinedAt: !3218)
!3371 = !DILocation(line: 1117, column: 23, scope: !3367, inlinedAt: !3218)
!3372 = !DILocation(line: 1117, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 55, atomRank: 2)
!3373 = !DILocation(line: 1118, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 56, atomRank: 2)
!3374 = !DILocation(line: 1118, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 56, atomRank: 1)
!3375 = !DILocation(line: 1119, column: 29, scope: !3367, inlinedAt: !3218)
!3376 = !DILocation(line: 1119, column: 17, scope: !3367, inlinedAt: !3218)
!3377 = !DILocation(line: 1119, column: 23, scope: !3367, inlinedAt: !3218)
!3378 = !DILocation(line: 1119, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 57, atomRank: 2)
!3379 = !DILocation(line: 1119, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 57, atomRank: 1)
!3380 = !DILocation(line: 1120, column: 29, scope: !3367, inlinedAt: !3218)
!3381 = !DILocation(line: 1120, column: 23, scope: !3367, inlinedAt: !3218)
!3382 = !DILocation(line: 1120, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 58, atomRank: 2)
!3383 = !DILocation(line: 1120, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 58, atomRank: 1)
!3384 = !DILocation(line: 1121, column: 29, scope: !3367, inlinedAt: !3218)
!3385 = !DILocation(line: 1121, column: 23, scope: !3367, inlinedAt: !3218)
!3386 = !DILocation(line: 1121, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 59, atomRank: 2)
!3387 = !DILocation(line: 1122, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 60, atomRank: 2)
!3388 = !DILocation(line: 1122, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 60, atomRank: 1)
!3389 = !DILocation(line: 1123, column: 29, scope: !3367, inlinedAt: !3218)
!3390 = !DILocation(line: 1123, column: 17, scope: !3367, inlinedAt: !3218)
!3391 = !DILocation(line: 1123, column: 23, scope: !3367, inlinedAt: !3218)
!3392 = !DILocation(line: 1123, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 61, atomRank: 2)
!3393 = !DILocation(line: 1123, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 61, atomRank: 1)
!3394 = !DILocation(line: 1124, column: 29, scope: !3367, inlinedAt: !3218)
!3395 = !DILocation(line: 1124, column: 23, scope: !3367, inlinedAt: !3218)
!3396 = !DILocation(line: 1124, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 62, atomRank: 2)
!3397 = !DILocation(line: 1124, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 62, atomRank: 1)
!3398 = !DILocation(line: 1125, column: 29, scope: !3367, inlinedAt: !3218)
!3399 = !DILocation(line: 1125, column: 23, scope: !3367, inlinedAt: !3218)
!3400 = !DILocation(line: 1125, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 63, atomRank: 2)
!3401 = !DILocation(line: 1126, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 64, atomRank: 2)
!3402 = !DILocation(line: 1126, column: 23, scope: !3367, inlinedAt: !3218, atomGroup: 64, atomRank: 1)
!3403 = !DILocation(line: 0, scope: !3404, inlinedAt: !3218)
!3404 = distinct !DILexicalBlock(scope: !3196, file: !2, line: 1132, column: 9)
!3405 = !DILocation(line: 1132, column: 11, scope: !3404, inlinedAt: !3218, atomGroup: 68, atomRank: 1)
!3406 = !DILocation(line: 1134, column: 18, scope: !3407, inlinedAt: !3218, atomGroup: 70, atomRank: 1)
!3407 = distinct !DILexicalBlock(scope: !3404, file: !2, line: 1134, column: 16)
!3408 = !DILocation(line: 1135, column: 14, scope: !3409, inlinedAt: !3218)
!3409 = distinct !DILexicalBlock(scope: !3407, file: !2, line: 1134, column: 29)
!3410 = !DILocation(line: 1136, column: 5, scope: !3409, inlinedAt: !3218)
!3411 = !DILocation(line: 1137, column: 14, scope: !3412, inlinedAt: !3218)
!3412 = distinct !DILexicalBlock(scope: !3407, file: !2, line: 1136, column: 12)
!3413 = !DILocation(line: 1139, column: 8, scope: !3196, inlinedAt: !3218)
!3414 = !DILocation(line: 1139, column: 14, scope: !3196, inlinedAt: !3218)
!3415 = !DILocation(line: 1139, column: 19, scope: !3196, inlinedAt: !3218, atomGroup: 73, atomRank: 1)
!3416 = !DILocation(line: 1140, column: 13, scope: !3196, inlinedAt: !3218, atomGroup: 74, atomRank: 1)
!3417 = !DILocation(line: 1141, column: 1, scope: !3196, inlinedAt: !3218)
!3418 = !DILocation(line: 1170, column: 29, scope: !3159, atomGroup: 23, atomRank: 2)
!3419 = !DILocation(line: 1170, column: 9, scope: !3128, atomGroup: 16, atomRank: 1)
!3420 = distinct !{!3420, !3421, !3422}
!3421 = !DILocation(line: 1170, column: 9, scope: !3128)
!3422 = !DILocation(line: 1182, column: 9, scope: !3128)
!3423 = !DILocation(line: 1184, column: 1, scope: !3109)
!3424 = !DILocation(line: 1184, column: 1, scope: !3109, atomGroup: 25, atomRank: 1)
!3425 = distinct !DISubprogram(name: "EftSprPack_IsValid", scope: !2, file: !2, line: 1347, type: !608, scopeLine: 1347, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3426, keyInstructions: true)
!3426 = !{!3427}
!3427 = !DILocalVariable(name: "pack", arg: 1, scope: !3425, file: !2, line: 1347, type: !485)
!3428 = !DILocation(line: 0, scope: !3425)
!3429 = !DILocation(line: 1348, column: 18, scope: !3425)
!3430 = !DILocation(line: 1348, column: 24, scope: !3425, atomGroup: 1, atomRank: 3)
!3431 = !DILocation(line: 1348, column: 24, scope: !3425, atomGroup: 1, atomRank: 2)
!3432 = !DILocation(line: 1348, column: 5, scope: !3425, atomGroup: 1, atomRank: 1)
!3433 = distinct !DISubprogram(name: "EftSprPack_GetKeyCount", scope: !2, file: !2, line: 1297, type: !664, scopeLine: 1297, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3434, keyInstructions: true)
!3434 = !{!3435}
!3435 = !DILocalVariable(name: "def", arg: 1, scope: !3433, file: !2, line: 1297, type: !528)
!3436 = !DILocation(line: 0, scope: !3433)
!3437 = !DILocation(line: 1298, column: 17, scope: !3433)
!3438 = !DILocation(line: 1298, column: 17, scope: !3433, atomGroup: 1, atomRank: 3)
!3439 = !DILocation(line: 1298, column: 12, scope: !3433, atomGroup: 1, atomRank: 2)
!3440 = !DILocation(line: 1298, column: 5, scope: !3433, atomGroup: 1, atomRank: 1)
!3441 = distinct !DISubprogram(name: "EftSprPack_GetFirstFrame", scope: !2, file: !2, line: 1337, type: !664, scopeLine: 1337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3442, keyInstructions: true)
!3442 = !{!3443}
!3443 = !DILocalVariable(name: "def", arg: 1, scope: !3441, file: !2, line: 1337, type: !528)
!3444 = !DILocation(line: 0, scope: !3441)
!3445 = !DILocation(line: 1338, column: 17, scope: !3441)
!3446 = !DILocation(line: 1338, column: 25, scope: !3441)
!3447 = !DILocation(line: 1338, column: 25, scope: !3441, atomGroup: 1, atomRank: 2)
!3448 = !DILocation(line: 1338, column: 5, scope: !3441, atomGroup: 1, atomRank: 1)
!3449 = distinct !DISubprogram(name: "EftSprPack_GetLastFrame", scope: !2, file: !2, line: 1342, type: !664, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3450, keyInstructions: true)
!3450 = !{!3451}
!3451 = !DILocalVariable(name: "def", arg: 1, scope: !3449, file: !2, line: 1342, type: !528)
!3452 = !DILocation(line: 0, scope: !3449)
!3453 = !DILocation(line: 1343, column: 17, scope: !3449)
!3454 = !DILocation(line: 1343, column: 27, scope: !3449)
!3455 = !DILocation(line: 1343, column: 22, scope: !3449)
!3456 = !DILocation(line: 1343, column: 12, scope: !3449)
!3457 = !DILocation(line: 1343, column: 41, scope: !3449)
!3458 = !DILocation(line: 1343, column: 41, scope: !3449, atomGroup: 1, atomRank: 2)
!3459 = !DILocation(line: 1343, column: 5, scope: !3449, atomGroup: 1, atomRank: 1)
!3460 = distinct !DISubprogram(name: "BtlTaskList_UpdateRoot", scope: !2, file: !2, line: 1352, type: !221, scopeLine: 1352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!3461 = !DILocation(line: 1353, column: 24, scope: !3460)
!3462 = !DILocation(line: 1353, column: 5, scope: !3460)
!3463 = !DILocation(line: 1354, column: 1, scope: !3460, atomGroup: 1, atomRank: 1)
!3464 = distinct !DISubprogram(name: "BtlTaskList_Update", scope: !2, file: !2, line: 1358, type: !3465, scopeLine: 1358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3469, keyInstructions: true)
!3465 = !DISubroutineType(types: !3466)
!3466 = !{null, !3467}
!3467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3468, size: 64)
!3468 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlTaskList", file: !42, line: 77, baseType: !120)
!3469 = !{!3470, !3471, !3472}
!3470 = !DILocalVariable(name: "list", arg: 1, scope: !3464, file: !2, line: 1358, type: !3467)
!3471 = !DILocalVariable(name: "task", scope: !3464, file: !2, line: 1359, type: !123)
!3472 = !DILocalVariable(name: "next", scope: !3464, file: !2, line: 1360, type: !123)
!3473 = !DILocation(line: 0, scope: !3464)
!3474 = !DILocation(line: 1359, column: 43, scope: !3464)
!3475 = !DILocation(line: 1359, column: 43, scope: !3464, atomGroup: 1, atomRank: 2)
!3476 = !DILocation(line: 1362, column: 17, scope: !3464, atomGroup: 363, atomRank: 1)
!3477 = !DILocation(line: 1362, column: 5, scope: !3464, atomGroup: 364, atomRank: 1)
!3478 = !DILocation(line: 1363, column: 19, scope: !3479)
!3479 = distinct !DILexicalBlock(scope: !3480, file: !2, line: 1363, column: 13)
!3480 = distinct !DILexicalBlock(scope: !3464, file: !2, line: 1362, column: 23)
!3481 = !DILocation(line: 1363, column: 24, scope: !3479)
!3482 = !DILocation(line: 1363, column: 31, scope: !3479, atomGroup: 4, atomRank: 2)
!3483 = !DILocation(line: 1363, column: 31, scope: !3479, atomGroup: 4, atomRank: 1)
!3484 = !DILocation(line: 1371, column: 54, scope: !3485)
!3485 = distinct !DILexicalBlock(scope: !3480, file: !2, line: 1371, column: 13)
!3486 = !DILocation(line: 1364, column: 25, scope: !3487, atomGroup: 5, atomRank: 1)
!3487 = distinct !DILexicalBlock(scope: !3479, file: !2, line: 1363, column: 37)
!3488 = !DILocation(line: 1365, column: 57, scope: !3487)
!3489 = !DILocation(line: 1365, column: 62, scope: !3487)
!3490 = !DILocation(line: 1365, column: 71, scope: !3487)
!3491 = !DILocation(line: 1365, column: 13, scope: !3487)
!3492 = !DILocation(line: 1366, column: 23, scope: !3493)
!3493 = distinct !DILexicalBlock(scope: !3487, file: !2, line: 1366, column: 17)
!3494 = !DILocation(line: 1366, column: 28, scope: !3493)
!3495 = !DILocation(line: 1366, column: 33, scope: !3493, atomGroup: 6, atomRank: 2)
!3496 = !DILocation(line: 1366, column: 33, scope: !3493, atomGroup: 6, atomRank: 1)
!3497 = !DILocation(line: 1367, column: 66, scope: !3498, atomGroup: 7, atomRank: 2)
!3498 = distinct !DILexicalBlock(scope: !3493, file: !2, line: 1366, column: 39)
!3499 = !DILocation(line: 1367, column: 66, scope: !3498, atomGroup: 7, atomRank: 1)
!3500 = !DILocation(line: 1368, column: 13, scope: !3498)
!3501 = !DILocation(line: 1370, column: 22, scope: !3480)
!3502 = !DILocation(line: 1370, column: 22, scope: !3480, atomGroup: 8, atomRank: 2)
!3503 = !DILocation(line: 1371, column: 13, scope: !3485, atomGroup: 9, atomRank: 2)
!3504 = !DILocation(line: 1371, column: 13, scope: !3485, atomGroup: 9, atomRank: 1)
!3505 = !DILocation(line: 1372, column: 26, scope: !3506)
!3506 = distinct !DILexicalBlock(scope: !3485, file: !2, line: 1371, column: 60)
!3507 = !DILocation(line: 1372, column: 13, scope: !3506)
!3508 = !DILocation(line: 1373, column: 9, scope: !3506)
!3509 = !DILocation(line: 1373, column: 26, scope: !3510)
!3510 = distinct !DILexicalBlock(scope: !3485, file: !2, line: 1373, column: 20)
!3511 = !DILocation(line: 1373, column: 32, scope: !3510, atomGroup: 10, atomRank: 2)
!3512 = !DILocation(line: 1373, column: 32, scope: !3510, atomGroup: 10, atomRank: 1)
!3513 = !DILocation(line: 1374, column: 32, scope: !3514)
!3514 = distinct !DILexicalBlock(scope: !3510, file: !2, line: 1373, column: 38)
!3515 = !DILocation(line: 1374, column: 13, scope: !3514)
!3516 = !DILocation(line: 1375, column: 9, scope: !3514)
!3517 = !DILocation(line: 1362, column: 17, scope: !3464, atomGroup: 2, atomRank: 1)
!3518 = !DILocation(line: 1362, column: 5, scope: !3464, atomGroup: 3, atomRank: 1)
!3519 = distinct !{!3519, !3520, !3521}
!3520 = !DILocation(line: 1362, column: 5, scope: !3464)
!3521 = !DILocation(line: 1377, column: 5, scope: !3464)
!3522 = !DILocation(line: 1378, column: 1, scope: !3464, atomGroup: 12, atomRank: 1)
!3523 = distinct !DISubprogram(name: "BtlTask_Kill", scope: !2, file: !2, line: 1687, type: !3524, scopeLine: 1687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3527, keyInstructions: true)
!3524 = !DISubroutineType(types: !3525)
!3525 = !{null, !3526}
!3526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!3527 = !{!3528, !3529}
!3528 = !DILocalVariable(name: "task", arg: 1, scope: !3523, file: !2, line: 1687, type: !3526)
!3529 = !DILocalVariable(name: "list", scope: !3523, file: !2, line: 1688, type: !3530)
!3530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3468, size: 32)
!3531 = !DILocation(line: 0, scope: !3523)
!3532 = !DILocation(line: 1688, column: 47, scope: !3523)
!3533 = !DILocation(line: 1688, column: 47, scope: !3523, atomGroup: 1, atomRank: 2)
!3534 = !DILocation(line: 1690, column: 15, scope: !3535)
!3535 = distinct !DILexicalBlock(scope: !3523, file: !2, line: 1690, column: 9)
!3536 = !DILocation(line: 1690, column: 20, scope: !3535)
!3537 = !DILocation(line: 1690, column: 25, scope: !3535, atomGroup: 2, atomRank: 2)
!3538 = !DILocation(line: 1690, column: 25, scope: !3535, atomGroup: 2, atomRank: 1)
!3539 = !DILocation(line: 1691, column: 9, scope: !3540)
!3540 = distinct !DILexicalBlock(scope: !3535, file: !2, line: 1690, column: 31)
!3541 = !DILocation(line: 1692, column: 5, scope: !3540)
!3542 = !DILocation(line: 1693, column: 15, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3523, file: !2, line: 1693, column: 9)
!3544 = !DILocation(line: 1693, column: 21, scope: !3543, atomGroup: 3, atomRank: 2)
!3545 = !DILocation(line: 1693, column: 21, scope: !3543, atomGroup: 3, atomRank: 1)
!3546 = !DILocation(line: 1694, column: 29, scope: !3547)
!3547 = distinct !DILexicalBlock(scope: !3543, file: !2, line: 1693, column: 27)
!3548 = !DILocalVariable(name: "list", arg: 1, scope: !3549, file: !2, line: 1665, type: !3467)
!3549 = distinct !DISubprogram(name: "BtlTaskList_KillAll", scope: !2, file: !2, line: 1665, type: !3465, scopeLine: 1665, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3550, keyInstructions: true)
!3550 = !{!3548}
!3551 = !DILocation(line: 0, scope: !3549, inlinedAt: !3552)
!3552 = distinct !DILocation(line: 1694, column: 9, scope: !3547)
!3553 = !DILocation(line: 1666, column: 18, scope: !3549, inlinedAt: !3552)
!3554 = !DILocation(line: 1666, column: 23, scope: !3549, inlinedAt: !3552, atomGroup: 357, atomRank: 1)
!3555 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3552, atomGroup: 358, atomRank: 1)
!3556 = !DILocation(line: 1667, column: 22, scope: !3557, inlinedAt: !3552)
!3557 = distinct !DILexicalBlock(scope: !3549, file: !2, line: 1666, column: 29)
!3558 = !DILocation(line: 1667, column: 9, scope: !3557, inlinedAt: !3552)
!3559 = !DILocation(line: 1666, column: 23, scope: !3549, inlinedAt: !3552, atomGroup: 1, atomRank: 1)
!3560 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3552, atomGroup: 2, atomRank: 1)
!3561 = distinct !{!3561, !3562, !3563}
!3562 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3552)
!3563 = !DILocation(line: 1668, column: 5, scope: !3549, inlinedAt: !3552)
!3564 = !DILocation(line: 1695, column: 35, scope: !3547)
!3565 = !DILocation(line: 1695, column: 29, scope: !3547)
!3566 = !DILocation(line: 1695, column: 9, scope: !3547)
!3567 = !DILocation(line: 1696, column: 21, scope: !3547, atomGroup: 4, atomRank: 1)
!3568 = !DILocation(line: 1697, column: 5, scope: !3547)
!3569 = !DILocation(line: 1698, column: 23, scope: !3570)
!3570 = distinct !DILexicalBlock(scope: !3523, file: !2, line: 1698, column: 9)
!3571 = !DILocation(line: 1698, column: 17, scope: !3570)
!3572 = !DILocation(line: 1698, column: 14, scope: !3570, atomGroup: 5, atomRank: 2)
!3573 = !DILocation(line: 0, scope: !3570)
!3574 = !DILocation(line: 1698, column: 14, scope: !3570, atomGroup: 5, atomRank: 1)
!3575 = !DILocation(line: 1699, column: 20, scope: !3576, atomGroup: 6, atomRank: 1)
!3576 = distinct !DILexicalBlock(scope: !3570, file: !2, line: 1698, column: 29)
!3577 = !DILocation(line: 1700, column: 5, scope: !3576)
!3578 = !DILocation(line: 1701, column: 15, scope: !3579)
!3579 = distinct !DILexicalBlock(scope: !3570, file: !2, line: 1700, column: 12)
!3580 = !DILocation(line: 1701, column: 21, scope: !3579)
!3581 = !DILocation(line: 1701, column: 26, scope: !3579, atomGroup: 7, atomRank: 1)
!3582 = !DILocation(line: 1703, column: 23, scope: !3583)
!3583 = distinct !DILexicalBlock(scope: !3523, file: !2, line: 1703, column: 9)
!3584 = !DILocation(line: 1703, column: 17, scope: !3583)
!3585 = !DILocation(line: 1703, column: 14, scope: !3583, atomGroup: 8, atomRank: 2)
!3586 = !DILocation(line: 0, scope: !3583)
!3587 = !DILocation(line: 1703, column: 14, scope: !3583, atomGroup: 8, atomRank: 1)
!3588 = !DILocation(line: 1704, column: 20, scope: !3589, atomGroup: 9, atomRank: 1)
!3589 = distinct !DILexicalBlock(scope: !3583, file: !2, line: 1703, column: 29)
!3590 = !DILocation(line: 1705, column: 5, scope: !3589)
!3591 = !DILocation(line: 1706, column: 21, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !3583, file: !2, line: 1705, column: 12)
!3593 = !DILocation(line: 1706, column: 26, scope: !3592, atomGroup: 10, atomRank: 1)
!3594 = !DILocation(line: 1708, column: 28, scope: !3523)
!3595 = !DILocation(line: 1708, column: 28, scope: !3523, atomGroup: 11, atomRank: 2)
!3596 = !DILocation(line: 1708, column: 11, scope: !3523)
!3597 = !DILocation(line: 1708, column: 20, scope: !3523, atomGroup: 11, atomRank: 1)
!3598 = !DILocation(line: 1709, column: 18, scope: !3523, atomGroup: 12, atomRank: 2)
!3599 = !DILocation(line: 1709, column: 16, scope: !3523, atomGroup: 12, atomRank: 1)
!3600 = !DILocation(line: 1710, column: 1, scope: !3523, atomGroup: 13, atomRank: 1)
!3601 = distinct !DISubprogram(name: "BtlTaskList_PostUpdate", scope: !2, file: !2, line: 1381, type: !3465, scopeLine: 1381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3602, keyInstructions: true)
!3602 = !{!3603, !3604, !3605}
!3603 = !DILocalVariable(name: "list", arg: 1, scope: !3601, file: !2, line: 1381, type: !3467)
!3604 = !DILocalVariable(name: "task", scope: !3601, file: !2, line: 1382, type: !123)
!3605 = !DILocalVariable(name: "next", scope: !3601, file: !2, line: 1383, type: !123)
!3606 = !DILocation(line: 0, scope: !3601)
!3607 = !DILocation(line: 1382, column: 43, scope: !3601)
!3608 = !DILocation(line: 1382, column: 43, scope: !3601, atomGroup: 1, atomRank: 2)
!3609 = !DILocation(line: 1385, column: 17, scope: !3601, atomGroup: 365, atomRank: 1)
!3610 = !DILocation(line: 1385, column: 5, scope: !3601, atomGroup: 366, atomRank: 1)
!3611 = !DILocation(line: 1386, column: 19, scope: !3612)
!3612 = distinct !DILexicalBlock(scope: !3613, file: !2, line: 1386, column: 13)
!3613 = distinct !DILexicalBlock(scope: !3601, file: !2, line: 1385, column: 23)
!3614 = !DILocation(line: 1386, column: 24, scope: !3612)
!3615 = !DILocation(line: 1386, column: 35, scope: !3612, atomGroup: 4, atomRank: 2)
!3616 = !DILocation(line: 1386, column: 35, scope: !3612, atomGroup: 4, atomRank: 1)
!3617 = !DILocation(line: 1387, column: 79, scope: !3618)
!3618 = distinct !DILexicalBlock(scope: !3612, file: !2, line: 1386, column: 41)
!3619 = !DILocation(line: 1387, column: 13, scope: !3618)
!3620 = !DILocation(line: 1388, column: 9, scope: !3618)
!3621 = !DILocation(line: 1389, column: 22, scope: !3613)
!3622 = !DILocation(line: 1389, column: 22, scope: !3613, atomGroup: 5, atomRank: 2)
!3623 = !DILocation(line: 1390, column: 55, scope: !3624)
!3624 = distinct !DILexicalBlock(scope: !3613, file: !2, line: 1390, column: 13)
!3625 = !DILocation(line: 1390, column: 14, scope: !3624, atomGroup: 6, atomRank: 2)
!3626 = !DILocation(line: 1390, column: 60, scope: !3624, atomGroup: 6, atomRank: 1)
!3627 = !DILocation(line: 1390, column: 69, scope: !3624)
!3628 = !DILocation(line: 1390, column: 75, scope: !3624, atomGroup: 7, atomRank: 2)
!3629 = !DILocation(line: 1390, column: 60, scope: !3624, atomGroup: 7, atomRank: 1)
!3630 = !DILocation(line: 1391, column: 36, scope: !3631)
!3631 = distinct !DILexicalBlock(scope: !3624, file: !2, line: 1390, column: 81)
!3632 = !DILocation(line: 1391, column: 13, scope: !3631)
!3633 = !DILocation(line: 1392, column: 9, scope: !3631)
!3634 = !DILocation(line: 1385, column: 17, scope: !3601, atomGroup: 2, atomRank: 1)
!3635 = !DILocation(line: 1385, column: 5, scope: !3601, atomGroup: 3, atomRank: 1)
!3636 = distinct !{!3636, !3637, !3638}
!3637 = !DILocation(line: 1385, column: 5, scope: !3601)
!3638 = !DILocation(line: 1394, column: 5, scope: !3601)
!3639 = !DILocation(line: 1395, column: 1, scope: !3601, atomGroup: 9, atomRank: 1)
!3640 = distinct !DISubprogram(name: "BtlTaskList_Reset", scope: !2, file: !2, line: 1399, type: !3641, scopeLine: 1399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3643, keyInstructions: true)
!3641 = !DISubroutineType(types: !3642)
!3642 = !{null, !3467, !33}
!3643 = !{!3644, !3645, !3646, !3647}
!3644 = !DILocalVariable(name: "list", arg: 1, scope: !3640, file: !2, line: 1399, type: !3467)
!3645 = !DILocalVariable(name: "mask", arg: 2, scope: !3640, file: !2, line: 1399, type: !33)
!3646 = !DILocalVariable(name: "task", scope: !3640, file: !2, line: 1400, type: !123)
!3647 = !DILocalVariable(name: "next", scope: !3640, file: !2, line: 1401, type: !123)
!3648 = !DILocation(line: 0, scope: !3640)
!3649 = !DILocation(line: 1400, column: 43, scope: !3640)
!3650 = !DILocation(line: 1400, column: 43, scope: !3640, atomGroup: 1, atomRank: 2)
!3651 = !DILocation(line: 1403, column: 17, scope: !3640, atomGroup: 370, atomRank: 1)
!3652 = !DILocation(line: 1403, column: 5, scope: !3640, atomGroup: 371, atomRank: 1)
!3653 = !DILocation(line: 1404, column: 18, scope: !3654, atomGroup: 4, atomRank: 1)
!3654 = distinct !DILexicalBlock(scope: !3655, file: !2, line: 1404, column: 13)
!3655 = distinct !DILexicalBlock(scope: !3640, file: !2, line: 1403, column: 23)
!3656 = !DILocation(line: 1416, column: 45, scope: !3657)
!3657 = distinct !DILexicalBlock(scope: !3658, file: !2, line: 1416, column: 20)
!3658 = distinct !DILexicalBlock(scope: !3659, file: !2, line: 1412, column: 20)
!3659 = distinct !DILexicalBlock(scope: !3654, file: !2, line: 1408, column: 20)
!3660 = !DILocation(line: 1405, column: 23, scope: !3661)
!3661 = distinct !DILexicalBlock(scope: !3662, file: !2, line: 1405, column: 17)
!3662 = distinct !DILexicalBlock(scope: !3654, file: !2, line: 1404, column: 24)
!3663 = !DILocation(line: 1405, column: 28, scope: !3661)
!3664 = !DILocation(line: 1405, column: 34, scope: !3661, atomGroup: 5, atomRank: 2)
!3665 = !DILocation(line: 1405, column: 34, scope: !3661, atomGroup: 5, atomRank: 1)
!3666 = !DILocation(line: 1408, column: 44, scope: !3659)
!3667 = !DILocation(line: 1408, column: 48, scope: !3659)
!3668 = !DILocation(line: 1408, column: 48, scope: !3659, atomGroup: 7, atomRank: 2)
!3669 = !DILocation(line: 1408, column: 34, scope: !3659, atomGroup: 7, atomRank: 1)
!3670 = !DILocation(line: 1409, column: 23, scope: !3671)
!3671 = distinct !DILexicalBlock(scope: !3672, file: !2, line: 1409, column: 17)
!3672 = distinct !DILexicalBlock(scope: !3659, file: !2, line: 1408, column: 58)
!3673 = !DILocation(line: 1409, column: 28, scope: !3671)
!3674 = !DILocation(line: 1409, column: 34, scope: !3671, atomGroup: 8, atomRank: 2)
!3675 = !DILocation(line: 1409, column: 34, scope: !3671, atomGroup: 8, atomRank: 1)
!3676 = !DILocation(line: 1412, column: 35, scope: !3658, atomGroup: 9, atomRank: 1)
!3677 = !DILocation(line: 1412, column: 45, scope: !3658)
!3678 = !DILocation(line: 1412, column: 49, scope: !3658)
!3679 = !DILocation(line: 1412, column: 49, scope: !3658, atomGroup: 10, atomRank: 2)
!3680 = !DILocation(line: 1412, column: 35, scope: !3658, atomGroup: 10, atomRank: 1)
!3681 = !DILocation(line: 1412, column: 49, scope: !3658, atomGroup: 367, atomRank: 2)
!3682 = !DILocation(line: 1412, column: 35, scope: !3658, atomGroup: 367, atomRank: 1)
!3683 = !DILocation(line: 1413, column: 23, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3685, file: !2, line: 1413, column: 17)
!3685 = distinct !DILexicalBlock(scope: !3658, file: !2, line: 1412, column: 60)
!3686 = !DILocation(line: 1413, column: 28, scope: !3684)
!3687 = !DILocation(line: 1413, column: 34, scope: !3684, atomGroup: 11, atomRank: 2)
!3688 = !DILocation(line: 1413, column: 34, scope: !3684, atomGroup: 11, atomRank: 1)
!3689 = !DILocation(line: 1416, column: 35, scope: !3657, atomGroup: 12, atomRank: 1)
!3690 = !DILocation(line: 1416, column: 49, scope: !3657)
!3691 = !DILocation(line: 1416, column: 49, scope: !3657, atomGroup: 13, atomRank: 2)
!3692 = !DILocation(line: 1416, column: 35, scope: !3657, atomGroup: 13, atomRank: 1)
!3693 = !DILocation(line: 1417, column: 23, scope: !3694)
!3694 = distinct !DILexicalBlock(scope: !3695, file: !2, line: 1417, column: 17)
!3695 = distinct !DILexicalBlock(scope: !3657, file: !2, line: 1416, column: 60)
!3696 = !DILocation(line: 1417, column: 28, scope: !3694)
!3697 = !DILocation(line: 1417, column: 34, scope: !3694, atomGroup: 14, atomRank: 2)
!3698 = !DILocation(line: 1417, column: 34, scope: !3694, atomGroup: 14, atomRank: 1)
!3699 = !DILocation(line: 1421, column: 51, scope: !3700, atomGroup: 15, atomRank: 1)
!3700 = distinct !DILexicalBlock(scope: !3657, file: !2, line: 1421, column: 20)
!3701 = !DILocation(line: 1421, column: 61, scope: !3700)
!3702 = !DILocation(line: 1421, column: 65, scope: !3700)
!3703 = !DILocation(line: 1421, column: 80, scope: !3700, atomGroup: 16, atomRank: 2)
!3704 = !DILocation(line: 1421, column: 51, scope: !3700, atomGroup: 16, atomRank: 1)
!3705 = !DILocation(line: 1422, column: 23, scope: !3706)
!3706 = distinct !DILexicalBlock(scope: !3707, file: !2, line: 1422, column: 17)
!3707 = distinct !DILexicalBlock(scope: !3700, file: !2, line: 1421, column: 110)
!3708 = !DILocation(line: 1422, column: 28, scope: !3706)
!3709 = !DILocation(line: 1422, column: 34, scope: !3706, atomGroup: 17, atomRank: 2)
!3710 = !DILocation(line: 1422, column: 34, scope: !3706, atomGroup: 17, atomRank: 1)
!3711 = !DILocation(line: 0, scope: !3654)
!3712 = !DILocation(line: 1427, column: 22, scope: !3655)
!3713 = !DILocation(line: 1427, column: 22, scope: !3655, atomGroup: 18, atomRank: 2)
!3714 = !DILocation(line: 1428, column: 54, scope: !3715)
!3715 = distinct !DILexicalBlock(scope: !3655, file: !2, line: 1428, column: 13)
!3716 = !DILocation(line: 1428, column: 13, scope: !3715, atomGroup: 19, atomRank: 2)
!3717 = !DILocation(line: 1428, column: 13, scope: !3715, atomGroup: 19, atomRank: 1)
!3718 = !DILocation(line: 1429, column: 26, scope: !3719)
!3719 = distinct !DILexicalBlock(scope: !3715, file: !2, line: 1428, column: 60)
!3720 = !DILocation(line: 1429, column: 13, scope: !3719)
!3721 = !DILocation(line: 1430, column: 9, scope: !3719)
!3722 = !DILocation(line: 1430, column: 26, scope: !3723)
!3723 = distinct !DILexicalBlock(scope: !3715, file: !2, line: 1430, column: 20)
!3724 = !DILocation(line: 1430, column: 32, scope: !3723, atomGroup: 20, atomRank: 2)
!3725 = !DILocation(line: 1430, column: 32, scope: !3723, atomGroup: 20, atomRank: 1)
!3726 = !DILocation(line: 1431, column: 31, scope: !3727)
!3727 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1430, column: 38)
!3728 = !DILocation(line: 1431, column: 13, scope: !3727)
!3729 = !DILocation(line: 1432, column: 9, scope: !3727)
!3730 = !DILocation(line: 1403, column: 17, scope: !3640, atomGroup: 2, atomRank: 1)
!3731 = !DILocation(line: 1403, column: 5, scope: !3640, atomGroup: 3, atomRank: 1)
!3732 = distinct !{!3732, !3733, !3734}
!3733 = !DILocation(line: 1403, column: 5, scope: !3640)
!3734 = !DILocation(line: 1434, column: 5, scope: !3640)
!3735 = !DILocation(line: 1435, column: 1, scope: !3640, atomGroup: 22, atomRank: 1)
!3736 = distinct !DISubprogram(name: "BtlTaskList_Draw", scope: !2, file: !2, line: 1438, type: !3465, scopeLine: 1438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3737, keyInstructions: true)
!3737 = !{!3738, !3739, !3740}
!3738 = !DILocalVariable(name: "list", arg: 1, scope: !3736, file: !2, line: 1438, type: !3467)
!3739 = !DILocalVariable(name: "task", scope: !3736, file: !2, line: 1439, type: !123)
!3740 = !DILocalVariable(name: "next", scope: !3736, file: !2, line: 1440, type: !123)
!3741 = !DILocation(line: 0, scope: !3736)
!3742 = !DILocation(line: 1439, column: 43, scope: !3736)
!3743 = !DILocation(line: 1439, column: 43, scope: !3736, atomGroup: 1, atomRank: 2)
!3744 = !DILocation(line: 1442, column: 17, scope: !3736, atomGroup: 372, atomRank: 1)
!3745 = !DILocation(line: 1442, column: 5, scope: !3736, atomGroup: 373, atomRank: 1)
!3746 = !DILocation(line: 1443, column: 19, scope: !3747)
!3747 = distinct !DILexicalBlock(scope: !3748, file: !2, line: 1443, column: 13)
!3748 = distinct !DILexicalBlock(scope: !3736, file: !2, line: 1442, column: 23)
!3749 = !DILocation(line: 1443, column: 24, scope: !3747)
!3750 = !DILocation(line: 1443, column: 29, scope: !3747, atomGroup: 4, atomRank: 2)
!3751 = !DILocation(line: 1447, column: 55, scope: !3752)
!3752 = distinct !DILexicalBlock(scope: !3748, file: !2, line: 1447, column: 13)
!3753 = !DILocation(line: 1443, column: 34, scope: !3747, atomGroup: 4, atomRank: 1)
!3754 = !DILocation(line: 1444, column: 67, scope: !3755)
!3755 = distinct !DILexicalBlock(scope: !3747, file: !2, line: 1443, column: 87)
!3756 = !DILocation(line: 1444, column: 13, scope: !3755)
!3757 = !DILocation(line: 1445, column: 9, scope: !3755)
!3758 = !DILocation(line: 1446, column: 22, scope: !3748)
!3759 = !DILocation(line: 1446, column: 22, scope: !3748, atomGroup: 6, atomRank: 2)
!3760 = !DILocation(line: 1447, column: 14, scope: !3752, atomGroup: 7, atomRank: 2)
!3761 = !DILocation(line: 1447, column: 60, scope: !3752, atomGroup: 7, atomRank: 1)
!3762 = !DILocation(line: 1447, column: 69, scope: !3752)
!3763 = !DILocation(line: 1447, column: 75, scope: !3752, atomGroup: 8, atomRank: 2)
!3764 = !DILocation(line: 1447, column: 60, scope: !3752, atomGroup: 8, atomRank: 1)
!3765 = !DILocation(line: 1448, column: 30, scope: !3766)
!3766 = distinct !DILexicalBlock(scope: !3752, file: !2, line: 1447, column: 81)
!3767 = !DILocation(line: 1448, column: 13, scope: !3766)
!3768 = !DILocation(line: 1449, column: 9, scope: !3766)
!3769 = !DILocation(line: 1442, column: 17, scope: !3736, atomGroup: 2, atomRank: 1)
!3770 = !DILocation(line: 1442, column: 5, scope: !3736, atomGroup: 3, atomRank: 1)
!3771 = distinct !{!3771, !3772, !3773}
!3772 = !DILocation(line: 1442, column: 5, scope: !3736)
!3773 = !DILocation(line: 1451, column: 5, scope: !3736)
!3774 = !DILocation(line: 1452, column: 1, scope: !3736, atomGroup: 10, atomRank: 1)
!3775 = distinct !DISubprogram(name: "BtlTaskList_CreateRoot", scope: !2, file: !2, line: 1455, type: !3776, scopeLine: 1455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3778, keyInstructions: true)
!3776 = !DISubroutineType(types: !3777)
!3777 = !{null, !65, !65}
!3778 = !{!3779, !3780}
!3779 = !DILocalVariable(name: "count", arg: 1, scope: !3775, file: !2, line: 1455, type: !65)
!3780 = !DILocalVariable(name: "workSize", arg: 2, scope: !3775, file: !2, line: 1455, type: !65)
!3781 = !DILocation(line: 0, scope: !3775)
!3782 = !DILocation(line: 1456, column: 20, scope: !3775, atomGroup: 1, atomRank: 3)
!3783 = !DILocation(line: 1456, column: 20, scope: !3775, atomGroup: 1, atomRank: 2)
!3784 = !DILocation(line: 1456, column: 18, scope: !3775, atomGroup: 1, atomRank: 1)
!3785 = !DILocation(line: 1457, column: 1, scope: !3775, atomGroup: 2, atomRank: 1)
!3786 = distinct !DISubprogram(name: "BtlTaskList_Create", scope: !2, file: !2, line: 1472, type: !3787, scopeLine: 1472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3789, keyInstructions: true)
!3787 = !DISubroutineType(types: !3788)
!3788 = !{!3467, !3526, !65, !65}
!3789 = !{!3790, !3791, !3792, !3793, !3794, !3795, !3796, !3797, !3799, !3800, !3804, !3805, !3809, !3810, !3814, !3815, !3819, !3820, !3822}
!3790 = !DILocalVariable(name: "parent", arg: 1, scope: !3786, file: !2, line: 1472, type: !3526)
!3791 = !DILocalVariable(name: "count", arg: 2, scope: !3786, file: !2, line: 1472, type: !65)
!3792 = !DILocalVariable(name: "workSize", arg: 3, scope: !3786, file: !2, line: 1472, type: !65)
!3793 = !DILocalVariable(name: "list", scope: !3786, file: !2, line: 1473, type: !3530)
!3794 = !DILocalVariable(name: "task", scope: !3786, file: !2, line: 1474, type: !123)
!3795 = !DILocalVariable(name: "work", scope: !3786, file: !2, line: 1475, type: !36)
!3796 = !DILocalVariable(name: "i", scope: !3786, file: !2, line: 1476, type: !94)
!3797 = !DILocalVariable(name: "__r2l4", scope: !3798, file: !2, line: 1481, type: !81)
!3798 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1481, column: 13)
!3799 = !DILocalVariable(name: "__r2l5", scope: !3798, file: !2, line: 1481, type: !33)
!3800 = !DILocalVariable(name: "__r2l6", scope: !3801, file: !2, line: 1487, type: !81)
!3801 = distinct !DILexicalBlock(scope: !3802, file: !2, line: 1487, column: 17)
!3802 = distinct !DILexicalBlock(scope: !3803, file: !2, line: 1486, column: 21)
!3803 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1486, column: 9)
!3804 = !DILocalVariable(name: "__r2l7", scope: !3801, file: !2, line: 1487, type: !33)
!3805 = !DILocalVariable(name: "__r2l8", scope: !3806, file: !2, line: 1490, type: !3530)
!3806 = distinct !DILexicalBlock(scope: !3807, file: !2, line: 1490, column: 10)
!3807 = distinct !DILexicalBlock(scope: !3808, file: !2, line: 1489, column: 20)
!3808 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1489, column: 9)
!3809 = !DILocalVariable(name: "__r2l9", scope: !3806, file: !2, line: 1490, type: !33)
!3810 = !DILocalVariable(name: "__r2l10", scope: !3811, file: !2, line: 1496, type: !65)
!3811 = distinct !DILexicalBlock(scope: !3812, file: !2, line: 1496, column: 17)
!3812 = distinct !DILexicalBlock(scope: !3813, file: !2, line: 1495, column: 24)
!3813 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1495, column: 9)
!3814 = !DILocalVariable(name: "__r2l11", scope: !3811, file: !2, line: 1496, type: !33)
!3815 = !DILocalVariable(name: "__r2l12", scope: !3816, file: !2, line: 1498, type: !123)
!3816 = distinct !DILexicalBlock(scope: !3817, file: !2, line: 1498, column: 14)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !2, line: 1497, column: 24)
!3818 = distinct !DILexicalBlock(scope: !3812, file: !2, line: 1497, column: 13)
!3819 = !DILocalVariable(name: "__r2l13", scope: !3816, file: !2, line: 1498, type: !33)
!3820 = !DILocalVariable(name: "__r2l14", scope: !3821, file: !2, line: 1499, type: !3530)
!3821 = distinct !DILexicalBlock(scope: !3817, file: !2, line: 1499, column: 14)
!3822 = !DILocalVariable(name: "__r2l15", scope: !3821, file: !2, line: 1499, type: !33)
!3823 = !DILocation(line: 0, scope: !3786)
!3824 = !DILocation(line: 1478, column: 16, scope: !3825, atomGroup: 1, atomRank: 2)
!3825 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1478, column: 9)
!3826 = !DILocation(line: 1478, column: 21, scope: !3825, atomGroup: 1, atomRank: 1)
!3827 = !DILocation(line: 1478, column: 32, scope: !3825)
!3828 = !DILocation(line: 1478, column: 38, scope: !3825, atomGroup: 2, atomRank: 2)
!3829 = !DILocation(line: 1478, column: 21, scope: !3825, atomGroup: 2, atomRank: 1)
!3830 = !DILocation(line: 0, scope: !3798)
!3831 = !DILocation(line: 1481, column: 81, scope: !3798, atomGroup: 6, atomRank: 2)
!3832 = !DILocation(line: 1481, column: 104, scope: !3798, atomGroup: 4, atomRank: 2)
!3833 = !DILocation(line: 1481, column: 12, scope: !3786, atomGroup: 4, atomRank: 2)
!3834 = !DILocation(line: 1482, column: 14, scope: !3835, atomGroup: 7, atomRank: 2)
!3835 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1482, column: 9)
!3836 = !DILocation(line: 1482, column: 14, scope: !3835, atomGroup: 7, atomRank: 1)
!3837 = !DILocation(line: 1486, column: 15, scope: !3803, atomGroup: 10, atomRank: 2)
!3838 = !DILocation(line: 1486, column: 15, scope: !3803, atomGroup: 10, atomRank: 1)
!3839 = !DILocation(line: 1487, column: 47, scope: !3801, atomGroup: 12, atomRank: 2)
!3840 = !DILocation(line: 0, scope: !3801)
!3841 = !DILocation(line: 1487, column: 89, scope: !3801, atomGroup: 13, atomRank: 2)
!3842 = !DILocation(line: 1487, column: 112, scope: !3801, atomGroup: 11, atomRank: 2)
!3843 = !DILocation(line: 1487, column: 16, scope: !3802, atomGroup: 11, atomRank: 2)
!3844 = !DILocation(line: 1489, column: 14, scope: !3808, atomGroup: 14, atomRank: 2)
!3845 = !DILocation(line: 1489, column: 14, scope: !3808, atomGroup: 14, atomRank: 1)
!3846 = !DILocation(line: 0, scope: !3806)
!3847 = !DILocation(line: 1490, column: 63, scope: !3806, atomGroup: 16, atomRank: 2)
!3848 = !DILocation(line: 1490, column: 86, scope: !3806)
!3849 = !DILocation(line: 1491, column: 9, scope: !3807, atomGroup: 17, atomRank: 1)
!3850 = !DILocation(line: 1493, column: 26, scope: !3786)
!3851 = !DILocation(line: 1493, column: 35, scope: !3786, atomGroup: 18, atomRank: 2)
!3852 = !DILocation(line: 1495, column: 18, scope: !3813, atomGroup: 20, atomRank: 2)
!3853 = !DILocation(line: 1495, column: 18, scope: !3813, atomGroup: 20, atomRank: 1)
!3854 = !DILocation(line: 1496, column: 51, scope: !3811, atomGroup: 22, atomRank: 2)
!3855 = !DILocation(line: 0, scope: !3811)
!3856 = !DILocation(line: 1496, column: 84, scope: !3811, atomGroup: 23, atomRank: 2)
!3857 = !DILocation(line: 1496, column: 107, scope: !3811, atomGroup: 21, atomRank: 2)
!3858 = !DILocation(line: 1496, column: 16, scope: !3812, atomGroup: 21, atomRank: 2)
!3859 = !DILocation(line: 1497, column: 18, scope: !3818, atomGroup: 24, atomRank: 2)
!3860 = !DILocation(line: 1497, column: 18, scope: !3818, atomGroup: 24, atomRank: 1)
!3861 = !DILocation(line: 0, scope: !3816)
!3862 = !DILocation(line: 1498, column: 69, scope: !3816, atomGroup: 26, atomRank: 2)
!3863 = !DILocation(line: 1498, column: 92, scope: !3816)
!3864 = !DILocation(line: 0, scope: !3821)
!3865 = !DILocation(line: 1499, column: 69, scope: !3821, atomGroup: 28, atomRank: 2)
!3866 = !DILocation(line: 1499, column: 92, scope: !3821)
!3867 = !DILocation(line: 1500, column: 13, scope: !3817, atomGroup: 29, atomRank: 1)
!3868 = !DILocation(line: 1503, column: 20, scope: !3786, atomGroup: 30, atomRank: 2)
!3869 = !DILocation(line: 1503, column: 18, scope: !3786, atomGroup: 30, atomRank: 1)
!3870 = !DILocation(line: 1504, column: 11, scope: !3786)
!3871 = !DILocation(line: 1504, column: 16, scope: !3786, atomGroup: 31, atomRank: 1)
!3872 = !DILocation(line: 1505, column: 11, scope: !3786)
!3873 = !DILocation(line: 1505, column: 16, scope: !3786, atomGroup: 32, atomRank: 1)
!3874 = !DILocation(line: 1506, column: 11, scope: !3786)
!3875 = !DILocation(line: 1506, column: 16, scope: !3786, atomGroup: 33, atomRank: 1)
!3876 = !DILocation(line: 1507, column: 11, scope: !3786)
!3877 = !DILocation(line: 1507, column: 17, scope: !3786, atomGroup: 34, atomRank: 1)
!3878 = !DILocation(line: 1508, column: 11, scope: !3786)
!3879 = !DILocation(line: 1508, column: 16, scope: !3786, atomGroup: 35, atomRank: 1)
!3880 = !DILocation(line: 1509, column: 5, scope: !3786, atomGroup: 376, atomRank: 1)
!3881 = !DILocation(line: 1510, column: 15, scope: !3882)
!3882 = distinct !DILexicalBlock(scope: !3883, file: !2, line: 1509, column: 33)
!3883 = distinct !DILexicalBlock(scope: !3786, file: !2, line: 1509, column: 5)
!3884 = !DILocation(line: 1510, column: 21, scope: !3882, atomGroup: 39, atomRank: 1)
!3885 = !DILocation(line: 1511, column: 15, scope: !3882)
!3886 = !DILocation(line: 1511, column: 20, scope: !3882, atomGroup: 40, atomRank: 1)
!3887 = !DILocation(line: 1512, column: 18, scope: !3888, atomGroup: 41, atomRank: 2)
!3888 = distinct !DILexicalBlock(scope: !3882, file: !2, line: 1512, column: 13)
!3889 = !DILocation(line: 1512, column: 18, scope: !3888, atomGroup: 41, atomRank: 1)
!3890 = !DILocation(line: 1515, column: 31, scope: !3882, atomGroup: 43, atomRank: 2)
!3891 = !DILocation(line: 1515, column: 15, scope: !3882)
!3892 = !DILocation(line: 1515, column: 24, scope: !3882, atomGroup: 43, atomRank: 1)
!3893 = !DILocation(line: 1516, column: 15, scope: !3882)
!3894 = !DILocation(line: 1516, column: 20, scope: !3882, atomGroup: 44, atomRank: 1)
!3895 = !DILocation(line: 1509, column: 29, scope: !3883, atomGroup: 46, atomRank: 2)
!3896 = !DILocation(line: 1509, column: 17, scope: !3883)
!3897 = !DILocation(line: 1509, column: 19, scope: !3883, atomGroup: 37, atomRank: 1)
!3898 = !DILocation(line: 1509, column: 5, scope: !3786, atomGroup: 38, atomRank: 1)
!3899 = distinct !{!3899, !3900, !3901}
!3900 = !DILocation(line: 1509, column: 5, scope: !3786)
!3901 = !DILocation(line: 1518, column: 5, scope: !3786)
!3902 = !DILocation(line: 1519, column: 11, scope: !3786)
!3903 = !DILocation(line: 1519, column: 5, scope: !3786)
!3904 = !DILocation(line: 1519, column: 28, scope: !3786)
!3905 = !DILocation(line: 1519, column: 37, scope: !3786, atomGroup: 48, atomRank: 1)
!3906 = !DILocation(line: 1520, column: 5, scope: !3786, atomGroup: 49, atomRank: 1)
!3907 = !DILocation(line: 1521, column: 1, scope: !3786, atomGroup: 50, atomRank: 1)
!3908 = distinct !DISubprogram(name: "BtlTask_CreateChildList", scope: !2, file: !2, line: 1460, type: !3787, scopeLine: 1460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3909, keyInstructions: true)
!3909 = !{!3910, !3911, !3912}
!3910 = !DILocalVariable(name: "task", arg: 1, scope: !3908, file: !2, line: 1460, type: !3526)
!3911 = !DILocalVariable(name: "count", arg: 2, scope: !3908, file: !2, line: 1460, type: !65)
!3912 = !DILocalVariable(name: "workSize", arg: 3, scope: !3908, file: !2, line: 1460, type: !65)
!3913 = !DILocation(line: 0, scope: !3908)
!3914 = !DILocation(line: 1461, column: 26, scope: !3908, atomGroup: 2, atomRank: 3)
!3915 = !DILocation(line: 1461, column: 26, scope: !3908, atomGroup: 2, atomRank: 2)
!3916 = !DILocation(line: 1461, column: 18, scope: !3908)
!3917 = !DILocation(line: 1461, column: 24, scope: !3908, atomGroup: 2, atomRank: 1)
!3918 = !DILocation(line: 1461, column: 5, scope: !3908, atomGroup: 1, atomRank: 1)
!3919 = distinct !DISubprogram(name: "BtlTask_CreateChildListCur", scope: !2, file: !2, line: 1465, type: !3920, scopeLine: 1465, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3922, keyInstructions: true)
!3920 = !DISubroutineType(types: !3921)
!3921 = !{!3467, !65, !65}
!3922 = !{!3923, !3924}
!3923 = !DILocalVariable(name: "count", arg: 1, scope: !3919, file: !2, line: 1465, type: !65)
!3924 = !DILocalVariable(name: "workSize", arg: 2, scope: !3919, file: !2, line: 1465, type: !65)
!3925 = !DILocation(line: 0, scope: !3919)
!3926 = !DILocation(line: 1466, column: 45, scope: !3919)
!3927 = !DILocation(line: 1466, column: 26, scope: !3919, atomGroup: 1, atomRank: 3)
!3928 = !DILocation(line: 1466, column: 26, scope: !3919, atomGroup: 1, atomRank: 2)
!3929 = !DILocation(line: 1466, column: 5, scope: !3919)
!3930 = !DILocation(line: 1466, column: 18, scope: !3919)
!3931 = !DILocation(line: 1466, column: 24, scope: !3919, atomGroup: 1, atomRank: 1)
!3932 = !DILocation(line: 1467, column: 12, scope: !3919)
!3933 = !DILocation(line: 1467, column: 25, scope: !3919)
!3934 = !DILocation(line: 1467, column: 25, scope: !3919, atomGroup: 2, atomRank: 3)
!3935 = !DILocation(line: 1467, column: 12, scope: !3919, atomGroup: 2, atomRank: 2)
!3936 = !DILocation(line: 1467, column: 5, scope: !3919, atomGroup: 2, atomRank: 1)
!3937 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !2, file: !2, line: 124, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3938 = !DISubprogram(name: "BtlPool_Alloc", scope: !2, file: !2, line: 125, type: !3939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3939 = !DISubroutineType(types: !3940)
!3940 = !{!142, !33, !33}
!3941 = !DISubprogram(name: "BtlPool_Free", scope: !2, file: !2, line: 126, type: !3942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3942 = !DISubroutineType(types: !3943)
!3943 = !{null, !33, !142}
!3944 = distinct !DISubprogram(name: "BtlTaskList_DestroyRoot", scope: !2, file: !2, line: 1524, type: !221, scopeLine: 1524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!3945 = !DILocation(line: 1525, column: 25, scope: !3944)
!3946 = !DILocation(line: 1525, column: 5, scope: !3944)
!3947 = !DILocation(line: 1526, column: 18, scope: !3944, atomGroup: 1, atomRank: 1)
!3948 = !DILocation(line: 1527, column: 1, scope: !3944, atomGroup: 2, atomRank: 1)
!3949 = distinct !DISubprogram(name: "BtlTaskList_Destroy", scope: !2, file: !2, line: 1536, type: !3465, scopeLine: 1536, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3950, keyInstructions: true)
!3950 = !{!3951, !3952, !3958, !3959, !3961, !3962, !3964}
!3951 = !DILocalVariable(name: "list", arg: 1, scope: !3949, file: !2, line: 1536, type: !3467)
!3952 = !DILocalVariable(name: "__r2l16", scope: !3953, file: !2, line: 1540, type: !130)
!3953 = distinct !DILexicalBlock(scope: !3954, file: !2, line: 1540, column: 14)
!3954 = distinct !DILexicalBlock(scope: !3955, file: !2, line: 1539, column: 30)
!3955 = distinct !DILexicalBlock(scope: !3956, file: !2, line: 1539, column: 13)
!3956 = distinct !DILexicalBlock(scope: !3957, file: !2, line: 1537, column: 20)
!3957 = distinct !DILexicalBlock(scope: !3949, file: !2, line: 1537, column: 9)
!3958 = !DILocalVariable(name: "__r2l17", scope: !3953, file: !2, line: 1540, type: !33)
!3959 = !DILocalVariable(name: "__r2l18", scope: !3960, file: !2, line: 1542, type: !123)
!3960 = distinct !DILexicalBlock(scope: !3956, file: !2, line: 1542, column: 10)
!3961 = !DILocalVariable(name: "__r2l19", scope: !3960, file: !2, line: 1542, type: !33)
!3962 = !DILocalVariable(name: "__r2l20", scope: !3963, file: !2, line: 1543, type: !3467)
!3963 = distinct !DILexicalBlock(scope: !3956, file: !2, line: 1543, column: 10)
!3964 = !DILocalVariable(name: "__r2l21", scope: !3963, file: !2, line: 1543, type: !33)
!3965 = !DILocation(line: 0, scope: !3949)
!3966 = !DILocation(line: 1537, column: 14, scope: !3957, atomGroup: 1, atomRank: 2)
!3967 = !DILocation(line: 1537, column: 14, scope: !3957, atomGroup: 1, atomRank: 1)
!3968 = !DILocation(line: 1666, column: 18, scope: !3549, inlinedAt: !3969)
!3969 = distinct !DILocation(line: 1538, column: 9, scope: !3956)
!3970 = !DILocation(line: 1666, column: 23, scope: !3549, inlinedAt: !3969, atomGroup: 359, atomRank: 1)
!3971 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3969, atomGroup: 360, atomRank: 1)
!3972 = !DILocation(line: 1667, column: 22, scope: !3557, inlinedAt: !3969)
!3973 = !DILocation(line: 1667, column: 9, scope: !3557, inlinedAt: !3969)
!3974 = !DILocation(line: 1666, column: 23, scope: !3549, inlinedAt: !3969, atomGroup: 1, atomRank: 1)
!3975 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3969, atomGroup: 2, atomRank: 1)
!3976 = distinct !{!3976, !3977, !3978}
!3977 = !DILocation(line: 1666, column: 5, scope: !3549, inlinedAt: !3969)
!3978 = !DILocation(line: 1668, column: 5, scope: !3549, inlinedAt: !3969)
!3979 = !DILocation(line: 1539, column: 19, scope: !3955)
!3980 = !DILocation(line: 1539, column: 24, scope: !3955, atomGroup: 2, atomRank: 2)
!3981 = !DILocation(line: 1539, column: 24, scope: !3955, atomGroup: 2, atomRank: 1)
!3982 = !DILocation(line: 0, scope: !3953)
!3983 = !DILocation(line: 1540, column: 75, scope: !3953, atomGroup: 4, atomRank: 2)
!3984 = !DILocation(line: 1540, column: 120, scope: !3953)
!3985 = !DILocation(line: 1540, column: 98, scope: !3953)
!3986 = !DILocation(line: 1541, column: 9, scope: !3954)
!3987 = !DILocation(line: 1542, column: 41, scope: !3960)
!3988 = !DILocation(line: 1542, column: 41, scope: !3960, atomGroup: 5, atomRank: 2)
!3989 = !DILocation(line: 0, scope: !3960)
!3990 = !DILocation(line: 1542, column: 72, scope: !3960, atomGroup: 6, atomRank: 2)
!3991 = !DILocation(line: 1542, column: 117, scope: !3960)
!3992 = !DILocation(line: 1542, column: 95, scope: !3960)
!3993 = !DILocation(line: 0, scope: !3963)
!3994 = !DILocation(line: 1543, column: 65, scope: !3963, atomGroup: 8, atomRank: 2)
!3995 = !DILocation(line: 1543, column: 88, scope: !3963)
!3996 = !DILocation(line: 1544, column: 5, scope: !3956)
!3997 = !DILocation(line: 1545, column: 1, scope: !3949, atomGroup: 9, atomRank: 1)
!3998 = distinct !DISubprogram(name: "BtlTask_DestroyChildList", scope: !2, file: !2, line: 1530, type: !3524, scopeLine: 1530, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !3999, keyInstructions: true)
!3999 = !{!4000}
!4000 = !DILocalVariable(name: "task", arg: 1, scope: !3998, file: !2, line: 1530, type: !3526)
!4001 = !DILocation(line: 0, scope: !3998)
!4002 = !DILocation(line: 1531, column: 31, scope: !3998)
!4003 = !DILocation(line: 1531, column: 25, scope: !3998)
!4004 = !DILocation(line: 1531, column: 5, scope: !3998)
!4005 = !DILocation(line: 1532, column: 17, scope: !3998, atomGroup: 1, atomRank: 1)
!4006 = !DILocation(line: 1533, column: 1, scope: !3998, atomGroup: 2, atomRank: 1)
!4007 = !DILocation(line: 0, scope: !3549)
!4008 = !DILocation(line: 1666, column: 18, scope: !3549)
!4009 = !DILocation(line: 1666, column: 23, scope: !3549, atomGroup: 361, atomRank: 1)
!4010 = !DILocation(line: 1666, column: 5, scope: !3549, atomGroup: 362, atomRank: 1)
!4011 = !DILocation(line: 1667, column: 22, scope: !3557)
!4012 = !DILocation(line: 1667, column: 9, scope: !3557)
!4013 = !DILocation(line: 1666, column: 23, scope: !3549, atomGroup: 1, atomRank: 1)
!4014 = !DILocation(line: 1666, column: 5, scope: !3549, atomGroup: 2, atomRank: 1)
!4015 = distinct !{!4015, !4016, !4017}
!4016 = !DILocation(line: 1666, column: 5, scope: !3549)
!4017 = !DILocation(line: 1668, column: 5, scope: !3549)
!4018 = !DILocation(line: 1669, column: 1, scope: !3549, atomGroup: 3, atomRank: 1)
!4019 = distinct !DISubprogram(name: "BtlTaskList_AddFirst", scope: !2, file: !2, line: 1548, type: !4020, scopeLine: 1548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4023, keyInstructions: true)
!4020 = !DISubroutineType(types: !4021)
!4021 = !{!3526, !3467, !4022, !142}
!4022 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!4023 = !{!4024, !4025, !4026, !4027}
!4024 = !DILocalVariable(name: "list", arg: 1, scope: !4019, file: !2, line: 1548, type: !3467)
!4025 = !DILocalVariable(name: "cls", arg: 2, scope: !4019, file: !2, line: 1548, type: !4022)
!4026 = !DILocalVariable(name: "arg", arg: 3, scope: !4019, file: !2, line: 1548, type: !142)
!4027 = !DILocalVariable(name: "task", scope: !4019, file: !2, line: 1549, type: !123)
!4028 = !DILocation(line: 0, scope: !4019)
!4029 = !DILocation(line: 1549, column: 43, scope: !4019)
!4030 = !DILocation(line: 1549, column: 43, scope: !4019, atomGroup: 1, atomRank: 2)
!4031 = !DILocation(line: 1551, column: 11, scope: !4019)
!4032 = !DILocation(line: 1551, column: 16, scope: !4019, atomGroup: 2, atomRank: 1)
!4033 = !DILocation(line: 1552, column: 11, scope: !4019)
!4034 = !DILocation(line: 1552, column: 16, scope: !4019, atomGroup: 3, atomRank: 1)
!4035 = !DILocation(line: 1553, column: 11, scope: !4019)
!4036 = !DILocation(line: 1553, column: 16, scope: !4019, atomGroup: 4, atomRank: 1)
!4037 = !DILocation(line: 1554, column: 11, scope: !4019)
!4038 = !DILocation(line: 1554, column: 16, scope: !4019, atomGroup: 5, atomRank: 1)
!4039 = !DILocation(line: 1555, column: 24, scope: !4019)
!4040 = !DILocation(line: 1555, column: 24, scope: !4019, atomGroup: 6, atomRank: 2)
!4041 = !DILocation(line: 1555, column: 16, scope: !4019, atomGroup: 6, atomRank: 1)
!4042 = !DILocation(line: 1556, column: 20, scope: !4019, atomGroup: 7, atomRank: 1)
!4043 = !DILocation(line: 1557, column: 18, scope: !4019)
!4044 = !DILocalVariable(name: "task", arg: 1, scope: !4045, file: !2, line: 1648, type: !3526)
!4045 = distinct !DISubprogram(name: "BtlTask_Init", scope: !2, file: !2, line: 1648, type: !4046, scopeLine: 1648, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4048, keyInstructions: true)
!4046 = !DISubroutineType(types: !4047)
!4047 = !{null, !3526, !4022, !142}
!4048 = !{!4044, !4049, !4050}
!4049 = !DILocalVariable(name: "cls", arg: 2, scope: !4045, file: !2, line: 1648, type: !4022)
!4050 = !DILocalVariable(name: "arg", arg: 3, scope: !4045, file: !2, line: 1648, type: !142)
!4051 = !DILocation(line: 0, scope: !4045, inlinedAt: !4052)
!4052 = distinct !DILocation(line: 1557, column: 5, scope: !4019)
!4053 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4052, atomGroup: 1, atomRank: 1)
!4054 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4052)
!4055 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4052)
!4056 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4052, atomGroup: 2, atomRank: 1)
!4057 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4052)
!4058 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4052, atomGroup: 3, atomRank: 1)
!4059 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4052)
!4060 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4052, atomGroup: 4, atomRank: 1)
!4061 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4052, atomGroup: 5, atomRank: 2)
!4062 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4052)
!4063 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4052, atomGroup: 5, atomRank: 1)
!4064 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4052)
!4065 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4052, atomGroup: 6, atomRank: 1)
!4066 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4052)
!4067 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4052, atomGroup: 7, atomRank: 1)
!4068 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4052)
!4069 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4052, atomGroup: 8, atomRank: 1)
!4070 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4052)
!4071 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4052, atomGroup: 9, atomRank: 1)
!4072 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4052)
!4073 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4052, atomGroup: 12, atomRank: 1)
!4074 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4052)
!4075 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4052, atomGroup: 11, atomRank: 1)
!4076 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4052, atomGroup: 10, atomRank: 1)
!4077 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4052)
!4078 = distinct !DILexicalBlock(scope: !4045, file: !2, line: 1659, column: 9)
!4079 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4052, atomGroup: 13, atomRank: 2)
!4080 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4052, atomGroup: 13, atomRank: 1)
!4081 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4052)
!4082 = distinct !DILexicalBlock(scope: !4078, file: !2, line: 1659, column: 25)
!4083 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4052)
!4084 = !DILocation(line: 1558, column: 5, scope: !4019, atomGroup: 9, atomRank: 1)
!4085 = !DILocation(line: 0, scope: !4045)
!4086 = !DILocation(line: 1649, column: 16, scope: !4045, atomGroup: 1, atomRank: 1)
!4087 = !DILocation(line: 1650, column: 11, scope: !4045)
!4088 = !DILocation(line: 1650, column: 15, scope: !4045)
!4089 = !DILocation(line: 1650, column: 17, scope: !4045, atomGroup: 2, atomRank: 1)
!4090 = !DILocation(line: 1651, column: 11, scope: !4045)
!4091 = !DILocation(line: 1651, column: 15, scope: !4045, atomGroup: 3, atomRank: 1)
!4092 = !DILocation(line: 1652, column: 11, scope: !4045)
!4093 = !DILocation(line: 1652, column: 17, scope: !4045, atomGroup: 4, atomRank: 1)
!4094 = !DILocation(line: 1653, column: 17, scope: !4045, atomGroup: 5, atomRank: 2)
!4095 = !DILocation(line: 1653, column: 11, scope: !4045)
!4096 = !DILocation(line: 1653, column: 15, scope: !4045, atomGroup: 5, atomRank: 1)
!4097 = !DILocation(line: 1654, column: 11, scope: !4045)
!4098 = !DILocation(line: 1654, column: 15, scope: !4045, atomGroup: 6, atomRank: 1)
!4099 = !DILocation(line: 1655, column: 11, scope: !4045)
!4100 = !DILocation(line: 1655, column: 16, scope: !4045, atomGroup: 7, atomRank: 1)
!4101 = !DILocation(line: 1656, column: 11, scope: !4045)
!4102 = !DILocation(line: 1656, column: 16, scope: !4045, atomGroup: 8, atomRank: 1)
!4103 = !DILocation(line: 1657, column: 11, scope: !4045)
!4104 = !DILocation(line: 1657, column: 16, scope: !4045, atomGroup: 9, atomRank: 1)
!4105 = !DILocation(line: 1658, column: 43, scope: !4045)
!4106 = !DILocation(line: 1658, column: 45, scope: !4045, atomGroup: 12, atomRank: 1)
!4107 = !DILocation(line: 1658, column: 29, scope: !4045)
!4108 = !DILocation(line: 1658, column: 31, scope: !4045, atomGroup: 11, atomRank: 1)
!4109 = !DILocation(line: 1658, column: 17, scope: !4045, atomGroup: 10, atomRank: 1)
!4110 = !DILocation(line: 1659, column: 14, scope: !4078)
!4111 = !DILocation(line: 1659, column: 19, scope: !4078, atomGroup: 13, atomRank: 2)
!4112 = !DILocation(line: 1659, column: 19, scope: !4078, atomGroup: 13, atomRank: 1)
!4113 = !DILocation(line: 1660, column: 9, scope: !4082)
!4114 = !DILocation(line: 1661, column: 5, scope: !4082)
!4115 = !DILocation(line: 1662, column: 1, scope: !4045, atomGroup: 14, atomRank: 1)
!4116 = distinct !DISubprogram(name: "BtlTaskList_AddHead", scope: !2, file: !2, line: 1562, type: !4020, scopeLine: 1562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4117, keyInstructions: true)
!4117 = !{!4118, !4119, !4120, !4121}
!4118 = !DILocalVariable(name: "list", arg: 1, scope: !4116, file: !2, line: 1562, type: !3467)
!4119 = !DILocalVariable(name: "cls", arg: 2, scope: !4116, file: !2, line: 1562, type: !4022)
!4120 = !DILocalVariable(name: "arg", arg: 3, scope: !4116, file: !2, line: 1562, type: !142)
!4121 = !DILocalVariable(name: "task", scope: !4116, file: !2, line: 1563, type: !123)
!4122 = !DILocation(line: 0, scope: !4116)
!4123 = !DILocation(line: 1565, column: 15, scope: !4124)
!4124 = distinct !DILexicalBlock(scope: !4116, file: !2, line: 1565, column: 9)
!4125 = !DILocation(line: 1565, column: 20, scope: !4124, atomGroup: 1, atomRank: 2)
!4126 = !DILocation(line: 1565, column: 20, scope: !4124, atomGroup: 1, atomRank: 1)
!4127 = !DILocation(line: 0, scope: !4019, inlinedAt: !4128)
!4128 = distinct !DILocation(line: 1566, column: 16, scope: !4129)
!4129 = distinct !DILexicalBlock(scope: !4124, file: !2, line: 1565, column: 26)
!4130 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4128)
!4131 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4128, atomGroup: 1, atomRank: 2)
!4132 = !DILocation(line: 1551, column: 11, scope: !4019, inlinedAt: !4128)
!4133 = !DILocation(line: 1551, column: 16, scope: !4019, inlinedAt: !4128, atomGroup: 2, atomRank: 1)
!4134 = !DILocation(line: 1552, column: 16, scope: !4019, inlinedAt: !4128, atomGroup: 3, atomRank: 1)
!4135 = !DILocation(line: 1553, column: 11, scope: !4019, inlinedAt: !4128)
!4136 = !DILocation(line: 1553, column: 16, scope: !4019, inlinedAt: !4128, atomGroup: 4, atomRank: 1)
!4137 = !DILocation(line: 1554, column: 11, scope: !4019, inlinedAt: !4128)
!4138 = !DILocation(line: 1554, column: 16, scope: !4019, inlinedAt: !4128, atomGroup: 5, atomRank: 1)
!4139 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4128)
!4140 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4128, atomGroup: 6, atomRank: 2)
!4141 = !DILocation(line: 1555, column: 16, scope: !4019, inlinedAt: !4128, atomGroup: 6, atomRank: 1)
!4142 = !DILocation(line: 1556, column: 20, scope: !4019, inlinedAt: !4128, atomGroup: 7, atomRank: 1)
!4143 = !DILocation(line: 1557, column: 18, scope: !4019, inlinedAt: !4128)
!4144 = !DILocation(line: 0, scope: !4045, inlinedAt: !4145)
!4145 = distinct !DILocation(line: 1557, column: 5, scope: !4019, inlinedAt: !4128)
!4146 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4145, atomGroup: 1, atomRank: 1)
!4147 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4145)
!4148 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4145)
!4149 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4145, atomGroup: 2, atomRank: 1)
!4150 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4145)
!4151 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4145, atomGroup: 3, atomRank: 1)
!4152 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4145)
!4153 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4145, atomGroup: 4, atomRank: 1)
!4154 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4145, atomGroup: 5, atomRank: 2)
!4155 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4145)
!4156 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4145, atomGroup: 5, atomRank: 1)
!4157 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4145)
!4158 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4145, atomGroup: 6, atomRank: 1)
!4159 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4145)
!4160 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4145, atomGroup: 7, atomRank: 1)
!4161 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4145)
!4162 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4145, atomGroup: 8, atomRank: 1)
!4163 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4145)
!4164 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4145, atomGroup: 9, atomRank: 1)
!4165 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4145)
!4166 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4145, atomGroup: 12, atomRank: 1)
!4167 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4145)
!4168 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4145, atomGroup: 11, atomRank: 1)
!4169 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4145, atomGroup: 10, atomRank: 1)
!4170 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4145)
!4171 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4145, atomGroup: 13, atomRank: 2)
!4172 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4145, atomGroup: 13, atomRank: 1)
!4173 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4145)
!4174 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4145)
!4175 = !DILocation(line: 1568, column: 34, scope: !4176)
!4176 = distinct !DILexicalBlock(scope: !4124, file: !2, line: 1567, column: 12)
!4177 = !DILocation(line: 1568, column: 16, scope: !4176, atomGroup: 3, atomRank: 3)
!4178 = !DILocation(line: 1570, column: 5, scope: !4116, atomGroup: 5, atomRank: 1)
!4179 = distinct !DISubprogram(name: "BtlTask_AddBefore", scope: !2, file: !2, line: 1623, type: !4180, scopeLine: 1623, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4182, keyInstructions: true)
!4180 = !DISubroutineType(types: !4181)
!4181 = !{!3526, !3526, !4022, !142}
!4182 = !{!4183, !4184, !4185, !4186, !4187}
!4183 = !DILocalVariable(name: "task", arg: 1, scope: !4179, file: !2, line: 1623, type: !3526)
!4184 = !DILocalVariable(name: "cls", arg: 2, scope: !4179, file: !2, line: 1623, type: !4022)
!4185 = !DILocalVariable(name: "arg", arg: 3, scope: !4179, file: !2, line: 1623, type: !142)
!4186 = !DILocalVariable(name: "list", scope: !4179, file: !2, line: 1624, type: !3530)
!4187 = !DILocalVariable(name: "add", scope: !4179, file: !2, line: 1625, type: !123)
!4188 = !DILocation(line: 0, scope: !4179)
!4189 = !DILocation(line: 1624, column: 47, scope: !4179)
!4190 = !DILocation(line: 1624, column: 47, scope: !4179, atomGroup: 1, atomRank: 2)
!4191 = !DILocation(line: 1625, column: 42, scope: !4179)
!4192 = !DILocation(line: 1625, column: 42, scope: !4179, atomGroup: 2, atomRank: 2)
!4193 = !DILocation(line: 1627, column: 13, scope: !4194, atomGroup: 3, atomRank: 2)
!4194 = distinct !DILexicalBlock(scope: !4179, file: !2, line: 1627, column: 9)
!4195 = !DILocation(line: 1627, column: 13, scope: !4194, atomGroup: 3, atomRank: 1)
!4196 = !DILocation(line: 1630, column: 15, scope: !4197)
!4197 = distinct !DILexicalBlock(scope: !4179, file: !2, line: 1630, column: 9)
!4198 = !DILocation(line: 1630, column: 20, scope: !4197, atomGroup: 5, atomRank: 2)
!4199 = !DILocation(line: 1630, column: 20, scope: !4197, atomGroup: 5, atomRank: 1)
!4200 = !DILocation(line: 1631, column: 37, scope: !4201)
!4201 = distinct !DILexicalBlock(scope: !4197, file: !2, line: 1630, column: 26)
!4202 = !DILocation(line: 0, scope: !4019, inlinedAt: !4203)
!4203 = distinct !DILocation(line: 1631, column: 16, scope: !4201)
!4204 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4203)
!4205 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4203, atomGroup: 1, atomRank: 2)
!4206 = !DILocation(line: 1551, column: 11, scope: !4019, inlinedAt: !4203)
!4207 = !DILocation(line: 1551, column: 16, scope: !4019, inlinedAt: !4203, atomGroup: 2, atomRank: 1)
!4208 = !DILocation(line: 1552, column: 11, scope: !4019, inlinedAt: !4203)
!4209 = !DILocation(line: 1552, column: 16, scope: !4019, inlinedAt: !4203, atomGroup: 3, atomRank: 1)
!4210 = !DILocation(line: 1553, column: 11, scope: !4019, inlinedAt: !4203)
!4211 = !DILocation(line: 1553, column: 16, scope: !4019, inlinedAt: !4203, atomGroup: 4, atomRank: 1)
!4212 = !DILocation(line: 1554, column: 11, scope: !4019, inlinedAt: !4203)
!4213 = !DILocation(line: 1554, column: 16, scope: !4019, inlinedAt: !4203, atomGroup: 5, atomRank: 1)
!4214 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4203)
!4215 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4203, atomGroup: 6, atomRank: 2)
!4216 = !DILocation(line: 1555, column: 16, scope: !4019, inlinedAt: !4203, atomGroup: 6, atomRank: 1)
!4217 = !DILocation(line: 1556, column: 20, scope: !4019, inlinedAt: !4203, atomGroup: 7, atomRank: 1)
!4218 = !DILocation(line: 1557, column: 18, scope: !4019, inlinedAt: !4203)
!4219 = !DILocation(line: 0, scope: !4045, inlinedAt: !4220)
!4220 = distinct !DILocation(line: 1557, column: 5, scope: !4019, inlinedAt: !4203)
!4221 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4220, atomGroup: 1, atomRank: 1)
!4222 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4220)
!4223 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4220)
!4224 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4220, atomGroup: 2, atomRank: 1)
!4225 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4220)
!4226 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4220, atomGroup: 3, atomRank: 1)
!4227 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4220)
!4228 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4220, atomGroup: 4, atomRank: 1)
!4229 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4220, atomGroup: 5, atomRank: 2)
!4230 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4220)
!4231 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4220, atomGroup: 5, atomRank: 1)
!4232 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4220)
!4233 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4220, atomGroup: 6, atomRank: 1)
!4234 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4220)
!4235 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4220, atomGroup: 7, atomRank: 1)
!4236 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4220)
!4237 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4220, atomGroup: 8, atomRank: 1)
!4238 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4220)
!4239 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4220, atomGroup: 9, atomRank: 1)
!4240 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4220)
!4241 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4220, atomGroup: 12, atomRank: 1)
!4242 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4220)
!4243 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4220, atomGroup: 11, atomRank: 1)
!4244 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4220, atomGroup: 10, atomRank: 1)
!4245 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4220)
!4246 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4220, atomGroup: 13, atomRank: 2)
!4247 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4220, atomGroup: 13, atomRank: 1)
!4248 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4220)
!4249 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4220)
!4250 = !DILocation(line: 1633, column: 17, scope: !4179, atomGroup: 7, atomRank: 2)
!4251 = !DILocation(line: 1633, column: 10, scope: !4179)
!4252 = !DILocation(line: 1633, column: 15, scope: !4179, atomGroup: 7, atomRank: 1)
!4253 = !DILocation(line: 1634, column: 23, scope: !4179)
!4254 = !DILocation(line: 1634, column: 23, scope: !4179, atomGroup: 8, atomRank: 2)
!4255 = !DILocation(line: 1634, column: 10, scope: !4179)
!4256 = !DILocation(line: 1634, column: 15, scope: !4179, atomGroup: 8, atomRank: 1)
!4257 = !DILocation(line: 1635, column: 23, scope: !4258)
!4258 = distinct !DILexicalBlock(scope: !4179, file: !2, line: 1635, column: 9)
!4259 = !DILocation(line: 1635, column: 17, scope: !4258)
!4260 = !DILocation(line: 1635, column: 14, scope: !4258, atomGroup: 9, atomRank: 2)
!4261 = !DILocation(line: 1635, column: 14, scope: !4258, atomGroup: 9, atomRank: 1)
!4262 = !DILocation(line: 1636, column: 20, scope: !4263, atomGroup: 10, atomRank: 1)
!4263 = distinct !DILexicalBlock(scope: !4258, file: !2, line: 1635, column: 29)
!4264 = !DILocation(line: 1637, column: 5, scope: !4263)
!4265 = !DILocation(line: 1638, column: 21, scope: !4266)
!4266 = distinct !DILexicalBlock(scope: !4258, file: !2, line: 1637, column: 12)
!4267 = !DILocation(line: 1638, column: 26, scope: !4266, atomGroup: 11, atomRank: 1)
!4268 = !DILocation(line: 1640, column: 16, scope: !4179, atomGroup: 12, atomRank: 1)
!4269 = !DILocation(line: 1641, column: 23, scope: !4179)
!4270 = !DILocation(line: 1641, column: 23, scope: !4179, atomGroup: 13, atomRank: 2)
!4271 = !DILocation(line: 1641, column: 16, scope: !4179, atomGroup: 13, atomRank: 1)
!4272 = !DILocation(line: 1642, column: 19, scope: !4179, atomGroup: 14, atomRank: 1)
!4273 = !DILocation(line: 1643, column: 18, scope: !4179)
!4274 = !DILocation(line: 0, scope: !4045, inlinedAt: !4275)
!4275 = distinct !DILocation(line: 1643, column: 5, scope: !4179)
!4276 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4275, atomGroup: 1, atomRank: 1)
!4277 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4275)
!4278 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4275)
!4279 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4275, atomGroup: 2, atomRank: 1)
!4280 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4275)
!4281 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4275, atomGroup: 3, atomRank: 1)
!4282 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4275)
!4283 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4275, atomGroup: 4, atomRank: 1)
!4284 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4275, atomGroup: 5, atomRank: 2)
!4285 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4275)
!4286 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4275, atomGroup: 5, atomRank: 1)
!4287 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4275)
!4288 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4275, atomGroup: 6, atomRank: 1)
!4289 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4275)
!4290 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4275, atomGroup: 7, atomRank: 1)
!4291 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4275)
!4292 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4275, atomGroup: 8, atomRank: 1)
!4293 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4275)
!4294 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4275, atomGroup: 9, atomRank: 1)
!4295 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4275)
!4296 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4275, atomGroup: 12, atomRank: 1)
!4297 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4275)
!4298 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4275, atomGroup: 11, atomRank: 1)
!4299 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4275, atomGroup: 10, atomRank: 1)
!4300 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4275)
!4301 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4275, atomGroup: 13, atomRank: 2)
!4302 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4275, atomGroup: 13, atomRank: 1)
!4303 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4275)
!4304 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4275)
!4305 = !DILocation(line: 1645, column: 1, scope: !4179, atomGroup: 16, atomRank: 1)
!4306 = distinct !DISubprogram(name: "BtlTaskList_AddTail", scope: !2, file: !2, line: 1574, type: !4020, scopeLine: 1574, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4307, keyInstructions: true)
!4307 = !{!4308, !4309, !4310, !4311}
!4308 = !DILocalVariable(name: "list", arg: 1, scope: !4306, file: !2, line: 1574, type: !3467)
!4309 = !DILocalVariable(name: "cls", arg: 2, scope: !4306, file: !2, line: 1574, type: !4022)
!4310 = !DILocalVariable(name: "arg", arg: 3, scope: !4306, file: !2, line: 1574, type: !142)
!4311 = !DILocalVariable(name: "task", scope: !4306, file: !2, line: 1575, type: !123)
!4312 = !DILocation(line: 0, scope: !4306)
!4313 = !DILocation(line: 1577, column: 15, scope: !4314)
!4314 = distinct !DILexicalBlock(scope: !4306, file: !2, line: 1577, column: 9)
!4315 = !DILocation(line: 1577, column: 20, scope: !4314, atomGroup: 1, atomRank: 2)
!4316 = !DILocation(line: 1577, column: 20, scope: !4314, atomGroup: 1, atomRank: 1)
!4317 = !DILocation(line: 0, scope: !4019, inlinedAt: !4318)
!4318 = distinct !DILocation(line: 1578, column: 16, scope: !4319)
!4319 = distinct !DILexicalBlock(scope: !4314, file: !2, line: 1577, column: 26)
!4320 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4318)
!4321 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4318, atomGroup: 1, atomRank: 2)
!4322 = !DILocation(line: 1551, column: 16, scope: !4019, inlinedAt: !4318, atomGroup: 2, atomRank: 1)
!4323 = !DILocation(line: 1552, column: 11, scope: !4019, inlinedAt: !4318)
!4324 = !DILocation(line: 1552, column: 16, scope: !4019, inlinedAt: !4318, atomGroup: 3, atomRank: 1)
!4325 = !DILocation(line: 1553, column: 11, scope: !4019, inlinedAt: !4318)
!4326 = !DILocation(line: 1553, column: 16, scope: !4019, inlinedAt: !4318, atomGroup: 4, atomRank: 1)
!4327 = !DILocation(line: 1554, column: 11, scope: !4019, inlinedAt: !4318)
!4328 = !DILocation(line: 1554, column: 16, scope: !4019, inlinedAt: !4318, atomGroup: 5, atomRank: 1)
!4329 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4318)
!4330 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4318, atomGroup: 6, atomRank: 2)
!4331 = !DILocation(line: 1555, column: 16, scope: !4019, inlinedAt: !4318, atomGroup: 6, atomRank: 1)
!4332 = !DILocation(line: 1556, column: 20, scope: !4019, inlinedAt: !4318, atomGroup: 7, atomRank: 1)
!4333 = !DILocation(line: 1557, column: 18, scope: !4019, inlinedAt: !4318)
!4334 = !DILocation(line: 0, scope: !4045, inlinedAt: !4335)
!4335 = distinct !DILocation(line: 1557, column: 5, scope: !4019, inlinedAt: !4318)
!4336 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4335, atomGroup: 1, atomRank: 1)
!4337 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4335)
!4338 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4335)
!4339 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4335, atomGroup: 2, atomRank: 1)
!4340 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4335)
!4341 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4335, atomGroup: 3, atomRank: 1)
!4342 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4335)
!4343 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4335, atomGroup: 4, atomRank: 1)
!4344 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4335, atomGroup: 5, atomRank: 2)
!4345 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4335)
!4346 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4335, atomGroup: 5, atomRank: 1)
!4347 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4335)
!4348 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4335, atomGroup: 6, atomRank: 1)
!4349 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4335)
!4350 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4335, atomGroup: 7, atomRank: 1)
!4351 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4335)
!4352 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4335, atomGroup: 8, atomRank: 1)
!4353 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4335)
!4354 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4335, atomGroup: 9, atomRank: 1)
!4355 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4335)
!4356 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4335, atomGroup: 12, atomRank: 1)
!4357 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4335)
!4358 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4335, atomGroup: 11, atomRank: 1)
!4359 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4335, atomGroup: 10, atomRank: 1)
!4360 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4335)
!4361 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4335, atomGroup: 13, atomRank: 2)
!4362 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4335, atomGroup: 13, atomRank: 1)
!4363 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4335)
!4364 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4335)
!4365 = !DILocation(line: 1580, column: 33, scope: !4366)
!4366 = distinct !DILexicalBlock(scope: !4314, file: !2, line: 1579, column: 12)
!4367 = !DILocation(line: 1580, column: 16, scope: !4366, atomGroup: 3, atomRank: 3)
!4368 = !DILocation(line: 1582, column: 5, scope: !4306, atomGroup: 5, atomRank: 1)
!4369 = distinct !DISubprogram(name: "BtlTask_AddAfter", scope: !2, file: !2, line: 1591, type: !4180, scopeLine: 1591, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4370, keyInstructions: true)
!4370 = !{!4371, !4372, !4373, !4374, !4375, !4376}
!4371 = !DILocalVariable(name: "task", arg: 1, scope: !4369, file: !2, line: 1591, type: !3526)
!4372 = !DILocalVariable(name: "cls", arg: 2, scope: !4369, file: !2, line: 1591, type: !4022)
!4373 = !DILocalVariable(name: "arg", arg: 3, scope: !4369, file: !2, line: 1591, type: !142)
!4374 = !DILocalVariable(name: "list", scope: !4369, file: !2, line: 1592, type: !3530)
!4375 = !DILocalVariable(name: "add", scope: !4369, file: !2, line: 1593, type: !123)
!4376 = !DILocalVariable(name: "next", scope: !4369, file: !2, line: 1594, type: !123)
!4377 = !DILocation(line: 0, scope: !4369)
!4378 = !DILocation(line: 1592, column: 47, scope: !4369)
!4379 = !DILocation(line: 1592, column: 47, scope: !4369, atomGroup: 1, atomRank: 2)
!4380 = !DILocation(line: 1593, column: 42, scope: !4369)
!4381 = !DILocation(line: 1593, column: 42, scope: !4369, atomGroup: 2, atomRank: 2)
!4382 = !DILocation(line: 1596, column: 13, scope: !4383, atomGroup: 3, atomRank: 2)
!4383 = distinct !DILexicalBlock(scope: !4369, file: !2, line: 1596, column: 9)
!4384 = !DILocation(line: 1596, column: 13, scope: !4383, atomGroup: 3, atomRank: 1)
!4385 = !DILocation(line: 1599, column: 15, scope: !4386)
!4386 = distinct !DILexicalBlock(scope: !4369, file: !2, line: 1599, column: 9)
!4387 = !DILocation(line: 1599, column: 20, scope: !4386, atomGroup: 5, atomRank: 2)
!4388 = !DILocation(line: 1599, column: 20, scope: !4386, atomGroup: 5, atomRank: 1)
!4389 = !DILocation(line: 1600, column: 37, scope: !4390)
!4390 = distinct !DILexicalBlock(scope: !4386, file: !2, line: 1599, column: 26)
!4391 = !DILocation(line: 0, scope: !4019, inlinedAt: !4392)
!4392 = distinct !DILocation(line: 1600, column: 16, scope: !4390)
!4393 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4392)
!4394 = !DILocation(line: 1549, column: 43, scope: !4019, inlinedAt: !4392, atomGroup: 1, atomRank: 2)
!4395 = !DILocation(line: 1551, column: 11, scope: !4019, inlinedAt: !4392)
!4396 = !DILocation(line: 1551, column: 16, scope: !4019, inlinedAt: !4392, atomGroup: 2, atomRank: 1)
!4397 = !DILocation(line: 1552, column: 11, scope: !4019, inlinedAt: !4392)
!4398 = !DILocation(line: 1552, column: 16, scope: !4019, inlinedAt: !4392, atomGroup: 3, atomRank: 1)
!4399 = !DILocation(line: 1553, column: 11, scope: !4019, inlinedAt: !4392)
!4400 = !DILocation(line: 1553, column: 16, scope: !4019, inlinedAt: !4392, atomGroup: 4, atomRank: 1)
!4401 = !DILocation(line: 1554, column: 11, scope: !4019, inlinedAt: !4392)
!4402 = !DILocation(line: 1554, column: 16, scope: !4019, inlinedAt: !4392, atomGroup: 5, atomRank: 1)
!4403 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4392)
!4404 = !DILocation(line: 1555, column: 24, scope: !4019, inlinedAt: !4392, atomGroup: 6, atomRank: 2)
!4405 = !DILocation(line: 1555, column: 16, scope: !4019, inlinedAt: !4392, atomGroup: 6, atomRank: 1)
!4406 = !DILocation(line: 1556, column: 20, scope: !4019, inlinedAt: !4392, atomGroup: 7, atomRank: 1)
!4407 = !DILocation(line: 1557, column: 18, scope: !4019, inlinedAt: !4392)
!4408 = !DILocation(line: 0, scope: !4045, inlinedAt: !4409)
!4409 = distinct !DILocation(line: 1557, column: 5, scope: !4019, inlinedAt: !4392)
!4410 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4409, atomGroup: 1, atomRank: 1)
!4411 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4409)
!4412 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4409)
!4413 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4409, atomGroup: 2, atomRank: 1)
!4414 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4409)
!4415 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4409, atomGroup: 3, atomRank: 1)
!4416 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4409)
!4417 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4409, atomGroup: 4, atomRank: 1)
!4418 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4409, atomGroup: 5, atomRank: 2)
!4419 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4409)
!4420 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4409, atomGroup: 5, atomRank: 1)
!4421 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4409)
!4422 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4409, atomGroup: 6, atomRank: 1)
!4423 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4409)
!4424 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4409, atomGroup: 7, atomRank: 1)
!4425 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4409)
!4426 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4409, atomGroup: 8, atomRank: 1)
!4427 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4409)
!4428 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4409, atomGroup: 9, atomRank: 1)
!4429 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4409)
!4430 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4409, atomGroup: 12, atomRank: 1)
!4431 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4409)
!4432 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4409, atomGroup: 11, atomRank: 1)
!4433 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4409, atomGroup: 10, atomRank: 1)
!4434 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4409)
!4435 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4409, atomGroup: 13, atomRank: 2)
!4436 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4409, atomGroup: 13, atomRank: 1)
!4437 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4409)
!4438 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4409)
!4439 = !DILocation(line: 1602, column: 18, scope: !4369)
!4440 = !DILocation(line: 1602, column: 18, scope: !4369, atomGroup: 7, atomRank: 2)
!4441 = !DILocation(line: 1603, column: 17, scope: !4369, atomGroup: 8, atomRank: 2)
!4442 = !DILocation(line: 1603, column: 10, scope: !4369)
!4443 = !DILocation(line: 1603, column: 15, scope: !4369, atomGroup: 8, atomRank: 1)
!4444 = !DILocation(line: 1604, column: 10, scope: !4369)
!4445 = !DILocation(line: 1604, column: 15, scope: !4369, atomGroup: 9, atomRank: 1)
!4446 = !DILocation(line: 1605, column: 23, scope: !4447)
!4447 = distinct !DILexicalBlock(scope: !4369, file: !2, line: 1605, column: 9)
!4448 = !DILocation(line: 1605, column: 17, scope: !4447)
!4449 = !DILocation(line: 1605, column: 14, scope: !4447, atomGroup: 10, atomRank: 2)
!4450 = !DILocation(line: 1605, column: 14, scope: !4447, atomGroup: 10, atomRank: 1)
!4451 = !DILocation(line: 1606, column: 20, scope: !4452, atomGroup: 11, atomRank: 1)
!4452 = distinct !DILexicalBlock(scope: !4447, file: !2, line: 1605, column: 29)
!4453 = !DILocation(line: 1607, column: 5, scope: !4452)
!4454 = !DILocation(line: 1608, column: 15, scope: !4455)
!4455 = distinct !DILexicalBlock(scope: !4447, file: !2, line: 1607, column: 12)
!4456 = !DILocation(line: 1608, column: 21, scope: !4455)
!4457 = !DILocation(line: 1608, column: 26, scope: !4455, atomGroup: 12, atomRank: 1)
!4458 = !DILocation(line: 1610, column: 16, scope: !4369, atomGroup: 13, atomRank: 1)
!4459 = !DILocation(line: 1611, column: 23, scope: !4369)
!4460 = !DILocation(line: 1611, column: 23, scope: !4369, atomGroup: 14, atomRank: 2)
!4461 = !DILocation(line: 1611, column: 16, scope: !4369, atomGroup: 14, atomRank: 1)
!4462 = !DILocation(line: 1612, column: 19, scope: !4369, atomGroup: 15, atomRank: 1)
!4463 = !DILocation(line: 1613, column: 18, scope: !4369)
!4464 = !DILocation(line: 0, scope: !4045, inlinedAt: !4465)
!4465 = distinct !DILocation(line: 1613, column: 5, scope: !4369)
!4466 = !DILocation(line: 1649, column: 16, scope: !4045, inlinedAt: !4465, atomGroup: 1, atomRank: 1)
!4467 = !DILocation(line: 1650, column: 11, scope: !4045, inlinedAt: !4465)
!4468 = !DILocation(line: 1650, column: 15, scope: !4045, inlinedAt: !4465)
!4469 = !DILocation(line: 1650, column: 17, scope: !4045, inlinedAt: !4465, atomGroup: 2, atomRank: 1)
!4470 = !DILocation(line: 1651, column: 11, scope: !4045, inlinedAt: !4465)
!4471 = !DILocation(line: 1651, column: 15, scope: !4045, inlinedAt: !4465, atomGroup: 3, atomRank: 1)
!4472 = !DILocation(line: 1652, column: 11, scope: !4045, inlinedAt: !4465)
!4473 = !DILocation(line: 1652, column: 17, scope: !4045, inlinedAt: !4465, atomGroup: 4, atomRank: 1)
!4474 = !DILocation(line: 1653, column: 17, scope: !4045, inlinedAt: !4465, atomGroup: 5, atomRank: 2)
!4475 = !DILocation(line: 1653, column: 11, scope: !4045, inlinedAt: !4465)
!4476 = !DILocation(line: 1653, column: 15, scope: !4045, inlinedAt: !4465, atomGroup: 5, atomRank: 1)
!4477 = !DILocation(line: 1654, column: 11, scope: !4045, inlinedAt: !4465)
!4478 = !DILocation(line: 1654, column: 15, scope: !4045, inlinedAt: !4465, atomGroup: 6, atomRank: 1)
!4479 = !DILocation(line: 1655, column: 11, scope: !4045, inlinedAt: !4465)
!4480 = !DILocation(line: 1655, column: 16, scope: !4045, inlinedAt: !4465, atomGroup: 7, atomRank: 1)
!4481 = !DILocation(line: 1656, column: 11, scope: !4045, inlinedAt: !4465)
!4482 = !DILocation(line: 1656, column: 16, scope: !4045, inlinedAt: !4465, atomGroup: 8, atomRank: 1)
!4483 = !DILocation(line: 1657, column: 11, scope: !4045, inlinedAt: !4465)
!4484 = !DILocation(line: 1657, column: 16, scope: !4045, inlinedAt: !4465, atomGroup: 9, atomRank: 1)
!4485 = !DILocation(line: 1658, column: 43, scope: !4045, inlinedAt: !4465)
!4486 = !DILocation(line: 1658, column: 45, scope: !4045, inlinedAt: !4465, atomGroup: 12, atomRank: 1)
!4487 = !DILocation(line: 1658, column: 29, scope: !4045, inlinedAt: !4465)
!4488 = !DILocation(line: 1658, column: 31, scope: !4045, inlinedAt: !4465, atomGroup: 11, atomRank: 1)
!4489 = !DILocation(line: 1658, column: 17, scope: !4045, inlinedAt: !4465, atomGroup: 10, atomRank: 1)
!4490 = !DILocation(line: 1659, column: 14, scope: !4078, inlinedAt: !4465)
!4491 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4465, atomGroup: 13, atomRank: 2)
!4492 = !DILocation(line: 1659, column: 19, scope: !4078, inlinedAt: !4465, atomGroup: 13, atomRank: 1)
!4493 = !DILocation(line: 1660, column: 9, scope: !4082, inlinedAt: !4465)
!4494 = !DILocation(line: 1661, column: 5, scope: !4082, inlinedAt: !4465)
!4495 = !DILocation(line: 1615, column: 1, scope: !4369, atomGroup: 17, atomRank: 1)
!4496 = distinct !DISubprogram(name: "BtlTask_AddAfterCur", scope: !2, file: !2, line: 1586, type: !4497, scopeLine: 1586, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4499, keyInstructions: true)
!4497 = !DISubroutineType(types: !4498)
!4498 = !{!3526, !4022, !142}
!4499 = !{!4500, !4501}
!4500 = !DILocalVariable(name: "cls", arg: 1, scope: !4496, file: !2, line: 1586, type: !4022)
!4501 = !DILocalVariable(name: "arg", arg: 2, scope: !4496, file: !2, line: 1586, type: !142)
!4502 = !DILocation(line: 0, scope: !4496)
!4503 = !DILocation(line: 1587, column: 29, scope: !4496)
!4504 = !DILocation(line: 1587, column: 12, scope: !4496, atomGroup: 1, atomRank: 2)
!4505 = !DILocation(line: 1587, column: 5, scope: !4496, atomGroup: 1, atomRank: 1)
!4506 = distinct !DISubprogram(name: "BtlTask_AddBeforeCur", scope: !2, file: !2, line: 1618, type: !4497, scopeLine: 1618, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4507, keyInstructions: true)
!4507 = !{!4508, !4509}
!4508 = !DILocalVariable(name: "cls", arg: 1, scope: !4506, file: !2, line: 1618, type: !4022)
!4509 = !DILocalVariable(name: "arg", arg: 2, scope: !4506, file: !2, line: 1618, type: !142)
!4510 = !DILocation(line: 0, scope: !4506)
!4511 = !DILocation(line: 1619, column: 30, scope: !4506)
!4512 = !DILocation(line: 1619, column: 12, scope: !4506, atomGroup: 1, atomRank: 2)
!4513 = !DILocation(line: 1619, column: 5, scope: !4506, atomGroup: 1, atomRank: 1)
!4514 = distinct !DISubprogram(name: "BtlTask_SetDeadCur", scope: !2, file: !2, line: 1672, type: !221, scopeLine: 1672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4515 = !DILocation(line: 1673, column: 21, scope: !4514)
!4516 = !DILocalVariable(name: "task", arg: 1, scope: !4517, file: !2, line: 1677, type: !3526)
!4517 = distinct !DISubprogram(name: "BtlTask_SetDead", scope: !2, file: !2, line: 1677, type: !3524, scopeLine: 1677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4518, keyInstructions: true)
!4518 = !{!4516}
!4519 = !DILocation(line: 0, scope: !4517, inlinedAt: !4520)
!4520 = distinct !DILocation(line: 1673, column: 5, scope: !4514)
!4521 = !DILocation(line: 1678, column: 51, scope: !4517, inlinedAt: !4520)
!4522 = !DILocation(line: 1678, column: 51, scope: !4517, inlinedAt: !4520, atomGroup: 1, atomRank: 2)
!4523 = !DILocation(line: 1678, column: 51, scope: !4517, inlinedAt: !4520, atomGroup: 1, atomRank: 1)
!4524 = !DILocation(line: 1674, column: 1, scope: !4514, atomGroup: 1, atomRank: 1)
!4525 = !DILocation(line: 0, scope: !4517)
!4526 = !DILocation(line: 1678, column: 46, scope: !4517)
!4527 = !DILocation(line: 1678, column: 51, scope: !4517)
!4528 = !DILocation(line: 1678, column: 51, scope: !4517, atomGroup: 1, atomRank: 2)
!4529 = !DILocation(line: 1678, column: 51, scope: !4517, atomGroup: 1, atomRank: 1)
!4530 = !DILocation(line: 1679, column: 1, scope: !4517, atomGroup: 2, atomRank: 1)
!4531 = distinct !DISubprogram(name: "BtlTask_KillCur", scope: !2, file: !2, line: 1682, type: !221, scopeLine: 1682, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4532 = !DILocation(line: 1683, column: 18, scope: !4531)
!4533 = !DILocation(line: 1683, column: 5, scope: !4531)
!4534 = !DILocation(line: 1684, column: 1, scope: !4531, atomGroup: 1, atomRank: 1)
!4535 = distinct !DISubprogram(name: "BtlTask_SetTagBits", scope: !2, file: !2, line: 1713, type: !4536, scopeLine: 1713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4538, keyInstructions: true)
!4536 = !DISubroutineType(types: !4537)
!4537 = !{null, !3526, !33}
!4538 = !{!4539, !4540}
!4539 = !DILocalVariable(name: "task", arg: 1, scope: !4535, file: !2, line: 1713, type: !3526)
!4540 = !DILocalVariable(name: "bits", arg: 2, scope: !4535, file: !2, line: 1713, type: !33)
!4541 = !DILocation(line: 0, scope: !4535)
!4542 = !DILocation(line: 1714, column: 11, scope: !4535)
!4543 = !DILocation(line: 1714, column: 15, scope: !4535)
!4544 = !DILocation(line: 1714, column: 15, scope: !4535, atomGroup: 1, atomRank: 2)
!4545 = !DILocation(line: 1714, column: 15, scope: !4535, atomGroup: 1, atomRank: 1)
!4546 = !DILocation(line: 1715, column: 1, scope: !4535, atomGroup: 2, atomRank: 1)
!4547 = distinct !DISubprogram(name: "BtlTask_SetPos", scope: !2, file: !2, line: 1718, type: !4548, scopeLine: 1718, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4562, keyInstructions: true)
!4548 = !DISubroutineType(types: !4549)
!4549 = !{null, !3526, !4550}
!4550 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeVec", file: !2, line: 30, baseType: !4551)
!4551 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftAeVec", file: !2, line: 25, size: 128, align: 128, elements: !4552)
!4552 = !{!4553, !4560}
!4553 = !DIDerivedType(tag: DW_TAG_member, scope: !4551, file: !2, line: 26, baseType: !4554, size: 128)
!4554 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !4551, file: !2, line: 26, size: 128, elements: !4555)
!4555 = !{!4556, !4557, !4558, !4559}
!4556 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !4554, file: !2, line: 27, baseType: !178, size: 32)
!4557 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !4554, file: !2, line: 27, baseType: !178, size: 32, offset: 32)
!4558 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !4554, file: !2, line: 27, baseType: !178, size: 32, offset: 64)
!4559 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !4554, file: !2, line: 27, baseType: !178, size: 32, offset: 96)
!4560 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !4551, file: !2, line: 29, baseType: !4561, size: 128)
!4561 = !DICompositeType(tag: DW_TAG_array_type, baseType: !178, size: 128, elements: !58)
!4562 = !{!4563, !4564}
!4563 = !DILocalVariable(name: "task", arg: 1, scope: !4547, file: !2, line: 1718, type: !3526)
!4564 = !DILocalVariable(name: "pos", arg: 2, scope: !4547, file: !2, line: 1718, type: !4550)
!4565 = !DILocation(line: 0, scope: !4547)
!4566 = !DILocation(line: 1719, column: 22, scope: !4547)
!4567 = !DILocation(line: 1719, column: 5, scope: !4547)
!4568 = !DILocation(line: 1720, column: 1, scope: !4547, atomGroup: 1, atomRank: 1)
!4569 = distinct !DISubprogram(name: "BtlTask_SetOwnerTag", scope: !2, file: !2, line: 1723, type: !4536, scopeLine: 1723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4570, keyInstructions: true)
!4570 = !{!4571, !4572}
!4571 = !DILocalVariable(name: "task", arg: 1, scope: !4569, file: !2, line: 1723, type: !3526)
!4572 = !DILocalVariable(name: "bits", arg: 2, scope: !4569, file: !2, line: 1723, type: !33)
!4573 = !DILocation(line: 0, scope: !4569)
!4574 = !DILocation(line: 1725, column: 24, scope: !4569)
!4575 = !DILocation(line: 1725, column: 28, scope: !4569)
!4576 = !DILocation(line: 1725, column: 44, scope: !4569, atomGroup: 1, atomRank: 2)
!4577 = !DILocation(line: 1725, column: 15, scope: !4569, atomGroup: 1, atomRank: 1)
!4578 = !DILocation(line: 1729, column: 1, scope: !4569, atomGroup: 2, atomRank: 1)
!4579 = distinct !DISubprogram(name: "BtlTaskList_GetRoot", scope: !2, file: !2, line: 1732, type: !4580, scopeLine: 1732, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4580 = !DISubroutineType(types: !4581)
!4581 = !{!3467}
!4582 = !DILocation(line: 1733, column: 12, scope: !4579, atomGroup: 1, atomRank: 3)
!4583 = !DILocation(line: 1733, column: 12, scope: !4579, atomGroup: 1, atomRank: 2)
!4584 = !DILocation(line: 1733, column: 5, scope: !4579, atomGroup: 1, atomRank: 1)
!4585 = distinct !DISubprogram(name: "BtlTask_GetCurrent", scope: !2, file: !2, line: 1737, type: !4586, scopeLine: 1737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4586 = !DISubroutineType(types: !4587)
!4587 = !{!3526}
!4588 = !DILocation(line: 1738, column: 12, scope: !4585, atomGroup: 1, atomRank: 3)
!4589 = !DILocation(line: 1738, column: 12, scope: !4585, atomGroup: 1, atomRank: 2)
!4590 = !DILocation(line: 1738, column: 5, scope: !4585, atomGroup: 1, atomRank: 1)
!4591 = distinct !DISubprogram(name: "BtlTask_GetParent", scope: !2, file: !2, line: 1742, type: !4592, scopeLine: 1742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4594, keyInstructions: true)
!4592 = !DISubroutineType(types: !4593)
!4593 = !{!3526, !3526}
!4594 = !{!4595}
!4595 = !DILocalVariable(name: "task", arg: 1, scope: !4591, file: !2, line: 1742, type: !3526)
!4596 = !DILocation(line: 0, scope: !4591)
!4597 = !DILocation(line: 1743, column: 18, scope: !4591)
!4598 = !DILocation(line: 1743, column: 24, scope: !4591, atomGroup: 1, atomRank: 3)
!4599 = !DILocation(line: 1743, column: 12, scope: !4591, atomGroup: 1, atomRank: 2)
!4600 = !DILocation(line: 1743, column: 5, scope: !4591, atomGroup: 1, atomRank: 1)
!4601 = distinct !DISubprogram(name: "EftVram_Init", scope: !2, file: !2, line: 1798, type: !221, scopeLine: 1798, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4602 = !DILocation(line: 1799, column: 16, scope: !4601, atomGroup: 1, atomRank: 3)
!4603 = !DILocation(line: 1799, column: 16, scope: !4601, atomGroup: 1, atomRank: 2)
!4604 = !DILocation(line: 1799, column: 14, scope: !4601, atomGroup: 1, atomRank: 1)
!4605 = !DILocation(line: 1800, column: 5, scope: !4601)
!4606 = !DILocation(line: 1801, column: 5, scope: !4601)
!4607 = !DILocation(line: 1801, column: 15, scope: !4601)
!4608 = !DILocation(line: 1801, column: 25, scope: !4601, atomGroup: 2, atomRank: 1)
!4609 = !DILocation(line: 1802, column: 5, scope: !4601)
!4610 = !DILocation(line: 1802, column: 15, scope: !4601)
!4611 = !DILocation(line: 1802, column: 24, scope: !4601, atomGroup: 3, atomRank: 1)
!4612 = !DILocation(line: 1803, column: 1, scope: !4601, atomGroup: 4, atomRank: 1)
!4613 = distinct !DISubprogram(name: "EftVram_Term", scope: !2, file: !2, line: 1806, type: !221, scopeLine: 1806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!4614 = !DILocation(line: 1808, column: 112, scope: !4613)
!4615 = !DILocation(line: 1809, column: 15, scope: !4613)
!4616 = !DILocation(line: 1809, column: 33, scope: !4613)
!4617 = !DILocation(line: 1808, column: 5, scope: !4613)
!4618 = !DILocation(line: 1810, column: 5, scope: !4613)
!4619 = !DILocation(line: 1811, column: 5, scope: !4613)
!4620 = !DILocation(line: 1813, column: 9, scope: !4621)
!4621 = distinct !DILexicalBlock(scope: !4613, file: !2, line: 1813, column: 9)
!4622 = !DILocation(line: 1813, column: 18, scope: !4621, atomGroup: 1, atomRank: 2)
!4623 = !DILocation(line: 1813, column: 18, scope: !4621, atomGroup: 1, atomRank: 1)
!4624 = !DILocation(line: 1814, column: 19, scope: !4625)
!4625 = distinct !DILexicalBlock(scope: !4621, file: !2, line: 1813, column: 24)
!4626 = !DILocation(line: 1814, column: 9, scope: !4625)
!4627 = !DILocation(line: 1815, column: 18, scope: !4625, atomGroup: 2, atomRank: 1)
!4628 = !DILocation(line: 1816, column: 5, scope: !4625)
!4629 = !DILocation(line: 1817, column: 1, scope: !4613, atomGroup: 3, atomRank: 1)
!4630 = distinct !DISubprogram(name: "EftVram_SetCursor", scope: !2, file: !2, line: 1820, type: !4631, scopeLine: 1820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4633, keyInstructions: true)
!4631 = !DISubroutineType(types: !4632)
!4632 = !{null, !33, !33}
!4633 = !{!4634, !4635}
!4634 = !DILocalVariable(name: "imageBlock", arg: 1, scope: !4630, file: !2, line: 1820, type: !33)
!4635 = !DILocalVariable(name: "clutBlock", arg: 2, scope: !4630, file: !2, line: 1820, type: !33)
!4636 = !DILocation(line: 0, scope: !4630)
!4637 = !DILocation(line: 1821, column: 5, scope: !4630)
!4638 = !DILocation(line: 1821, column: 15, scope: !4630)
!4639 = !DILocation(line: 1821, column: 25, scope: !4630, atomGroup: 1, atomRank: 1)
!4640 = !DILocation(line: 1822, column: 5, scope: !4630)
!4641 = !DILocation(line: 1822, column: 15, scope: !4630)
!4642 = !DILocation(line: 1822, column: 24, scope: !4630, atomGroup: 2, atomRank: 1)
!4643 = !DILocation(line: 1823, column: 1, scope: !4630, atomGroup: 3, atomRank: 1)
!4644 = distinct !DISubprogram(name: "EftVram_GetCursor", scope: !2, file: !2, line: 1826, type: !4645, scopeLine: 1826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4648, keyInstructions: true)
!4645 = !DISubroutineType(types: !4646)
!4646 = !{null, !4647, !4647}
!4647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!4648 = !{!4649, !4650}
!4649 = !DILocalVariable(name: "imageBlock", arg: 1, scope: !4644, file: !2, line: 1826, type: !4647)
!4650 = !DILocalVariable(name: "clutBlock", arg: 2, scope: !4644, file: !2, line: 1826, type: !4647)
!4651 = !DILocation(line: 0, scope: !4644)
!4652 = !DILocation(line: 1827, column: 19, scope: !4644)
!4653 = !DILocation(line: 1827, column: 29, scope: !4644)
!4654 = !DILocation(line: 1827, column: 29, scope: !4644, atomGroup: 1, atomRank: 2)
!4655 = !DILocation(line: 1827, column: 17, scope: !4644, atomGroup: 1, atomRank: 1)
!4656 = !DILocation(line: 1828, column: 18, scope: !4644)
!4657 = !DILocation(line: 1828, column: 28, scope: !4644)
!4658 = !DILocation(line: 1828, column: 28, scope: !4644, atomGroup: 2, atomRank: 2)
!4659 = !DILocation(line: 1828, column: 16, scope: !4644, atomGroup: 2, atomRank: 1)
!4660 = !DILocation(line: 1829, column: 1, scope: !4644, atomGroup: 3, atomRank: 1)
!4661 = distinct !DISubprogram(name: "Port_VramRoom", scope: !2, file: !2, line: 1763, type: !4662, scopeLine: 1763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4664, keyInstructions: true)
!4662 = !DISubroutineType(types: !4663)
!4663 = !{!33, !33, !33, !4647}
!4664 = !{!4665, !4666, !4667, !4668, !4669}
!4665 = !DILocalVariable(name: "image", arg: 1, scope: !4661, file: !2, line: 1763, type: !33)
!4666 = !DILocalVariable(name: "clut", arg: 2, scope: !4661, file: !2, line: 1763, type: !33)
!4667 = !DILocalVariable(name: "clutAt", arg: 3, scope: !4661, file: !2, line: 1763, type: !4647)
!4668 = !DILocalVariable(name: "full", scope: !4661, file: !2, line: 1764, type: !33)
!4669 = !DILocalVariable(name: "top", scope: !4661, file: !2, line: 1764, type: !33)
!4670 = !DILocation(line: 0, scope: !4661)
!4671 = !DILocation(line: 1764, column: 26, scope: !4661, atomGroup: 2, atomRank: 2)
!4672 = !DILocation(line: 1766, column: 15, scope: !4661)
!4673 = !DILocation(line: 1766, column: 25, scope: !4661)
!4674 = !DILocation(line: 1766, column: 25, scope: !4661, atomGroup: 3, atomRank: 2)
!4675 = !DILocation(line: 1766, column: 13, scope: !4661, atomGroup: 3, atomRank: 1)
!4676 = !DILocation(line: 1767, column: 14, scope: !4677, atomGroup: 4, atomRank: 2)
!4677 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1767, column: 9)
!4678 = !DILocation(line: 1771, column: 9, scope: !4679)
!4679 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1771, column: 9)
!4680 = !DILocation(line: 1767, column: 19, scope: !4677, atomGroup: 4, atomRank: 1)
!4681 = !DILocation(line: 1767, column: 32, scope: !4677)
!4682 = !DILocation(line: 1767, column: 41, scope: !4677)
!4683 = !DILocation(line: 1767, column: 48, scope: !4677, atomGroup: 5, atomRank: 2)
!4684 = !DILocation(line: 1767, column: 19, scope: !4677, atomGroup: 5, atomRank: 1)
!4685 = !DILocation(line: 1768, column: 13, scope: !4686, atomGroup: 6, atomRank: 2)
!4686 = distinct !DILexicalBlock(scope: !4677, file: !2, line: 1767, column: 58)
!4687 = !DILocation(line: 1769, column: 17, scope: !4686, atomGroup: 7, atomRank: 1)
!4688 = !DILocation(line: 1770, column: 5, scope: !4686)
!4689 = !DILocation(line: 1771, column: 19, scope: !4679)
!4690 = !DILocation(line: 1771, column: 25, scope: !4679, atomGroup: 8, atomRank: 2)
!4691 = !DILocation(line: 1771, column: 25, scope: !4679, atomGroup: 8, atomRank: 1)
!4692 = !DILocation(line: 1773, column: 26, scope: !4693)
!4693 = distinct !DILexicalBlock(scope: !4679, file: !2, line: 1773, column: 16)
!4694 = !DILocation(line: 1773, column: 36, scope: !4693)
!4695 = !DILocation(line: 1773, column: 44, scope: !4693, atomGroup: 10, atomRank: 2)
!4696 = !DILocation(line: 1776, column: 14, scope: !4697, atomGroup: 12, atomRank: 1)
!4697 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1776, column: 9)
!4698 = !DILocation(line: 1777, column: 14, scope: !4699)
!4699 = distinct !DILexicalBlock(scope: !4700, file: !2, line: 1777, column: 13)
!4700 = distinct !DILexicalBlock(scope: !4697, file: !2, line: 1776, column: 20)
!4701 = !DILocation(line: 1777, column: 14, scope: !4699, atomGroup: 13, atomRank: 2)
!4702 = !DILocation(line: 1777, column: 13, scope: !4699, atomGroup: 13, atomRank: 1)
!4703 = !DILocation(line: 1777, column: 14, scope: !4699, atomGroup: 349, atomRank: 2)
!4704 = !DILocation(line: 1777, column: 13, scope: !4699, atomGroup: 349, atomRank: 1)
!4705 = !DILocation(line: 1778, column: 33, scope: !4706, atomGroup: 14, atomRank: 1)
!4706 = distinct !DILexicalBlock(scope: !4699, file: !2, line: 1777, column: 35)
!4707 = !DILocation(line: 1779, column: 66, scope: !4706)
!4708 = !DILocation(line: 1779, column: 33, scope: !4706)
!4709 = !DILocation(line: 1778, column: 33, scope: !4706, atomGroup: 350, atomRank: 1)
!4710 = !DILocation(line: 1779, column: 13, scope: !4706)
!4711 = !DILocation(line: 1780, column: 9, scope: !4706)
!4712 = !DILocation(line: 1783, column: 18, scope: !4661, atomGroup: 18, atomRank: 1)
!4713 = !DILocation(line: 1784, column: 36, scope: !4714)
!4714 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1784, column: 9)
!4715 = !DILocation(line: 1784, column: 34, scope: !4714, atomGroup: 19, atomRank: 2)
!4716 = !DILocation(line: 1784, column: 34, scope: !4714, atomGroup: 19, atomRank: 1)
!4717 = !DILocation(line: 1784, column: 30, scope: !4714)
!4718 = !DILocation(line: 1785, column: 26, scope: !4719, atomGroup: 20, atomRank: 1)
!4719 = distinct !DILexicalBlock(scope: !4714, file: !2, line: 1784, column: 54)
!4720 = !DILocation(line: 1787, column: 57, scope: !4721)
!4721 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1787, column: 9)
!4722 = !DILocation(line: 1786, column: 5, scope: !4719)
!4723 = !DILocation(line: 1787, column: 19, scope: !4721)
!4724 = !DILocation(line: 1787, column: 65, scope: !4721, atomGroup: 21, atomRank: 2)
!4725 = !DILocation(line: 1787, column: 57, scope: !4721, atomGroup: 21, atomRank: 1)
!4726 = !DILocation(line: 1787, column: 37, scope: !4721)
!4727 = !DILocation(line: 1787, column: 54, scope: !4721)
!4728 = !DILocation(line: 1787, column: 86, scope: !4721)
!4729 = !DILocation(line: 1787, column: 84, scope: !4721, atomGroup: 22, atomRank: 2)
!4730 = !DILocation(line: 1787, column: 84, scope: !4721, atomGroup: 22, atomRank: 1)
!4731 = !DILocation(line: 1788, column: 26, scope: !4732, atomGroup: 23, atomRank: 1)
!4732 = distinct !DILexicalBlock(scope: !4721, file: !2, line: 1787, column: 104)
!4733 = !DILocation(line: 1789, column: 5, scope: !4732)
!4734 = !DILocation(line: 1790, column: 19, scope: !4735)
!4735 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1790, column: 9)
!4736 = !DILocation(line: 1790, column: 29, scope: !4735)
!4737 = !DILocation(line: 1790, column: 39, scope: !4735)
!4738 = !DILocation(line: 1790, column: 37, scope: !4735, atomGroup: 25, atomRank: 2)
!4739 = !DILocation(line: 1790, column: 37, scope: !4735, atomGroup: 25, atomRank: 1)
!4740 = !DILocation(line: 1791, column: 26, scope: !4741, atomGroup: 26, atomRank: 1)
!4741 = distinct !DILexicalBlock(scope: !4735, file: !2, line: 1790, column: 57)
!4742 = !DILocation(line: 1792, column: 5, scope: !4741)
!4743 = !DILocation(line: 1794, column: 1, scope: !4661, atomGroup: 28, atomRank: 1)
!4744 = distinct !DISubprogram(name: "EftVram_AddImage", scope: !2, file: !2, line: 1871, type: !1344, scopeLine: 1871, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4745, keyInstructions: true)
!4745 = !{!4746, !4747, !4748, !4749, !4750, !4751}
!4746 = !DILocalVariable(name: "tex", arg: 1, scope: !4744, file: !2, line: 1871, type: !1346)
!4747 = !DILocalVariable(name: "tcc", arg: 2, scope: !4744, file: !2, line: 1871, type: !33)
!4748 = !DILocalVariable(name: "tfx", arg: 3, scope: !4744, file: !2, line: 1871, type: !33)
!4749 = !DILocalVariable(name: "e", scope: !4744, file: !2, line: 1872, type: !1352)
!4750 = !DILocalVariable(name: "tex0", scope: !4744, file: !2, line: 1873, type: !80)
!4751 = !DILocalVariable(name: "clutAt", scope: !4752, file: !2, line: 1877, type: !33)
!4752 = distinct !DILexicalBlock(scope: !4744, file: !2, line: 1876, column: 5)
!4753 = !DILocation(line: 0, scope: !4744)
!4754 = !DILocation(line: 1872, column: 42, scope: !4744)
!4755 = !DILocation(line: 1872, column: 68, scope: !4744)
!4756 = !DILocation(line: 1872, column: 42, scope: !4744, atomGroup: 1, atomRank: 2)
!4757 = !DILocation(line: 1879, column: 33, scope: !4758)
!4758 = distinct !DILexicalBlock(scope: !4752, file: !2, line: 1879, column: 13)
!4759 = !DILocation(line: 1879, column: 40, scope: !4758)
!4760 = !DILocation(line: 0, scope: !4661, inlinedAt: !4761)
!4761 = distinct !DILocation(line: 1879, column: 14, scope: !4758)
!4762 = !DILocation(line: 1764, column: 26, scope: !4661, inlinedAt: !4761, atomGroup: 2, atomRank: 2)
!4763 = !DILocation(line: 1766, column: 25, scope: !4661, inlinedAt: !4761)
!4764 = !DILocation(line: 0, scope: !4752)
!4765 = !DILocation(line: 1771, column: 25, scope: !4679, inlinedAt: !4761, atomGroup: 8, atomRank: 2)
!4766 = !DILocation(line: 1771, column: 25, scope: !4679, inlinedAt: !4761, atomGroup: 8, atomRank: 1)
!4767 = !DILocation(line: 1773, column: 26, scope: !4693, inlinedAt: !4761)
!4768 = !DILocation(line: 1773, column: 36, scope: !4693, inlinedAt: !4761)
!4769 = !DILocation(line: 1773, column: 44, scope: !4693, inlinedAt: !4761, atomGroup: 10, atomRank: 2)
!4770 = !DILocation(line: 1776, column: 14, scope: !4697, inlinedAt: !4761, atomGroup: 12, atomRank: 1)
!4771 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4761)
!4772 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4761, atomGroup: 13, atomRank: 2)
!4773 = !DILocation(line: 1777, column: 13, scope: !4699, inlinedAt: !4761, atomGroup: 13, atomRank: 1)
!4774 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4761, atomGroup: 349, atomRank: 2)
!4775 = !DILocation(line: 1777, column: 13, scope: !4699, inlinedAt: !4761, atomGroup: 349, atomRank: 1)
!4776 = !DILocation(line: 1778, column: 33, scope: !4706, inlinedAt: !4761, atomGroup: 14, atomRank: 1)
!4777 = !DILocation(line: 1779, column: 66, scope: !4706, inlinedAt: !4761)
!4778 = !DILocation(line: 1779, column: 33, scope: !4706, inlinedAt: !4761)
!4779 = !DILocation(line: 1778, column: 33, scope: !4706, inlinedAt: !4761, atomGroup: 350, atomRank: 1)
!4780 = !DILocation(line: 1779, column: 13, scope: !4706, inlinedAt: !4761)
!4781 = !DILocation(line: 1780, column: 9, scope: !4706, inlinedAt: !4761)
!4782 = !DILocation(line: 1784, column: 36, scope: !4714, inlinedAt: !4761)
!4783 = !DILocation(line: 1784, column: 34, scope: !4714, inlinedAt: !4761, atomGroup: 19, atomRank: 2)
!4784 = !DILocation(line: 1784, column: 34, scope: !4714, inlinedAt: !4761, atomGroup: 19, atomRank: 1)
!4785 = !DILocation(line: 1784, column: 30, scope: !4714, inlinedAt: !4761)
!4786 = !DILocation(line: 1785, column: 26, scope: !4719, inlinedAt: !4761, atomGroup: 20, atomRank: 1)
!4787 = !DILocation(line: 1786, column: 5, scope: !4719, inlinedAt: !4761)
!4788 = !DILocation(line: 1787, column: 19, scope: !4721, inlinedAt: !4761)
!4789 = !DILocation(line: 1787, column: 37, scope: !4721, inlinedAt: !4761)
!4790 = !DILocation(line: 1787, column: 86, scope: !4721, inlinedAt: !4761)
!4791 = !DILocation(line: 1787, column: 84, scope: !4721, inlinedAt: !4761, atomGroup: 22, atomRank: 2)
!4792 = !DILocation(line: 1787, column: 84, scope: !4721, inlinedAt: !4761, atomGroup: 22, atomRank: 1)
!4793 = !DILocation(line: 1788, column: 26, scope: !4732, inlinedAt: !4761, atomGroup: 23, atomRank: 1)
!4794 = !DILocation(line: 1789, column: 5, scope: !4732, inlinedAt: !4761)
!4795 = !DILocation(line: 1790, column: 19, scope: !4735, inlinedAt: !4761)
!4796 = !DILocation(line: 1790, column: 29, scope: !4735, inlinedAt: !4761)
!4797 = !DILocation(line: 1790, column: 39, scope: !4735, inlinedAt: !4761)
!4798 = !DILocation(line: 1790, column: 37, scope: !4735, inlinedAt: !4761, atomGroup: 25, atomRank: 2)
!4799 = !DILocation(line: 1790, column: 37, scope: !4735, inlinedAt: !4761, atomGroup: 25, atomRank: 1)
!4800 = !DILocation(line: 1791, column: 26, scope: !4741, inlinedAt: !4761, atomGroup: 26, atomRank: 1)
!4801 = !DILocation(line: 1792, column: 5, scope: !4741, inlinedAt: !4761)
!4802 = !DILocation(line: 1880, column: 25, scope: !4803, atomGroup: 3, atomRank: 2)
!4803 = distinct !DILexicalBlock(scope: !4758, file: !2, line: 1879, column: 66)
!4804 = !DILocation(line: 1884, column: 14, scope: !4744, atomGroup: 4, atomRank: 2)
!4805 = !DILocation(line: 1884, column: 12, scope: !4744, atomGroup: 4, atomRank: 1)
!4806 = !DILocation(line: 1885, column: 21, scope: !4744)
!4807 = !DILocation(line: 1885, column: 31, scope: !4744)
!4808 = !DILocation(line: 1885, column: 31, scope: !4744, atomGroup: 5, atomRank: 2)
!4809 = !DILocation(line: 1885, column: 8, scope: !4744)
!4810 = !DILocation(line: 1885, column: 19, scope: !4744, atomGroup: 5, atomRank: 1)
!4811 = !DILocation(line: 1886, column: 8, scope: !4744)
!4812 = !DILocation(line: 1886, column: 14, scope: !4744, atomGroup: 6, atomRank: 1)
!4813 = !DILocation(line: 1887, column: 8, scope: !4744)
!4814 = !DILocation(line: 1887, column: 18, scope: !4744, atomGroup: 7, atomRank: 1)
!4815 = !DILocation(line: 1888, column: 5, scope: !4744)
!4816 = !DILocation(line: 1888, column: 15, scope: !4744)
!4817 = !DILocation(line: 1888, column: 20, scope: !4744)
!4818 = !DILocation(line: 1888, column: 20, scope: !4744, atomGroup: 8, atomRank: 2)
!4819 = !DILocation(line: 1888, column: 20, scope: !4744, atomGroup: 8, atomRank: 1)
!4820 = !DILocation(line: 1889, column: 15, scope: !4744)
!4821 = !DILocation(line: 1889, column: 15, scope: !4744, atomGroup: 9, atomRank: 2)
!4822 = !DILocation(line: 1889, column: 15, scope: !4744, atomGroup: 9, atomRank: 1)
!4823 = !DILocation(line: 1890, column: 26, scope: !4744)
!4824 = !DILocation(line: 1890, column: 35, scope: !4744)
!4825 = !DILocation(line: 1890, column: 47, scope: !4744)
!4826 = !DILocation(line: 1890, column: 56, scope: !4744)
!4827 = !DILocation(line: 1890, column: 70, scope: !4744)
!4828 = !DILocation(line: 1890, column: 80, scope: !4744)
!4829 = !DILocation(line: 1890, column: 65, scope: !4744)
!4830 = !DILocation(line: 1890, column: 63, scope: !4744)
!4831 = !DILocation(line: 1890, column: 43, scope: !4744, atomGroup: 10, atomRank: 2)
!4832 = !DILocation(line: 1891, column: 33, scope: !4744)
!4833 = !DILocation(line: 1891, column: 40, scope: !4744)
!4834 = !DILocation(line: 1891, column: 25, scope: !4744, atomGroup: 11, atomRank: 2)
!4835 = !DILocation(line: 1891, column: 25, scope: !4744, atomGroup: 11, atomRank: 1)
!4836 = !DILocation(line: 1892, column: 5, scope: !4744, atomGroup: 12, atomRank: 1)
!4837 = !DILocation(line: 1893, column: 1, scope: !4744, atomGroup: 13, atomRank: 1)
!4838 = distinct !DISubprogram(name: "EftVram_AddClut", scope: !2, file: !2, line: 1896, type: !4839, scopeLine: 1896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4841, keyInstructions: true)
!4839 = !DISubroutineType(types: !4840)
!4840 = !{!80, !1346}
!4841 = !{!4842, !4843, !4844, !4845}
!4842 = !DILocalVariable(name: "tex", arg: 1, scope: !4838, file: !2, line: 1896, type: !1346)
!4843 = !DILocalVariable(name: "e", scope: !4838, file: !2, line: 1897, type: !1352)
!4844 = !DILocalVariable(name: "block", scope: !4838, file: !2, line: 1898, type: !80)
!4845 = !DILocalVariable(name: "clutAt", scope: !4846, file: !2, line: 1902, type: !33)
!4846 = distinct !DILexicalBlock(scope: !4838, file: !2, line: 1901, column: 5)
!4847 = distinct !DIAssignID()
!4848 = !DILocation(line: 0, scope: !4846)
!4849 = !DILocation(line: 0, scope: !4838)
!4850 = !DILocation(line: 1897, column: 42, scope: !4838)
!4851 = !DILocation(line: 1897, column: 68, scope: !4838)
!4852 = !DILocation(line: 1897, column: 42, scope: !4838, atomGroup: 1, atomRank: 2)
!4853 = !DILocation(line: 1902, column: 9, scope: !4846)
!4854 = !DILocation(line: 1904, column: 36, scope: !4855)
!4855 = distinct !DILexicalBlock(scope: !4846, file: !2, line: 1904, column: 13)
!4856 = !DILocation(line: 1904, column: 43, scope: !4855)
!4857 = !DILocation(line: 1904, column: 14, scope: !4855)
!4858 = !DILocation(line: 1904, column: 14, scope: !4855, atomGroup: 2, atomRank: 2)
!4859 = !DILocation(line: 1904, column: 13, scope: !4855, atomGroup: 2, atomRank: 1)
!4860 = !DILocation(line: 1905, column: 25, scope: !4861)
!4861 = distinct !DILexicalBlock(scope: !4855, file: !2, line: 1904, column: 65)
!4862 = !DILocation(line: 1905, column: 35, scope: !4861)
!4863 = !DILocation(line: 1905, column: 35, scope: !4861, atomGroup: 3, atomRank: 3)
!4864 = !DILocation(line: 1905, column: 13, scope: !4861, atomGroup: 3, atomRank: 1)
!4865 = !DILocation(line: 1907, column: 13, scope: !4866)
!4866 = distinct !DILexicalBlock(scope: !4846, file: !2, line: 1907, column: 13)
!4867 = !DILocation(line: 1907, column: 23, scope: !4866)
!4868 = !DILocation(line: 1907, column: 33, scope: !4866)
!4869 = !DILocation(line: 1907, column: 20, scope: !4866, atomGroup: 4, atomRank: 2)
!4870 = !DILocation(line: 1907, column: 20, scope: !4866, atomGroup: 4, atomRank: 1)
!4871 = !DILocation(line: 1908, column: 22, scope: !4872, atomGroup: 5, atomRank: 2)
!4872 = distinct !DILexicalBlock(scope: !4866, file: !2, line: 1907, column: 43)
!4873 = !DILocation(line: 1908, column: 20, scope: !4872, atomGroup: 5, atomRank: 1)
!4874 = !DILocation(line: 1909, column: 16, scope: !4872)
!4875 = !DILocation(line: 1909, column: 27, scope: !4872, atomGroup: 6, atomRank: 1)
!4876 = !DILocation(line: 1910, column: 16, scope: !4872)
!4877 = !DILocation(line: 1910, column: 26, scope: !4872, atomGroup: 7, atomRank: 1)
!4878 = !DILocation(line: 1911, column: 16, scope: !4872)
!4879 = !DILocation(line: 1911, column: 22, scope: !4872, atomGroup: 8, atomRank: 1)
!4880 = !DILocation(line: 1912, column: 13, scope: !4872)
!4881 = !DILocation(line: 1912, column: 23, scope: !4872)
!4882 = !DILocation(line: 1912, column: 28, scope: !4872)
!4883 = !DILocation(line: 1912, column: 28, scope: !4872, atomGroup: 9, atomRank: 2)
!4884 = !DILocation(line: 1912, column: 28, scope: !4872, atomGroup: 9, atomRank: 1)
!4885 = !DILocation(line: 1913, column: 13, scope: !4872, atomGroup: 10, atomRank: 1)
!4886 = !DILocation(line: 1915, column: 5, scope: !4838)
!4887 = !DILocation(line: 1917, column: 14, scope: !4838, atomGroup: 11, atomRank: 2)
!4888 = !DILocation(line: 1917, column: 12, scope: !4838, atomGroup: 11, atomRank: 1)
!4889 = !DILocation(line: 1918, column: 8, scope: !4838)
!4890 = !DILocation(line: 1918, column: 19, scope: !4838, atomGroup: 12, atomRank: 1)
!4891 = !DILocation(line: 1919, column: 20, scope: !4838)
!4892 = !DILocation(line: 1919, column: 30, scope: !4838)
!4893 = !DILocation(line: 1919, column: 30, scope: !4838, atomGroup: 13, atomRank: 2)
!4894 = !DILocation(line: 1919, column: 8, scope: !4838)
!4895 = !DILocation(line: 1919, column: 18, scope: !4838, atomGroup: 13, atomRank: 1)
!4896 = !DILocation(line: 1920, column: 8, scope: !4838)
!4897 = !DILocation(line: 1920, column: 14, scope: !4838, atomGroup: 14, atomRank: 1)
!4898 = !DILocation(line: 1921, column: 5, scope: !4838)
!4899 = !DILocation(line: 1921, column: 15, scope: !4838)
!4900 = !DILocation(line: 1921, column: 20, scope: !4838)
!4901 = !DILocation(line: 1921, column: 20, scope: !4838, atomGroup: 15, atomRank: 2)
!4902 = !DILocation(line: 1921, column: 20, scope: !4838, atomGroup: 15, atomRank: 1)
!4903 = !DILocation(line: 1922, column: 18, scope: !4838)
!4904 = !DILocation(line: 1922, column: 28, scope: !4838)
!4905 = !DILocation(line: 1922, column: 28, scope: !4838, atomGroup: 16, atomRank: 3)
!4906 = !DILocation(line: 1923, column: 32, scope: !4838)
!4907 = !DILocation(line: 1923, column: 39, scope: !4838)
!4908 = !DILocation(line: 1923, column: 24, scope: !4838, atomGroup: 17, atomRank: 2)
!4909 = !DILocation(line: 1923, column: 24, scope: !4838, atomGroup: 17, atomRank: 1)
!4910 = !DILocation(line: 1924, column: 5, scope: !4838, atomGroup: 18, atomRank: 1)
!4911 = !DILocation(line: 1925, column: 1, scope: !4838, atomGroup: 19, atomRank: 1)
!4912 = distinct !DISubprogram(name: "EftVram_AddTexAt", scope: !2, file: !2, line: 1928, type: !4913, scopeLine: 1928, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !4915, keyInstructions: true)
!4913 = !DISubroutineType(types: !4914)
!4914 = !{!80, !1346, !33, !33, !33, !33}
!4915 = !{!4916, !4917, !4918, !4919, !4920, !4921, !4922}
!4916 = !DILocalVariable(name: "tex", arg: 1, scope: !4912, file: !2, line: 1928, type: !1346)
!4917 = !DILocalVariable(name: "imageBlock", arg: 2, scope: !4912, file: !2, line: 1928, type: !33)
!4918 = !DILocalVariable(name: "clutBlock", arg: 3, scope: !4912, file: !2, line: 1928, type: !33)
!4919 = !DILocalVariable(name: "tcc", arg: 4, scope: !4912, file: !2, line: 1928, type: !33)
!4920 = !DILocalVariable(name: "tfx", arg: 5, scope: !4912, file: !2, line: 1928, type: !33)
!4921 = !DILocalVariable(name: "e", scope: !4912, file: !2, line: 1929, type: !1352)
!4922 = !DILocalVariable(name: "clutAt", scope: !4923, file: !2, line: 1933, type: !33)
!4923 = distinct !DILexicalBlock(scope: !4912, file: !2, line: 1932, column: 5)
!4924 = !DILocation(line: 0, scope: !4912)
!4925 = !DILocation(line: 1929, column: 42, scope: !4912)
!4926 = !DILocation(line: 1929, column: 68, scope: !4912)
!4927 = !DILocation(line: 1929, column: 42, scope: !4912, atomGroup: 1, atomRank: 2)
!4928 = !DILocation(line: 0, scope: !4661, inlinedAt: !4929)
!4929 = distinct !DILocation(line: 1935, column: 14, scope: !4930)
!4930 = distinct !DILexicalBlock(scope: !4923, file: !2, line: 1935, column: 13)
!4931 = !DILocation(line: 1764, column: 26, scope: !4661, inlinedAt: !4929, atomGroup: 2, atomRank: 2)
!4932 = !DILocation(line: 1766, column: 25, scope: !4661, inlinedAt: !4929)
!4933 = !DILocation(line: 0, scope: !4923)
!4934 = !DILocation(line: 1771, column: 25, scope: !4679, inlinedAt: !4929, atomGroup: 8, atomRank: 2)
!4935 = !DILocation(line: 1771, column: 25, scope: !4679, inlinedAt: !4929, atomGroup: 8, atomRank: 1)
!4936 = !DILocation(line: 1773, column: 26, scope: !4693, inlinedAt: !4929)
!4937 = !DILocation(line: 1773, column: 44, scope: !4693, inlinedAt: !4929, atomGroup: 10, atomRank: 2)
!4938 = !DILocation(line: 1776, column: 14, scope: !4697, inlinedAt: !4929, atomGroup: 12, atomRank: 1)
!4939 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4929)
!4940 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4929, atomGroup: 13, atomRank: 2)
!4941 = !DILocation(line: 1777, column: 13, scope: !4699, inlinedAt: !4929, atomGroup: 13, atomRank: 1)
!4942 = !DILocation(line: 1777, column: 14, scope: !4699, inlinedAt: !4929, atomGroup: 349, atomRank: 2)
!4943 = !DILocation(line: 1777, column: 13, scope: !4699, inlinedAt: !4929, atomGroup: 349, atomRank: 1)
!4944 = !DILocation(line: 1778, column: 33, scope: !4706, inlinedAt: !4929, atomGroup: 14, atomRank: 1)
!4945 = !DILocation(line: 1779, column: 66, scope: !4706, inlinedAt: !4929)
!4946 = !DILocation(line: 1779, column: 33, scope: !4706, inlinedAt: !4929)
!4947 = !DILocation(line: 1778, column: 33, scope: !4706, inlinedAt: !4929, atomGroup: 350, atomRank: 1)
!4948 = !DILocation(line: 1779, column: 13, scope: !4706, inlinedAt: !4929)
!4949 = !DILocation(line: 1780, column: 9, scope: !4706, inlinedAt: !4929)
!4950 = !DILocation(line: 1784, column: 36, scope: !4714, inlinedAt: !4929)
!4951 = !DILocation(line: 1784, column: 34, scope: !4714, inlinedAt: !4929, atomGroup: 19, atomRank: 2)
!4952 = !DILocation(line: 1784, column: 34, scope: !4714, inlinedAt: !4929, atomGroup: 19, atomRank: 1)
!4953 = !DILocation(line: 1784, column: 30, scope: !4714, inlinedAt: !4929)
!4954 = !DILocation(line: 1785, column: 26, scope: !4719, inlinedAt: !4929, atomGroup: 20, atomRank: 1)
!4955 = !DILocation(line: 1786, column: 5, scope: !4719, inlinedAt: !4929)
!4956 = !DILocation(line: 1787, column: 19, scope: !4721, inlinedAt: !4929)
!4957 = !DILocation(line: 1787, column: 37, scope: !4721, inlinedAt: !4929)
!4958 = !DILocation(line: 1787, column: 86, scope: !4721, inlinedAt: !4929)
!4959 = !DILocation(line: 1787, column: 84, scope: !4721, inlinedAt: !4929, atomGroup: 22, atomRank: 2)
!4960 = !DILocation(line: 1787, column: 84, scope: !4721, inlinedAt: !4929, atomGroup: 22, atomRank: 1)
!4961 = !DILocation(line: 1788, column: 26, scope: !4732, inlinedAt: !4929, atomGroup: 23, atomRank: 1)
!4962 = !DILocation(line: 1789, column: 5, scope: !4732, inlinedAt: !4929)
!4963 = !DILocation(line: 1790, column: 19, scope: !4735, inlinedAt: !4929)
!4964 = !DILocation(line: 1790, column: 39, scope: !4735, inlinedAt: !4929)
!4965 = !DILocation(line: 1790, column: 37, scope: !4735, inlinedAt: !4929, atomGroup: 25, atomRank: 2)
!4966 = !DILocation(line: 1790, column: 37, scope: !4735, inlinedAt: !4929, atomGroup: 25, atomRank: 1)
!4967 = !DILocation(line: 1791, column: 26, scope: !4741, inlinedAt: !4929, atomGroup: 26, atomRank: 1)
!4968 = !DILocation(line: 1792, column: 5, scope: !4741, inlinedAt: !4929)
!4969 = !DILocation(line: 1936, column: 25, scope: !4970, atomGroup: 3, atomRank: 2)
!4970 = distinct !DILexicalBlock(scope: !4930, file: !2, line: 1935, column: 44)
!4971 = !DILocation(line: 1940, column: 8, scope: !4912)
!4972 = !DILocation(line: 1940, column: 14, scope: !4912, atomGroup: 4, atomRank: 1)
!4973 = !DILocation(line: 1941, column: 8, scope: !4912)
!4974 = !DILocation(line: 1941, column: 19, scope: !4912, atomGroup: 5, atomRank: 1)
!4975 = !DILocation(line: 1942, column: 8, scope: !4912)
!4976 = !DILocation(line: 1942, column: 18, scope: !4912, atomGroup: 6, atomRank: 1)
!4977 = !DILocation(line: 1943, column: 14, scope: !4912, atomGroup: 7, atomRank: 2)
!4978 = !DILocation(line: 1943, column: 12, scope: !4912, atomGroup: 7, atomRank: 1)
!4979 = !DILocation(line: 1944, column: 5, scope: !4912)
!4980 = !DILocation(line: 1944, column: 15, scope: !4912)
!4981 = !DILocation(line: 1944, column: 20, scope: !4912)
!4982 = !DILocation(line: 1944, column: 20, scope: !4912, atomGroup: 8, atomRank: 2)
!4983 = !DILocation(line: 1944, column: 20, scope: !4912, atomGroup: 8, atomRank: 1)
!4984 = !DILocation(line: 1945, column: 15, scope: !4912)
!4985 = !DILocation(line: 1945, column: 15, scope: !4912, atomGroup: 9, atomRank: 2)
!4986 = !DILocation(line: 1945, column: 15, scope: !4912, atomGroup: 9, atomRank: 1)
!4987 = !DILocation(line: 1946, column: 27, scope: !4912)
!4988 = !DILocation(line: 1946, column: 36, scope: !4912)
!4989 = !DILocation(line: 1946, column: 48, scope: !4912)
!4990 = !DILocation(line: 1946, column: 57, scope: !4912)
!4991 = !DILocation(line: 1946, column: 66, scope: !4912)
!4992 = !DILocation(line: 1946, column: 64, scope: !4912)
!4993 = !DILocation(line: 1946, column: 87, scope: !4912)
!4994 = !DILocation(line: 1946, column: 102, scope: !4912)
!4995 = !DILocation(line: 1946, column: 44, scope: !4912)
!4996 = !DILocation(line: 1946, column: 84, scope: !4912, atomGroup: 10, atomRank: 2)
!4997 = !DILocation(line: 1946, column: 5, scope: !4912, atomGroup: 10, atomRank: 1)
!4998 = !DILocation(line: 1947, column: 1, scope: !4912, atomGroup: 11, atomRank: 1)
!4999 = distinct !DISubprogram(name: "EftTexSet_Keep32", scope: !2, file: !2, line: 1950, type: !5000, scopeLine: 1950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5002, keyInstructions: true)
!5000 = !DISubroutineType(types: !5001)
!5001 = !{null, !486, !33, !33}
!5002 = !{!5003, !5004, !5005, !5006}
!5003 = !DILocalVariable(name: "set", arg: 1, scope: !4999, file: !2, line: 1950, type: !486)
!5004 = !DILocalVariable(name: "tcc", arg: 2, scope: !4999, file: !2, line: 1950, type: !33)
!5005 = !DILocalVariable(name: "tfx", arg: 3, scope: !4999, file: !2, line: 1950, type: !33)
!5006 = !DILocalVariable(name: "i", scope: !4999, file: !2, line: 1951, type: !33)
!5007 = !DILocation(line: 0, scope: !4999)
!5008 = !DILocation(line: 1953, column: 26, scope: !5009)
!5009 = distinct !DILexicalBlock(scope: !4999, file: !2, line: 1953, column: 5)
!5010 = !DILocation(line: 1953, column: 19, scope: !5009, atomGroup: 379, atomRank: 1)
!5011 = !DILocation(line: 1953, column: 5, scope: !4999, atomGroup: 380, atomRank: 1)
!5012 = !DILocation(line: 1954, column: 44, scope: !5013)
!5013 = distinct !DILexicalBlock(scope: !5009, file: !2, line: 1953, column: 38)
!5014 = !DILocation(line: 1954, column: 28, scope: !5013, atomGroup: 4, atomRank: 2)
!5015 = !DILocation(line: 1954, column: 26, scope: !5013, atomGroup: 4, atomRank: 1)
!5016 = !DILocation(line: 1953, column: 34, scope: !5009, atomGroup: 5, atomRank: 2)
!5017 = !DILocation(line: 1953, column: 19, scope: !5009, atomGroup: 2, atomRank: 1)
!5018 = !DILocation(line: 1953, column: 5, scope: !4999, atomGroup: 3, atomRank: 1)
!5019 = distinct !{!5019, !5020, !5021}
!5020 = !DILocation(line: 1953, column: 5, scope: !4999)
!5021 = !DILocation(line: 1955, column: 5, scope: !4999)
!5022 = !DILocation(line: 1956, column: 1, scope: !4999, atomGroup: 7, atomRank: 1)
!5023 = distinct !DISubprogram(name: "EftTexSet_Keep4", scope: !2, file: !2, line: 1959, type: !5024, scopeLine: 1959, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5033, keyInstructions: true)
!5024 = !DISubroutineType(types: !5025)
!5025 = !{null, !5026, !33, !33}
!5026 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5027, size: 64)
!5027 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTexSet4", file: !42, line: 101, baseType: !5028)
!5028 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTexSet4", file: !42, line: 98, size: 576, elements: !5029)
!5029 = !{!5030, !5032}
!5030 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !5028, file: !42, line: 99, baseType: !5031, size: 512)
!5031 = !DICompositeType(tag: DW_TAG_array_type, baseType: !451, size: 512, elements: !58)
!5032 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5028, file: !42, line: 100, baseType: !33, size: 32, offset: 512)
!5033 = !{!5034, !5035, !5036, !5037}
!5034 = !DILocalVariable(name: "set", arg: 1, scope: !5023, file: !2, line: 1959, type: !5026)
!5035 = !DILocalVariable(name: "tcc", arg: 2, scope: !5023, file: !2, line: 1959, type: !33)
!5036 = !DILocalVariable(name: "tfx", arg: 3, scope: !5023, file: !2, line: 1959, type: !33)
!5037 = !DILocalVariable(name: "i", scope: !5023, file: !2, line: 1960, type: !33)
!5038 = !DILocation(line: 0, scope: !5023)
!5039 = !DILocation(line: 1962, column: 26, scope: !5040)
!5040 = distinct !DILexicalBlock(scope: !5023, file: !2, line: 1962, column: 5)
!5041 = !DILocation(line: 1962, column: 19, scope: !5040, atomGroup: 381, atomRank: 1)
!5042 = !DILocation(line: 1962, column: 5, scope: !5023, atomGroup: 382, atomRank: 1)
!5043 = !DILocation(line: 1963, column: 44, scope: !5044)
!5044 = distinct !DILexicalBlock(scope: !5040, file: !2, line: 1962, column: 38)
!5045 = !DILocation(line: 1963, column: 28, scope: !5044, atomGroup: 4, atomRank: 2)
!5046 = !DILocation(line: 1963, column: 26, scope: !5044, atomGroup: 4, atomRank: 1)
!5047 = !DILocation(line: 1962, column: 34, scope: !5040, atomGroup: 5, atomRank: 2)
!5048 = !DILocation(line: 1962, column: 19, scope: !5040, atomGroup: 2, atomRank: 1)
!5049 = !DILocation(line: 1962, column: 5, scope: !5023, atomGroup: 3, atomRank: 1)
!5050 = distinct !{!5050, !5051, !5052}
!5051 = !DILocation(line: 1962, column: 5, scope: !5023)
!5052 = !DILocation(line: 1964, column: 5, scope: !5023)
!5053 = !DILocation(line: 1965, column: 1, scope: !5023, atomGroup: 7, atomRank: 1)
!5054 = distinct !DISubprogram(name: "EftTexSet_Keep8", scope: !2, file: !2, line: 1968, type: !5055, scopeLine: 1968, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5064, keyInstructions: true)
!5055 = !DISubroutineType(types: !5056)
!5056 = !{null, !5057, !33, !33}
!5057 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5058, size: 64)
!5058 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTexSet8", file: !42, line: 106, baseType: !5059)
!5059 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTexSet8", file: !42, line: 103, size: 1088, elements: !5060)
!5060 = !{!5061, !5063}
!5061 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !5059, file: !42, line: 104, baseType: !5062, size: 1024)
!5062 = !DICompositeType(tag: DW_TAG_array_type, baseType: !451, size: 1024, elements: !471)
!5063 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5059, file: !42, line: 105, baseType: !33, size: 32, offset: 1024)
!5064 = !{!5065, !5066, !5067, !5068}
!5065 = !DILocalVariable(name: "set", arg: 1, scope: !5054, file: !2, line: 1968, type: !5057)
!5066 = !DILocalVariable(name: "tcc", arg: 2, scope: !5054, file: !2, line: 1968, type: !33)
!5067 = !DILocalVariable(name: "tfx", arg: 3, scope: !5054, file: !2, line: 1968, type: !33)
!5068 = !DILocalVariable(name: "i", scope: !5054, file: !2, line: 1969, type: !33)
!5069 = !DILocation(line: 0, scope: !5054)
!5070 = !DILocation(line: 1971, column: 26, scope: !5071)
!5071 = distinct !DILexicalBlock(scope: !5054, file: !2, line: 1971, column: 5)
!5072 = !DILocation(line: 1971, column: 19, scope: !5071, atomGroup: 383, atomRank: 1)
!5073 = !DILocation(line: 1971, column: 5, scope: !5054, atomGroup: 384, atomRank: 1)
!5074 = !DILocation(line: 1972, column: 44, scope: !5075)
!5075 = distinct !DILexicalBlock(scope: !5071, file: !2, line: 1971, column: 38)
!5076 = !DILocation(line: 1972, column: 28, scope: !5075, atomGroup: 4, atomRank: 2)
!5077 = !DILocation(line: 1972, column: 26, scope: !5075, atomGroup: 4, atomRank: 1)
!5078 = !DILocation(line: 1971, column: 34, scope: !5071, atomGroup: 5, atomRank: 2)
!5079 = !DILocation(line: 1971, column: 19, scope: !5071, atomGroup: 2, atomRank: 1)
!5080 = !DILocation(line: 1971, column: 5, scope: !5054, atomGroup: 3, atomRank: 1)
!5081 = distinct !{!5081, !5082, !5083}
!5082 = !DILocation(line: 1971, column: 5, scope: !5054)
!5083 = !DILocation(line: 1973, column: 5, scope: !5054)
!5084 = !DILocation(line: 1974, column: 1, scope: !5054, atomGroup: 7, atomRank: 1)
!5085 = distinct !DISubprogram(name: "EftTexSet_Keep16", scope: !2, file: !2, line: 1977, type: !5086, scopeLine: 1977, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5095, keyInstructions: true)
!5086 = !DISubroutineType(types: !5087)
!5087 = !{null, !5088, !33, !33}
!5088 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5089, size: 64)
!5089 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTexSet16", file: !42, line: 111, baseType: !5090)
!5090 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTexSet16", file: !42, line: 108, size: 2112, elements: !5091)
!5091 = !{!5092, !5094}
!5092 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !5090, file: !42, line: 109, baseType: !5093, size: 2048)
!5093 = !DICompositeType(tag: DW_TAG_array_type, baseType: !451, size: 2048, elements: !293)
!5094 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5090, file: !42, line: 110, baseType: !33, size: 32, offset: 2048)
!5095 = !{!5096, !5097, !5098, !5099}
!5096 = !DILocalVariable(name: "set", arg: 1, scope: !5085, file: !2, line: 1977, type: !5088)
!5097 = !DILocalVariable(name: "tcc", arg: 2, scope: !5085, file: !2, line: 1977, type: !33)
!5098 = !DILocalVariable(name: "tfx", arg: 3, scope: !5085, file: !2, line: 1977, type: !33)
!5099 = !DILocalVariable(name: "i", scope: !5085, file: !2, line: 1978, type: !33)
!5100 = !DILocation(line: 0, scope: !5085)
!5101 = !DILocation(line: 1980, column: 26, scope: !5102)
!5102 = distinct !DILexicalBlock(scope: !5085, file: !2, line: 1980, column: 5)
!5103 = !DILocation(line: 1980, column: 19, scope: !5102, atomGroup: 385, atomRank: 1)
!5104 = !DILocation(line: 1980, column: 5, scope: !5085, atomGroup: 386, atomRank: 1)
!5105 = !DILocation(line: 1981, column: 44, scope: !5106)
!5106 = distinct !DILexicalBlock(scope: !5102, file: !2, line: 1980, column: 38)
!5107 = !DILocation(line: 1981, column: 28, scope: !5106, atomGroup: 4, atomRank: 2)
!5108 = !DILocation(line: 1981, column: 26, scope: !5106, atomGroup: 4, atomRank: 1)
!5109 = !DILocation(line: 1980, column: 34, scope: !5102, atomGroup: 5, atomRank: 2)
!5110 = !DILocation(line: 1980, column: 19, scope: !5102, atomGroup: 2, atomRank: 1)
!5111 = !DILocation(line: 1980, column: 5, scope: !5085, atomGroup: 3, atomRank: 1)
!5112 = distinct !{!5112, !5113, !5114}
!5113 = !DILocation(line: 1980, column: 5, scope: !5085)
!5114 = !DILocation(line: 1982, column: 5, scope: !5085)
!5115 = !DILocation(line: 1983, column: 1, scope: !5085, atomGroup: 7, atomRank: 1)
!5116 = distinct !DISubprogram(name: "EftVram_UploadAll", scope: !2, file: !2, line: 1986, type: !221, scopeLine: 1986, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5117, keyInstructions: true)
!5117 = !{!5118, !5119, !5122, !5123}
!5118 = !DILocalVariable(name: "i", scope: !5116, file: !2, line: 1987, type: !65)
!5119 = !DILocalVariable(name: "e", scope: !5120, file: !2, line: 1990, type: !1352)
!5120 = distinct !DILexicalBlock(scope: !5121, file: !2, line: 1989, column: 43)
!5121 = distinct !DILexicalBlock(scope: !5116, file: !2, line: 1989, column: 5)
!5122 = !DILocalVariable(name: "clutBlock", scope: !5120, file: !2, line: 1991, type: !33)
!5123 = !DILocalVariable(name: "imageBlock", scope: !5120, file: !2, line: 1992, type: !33)
!5124 = !DILocation(line: 0, scope: !5116)
!5125 = !DILocation(line: 1989, column: 21, scope: !5121)
!5126 = !DILocation(line: 1989, column: 31, scope: !5121)
!5127 = !DILocation(line: 1989, column: 19, scope: !5121, atomGroup: 387, atomRank: 1)
!5128 = !DILocation(line: 1989, column: 5, scope: !5116, atomGroup: 388, atomRank: 1)
!5129 = !DILocation(line: 1990, column: 46, scope: !5120, atomGroup: 4, atomRank: 2)
!5130 = !DILocation(line: 0, scope: !5120)
!5131 = !DILocation(line: 1994, column: 16, scope: !5132)
!5132 = distinct !DILexicalBlock(scope: !5120, file: !2, line: 1994, column: 13)
!5133 = !DILocation(line: 1994, column: 22, scope: !5132)
!5134 = !DILocation(line: 1994, column: 22, scope: !5132, atomGroup: 7, atomRank: 2)
!5135 = !DILocation(line: 1994, column: 22, scope: !5132, atomGroup: 7, atomRank: 1)
!5136 = !DILocation(line: 1995, column: 29, scope: !5137)
!5137 = distinct !DILexicalBlock(scope: !5132, file: !2, line: 1994, column: 27)
!5138 = !DILocation(line: 1995, column: 29, scope: !5137, atomGroup: 8, atomRank: 2)
!5139 = !DILocation(line: 1996, column: 9, scope: !5137)
!5140 = !DILocation(line: 1997, column: 22, scope: !5141)
!5141 = distinct !DILexicalBlock(scope: !5120, file: !2, line: 1997, column: 13)
!5142 = !DILocation(line: 1997, column: 22, scope: !5141, atomGroup: 9, atomRank: 2)
!5143 = !DILocation(line: 1997, column: 22, scope: !5141, atomGroup: 9, atomRank: 1)
!5144 = !DILocation(line: 1998, column: 28, scope: !5145)
!5145 = distinct !DILexicalBlock(scope: !5141, file: !2, line: 1997, column: 27)
!5146 = !DILocation(line: 1998, column: 28, scope: !5145, atomGroup: 10, atomRank: 2)
!5147 = !DILocation(line: 1999, column: 9, scope: !5145)
!5148 = !DILocation(line: 2000, column: 27, scope: !5120)
!5149 = !DILocation(line: 2000, column: 24, scope: !5120)
!5150 = !DILocation(line: 2000, column: 9, scope: !5120)
!5151 = !DILocation(line: 1989, column: 39, scope: !5121, atomGroup: 11, atomRank: 2)
!5152 = !DILocation(line: 1989, column: 19, scope: !5121, atomGroup: 2, atomRank: 1)
!5153 = !DILocation(line: 1989, column: 5, scope: !5116, atomGroup: 3, atomRank: 1)
!5154 = distinct !{!5154, !5155, !5156}
!5155 = !DILocation(line: 1989, column: 5, scope: !5116)
!5156 = !DILocation(line: 2001, column: 5, scope: !5116)
!5157 = !DILocation(line: 2002, column: 1, scope: !5116, atomGroup: 13, atomRank: 1)
!5158 = !DISubprogram(name: "EftVram_Upload", scope: !2, file: !2, line: 147, type: !5159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5159 = !DISubroutineType(types: !5160)
!5160 = !{null, !1346, !33, !33}
!5161 = distinct !DISubprogram(name: "EftVram_Reset", scope: !2, file: !2, line: 2005, type: !221, scopeLine: 2005, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, keyInstructions: true)
!5162 = !DILocation(line: 2006, column: 5, scope: !5161)
!5163 = !DILocation(line: 2006, column: 15, scope: !5161)
!5164 = !DILocation(line: 2006, column: 25, scope: !5161, atomGroup: 1, atomRank: 1)
!5165 = !DILocation(line: 2007, column: 5, scope: !5161)
!5166 = !DILocation(line: 2007, column: 15, scope: !5161)
!5167 = !DILocation(line: 2007, column: 24, scope: !5161, atomGroup: 2, atomRank: 1)
!5168 = !DILocation(line: 2008, column: 5, scope: !5161)
!5169 = !DILocation(line: 2008, column: 15, scope: !5161)
!5170 = !DILocation(line: 2008, column: 21, scope: !5161, atomGroup: 3, atomRank: 1)
!5171 = !DILocation(line: 2010, column: 18, scope: !5161, atomGroup: 4, atomRank: 1)
!5172 = !DILocation(line: 2012, column: 1, scope: !5161, atomGroup: 5, atomRank: 1)
!5173 = distinct !DISubprogram(name: "EftTexSet_CheckCount", scope: !2, file: !2, line: 2015, type: !4631, scopeLine: 2015, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5174, keyInstructions: true)
!5174 = !{!5175, !5176}
!5175 = !DILocalVariable(name: "count", arg: 1, scope: !5173, file: !2, line: 2015, type: !33)
!5176 = !DILocalVariable(name: "max", arg: 2, scope: !5173, file: !2, line: 2015, type: !33)
!5177 = !DILocation(line: 0, scope: !5173)
!5178 = !DILocation(line: 2016, column: 1, scope: !5173, atomGroup: 1, atomRank: 1)
!5179 = distinct !DISubprogram(name: "EftTexSet_Load32", scope: !2, file: !2, line: 2019, type: !5180, scopeLine: 2019, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5182, keyInstructions: true)
!5180 = !DISubroutineType(types: !5181)
!5181 = !{null, !486, !142}
!5182 = !{!5183, !5184, !5185, !5193, !5194}
!5183 = !DILocalVariable(name: "set", arg: 1, scope: !5179, file: !2, line: 2019, type: !486)
!5184 = !DILocalVariable(name: "pack", arg: 2, scope: !5179, file: !2, line: 2019, type: !142)
!5185 = !DILocalVariable(name: "hdr", scope: !5179, file: !2, line: 2020, type: !5186)
!5186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5187, size: 32)
!5187 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAeTexPack", file: !42, line: 124, baseType: !5188)
!5188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAeTexPack", file: !42, line: 120, size: 160, elements: !5189)
!5189 = !{!5190, !5191, !5192}
!5190 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5188, file: !42, line: 121, baseType: !33, size: 32)
!5191 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !5188, file: !42, line: 122, baseType: !199, size: 96, offset: 32)
!5192 = !DIDerivedType(tag: DW_TAG_member, name: "images", scope: !5188, file: !42, line: 123, baseType: !456, size: 32, offset: 128)
!5193 = !DILocalVariable(name: "count", scope: !5179, file: !2, line: 2021, type: !33)
!5194 = !DILocalVariable(name: "i", scope: !5179, file: !2, line: 2022, type: !33)
!5195 = distinct !DIAssignID()
!5196 = !DILocation(line: 0, scope: !5179)
!5197 = !DILocation(line: 2020, column: 5, scope: !5179)
!5198 = !DILocation(line: 2024, column: 5, scope: !5179)
!5199 = !DILocation(line: 2025, column: 5, scope: !5179)
!5200 = !DILocation(line: 2026, column: 13, scope: !5179)
!5201 = !DILocation(line: 2026, column: 18, scope: !5179, atomGroup: 1, atomRank: 2)
!5202 = !DILocation(line: 2027, column: 10, scope: !5179)
!5203 = !DILocation(line: 2027, column: 16, scope: !5179, atomGroup: 2, atomRank: 1)
!5204 = !DILocation(line: 2029, column: 19, scope: !5205, atomGroup: 389, atomRank: 1)
!5205 = distinct !DILexicalBlock(scope: !5179, file: !2, line: 2029, column: 5)
!5206 = !DILocation(line: 2029, column: 5, scope: !5179, atomGroup: 390, atomRank: 1)
!5207 = !DILocation(line: 2030, column: 35, scope: !5208)
!5208 = distinct !DILexicalBlock(scope: !5205, file: !2, line: 2029, column: 38)
!5209 = !DILocation(line: 2030, column: 30, scope: !5208, atomGroup: 6, atomRank: 2)
!5210 = !DILocation(line: 2030, column: 9, scope: !5208)
!5211 = !DILocation(line: 2030, column: 21, scope: !5208)
!5212 = !DILocation(line: 2030, column: 27, scope: !5208, atomGroup: 6, atomRank: 1)
!5213 = !DILocation(line: 2031, column: 33, scope: !5208)
!5214 = !DILocation(line: 2031, column: 28, scope: !5208)
!5215 = !DILocation(line: 2031, column: 43, scope: !5208)
!5216 = !DILocation(line: 2031, column: 43, scope: !5208, atomGroup: 7, atomRank: 2)
!5217 = !DILocation(line: 2031, column: 26, scope: !5208, atomGroup: 7, atomRank: 1)
!5218 = !DILocation(line: 2029, column: 34, scope: !5205, atomGroup: 8, atomRank: 2)
!5219 = !DILocation(line: 2029, column: 26, scope: !5205)
!5220 = !DILocation(line: 2029, column: 19, scope: !5205, atomGroup: 4, atomRank: 1)
!5221 = !DILocation(line: 2029, column: 5, scope: !5179, atomGroup: 5, atomRank: 1)
!5222 = distinct !{!5222, !5223, !5224}
!5223 = !DILocation(line: 2029, column: 5, scope: !5179)
!5224 = !DILocation(line: 2032, column: 5, scope: !5179)
!5225 = !DILocation(line: 2033, column: 1, scope: !5179)
!5226 = !DILocation(line: 2033, column: 1, scope: !5179, atomGroup: 10, atomRank: 1)
!5227 = !DISubprogram(name: "Res_RelocateOffsets", scope: !2, file: !2, line: 127, type: !5228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5228 = !DISubroutineType(types: !5229)
!5229 = !{null, !142, !142, !142}
!5230 = distinct !DISubprogram(name: "EftTexSet_Load4", scope: !2, file: !2, line: 2036, type: !5231, scopeLine: 2036, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !29, retainedNodes: !5233, keyInstructions: true)
!5231 = !DISubroutineType(types: !5232)
!5232 = !{null, !5026, !142}
!5233 = !{!5234, !5235, !5236, !5237, !5238}
!5234 = !DILocalVariable(name: "set", arg: 1, scope: !5230, file: !2, line: 2036, type: !5026)
!5235 = !DILocalVariable(name: "pack", arg: 2, scope: !5230, file: !2, line: 2036, type: !142)
!5236 = !DILocalVariable(name: "hdr", scope: !5230, file: !2, line: 2037, type: !5186)
!5237 = !DILocalVariable(name: "count", scope: !5230, file: !2, line: 2038, type: !33)
!5238 = !DILocalVariable(name: "i", scope: !5230, file: !2, line: 2039, type: !33)
!5239 = distinct !DIAssignID()
!5240 = !DILocation(line: 0, scope: !5230)
!5241 = !DILocation(line: 2037, column: 5, scope: !5230)
!5242 = !DILocation(line: 2041, column: 5, scope: !5230)
!5243 = !DILocation(line: 2042, column: 5, scope: !5230)
!5244 = !DILocation(line: 2043, column: 13, scope: !5230)
!5245 = !DILocation(line: 2043, column: 18, scope: !5230, atomGroup: 1, atomRank: 2)
!5246 = !DILocation(line: 2044, column: 10, scope: !5230)
!5247 = !DILocation(line: 2044, column: 16, scope: !5230, atomGroup: 2, atomRank: 1)
!5248 = !DILocation(line: 2046, column: 19, scope: !5249, atomGroup: 391, atomRank: 1)
!5249 = distinct !DILexicalBlock(scope: !5230, file: !2, line: 2046, column: 5)
!5250 = !DILocation(line: 2046, column: 5, scope: !5230, atomGroup: 392, atomRank: 1)
!5251 = !DILocation(line: 2047, column: 35, scope: !5252)
!5252 = distinct !DILexicalBlock(scope: !5249, file: !2, line: 2046, column: 38)
!5253 = !DILocation(line: 2047, column: 30, scope: !5252, atomGroup: 6, atomRank: 2)
!5254 = !DILocation(line: 2047, column: 9, scope: !5252)
!5255 = !DILocation(line: 2047, column: 21, scope: !5252)
!5256 = !DILocation(line: 2047, column: 27, scope: !5252, atomGroup: 6, atomRank: 1)
!5257 = !DILocation(line: 2048, column: 33, scope: !5252)
!5258 = !DILocation(line: 2048, column: 28, scope: !5252)
!5259 = !DILocation(line: 2048, column: 43, scope: !5252)
!5260 = !DILocation(line: 2048, column: 43, scope: !5252, atomGroup: 7, atomRank: 2)
!5261 = !DILocation(line: 2048, column: 26, scope: !5252, atomGroup: 7, atomRank: 1)
!5262 = !DILocation(line: 2046, column: 34, scope: !5249, atomGroup: 8, atomRank: 2)
!5263 = !DILocation(line: 2046, column: 26, scope: !5249)
!5264 = !DILocation(line: 2046, column: 19, scope: !5249, atomGroup: 4, atomRank: 1)
!5265 = !DILocation(line: 2046, column: 5, scope: !5230, atomGroup: 5, atomRank: 1)
!5266 = distinct !{!5266, !5267, !5268}
!5267 = !DILocation(line: 2046, column: 5, scope: !5230)
!5268 = !DILocation(line: 2049, column: 5, scope: !5230)
!5269 = !DILocation(line: 2050, column: 1, scope: !5230)
!5270 = !DILocation(line: 2050, column: 1, scope: !5230, atomGroup: 10, atomRank: 1)
!5271 = !DISubprogram(name: "EftGfx_UpdateClipPlanes", scope: !2, file: !2, line: 105, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5272 = !DISubprogram(name: "EftGfx_GetClipPlanes", scope: !2, file: !2, line: 106, type: !5273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5273 = !DISubroutineType(types: !5274)
!5274 = !{!559}
!5275 = !DISubprogram(name: "ClipPoly_ClipPlane", scope: !2, file: !2, line: 103, type: !5276, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5276 = !DISubroutineType(types: !5277)
!5277 = !{!33, !3108, !559, !33}
!5278 = !DISubprogram(name: "ClipPoly_ProjectCur", scope: !2, file: !2, line: 104, type: !5279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5279 = !DISubroutineType(types: !5280)
!5280 = !{null, !2903, !559, !3108, !33}
!5281 = !DISubprogram(name: "Port_VramFull", scope: !2, file: !2, line: 1758, type: !5282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5282 = !DISubroutineType(types: !5283)
!5283 = !{null, !35, !35, !35}
