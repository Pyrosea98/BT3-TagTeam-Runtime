; ModuleID = '/src/src/battle/eft_v_b.c'
source_filename = "/src/src/battle/eft_v_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftVGroup = type { i32, [12 x i8] }
%struct.EftImpactInit = type { i32, float, float, i32, %struct.EftImpactArg }
%struct.EftImpactArg = type { %union.EftVVec, %union.EftVVec, i32, i32, i32, i32 }
%union.EftVVec = type { %struct.anon }
%struct.anon = type { float, float, float, float }

@gEftImpact = external local_unnamed_addr global i32, align 4
@__const.EftImpact_GetNodeMask.hit = private unnamed_addr constant [17 x i8] c"\01\01\08\10\01\02\08\01\02\08\10\01\02\08\01\01\02", align 16
@__const.EftImpact_GetNodeMask.blast = private unnamed_addr constant [13 x i8] c"\01\01\01\01\02\01\02\01\02\01\02\01\02", align 1
@gEftImpactList = external local_unnamed_addr global i32, align 4
@gEftImpactClass = external global [6 x i32], align 16
@switch.table.EftImpact_Init = private unnamed_addr constant [13 x i32] [i32 808, i32 808, i32 808, i32 1608, i32 1608, i32 1608, i32 1608, i32 2408, i32 2408, i32 2408, i32 3208, i32 4008, i32 4008], align 4
@switch.table.EftImpact_Init.2 = private unnamed_addr constant [12 x i32] [i32 5608, i32 6408, i32 7208, i32 7208, i32 8008, i32 8008, i32 8808, i32 8808, i32 9608, i32 9608, i32 10408, i32 10408], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_SpawnParts(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(i32 %0, !68, !DIExpression(), !135)
    #dbg_value(ptr %1, !69, !DIExpression(), !135)
    #dbg_value(ptr %2, !70, !DIExpression(), !135)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !136
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !137
    #dbg_value(ptr addrspace(271) %5, !71, !DIExpression(), !135)
    #dbg_value(i32 0, !125, !DIExpression(), !135)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36
  %8 = addrspacecast ptr addrspace(271) %7 to ptr
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1344
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1348
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 752
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = addrspacecast ptr addrspace(271) %5 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1352
  br label %17, !dbg !138

17:                                               ; preds = %3, %51
  %18 = phi i64 [ 0, %3 ], [ %52, %51 ]
    #dbg_value(i64 %18, !125, !DIExpression(), !135)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !139
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !140
  %21 = trunc nuw nsw i64 %18 to i32, !dbg !141
  %22 = shl nuw nsw i32 1, %21, !dbg !141
  %23 = and i32 %20, %22, !dbg !142
  %24 = icmp eq i32 %23, 0, !dbg !143
  br i1 %24, label %51, label %25, !dbg !144

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw %struct.EftVGroup, ptr %6, i64 %18, !dbg !145
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !146
    #dbg_value(ptr addrspace(271) %27, !127, !DIExpression(), !147)
    #dbg_value(i32 0, !126, !DIExpression(), !135)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !148
  %30 = icmp eq i8 %29, 0, !dbg !149
  br i1 %30, label %51, label %31, !dbg !150

31:                                               ; preds = %25, %46
  %32 = phi i32 [ %47, %46 ], [ 0, %25 ]
    #dbg_value(i32 %32, !126, !DIExpression(), !135)
  %33 = load i32, ptr addrspace(271) %9, align 16, !dbg !151
  %34 = and i32 %33, 1, !dbg !152
  %35 = and i32 %33, 4, !dbg !153
  %36 = load i8, ptr addrspace(271) %10, align 4, !dbg !154
  %37 = zext i8 %36 to i32, !dbg !155
  %38 = tail call i32 @EftEmit_GetFlagsFromMask(ptr noundef nonnull %2, ptr noundef %8, i32 noundef %0, i32 noundef %21, i32 noundef %32, i32 noundef %34, i32 noundef %35, i32 noundef %37) #6, !dbg !156
    #dbg_value(i32 %38, !132, !DIExpression(), !157)
  %39 = load i32, ptr addrspace(271) %9, align 16, !dbg !158
  %40 = and i32 %39, 8, !dbg !160
  %41 = icmp eq i32 %40, 0, !dbg !161
  %42 = select i1 %41, i32 %38, i32 2, !dbg !162
    #dbg_value(i32 %42, !132, !DIExpression(), !157)
  %43 = icmp eq i32 %42, 0, !dbg !163
  br i1 %43, label %46, label %44, !dbg !165

44:                                               ; preds = %31
  %45 = load float, ptr addrspace(271) %16, align 8, !dbg !166
  tail call void @EftEmit_Spawn(ptr noundef nonnull %2, ptr noundef %8, ptr noundef %12, ptr noundef %14, ptr noundef %15, i32 noundef %0, i32 noundef 0, i32 noundef 2, i32 noundef %21, i32 noundef %32, i32 noundef %42, float noundef %45) #6, !dbg !168
  br label %46, !dbg !169

46:                                               ; preds = %44, %31
  %47 = add nuw nsw i32 %32, 1, !dbg !170
    #dbg_value(i32 %47, !126, !DIExpression(), !135)
  %48 = load i8, ptr addrspace(271) %28, align 1, !dbg !148
  %49 = zext i8 %48 to i32, !dbg !171
  %50 = icmp samesign ult i32 %47, %49, !dbg !172
  br i1 %50, label %31, label %51, !dbg !173, !llvm.loop !174

51:                                               ; preds = %46, %25, %17
  %52 = add nuw nsw i64 %18, 1, !dbg !177
    #dbg_value(i64 %52, !125, !DIExpression(), !135)
  %53 = icmp eq i64 %52, 19, !dbg !178
  br i1 %53, label %54, label %17, !dbg !179, !llvm.loop !180

54:                                               ; preds = %51
  ret void, !dbg !183
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !184 dso_local i32 @EftEmit_GetFlagsFromMask(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !189 dso_local void @EftEmit_Spawn(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @EftImpact_GetSet(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !194 {
    #dbg_value(i32 %0, !198, !DIExpression(), !200)
    #dbg_value(i32 %1, !199, !DIExpression(), !200)
  %3 = icmp eq i32 %0, 0, !dbg !201
  %4 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !203
  br i1 %3, label %5, label %8, !dbg !204

5:                                                ; preds = %2
  %6 = add i32 %1, -4, !dbg !205
  %7 = icmp ult i32 %6, 13, !dbg !205
  br i1 %7, label %11, label %19, !dbg !205

8:                                                ; preds = %2
  %9 = add i32 %1, -1, !dbg !207
  %10 = icmp ult i32 %9, 12, !dbg !207
  br i1 %10, label %15, label %19, !dbg !207

11:                                               ; preds = %5
  %12 = zext nneg i32 %6 to i64, !dbg !205
  %13 = getelementptr inbounds nuw i32, ptr @switch.table.EftImpact_Init, i64 %12, !dbg !205
  %14 = load i32, ptr %13, align 4, !dbg !205
  br label %19, !dbg !205

15:                                               ; preds = %8
  %16 = zext nneg i32 %9 to i64, !dbg !207
  %17 = getelementptr inbounds nuw i32, ptr @switch.table.EftImpact_Init.2, i64 %16, !dbg !207
  %18 = load i32, ptr %17, align 4, !dbg !207
  br label %19, !dbg !207

19:                                               ; preds = %8, %15, %5, %11
  %20 = phi i32 [ 8, %5 ], [ %14, %11 ], [ %18, %15 ], [ 4808, %8 ]
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %20, !dbg !203
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !203
  ret ptr %22, !dbg !209
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i8 @EftImpact_GetNodeMask(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !210 {
    #dbg_value(i32 %0, !214, !DIExpression(), !227)
    #dbg_value(i32 %1, !215, !DIExpression(), !227)
  %3 = icmp eq i32 %0, 0, !dbg !228
  %4 = sext i32 %1 to i64, !dbg !229
  %5 = select i1 %3, ptr @__const.EftImpact_GetNodeMask.hit, ptr @__const.EftImpact_GetNodeMask.blast, !dbg !229
  %6 = getelementptr inbounds i8, ptr %5, i64 %4, !dbg !229
  %7 = load i8, ptr %6, align 1, !dbg !230
  ret i8 %7, !dbg !231
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_Init(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !232 {
    #dbg_value(ptr %0, !254, !DIExpression(), !267)
    #dbg_value(ptr %1, !255, !DIExpression(), !267)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !268
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !269
    #dbg_value(ptr addrspace(271) %4, !256, !DIExpression(), !267)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !270
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !271
    #dbg_value(ptr addrspace(271) %6, !257, !DIExpression(), !267)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !272
    #dbg_value(ptr addrspace(271) %7, !259, !DIExpression(), !267)
  %8 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !273
  %9 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef 1376) #6, !dbg !274
  %10 = load i32, ptr %1, align 16, !dbg !275
  %11 = trunc i32 %10 to i8, !dbg !276
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1349, !dbg !277
  store i8 %11, ptr addrspace(271) %12, align 1, !dbg !278
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !279
  %14 = load i32, ptr addrspace(271) %13, align 16, !dbg !280
  %15 = trunc i32 %14 to i8, !dbg !281
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1350, !dbg !282
  store i8 %15, ptr addrspace(271) %16, align 2, !dbg !283
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !284
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !285
  %19 = trunc i32 %18 to i8, !dbg !286
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1351, !dbg !287
  store i8 %19, ptr addrspace(271) %20, align 1, !dbg !288
  %21 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !289
  tail call void @Vec4_Copy(ptr noundef %21, ptr noundef nonnull %5) #6, !dbg !290
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !291
  tail call void @Vec4_Copy(ptr noundef %8, ptr noundef nonnull %22) #6, !dbg !292
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !293
  store float 1.000000e+00, ptr addrspace(271) %23, align 4, !dbg !294
  tail call void @Vec3_Normalize(ptr noundef %8, ptr noundef %8) #6, !dbg !295
  %24 = load i8, ptr addrspace(271) %12, align 1, !dbg !296
  %25 = icmp eq i8 %24, 0, !dbg !297
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !298
  %27 = load float, ptr %26, align 4, !dbg !298
  br i1 %25, label %28, label %46, !dbg !299

28:                                               ; preds = %2
  %29 = fcmp ugt float %27, 0.000000e+00, !dbg !300
  br i1 %29, label %44, label %30, !dbg !301

30:                                               ; preds = %28
  %31 = load i8, ptr addrspace(271) %20, align 1, !dbg !302
    #dbg_value(i8 %31, !262, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !303)
  %32 = icmp ugt i8 %31, 1, !dbg !304
  %33 = select i1 %32, i8 0, i8 %31, !dbg !306
  %34 = zext i8 %33 to i32, !dbg !306
    #dbg_value(i32 %34, !262, !DIExpression(), !303)
  %35 = tail call float @BtlScene_GetCharScale(i32 noundef %34) #6, !dbg !307
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1352, !dbg !308
  %37 = fcmp olt float %35, 0x3FE6666660000000, !dbg !309
  %38 = select i1 %37, float 0x3FE6666660000000, float %35, !dbg !311
  %39 = fmul float %38, 7.500000e-01, !dbg !312
  store float %39, ptr addrspace(271) %36, align 8, !dbg !313
  %40 = load i8, ptr addrspace(271) %16, align 2, !dbg !314
  %41 = icmp eq i8 %40, 1, !dbg !316
  br i1 %41, label %42, label %53, !dbg !317

42:                                               ; preds = %30
  %43 = fmul float %39, 0x3FF3333320000000, !dbg !318
  store float %43, ptr addrspace(271) %36, align 8, !dbg !320
  br label %53, !dbg !321

44:                                               ; preds = %28
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1352, !dbg !322
  store float %27, ptr addrspace(271) %45, align 8, !dbg !324
  br label %51

46:                                               ; preds = %2
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1352, !dbg !325
  store float %27, ptr addrspace(271) %47, align 8, !dbg !327
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !328
  %49 = load float, ptr %48, align 8, !dbg !329
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1356, !dbg !330
  store float %49, ptr addrspace(271) %50, align 4, !dbg !331
  br label %51

51:                                               ; preds = %46, %44
  %52 = load i8, ptr addrspace(271) %16, align 2, !dbg !332
  br label %53, !dbg !333

53:                                               ; preds = %51, %30, %42
  %54 = phi i8 [ %52, %51 ], [ %40, %30 ], [ 1, %42 ], !dbg !332
  %55 = load i32, ptr %1, align 16, !dbg !333
    #dbg_value(i32 %55, !198, !DIExpression(), !334)
    #dbg_value(i8 %54, !199, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !334)
  %56 = icmp eq i32 %55, 0, !dbg !336
  %57 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !337
  br i1 %56, label %58, label %61, !dbg !338

58:                                               ; preds = %53
    #dbg_value(i8 %54, !199, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !334)
  %59 = add i8 %54, -4, !dbg !339
  %60 = icmp ult i8 %59, 13, !dbg !339
  br i1 %60, label %64, label %72, !dbg !339

61:                                               ; preds = %53
  %62 = add i8 %54, -1, !dbg !340
  %63 = icmp ult i8 %62, 12, !dbg !340
  br i1 %63, label %68, label %72, !dbg !340

64:                                               ; preds = %58
  %65 = zext nneg i8 %59 to i64, !dbg !339
  %66 = getelementptr inbounds nuw i32, ptr @switch.table.EftImpact_Init, i64 %65, !dbg !339
  %67 = load i32, ptr %66, align 4, !dbg !339
  br label %72, !dbg !339

68:                                               ; preds = %61
  %69 = zext nneg i8 %62 to i64, !dbg !340
  %70 = getelementptr inbounds nuw i32, ptr @switch.table.EftImpact_Init.2, i64 %69, !dbg !340
  %71 = load i32, ptr %70, align 4, !dbg !340
  br label %72, !dbg !340

72:                                               ; preds = %61, %68, %58, %64
  %73 = phi i32 [ 8, %58 ], [ %67, %64 ], [ %71, %68 ], [ 4808, %61 ]
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %73, !dbg !337
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !337
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !341
  store ptr addrspace(271) %74, ptr addrspace(271) %76, align 16, !dbg !342
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !343
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !344
  tail call void @EftEmit_InitState(ptr noundef %75, ptr noundef %78) #6, !dbg !345
  %79 = load ptr addrspace(271), ptr addrspace(271) %76, align 16, !dbg !346
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !347
  %81 = tail call i32 @EftEmit_GetEndFrames(ptr noundef %80) #6, !dbg !348
  %82 = sitofp i32 %81 to float, !dbg !349
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1364, !dbg !350
  store float %82, ptr addrspace(271) %83, align 4, !dbg !351
  %84 = load i8, ptr addrspace(271) %12, align 1, !dbg !352
  %85 = load i8, ptr addrspace(271) %16, align 2, !dbg !353
    #dbg_value(i8 %84, !214, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !354)
    #dbg_value(i8 %85, !215, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !354)
  %86 = icmp eq i8 %84, 0, !dbg !356
  %87 = zext i8 %85 to i64, !dbg !357
  %88 = select i1 %86, ptr @__const.EftImpact_GetNodeMask.hit, ptr @__const.EftImpact_GetNodeMask.blast, !dbg !357
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 %87, !dbg !357
  %90 = load i8, ptr %89, align 1, !dbg !358
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1348, !dbg !359
  store i8 %90, ptr addrspace(271) %91, align 4, !dbg !360
    #dbg_value(i32 0, !261, !DIExpression(), !267)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 752
  %93 = addrspacecast ptr addrspace(271) %92 to ptr
  %94 = zext i8 %90 to i32, !dbg !361
  %95 = and i32 %94, 1, !dbg !365
  %96 = icmp eq i32 %95, 0, !dbg !365
  br i1 %96, label %100, label %97, !dbg !366

97:                                               ; preds = %72
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 0, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  %98 = load i8, ptr addrspace(271) %91, align 4, !dbg !369
  %99 = zext i8 %98 to i32, !dbg !361
  br label %100, !dbg !370

100:                                              ; preds = %72, %97
  %101 = phi i32 [ %94, %72 ], [ %99, %97 ], !dbg !361
    #dbg_value(i32 1, !261, !DIExpression(), !267)
  %102 = and i32 %101, 2, !dbg !371
  %103 = icmp eq i32 %102, 0, !dbg !371
  br i1 %103, label %107, label %104, !dbg !372

104:                                              ; preds = %100
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 1, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  %105 = load i8, ptr addrspace(271) %91, align 4, !dbg !369
  %106 = zext i8 %105 to i32, !dbg !361
  br label %107, !dbg !370

107:                                              ; preds = %104, %100
  %108 = phi i32 [ %106, %104 ], [ %101, %100 ], !dbg !361
    #dbg_value(i32 2, !261, !DIExpression(), !267)
  %109 = and i32 %108, 4, !dbg !373
  %110 = icmp eq i32 %109, 0, !dbg !373
  br i1 %110, label %114, label %111, !dbg !374

111:                                              ; preds = %107
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 2, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  %112 = load i8, ptr addrspace(271) %91, align 4, !dbg !369
  %113 = zext i8 %112 to i32, !dbg !361
  br label %114, !dbg !370

114:                                              ; preds = %111, %107
  %115 = phi i32 [ %113, %111 ], [ %108, %107 ], !dbg !361
    #dbg_value(i32 3, !261, !DIExpression(), !267)
  %116 = and i32 %115, 8, !dbg !375
  %117 = icmp eq i32 %116, 0, !dbg !375
  br i1 %117, label %121, label %118, !dbg !376

118:                                              ; preds = %114
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 3, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  %119 = load i8, ptr addrspace(271) %91, align 4, !dbg !369
  %120 = zext i8 %119 to i32, !dbg !361
  br label %121, !dbg !370

121:                                              ; preds = %118, %114
  %122 = phi i32 [ %120, %118 ], [ %115, %114 ], !dbg !361
    #dbg_value(i32 4, !261, !DIExpression(), !267)
  %123 = and i32 %122, 16, !dbg !377
  %124 = icmp eq i32 %123, 0, !dbg !377
  br i1 %124, label %128, label %125, !dbg !378

125:                                              ; preds = %121
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 4, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  %126 = load i8, ptr addrspace(271) %91, align 4, !dbg !369
  %127 = zext i8 %126 to i32, !dbg !361
  br label %128, !dbg !370

128:                                              ; preds = %125, %121
  %129 = phi i32 [ %127, %125 ], [ %122, %121 ], !dbg !361
    #dbg_value(i32 5, !261, !DIExpression(), !267)
  %130 = and i32 %129, 32, !dbg !379
  %131 = icmp eq i32 %130, 0, !dbg !379
  br i1 %131, label %133, label %132, !dbg !380

132:                                              ; preds = %128
  tail call void @EftEmit_SetNode(ptr noundef %93, i32 noundef 5, i32 noundef -1, ptr noundef %21) #6, !dbg !367
  br label %133, !dbg !370

133:                                              ; preds = %132, %128
    #dbg_value(i32 6, !261, !DIExpression(), !267)
  %134 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !381
  %135 = load i8, ptr addrspace(271) %12, align 1, !dbg !382
  %136 = zext i8 %135 to i32, !dbg !381
  %137 = getelementptr inbounds nuw i32, ptr addrspace(271) %134, i32 %136, !dbg !381
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !383
  %139 = add nsw i32 %138, 1, !dbg !384
  store i32 %139, ptr addrspace(271) %137, align 4, !dbg !385
  ret void, !dbg !386
}

; Function Attrs: noimplicitfloat
declare !dbg !387 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local float @BtlScene_GetCharScale(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local void @EftEmit_InitState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !401 dso_local i32 @EftEmit_GetEndFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @EftEmit_SetNode(ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !407 {
    #dbg_value(ptr %0, !411, !DIExpression(), !413)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !414
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !415
    #dbg_value(ptr addrspace(271) %3, !412, !DIExpression(), !413)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !416
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !416
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !417
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !418
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !419
  tail call void @EftEmit_TermState(ptr noundef %6, ptr noundef %8) #6, !dbg !420
  %9 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !421
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1349, !dbg !422
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !422
  %12 = zext i8 %11 to i32, !dbg !421
  %13 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %12, !dbg !421
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !423
  %15 = add nsw i32 %14, -1, !dbg !424
  store i32 %15, ptr addrspace(271) %13, align 4, !dbg !425
  ret void, !dbg !426
}

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local void @EftEmit_TermState(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !428 {
    #dbg_value(ptr %0, !430, !DIExpression(), !433)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !434
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !435
    #dbg_value(ptr addrspace(271) %3, !431, !DIExpression(), !433)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1351, !dbg !436
  %5 = load i8, ptr addrspace(271) %4, align 1, !dbg !436
  %6 = zext i8 %5 to i32, !dbg !438
  %7 = tail call i32 @BtlScene_IsEffectStopped(i32 noundef %6, i32 noundef 2) #6, !dbg !439
  %8 = icmp eq i32 %7, 0, !dbg !440
  br i1 %8, label %9, label %96, !dbg !441

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1349, !dbg !442
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !442
  %12 = icmp eq i8 %11, 0, !dbg !444
  br i1 %12, label %19, label %13, !dbg !445

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1356, !dbg !446
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !446
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !448
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !449
  %18 = fsub float %17, %15, !dbg !450
  store float %18, ptr addrspace(271) %16, align 4, !dbg !451
  br label %19, !dbg !452

19:                                               ; preds = %13, %9
    #dbg_value(i32 0, !432, !DIExpression(), !433)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1348
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 752
  %22 = addrspacecast ptr addrspace(271) %21 to ptr
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16
  %24 = addrspacecast ptr addrspace(271) %23 to ptr
  %25 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %26 = zext i8 %25 to i32, !dbg !457
  %27 = and i32 %26, 1, !dbg !458
  %28 = icmp eq i32 %27, 0, !dbg !458
  br i1 %28, label %32, label %29, !dbg !459

29:                                               ; preds = %19
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 0, ptr noundef %24) #6, !dbg !460
  %30 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %31 = zext i8 %30 to i32, !dbg !457
  br label %32, !dbg !462

32:                                               ; preds = %19, %29
  %33 = phi i32 [ %26, %19 ], [ %31, %29 ], !dbg !457
    #dbg_value(i32 1, !432, !DIExpression(), !433)
  %34 = and i32 %33, 2, !dbg !463
  %35 = icmp eq i32 %34, 0, !dbg !463
  br i1 %35, label %39, label %36, !dbg !464

36:                                               ; preds = %32
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 1, ptr noundef %24) #6, !dbg !460
  %37 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %38 = zext i8 %37 to i32, !dbg !457
  br label %39, !dbg !462

39:                                               ; preds = %36, %32
  %40 = phi i32 [ %38, %36 ], [ %33, %32 ], !dbg !457
    #dbg_value(i32 2, !432, !DIExpression(), !433)
  %41 = and i32 %40, 4, !dbg !465
  %42 = icmp eq i32 %41, 0, !dbg !465
  br i1 %42, label %46, label %43, !dbg !466

43:                                               ; preds = %39
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 2, ptr noundef %24) #6, !dbg !460
  %44 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %45 = zext i8 %44 to i32, !dbg !457
  br label %46, !dbg !462

46:                                               ; preds = %43, %39
  %47 = phi i32 [ %45, %43 ], [ %40, %39 ], !dbg !457
    #dbg_value(i32 3, !432, !DIExpression(), !433)
  %48 = and i32 %47, 8, !dbg !467
  %49 = icmp eq i32 %48, 0, !dbg !467
  br i1 %49, label %53, label %50, !dbg !468

50:                                               ; preds = %46
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 3, ptr noundef %24) #6, !dbg !460
  %51 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %52 = zext i8 %51 to i32, !dbg !457
  br label %53, !dbg !462

53:                                               ; preds = %50, %46
  %54 = phi i32 [ %52, %50 ], [ %47, %46 ], !dbg !457
    #dbg_value(i32 4, !432, !DIExpression(), !433)
  %55 = and i32 %54, 16, !dbg !469
  %56 = icmp eq i32 %55, 0, !dbg !469
  br i1 %56, label %60, label %57, !dbg !470

57:                                               ; preds = %53
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 4, ptr noundef %24) #6, !dbg !460
  %58 = load i8, ptr addrspace(271) %20, align 4, !dbg !453
  %59 = zext i8 %58 to i32, !dbg !457
  br label %60, !dbg !462

60:                                               ; preds = %57, %53
  %61 = phi i32 [ %59, %57 ], [ %54, %53 ], !dbg !457
    #dbg_value(i32 5, !432, !DIExpression(), !433)
  %62 = and i32 %61, 32, !dbg !471
  %63 = icmp eq i32 %62, 0, !dbg !471
  br i1 %63, label %65, label %64, !dbg !472

64:                                               ; preds = %60
  tail call void @EftEmit_SetNodePos(ptr noundef %22, i32 noundef 5, ptr noundef %24) #6, !dbg !460
  br label %65, !dbg !462

65:                                               ; preds = %64, %60
    #dbg_value(i32 6, !432, !DIExpression(), !433)
  %66 = load i8, ptr addrspace(271) %4, align 1, !dbg !473
  %67 = zext i8 %66 to i32, !dbg !474
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !475
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 16, !dbg !475
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !476
  tail call void @EftImpact_SpawnParts(i32 noundef %67, ptr noundef nonnull %0, ptr noundef %70) #7, !dbg !477
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !478
  %72 = load i32, ptr addrspace(271) %71, align 16, !dbg !478
  %73 = and i32 %72, 1, !dbg !480
  %74 = icmp eq i32 %73, 0, !dbg !481
  br i1 %74, label %75, label %78, !dbg !482

75:                                               ; preds = %65
  %76 = and i32 %72, 2, !dbg !483
  %77 = icmp eq i32 %76, 0, !dbg !485
  br i1 %77, label %96, label %84, !dbg !486

78:                                               ; preds = %65
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !487
  %80 = load float, ptr addrspace(271) %79, align 16, !dbg !489
  %81 = fadd float %80, 1.000000e+00, !dbg !490
  store float %81, ptr addrspace(271) %79, align 16, !dbg !491
  %82 = and i32 %72, 2, !dbg !483
  %83 = icmp eq i32 %82, 0, !dbg !492
  br i1 %83, label %85, label %84, !dbg !493

84:                                               ; preds = %78, %75
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !494
  br label %96, !dbg !496

85:                                               ; preds = %78
  %86 = and i32 %72, 4, !dbg !497
  %87 = icmp eq i32 %86, 0, !dbg !501
  br i1 %87, label %88, label %94, !dbg !502

88:                                               ; preds = %85
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1360, !dbg !503
  %90 = load float, ptr addrspace(271) %89, align 16, !dbg !503
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1364, !dbg !504
  %92 = load float, ptr addrspace(271) %91, align 4, !dbg !504
  %93 = fcmp ult float %90, %92, !dbg !505
  br i1 %93, label %96, label %94, !dbg !506

94:                                               ; preds = %88, %85
  %95 = or disjoint i32 %72, 2, !dbg !507
  store i32 %95, ptr addrspace(271) %71, align 16, !dbg !509
  br label %96, !dbg !510

96:                                               ; preds = %75, %84, %88, %94, %1
  ret void, !dbg !511
}

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local i32 @BtlScene_IsEffectStopped(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @EftEmit_SetNodePos(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !518 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_PostUpdate(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !519 {
    #dbg_value(ptr %0, !521, !DIExpression(), !523)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !524
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !525
    #dbg_value(ptr addrspace(271) %3, !522, !DIExpression(), !523)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #6, !dbg !526
  %5 = icmp eq i32 %4, 0, !dbg !528
  br i1 %5, label %6, label %26, !dbg !529

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !530
  %8 = load i32, ptr addrspace(271) %7, align 16, !dbg !530
  %9 = and i32 %8, 16, !dbg !532
  %10 = icmp eq i32 %9, 0, !dbg !533
  br i1 %10, label %23, label %11, !dbg !534

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !535
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !535
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !538
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !539
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !540
  %17 = tail call i32 @EftEmit_UpdateAlive(ptr noundef %14, ptr noundef %16) #6, !dbg !541
  %18 = icmp eq i32 %17, 0, !dbg !542
  %19 = load i32, ptr addrspace(271) %7, align 16, !dbg !543
  %20 = zext i1 %18 to i32, !dbg !544
  %21 = or i32 %19, %20, !dbg !544
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1348, !dbg !545
  store i8 0, ptr addrspace(271) %22, align 4, !dbg !546
  br label %23, !dbg !547

23:                                               ; preds = %11, %6
  %24 = phi i32 [ %21, %11 ], [ %8, %6 ], !dbg !543
  %25 = or i32 %24, 16, !dbg !548
  store i32 %25, ptr addrspace(271) %7, align 16, !dbg !549
  br label %26, !dbg !550

26:                                               ; preds = %1, %23
  ret void, !dbg !551
}

; Function Attrs: noimplicitfloat
declare !dbg !552 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local i32 @EftEmit_UpdateAlive(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpact_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !558 {
    #dbg_value(ptr %0, !560, !DIExpression(), !562)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !563
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !564
    #dbg_value(ptr addrspace(271) %3, !561, !DIExpression(), !562)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1344, !dbg !565
  %5 = load i32, ptr addrspace(271) %4, align 16, !dbg !565
  %6 = and i32 %5, 8, !dbg !567
  %7 = icmp eq i32 %6, 0, !dbg !568
  br i1 %7, label %8, label %15, !dbg !569

8:                                                ; preds = %1
  %9 = or disjoint i32 %5, 8, !dbg !570
  store i32 %9, ptr addrspace(271) %4, align 16, !dbg !572
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !573
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 16, !dbg !573
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !574
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !575
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !576
  tail call void @EftEmit_KillAll(ptr noundef %12, ptr noundef %14) #6, !dbg !577
  br label %15, !dbg !578

15:                                               ; preds = %8, %1
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #6, !dbg !579
  ret void, !dbg !580
}

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local void @EftEmit_KillAll(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftImpact_Draw(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !582 {
    #dbg_value(ptr %0, !584, !DIExpression(), !585)
  ret void, !dbg !586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpactMgr_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !587 {
    #dbg_assign(i1 poison, !595, !DIExpression(), !603, ptr poison, !DIExpression(), !604)
    #dbg_assign(i1 poison, !600, !DIExpression(), !605, ptr poison, !DIExpression(), !606)
    #dbg_value(ptr %0, !589, !DIExpression(), !607)
    #dbg_value(i64 11208, !591, !DIExpression(), !608)
  %2 = tail call i32 @BtlPool_GetCurrent() #6, !dbg !609
    #dbg_value(i32 %2, !594, !DIExpression(), !608)
  %3 = tail call ptr @BtlPool_Alloc(i32 noundef %2, i32 noundef 11208) #6, !dbg !610
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !611
  store ptr addrspace(271) %4, ptr @gEftImpact, align 4, !dbg !612
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 11208) #6, !dbg !613
  %6 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef 30, i32 noundef 1376) #6, !dbg !614
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !615
  store ptr addrspace(271) %7, ptr @gEftImpactList, align 4, !dbg !616
    #dbg_assign(i1 poison, !595, !DIExpression(), !617, ptr poison, !DIExpression(), !604)
    #dbg_value(i32 0, !590, !DIExpression(), !607)
    #dbg_value(i64 0, !590, !DIExpression(), !607)
  %8 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !621
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %10, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 12) #6, !dbg !623
    #dbg_value(i64 1, !590, !DIExpression(), !607)
  %11 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 808, !dbg !618
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %13, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 32) #6, !dbg !623
    #dbg_value(i64 2, !590, !DIExpression(), !607)
  %14 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1608, !dbg !618
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %16, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 37) #6, !dbg !623
    #dbg_value(i64 3, !590, !DIExpression(), !607)
  %17 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2408, !dbg !618
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %19, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 76) #6, !dbg !623
    #dbg_value(i64 4, !590, !DIExpression(), !607)
  %20 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 3208, !dbg !618
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %22, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 102) #6, !dbg !623
    #dbg_value(i64 5, !590, !DIExpression(), !607)
  %23 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !618
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4008, !dbg !618
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !622
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %25, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 115) #6, !dbg !623
    #dbg_value(i64 6, !590, !DIExpression(), !607)
    #dbg_value(i64 0, !590, !DIExpression(), !607)
  %26 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4808, !dbg !627
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %28, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 136) #6, !dbg !629
    #dbg_value(i64 1, !590, !DIExpression(), !607)
  %29 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 5608, !dbg !624
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %31, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 145) #6, !dbg !629
    #dbg_value(i64 2, !590, !DIExpression(), !607)
  %32 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 6408, !dbg !624
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %34, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 164) #6, !dbg !629
    #dbg_value(i64 3, !590, !DIExpression(), !607)
  %35 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 7208, !dbg !624
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %37, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 185) #6, !dbg !629
    #dbg_value(i64 4, !590, !DIExpression(), !607)
  %38 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8008, !dbg !624
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %40, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 242) #6, !dbg !629
    #dbg_value(i64 5, !590, !DIExpression(), !607)
  %41 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8808, !dbg !624
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %43, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 282) #6, !dbg !629
    #dbg_value(i64 6, !590, !DIExpression(), !607)
  %44 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 9608, !dbg !624
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %46, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 311) #6, !dbg !629
    #dbg_value(i64 7, !590, !DIExpression(), !607)
  %47 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !624
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 10408, !dbg !624
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !628
  tail call void @EftEmit_LoadSet(ptr noundef null, ptr noundef %49, ptr noundef null, ptr noundef null, i32 noundef 1, i32 noundef 344) #6, !dbg !629
    #dbg_value(i64 8, !590, !DIExpression(), !607)
  ret void, !dbg !630
}

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !632 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local void @EftEmit_LoadSet(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpactMgr_Term(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !642 {
    #dbg_value(ptr %0, !644, !DIExpression(), !658)
    #dbg_value(i32 0, !645, !DIExpression(), !658)
    #dbg_value(i32 0, !645, !DIExpression(), !658)
  %2 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !662
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %4) #6, !dbg !664
    #dbg_value(i32 1, !645, !DIExpression(), !658)
  %5 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 808, !dbg !659
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %7) #6, !dbg !664
    #dbg_value(i32 2, !645, !DIExpression(), !658)
  %8 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1608, !dbg !659
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %10) #6, !dbg !664
    #dbg_value(i32 3, !645, !DIExpression(), !658)
  %11 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2408, !dbg !659
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %13) #6, !dbg !664
    #dbg_value(i32 4, !645, !DIExpression(), !658)
  %14 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3208, !dbg !659
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %16) #6, !dbg !664
    #dbg_value(i32 5, !645, !DIExpression(), !658)
  %17 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !659
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4008, !dbg !659
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !663
  tail call void @EftEmit_FreeSet(ptr noundef %19) #6, !dbg !664
    #dbg_value(i32 6, !645, !DIExpression(), !658)
    #dbg_value(i32 0, !645, !DIExpression(), !658)
  %20 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4808, !dbg !668
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %22) #6, !dbg !670
    #dbg_value(i32 1, !645, !DIExpression(), !658)
  %23 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5608, !dbg !665
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %25) #6, !dbg !670
    #dbg_value(i32 2, !645, !DIExpression(), !658)
  %26 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6408, !dbg !665
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %28) #6, !dbg !670
    #dbg_value(i32 3, !645, !DIExpression(), !658)
  %29 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 7208, !dbg !665
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %31) #6, !dbg !670
    #dbg_value(i32 4, !645, !DIExpression(), !658)
  %32 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8008, !dbg !665
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %34) #6, !dbg !670
    #dbg_value(i32 5, !645, !DIExpression(), !658)
  %35 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8808, !dbg !665
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %37) #6, !dbg !670
    #dbg_value(i32 6, !645, !DIExpression(), !658)
  %38 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 9608, !dbg !665
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %40) #6, !dbg !670
    #dbg_value(i32 7, !645, !DIExpression(), !658)
  %41 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !665
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 10408, !dbg !665
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !669
  tail call void @EftEmit_FreeSet(ptr noundef %43) #6, !dbg !670
    #dbg_value(i32 8, !645, !DIExpression(), !658)
  %44 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !671
    #dbg_value(ptr addrspace(271) %44, !646, !DIExpression(), !672)
  %45 = tail call i32 @BtlPool_GetCurrent() #6, !dbg !673
    #dbg_value(i32 %45, !657, !DIExpression(), !672)
  %46 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !674
  tail call void @BtlPool_Free(i32 noundef %45, ptr noundef %46) #6, !dbg !675
  store ptr addrspace(271) null, ptr @gEftImpact, align 4, !dbg !676
  ret void, !dbg !677
}

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @EftEmit_FreeSet(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftImpactMgr_Update(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !684 {
    #dbg_value(ptr %0, !686, !DIExpression(), !688)
    #dbg_value(i32 0, !687, !DIExpression(), !688)
    #dbg_value(i32 0, !687, !DIExpression(), !688)
  %2 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !692
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %4) #6, !dbg !694
    #dbg_value(i32 1, !687, !DIExpression(), !688)
  %5 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 808, !dbg !689
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %7) #6, !dbg !694
    #dbg_value(i32 2, !687, !DIExpression(), !688)
  %8 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1608, !dbg !689
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %10) #6, !dbg !694
    #dbg_value(i32 3, !687, !DIExpression(), !688)
  %11 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2408, !dbg !689
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %13) #6, !dbg !694
    #dbg_value(i32 4, !687, !DIExpression(), !688)
  %14 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3208, !dbg !689
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %16) #6, !dbg !694
    #dbg_value(i32 5, !687, !DIExpression(), !688)
  %17 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !689
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4008, !dbg !689
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !693
  tail call void @EftEmit_BeginFrame(ptr noundef %19) #6, !dbg !694
    #dbg_value(i32 6, !687, !DIExpression(), !688)
    #dbg_value(i32 0, !687, !DIExpression(), !688)
  %20 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4808, !dbg !698
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %22) #6, !dbg !700
    #dbg_value(i32 1, !687, !DIExpression(), !688)
  %23 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 5608, !dbg !695
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %25) #6, !dbg !700
    #dbg_value(i32 2, !687, !DIExpression(), !688)
  %26 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6408, !dbg !695
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %28) #6, !dbg !700
    #dbg_value(i32 3, !687, !DIExpression(), !688)
  %29 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 7208, !dbg !695
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %31) #6, !dbg !700
    #dbg_value(i32 4, !687, !DIExpression(), !688)
  %32 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8008, !dbg !695
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %34) #6, !dbg !700
    #dbg_value(i32 5, !687, !DIExpression(), !688)
  %35 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8808, !dbg !695
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %37) #6, !dbg !700
    #dbg_value(i32 6, !687, !DIExpression(), !688)
  %38 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 9608, !dbg !695
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %40) #6, !dbg !700
    #dbg_value(i32 7, !687, !DIExpression(), !688)
  %41 = load ptr addrspace(271), ptr @gEftImpact, align 4, !dbg !695
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 10408, !dbg !695
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !699
  tail call void @EftEmit_BeginFrame(ptr noundef %43) #6, !dbg !700
    #dbg_value(i32 8, !687, !DIExpression(), !688)
  ret void, !dbg !701
}

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @EftEmit_BeginFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftImpactMgr_Reset(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !703 {
    #dbg_value(ptr %0, !705, !DIExpression(), !706)
  ret void, !dbg !707
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftImpact_SpawnHit(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !708 {
  %2 = alloca %struct.EftImpactInit, align 16, !DIAssignID !715
    #dbg_assign(i1 poison, !714, !DIExpression(), !715, ptr %2, !DIExpression(), !716)
    #dbg_value(ptr %0, !713, !DIExpression(), !716)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !717
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !718
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %3, ptr noundef nonnull align 16 dereferenceable(48) %0, i64 48, i1 false), !dbg !719, !DIAssignID !720
    #dbg_assign(i1 poison, !714, !DIExpression(DW_OP_LLVM_fragment, 128, 384), !720, ptr %3, !DIExpression(), !716)
  store i32 0, ptr %2, align 16, !dbg !721, !DIAssignID !722
    #dbg_assign(i32 0, !714, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !722, ptr %2, !DIExpression(), !716)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !723
  store float 0.000000e+00, ptr %4, align 4, !dbg !724, !DIAssignID !725
    #dbg_assign(float 0.000000e+00, !714, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !725, ptr %4, !DIExpression(), !716)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !726
  store float 0.000000e+00, ptr %5, align 8, !dbg !727, !DIAssignID !728
    #dbg_assign(float 0.000000e+00, !714, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !728, ptr %5, !DIExpression(), !716)
  %6 = load ptr addrspace(271), ptr @gEftImpactList, align 4, !dbg !729
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !729
  %8 = call ptr @BtlTaskList_AddTail(ptr noundef %7, ptr noundef nonnull @gEftImpactClass, ptr noundef nonnull %2) #6, !dbg !730
  %9 = icmp ne ptr %8, null, !dbg !731
  %10 = zext i1 %9 to i32, !dbg !732
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !733
  ret i32 %10, !dbg !734
}

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftImpact_SpawnHitScaled(ptr noundef readonly captures(none) %0, float noundef %1) local_unnamed_addr #0 !dbg !738 {
  %3 = alloca %struct.EftImpactInit, align 16, !DIAssignID !745
    #dbg_assign(i1 poison, !744, !DIExpression(), !745, ptr %3, !DIExpression(), !746)
    #dbg_value(ptr %0, !742, !DIExpression(), !746)
    #dbg_value(float %1, !743, !DIExpression(), !746)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !747
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !748
  store float %1, ptr %4, align 4, !dbg !749, !DIAssignID !750
    #dbg_assign(float %1, !744, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !750, ptr %4, !DIExpression(), !746)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !751
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %5, ptr noundef nonnull align 16 dereferenceable(48) %0, i64 48, i1 false), !dbg !752, !DIAssignID !753
    #dbg_assign(i1 poison, !744, !DIExpression(DW_OP_LLVM_fragment, 128, 384), !753, ptr %5, !DIExpression(), !746)
  store i32 0, ptr %3, align 16, !dbg !754, !DIAssignID !755
    #dbg_assign(i32 0, !744, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !755, ptr %3, !DIExpression(), !746)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !756
  store float 0.000000e+00, ptr %6, align 8, !dbg !757, !DIAssignID !758
    #dbg_assign(float 0.000000e+00, !744, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !758, ptr %6, !DIExpression(), !746)
  %7 = load ptr addrspace(271), ptr @gEftImpactList, align 4, !dbg !759
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !759
  %9 = call ptr @BtlTaskList_AddTail(ptr noundef %8, ptr noundef nonnull @gEftImpactClass, ptr noundef nonnull %3) #6, !dbg !760
  %10 = icmp ne ptr %9, null, !dbg !761
  %11 = zext i1 %10 to i32, !dbg !762
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !763
  ret i32 %11, !dbg !764
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftImpact_SpawnBlast(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !765 {
  %4 = alloca %struct.EftImpactInit, align 16, !DIAssignID !773
    #dbg_assign(i1 poison, !772, !DIExpression(), !773, ptr %4, !DIExpression(), !774)
    #dbg_value(ptr %0, !769, !DIExpression(), !774)
    #dbg_value(float %1, !770, !DIExpression(), !774)
    #dbg_value(float %2, !771, !DIExpression(), !774)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !775
  store i32 1, ptr %4, align 16, !dbg !776, !DIAssignID !777
    #dbg_assign(i32 1, !772, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !777, ptr %4, !DIExpression(), !774)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !778
  store float %1, ptr %5, align 4, !dbg !779, !DIAssignID !780
    #dbg_assign(float %1, !772, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !780, ptr %5, !DIExpression(), !774)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !781
  store float %2, ptr %6, align 8, !dbg !782, !DIAssignID !783
    #dbg_assign(float %2, !772, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !783, ptr %6, !DIExpression(), !774)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !784
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %7, ptr noundef nonnull align 16 dereferenceable(48) %0, i64 48, i1 false), !dbg !785, !DIAssignID !786
    #dbg_assign(i1 poison, !772, !DIExpression(DW_OP_LLVM_fragment, 128, 384), !786, ptr %7, !DIExpression(), !774)
  %8 = load ptr addrspace(271), ptr @gEftImpactList, align 4, !dbg !787
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !787
  %10 = call ptr @BtlTaskList_AddTail(ptr noundef %9, ptr noundef nonnull @gEftImpactClass, ptr noundef nonnull %4) #6, !dbg !788
  %11 = icmp ne ptr %10, null, !dbg !789
  %12 = zext i1 %11 to i32, !dbg !790
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !791
  ret i32 %12, !dbg !792
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_v_b.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "EftImpact_SpawnParts", scope: !11, file: !11, line: 14, type: !12, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !67, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/eft_v_b.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !17, !36}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVTask", file: !19, line: 67, baseType: !20)
!19 = !DIFile(filename: "include/battle/eft_v.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVTask", file: !19, line: 62, size: 480, elements: !21)
!21 = !{!22, !28, !31, !35}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !20, file: !19, line: 63, baseType: !23, size: 320)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 320, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 40)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !20, file: !19, line: 64, baseType: !29, size: 32, offset: 320)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !20, file: !19, line: 65, baseType: !32, size: 96, offset: 352)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 96, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 12)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !20, file: !19, line: 66, baseType: !30, size: 32, offset: 448)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVSet", file: !19, line: 289, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVSet", file: !19, line: 284, size: 6400, elements: !39)
!39 = !{!40, !44, !48, !63}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !38, file: !19, line: 285, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !43)
!43 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !38, file: !19, line: 286, baseType: !45, size: 64, offset: 32)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 2)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !38, file: !19, line: 287, baseType: !49, size: 2432, offset: 96)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 2432, elements: !61)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVGroup", file: !19, line: 282, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVGroup", file: !19, line: 279, size: 128, elements: !52)
!52 = !{!53, !60}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !51, file: !19, line: 280, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVGroupDef", file: !19, line: 277, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVGroupDef", file: !19, line: 274, size: 16, elements: !57)
!57 = !{!58, !59}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !56, file: !19, line: 275, baseType: !24, size: 8)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !56, file: !19, line: 276, baseType: !24, size: 8, offset: 8)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !51, file: !19, line: 281, baseType: !32, size: 96, offset: 32)
!61 = !{!62}
!62 = !DISubrange(count: 19)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk13C", scope: !38, file: !19, line: 288, baseType: !64, size: 3872, offset: 2528)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 3872, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 484)
!67 = !{!68, !69, !70, !71, !125, !126, !127, !132}
!68 = !DILocalVariable(name: "objId", arg: 1, scope: !10, file: !11, line: 14, type: !14)
!69 = !DILocalVariable(name: "task", arg: 2, scope: !10, file: !11, line: 14, type: !17)
!70 = !DILocalVariable(name: "set", arg: 3, scope: !10, file: !11, line: 14, type: !36)
!71 = !DILocalVariable(name: "w", scope: !10, file: !11, line: 15, type: !72)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftImpactWork", file: !19, line: 342, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftImpactWork", file: !19, line: 326, size: 11008, elements: !75)
!75 = !{!76, !93, !94, !96, !104, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !74, file: !19, line: 327, baseType: !77, size: 128, align: 128)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVVec", file: !19, line: 35, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "EftVVec", file: !19, line: 27, size: 128, align: 128, elements: !79)
!79 = !{!80, !89}
!80 = !DIDerivedType(tag: DW_TAG_member, scope: !78, file: !19, line: 28, baseType: !81, size: 128)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !78, file: !19, line: 28, size: 128, elements: !82)
!82 = !{!83, !86, !87, !88}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !81, file: !19, line: 29, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !85)
!85 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !81, file: !19, line: 30, baseType: !84, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !81, file: !19, line: 31, baseType: !84, size: 32, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !81, file: !19, line: 32, baseType: !84, size: 32, offset: 96)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !78, file: !19, line: 34, baseType: !90, size: 128)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 128, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 4)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !74, file: !19, line: 328, baseType: !77, size: 128, align: 128, offset: 128)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !74, file: !19, line: 329, baseType: !95, size: 32, offset: 256)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !74, file: !19, line: 330, baseType: !97, size: 5728, offset: 288)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVState", file: !19, line: 293, baseType: !98)
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVState", file: !19, line: 291, size: 5728, elements: !99)
!99 = !{!100}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !98, file: !19, line: 292, baseType: !101, size: 5728)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 5728, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 716)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !74, file: !19, line: 331, baseType: !105, size: 4736, offset: 6016)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVNodes", file: !19, line: 297, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVNodes", file: !19, line: 295, size: 4736, elements: !107)
!107 = !{!108}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !106, file: !19, line: 296, baseType: !109, size: 4736)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 4736, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 592)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !74, file: !19, line: 332, baseType: !14, size: 32, offset: 10752)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !74, file: !19, line: 333, baseType: !24, size: 8, offset: 10784)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !74, file: !19, line: 334, baseType: !24, size: 8, offset: 10792)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !74, file: !19, line: 335, baseType: !24, size: 8, offset: 10800)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !74, file: !19, line: 336, baseType: !24, size: 8, offset: 10808)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !74, file: !19, line: 337, baseType: !84, size: 32, offset: 10816)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "rise", scope: !74, file: !19, line: 338, baseType: !84, size: 32, offset: 10848)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !74, file: !19, line: 339, baseType: !84, size: 32, offset: 10880)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "endFrames", scope: !74, file: !19, line: 340, baseType: !84, size: 32, offset: 10912)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk558", scope: !74, file: !19, line: 341, baseType: !122, size: 64, offset: 10944)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 8)
!125 = !DILocalVariable(name: "type", scope: !10, file: !11, line: 16, type: !14)
!126 = !DILocalVariable(name: "i", scope: !10, file: !11, line: 17, type: !14)
!127 = !DILocalVariable(name: "g", scope: !128, file: !11, line: 21, type: !54)
!128 = distinct !DILexicalBlock(scope: !129, file: !11, line: 20, column: 39)
!129 = distinct !DILexicalBlock(scope: !130, file: !11, line: 20, column: 13)
!130 = distinct !DILexicalBlock(scope: !131, file: !11, line: 19, column: 39)
!131 = distinct !DILexicalBlock(scope: !10, file: !11, line: 19, column: 5)
!132 = !DILocalVariable(name: "flags", scope: !133, file: !11, line: 24, type: !14)
!133 = distinct !DILexicalBlock(scope: !134, file: !11, line: 23, column: 44)
!134 = distinct !DILexicalBlock(scope: !128, file: !11, line: 23, column: 13)
!135 = !DILocation(line: 0, scope: !10)
!136 = !DILocation(line: 15, column: 46, scope: !10)
!137 = !DILocation(line: 15, column: 46, scope: !10, atomGroup: 1, atomRank: 2)
!138 = !DILocation(line: 19, column: 5, scope: !10, atomGroup: 36, atomRank: 1)
!139 = !DILocation(line: 20, column: 19, scope: !129)
!140 = !DILocation(line: 20, column: 13, scope: !129)
!141 = !DILocation(line: 20, column: 29, scope: !129)
!142 = !DILocation(line: 20, column: 24, scope: !129)
!143 = !DILocation(line: 20, column: 24, scope: !129, atomGroup: 5, atomRank: 2)
!144 = !DILocation(line: 20, column: 24, scope: !129, atomGroup: 5, atomRank: 1)
!145 = !DILocation(line: 21, column: 47, scope: !128)
!146 = !DILocation(line: 21, column: 62, scope: !128, atomGroup: 6, atomRank: 2)
!147 = !DILocation(line: 0, scope: !128)
!148 = !DILocation(line: 23, column: 32, scope: !134)
!149 = !DILocation(line: 23, column: 27, scope: !134, atomGroup: 33, atomRank: 1)
!150 = !DILocation(line: 23, column: 13, scope: !128, atomGroup: 34, atomRank: 1)
!151 = !DILocation(line: 24, column: 89, scope: !133)
!152 = !DILocation(line: 24, column: 95, scope: !133)
!153 = !DILocation(line: 25, column: 63, scope: !133)
!154 = !DILocation(line: 25, column: 74, scope: !133)
!155 = !DILocation(line: 25, column: 71, scope: !133)
!156 = !DILocation(line: 24, column: 29, scope: !133, atomGroup: 10, atomRank: 2)
!157 = !DILocation(line: 0, scope: !133)
!158 = !DILocation(line: 27, column: 24, scope: !159)
!159 = distinct !DILexicalBlock(scope: !133, file: !11, line: 27, column: 21)
!160 = !DILocation(line: 27, column: 30, scope: !159)
!161 = !DILocation(line: 27, column: 30, scope: !159, atomGroup: 11, atomRank: 2)
!162 = !DILocation(line: 27, column: 30, scope: !159, atomGroup: 11, atomRank: 1)
!163 = !DILocation(line: 30, column: 21, scope: !164, atomGroup: 13, atomRank: 2)
!164 = distinct !DILexicalBlock(scope: !133, file: !11, line: 30, column: 21)
!165 = !DILocation(line: 30, column: 21, scope: !164, atomGroup: 13, atomRank: 1)
!166 = !DILocation(line: 31, column: 112, scope: !167)
!167 = distinct !DILexicalBlock(scope: !164, file: !11, line: 30, column: 28)
!168 = !DILocation(line: 31, column: 21, scope: !167)
!169 = !DILocation(line: 32, column: 17, scope: !167)
!170 = !DILocation(line: 23, column: 40, scope: !134, atomGroup: 14, atomRank: 2)
!171 = !DILocation(line: 23, column: 29, scope: !134)
!172 = !DILocation(line: 23, column: 27, scope: !134, atomGroup: 8, atomRank: 1)
!173 = !DILocation(line: 23, column: 13, scope: !128, atomGroup: 9, atomRank: 1)
!174 = distinct !{!174, !175, !176}
!175 = !DILocation(line: 23, column: 13, scope: !128)
!176 = !DILocation(line: 33, column: 13, scope: !128)
!177 = !DILocation(line: 19, column: 35, scope: !131, atomGroup: 16, atomRank: 2)
!178 = !DILocation(line: 19, column: 25, scope: !131, atomGroup: 3, atomRank: 1)
!179 = !DILocation(line: 19, column: 5, scope: !10, atomGroup: 4, atomRank: 1)
!180 = distinct !{!180, !181, !182}
!181 = !DILocation(line: 19, column: 5, scope: !10)
!182 = !DILocation(line: 35, column: 5, scope: !10)
!183 = !DILocation(line: 36, column: 1, scope: !10, atomGroup: 18, atomRank: 1)
!184 = !DISubprogram(name: "EftEmit_GetFlagsFromMask", scope: !185, file: !185, line: 89, type: !186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!185 = !DIFile(filename: "include/battle/eft_v_ext.h", directory: "/src")
!186 = !DISubroutineType(types: !187)
!187 = !{!14, !36, !188, !14, !14, !14, !14, !14, !14}
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!189 = !DISubprogram(name: "EftEmit_Spawn", scope: !185, file: !185, line: 91, type: !190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!190 = !DISubroutineType(types: !191)
!191 = !{null, !36, !188, !192, !193, !193, !14, !14, !14, !14, !14, !14, !84}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 64)
!194 = distinct !DISubprogram(name: "EftImpact_GetSet", scope: !11, file: !11, line: 39, type: !195, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !197, keyInstructions: true)
!195 = !DISubroutineType(types: !196)
!196 = !{!36, !14, !42}
!197 = !{!198, !199}
!198 = !DILocalVariable(name: "group", arg: 1, scope: !194, file: !11, line: 39, type: !14)
!199 = !DILocalVariable(name: "id", arg: 2, scope: !194, file: !11, line: 39, type: !42)
!200 = !DILocation(line: 0, scope: !194)
!201 = !DILocation(line: 40, column: 15, scope: !202, atomGroup: 1, atomRank: 2)
!202 = distinct !DILexicalBlock(scope: !194, file: !11, line: 40, column: 9)
!203 = !DILocation(line: 0, scope: !202)
!204 = !DILocation(line: 40, column: 15, scope: !202, atomGroup: 1, atomRank: 1)
!205 = !DILocation(line: 41, column: 9, scope: !206, atomGroup: 2, atomRank: 1)
!206 = distinct !DILexicalBlock(scope: !202, file: !11, line: 40, column: 21)
!207 = !DILocation(line: 68, column: 9, scope: !208, atomGroup: 9, atomRank: 1)
!208 = distinct !DILexicalBlock(scope: !202, file: !11, line: 67, column: 12)
!209 = !DILocation(line: 94, column: 1, scope: !194, atomGroup: 19, atomRank: 1)
!210 = distinct !DISubprogram(name: "EftImpact_GetNodeMask", scope: !11, file: !11, line: 97, type: !211, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !213, keyInstructions: true)
!211 = !DISubroutineType(types: !212)
!212 = !{!24, !14, !14}
!213 = !{!214, !215, !216, !222}
!214 = !DILocalVariable(name: "group", arg: 1, scope: !210, file: !11, line: 97, type: !14)
!215 = !DILocalVariable(name: "id", arg: 2, scope: !210, file: !11, line: 97, type: !14)
!216 = !DILocalVariable(name: "hit", scope: !217, file: !11, line: 99, type: !219)
!217 = distinct !DILexicalBlock(scope: !218, file: !11, line: 98, column: 21)
!218 = distinct !DILexicalBlock(scope: !210, file: !11, line: 98, column: 9)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 136, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 17)
!222 = !DILocalVariable(name: "blast", scope: !223, file: !11, line: 103, type: !224)
!223 = distinct !DILexicalBlock(scope: !218, file: !11, line: 102, column: 12)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 104, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 13)
!227 = !DILocation(line: 0, scope: !210)
!228 = !DILocation(line: 98, column: 15, scope: !218, atomGroup: 1, atomRank: 2)
!229 = !DILocation(line: 98, column: 15, scope: !218, atomGroup: 1, atomRank: 1)
!230 = !DILocation(line: 0, scope: !218)
!231 = !DILocation(line: 107, column: 1, scope: !210, atomGroup: 6, atomRank: 1)
!232 = distinct !DISubprogram(name: "EftImpact_Init", scope: !11, file: !11, line: 110, type: !233, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !253, keyInstructions: true)
!233 = !DISubroutineType(types: !234)
!234 = !{null, !17, !235}
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !236, size: 64)
!236 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftImpactInit", file: !19, line: 316, baseType: !237)
!237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftImpactInit", file: !19, line: 310, size: 512, elements: !238)
!238 = !{!239, !240, !241, !242, !243}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !237, file: !19, line: 311, baseType: !14, size: 32)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !237, file: !19, line: 312, baseType: !84, size: 32, offset: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "rise", scope: !237, file: !19, line: 313, baseType: !84, size: 32, offset: 64)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "padC", scope: !237, file: !19, line: 314, baseType: !14, size: 32, offset: 96)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !237, file: !19, line: 315, baseType: !244, size: 384, offset: 128)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftImpactArg", file: !19, line: 307, baseType: !245)
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftImpactArg", file: !19, line: 300, size: 384, elements: !246)
!246 = !{!247, !248, !249, !250, !251, !252}
!247 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !245, file: !19, line: 301, baseType: !77, size: 128, align: 128)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !245, file: !19, line: 302, baseType: !77, size: 128, align: 128, offset: 128)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !245, file: !19, line: 303, baseType: !14, size: 32, offset: 256)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !245, file: !19, line: 304, baseType: !14, size: 32, offset: 288)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !245, file: !19, line: 305, baseType: !14, size: 32, offset: 320)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !245, file: !19, line: 306, baseType: !14, size: 32, offset: 352)
!253 = !{!254, !255, !256, !257, !259, !261, !262}
!254 = !DILocalVariable(name: "task", arg: 1, scope: !232, file: !11, line: 110, type: !17)
!255 = !DILocalVariable(name: "init", arg: 2, scope: !232, file: !11, line: 110, type: !235)
!256 = !DILocalVariable(name: "w", scope: !232, file: !11, line: 111, type: !72)
!257 = !DILocalVariable(name: "arg", scope: !232, file: !11, line: 112, type: !258)
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 32)
!259 = !DILocalVariable(name: "pos", scope: !232, file: !11, line: 113, type: !260)
!260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!261 = !DILocalVariable(name: "i", scope: !232, file: !11, line: 114, type: !14)
!262 = !DILocalVariable(name: "chr", scope: !263, file: !11, line: 126, type: !42)
!263 = distinct !DILexicalBlock(scope: !264, file: !11, line: 125, column: 36)
!264 = distinct !DILexicalBlock(scope: !265, file: !11, line: 125, column: 13)
!265 = distinct !DILexicalBlock(scope: !266, file: !11, line: 124, column: 24)
!266 = distinct !DILexicalBlock(scope: !232, file: !11, line: 124, column: 9)
!267 = !DILocation(line: 0, scope: !232)
!268 = !DILocation(line: 111, column: 46, scope: !232)
!269 = !DILocation(line: 111, column: 46, scope: !232, atomGroup: 1, atomRank: 2)
!270 = !DILocation(line: 112, column: 48, scope: !232, atomGroup: 2, atomRank: 3)
!271 = !DILocation(line: 112, column: 41, scope: !232, atomGroup: 2, atomRank: 2)
!272 = !DILocation(line: 113, column: 40, scope: !232, atomGroup: 3, atomRank: 2)
!273 = !DILocation(line: 116, column: 12, scope: !232)
!274 = !DILocation(line: 116, column: 5, scope: !232)
!275 = !DILocation(line: 117, column: 22, scope: !232, atomGroup: 4, atomRank: 3)
!276 = !DILocation(line: 117, column: 16, scope: !232, atomGroup: 4, atomRank: 2)
!277 = !DILocation(line: 117, column: 8, scope: !232)
!278 = !DILocation(line: 117, column: 14, scope: !232, atomGroup: 4, atomRank: 1)
!279 = !DILocation(line: 118, column: 18, scope: !232)
!280 = !DILocation(line: 118, column: 18, scope: !232, atomGroup: 5, atomRank: 3)
!281 = !DILocation(line: 118, column: 13, scope: !232, atomGroup: 5, atomRank: 2)
!282 = !DILocation(line: 118, column: 8, scope: !232)
!283 = !DILocation(line: 118, column: 11, scope: !232, atomGroup: 5, atomRank: 1)
!284 = !DILocation(line: 119, column: 21, scope: !232)
!285 = !DILocation(line: 119, column: 21, scope: !232, atomGroup: 6, atomRank: 3)
!286 = !DILocation(line: 119, column: 16, scope: !232, atomGroup: 6, atomRank: 2)
!287 = !DILocation(line: 119, column: 8, scope: !232)
!288 = !DILocation(line: 119, column: 14, scope: !232, atomGroup: 6, atomRank: 1)
!289 = !DILocation(line: 120, column: 15, scope: !232)
!290 = !DILocation(line: 120, column: 5, scope: !232)
!291 = !DILocation(line: 121, column: 35, scope: !232)
!292 = !DILocation(line: 121, column: 5, scope: !232)
!293 = !DILocation(line: 122, column: 12, scope: !232)
!294 = !DILocation(line: 122, column: 14, scope: !232, atomGroup: 7, atomRank: 1)
!295 = !DILocation(line: 123, column: 5, scope: !232)
!296 = !DILocation(line: 124, column: 12, scope: !266)
!297 = !DILocation(line: 124, column: 18, scope: !266, atomGroup: 8, atomRank: 2)
!298 = !DILocation(line: 0, scope: !266)
!299 = !DILocation(line: 124, column: 18, scope: !266, atomGroup: 8, atomRank: 1)
!300 = !DILocation(line: 125, column: 25, scope: !264, atomGroup: 9, atomRank: 2)
!301 = !DILocation(line: 125, column: 25, scope: !264, atomGroup: 9, atomRank: 1)
!302 = !DILocation(line: 126, column: 26, scope: !263, atomGroup: 10, atomRank: 3)
!303 = !DILocation(line: 0, scope: !263)
!304 = !DILocation(line: 128, column: 21, scope: !305, atomGroup: 11, atomRank: 2)
!305 = distinct !DILexicalBlock(scope: !263, file: !11, line: 128, column: 17)
!306 = !DILocation(line: 128, column: 21, scope: !305, atomGroup: 11, atomRank: 1)
!307 = !DILocation(line: 131, column: 24, scope: !263, atomGroup: 13, atomRank: 2)
!308 = !DILocation(line: 131, column: 16, scope: !263)
!309 = !DILocation(line: 132, column: 26, scope: !310, atomGroup: 14, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !263, file: !11, line: 132, column: 17)
!311 = !DILocation(line: 132, column: 26, scope: !310, atomGroup: 14, atomRank: 1)
!312 = !DILocation(line: 135, column: 22, scope: !263, atomGroup: 16, atomRank: 2)
!313 = !DILocation(line: 135, column: 22, scope: !263, atomGroup: 16, atomRank: 1)
!314 = !DILocation(line: 136, column: 20, scope: !315)
!315 = distinct !DILexicalBlock(scope: !263, file: !11, line: 136, column: 17)
!316 = !DILocation(line: 136, column: 23, scope: !315, atomGroup: 17, atomRank: 2)
!317 = !DILocation(line: 136, column: 23, scope: !315, atomGroup: 17, atomRank: 1)
!318 = !DILocation(line: 137, column: 26, scope: !319, atomGroup: 18, atomRank: 2)
!319 = distinct !DILexicalBlock(scope: !315, file: !11, line: 136, column: 29)
!320 = !DILocation(line: 137, column: 26, scope: !319, atomGroup: 18, atomRank: 1)
!321 = !DILocation(line: 138, column: 13, scope: !319)
!322 = !DILocation(line: 140, column: 16, scope: !323)
!323 = distinct !DILexicalBlock(scope: !264, file: !11, line: 139, column: 16)
!324 = !DILocation(line: 140, column: 22, scope: !323, atomGroup: 19, atomRank: 1)
!325 = !DILocation(line: 143, column: 12, scope: !326)
!326 = distinct !DILexicalBlock(scope: !266, file: !11, line: 142, column: 12)
!327 = !DILocation(line: 143, column: 18, scope: !326, atomGroup: 20, atomRank: 1)
!328 = !DILocation(line: 144, column: 25, scope: !326)
!329 = !DILocation(line: 144, column: 25, scope: !326, atomGroup: 21, atomRank: 2)
!330 = !DILocation(line: 144, column: 12, scope: !326)
!331 = !DILocation(line: 144, column: 17, scope: !326, atomGroup: 21, atomRank: 1)
!332 = !DILocation(line: 146, column: 47, scope: !232)
!333 = !DILocation(line: 146, column: 37, scope: !232)
!334 = !DILocation(line: 0, scope: !194, inlinedAt: !335)
!335 = distinct !DILocation(line: 146, column: 14, scope: !232)
!336 = !DILocation(line: 40, column: 15, scope: !202, inlinedAt: !335, atomGroup: 1, atomRank: 2)
!337 = !DILocation(line: 0, scope: !202, inlinedAt: !335)
!338 = !DILocation(line: 40, column: 15, scope: !202, inlinedAt: !335, atomGroup: 1, atomRank: 1)
!339 = !DILocation(line: 41, column: 9, scope: !206, inlinedAt: !335, atomGroup: 2, atomRank: 1)
!340 = !DILocation(line: 68, column: 9, scope: !208, inlinedAt: !335, atomGroup: 9, atomRank: 1)
!341 = !DILocation(line: 146, column: 8, scope: !232)
!342 = !DILocation(line: 146, column: 12, scope: !232, atomGroup: 22, atomRank: 1)
!343 = !DILocation(line: 147, column: 35, scope: !232)
!344 = !DILocation(line: 147, column: 31, scope: !232)
!345 = !DILocation(line: 147, column: 5, scope: !232)
!346 = !DILocation(line: 148, column: 44, scope: !232)
!347 = !DILocation(line: 148, column: 41, scope: !232)
!348 = !DILocation(line: 148, column: 20, scope: !232, atomGroup: 23, atomRank: 3)
!349 = !DILocation(line: 148, column: 20, scope: !232, atomGroup: 23, atomRank: 2)
!350 = !DILocation(line: 148, column: 8, scope: !232)
!351 = !DILocation(line: 148, column: 18, scope: !232, atomGroup: 23, atomRank: 1)
!352 = !DILocation(line: 149, column: 40, scope: !232)
!353 = !DILocation(line: 149, column: 50, scope: !232)
!354 = !DILocation(line: 0, scope: !210, inlinedAt: !355)
!355 = distinct !DILocation(line: 149, column: 15, scope: !232)
!356 = !DILocation(line: 98, column: 15, scope: !218, inlinedAt: !355, atomGroup: 1, atomRank: 2)
!357 = !DILocation(line: 98, column: 15, scope: !218, inlinedAt: !355, atomGroup: 1, atomRank: 1)
!358 = !DILocation(line: 0, scope: !218, inlinedAt: !355)
!359 = !DILocation(line: 149, column: 8, scope: !232)
!360 = !DILocation(line: 149, column: 13, scope: !232, atomGroup: 24, atomRank: 1)
!361 = !DILocation(line: 151, column: 14, scope: !362)
!362 = distinct !DILexicalBlock(scope: !363, file: !11, line: 151, column: 13)
!363 = distinct !DILexicalBlock(scope: !364, file: !11, line: 150, column: 29)
!364 = distinct !DILexicalBlock(scope: !232, file: !11, line: 150, column: 5)
!365 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 28, atomRank: 2)
!366 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 28, atomRank: 1)
!367 = !DILocation(line: 152, column: 13, scope: !368)
!368 = distinct !DILexicalBlock(scope: !362, file: !11, line: 151, column: 33)
!369 = !DILocation(line: 151, column: 17, scope: !362)
!370 = !DILocation(line: 153, column: 9, scope: !368)
!371 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 39, atomRank: 2)
!372 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 39, atomRank: 1)
!373 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 43, atomRank: 2)
!374 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 43, atomRank: 1)
!375 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 47, atomRank: 2)
!376 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 47, atomRank: 1)
!377 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 51, atomRank: 2)
!378 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 51, atomRank: 1)
!379 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 55, atomRank: 2)
!380 = !DILocation(line: 151, column: 28, scope: !362, atomGroup: 55, atomRank: 1)
!381 = !DILocation(line: 155, column: 5, scope: !232)
!382 = !DILocation(line: 155, column: 26, scope: !232)
!383 = !DILocation(line: 155, column: 32, scope: !232)
!384 = !DILocation(line: 155, column: 32, scope: !232, atomGroup: 31, atomRank: 2)
!385 = !DILocation(line: 155, column: 32, scope: !232, atomGroup: 31, atomRank: 1)
!386 = !DILocation(line: 156, column: 1, scope: !232, atomGroup: 32, atomRank: 1)
!387 = !DISubprogram(name: "memset", scope: !185, file: !185, line: 23, type: !388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!388 = !DISubroutineType(types: !389)
!389 = !{!390, !390, !14, !42}
!390 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!391 = !DISubprogram(name: "Vec4_Copy", scope: !185, file: !185, line: 30, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{null, !193, !193}
!394 = !DISubprogram(name: "Vec3_Normalize", scope: !185, file: !185, line: 38, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubprogram(name: "BtlScene_GetCharScale", scope: !185, file: !185, line: 71, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubroutineType(types: !397)
!397 = !{!84, !14}
!398 = !DISubprogram(name: "EftEmit_InitState", scope: !185, file: !185, line: 87, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubroutineType(types: !400)
!400 = !{null, !36, !188}
!401 = !DISubprogram(name: "EftEmit_GetEndFrames", scope: !185, file: !185, line: 86, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!402 = !DISubroutineType(types: !403)
!403 = !{!14, !36}
!404 = !DISubprogram(name: "EftEmit_SetNode", scope: !185, file: !185, line: 95, type: !405, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubroutineType(types: !406)
!406 = !{null, !192, !14, !14, !193}
!407 = distinct !DISubprogram(name: "EftImpact_Term", scope: !11, file: !11, line: 159, type: !408, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !410, keyInstructions: true)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !17}
!410 = !{!411, !412}
!411 = !DILocalVariable(name: "task", arg: 1, scope: !407, file: !11, line: 159, type: !17)
!412 = !DILocalVariable(name: "w", scope: !407, file: !11, line: 160, type: !72)
!413 = !DILocation(line: 0, scope: !407)
!414 = !DILocation(line: 160, column: 46, scope: !407)
!415 = !DILocation(line: 160, column: 46, scope: !407, atomGroup: 1, atomRank: 2)
!416 = !DILocation(line: 162, column: 26, scope: !407)
!417 = !DILocation(line: 162, column: 23, scope: !407)
!418 = !DILocation(line: 162, column: 35, scope: !407)
!419 = !DILocation(line: 162, column: 31, scope: !407)
!420 = !DILocation(line: 162, column: 5, scope: !407)
!421 = !DILocation(line: 163, column: 5, scope: !407)
!422 = !DILocation(line: 163, column: 26, scope: !407)
!423 = !DILocation(line: 163, column: 32, scope: !407)
!424 = !DILocation(line: 163, column: 32, scope: !407, atomGroup: 2, atomRank: 2)
!425 = !DILocation(line: 163, column: 32, scope: !407, atomGroup: 2, atomRank: 1)
!426 = !DILocation(line: 164, column: 1, scope: !407, atomGroup: 3, atomRank: 1)
!427 = !DISubprogram(name: "EftEmit_TermState", scope: !185, file: !185, line: 88, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = distinct !DISubprogram(name: "EftImpact_Update", scope: !11, file: !11, line: 167, type: !408, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !429, keyInstructions: true)
!429 = !{!430, !431, !432}
!430 = !DILocalVariable(name: "task", arg: 1, scope: !428, file: !11, line: 167, type: !17)
!431 = !DILocalVariable(name: "w", scope: !428, file: !11, line: 168, type: !72)
!432 = !DILocalVariable(name: "i", scope: !428, file: !11, line: 169, type: !14)
!433 = !DILocation(line: 0, scope: !428)
!434 = !DILocation(line: 168, column: 46, scope: !428)
!435 = !DILocation(line: 168, column: 46, scope: !428, atomGroup: 1, atomRank: 2)
!436 = !DILocation(line: 171, column: 37, scope: !437)
!437 = distinct !DILexicalBlock(scope: !428, file: !11, line: 171, column: 9)
!438 = !DILocation(line: 171, column: 34, scope: !437)
!439 = !DILocation(line: 171, column: 9, scope: !437)
!440 = !DILocation(line: 171, column: 9, scope: !437, atomGroup: 2, atomRank: 2)
!441 = !DILocation(line: 171, column: 9, scope: !437, atomGroup: 2, atomRank: 1)
!442 = !DILocation(line: 174, column: 12, scope: !443)
!443 = distinct !DILexicalBlock(scope: !428, file: !11, line: 174, column: 9)
!444 = !DILocation(line: 174, column: 18, scope: !443, atomGroup: 4, atomRank: 2)
!445 = !DILocation(line: 174, column: 18, scope: !443, atomGroup: 4, atomRank: 1)
!446 = !DILocation(line: 175, column: 24, scope: !447)
!447 = distinct !DILexicalBlock(scope: !443, file: !11, line: 174, column: 24)
!448 = !DILocation(line: 175, column: 16, scope: !447)
!449 = !DILocation(line: 175, column: 18, scope: !447)
!450 = !DILocation(line: 175, column: 18, scope: !447, atomGroup: 5, atomRank: 2)
!451 = !DILocation(line: 175, column: 18, scope: !447, atomGroup: 5, atomRank: 1)
!452 = !DILocation(line: 176, column: 5, scope: !447)
!453 = !DILocation(line: 178, column: 17, scope: !454)
!454 = distinct !DILexicalBlock(scope: !455, file: !11, line: 178, column: 13)
!455 = distinct !DILexicalBlock(scope: !456, file: !11, line: 177, column: 29)
!456 = distinct !DILexicalBlock(scope: !428, file: !11, line: 177, column: 5)
!457 = !DILocation(line: 178, column: 14, scope: !454)
!458 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 9, atomRank: 2)
!459 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 9, atomRank: 1)
!460 = !DILocation(line: 179, column: 13, scope: !461)
!461 = distinct !DILexicalBlock(scope: !454, file: !11, line: 178, column: 33)
!462 = !DILocation(line: 180, column: 9, scope: !461)
!463 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 61, atomRank: 2)
!464 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 61, atomRank: 1)
!465 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 65, atomRank: 2)
!466 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 65, atomRank: 1)
!467 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 69, atomRank: 2)
!468 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 69, atomRank: 1)
!469 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 73, atomRank: 2)
!470 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 73, atomRank: 1)
!471 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 77, atomRank: 2)
!472 = !DILocation(line: 178, column: 28, scope: !454, atomGroup: 77, atomRank: 1)
!473 = !DILocation(line: 182, column: 29, scope: !428)
!474 = !DILocation(line: 182, column: 26, scope: !428)
!475 = !DILocation(line: 182, column: 45, scope: !428)
!476 = !DILocation(line: 182, column: 42, scope: !428)
!477 = !DILocation(line: 182, column: 5, scope: !428)
!478 = !DILocation(line: 183, column: 12, scope: !479)
!479 = distinct !DILexicalBlock(scope: !428, file: !11, line: 183, column: 9)
!480 = !DILocation(line: 183, column: 18, scope: !479)
!481 = !DILocation(line: 183, column: 18, scope: !479, atomGroup: 12, atomRank: 2)
!482 = !DILocation(line: 183, column: 18, scope: !479, atomGroup: 12, atomRank: 1)
!483 = !DILocation(line: 186, column: 18, scope: !484)
!484 = distinct !DILexicalBlock(scope: !428, file: !11, line: 186, column: 9)
!485 = !DILocation(line: 186, column: 18, scope: !484, atomGroup: 14, atomRank: 2)
!486 = !DILocation(line: 186, column: 18, scope: !484, atomGroup: 14, atomRank: 1)
!487 = !DILocation(line: 184, column: 12, scope: !488)
!488 = distinct !DILexicalBlock(scope: !479, file: !11, line: 183, column: 26)
!489 = !DILocation(line: 184, column: 17, scope: !488)
!490 = !DILocation(line: 184, column: 17, scope: !488, atomGroup: 13, atomRank: 2)
!491 = !DILocation(line: 184, column: 17, scope: !488, atomGroup: 13, atomRank: 1)
!492 = !DILocation(line: 186, column: 18, scope: !484, atomGroup: 81, atomRank: 2)
!493 = !DILocation(line: 186, column: 18, scope: !484, atomGroup: 81, atomRank: 1)
!494 = !DILocation(line: 187, column: 9, scope: !495)
!495 = distinct !DILexicalBlock(scope: !484, file: !11, line: 186, column: 26)
!496 = !DILocation(line: 188, column: 5, scope: !495)
!497 = !DILocation(line: 189, column: 23, scope: !498)
!498 = distinct !DILexicalBlock(scope: !499, file: !11, line: 189, column: 13)
!499 = distinct !DILexicalBlock(scope: !500, file: !11, line: 188, column: 33)
!500 = distinct !DILexicalBlock(scope: !484, file: !11, line: 188, column: 16)
!501 = !DILocation(line: 189, column: 23, scope: !498, atomGroup: 16, atomRank: 2)
!502 = !DILocation(line: 189, column: 31, scope: !498, atomGroup: 16, atomRank: 1)
!503 = !DILocation(line: 189, column: 37, scope: !498)
!504 = !DILocation(line: 189, column: 48, scope: !498)
!505 = !DILocation(line: 189, column: 42, scope: !498, atomGroup: 17, atomRank: 2)
!506 = !DILocation(line: 189, column: 31, scope: !498, atomGroup: 17, atomRank: 1)
!507 = !DILocation(line: 190, column: 22, scope: !508, atomGroup: 18, atomRank: 2)
!508 = distinct !DILexicalBlock(scope: !498, file: !11, line: 189, column: 59)
!509 = !DILocation(line: 190, column: 22, scope: !508, atomGroup: 18, atomRank: 1)
!510 = !DILocation(line: 191, column: 9, scope: !508)
!511 = !DILocation(line: 193, column: 1, scope: !428, atomGroup: 19, atomRank: 1)
!512 = !DISubprogram(name: "BtlScene_IsEffectStopped", scope: !185, file: !185, line: 67, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{!14, !14, !14}
!515 = !DISubprogram(name: "EftEmit_SetNodePos", scope: !185, file: !185, line: 96, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !192, !14, !193}
!518 = !DISubprogram(name: "BtlTask_SetDead", scope: !185, file: !185, line: 66, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!519 = distinct !DISubprogram(name: "EftImpact_PostUpdate", scope: !11, file: !11, line: 196, type: !408, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !520, keyInstructions: true)
!520 = !{!521, !522}
!521 = !DILocalVariable(name: "task", arg: 1, scope: !519, file: !11, line: 196, type: !17)
!522 = !DILocalVariable(name: "w", scope: !519, file: !11, line: 197, type: !72)
!523 = !DILocation(line: 0, scope: !519)
!524 = !DILocation(line: 197, column: 46, scope: !519)
!525 = !DILocation(line: 197, column: 46, scope: !519, atomGroup: 1, atomRank: 2)
!526 = !DILocation(line: 199, column: 9, scope: !527)
!527 = distinct !DILexicalBlock(scope: !519, file: !11, line: 199, column: 9)
!528 = !DILocation(line: 199, column: 9, scope: !527, atomGroup: 2, atomRank: 2)
!529 = !DILocation(line: 199, column: 9, scope: !527, atomGroup: 2, atomRank: 1)
!530 = !DILocation(line: 202, column: 12, scope: !531)
!531 = distinct !DILexicalBlock(scope: !519, file: !11, line: 202, column: 9)
!532 = !DILocation(line: 202, column: 18, scope: !531)
!533 = !DILocation(line: 202, column: 18, scope: !531, atomGroup: 4, atomRank: 2)
!534 = !DILocation(line: 202, column: 18, scope: !531, atomGroup: 4, atomRank: 1)
!535 = !DILocation(line: 203, column: 37, scope: !536)
!536 = distinct !DILexicalBlock(scope: !537, file: !11, line: 203, column: 13)
!537 = distinct !DILexicalBlock(scope: !531, file: !11, line: 202, column: 26)
!538 = !DILocation(line: 203, column: 34, scope: !536)
!539 = !DILocation(line: 203, column: 46, scope: !536)
!540 = !DILocation(line: 203, column: 42, scope: !536)
!541 = !DILocation(line: 203, column: 14, scope: !536)
!542 = !DILocation(line: 203, column: 14, scope: !536, atomGroup: 5, atomRank: 2)
!543 = !DILocation(line: 208, column: 14, scope: !519)
!544 = !DILocation(line: 203, column: 13, scope: !536, atomGroup: 5, atomRank: 1)
!545 = !DILocation(line: 206, column: 12, scope: !537)
!546 = !DILocation(line: 206, column: 17, scope: !537, atomGroup: 7, atomRank: 1)
!547 = !DILocation(line: 207, column: 5, scope: !537)
!548 = !DILocation(line: 208, column: 14, scope: !519, atomGroup: 8, atomRank: 2)
!549 = !DILocation(line: 208, column: 14, scope: !519, atomGroup: 8, atomRank: 1)
!550 = !DILocation(line: 209, column: 1, scope: !519)
!551 = !DILocation(line: 209, column: 1, scope: !519, atomGroup: 9, atomRank: 1)
!552 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !185, file: !185, line: 70, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DISubroutineType(types: !554)
!554 = !{!14}
!555 = !DISubprogram(name: "EftEmit_UpdateAlive", scope: !185, file: !185, line: 94, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubroutineType(types: !557)
!557 = !{!14, !36, !188}
!558 = distinct !DISubprogram(name: "EftImpact_Reset", scope: !11, file: !11, line: 212, type: !408, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !559, keyInstructions: true)
!559 = !{!560, !561}
!560 = !DILocalVariable(name: "task", arg: 1, scope: !558, file: !11, line: 212, type: !17)
!561 = !DILocalVariable(name: "w", scope: !558, file: !11, line: 213, type: !72)
!562 = !DILocation(line: 0, scope: !558)
!563 = !DILocation(line: 213, column: 46, scope: !558)
!564 = !DILocation(line: 213, column: 46, scope: !558, atomGroup: 1, atomRank: 2)
!565 = !DILocation(line: 215, column: 14, scope: !566)
!566 = distinct !DILexicalBlock(scope: !558, file: !11, line: 215, column: 9)
!567 = !DILocation(line: 215, column: 20, scope: !566)
!568 = !DILocation(line: 215, column: 20, scope: !566, atomGroup: 2, atomRank: 2)
!569 = !DILocation(line: 215, column: 9, scope: !566, atomGroup: 2, atomRank: 1)
!570 = !DILocation(line: 216, column: 18, scope: !571, atomGroup: 3, atomRank: 2)
!571 = distinct !DILexicalBlock(scope: !566, file: !11, line: 215, column: 29)
!572 = !DILocation(line: 216, column: 18, scope: !571, atomGroup: 3, atomRank: 1)
!573 = !DILocation(line: 217, column: 28, scope: !571)
!574 = !DILocation(line: 217, column: 25, scope: !571)
!575 = !DILocation(line: 217, column: 37, scope: !571)
!576 = !DILocation(line: 217, column: 33, scope: !571)
!577 = !DILocation(line: 217, column: 9, scope: !571)
!578 = !DILocation(line: 218, column: 5, scope: !571)
!579 = !DILocation(line: 219, column: 5, scope: !558)
!580 = !DILocation(line: 220, column: 1, scope: !558, atomGroup: 4, atomRank: 1)
!581 = !DISubprogram(name: "EftEmit_KillAll", scope: !185, file: !185, line: 93, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = distinct !DISubprogram(name: "EftImpact_Draw", scope: !11, file: !11, line: 223, type: !408, scopeLine: 223, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !583, keyInstructions: true)
!583 = !{!584}
!584 = !DILocalVariable(name: "task", arg: 1, scope: !582, file: !11, line: 223, type: !17)
!585 = !DILocation(line: 0, scope: !582)
!586 = !DILocation(line: 224, column: 1, scope: !582, atomGroup: 1, atomRank: 1)
!587 = distinct !DISubprogram(name: "EftImpactMgr_Init", scope: !11, file: !11, line: 227, type: !408, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !588, keyInstructions: true)
!588 = !{!589, !590, !591, !594, !595, !600}
!589 = !DILocalVariable(name: "task", arg: 1, scope: !587, file: !11, line: 227, type: !17)
!590 = !DILocalVariable(name: "i", scope: !587, file: !11, line: 228, type: !14)
!591 = !DILocalVariable(name: "__r2l1", scope: !592, file: !11, line: 230, type: !593)
!592 = distinct !DILexicalBlock(scope: !587, file: !11, line: 230, column: 19)
!593 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!594 = !DILocalVariable(name: "__r2l2", scope: !592, file: !11, line: 230, type: !14)
!595 = !DILocalVariable(name: "hit", scope: !596, file: !11, line: 234, type: !597)
!596 = distinct !DILexicalBlock(scope: !587, file: !11, line: 233, column: 5)
!597 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 192, elements: !598)
!598 = !{!599}
!599 = !DISubrange(count: 6)
!600 = !DILocalVariable(name: "blast", scope: !601, file: !11, line: 241, type: !602)
!601 = distinct !DILexicalBlock(scope: !587, file: !11, line: 240, column: 5)
!602 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 256, elements: !123)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 0, scope: !596)
!605 = distinct !DIAssignID()
!606 = !DILocation(line: 0, scope: !601)
!607 = !DILocation(line: 0, scope: !587)
!608 = !DILocation(line: 0, scope: !592)
!609 = !DILocation(line: 230, column: 88, scope: !592, atomGroup: 3, atomRank: 2)
!610 = !DILocation(line: 230, column: 111, scope: !592, atomGroup: 1, atomRank: 2)
!611 = !DILocation(line: 230, column: 18, scope: !587, atomGroup: 1, atomRank: 2)
!612 = !DILocation(line: 230, column: 16, scope: !587, atomGroup: 1, atomRank: 1)
!613 = !DILocation(line: 231, column: 5, scope: !587)
!614 = !DILocation(line: 232, column: 22, scope: !587, atomGroup: 4, atomRank: 3)
!615 = !DILocation(line: 232, column: 22, scope: !587, atomGroup: 4, atomRank: 2)
!616 = !DILocation(line: 232, column: 20, scope: !587, atomGroup: 4, atomRank: 1)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 237, column: 33, scope: !619)
!619 = distinct !DILexicalBlock(scope: !620, file: !11, line: 236, column: 33)
!620 = distinct !DILexicalBlock(scope: !596, file: !11, line: 236, column: 9)
!621 = !DILocation(line: 237, column: 45, scope: !619)
!622 = !DILocation(line: 237, column: 32, scope: !619)
!623 = !DILocation(line: 237, column: 13, scope: !619)
!624 = !DILocation(line: 244, column: 33, scope: !625)
!625 = distinct !DILexicalBlock(scope: !626, file: !11, line: 243, column: 33)
!626 = distinct !DILexicalBlock(scope: !601, file: !11, line: 243, column: 9)
!627 = !DILocation(line: 244, column: 45, scope: !625)
!628 = !DILocation(line: 244, column: 32, scope: !625)
!629 = !DILocation(line: 244, column: 13, scope: !625)
!630 = !DILocation(line: 247, column: 1, scope: !587, atomGroup: 17, atomRank: 1)
!631 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !185, file: !185, line: 61, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DISubprogram(name: "BtlPool_Alloc", scope: !185, file: !185, line: 62, type: !633, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!633 = !DISubroutineType(types: !634)
!634 = !{!390, !14, !14}
!635 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !185, file: !185, line: 64, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!390, !17, !14, !14}
!638 = !DISubprogram(name: "EftEmit_LoadSet", scope: !185, file: !185, line: 83, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !390, !36, !390, !641, !14, !14}
!641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!642 = distinct !DISubprogram(name: "EftImpactMgr_Term", scope: !11, file: !11, line: 250, type: !408, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !643, keyInstructions: true)
!643 = !{!644, !645, !646, !657}
!644 = !DILocalVariable(name: "task", arg: 1, scope: !642, file: !11, line: 250, type: !17)
!645 = !DILocalVariable(name: "i", scope: !642, file: !11, line: 251, type: !14)
!646 = !DILocalVariable(name: "__r2l3", scope: !647, file: !11, line: 259, type: !648)
!647 = distinct !DILexicalBlock(scope: !642, file: !11, line: 259, column: 6)
!648 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !649, size: 32)
!649 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftImpactMgr", file: !19, line: 352, baseType: !650)
!650 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftImpactMgr", file: !19, line: 348, size: 89664, elements: !651)
!651 = !{!652, !653, !655}
!652 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !650, file: !19, line: 349, baseType: !45, size: 64)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !650, file: !19, line: 350, baseType: !654, size: 38400, offset: 64)
!654 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 38400, elements: !598)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !650, file: !19, line: 351, baseType: !656, size: 51200, offset: 38464)
!656 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 51200, elements: !123)
!657 = !DILocalVariable(name: "__r2l4", scope: !647, file: !11, line: 259, type: !14)
!658 = !DILocation(line: 0, scope: !642)
!659 = !DILocation(line: 254, column: 26, scope: !660)
!660 = distinct !DILexicalBlock(scope: !661, file: !11, line: 253, column: 29)
!661 = distinct !DILexicalBlock(scope: !642, file: !11, line: 253, column: 5)
!662 = !DILocation(line: 254, column: 38, scope: !660)
!663 = !DILocation(line: 254, column: 25, scope: !660)
!664 = !DILocation(line: 254, column: 9, scope: !660)
!665 = !DILocation(line: 257, column: 26, scope: !666)
!666 = distinct !DILexicalBlock(scope: !667, file: !11, line: 256, column: 29)
!667 = distinct !DILexicalBlock(scope: !642, file: !11, line: 256, column: 5)
!668 = !DILocation(line: 257, column: 38, scope: !666)
!669 = !DILocation(line: 257, column: 25, scope: !666)
!670 = !DILocation(line: 257, column: 9, scope: !666)
!671 = !DILocation(line: 259, column: 30, scope: !647, atomGroup: 11, atomRank: 2)
!672 = !DILocation(line: 0, scope: !647)
!673 = !DILocation(line: 259, column: 65, scope: !647, atomGroup: 12, atomRank: 2)
!674 = !DILocation(line: 259, column: 109, scope: !647)
!675 = !DILocation(line: 259, column: 88, scope: !647)
!676 = !DILocation(line: 260, column: 16, scope: !642, atomGroup: 13, atomRank: 1)
!677 = !DILocation(line: 261, column: 1, scope: !642, atomGroup: 14, atomRank: 1)
!678 = !DISubprogram(name: "EftEmit_FreeSet", scope: !185, file: !185, line: 84, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !36}
!681 = !DISubprogram(name: "BtlPool_Free", scope: !185, file: !185, line: 63, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{null, !14, !390}
!684 = distinct !DISubprogram(name: "EftImpactMgr_Update", scope: !11, file: !11, line: 264, type: !408, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !685, keyInstructions: true)
!685 = !{!686, !687}
!686 = !DILocalVariable(name: "task", arg: 1, scope: !684, file: !11, line: 264, type: !17)
!687 = !DILocalVariable(name: "i", scope: !684, file: !11, line: 265, type: !14)
!688 = !DILocation(line: 0, scope: !684)
!689 = !DILocation(line: 268, column: 29, scope: !690)
!690 = distinct !DILexicalBlock(scope: !691, file: !11, line: 267, column: 29)
!691 = distinct !DILexicalBlock(scope: !684, file: !11, line: 267, column: 5)
!692 = !DILocation(line: 268, column: 41, scope: !690)
!693 = !DILocation(line: 268, column: 28, scope: !690)
!694 = !DILocation(line: 268, column: 9, scope: !690)
!695 = !DILocation(line: 271, column: 29, scope: !696)
!696 = distinct !DILexicalBlock(scope: !697, file: !11, line: 270, column: 29)
!697 = distinct !DILexicalBlock(scope: !684, file: !11, line: 270, column: 5)
!698 = !DILocation(line: 271, column: 41, scope: !696)
!699 = !DILocation(line: 271, column: 28, scope: !696)
!700 = !DILocation(line: 271, column: 9, scope: !696)
!701 = !DILocation(line: 273, column: 1, scope: !684, atomGroup: 11, atomRank: 1)
!702 = !DISubprogram(name: "EftEmit_BeginFrame", scope: !185, file: !185, line: 85, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = distinct !DISubprogram(name: "EftImpactMgr_Reset", scope: !11, file: !11, line: 276, type: !408, scopeLine: 276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !704, keyInstructions: true)
!704 = !{!705}
!705 = !DILocalVariable(name: "task", arg: 1, scope: !703, file: !11, line: 276, type: !17)
!706 = !DILocation(line: 0, scope: !703)
!707 = !DILocation(line: 277, column: 1, scope: !703, atomGroup: 1, atomRank: 1)
!708 = distinct !DISubprogram(name: "EftImpact_SpawnHit", scope: !11, file: !11, line: 280, type: !709, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !712, keyInstructions: true)
!709 = !DISubroutineType(types: !710)
!710 = !{!14, !711}
!711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 64)
!712 = !{!713, !714}
!713 = !DILocalVariable(name: "arg", arg: 1, scope: !708, file: !11, line: 280, type: !711)
!714 = !DILocalVariable(name: "init", scope: !708, file: !11, line: 281, type: !236)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 0, scope: !708)
!717 = !DILocation(line: 281, column: 5, scope: !708)
!718 = !DILocation(line: 283, column: 10, scope: !708)
!719 = !DILocation(line: 283, column: 16, scope: !708, atomGroup: 1, atomRank: 1)
!720 = distinct !DIAssignID()
!721 = !DILocation(line: 284, column: 16, scope: !708, atomGroup: 2, atomRank: 1)
!722 = distinct !DIAssignID()
!723 = !DILocation(line: 285, column: 10, scope: !708)
!724 = !DILocation(line: 285, column: 16, scope: !708, atomGroup: 3, atomRank: 1)
!725 = distinct !DIAssignID()
!726 = !DILocation(line: 286, column: 10, scope: !708)
!727 = !DILocation(line: 286, column: 15, scope: !708, atomGroup: 4, atomRank: 1)
!728 = distinct !DIAssignID()
!729 = !DILocation(line: 287, column: 32, scope: !708)
!730 = !DILocation(line: 287, column: 12, scope: !708)
!731 = !DILocation(line: 287, column: 72, scope: !708, atomGroup: 6, atomRank: 3)
!732 = !DILocation(line: 287, column: 72, scope: !708, atomGroup: 6, atomRank: 2)
!733 = !DILocation(line: 288, column: 1, scope: !708)
!734 = !DILocation(line: 287, column: 5, scope: !708, atomGroup: 6, atomRank: 1)
!735 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !185, file: !185, line: 65, type: !736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubroutineType(types: !737)
!737 = !{!17, !390, !390, !390}
!738 = distinct !DISubprogram(name: "EftImpact_SpawnHitScaled", scope: !11, file: !11, line: 291, type: !739, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !741, keyInstructions: true)
!739 = !DISubroutineType(types: !740)
!740 = !{!14, !711, !84}
!741 = !{!742, !743, !744}
!742 = !DILocalVariable(name: "arg", arg: 1, scope: !738, file: !11, line: 291, type: !711)
!743 = !DILocalVariable(name: "scale", arg: 2, scope: !738, file: !11, line: 291, type: !84)
!744 = !DILocalVariable(name: "init", scope: !738, file: !11, line: 292, type: !236)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 0, scope: !738)
!747 = !DILocation(line: 292, column: 5, scope: !738)
!748 = !DILocation(line: 294, column: 10, scope: !738)
!749 = !DILocation(line: 294, column: 16, scope: !738, atomGroup: 1, atomRank: 1)
!750 = distinct !DIAssignID()
!751 = !DILocation(line: 295, column: 10, scope: !738)
!752 = !DILocation(line: 295, column: 16, scope: !738, atomGroup: 2, atomRank: 1)
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 296, column: 16, scope: !738, atomGroup: 3, atomRank: 1)
!755 = distinct !DIAssignID()
!756 = !DILocation(line: 297, column: 10, scope: !738)
!757 = !DILocation(line: 297, column: 15, scope: !738, atomGroup: 4, atomRank: 1)
!758 = distinct !DIAssignID()
!759 = !DILocation(line: 298, column: 32, scope: !738)
!760 = !DILocation(line: 298, column: 12, scope: !738)
!761 = !DILocation(line: 298, column: 72, scope: !738, atomGroup: 6, atomRank: 3)
!762 = !DILocation(line: 298, column: 72, scope: !738, atomGroup: 6, atomRank: 2)
!763 = !DILocation(line: 299, column: 1, scope: !738)
!764 = !DILocation(line: 298, column: 5, scope: !738, atomGroup: 6, atomRank: 1)
!765 = distinct !DISubprogram(name: "EftImpact_SpawnBlast", scope: !11, file: !11, line: 302, type: !766, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !768, keyInstructions: true)
!766 = !DISubroutineType(types: !767)
!767 = !{!14, !711, !84, !84}
!768 = !{!769, !770, !771, !772}
!769 = !DILocalVariable(name: "arg", arg: 1, scope: !765, file: !11, line: 302, type: !711)
!770 = !DILocalVariable(name: "scale", arg: 2, scope: !765, file: !11, line: 302, type: !84)
!771 = !DILocalVariable(name: "rise", arg: 3, scope: !765, file: !11, line: 302, type: !84)
!772 = !DILocalVariable(name: "init", scope: !765, file: !11, line: 303, type: !236)
!773 = distinct !DIAssignID()
!774 = !DILocation(line: 0, scope: !765)
!775 = !DILocation(line: 303, column: 5, scope: !765)
!776 = !DILocation(line: 305, column: 16, scope: !765, atomGroup: 1, atomRank: 1)
!777 = distinct !DIAssignID()
!778 = !DILocation(line: 306, column: 10, scope: !765)
!779 = !DILocation(line: 306, column: 16, scope: !765, atomGroup: 2, atomRank: 1)
!780 = distinct !DIAssignID()
!781 = !DILocation(line: 307, column: 10, scope: !765)
!782 = !DILocation(line: 307, column: 15, scope: !765, atomGroup: 3, atomRank: 1)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 308, column: 10, scope: !765)
!785 = !DILocation(line: 308, column: 16, scope: !765, atomGroup: 4, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 309, column: 32, scope: !765)
!788 = !DILocation(line: 309, column: 12, scope: !765)
!789 = !DILocation(line: 309, column: 72, scope: !765, atomGroup: 6, atomRank: 3)
!790 = !DILocation(line: 309, column: 72, scope: !765, atomGroup: 6, atomRank: 2)
!791 = !DILocation(line: 310, column: 1, scope: !765)
!792 = !DILocation(line: 309, column: 5, scope: !765, atomGroup: 6, atomRank: 1)
