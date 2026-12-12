; ModuleID = '/src/src/battle/btl_pool.c'
source_filename = "/src/src/battle/btl_pool.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlPoolSlot = type { i32, i32, i32, i32 }

@gBtlPoolInitArg = external local_unnamed_addr global i32, align 4
@gBtlPool = external local_unnamed_addr global i32, align 4
@gPortExtraObjs = external local_unnamed_addr global i32, align 4
@sPortPoolPeak = internal unnamed_addr global [37 x i32] zeroinitializer, align 16, !dbg !0
@.str = private unnamed_addr constant [51 x i8] c"effect arena: number / size / most used / fighters\00", align 1, !dbg !10
@sPortArenaMem = internal unnamed_addr global i32 0, align 4, !dbg !17

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPool_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !43 {
    #dbg_value(i32 %0, !47, !DIExpression(), !49)
  store i32 %0, ptr @gBtlPoolInitArg, align 4, !dbg !50
  %2 = tail call ptr @Heap_Alloc(i32 noundef 608, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !51
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !52
  store ptr addrspace(271) %3, ptr @gBtlPool, align 4, !dbg !53
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 608) #8, !dbg !54
  %5 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !55
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 600, !dbg !56
  store i64 1022, ptr addrspace(271) %6, align 8, !dbg !57
  %7 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !58
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 600, !dbg !59
  %9 = load i64, ptr addrspace(271) %8, align 8, !dbg !60
  %10 = or i64 %9, 3072, !dbg !61
  store i64 %10, ptr addrspace(271) %8, align 8, !dbg !62
  %11 = tail call i32 @BtlPool_CalcArenaSize() #9, !dbg !63
    #dbg_value(i32 %11, !48, !DIExpression(), !49)
  %12 = load i32, ptr @gPortExtraObjs, align 4, !dbg !64
  %13 = icmp sgt i32 %12, 1, !dbg !67
  br i1 %13, label %14, label %17, !dbg !68

14:                                               ; preds = %1
  %15 = tail call i32 @Port_GameBigAlloc(i32 noundef %11) #8, !dbg !69
  %16 = inttoptr i32 %15 to ptr addrspace(271), !dbg !70
  br label %17, !dbg !64

17:                                               ; preds = %1, %14
  %18 = phi ptr addrspace(271) [ %16, %14 ], [ null, %1 ], !dbg !71
  %19 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !72
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 592, !dbg !73
  store ptr addrspace(271) %18, ptr addrspace(271) %20, align 8, !dbg !74
  %21 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !75
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 592, !dbg !77
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 8, !dbg !78
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !79
  br i1 %24, label %25, label %33, !dbg !80

25:                                               ; preds = %17
  %26 = tail call ptr @Heap_Alloc(i32 noundef %11, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !81
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !82
  %28 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !83
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 592, !dbg !84
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 8, !dbg !85
  %30 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !86
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 592
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 8, !dbg !87
  br label %33, !dbg !88

33:                                               ; preds = %17, %25
  %34 = phi ptr addrspace(271) [ %23, %17 ], [ %32, %25 ], !dbg !87
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !89
  %36 = tail call ptr @memset(ptr noundef %35, i32 noundef 0, i32 noundef %11) #8, !dbg !90
  tail call void @BtlPool_CarveArenas() #9, !dbg !91
    #dbg_value(i32 102400, !92, !DIExpression(), !100)
  %37 = load i32, ptr @gPortExtraObjs, align 4, !dbg !102
  %38 = mul i32 %37, 204800, !dbg !103
  %39 = add i32 %38, -204800, !dbg !103
    #dbg_value(i32 %39, !97, !DIExpression(), !100)
  %40 = icmp slt i32 %37, 2, !dbg !104
  br i1 %40, label %87, label %41, !dbg !106

41:                                               ; preds = %33
  %42 = tail call i32 @Port_GameBigAlloc(i32 noundef %39) #8, !dbg !107
  %43 = inttoptr i32 %42 to ptr addrspace(271), !dbg !108
  store ptr addrspace(271) %43, ptr @sPortArenaMem, align 4, !dbg !109
  %44 = icmp eq i32 %42, 0, !dbg !110
  br i1 %44, label %45, label %48, !dbg !112

45:                                               ; preds = %41
  %46 = tail call ptr @Heap_Alloc(i32 noundef %39, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !113
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !115
  store ptr addrspace(271) %47, ptr @sPortArenaMem, align 4, !dbg !116
  br label %48, !dbg !117

48:                                               ; preds = %45, %41
  %49 = phi ptr addrspace(271) [ %47, %45 ], [ %43, %41 ], !dbg !118
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !118
  %51 = tail call ptr @memset(ptr noundef %50, i32 noundef 0, i32 noundef %39) #8, !dbg !119
    #dbg_value(i32 1, !99, !DIExpression(), !100)
    #dbg_value(ptr addrspace(271) poison, !98, !DIExpression(), !100)
  %52 = load i32, ptr @gPortExtraObjs, align 4, !dbg !120
  %53 = icmp sgt i32 %52, 1, !dbg !122
  br i1 %53, label %54, label %87, !dbg !123

54:                                               ; preds = %48
  %55 = load ptr addrspace(271), ptr @sPortArenaMem, align 4, !dbg !124
    #dbg_value(ptr addrspace(271) %55, !98, !DIExpression(), !100)
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !125
  br label %57, !dbg !127

57:                                               ; preds = %57, %54
  %58 = phi i64 [ 1, %54 ], [ %83, %57 ]
  %59 = phi ptr [ %56, %54 ], [ %82, %57 ]
    #dbg_value(i64 %58, !99, !DIExpression(), !100)
  %60 = shl nuw nsw i64 %58, 1, !dbg !128
  %61 = shl i64 3072, %60, !dbg !129
  %62 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !130
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 600, !dbg !131
  %64 = load i64, ptr addrspace(271) %63, align 8, !dbg !132
  %65 = or i64 %64, %61, !dbg !133
  store i64 %65, ptr addrspace(271) %63, align 8, !dbg !134
  %66 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !135
  %67 = trunc nuw nsw i64 %60 to i32, !dbg !135
  %68 = getelementptr inbounds nuw %struct.BtlPoolSlot, ptr addrspace(271) %66, i32 %67, !dbg !135
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 144, !dbg !135
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !136
    #dbg_value(ptr %70, !137, !DIExpression(), !154)
    #dbg_value(i32 102400, !152, !DIExpression(), !154)
    #dbg_value(ptr %59, !153, !DIExpression(), !154)
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 8, !dbg !156
  store i32 102400, ptr %71, align 4, !dbg !157
  %72 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !158
  store ptr addrspace(271) %72, ptr %70, align 4, !dbg !159
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !160
  store ptr addrspace(271) %72, ptr %73, align 4, !dbg !161
  %74 = getelementptr inbounds nuw i8, ptr %59, i64 102400, !dbg !162
    #dbg_value(ptr addrspace(271) poison, !98, !DIExpression(), !100)
  %75 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !163
  %76 = getelementptr inbounds nuw %struct.BtlPoolSlot, ptr addrspace(271) %75, i32 %67, !dbg !163
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 160, !dbg !163
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !164
    #dbg_value(ptr %78, !137, !DIExpression(), !165)
    #dbg_value(i32 102400, !152, !DIExpression(), !165)
    #dbg_value(ptr %74, !153, !DIExpression(), !165)
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 8, !dbg !167
  store i32 102400, ptr %79, align 4, !dbg !168
  %80 = addrspacecast ptr %74 to ptr addrspace(271), !dbg !169
  store ptr addrspace(271) %80, ptr %78, align 4, !dbg !170
  %81 = getelementptr inbounds nuw i8, ptr %78, i64 4, !dbg !171
  store ptr addrspace(271) %80, ptr %81, align 4, !dbg !172
  %82 = getelementptr inbounds nuw i8, ptr %59, i64 204800, !dbg !173
  %83 = add nuw nsw i64 %58, 1, !dbg !174
    #dbg_value(i64 %83, !99, !DIExpression(), !100)
  %84 = load i32, ptr @gPortExtraObjs, align 4, !dbg !120
  %85 = sext i32 %84 to i64, !dbg !175
  %86 = icmp slt i64 %83, %85, !dbg !175
  br i1 %86, label %57, label %87, !dbg !176, !llvm.loop !177

87:                                               ; preds = %57, %33, %48
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 204800, -2147483648) i32 @BtlPool_CalcArenaSize() local_unnamed_addr #2 !dbg !190 {
    #dbg_value(i32 0, !194, !DIExpression(), !195)
  %1 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !196
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !198
  %3 = load i64, ptr addrspace(271) %2, align 8, !dbg !198
  %4 = and i64 %3, 2, !dbg !199
  %5 = icmp eq i64 %4, 0, !dbg !200
  br i1 %5, label %12, label %6, !dbg !201

6:                                                ; preds = %0
    #dbg_value(i32 0, !27, !DIExpression(), !202)
  %7 = load i32, ptr @gPortExtraObjs, align 4, !dbg !205
  %8 = icmp sgt i32 %7, 1, !dbg !206
  br i1 %8, label %9, label %12, !dbg !207

9:                                                ; preds = %6
  %10 = shl i32 %7, 8, !dbg !208
  %11 = add i32 %10, 40704, !dbg !209
    #dbg_value(i32 %7, !210, !DIExpression(DW_OP_constu, 8, DW_OP_shl, DW_OP_plus_uconst, 40704, DW_OP_stack_value), !213)
  br label %12, !dbg !215

12:                                               ; preds = %9, %6, %0
  %13 = phi i32 [ 0, %0 ], [ 40960, %6 ], [ %11, %9 ], !dbg !195
    #dbg_value(i32 %13, !194, !DIExpression(), !195)
  %14 = and i64 %3, 4, !dbg !217
  %15 = icmp eq i64 %14, 0, !dbg !219
  br i1 %15, label %23, label %16, !dbg !220

16:                                               ; preds = %12
    #dbg_value(i32 1, !27, !DIExpression(), !221)
  %17 = load i32, ptr @gPortExtraObjs, align 4, !dbg !224
  %18 = icmp sgt i32 %17, 1, !dbg !225
  %19 = mul i32 %17, 49152, !dbg !226
  %20 = add i32 %19, 1077248, !dbg !226
  %21 = select i1 %18, i32 %20, i32 1126400, !dbg !226
    #dbg_value(i32 %21, !210, !DIExpression(), !227)
  %22 = add nuw nsw i32 %21, %13, !dbg !229
    #dbg_value(i32 %22, !194, !DIExpression(), !195)
  br label %23, !dbg !230

23:                                               ; preds = %16, %12
  %24 = phi i32 [ %22, %16 ], [ %13, %12 ], !dbg !195
    #dbg_value(i32 %24, !194, !DIExpression(), !195)
  %25 = and i64 %3, 8, !dbg !231
  %26 = icmp eq i64 %25, 0, !dbg !233
  %27 = add nuw nsw i32 %24, 122880, !dbg !234
  %28 = select i1 %26, i32 %24, i32 %27, !dbg !234
    #dbg_value(i32 %28, !194, !DIExpression(), !195)
  %29 = and i64 %3, 16, !dbg !235
  %30 = icmp eq i64 %29, 0, !dbg !237
  br i1 %30, label %38, label %31, !dbg !238

31:                                               ; preds = %23
    #dbg_value(i32 3, !27, !DIExpression(), !239)
  %32 = load i32, ptr @gPortExtraObjs, align 4, !dbg !242
  %33 = icmp sgt i32 %32, 1, !dbg !243
  %34 = shl i32 %32, 11, !dbg !244
  %35 = add i32 %34, 3072, !dbg !244
  %36 = select i1 %33, i32 %35, i32 5120, !dbg !244
    #dbg_value(i32 %36, !210, !DIExpression(), !245)
  %37 = add nuw nsw i32 %36, %28, !dbg !247
    #dbg_value(i32 %37, !194, !DIExpression(), !195)
  br label %38, !dbg !248

38:                                               ; preds = %31, %23
  %39 = phi i32 [ %37, %31 ], [ %28, %23 ], !dbg !195
    #dbg_value(i32 %39, !194, !DIExpression(), !195)
  %40 = and i64 %3, 32, !dbg !249
  %41 = icmp eq i64 %40, 0, !dbg !251
  %42 = add nuw nsw i32 %39, 102400, !dbg !252
  %43 = select i1 %41, i32 %39, i32 %42, !dbg !252
    #dbg_value(i32 %43, !194, !DIExpression(), !195)
  %44 = and i64 %3, 64, !dbg !253
  %45 = icmp eq i64 %44, 0, !dbg !255
  %46 = add nuw nsw i32 %43, 102400, !dbg !256
  %47 = select i1 %45, i32 %43, i32 %46, !dbg !256
    #dbg_value(i32 %47, !194, !DIExpression(), !195)
  %48 = and i64 %3, 128, !dbg !257
  %49 = icmp eq i64 %48, 0, !dbg !259
  br i1 %49, label %57, label %50, !dbg !260

50:                                               ; preds = %38
    #dbg_value(i32 6, !27, !DIExpression(), !261)
  %51 = load i32, ptr @gPortExtraObjs, align 4, !dbg !264
  %52 = icmp sgt i32 %51, 1, !dbg !265
  %53 = shl i32 %51, 8, !dbg !266
  %54 = add i32 %53, 768, !dbg !266
  %55 = select i1 %52, i32 %54, i32 1024, !dbg !266
    #dbg_value(i32 %55, !210, !DIExpression(), !267)
  %56 = add nuw nsw i32 %55, %47, !dbg !269
    #dbg_value(i32 %56, !194, !DIExpression(), !195)
  br label %57, !dbg !270

57:                                               ; preds = %50, %38
  %58 = phi i32 [ %56, %50 ], [ %47, %38 ], !dbg !195
    #dbg_value(i32 %58, !194, !DIExpression(), !195)
  %59 = and i64 %3, 256, !dbg !271
  %60 = icmp eq i64 %59, 0, !dbg !273
  %61 = add nuw nsw i32 %58, 102400, !dbg !274
  %62 = select i1 %60, i32 %58, i32 %61, !dbg !274
    #dbg_value(i32 %62, !194, !DIExpression(), !195)
  %63 = and i64 %3, 512, !dbg !275
  %64 = icmp eq i64 %63, 0, !dbg !277
    #dbg_value(i32 poison, !194, !DIExpression(), !195)
    #dbg_value(i32 102400, !210, !DIExpression(), !278)
  %65 = select i1 %64, i32 204800, i32 307200, !dbg !280
  %66 = add i32 %62, %65, !dbg !280
    #dbg_value(i32 %66, !194, !DIExpression(), !195)
  ret i32 %66, !dbg !281
}

; Function Attrs: noimplicitfloat
declare !dbg !282 dso_local i32 @Port_GameBigAlloc(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPool_CarveArenas() local_unnamed_addr #3 !dbg !285 {
  %1 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !351
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 592, !dbg !352
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !353
    #dbg_value(ptr addrspace(271) %3, !287, !DIExpression(), !354)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 600, !dbg !355
  %5 = load i64, ptr addrspace(271) %4, align 8, !dbg !355
  %6 = and i64 %5, 2, !dbg !356
  %7 = icmp eq i64 %6, 0, !dbg !357
  br i1 %7, label %24, label %8, !dbg !358

8:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !288, !DIExpression(), !359)
    #dbg_value(i32 0, !27, !DIExpression(), !360)
  %9 = load i32, ptr @gPortExtraObjs, align 4, !dbg !362
  %10 = icmp sgt i32 %9, 1, !dbg !363
  %11 = shl i32 %9, 8, !dbg !364
  %12 = add i32 %11, 40704, !dbg !364
  %13 = select i1 %10, i32 %12, i32 40960, !dbg !364
    #dbg_value(i32 %13, !292, !DIExpression(), !359)
    #dbg_value(ptr addrspace(271) %1, !293, !DIExpression(), !359)
  %14 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !365
  %15 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !366
    #dbg_value(ptr %14, !137, !DIExpression(), !367)
    #dbg_value(i32 %13, !152, !DIExpression(), !367)
    #dbg_value(ptr %15, !153, !DIExpression(), !367)
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !369
  store i32 %13, ptr %16, align 4, !dbg !370
  store ptr addrspace(271) %3, ptr %14, align 4, !dbg !371
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !372
  store ptr addrspace(271) %3, ptr %17, align 4, !dbg !373
  %18 = zext nneg i32 %13 to i64, !dbg !374
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 %18, !dbg !375
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !376
    #dbg_value(ptr addrspace(271) %20, !287, !DIExpression(), !354)
  %21 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !377
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 600
  %23 = load i64, ptr addrspace(271) %22, align 8, !dbg !378
  br label %24, !dbg !379

24:                                               ; preds = %8, %0
  %25 = phi i64 [ %23, %8 ], [ %5, %0 ], !dbg !378
  %26 = phi ptr addrspace(271) [ %21, %8 ], [ %1, %0 ], !dbg !377
  %27 = phi ptr addrspace(271) [ %20, %8 ], [ %3, %0 ], !dbg !354
    #dbg_value(ptr addrspace(271) %27, !287, !DIExpression(), !354)
  %28 = and i64 %25, 4, !dbg !380
  %29 = icmp eq i64 %28, 0, !dbg !381
  br i1 %29, label %47, label %30, !dbg !382

30:                                               ; preds = %24
    #dbg_value(ptr addrspace(271) %27, !295, !DIExpression(), !383)
    #dbg_value(i32 1, !27, !DIExpression(), !384)
  %31 = load i32, ptr @gPortExtraObjs, align 4, !dbg !386
  %32 = icmp sgt i32 %31, 1, !dbg !387
  %33 = mul i32 %31, 49152, !dbg !388
  %34 = add i32 %33, 1077248, !dbg !388
  %35 = select i1 %32, i32 %34, i32 1126400, !dbg !388
    #dbg_value(i32 %35, !299, !DIExpression(), !383)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !389
    #dbg_value(ptr addrspace(271) %36, !300, !DIExpression(), !383)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !390
  %38 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !391
    #dbg_value(ptr %37, !137, !DIExpression(), !392)
    #dbg_value(i32 %35, !152, !DIExpression(), !392)
    #dbg_value(ptr %38, !153, !DIExpression(), !392)
  %39 = getelementptr inbounds nuw i8, ptr %37, i64 8, !dbg !394
  store i32 %35, ptr %39, align 4, !dbg !395
  store ptr addrspace(271) %27, ptr %37, align 4, !dbg !396
  %40 = getelementptr inbounds nuw i8, ptr %37, i64 4, !dbg !397
  store ptr addrspace(271) %27, ptr %40, align 4, !dbg !398
  %41 = zext nneg i32 %35 to i64, !dbg !399
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 %41, !dbg !400
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !401
    #dbg_value(ptr addrspace(271) %43, !287, !DIExpression(), !354)
  %44 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !402
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 600
  %46 = load i64, ptr addrspace(271) %45, align 8, !dbg !403
  br label %47, !dbg !404

47:                                               ; preds = %30, %24
  %48 = phi i64 [ %46, %30 ], [ %25, %24 ], !dbg !403
  %49 = phi ptr addrspace(271) [ %44, %30 ], [ %26, %24 ], !dbg !402
  %50 = phi ptr addrspace(271) [ %43, %30 ], [ %27, %24 ], !dbg !354
    #dbg_value(ptr addrspace(271) %50, !287, !DIExpression(), !354)
  %51 = and i64 %48, 8, !dbg !405
  %52 = icmp eq i64 %51, 0, !dbg !406
  br i1 %52, label %64, label %53, !dbg !407

53:                                               ; preds = %47
    #dbg_value(ptr addrspace(271) %50, !301, !DIExpression(), !408)
    #dbg_value(i32 2, !27, !DIExpression(), !409)
    #dbg_value(i32 122880, !305, !DIExpression(), !408)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !411
    #dbg_value(ptr addrspace(271) %54, !306, !DIExpression(), !408)
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !412
  %56 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !413
    #dbg_value(ptr %55, !137, !DIExpression(), !414)
    #dbg_value(i32 122880, !152, !DIExpression(), !414)
    #dbg_value(ptr %56, !153, !DIExpression(), !414)
  %57 = getelementptr inbounds nuw i8, ptr %55, i64 8, !dbg !416
  store i32 122880, ptr %57, align 4, !dbg !417
  store ptr addrspace(271) %50, ptr %55, align 4, !dbg !418
  %58 = getelementptr inbounds nuw i8, ptr %55, i64 4, !dbg !419
  store ptr addrspace(271) %50, ptr %58, align 4, !dbg !420
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 122880, !dbg !421
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !422
    #dbg_value(ptr addrspace(271) %60, !287, !DIExpression(), !354)
  %61 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !423
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 600
  %63 = load i64, ptr addrspace(271) %62, align 8, !dbg !424
  br label %64, !dbg !425

64:                                               ; preds = %53, %47
  %65 = phi i64 [ %63, %53 ], [ %48, %47 ], !dbg !424
  %66 = phi ptr addrspace(271) [ %61, %53 ], [ %49, %47 ], !dbg !423
  %67 = phi ptr addrspace(271) [ %60, %53 ], [ %50, %47 ], !dbg !354
    #dbg_value(ptr addrspace(271) %67, !287, !DIExpression(), !354)
  %68 = and i64 %65, 16, !dbg !426
  %69 = icmp eq i64 %68, 0, !dbg !427
  br i1 %69, label %87, label %70, !dbg !428

70:                                               ; preds = %64
    #dbg_value(ptr addrspace(271) %67, !307, !DIExpression(), !429)
    #dbg_value(i32 3, !27, !DIExpression(), !430)
  %71 = load i32, ptr @gPortExtraObjs, align 4, !dbg !432
  %72 = icmp sgt i32 %71, 1, !dbg !433
  %73 = shl i32 %71, 11, !dbg !434
  %74 = add i32 %73, 3072, !dbg !434
  %75 = select i1 %72, i32 %74, i32 5120, !dbg !434
    #dbg_value(i32 %75, !311, !DIExpression(), !429)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 48, !dbg !435
    #dbg_value(ptr addrspace(271) %76, !312, !DIExpression(), !429)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !436
  %78 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !437
    #dbg_value(ptr %77, !137, !DIExpression(), !438)
    #dbg_value(i32 %75, !152, !DIExpression(), !438)
    #dbg_value(ptr %78, !153, !DIExpression(), !438)
  %79 = getelementptr inbounds nuw i8, ptr %77, i64 8, !dbg !440
  store i32 %75, ptr %79, align 4, !dbg !441
  store ptr addrspace(271) %67, ptr %77, align 4, !dbg !442
  %80 = getelementptr inbounds nuw i8, ptr %77, i64 4, !dbg !443
  store ptr addrspace(271) %67, ptr %80, align 4, !dbg !444
  %81 = zext nneg i32 %75 to i64, !dbg !445
  %82 = getelementptr inbounds nuw i8, ptr %78, i64 %81, !dbg !446
  %83 = addrspacecast ptr %82 to ptr addrspace(271), !dbg !447
    #dbg_value(ptr addrspace(271) %83, !287, !DIExpression(), !354)
  %84 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !448
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 600
  %86 = load i64, ptr addrspace(271) %85, align 8, !dbg !449
  br label %87, !dbg !450

87:                                               ; preds = %70, %64
  %88 = phi i64 [ %86, %70 ], [ %65, %64 ], !dbg !449
  %89 = phi ptr addrspace(271) [ %84, %70 ], [ %66, %64 ], !dbg !448
  %90 = phi ptr addrspace(271) [ %83, %70 ], [ %67, %64 ], !dbg !354
    #dbg_value(ptr addrspace(271) %90, !287, !DIExpression(), !354)
  %91 = and i64 %88, 32, !dbg !451
  %92 = icmp eq i64 %91, 0, !dbg !452
  br i1 %92, label %116, label %93, !dbg !453

93:                                               ; preds = %87
    #dbg_value(ptr addrspace(271) %90, !313, !DIExpression(), !454)
    #dbg_value(i32 4, !27, !DIExpression(), !455)
    #dbg_value(i32 102400, !317, !DIExpression(), !454)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 64, !dbg !457
    #dbg_value(ptr addrspace(271) %94, !318, !DIExpression(), !454)
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !458
  %96 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !459
    #dbg_value(ptr %95, !137, !DIExpression(), !460)
    #dbg_value(i32 102400, !152, !DIExpression(), !460)
    #dbg_value(ptr %96, !153, !DIExpression(), !460)
  %97 = getelementptr inbounds nuw i8, ptr %95, i64 8, !dbg !462
  store i32 102400, ptr %97, align 4, !dbg !463
  store ptr addrspace(271) %90, ptr %95, align 4, !dbg !464
  %98 = getelementptr inbounds nuw i8, ptr %95, i64 4, !dbg !465
  store ptr addrspace(271) %90, ptr %98, align 4, !dbg !466
  %99 = getelementptr inbounds nuw i8, ptr %96, i64 102400, !dbg !467
  %100 = addrspacecast ptr %99 to ptr addrspace(271), !dbg !468
    #dbg_value(ptr addrspace(271) %100, !287, !DIExpression(), !354)
  %101 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !469
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 600
  %103 = load i64, ptr addrspace(271) %102, align 8, !dbg !470
  %104 = and i64 %103, 32, !dbg !471
  %105 = icmp eq i64 %104, 0, !dbg !472
  br i1 %105, label %116, label %106, !dbg !473

106:                                              ; preds = %93
    #dbg_value(ptr addrspace(271) %100, !319, !DIExpression(), !474)
    #dbg_value(i32 5, !27, !DIExpression(), !475)
    #dbg_value(i32 102400, !323, !DIExpression(), !474)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 80, !dbg !477
    #dbg_value(ptr addrspace(271) %107, !324, !DIExpression(), !474)
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !478
    #dbg_value(ptr %108, !137, !DIExpression(), !479)
    #dbg_value(i32 102400, !152, !DIExpression(), !479)
    #dbg_value(ptr %99, !153, !DIExpression(), !479)
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 8, !dbg !481
  store i32 102400, ptr %109, align 4, !dbg !482
  store ptr addrspace(271) %100, ptr %108, align 4, !dbg !483
  %110 = getelementptr inbounds nuw i8, ptr %108, i64 4, !dbg !484
  store ptr addrspace(271) %100, ptr %110, align 4, !dbg !485
  %111 = getelementptr inbounds nuw i8, ptr %96, i64 204800, !dbg !486
  %112 = addrspacecast ptr %111 to ptr addrspace(271), !dbg !487
    #dbg_value(ptr addrspace(271) %112, !287, !DIExpression(), !354)
  %113 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !488
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 600
  %115 = load i64, ptr addrspace(271) %114, align 8, !dbg !489
  br label %116, !dbg !490

116:                                              ; preds = %87, %106, %93
  %117 = phi i64 [ %115, %106 ], [ %103, %93 ], [ %88, %87 ], !dbg !489
  %118 = phi ptr addrspace(271) [ %113, %106 ], [ %101, %93 ], [ %89, %87 ], !dbg !488
  %119 = phi ptr addrspace(271) [ %112, %106 ], [ %100, %93 ], [ %90, %87 ], !dbg !354
    #dbg_value(ptr addrspace(271) %119, !287, !DIExpression(), !354)
  %120 = and i64 %117, 128, !dbg !491
  %121 = icmp eq i64 %120, 0, !dbg !492
  br i1 %121, label %139, label %122, !dbg !493

122:                                              ; preds = %116
    #dbg_value(ptr addrspace(271) %119, !325, !DIExpression(), !494)
    #dbg_value(i32 6, !27, !DIExpression(), !495)
  %123 = load i32, ptr @gPortExtraObjs, align 4, !dbg !497
  %124 = icmp sgt i32 %123, 1, !dbg !498
  %125 = shl i32 %123, 8, !dbg !499
  %126 = add i32 %125, 768, !dbg !499
  %127 = select i1 %124, i32 %126, i32 1024, !dbg !499
    #dbg_value(i32 %127, !329, !DIExpression(), !494)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 96, !dbg !500
    #dbg_value(ptr addrspace(271) %128, !330, !DIExpression(), !494)
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !501
  %130 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !502
    #dbg_value(ptr %129, !137, !DIExpression(), !503)
    #dbg_value(i32 %127, !152, !DIExpression(), !503)
    #dbg_value(ptr %130, !153, !DIExpression(), !503)
  %131 = getelementptr inbounds nuw i8, ptr %129, i64 8, !dbg !505
  store i32 %127, ptr %131, align 4, !dbg !506
  store ptr addrspace(271) %119, ptr %129, align 4, !dbg !507
  %132 = getelementptr inbounds nuw i8, ptr %129, i64 4, !dbg !508
  store ptr addrspace(271) %119, ptr %132, align 4, !dbg !509
  %133 = zext nneg i32 %127 to i64, !dbg !510
  %134 = getelementptr inbounds nuw i8, ptr %130, i64 %133, !dbg !511
  %135 = addrspacecast ptr %134 to ptr addrspace(271), !dbg !512
    #dbg_value(ptr addrspace(271) %135, !287, !DIExpression(), !354)
  %136 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !513
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 600
  %138 = load i64, ptr addrspace(271) %137, align 8, !dbg !514
  br label %139, !dbg !515

139:                                              ; preds = %122, %116
  %140 = phi i64 [ %138, %122 ], [ %117, %116 ], !dbg !514
  %141 = phi ptr addrspace(271) [ %136, %122 ], [ %118, %116 ], !dbg !513
  %142 = phi ptr addrspace(271) [ %135, %122 ], [ %119, %116 ], !dbg !354
    #dbg_value(ptr addrspace(271) %142, !287, !DIExpression(), !354)
  %143 = and i64 %140, 256, !dbg !516
  %144 = icmp eq i64 %143, 0, !dbg !517
  br i1 %144, label %166, label %145, !dbg !518

145:                                              ; preds = %139
    #dbg_value(ptr addrspace(271) %142, !331, !DIExpression(), !519)
    #dbg_value(i32 7, !27, !DIExpression(), !520)
    #dbg_value(i32 102400, !335, !DIExpression(), !519)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 112, !dbg !522
    #dbg_value(ptr addrspace(271) %146, !336, !DIExpression(), !519)
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !523
  %148 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !524
    #dbg_value(ptr %147, !137, !DIExpression(), !525)
    #dbg_value(i32 102400, !152, !DIExpression(), !525)
    #dbg_value(ptr %148, !153, !DIExpression(), !525)
  %149 = getelementptr inbounds nuw i8, ptr %147, i64 8, !dbg !527
  store i32 102400, ptr %149, align 4, !dbg !528
  store ptr addrspace(271) %142, ptr %147, align 4, !dbg !529
  %150 = getelementptr inbounds nuw i8, ptr %147, i64 4, !dbg !530
  store ptr addrspace(271) %142, ptr %150, align 4, !dbg !531
  %151 = getelementptr inbounds nuw i8, ptr %148, i64 102400, !dbg !532
  %152 = addrspacecast ptr %151 to ptr addrspace(271), !dbg !533
    #dbg_value(ptr addrspace(271) %152, !287, !DIExpression(), !354)
  %153 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !534
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 600
  %155 = load i64, ptr addrspace(271) %154, align 8, !dbg !535
  %156 = and i64 %155, 256, !dbg !536
  %157 = icmp eq i64 %156, 0, !dbg !537
  br i1 %157, label %166, label %158, !dbg !538

158:                                              ; preds = %145
    #dbg_value(ptr addrspace(271) %152, !337, !DIExpression(), !539)
    #dbg_value(i32 8, !27, !DIExpression(), !540)
    #dbg_value(i32 102400, !341, !DIExpression(), !539)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 128, !dbg !542
    #dbg_value(ptr addrspace(271) %159, !342, !DIExpression(), !539)
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !543
    #dbg_value(ptr %160, !137, !DIExpression(), !544)
    #dbg_value(i32 102400, !152, !DIExpression(), !544)
    #dbg_value(ptr %151, !153, !DIExpression(), !544)
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 8, !dbg !546
  store i32 102400, ptr %161, align 4, !dbg !547
  store ptr addrspace(271) %152, ptr %160, align 4, !dbg !548
  %162 = getelementptr inbounds nuw i8, ptr %160, i64 4, !dbg !549
  store ptr addrspace(271) %152, ptr %162, align 4, !dbg !550
  %163 = getelementptr inbounds nuw i8, ptr %148, i64 204800, !dbg !551
  %164 = addrspacecast ptr %163 to ptr addrspace(271), !dbg !552
    #dbg_value(ptr addrspace(271) %164, !287, !DIExpression(), !354)
  %165 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !553
  br label %166, !dbg !554

166:                                              ; preds = %139, %158, %145
  %167 = phi ptr addrspace(271) [ %165, %158 ], [ %153, %145 ], [ %141, %139 ], !dbg !553
  %168 = phi ptr addrspace(271) [ %164, %158 ], [ %152, %145 ], [ %142, %139 ], !dbg !354
    #dbg_value(ptr addrspace(271) %168, !287, !DIExpression(), !354)
    #dbg_value(ptr addrspace(271) %168, !343, !DIExpression(), !555)
    #dbg_value(i32 102400, !345, !DIExpression(), !555)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 144, !dbg !556
    #dbg_value(ptr addrspace(271) %169, !346, !DIExpression(), !555)
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !557
  %171 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !558
    #dbg_value(ptr %170, !137, !DIExpression(), !559)
    #dbg_value(i32 102400, !152, !DIExpression(), !559)
    #dbg_value(ptr %171, !153, !DIExpression(), !559)
  %172 = getelementptr inbounds nuw i8, ptr %170, i64 8, !dbg !561
  store i32 102400, ptr %172, align 4, !dbg !562
  store ptr addrspace(271) %168, ptr %170, align 4, !dbg !563
  %173 = getelementptr inbounds nuw i8, ptr %170, i64 4, !dbg !564
  store ptr addrspace(271) %168, ptr %173, align 4, !dbg !565
  %174 = getelementptr inbounds nuw i8, ptr %171, i64 102400, !dbg !566
    #dbg_value(ptr addrspace(271) poison, !287, !DIExpression(), !354)
    #dbg_value(ptr addrspace(271) poison, !347, !DIExpression(), !567)
    #dbg_value(i32 102400, !349, !DIExpression(), !567)
  %175 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !568
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 160, !dbg !569
    #dbg_value(ptr addrspace(271) %176, !350, !DIExpression(), !567)
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !570
    #dbg_value(ptr %177, !137, !DIExpression(), !571)
    #dbg_value(i32 102400, !152, !DIExpression(), !571)
    #dbg_value(ptr %174, !153, !DIExpression(), !571)
  %178 = getelementptr inbounds nuw i8, ptr %177, i64 8, !dbg !573
  store i32 102400, ptr %178, align 4, !dbg !574
  %179 = addrspacecast ptr %174 to ptr addrspace(271), !dbg !575
  store ptr addrspace(271) %179, ptr %177, align 4, !dbg !576
  %180 = getelementptr inbounds nuw i8, ptr %177, i64 4, !dbg !577
  store ptr addrspace(271) %179, ptr %180, align 4, !dbg !578
  ret void, !dbg !579
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPool_Term() local_unnamed_addr #0 !dbg !580 {
  %1 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !585
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !586
  br i1 %2, label %19, label %3, !dbg !587

3:                                                ; preds = %0, %16
  %4 = phi i64 [ %17, %16 ], [ 0, %0 ]
    #dbg_value(i64 %4, !582, !DIExpression(), !588)
  %5 = getelementptr inbounds nuw i32, ptr @sPortPoolPeak, i64 %4, !dbg !589
  %6 = load i32, ptr %5, align 4, !dbg !589
  %7 = icmp eq i32 %6, 0, !dbg !593
  br i1 %7, label %16, label %8, !dbg !594

8:                                                ; preds = %3
  %9 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !595
  %10 = trunc nuw nsw i64 %4 to i32, !dbg !595
  %11 = getelementptr inbounds nuw %struct.BtlPoolSlot, ptr addrspace(271) %9, i32 %10, !dbg !595
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !597
  %13 = load i32, ptr addrspace(271) %12, align 8, !dbg !597
  %14 = load i32, ptr @gPortExtraObjs, align 4, !dbg !598
  %15 = add nsw i32 %14, 2, !dbg !599
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %10, i32 noundef %13, i32 noundef %6, i32 noundef %15) #8, !dbg !600
  br label %16, !dbg !601

16:                                               ; preds = %8, %3
  store i32 0, ptr %5, align 4, !dbg !602
  %17 = add nuw nsw i64 %4, 1, !dbg !603
    #dbg_value(i64 %17, !582, !DIExpression(), !588)
  %18 = icmp eq i64 %17, 37, !dbg !604
  br i1 %18, label %19, label %3, !dbg !605, !llvm.loop !606

19:                                               ; preds = %16, %0
  %20 = load ptr addrspace(271), ptr @sPortArenaMem, align 4, !dbg !609
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !611
  br i1 %21, label %24, label %22, !dbg !612

22:                                               ; preds = %19
  %23 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !613
  tail call void @Heap_Free(ptr noundef %23) #8, !dbg !615
  store ptr addrspace(271) null, ptr @sPortArenaMem, align 4, !dbg !616
  br label %24, !dbg !617

24:                                               ; preds = %22, %19
  %25 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !618
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 592, !dbg !620
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 8, !dbg !621
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !622
  br i1 %28, label %34, label %29, !dbg !623

29:                                               ; preds = %24
  %30 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !624
  tail call void @Heap_Free(ptr noundef %30) #8, !dbg !626
  %31 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !627
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 592, !dbg !628
  store ptr addrspace(271) null, ptr addrspace(271) %32, align 8, !dbg !629
  %33 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !630
  br label %34, !dbg !632

34:                                               ; preds = %29, %24
  %35 = phi ptr addrspace(271) [ %33, %29 ], [ %25, %24 ], !dbg !630
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !633
  br i1 %36, label %39, label %37, !dbg !634

37:                                               ; preds = %34
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !635
  tail call void @Heap_Free(ptr noundef %38) #8, !dbg !637
  store ptr addrspace(271) null, ptr @gBtlPool, align 4, !dbg !638
  br label %39, !dbg !639

39:                                               ; preds = %37, %34
  ret void, !dbg !640
}

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlPool_Alloc(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !649 {
    #dbg_value(i32 %0, !653, !DIExpression(), !659)
    #dbg_value(i32 %1, !654, !DIExpression(), !659)
    #dbg_value(i32 %1, !210, !DIExpression(), !660)
  %3 = and i32 %1, 31, !dbg !662
  %4 = icmp eq i32 %3, 0, !dbg !662
  br i1 %4, label %9, label %5, !dbg !663

5:                                                ; preds = %2
  %6 = sdiv i32 %1, 32, !dbg !664
  %7 = shl nsw i32 %6, 5, !dbg !666
  %8 = add nsw i32 %7, 32, !dbg !667
    #dbg_value(i32 %8, !210, !DIExpression(), !660)
  br label %9, !dbg !668

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ %1, %2 ]
    #dbg_value(i32 %10, !210, !DIExpression(), !660)
    #dbg_value(i32 %10, !655, !DIExpression(), !659)
  %11 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !669
  %12 = getelementptr inbounds %struct.BtlPoolSlot, ptr addrspace(271) %11, i32 %0, !dbg !670
    #dbg_value(ptr addrspace(271) %12, !656, !DIExpression(), !659)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 600, !dbg !671
  %14 = load i64, ptr addrspace(271) %13, align 8, !dbg !671
  %15 = add nsw i32 %0, 1, !dbg !673
  %16 = zext nneg i32 %15 to i64, !dbg !674
  %17 = shl nuw i64 1, %16, !dbg !674
  %18 = and i64 %14, %17, !dbg !675
  %19 = icmp eq i64 %18, 0, !dbg !676
  br i1 %19, label %45, label %20, !dbg !677

20:                                               ; preds = %9
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !678
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !680
    #dbg_value(ptr addrspace(271) %22, !657, !DIExpression(), !659)
  %23 = getelementptr inbounds i8, ptr addrspace(271) %22, i32 %10, !dbg !681
  store ptr addrspace(271) %23, ptr addrspace(271) %21, align 4, !dbg !682
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !683
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !684
  %26 = add nsw i32 %25, %10, !dbg !685
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !686
  %27 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !687
    #dbg_value(i32 %0, !688, !DIExpression(), !694)
    #dbg_value(ptr %27, !693, !DIExpression(), !694)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 12, !dbg !696
  %29 = sext i32 %0 to i64, !dbg !698
  %30 = getelementptr inbounds i32, ptr @sPortPoolPeak, i64 %29, !dbg !698
  %31 = load i32, ptr %30, align 4, !dbg !698
  %32 = icmp sgt i32 %26, %31, !dbg !699
  br i1 %32, label %33, label %43, !dbg !700

33:                                               ; preds = %20
  %34 = getelementptr inbounds nuw i8, ptr %27, i64 8, !dbg !701
  %35 = load i32, ptr %34, align 4, !dbg !701
  %36 = icmp sle i32 %26, %35, !dbg !704
  %37 = icmp sgt i32 %31, %35
  %38 = or i1 %36, %37, !dbg !705
  br i1 %38, label %41, label %39, !dbg !705

39:                                               ; preds = %33
  tail call void @Port_PoolFull(i32 noundef %0, i32 noundef %35, i32 noundef %26) #8, !dbg !706
  %40 = load i32, ptr %28, align 4, !dbg !708
  br label %41, !dbg !709

41:                                               ; preds = %39, %33
  %42 = phi i32 [ %40, %39 ], [ %26, %33 ], !dbg !708
  store i32 %42, ptr %30, align 4, !dbg !710
  br label %43, !dbg !711

43:                                               ; preds = %20, %41
  %44 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !712
  br label %50, !dbg !713

45:                                               ; preds = %9
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !714
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !716
  %48 = add nsw i32 %47, %10, !dbg !717
  store i32 %48, ptr addrspace(271) %46, align 4, !dbg !718
  %49 = tail call ptr @Heap_Alloc(i32 noundef %1, i32 noundef 32, i32 noundef 0, i32 noundef 2) #8, !dbg !719
    #dbg_value(ptr addrspace(271) poison, !657, !DIExpression(), !659)
  br label %50

50:                                               ; preds = %45, %43
  %51 = phi ptr [ %44, %43 ], [ %49, %45 ], !dbg !720
    #dbg_value(ptr addrspace(271) poison, !657, !DIExpression(), !659)
  ret ptr %51, !dbg !721
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @BtlPool_AlignUp32(i32 noundef %0) local_unnamed_addr #4 !dbg !211 {
    #dbg_value(i32 %0, !210, !DIExpression(), !722)
  %2 = and i32 %0, 31, !dbg !723
  %3 = icmp eq i32 %2, 0, !dbg !723
  br i1 %3, label %8, label %4, !dbg !724

4:                                                ; preds = %1
  %5 = sdiv i32 %0, 32, !dbg !725
  %6 = shl nsw i32 %5, 5, !dbg !726
  %7 = add nsw i32 %6, 32, !dbg !727
    #dbg_value(i32 %7, !210, !DIExpression(), !722)
  br label %8, !dbg !728

8:                                                ; preds = %4, %1
  %9 = phi i32 [ %7, %4 ], [ %0, %1 ]
    #dbg_value(i32 %9, !210, !DIExpression(), !722)
  ret i32 %9, !dbg !729
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPool_Free(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !730 {
    #dbg_value(i32 %0, !734, !DIExpression(), !736)
    #dbg_value(ptr %1, !735, !DIExpression(), !736)
  %3 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !737
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 600, !dbg !739
  %5 = load i64, ptr addrspace(271) %4, align 8, !dbg !739
  %6 = add nsw i32 %0, 1, !dbg !740
  %7 = zext nneg i32 %6 to i64, !dbg !741
  %8 = shl nuw i64 1, %7, !dbg !741
  %9 = and i64 %5, %8, !dbg !742
  %10 = icmp eq i64 %9, 0, !dbg !743
  %11 = icmp ne ptr %1, null
  %12 = and i1 %11, %10, !dbg !744
  br i1 %12, label %13, label %14, !dbg !744

13:                                               ; preds = %2
  tail call void @Heap_Free(ptr noundef nonnull %1) #8, !dbg !745
  br label %14, !dbg !749

14:                                               ; preds = %13, %2
  ret void, !dbg !750
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPool_Reset(i32 noundef %0) local_unnamed_addr #3 !dbg !751 {
    #dbg_value(i32 %0, !753, !DIExpression(), !755)
  %2 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !756
    #dbg_value(!DIArgList(ptr addrspace(271) %2, i32 %0), !754, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 16, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !755)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 600, !dbg !757
  %4 = load i64, ptr addrspace(271) %3, align 8, !dbg !757
  %5 = add nsw i32 %0, 1, !dbg !759
  %6 = zext nneg i32 %5 to i64, !dbg !760
  %7 = shl nuw i64 1, %6, !dbg !760
  %8 = and i64 %4, %7, !dbg !761
  %9 = icmp eq i64 %8, 0, !dbg !762
  br i1 %9, label %15, label %10, !dbg !763

10:                                               ; preds = %1
  %11 = getelementptr inbounds %struct.BtlPoolSlot, ptr addrspace(271) %2, i32 %0, !dbg !764
    #dbg_value(ptr addrspace(271) %11, !754, !DIExpression(), !755)
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !765
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !767
  store ptr addrspace(271) %12, ptr addrspace(271) %13, align 4, !dbg !768
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !769
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !770
  br label %15, !dbg !771

15:                                               ; preds = %10, %1
  ret void, !dbg !772
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPool_SetCurrent(i32 noundef %0) local_unnamed_addr #5 !dbg !773 {
    #dbg_value(i32 %0, !775, !DIExpression(), !776)
  %2 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !777
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 596, !dbg !778
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !779
  ret void, !dbg !780
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2 !dbg !781 {
  %1 = load ptr addrspace(271), ptr @gBtlPool, align 4, !dbg !782
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 596, !dbg !783
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !784
  ret i32 %3, !dbg !785
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlPool_SetInitArg(i32 noundef %0) local_unnamed_addr #6 !dbg !786 {
    #dbg_value(i32 %0, !788, !DIExpression(), !789)
  store i32 %0, ptr @gBtlPoolInitArg, align 4, !dbg !790
  ret void, !dbg !791
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local ptr @BtlPool_InitSlot(ptr noundef writeonly captures(none) initializes((0, 12)) %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #7 !dbg !138 {
    #dbg_value(ptr %0, !137, !DIExpression(), !792)
    #dbg_value(i32 %1, !152, !DIExpression(), !792)
    #dbg_value(ptr %2, !153, !DIExpression(), !792)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !793
  store i32 %1, ptr %4, align 4, !dbg !794
  %5 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !795
  store ptr addrspace(271) %5, ptr %0, align 4, !dbg !796
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !797
  store ptr addrspace(271) %5, ptr %6, align 4, !dbg !798
  %7 = sext i32 %1 to i64, !dbg !799
  %8 = getelementptr inbounds i8, ptr %2, i64 %7, !dbg !800
  ret ptr %8, !dbg !801
}

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local void @Port_PoolFull(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!35, !36, !37, !38, !39, !40, !41}
!llvm.ident = !{!42}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPortPoolPeak", scope: !2, file: !12, line: 34, type: !32, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_pool.c", directory: "/src")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!9 = !{!10, !17, !0, !19}
!10 = !DIGlobalVariableExpression(var: !11, expr: !DIExpression())
!11 = distinct !DIGlobalVariable(scope: null, file: !12, line: 117, type: !13, isLocal: true, isDefinition: true)
!12 = !DIFile(filename: "src/battle/btl_pool.c", directory: "/src")
!13 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 408, elements: !15)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !{!16}
!16 = !DISubrange(count: 51)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "sPortArenaMem", scope: !2, file: !12, line: 26, type: !5, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "kEach", scope: !21, file: !12, line: 73, type: !28, isLocal: true, isDefinition: true)
!21 = distinct !DISubprogram(name: "Port_PoolGrow", scope: !12, file: !12, line: 72, type: !22, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !26, keyInstructions: true)
!22 = !DISubroutineType(types: !23)
!23 = !{!24, !24}
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !25)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{!27}
!27 = !DILocalVariable(name: "slot", arg: 1, scope: !21, file: !12, line: 72, type: !24)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 288, elements: !30)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!30 = !{!31}
!31 = !DISubrange(count: 9)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 1184, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 37)
!35 = !{i32 7, !"Dwarf Version", i32 4}
!36 = !{i32 2, !"Debug Info Version", i32 3}
!37 = !{i32 1, !"wchar_size", i32 2}
!38 = !{i32 8, !"PIC Level", i32 2}
!39 = !{i32 7, !"uwtable", i32 2}
!40 = !{i32 1, !"MaxTLSAlign", i32 65536}
!41 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!42 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!43 = distinct !DISubprogram(name: "BtlPool_Init", scope: !12, file: !12, line: 83, type: !44, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !46, keyInstructions: true)
!44 = !DISubroutineType(types: !45)
!45 = !{null, !24}
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "arg", arg: 1, scope: !43, file: !12, line: 83, type: !24)
!48 = !DILocalVariable(name: "size", scope: !43, file: !12, line: 84, type: !24)
!49 = !DILocation(line: 0, scope: !43)
!50 = !DILocation(line: 86, column: 21, scope: !43, atomGroup: 1, atomRank: 1)
!51 = !DILocation(line: 87, column: 16, scope: !43, atomGroup: 2, atomRank: 3)
!52 = !DILocation(line: 87, column: 16, scope: !43, atomGroup: 2, atomRank: 2)
!53 = !DILocation(line: 87, column: 14, scope: !43, atomGroup: 2, atomRank: 1)
!54 = !DILocation(line: 88, column: 5, scope: !43)
!55 = !DILocation(line: 89, column: 5, scope: !43)
!56 = !DILocation(line: 89, column: 15, scope: !43)
!57 = !DILocation(line: 89, column: 25, scope: !43, atomGroup: 3, atomRank: 1)
!58 = !DILocation(line: 91, column: 5, scope: !43)
!59 = !DILocation(line: 91, column: 15, scope: !43)
!60 = !DILocation(line: 91, column: 25, scope: !43)
!61 = !DILocation(line: 91, column: 25, scope: !43, atomGroup: 4, atomRank: 2)
!62 = !DILocation(line: 91, column: 25, scope: !43, atomGroup: 4, atomRank: 1)
!63 = !DILocation(line: 93, column: 12, scope: !43, atomGroup: 5, atomRank: 2)
!64 = !DILocation(line: 97, column: 34, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !12, line: 94, column: 19)
!66 = distinct !DILexicalBlock(scope: !43, file: !12, line: 94, column: 9)
!67 = !DILocation(line: 97, column: 49, scope: !65, atomGroup: 8, atomRank: 2)
!68 = !DILocation(line: 97, column: 34, scope: !65, atomGroup: 8, atomRank: 1)
!69 = !DILocation(line: 97, column: 77, scope: !65)
!70 = !DILocation(line: 97, column: 55, scope: !65)
!71 = !DILocation(line: 97, column: 34, scope: !65, atomGroup: 7, atomRank: 2)
!72 = !DILocation(line: 97, column: 12, scope: !65)
!73 = !DILocation(line: 97, column: 22, scope: !65)
!74 = !DILocation(line: 97, column: 32, scope: !65, atomGroup: 7, atomRank: 1)
!75 = !DILocation(line: 98, column: 16, scope: !76)
!76 = distinct !DILexicalBlock(scope: !65, file: !12, line: 98, column: 13)
!77 = !DILocation(line: 98, column: 26, scope: !76)
!78 = !DILocation(line: 98, column: 14, scope: !76)
!79 = !DILocation(line: 98, column: 36, scope: !76, atomGroup: 9, atomRank: 2)
!80 = !DILocation(line: 98, column: 36, scope: !76, atomGroup: 9, atomRank: 1)
!81 = !DILocation(line: 100, column: 34, scope: !76, atomGroup: 10, atomRank: 3)
!82 = !DILocation(line: 100, column: 34, scope: !76, atomGroup: 10, atomRank: 2)
!83 = !DILocation(line: 100, column: 12, scope: !76)
!84 = !DILocation(line: 100, column: 22, scope: !76)
!85 = !DILocation(line: 100, column: 32, scope: !76, atomGroup: 10, atomRank: 1)
!86 = !DILocation(line: 101, column: 19, scope: !65)
!87 = !DILocation(line: 101, column: 17, scope: !65)
!88 = !DILocation(line: 100, column: 9, scope: !76)
!89 = !DILocation(line: 101, column: 16, scope: !65)
!90 = !DILocation(line: 101, column: 9, scope: !65)
!91 = !DILocation(line: 102, column: 9, scope: !65)
!92 = !DILocalVariable(name: "each", scope: !93, file: !12, line: 44, type: !24)
!93 = distinct !DISubprogram(name: "Port_PoolExtraArenas", scope: !12, file: !12, line: 43, type: !94, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !96, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{null}
!96 = !{!92, !97, !98, !99}
!97 = !DILocalVariable(name: "size", scope: !93, file: !12, line: 45, type: !24)
!98 = !DILocalVariable(name: "mem", scope: !93, file: !12, line: 46, type: !5)
!99 = !DILocalVariable(name: "k", scope: !93, file: !12, line: 47, type: !24)
!100 = !DILocation(line: 0, scope: !93, inlinedAt: !101)
!101 = distinct !DILocation(line: 105, column: 5, scope: !43)
!102 = !DILocation(line: 45, column: 17, scope: !93, inlinedAt: !101)
!103 = !DILocation(line: 45, column: 41, scope: !93, inlinedAt: !101, atomGroup: 2, atomRank: 2)
!104 = !DILocation(line: 49, column: 24, scope: !105, inlinedAt: !101, atomGroup: 3, atomRank: 2)
!105 = distinct !DILexicalBlock(scope: !93, file: !12, line: 49, column: 9)
!106 = !DILocation(line: 49, column: 24, scope: !105, inlinedAt: !101, atomGroup: 3, atomRank: 1)
!107 = !DILocation(line: 52, column: 43, scope: !93, inlinedAt: !101, atomGroup: 5, atomRank: 3)
!108 = !DILocation(line: 52, column: 21, scope: !93, inlinedAt: !101, atomGroup: 5, atomRank: 2)
!109 = !DILocation(line: 52, column: 19, scope: !93, inlinedAt: !101, atomGroup: 5, atomRank: 1)
!110 = !DILocation(line: 53, column: 23, scope: !111, inlinedAt: !101, atomGroup: 6, atomRank: 2)
!111 = distinct !DILexicalBlock(scope: !93, file: !12, line: 53, column: 9)
!112 = !DILocation(line: 53, column: 23, scope: !111, inlinedAt: !101, atomGroup: 6, atomRank: 1)
!113 = !DILocation(line: 54, column: 25, scope: !114, inlinedAt: !101, atomGroup: 7, atomRank: 3)
!114 = distinct !DILexicalBlock(scope: !111, file: !12, line: 53, column: 29)
!115 = !DILocation(line: 54, column: 25, scope: !114, inlinedAt: !101, atomGroup: 7, atomRank: 2)
!116 = !DILocation(line: 54, column: 23, scope: !114, inlinedAt: !101, atomGroup: 7, atomRank: 1)
!117 = !DILocation(line: 55, column: 5, scope: !114, inlinedAt: !101)
!118 = !DILocation(line: 56, column: 12, scope: !93, inlinedAt: !101)
!119 = !DILocation(line: 56, column: 5, scope: !93, inlinedAt: !101)
!120 = !DILocation(line: 58, column: 21, scope: !121, inlinedAt: !101)
!121 = distinct !DILexicalBlock(scope: !93, file: !12, line: 58, column: 5)
!122 = !DILocation(line: 58, column: 19, scope: !121, inlinedAt: !101, atomGroup: 72, atomRank: 1)
!123 = !DILocation(line: 58, column: 5, scope: !93, inlinedAt: !101, atomGroup: 73, atomRank: 1)
!124 = !DILocation(line: 57, column: 11, scope: !93, inlinedAt: !101, atomGroup: 8, atomRank: 2)
!125 = !DILocation(line: 60, column: 71, scope: !126, inlinedAt: !101)
!126 = distinct !DILexicalBlock(scope: !121, file: !12, line: 58, column: 42)
!127 = !DILocation(line: 58, column: 5, scope: !93, inlinedAt: !101)
!128 = !DILocation(line: 59, column: 50, scope: !126, inlinedAt: !101)
!129 = !DILocation(line: 59, column: 64, scope: !126, inlinedAt: !101)
!130 = !DILocation(line: 59, column: 9, scope: !126, inlinedAt: !101)
!131 = !DILocation(line: 59, column: 19, scope: !126, inlinedAt: !101)
!132 = !DILocation(line: 59, column: 29, scope: !126, inlinedAt: !101)
!133 = !DILocation(line: 59, column: 29, scope: !126, inlinedAt: !101, atomGroup: 12, atomRank: 2)
!134 = !DILocation(line: 59, column: 29, scope: !126, inlinedAt: !101, atomGroup: 12, atomRank: 1)
!135 = !DILocation(line: 60, column: 33, scope: !126, inlinedAt: !101)
!136 = !DILocation(line: 60, column: 32, scope: !126, inlinedAt: !101)
!137 = !DILocalVariable(name: "slot", arg: 1, scope: !138, file: !12, line: 266, type: !142)
!138 = distinct !DISubprogram(name: "BtlPool_InitSlot", scope: !12, file: !12, line: 266, type: !139, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !151, keyInstructions: true)
!139 = !DISubroutineType(types: !140)
!140 = !{!141, !142, !24, !141}
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 64)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlPoolSlot", file: !144, line: 29, baseType: !145)
!144 = !DIFile(filename: "include/battle/btl_pool.h", directory: "/src")
!145 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlPoolSlot", file: !144, line: 24, size: 128, elements: !146)
!146 = !{!147, !148, !149, !150}
!147 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !145, file: !144, line: 25, baseType: !5, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !145, file: !144, line: 26, baseType: !5, size: 32, offset: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !145, file: !144, line: 27, baseType: !24, size: 32, offset: 64)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !145, file: !144, line: 28, baseType: !24, size: 32, offset: 96)
!151 = !{!137, !152, !153}
!152 = !DILocalVariable(name: "size", arg: 2, scope: !138, file: !12, line: 266, type: !24)
!153 = !DILocalVariable(name: "mem", arg: 3, scope: !138, file: !12, line: 266, type: !141)
!154 = !DILocation(line: 0, scope: !138, inlinedAt: !155)
!155 = distinct !DILocation(line: 60, column: 15, scope: !126, inlinedAt: !101)
!156 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !155)
!157 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !155, atomGroup: 1, atomRank: 1)
!158 = !DILocation(line: 268, column: 18, scope: !138, inlinedAt: !155, atomGroup: 2, atomRank: 2)
!159 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !155, atomGroup: 2, atomRank: 1)
!160 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !155)
!161 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !155, atomGroup: 3, atomRank: 1)
!162 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !155, atomGroup: 4, atomRank: 2)
!163 = !DILocation(line: 61, column: 33, scope: !126, inlinedAt: !101)
!164 = !DILocation(line: 61, column: 32, scope: !126, inlinedAt: !101)
!165 = !DILocation(line: 0, scope: !138, inlinedAt: !166)
!166 = distinct !DILocation(line: 61, column: 15, scope: !126, inlinedAt: !101)
!167 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !166)
!168 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !166, atomGroup: 1, atomRank: 1)
!169 = !DILocation(line: 268, column: 18, scope: !138, inlinedAt: !166, atomGroup: 2, atomRank: 2)
!170 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !166, atomGroup: 2, atomRank: 1)
!171 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !166)
!172 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !166, atomGroup: 3, atomRank: 1)
!173 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !166, atomGroup: 4, atomRank: 2)
!174 = !DILocation(line: 58, column: 38, scope: !121, inlinedAt: !101, atomGroup: 15, atomRank: 2)
!175 = !DILocation(line: 58, column: 19, scope: !121, inlinedAt: !101, atomGroup: 10, atomRank: 1)
!176 = !DILocation(line: 58, column: 5, scope: !93, inlinedAt: !101, atomGroup: 11, atomRank: 1)
!177 = distinct !{!177, !127, !178}
!178 = !DILocation(line: 62, column: 5, scope: !93, inlinedAt: !101)
!179 = !DILocation(line: 107, column: 1, scope: !43, atomGroup: 11, atomRank: 1)
!180 = !DISubprogram(name: "Heap_Alloc", scope: !181, file: !181, line: 23, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!182 = !DISubroutineType(types: !183)
!183 = !{!184, !24, !185, !24, !24}
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!185 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !186)
!186 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!187 = !DISubprogram(name: "memset", scope: !12, file: !12, line: 5, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = !DISubroutineType(types: !189)
!189 = !{!184, !184, !24, !185}
!190 = distinct !DISubprogram(name: "BtlPool_CalcArenaSize", scope: !12, file: !12, line: 192, type: !191, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !193, keyInstructions: true)
!191 = !DISubroutineType(types: !192)
!192 = !{!24}
!193 = !{!194}
!194 = !DILocalVariable(name: "total", scope: !190, file: !12, line: 193, type: !24)
!195 = !DILocation(line: 0, scope: !190)
!196 = !DILocation(line: 195, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !190, file: !12, line: 195, column: 9)
!198 = !DILocation(line: 195, column: 19, scope: !197)
!199 = !DILocation(line: 195, column: 29, scope: !197)
!200 = !DILocation(line: 195, column: 29, scope: !197, atomGroup: 2, atomRank: 2)
!201 = !DILocation(line: 195, column: 29, scope: !197, atomGroup: 2, atomRank: 1)
!202 = !DILocation(line: 0, scope: !21, inlinedAt: !203)
!203 = distinct !DILocation(line: 196, column: 46, scope: !204)
!204 = distinct !DILexicalBlock(scope: !197, file: !12, line: 195, column: 52)
!205 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !203)
!206 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !203, atomGroup: 2, atomRank: 2)
!207 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !203, atomGroup: 2, atomRank: 1)
!208 = !DILocation(line: 75, column: 54, scope: !21, inlinedAt: !203)
!209 = !DILocation(line: 196, column: 44, scope: !204)
!210 = !DILocalVariable(name: "size", arg: 1, scope: !211, file: !12, line: 274, type: !24)
!211 = distinct !DISubprogram(name: "BtlPool_AlignUp32", scope: !12, file: !12, line: 274, type: !22, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !212, keyInstructions: true)
!212 = !{!210}
!213 = !DILocation(line: 0, scope: !211, inlinedAt: !214)
!214 = distinct !DILocation(line: 196, column: 17, scope: !204)
!215 = !DILocation(line: 275, column: 14, scope: !216, inlinedAt: !214, atomGroup: 1, atomRank: 1)
!216 = distinct !DILexicalBlock(scope: !211, file: !12, line: 275, column: 9)
!217 = !DILocation(line: 198, column: 29, scope: !218)
!218 = distinct !DILexicalBlock(scope: !190, file: !12, line: 198, column: 9)
!219 = !DILocation(line: 198, column: 29, scope: !218, atomGroup: 4, atomRank: 2)
!220 = !DILocation(line: 198, column: 29, scope: !218, atomGroup: 4, atomRank: 1)
!221 = !DILocation(line: 0, scope: !21, inlinedAt: !222)
!222 = distinct !DILocation(line: 199, column: 49, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !12, line: 198, column: 52)
!224 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !222)
!225 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !222, atomGroup: 2, atomRank: 2)
!226 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !222, atomGroup: 2, atomRank: 1)
!227 = !DILocation(line: 0, scope: !211, inlinedAt: !228)
!228 = distinct !DILocation(line: 199, column: 18, scope: !223)
!229 = !DILocation(line: 199, column: 15, scope: !223, atomGroup: 5, atomRank: 2)
!230 = !DILocation(line: 200, column: 5, scope: !223)
!231 = !DILocation(line: 201, column: 29, scope: !232)
!232 = distinct !DILexicalBlock(scope: !190, file: !12, line: 201, column: 9)
!233 = !DILocation(line: 201, column: 29, scope: !232, atomGroup: 6, atomRank: 2)
!234 = !DILocation(line: 201, column: 29, scope: !232, atomGroup: 6, atomRank: 1)
!235 = !DILocation(line: 204, column: 29, scope: !236)
!236 = distinct !DILexicalBlock(scope: !190, file: !12, line: 204, column: 9)
!237 = !DILocation(line: 204, column: 29, scope: !236, atomGroup: 8, atomRank: 2)
!238 = !DILocation(line: 204, column: 29, scope: !236, atomGroup: 8, atomRank: 1)
!239 = !DILocation(line: 0, scope: !21, inlinedAt: !240)
!240 = distinct !DILocation(line: 205, column: 47, scope: !241)
!241 = distinct !DILexicalBlock(scope: !236, file: !12, line: 204, column: 52)
!242 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !240)
!243 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !240, atomGroup: 2, atomRank: 2)
!244 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !240, atomGroup: 2, atomRank: 1)
!245 = !DILocation(line: 0, scope: !211, inlinedAt: !246)
!246 = distinct !DILocation(line: 205, column: 18, scope: !241)
!247 = !DILocation(line: 205, column: 15, scope: !241, atomGroup: 9, atomRank: 2)
!248 = !DILocation(line: 206, column: 5, scope: !241)
!249 = !DILocation(line: 207, column: 29, scope: !250)
!250 = distinct !DILexicalBlock(scope: !190, file: !12, line: 207, column: 9)
!251 = !DILocation(line: 207, column: 29, scope: !250, atomGroup: 10, atomRank: 2)
!252 = !DILocation(line: 207, column: 29, scope: !250, atomGroup: 10, atomRank: 1)
!253 = !DILocation(line: 210, column: 29, scope: !254)
!254 = distinct !DILexicalBlock(scope: !190, file: !12, line: 210, column: 9)
!255 = !DILocation(line: 210, column: 29, scope: !254, atomGroup: 12, atomRank: 2)
!256 = !DILocation(line: 210, column: 29, scope: !254, atomGroup: 12, atomRank: 1)
!257 = !DILocation(line: 213, column: 29, scope: !258)
!258 = distinct !DILexicalBlock(scope: !190, file: !12, line: 213, column: 9)
!259 = !DILocation(line: 213, column: 29, scope: !258, atomGroup: 14, atomRank: 2)
!260 = !DILocation(line: 213, column: 29, scope: !258, atomGroup: 14, atomRank: 1)
!261 = !DILocation(line: 0, scope: !21, inlinedAt: !262)
!262 = distinct !DILocation(line: 214, column: 46, scope: !263)
!263 = distinct !DILexicalBlock(scope: !258, file: !12, line: 213, column: 52)
!264 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !262)
!265 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !262, atomGroup: 2, atomRank: 2)
!266 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !262, atomGroup: 2, atomRank: 1)
!267 = !DILocation(line: 0, scope: !211, inlinedAt: !268)
!268 = distinct !DILocation(line: 214, column: 18, scope: !263)
!269 = !DILocation(line: 214, column: 15, scope: !263, atomGroup: 15, atomRank: 2)
!270 = !DILocation(line: 215, column: 5, scope: !263)
!271 = !DILocation(line: 216, column: 29, scope: !272)
!272 = distinct !DILexicalBlock(scope: !190, file: !12, line: 216, column: 9)
!273 = !DILocation(line: 216, column: 29, scope: !272, atomGroup: 16, atomRank: 2)
!274 = !DILocation(line: 216, column: 29, scope: !272, atomGroup: 16, atomRank: 1)
!275 = !DILocation(line: 219, column: 29, scope: !276)
!276 = distinct !DILexicalBlock(scope: !190, file: !12, line: 219, column: 9)
!277 = !DILocation(line: 219, column: 29, scope: !276, atomGroup: 18, atomRank: 2)
!278 = !DILocation(line: 0, scope: !211, inlinedAt: !279)
!279 = distinct !DILocation(line: 223, column: 18, scope: !190)
!280 = !DILocation(line: 223, column: 11, scope: !190, atomGroup: 20, atomRank: 2)
!281 = !DILocation(line: 225, column: 5, scope: !190, atomGroup: 22, atomRank: 1)
!282 = !DISubprogram(name: "Port_GameBigAlloc", scope: !12, file: !12, line: 25, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!283 = !DISubroutineType(types: !284)
!284 = !{!186, !25}
!285 = distinct !DISubprogram(name: "BtlPool_CarveArenas", scope: !12, file: !12, line: 229, type: !94, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !286, keyInstructions: true)
!286 = !{!287, !288, !292, !293, !295, !299, !300, !301, !305, !306, !307, !311, !312, !313, !317, !318, !319, !323, !324, !325, !329, !330, !331, !335, !336, !337, !341, !342, !343, !345, !346, !347, !349, !350}
!287 = !DILocalVariable(name: "mem", scope: !285, file: !12, line: 230, type: !5)
!288 = !DILocalVariable(name: "__r2l1", scope: !289, file: !12, line: 233, type: !5)
!289 = distinct !DILexicalBlock(scope: !290, file: !12, line: 233, column: 16)
!290 = distinct !DILexicalBlock(scope: !291, file: !12, line: 232, column: 52)
!291 = distinct !DILexicalBlock(scope: !285, file: !12, line: 232, column: 9)
!292 = !DILocalVariable(name: "__r2l2", scope: !289, file: !12, line: 233, type: !24)
!293 = !DILocalVariable(name: "__r2l3", scope: !289, file: !12, line: 233, type: !294)
!294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 32)
!295 = !DILocalVariable(name: "__r2l4", scope: !296, file: !12, line: 236, type: !5)
!296 = distinct !DILexicalBlock(scope: !297, file: !12, line: 236, column: 16)
!297 = distinct !DILexicalBlock(scope: !298, file: !12, line: 235, column: 52)
!298 = distinct !DILexicalBlock(scope: !285, file: !12, line: 235, column: 9)
!299 = !DILocalVariable(name: "__r2l5", scope: !296, file: !12, line: 236, type: !24)
!300 = !DILocalVariable(name: "__r2l6", scope: !296, file: !12, line: 236, type: !294)
!301 = !DILocalVariable(name: "__r2l7", scope: !302, file: !12, line: 239, type: !5)
!302 = distinct !DILexicalBlock(scope: !303, file: !12, line: 239, column: 16)
!303 = distinct !DILexicalBlock(scope: !304, file: !12, line: 238, column: 52)
!304 = distinct !DILexicalBlock(scope: !285, file: !12, line: 238, column: 9)
!305 = !DILocalVariable(name: "__r2l8", scope: !302, file: !12, line: 239, type: !24)
!306 = !DILocalVariable(name: "__r2l9", scope: !302, file: !12, line: 239, type: !294)
!307 = !DILocalVariable(name: "__r2l10", scope: !308, file: !12, line: 242, type: !5)
!308 = distinct !DILexicalBlock(scope: !309, file: !12, line: 242, column: 16)
!309 = distinct !DILexicalBlock(scope: !310, file: !12, line: 241, column: 52)
!310 = distinct !DILexicalBlock(scope: !285, file: !12, line: 241, column: 9)
!311 = !DILocalVariable(name: "__r2l11", scope: !308, file: !12, line: 242, type: !24)
!312 = !DILocalVariable(name: "__r2l12", scope: !308, file: !12, line: 242, type: !294)
!313 = !DILocalVariable(name: "__r2l13", scope: !314, file: !12, line: 245, type: !5)
!314 = distinct !DILexicalBlock(scope: !315, file: !12, line: 245, column: 16)
!315 = distinct !DILexicalBlock(scope: !316, file: !12, line: 244, column: 52)
!316 = distinct !DILexicalBlock(scope: !285, file: !12, line: 244, column: 9)
!317 = !DILocalVariable(name: "__r2l14", scope: !314, file: !12, line: 245, type: !24)
!318 = !DILocalVariable(name: "__r2l15", scope: !314, file: !12, line: 245, type: !294)
!319 = !DILocalVariable(name: "__r2l16", scope: !320, file: !12, line: 248, type: !5)
!320 = distinct !DILexicalBlock(scope: !321, file: !12, line: 248, column: 16)
!321 = distinct !DILexicalBlock(scope: !322, file: !12, line: 247, column: 52)
!322 = distinct !DILexicalBlock(scope: !285, file: !12, line: 247, column: 9)
!323 = !DILocalVariable(name: "__r2l17", scope: !320, file: !12, line: 248, type: !24)
!324 = !DILocalVariable(name: "__r2l18", scope: !320, file: !12, line: 248, type: !294)
!325 = !DILocalVariable(name: "__r2l19", scope: !326, file: !12, line: 251, type: !5)
!326 = distinct !DILexicalBlock(scope: !327, file: !12, line: 251, column: 16)
!327 = distinct !DILexicalBlock(scope: !328, file: !12, line: 250, column: 52)
!328 = distinct !DILexicalBlock(scope: !285, file: !12, line: 250, column: 9)
!329 = !DILocalVariable(name: "__r2l20", scope: !326, file: !12, line: 251, type: !24)
!330 = !DILocalVariable(name: "__r2l21", scope: !326, file: !12, line: 251, type: !294)
!331 = !DILocalVariable(name: "__r2l22", scope: !332, file: !12, line: 254, type: !5)
!332 = distinct !DILexicalBlock(scope: !333, file: !12, line: 254, column: 16)
!333 = distinct !DILexicalBlock(scope: !334, file: !12, line: 253, column: 52)
!334 = distinct !DILexicalBlock(scope: !285, file: !12, line: 253, column: 9)
!335 = !DILocalVariable(name: "__r2l23", scope: !332, file: !12, line: 254, type: !24)
!336 = !DILocalVariable(name: "__r2l24", scope: !332, file: !12, line: 254, type: !294)
!337 = !DILocalVariable(name: "__r2l25", scope: !338, file: !12, line: 257, type: !5)
!338 = distinct !DILexicalBlock(scope: !339, file: !12, line: 257, column: 16)
!339 = distinct !DILexicalBlock(scope: !340, file: !12, line: 256, column: 52)
!340 = distinct !DILexicalBlock(scope: !285, file: !12, line: 256, column: 9)
!341 = !DILocalVariable(name: "__r2l26", scope: !338, file: !12, line: 257, type: !24)
!342 = !DILocalVariable(name: "__r2l27", scope: !338, file: !12, line: 257, type: !294)
!343 = !DILocalVariable(name: "__r2l28", scope: !344, file: !12, line: 260, type: !5)
!344 = distinct !DILexicalBlock(scope: !285, file: !12, line: 260, column: 12)
!345 = !DILocalVariable(name: "__r2l29", scope: !344, file: !12, line: 260, type: !24)
!346 = !DILocalVariable(name: "__r2l30", scope: !344, file: !12, line: 260, type: !294)
!347 = !DILocalVariable(name: "__r2l31", scope: !348, file: !12, line: 261, type: !5)
!348 = distinct !DILexicalBlock(scope: !285, file: !12, line: 261, column: 12)
!349 = !DILocalVariable(name: "__r2l32", scope: !348, file: !12, line: 261, type: !24)
!350 = !DILocalVariable(name: "__r2l33", scope: !348, file: !12, line: 261, type: !294)
!351 = !DILocation(line: 230, column: 31, scope: !285)
!352 = !DILocation(line: 230, column: 41, scope: !285)
!353 = !DILocation(line: 230, column: 41, scope: !285, atomGroup: 1, atomRank: 2)
!354 = !DILocation(line: 0, scope: !285)
!355 = !DILocation(line: 232, column: 19, scope: !291)
!356 = !DILocation(line: 232, column: 29, scope: !291)
!357 = !DILocation(line: 232, column: 29, scope: !291, atomGroup: 2, atomRank: 2)
!358 = !DILocation(line: 232, column: 29, scope: !291, atomGroup: 2, atomRank: 1)
!359 = !DILocation(line: 0, scope: !289)
!360 = !DILocation(line: 0, scope: !21, inlinedAt: !361)
!361 = distinct !DILocation(line: 233, column: 97, scope: !289)
!362 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !361)
!363 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !361, atomGroup: 2, atomRank: 2)
!364 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !361, atomGroup: 2, atomRank: 1)
!365 = !DILocation(line: 233, column: 178, scope: !289)
!366 = !DILocation(line: 233, column: 194, scope: !289)
!367 = !DILocation(line: 0, scope: !138, inlinedAt: !368)
!368 = distinct !DILocation(line: 233, column: 161, scope: !289)
!369 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !368)
!370 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !368, atomGroup: 1, atomRank: 1)
!371 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !368, atomGroup: 2, atomRank: 1)
!372 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !368)
!373 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !368, atomGroup: 3, atomRank: 1)
!374 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !368)
!375 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !368, atomGroup: 4, atomRank: 2)
!376 = !DILocation(line: 233, column: 15, scope: !290, atomGroup: 3, atomRank: 2)
!377 = !DILocation(line: 235, column: 9, scope: !298)
!378 = !DILocation(line: 235, column: 19, scope: !298)
!379 = !DILocation(line: 234, column: 5, scope: !290)
!380 = !DILocation(line: 235, column: 29, scope: !298)
!381 = !DILocation(line: 235, column: 29, scope: !298, atomGroup: 7, atomRank: 2)
!382 = !DILocation(line: 235, column: 29, scope: !298, atomGroup: 7, atomRank: 1)
!383 = !DILocation(line: 0, scope: !296)
!384 = !DILocation(line: 0, scope: !21, inlinedAt: !385)
!385 = distinct !DILocation(line: 236, column: 99, scope: !296)
!386 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !385)
!387 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !385, atomGroup: 2, atomRank: 2)
!388 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !385, atomGroup: 2, atomRank: 1)
!389 = !DILocation(line: 236, column: 142, scope: !296, atomGroup: 11, atomRank: 2)
!390 = !DILocation(line: 236, column: 180, scope: !296)
!391 = !DILocation(line: 236, column: 196, scope: !296)
!392 = !DILocation(line: 0, scope: !138, inlinedAt: !393)
!393 = distinct !DILocation(line: 236, column: 163, scope: !296)
!394 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !393)
!395 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !393, atomGroup: 1, atomRank: 1)
!396 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !393, atomGroup: 2, atomRank: 1)
!397 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !393)
!398 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !393, atomGroup: 3, atomRank: 1)
!399 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !393)
!400 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !393, atomGroup: 4, atomRank: 2)
!401 = !DILocation(line: 236, column: 15, scope: !297, atomGroup: 8, atomRank: 2)
!402 = !DILocation(line: 238, column: 9, scope: !304)
!403 = !DILocation(line: 238, column: 19, scope: !304)
!404 = !DILocation(line: 237, column: 5, scope: !297)
!405 = !DILocation(line: 238, column: 29, scope: !304)
!406 = !DILocation(line: 238, column: 29, scope: !304, atomGroup: 12, atomRank: 2)
!407 = !DILocation(line: 238, column: 29, scope: !304, atomGroup: 12, atomRank: 1)
!408 = !DILocation(line: 0, scope: !302)
!409 = !DILocation(line: 0, scope: !21, inlinedAt: !410)
!410 = distinct !DILocation(line: 239, column: 98, scope: !302)
!411 = !DILocation(line: 239, column: 141, scope: !302, atomGroup: 16, atomRank: 2)
!412 = !DILocation(line: 239, column: 179, scope: !302)
!413 = !DILocation(line: 239, column: 195, scope: !302)
!414 = !DILocation(line: 0, scope: !138, inlinedAt: !415)
!415 = distinct !DILocation(line: 239, column: 162, scope: !302)
!416 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !415)
!417 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !415, atomGroup: 1, atomRank: 1)
!418 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !415, atomGroup: 2, atomRank: 1)
!419 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !415)
!420 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !415, atomGroup: 3, atomRank: 1)
!421 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !415, atomGroup: 4, atomRank: 2)
!422 = !DILocation(line: 239, column: 15, scope: !303, atomGroup: 13, atomRank: 2)
!423 = !DILocation(line: 241, column: 9, scope: !310)
!424 = !DILocation(line: 241, column: 19, scope: !310)
!425 = !DILocation(line: 240, column: 5, scope: !303)
!426 = !DILocation(line: 241, column: 29, scope: !310)
!427 = !DILocation(line: 241, column: 29, scope: !310, atomGroup: 17, atomRank: 2)
!428 = !DILocation(line: 241, column: 29, scope: !310, atomGroup: 17, atomRank: 1)
!429 = !DILocation(line: 0, scope: !308)
!430 = !DILocation(line: 0, scope: !21, inlinedAt: !431)
!431 = distinct !DILocation(line: 242, column: 99, scope: !308)
!432 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !431)
!433 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !431, atomGroup: 2, atomRank: 2)
!434 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !431, atomGroup: 2, atomRank: 1)
!435 = !DILocation(line: 242, column: 143, scope: !308, atomGroup: 21, atomRank: 2)
!436 = !DILocation(line: 242, column: 181, scope: !308)
!437 = !DILocation(line: 242, column: 199, scope: !308)
!438 = !DILocation(line: 0, scope: !138, inlinedAt: !439)
!439 = distinct !DILocation(line: 242, column: 164, scope: !308)
!440 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !439)
!441 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !439, atomGroup: 1, atomRank: 1)
!442 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !439, atomGroup: 2, atomRank: 1)
!443 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !439)
!444 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !439, atomGroup: 3, atomRank: 1)
!445 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !439)
!446 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !439, atomGroup: 4, atomRank: 2)
!447 = !DILocation(line: 242, column: 15, scope: !309, atomGroup: 18, atomRank: 2)
!448 = !DILocation(line: 244, column: 9, scope: !316)
!449 = !DILocation(line: 244, column: 19, scope: !316)
!450 = !DILocation(line: 243, column: 5, scope: !309)
!451 = !DILocation(line: 244, column: 29, scope: !316)
!452 = !DILocation(line: 244, column: 29, scope: !316, atomGroup: 22, atomRank: 2)
!453 = !DILocation(line: 244, column: 29, scope: !316, atomGroup: 22, atomRank: 1)
!454 = !DILocation(line: 0, scope: !314)
!455 = !DILocation(line: 0, scope: !21, inlinedAt: !456)
!456 = distinct !DILocation(line: 245, column: 100, scope: !314)
!457 = !DILocation(line: 245, column: 144, scope: !314, atomGroup: 26, atomRank: 2)
!458 = !DILocation(line: 245, column: 182, scope: !314)
!459 = !DILocation(line: 245, column: 200, scope: !314)
!460 = !DILocation(line: 0, scope: !138, inlinedAt: !461)
!461 = distinct !DILocation(line: 245, column: 165, scope: !314)
!462 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !461)
!463 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !461, atomGroup: 1, atomRank: 1)
!464 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !461, atomGroup: 2, atomRank: 1)
!465 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !461)
!466 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !461, atomGroup: 3, atomRank: 1)
!467 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !461, atomGroup: 4, atomRank: 2)
!468 = !DILocation(line: 245, column: 15, scope: !315, atomGroup: 23, atomRank: 2)
!469 = !DILocation(line: 247, column: 9, scope: !322)
!470 = !DILocation(line: 247, column: 19, scope: !322)
!471 = !DILocation(line: 247, column: 29, scope: !322)
!472 = !DILocation(line: 247, column: 29, scope: !322, atomGroup: 27, atomRank: 2)
!473 = !DILocation(line: 247, column: 29, scope: !322, atomGroup: 27, atomRank: 1)
!474 = !DILocation(line: 0, scope: !320)
!475 = !DILocation(line: 0, scope: !21, inlinedAt: !476)
!476 = distinct !DILocation(line: 248, column: 100, scope: !320)
!477 = !DILocation(line: 248, column: 144, scope: !320, atomGroup: 31, atomRank: 2)
!478 = !DILocation(line: 248, column: 182, scope: !320)
!479 = !DILocation(line: 0, scope: !138, inlinedAt: !480)
!480 = distinct !DILocation(line: 248, column: 165, scope: !320)
!481 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !480)
!482 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !480, atomGroup: 1, atomRank: 1)
!483 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !480, atomGroup: 2, atomRank: 1)
!484 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !480)
!485 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !480, atomGroup: 3, atomRank: 1)
!486 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !480, atomGroup: 4, atomRank: 2)
!487 = !DILocation(line: 248, column: 15, scope: !321, atomGroup: 28, atomRank: 2)
!488 = !DILocation(line: 250, column: 9, scope: !328)
!489 = !DILocation(line: 250, column: 19, scope: !328)
!490 = !DILocation(line: 249, column: 5, scope: !321)
!491 = !DILocation(line: 250, column: 29, scope: !328)
!492 = !DILocation(line: 250, column: 29, scope: !328, atomGroup: 32, atomRank: 2)
!493 = !DILocation(line: 250, column: 29, scope: !328, atomGroup: 32, atomRank: 1)
!494 = !DILocation(line: 0, scope: !326)
!495 = !DILocation(line: 0, scope: !21, inlinedAt: !496)
!496 = distinct !DILocation(line: 251, column: 98, scope: !326)
!497 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !496)
!498 = !DILocation(line: 75, column: 27, scope: !21, inlinedAt: !496, atomGroup: 2, atomRank: 2)
!499 = !DILocation(line: 75, column: 12, scope: !21, inlinedAt: !496, atomGroup: 2, atomRank: 1)
!500 = !DILocation(line: 251, column: 142, scope: !326, atomGroup: 36, atomRank: 2)
!501 = !DILocation(line: 251, column: 180, scope: !326)
!502 = !DILocation(line: 251, column: 198, scope: !326)
!503 = !DILocation(line: 0, scope: !138, inlinedAt: !504)
!504 = distinct !DILocation(line: 251, column: 163, scope: !326)
!505 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !504)
!506 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !504, atomGroup: 1, atomRank: 1)
!507 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !504, atomGroup: 2, atomRank: 1)
!508 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !504)
!509 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !504, atomGroup: 3, atomRank: 1)
!510 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !504)
!511 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !504, atomGroup: 4, atomRank: 2)
!512 = !DILocation(line: 251, column: 15, scope: !327, atomGroup: 33, atomRank: 2)
!513 = !DILocation(line: 253, column: 9, scope: !334)
!514 = !DILocation(line: 253, column: 19, scope: !334)
!515 = !DILocation(line: 252, column: 5, scope: !327)
!516 = !DILocation(line: 253, column: 29, scope: !334)
!517 = !DILocation(line: 253, column: 29, scope: !334, atomGroup: 37, atomRank: 2)
!518 = !DILocation(line: 253, column: 29, scope: !334, atomGroup: 37, atomRank: 1)
!519 = !DILocation(line: 0, scope: !332)
!520 = !DILocation(line: 0, scope: !21, inlinedAt: !521)
!521 = distinct !DILocation(line: 254, column: 100, scope: !332)
!522 = !DILocation(line: 254, column: 144, scope: !332, atomGroup: 41, atomRank: 2)
!523 = !DILocation(line: 254, column: 182, scope: !332)
!524 = !DILocation(line: 254, column: 200, scope: !332)
!525 = !DILocation(line: 0, scope: !138, inlinedAt: !526)
!526 = distinct !DILocation(line: 254, column: 165, scope: !332)
!527 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !526)
!528 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !526, atomGroup: 1, atomRank: 1)
!529 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !526, atomGroup: 2, atomRank: 1)
!530 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !526)
!531 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !526, atomGroup: 3, atomRank: 1)
!532 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !526, atomGroup: 4, atomRank: 2)
!533 = !DILocation(line: 254, column: 15, scope: !333, atomGroup: 38, atomRank: 2)
!534 = !DILocation(line: 256, column: 9, scope: !340)
!535 = !DILocation(line: 256, column: 19, scope: !340)
!536 = !DILocation(line: 256, column: 29, scope: !340)
!537 = !DILocation(line: 256, column: 29, scope: !340, atomGroup: 42, atomRank: 2)
!538 = !DILocation(line: 256, column: 29, scope: !340, atomGroup: 42, atomRank: 1)
!539 = !DILocation(line: 0, scope: !338)
!540 = !DILocation(line: 0, scope: !21, inlinedAt: !541)
!541 = distinct !DILocation(line: 257, column: 100, scope: !338)
!542 = !DILocation(line: 257, column: 144, scope: !338, atomGroup: 46, atomRank: 2)
!543 = !DILocation(line: 257, column: 182, scope: !338)
!544 = !DILocation(line: 0, scope: !138, inlinedAt: !545)
!545 = distinct !DILocation(line: 257, column: 165, scope: !338)
!546 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !545)
!547 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !545, atomGroup: 1, atomRank: 1)
!548 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !545, atomGroup: 2, atomRank: 1)
!549 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !545)
!550 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !545, atomGroup: 3, atomRank: 1)
!551 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !545, atomGroup: 4, atomRank: 2)
!552 = !DILocation(line: 257, column: 15, scope: !339, atomGroup: 43, atomRank: 2)
!553 = !DILocation(line: 260, column: 119, scope: !344)
!554 = !DILocation(line: 258, column: 5, scope: !339)
!555 = !DILocation(line: 0, scope: !344)
!556 = !DILocation(line: 260, column: 119, scope: !344, atomGroup: 50, atomRank: 2)
!557 = !DILocation(line: 260, column: 157, scope: !344)
!558 = !DILocation(line: 260, column: 175, scope: !344)
!559 = !DILocation(line: 0, scope: !138, inlinedAt: !560)
!560 = distinct !DILocation(line: 260, column: 140, scope: !344)
!561 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !560)
!562 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !560, atomGroup: 1, atomRank: 1)
!563 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !560, atomGroup: 2, atomRank: 1)
!564 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !560)
!565 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !560, atomGroup: 3, atomRank: 1)
!566 = !DILocation(line: 270, column: 16, scope: !138, inlinedAt: !560, atomGroup: 4, atomRank: 2)
!567 = !DILocation(line: 0, scope: !348)
!568 = !DILocation(line: 261, column: 119, scope: !348)
!569 = !DILocation(line: 261, column: 119, scope: !348, atomGroup: 54, atomRank: 2)
!570 = !DILocation(line: 261, column: 158, scope: !348)
!571 = !DILocation(line: 0, scope: !138, inlinedAt: !572)
!572 = distinct !DILocation(line: 261, column: 141, scope: !348)
!573 = !DILocation(line: 267, column: 11, scope: !138, inlinedAt: !572)
!574 = !DILocation(line: 267, column: 16, scope: !138, inlinedAt: !572, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 268, column: 18, scope: !138, inlinedAt: !572, atomGroup: 2, atomRank: 2)
!576 = !DILocation(line: 268, column: 16, scope: !138, inlinedAt: !572, atomGroup: 2, atomRank: 1)
!577 = !DILocation(line: 269, column: 11, scope: !138, inlinedAt: !572)
!578 = !DILocation(line: 269, column: 15, scope: !138, inlinedAt: !572, atomGroup: 3, atomRank: 1)
!579 = !DILocation(line: 263, column: 1, scope: !285, atomGroup: 55, atomRank: 1)
!580 = distinct !DISubprogram(name: "BtlPool_Term", scope: !12, file: !12, line: 110, type: !94, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !581, keyInstructions: true)
!581 = !{!582}
!582 = !DILocalVariable(name: "i", scope: !583, file: !12, line: 113, type: !24)
!583 = distinct !DILexicalBlock(scope: !584, file: !12, line: 112, column: 24)
!584 = distinct !DILexicalBlock(scope: !580, file: !12, line: 112, column: 9)
!585 = !DILocation(line: 112, column: 9, scope: !584)
!586 = !DILocation(line: 112, column: 18, scope: !584, atomGroup: 1, atomRank: 2)
!587 = !DILocation(line: 112, column: 18, scope: !584, atomGroup: 1, atomRank: 1)
!588 = !DILocation(line: 0, scope: !583)
!589 = !DILocation(line: 116, column: 17, scope: !590)
!590 = distinct !DILexicalBlock(scope: !591, file: !12, line: 116, column: 17)
!591 = distinct !DILexicalBlock(scope: !592, file: !12, line: 115, column: 34)
!592 = distinct !DILexicalBlock(scope: !583, file: !12, line: 115, column: 9)
!593 = !DILocation(line: 116, column: 34, scope: !590, atomGroup: 5, atomRank: 2)
!594 = !DILocation(line: 116, column: 34, scope: !590, atomGroup: 5, atomRank: 1)
!595 = !DILocation(line: 117, column: 84, scope: !596)
!596 = distinct !DILexicalBlock(scope: !590, file: !12, line: 116, column: 40)
!597 = !DILocation(line: 117, column: 103, scope: !596)
!598 = !DILocation(line: 117, column: 131, scope: !596)
!599 = !DILocation(line: 117, column: 129, scope: !596)
!600 = !DILocation(line: 117, column: 17, scope: !596)
!601 = !DILocation(line: 118, column: 13, scope: !596)
!602 = !DILocation(line: 119, column: 30, scope: !591, atomGroup: 6, atomRank: 1)
!603 = !DILocation(line: 115, column: 30, scope: !592, atomGroup: 7, atomRank: 2)
!604 = !DILocation(line: 115, column: 23, scope: !592, atomGroup: 3, atomRank: 1)
!605 = !DILocation(line: 115, column: 9, scope: !583, atomGroup: 4, atomRank: 1)
!606 = distinct !{!606, !607, !608}
!607 = !DILocation(line: 115, column: 9, scope: !583)
!608 = !DILocation(line: 120, column: 9, scope: !583)
!609 = !DILocation(line: 122, column: 9, scope: !610)
!610 = distinct !DILexicalBlock(scope: !580, file: !12, line: 122, column: 9)
!611 = !DILocation(line: 122, column: 23, scope: !610, atomGroup: 9, atomRank: 2)
!612 = !DILocation(line: 122, column: 23, scope: !610, atomGroup: 9, atomRank: 1)
!613 = !DILocation(line: 123, column: 19, scope: !614)
!614 = distinct !DILexicalBlock(scope: !610, file: !12, line: 122, column: 29)
!615 = !DILocation(line: 123, column: 9, scope: !614)
!616 = !DILocation(line: 124, column: 23, scope: !614, atomGroup: 10, atomRank: 1)
!617 = !DILocation(line: 125, column: 5, scope: !614)
!618 = !DILocation(line: 127, column: 12, scope: !619)
!619 = distinct !DILexicalBlock(scope: !580, file: !12, line: 127, column: 9)
!620 = !DILocation(line: 127, column: 22, scope: !619)
!621 = !DILocation(line: 127, column: 10, scope: !619)
!622 = !DILocation(line: 127, column: 32, scope: !619, atomGroup: 11, atomRank: 2)
!623 = !DILocation(line: 127, column: 32, scope: !619, atomGroup: 11, atomRank: 1)
!624 = !DILocation(line: 128, column: 19, scope: !625)
!625 = distinct !DILexicalBlock(scope: !619, file: !12, line: 127, column: 38)
!626 = !DILocation(line: 128, column: 9, scope: !625)
!627 = !DILocation(line: 129, column: 12, scope: !625)
!628 = !DILocation(line: 129, column: 22, scope: !625)
!629 = !DILocation(line: 129, column: 32, scope: !625, atomGroup: 12, atomRank: 1)
!630 = !DILocation(line: 131, column: 9, scope: !631)
!631 = distinct !DILexicalBlock(scope: !580, file: !12, line: 131, column: 9)
!632 = !DILocation(line: 130, column: 5, scope: !625)
!633 = !DILocation(line: 131, column: 18, scope: !631, atomGroup: 13, atomRank: 2)
!634 = !DILocation(line: 131, column: 18, scope: !631, atomGroup: 13, atomRank: 1)
!635 = !DILocation(line: 132, column: 19, scope: !636)
!636 = distinct !DILexicalBlock(scope: !631, file: !12, line: 131, column: 24)
!637 = !DILocation(line: 132, column: 9, scope: !636)
!638 = !DILocation(line: 133, column: 18, scope: !636, atomGroup: 14, atomRank: 1)
!639 = !DILocation(line: 134, column: 5, scope: !636)
!640 = !DILocation(line: 135, column: 1, scope: !580, atomGroup: 15, atomRank: 1)
!641 = !DISubprogram(name: "Port_Dbg3", scope: !12, file: !12, line: 32, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{null, !644, !25, !25, !25, !25}
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !645, size: 64)
!645 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!646 = !DISubprogram(name: "Heap_Free", scope: !181, file: !181, line: 24, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!647 = !DISubroutineType(types: !648)
!648 = !{null, !184}
!649 = distinct !DISubprogram(name: "BtlPool_Alloc", scope: !12, file: !12, line: 138, type: !650, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !652, keyInstructions: true)
!650 = !DISubroutineType(types: !651)
!651 = !{!184, !24, !24}
!652 = !{!653, !654, !655, !656, !657}
!653 = !DILocalVariable(name: "slot", arg: 1, scope: !649, file: !12, line: 138, type: !24)
!654 = !DILocalVariable(name: "size", arg: 2, scope: !649, file: !12, line: 138, type: !24)
!655 = !DILocalVariable(name: "aligned", scope: !649, file: !12, line: 139, type: !24)
!656 = !DILocalVariable(name: "s", scope: !649, file: !12, line: 140, type: !294)
!657 = !DILocalVariable(name: "ptr", scope: !649, file: !12, line: 141, type: !658)
!658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!659 = !DILocation(line: 0, scope: !649)
!660 = !DILocation(line: 0, scope: !211, inlinedAt: !661)
!661 = distinct !DILocation(line: 139, column: 19, scope: !649)
!662 = !DILocation(line: 275, column: 14, scope: !216, inlinedAt: !661, atomGroup: 1, atomRank: 2)
!663 = !DILocation(line: 275, column: 14, scope: !216, inlinedAt: !661, atomGroup: 1, atomRank: 1)
!664 = !DILocation(line: 276, column: 21, scope: !665, inlinedAt: !661)
!665 = distinct !DILexicalBlock(scope: !216, file: !12, line: 275, column: 20)
!666 = !DILocation(line: 276, column: 26, scope: !665, inlinedAt: !661)
!667 = !DILocation(line: 276, column: 31, scope: !665, inlinedAt: !661, atomGroup: 2, atomRank: 2)
!668 = !DILocation(line: 277, column: 5, scope: !665, inlinedAt: !661)
!669 = !DILocation(line: 140, column: 39, scope: !649)
!670 = !DILocation(line: 140, column: 39, scope: !649, atomGroup: 2, atomRank: 2)
!671 = !DILocation(line: 143, column: 19, scope: !672)
!672 = distinct !DILexicalBlock(scope: !649, file: !12, line: 143, column: 9)
!673 = !DILocation(line: 143, column: 48, scope: !672)
!674 = !DILocation(line: 143, column: 37, scope: !672)
!675 = !DILocation(line: 143, column: 29, scope: !672)
!676 = !DILocation(line: 143, column: 29, scope: !672, atomGroup: 3, atomRank: 2)
!677 = !DILocation(line: 143, column: 29, scope: !672, atomGroup: 3, atomRank: 1)
!678 = !DILocation(line: 144, column: 18, scope: !679)
!679 = distinct !DILexicalBlock(scope: !672, file: !12, line: 143, column: 55)
!680 = !DILocation(line: 144, column: 18, scope: !679, atomGroup: 4, atomRank: 2)
!681 = !DILocation(line: 145, column: 16, scope: !679, atomGroup: 5, atomRank: 2)
!682 = !DILocation(line: 145, column: 16, scope: !679, atomGroup: 5, atomRank: 1)
!683 = !DILocation(line: 146, column: 12, scope: !679)
!684 = !DILocation(line: 146, column: 17, scope: !679)
!685 = !DILocation(line: 146, column: 17, scope: !679, atomGroup: 6, atomRank: 2)
!686 = !DILocation(line: 146, column: 17, scope: !679, atomGroup: 6, atomRank: 1)
!687 = !DILocation(line: 148, column: 30, scope: !679)
!688 = !DILocalVariable(name: "slot", arg: 1, scope: !689, file: !12, line: 35, type: !24)
!689 = distinct !DISubprogram(name: "Port_PoolWatch", scope: !12, file: !12, line: 35, type: !690, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !692, keyInstructions: true)
!690 = !DISubroutineType(types: !691)
!691 = !{null, !24, !142}
!692 = !{!688, !693}
!693 = !DILocalVariable(name: "s", arg: 2, scope: !689, file: !12, line: 35, type: !142)
!694 = !DILocation(line: 0, scope: !689, inlinedAt: !695)
!695 = distinct !DILocation(line: 148, column: 9, scope: !679)
!696 = !DILocation(line: 36, column: 12, scope: !697, inlinedAt: !695)
!697 = distinct !DILexicalBlock(scope: !689, file: !12, line: 36, column: 9)
!698 = !DILocation(line: 36, column: 19, scope: !697, inlinedAt: !695)
!699 = !DILocation(line: 36, column: 17, scope: !697, inlinedAt: !695, atomGroup: 1, atomRank: 2)
!700 = !DILocation(line: 36, column: 17, scope: !697, inlinedAt: !695, atomGroup: 1, atomRank: 1)
!701 = !DILocation(line: 37, column: 26, scope: !702, inlinedAt: !695)
!702 = distinct !DILexicalBlock(scope: !703, file: !12, line: 37, column: 13)
!703 = distinct !DILexicalBlock(scope: !697, file: !12, line: 36, column: 40)
!704 = !DILocation(line: 37, column: 21, scope: !702, inlinedAt: !695, atomGroup: 2, atomRank: 2)
!705 = !DILocation(line: 37, column: 31, scope: !702, inlinedAt: !695, atomGroup: 2, atomRank: 1)
!706 = !DILocation(line: 38, column: 13, scope: !707, inlinedAt: !695)
!707 = distinct !DILexicalBlock(scope: !702, file: !12, line: 37, column: 66)
!708 = !DILocation(line: 40, column: 34, scope: !703, inlinedAt: !695, atomGroup: 4, atomRank: 2)
!709 = !DILocation(line: 39, column: 9, scope: !707, inlinedAt: !695)
!710 = !DILocation(line: 40, column: 29, scope: !703, inlinedAt: !695, atomGroup: 4, atomRank: 1)
!711 = !DILocation(line: 41, column: 5, scope: !703, inlinedAt: !695)
!712 = !DILocation(line: 154, column: 12, scope: !649, atomGroup: 10, atomRank: 2)
!713 = !DILocation(line: 150, column: 5, scope: !679)
!714 = !DILocation(line: 151, column: 12, scope: !715)
!715 = distinct !DILexicalBlock(scope: !672, file: !12, line: 150, column: 12)
!716 = !DILocation(line: 151, column: 17, scope: !715)
!717 = !DILocation(line: 151, column: 17, scope: !715, atomGroup: 7, atomRank: 2)
!718 = !DILocation(line: 151, column: 17, scope: !715, atomGroup: 7, atomRank: 1)
!719 = !DILocation(line: 152, column: 15, scope: !715, atomGroup: 8, atomRank: 3)
!720 = !DILocation(line: 0, scope: !672)
!721 = !DILocation(line: 154, column: 5, scope: !649, atomGroup: 10, atomRank: 1)
!722 = !DILocation(line: 0, scope: !211)
!723 = !DILocation(line: 275, column: 14, scope: !216, atomGroup: 1, atomRank: 2)
!724 = !DILocation(line: 275, column: 14, scope: !216, atomGroup: 1, atomRank: 1)
!725 = !DILocation(line: 276, column: 21, scope: !665)
!726 = !DILocation(line: 276, column: 26, scope: !665)
!727 = !DILocation(line: 276, column: 31, scope: !665, atomGroup: 2, atomRank: 2)
!728 = !DILocation(line: 277, column: 5, scope: !665)
!729 = !DILocation(line: 278, column: 5, scope: !211, atomGroup: 3, atomRank: 1)
!730 = distinct !DISubprogram(name: "BtlPool_Free", scope: !12, file: !12, line: 158, type: !731, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !733, keyInstructions: true)
!731 = !DISubroutineType(types: !732)
!732 = !{null, !24, !184}
!733 = !{!734, !735}
!734 = !DILocalVariable(name: "slot", arg: 1, scope: !730, file: !12, line: 158, type: !24)
!735 = !DILocalVariable(name: "ptr", arg: 2, scope: !730, file: !12, line: 158, type: !184)
!736 = !DILocation(line: 0, scope: !730)
!737 = !DILocation(line: 159, column: 11, scope: !738)
!738 = distinct !DILexicalBlock(scope: !730, file: !12, line: 159, column: 9)
!739 = !DILocation(line: 159, column: 21, scope: !738)
!740 = !DILocation(line: 159, column: 50, scope: !738)
!741 = !DILocation(line: 159, column: 39, scope: !738)
!742 = !DILocation(line: 159, column: 31, scope: !738)
!743 = !DILocation(line: 159, column: 31, scope: !738, atomGroup: 1, atomRank: 2)
!744 = !DILocation(line: 159, column: 9, scope: !738, atomGroup: 1, atomRank: 1)
!745 = !DILocation(line: 161, column: 13, scope: !746)
!746 = distinct !DILexicalBlock(scope: !747, file: !12, line: 160, column: 23)
!747 = distinct !DILexicalBlock(scope: !748, file: !12, line: 160, column: 13)
!748 = distinct !DILexicalBlock(scope: !738, file: !12, line: 159, column: 58)
!749 = !DILocation(line: 162, column: 9, scope: !746)
!750 = !DILocation(line: 164, column: 1, scope: !730, atomGroup: 3, atomRank: 1)
!751 = distinct !DISubprogram(name: "BtlPool_Reset", scope: !12, file: !12, line: 167, type: !44, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !752, keyInstructions: true)
!752 = !{!753, !754}
!753 = !DILocalVariable(name: "slot", arg: 1, scope: !751, file: !12, line: 167, type: !24)
!754 = !DILocalVariable(name: "s", scope: !751, file: !12, line: 168, type: !294)
!755 = !DILocation(line: 0, scope: !751)
!756 = !DILocation(line: 168, column: 39, scope: !751)
!757 = !DILocation(line: 170, column: 19, scope: !758)
!758 = distinct !DILexicalBlock(scope: !751, file: !12, line: 170, column: 9)
!759 = !DILocation(line: 170, column: 48, scope: !758)
!760 = !DILocation(line: 170, column: 37, scope: !758)
!761 = !DILocation(line: 170, column: 29, scope: !758)
!762 = !DILocation(line: 170, column: 29, scope: !758, atomGroup: 2, atomRank: 2)
!763 = !DILocation(line: 170, column: 29, scope: !758, atomGroup: 2, atomRank: 1)
!764 = !DILocation(line: 168, column: 39, scope: !751, atomGroup: 1, atomRank: 2)
!765 = !DILocation(line: 171, column: 21, scope: !766, atomGroup: 3, atomRank: 2)
!766 = distinct !DILexicalBlock(scope: !758, file: !12, line: 170, column: 55)
!767 = !DILocation(line: 171, column: 12, scope: !766)
!768 = !DILocation(line: 171, column: 16, scope: !766, atomGroup: 3, atomRank: 1)
!769 = !DILocation(line: 172, column: 12, scope: !766)
!770 = !DILocation(line: 172, column: 17, scope: !766, atomGroup: 4, atomRank: 1)
!771 = !DILocation(line: 173, column: 5, scope: !766)
!772 = !DILocation(line: 174, column: 1, scope: !751, atomGroup: 5, atomRank: 1)
!773 = distinct !DISubprogram(name: "BtlPool_SetCurrent", scope: !12, file: !12, line: 177, type: !44, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !774, keyInstructions: true)
!774 = !{!775}
!775 = !DILocalVariable(name: "slot", arg: 1, scope: !773, file: !12, line: 177, type: !24)
!776 = !DILocation(line: 0, scope: !773)
!777 = !DILocation(line: 178, column: 5, scope: !773)
!778 = !DILocation(line: 178, column: 15, scope: !773)
!779 = !DILocation(line: 178, column: 23, scope: !773, atomGroup: 1, atomRank: 1)
!780 = !DILocation(line: 179, column: 1, scope: !773, atomGroup: 2, atomRank: 1)
!781 = distinct !DISubprogram(name: "BtlPool_GetCurrent", scope: !12, file: !12, line: 182, type: !191, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!782 = !DILocation(line: 183, column: 12, scope: !781)
!783 = !DILocation(line: 183, column: 22, scope: !781)
!784 = !DILocation(line: 183, column: 22, scope: !781, atomGroup: 1, atomRank: 2)
!785 = !DILocation(line: 183, column: 5, scope: !781, atomGroup: 1, atomRank: 1)
!786 = distinct !DISubprogram(name: "BtlPool_SetInitArg", scope: !12, file: !12, line: 187, type: !44, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !787, keyInstructions: true)
!787 = !{!788}
!788 = !DILocalVariable(name: "arg", arg: 1, scope: !786, file: !12, line: 187, type: !24)
!789 = !DILocation(line: 0, scope: !786)
!790 = !DILocation(line: 188, column: 21, scope: !786, atomGroup: 1, atomRank: 1)
!791 = !DILocation(line: 189, column: 1, scope: !786, atomGroup: 2, atomRank: 1)
!792 = !DILocation(line: 0, scope: !138)
!793 = !DILocation(line: 267, column: 11, scope: !138)
!794 = !DILocation(line: 267, column: 16, scope: !138, atomGroup: 1, atomRank: 1)
!795 = !DILocation(line: 268, column: 18, scope: !138, atomGroup: 2, atomRank: 2)
!796 = !DILocation(line: 268, column: 16, scope: !138, atomGroup: 2, atomRank: 1)
!797 = !DILocation(line: 269, column: 11, scope: !138)
!798 = !DILocation(line: 269, column: 15, scope: !138, atomGroup: 3, atomRank: 1)
!799 = !DILocation(line: 270, column: 16, scope: !138)
!800 = !DILocation(line: 270, column: 16, scope: !138, atomGroup: 4, atomRank: 2)
!801 = !DILocation(line: 270, column: 5, scope: !138, atomGroup: 4, atomRank: 1)
!802 = !DISubprogram(name: "Port_PoolFull", scope: !12, file: !12, line: 33, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{null, !25, !25, !25}
